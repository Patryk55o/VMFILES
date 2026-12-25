/* Standalone C translation of floatbeat-code.txt.
 * Output: 32-bit IEEE-float mono through Windows waveOut at 42000 Hz.
 * The song's original integer time domain is retained: one t step is one
 * output sample, so the complete piece is about 99.86 seconds long.
 */
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <mmsystem.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#ifndef WAVE_FORMAT_IEEE_FLOAT
#define WAVE_FORMAT_IEEE_FLOAT 3
#endif

#define SAMPLE_RATE 42000u
#define SONG_LENGTH 4194304u
#define PI 3.14159265358979323846

static double modp(double x, double y) { return fmod(x, y); }
static double clamp01(double x) { return x < 0.0 ? 0.0 : (x > 1.0 ? 1.0 : x); }
static double bit_at(uint64_t a, int j) { return (double)((a >> j) & 1u); }
static double digit36(char c) {
    if (c >= '0' && c <= '9') return (double)(c - '0');
    return (double)(c - 'a' + 10);
}

static double pattern_value(const char *p, int index) {
    int g = index;
    while (g > 0 && p[g] == '.') --g;
    return p[g] == ' ' ? -1.0 : digit36(p[g]);
}

static double pattern_delay(const char *p, int index) {
    int g = index;
    while (g > 0 && p[g] == '.') --g;
    return (double)(index - g) * 4096.0;
}

static double note_freq(double n, double tr) {
    return pow(2.0, (n + tr) / 12.0) * 0.003858;
}

static double pattern_mix(uint64_t mask, double (*f)(double), int s,
                          double x, int depth) {
    double c = 0.0;
    for (int i = 0; i < depth; ++i)
        if (bit_at(mask, s - i)) c += f(x + 4096.0 * i);
    return c;
}

static double pulse_mix(double t, double z) {
    return ( (modp(t*.064*z,1.0)<.5) + (modp(t*.095*z,1.0)<.5)
           + (modp(t*.1153*z,1.0)<.5) + (modp(t*.1631*z,1.0)<.5)
           + (modp(t*.16875*z,1.0)<.5) + (modp(t*.25*z,1.0)<.5) ) / 3.0 - 1.0;
}

static double res_sweep(double u, double D, double a, double b) {
    return sin(6.2832 * (a*u + (b-a)*u*u*u/(3.0*D*D)));
}

static const int CHORDS[4][4] = {{0,3,7,10},{0,4,7,9},{0,4,7,11},{0,4,7,10}};
static const int ROOTS[4] = {0,-2,-4,-5};

static double envelope_digit(const char *p, int bar) {
    return digit36(p[bar]) / 9.0;
}

/* Translation of B(u): the sustained/ornamental voices. */
static void voice_b(uint32_t tu, double *left, double *right) {
    double u = (double)tu;
    int bar = (int)(u / 65536.0), k = bar >> 3;
    int j = 2*k + ((bar >> 2) & 1), ci = bar & 3, r = ROOTS[ci];
    const int *q = CHORDS[ci];
    int q8[8] = {q[0],q[1],q[2],q[3],q[0]+12,q[1]+12,q[2]+12,q[3]+12};
    int s = ((int)(u / 4096.0)) & 63;
    double x = fmod(u,4096.0), pb=fmod(u,65536.0), l=0,c=0;
    double tr = k == 6 ? 2.0 : 0.0;
    static const char *H[16] = {
      "                                                                ","                                                                ","                                                                ","                                                                ","                                                                ","                                                                ",
      "7..c..7.3..5.7..a..e..a.7..5.2..8..c..8.7..3.5..7..b..e..b..7.5.",
      "c..e..f..e..c.7.e..f..e..c..a.7.c..8..c..e..c.8.b..e..b..7..b.e.",
      "                                                                ",
      "7..c..7.3..5.7..a..e..a.7..5.2..8..c..8.7..3.5..7..b..e..b..7.5.",
      "c..e..f..e..c.7.e..f..e..c..a.7.c..8..c..e..c.8.b..e..b..7..b.e.",
      "7..c..7.3..5.7..a..e..a.7..5.2..8..c..8.7..3.5..7..b..e..b..7.5.",
      "7.7c.c7.3.57.c7.a.ae.ea.7.57.e.a8.8c.c8.7.37.c8.7.7b.be.b.77.b.e",
      "                                                                ","                                                                "};
    static const uint64_t RM[16] = {0,0,0x441044104410441ULL,0x441044104410441ULL,0x441044104410441ULL,0x441044104410441ULL,0,0,0x2449244924492449ULL,0x2449244924492449ULL,0x441044104410441ULL,0x441044104410441ULL,0,0,0x441044104410441ULL,0};
    static const uint64_t CM[16] = {0,0,0,0,0x441044104410441ULL,0x441044104410441ULL,0x2449244924492449ULL,0x2449244924492449ULL,0,0,0x2449244924492449ULL,0x2449244924492449ULL,0x2449244924492449ULL,0x2449244924492449ULL,0,0};
    double pg=envelope_digit("6666777744444444555566665555555599999999555555556666666699996200",bar)*clamp01(pb/12000.0)*clamp01((65536.0-pb)/5000.0);
    double ag=envelope_digit("6666666644444444666666667777777799999999777777778888888888885000",bar);
    double pn=envelope_digit("0000000077777777777777770000000099999999666666660000000066660000",bar);
    double ch=envelope_digit("0000000000000000000044449999999900000000999999999999999900000000",bar);
    double lg=envelope_digit("0000000000000000000000009999999900000000999999999999999966660000",bar);
    double bl=envelope_digit("0000000000000000000000000000000088888888000000000000000055550000",bar);
    double cl=envelope_digit("7777777733333333444444446666666600004444777777779999999955550000",bar);
    if (pg) for (int ni=0;ni<4;ni++) { double fq=note_freq(q[ni]+r+12,tr), a=u*fq, w=.6*sin(u*.0011); l+=(modp(a*.997,1)+modp(a*1.003,1)-1+sin(6.2832*a+w)*.5)*pg*.06; c+=(modp(a*.998,1)+modp(a*1.004,1)-1+sin(6.2832*a-w)*.5)*pg*.06; }
    if (ag) { double fq=note_freq(q8[(int)"0246753102475361"[s&15]-'0']+r+24,tr), a=sin(12.5664*u*fq)*.3, w=exp(-x/2600.0)*clamp01(x/25.0)*.25*ag; l+=((modp(u*fq*.996,1)<.28)*2-1)*.5*w+a*w; c+=((modp(u*fq*1.004,1)<.28)*2-1)*.5*w+a*w; }
    for (int ii=0;ii<3;ii++) { double z=x+4096.0*ii; if(bit_at(RM[j],s-ii)&&pn) for(int ni=0;ni<4;ni++){double fq=note_freq(q[ni]+r+12,tr),a=6.2832*u*fq,w=exp(-z/8000.0)*clamp01(z/60.0)*.05*pn;l+=(sin(a+1.3*exp(-z/2500.0)*sin(a))+.1*sin(14*a)*exp(-z/500.0))*w;c+=(sin(1.002*a+1.3*exp(-z/2500.0)*sin(a))+.1*sin(14*a)*exp(-z/500.0))*w;} if(bit_at(CM[j],s-ii)&&ch)for(int ni=0;ni<4;ni++){double fq=note_freq(q[ni]+r+24,tr),a=u*fq,w=exp(-z/5000.0)*clamp01(z/200.0)*.07*ch;l+=(modp(a*.997,1)+modp(a*1.003,1)-1)*w;c+=(modp(a*.998,1)+modp(a*1.004,1)-1)*w;} }
    const char *hp=H[j];
    if (hp[0] != ' ' && lg) { double hn=pattern_value(hp,s)+24, hd=pattern_delay(hp,s), fq=note_freq(hn,tr), a=exp(-hd/30000.0), z=clamp01(hd/6000.0), o=0,w; for(double v=-.0075;v<=.0076;v+=.005)o+=modp(u*fq*(1+v),1)*2-1; w=(o*.3+sin(6.2832*u*fq*.5)*.5+sin(6.2832*u*fq+.8*z*sin(u*.0004))*.4)*(.55+.45*a)*clamp01(hd/250.0)*.22*lg;l+=w*1.1;c+=w*.9; }
    if (cl) { double v2=fmod(u,1048576.0), aa=fmod(floor(v2/8192.0),8), w=(fmod(v2*(floor(v2/512.0)+1932555120.0/pow(2,aa)),256.0)-fmod(floor(v2/4.0)*(floor(v2/2048.0)+58132275.0/pow(2,aa)),256.0))/191.0*cl*.12;l+=w;c+=w*.12; }
    if (bl) { double z=fmod(u,8192.0); const char *ix="43256236"; double n=q8[ix[((int)(u/8192.0))&7]-'0']+r+36,fq=note_freq(n,tr),a=6.2832*u*fq,w=sin(a+2.2*exp(-z/3000.0)*sin(a*3.5))*exp(-z/14000.0)*clamp01(z/40.0)*.3*bl;l+=w;c+=w*.95; }
    *left=l; *right=c;
}

/* Translation of S(t): the main rhythmic/melodic section. */
static void voice_s(uint32_t tu, double *left, double *right) {
    double t=(double)tu; int bar=(int)(t/65536.0), k=bar>>3, j=2*k+((bar>>2)&1), ci=bar&3, r=ROOTS[ci];
    const int *q=CHORDS[ci]; int s=((int)(t/4096.0))&63; double x=fmod(t,4096.0), bz=fmod(t,16384.0), tr=k==6?2.0:0.0;
    static const uint64_t KM[16]={0x1111111111111111ULL,0x1111111111111111ULL,0x1111111111111111ULL,0x1111111111111111ULL,0x1111111111111111ULL,0x1111111111111111ULL,0x5111111111111111ULL,0x5111111111111111ULL,0x1111111111111111ULL,0x1111111111111111ULL,0x5111111111111111ULL,0x5111111111111111ULL,0x5111111111111111ULL,0x5111111111111111ULL,0x1111111111111111ULL,0x1111111111111111ULL};
    double yk=envelope_digit("0000000055555555555500009999999900000000999999999999000099995000",bar), ys=envelope_digit("0000000000004444666666669999999900004444999999999999999999990000",bar), yh=envelope_digit("0000000000004444666666669999999900000000999999999999999999993000",bar), yb=envelope_digit("0000444477777777777777779999999955555555999999999999999999995000",bar);
    double mt=pulse_mix(t,1),mc=pulse_mix(t,.55),ml2=pulse_mix(t,.35), dk=fmax(.4,1-.6*yk*pow(1-clamp01(bz/6500),1.7));
    double kk=bit_at(KM[j],s)?(sin(cbrt(x/7)*11)*pow(1-clamp01(x/16384),4)+sin(x*.9)*exp(-x/50)*.25)*1.2*yk:0;
    double sn=ys*(sin(6.2832*(190*(x/32000)+35*(1-exp(-x*70))))*exp(-x*28)*.8+ml2*exp(-x*18)*.55+mt*exp(-x*40)*.2), hh=yh*(mt*(1-pow(clamp01(x/4096),6))*.3+mc*exp(-x/9000.0)*.2), tm=0, bn=-1, bf=0;
    static const char *HP[16]={"                                                                ","0.......0...7...0.......0...7...0.......0...7...0.......0...7...","0..0..0..c.0..7.0..0..0..c.0..7.0..0..0..c.0..7.0..0.c.0..0..a.7","0..0..0..c.0..7.0..0.c.0..0..a.70..0..0..c..7.0.0.c.0.0.c.7.5.","0..0..0..c.0..7.0..0..0..c.0..7.0..0.c.0..0..a.70..0.c.0..0..a.7","0.0.c.0.0.c.7.5.0.0.c.0.0.c.7.5.0.0.c.0.0.c.7.5.0.0.c.0.0.c.7.5.","0.0.c.0.0.c.7.5.0.0.c.0.0.c.7.5.0.0.c.0.0.c.7.5.0..0.c.0..0..a.7","0.0.c.0.0.c.7.5.0..0.c.0..0..a.70.0.c.0.0.c.7.5.0.0.c.0.0.c.7.5.","0.......0...7...0.......0...7...0.......0...7...0.......0...7...","0.......0...7...0.......0...7...0.......0...7...0.......0...7...","0..0..0..c.0..7.0..0..0..c.0..7.0..0..0..c.0..7.0..0.c.0..0..a.7","0..0..0..c.0..7.0..0.c.0..0..a.70..0..0..c..7.0.0.c.0.0.c.7.5.","0.0.c.0.0.c.7.5.0.0.c.0.0.c.7.5.0.0.c.0.0.c.7.5.0..0.c.0..0..a.7","0.0.c.0.0.c.7.5.0..0.c.0..0..a.70.0.c.0.0.c.7.5.0.0.c.0.0.c.7.5.","0..0..0..c.0..7.0..0..0..c.0..7.0.......0...7...0.......0...7...","0.......0...7...                                                "};
    const char *hp=HP[j]; if(hp[0]!=' '){bn=pattern_value(hp,s)+r;bf=note_freq(bn,tr);}
    double ba=bn>=0?tanh(1.8*(sin(6.2832*t*bf)*.8+(modp(t*bf,1)*2-1)*.3*exp(-pattern_delay(hp,s)/9000)+(bn>=12)*sin(12.5664*t*bf)*.3))*clamp01(pattern_delay(hp,s)/60)*(.85+.15*exp(-pattern_delay(hp,s)/6000))*.8*yb:0;
    double ru=0,ro=0,im=(k==3||k==5||k==6)*sin(150*(1-exp(-(t-k*524288)/12000)))*exp(-(t-k*524288)/26000)*.8,cr=(k==3||k==5||k==6)*mt*exp(-(t-k*524288)/48000)*.35;
    double d=kk+sn+hh+tm+ro+ru+im+cr+ba*fmin(1,dk*1.3), wl=d*0.51, wr=d*0.51; *left=.9*tanh(1.3*wl); *right=.9*tanh(1.3*wr);
}

static void song_sample(uint32_t t, float *l, float *r) {
    if(t>=SONG_LENGTH){*l=*r=0;return;} double a,b,c,d; voice_b(t,&a,&b); voice_s(t,&c,&d); double g=t>4128768u?pow(1.0-(t-4128768u)/65536.0,.8):1.0; *l=(float)((a+c)*g); *r=(float)((b+d)*g);
}

int main(int argc, char **argv) {
    printf("Made by Patryk55o\n");
    printf("yes i really started copyrighting my stuff\n");
    printf("if you could pls support me i would be thankful <3\n");
    printf("My github page is:\n");
    printf(">>> https://github.com/Patryk55o <<<\n");
    uint32_t seconds=(argc>1)?(uint32_t)strtoul(argv[1],NULL,10):((SONG_LENGTH+SAMPLE_RATE-1)/SAMPLE_RATE);
    uint64_t total=(uint64_t)seconds*SAMPLE_RATE; if(total>SONG_LENGTH) total=SONG_LENGTH;
    WAVEFORMATEX fmt={WAVE_FORMAT_IEEE_FLOAT,2,SAMPLE_RATE,SAMPLE_RATE*2*4,8,32,0}; HWAVEOUT dev;
    if(waveOutOpen(&dev,WAVE_MAPPER,&fmt,0,0,CALLBACK_NULL)!=MMSYSERR_NOERROR){fprintf(stderr,"Could not open audio device\n");return 1;}
    enum{N=8,FRAMES=2048}; float buf[N][FRAMES*2]; WAVEHDR hdr[N]; memset(hdr,0,sizeof hdr); uint64_t sent=0;
    for(int b=0;b<N;b++){for(int i=0;i<FRAMES;i++){float l,r;song_sample((uint32_t)(b*FRAMES+i),&l,&r);buf[b][2*i]=l;buf[b][2*i+1]=r;}hdr[b].lpData=(LPSTR)buf[b];hdr[b].dwBufferLength=sizeof buf[b];waveOutPrepareHeader(dev,&hdr[b],sizeof hdr[b]);waveOutWrite(dev,&hdr[b],sizeof hdr[b]);} sent=(uint64_t)N*FRAMES;
    MSG msg; while(sent<total){for(int b=0;b<N;b++)if(hdr[b].dwFlags&WHDR_DONE){uint32_t n=(uint32_t)fmin(FRAMES,total-sent);for(uint32_t i=0;i<n;i++){float l,r;song_sample((uint32_t)(sent+i),&l,&r);buf[b][2*i]=l;buf[b][2*i+1]=r;}hdr[b].dwBufferLength=n*2*sizeof(float);hdr[b].dwFlags&=~WHDR_DONE;waveOutWrite(dev,&hdr[b],sizeof hdr[b]);sent+=n;}while(PeekMessageA(&msg,0,0,0,PM_REMOVE)){TranslateMessage(&msg);DispatchMessageA(&msg);}Sleep(4);}
    Sleep(500);for(int b=0;b<N;b++)waveOutUnprepareHeader(dev,&hdr[b],sizeof hdr[b]);waveOutClose(dev);return 0;
}
