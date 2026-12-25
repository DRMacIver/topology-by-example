#include "../caps/selector.cpp"
extern "C" int choose(int n,int *seq,int *ptr,uint16_t *v,int *g,int *out,int cap,int size,int *id,int *f,int *x,int *r,int*y,int cone){
 vector<double> w(22000),down(size),up(size);vector<int> c(size*4);
 int len=0,off=0,m=0,batch[3];
 auto fits=[&](int t){for(int k=0;k<4;k++)if(c[4*g[4*t+k]+k]>=cap)return false;return true;};
 auto cost=[&](int t,bool set){
   int a=id[t];double s=0,u=0,h=1/sqrt(ptr[t+1]-ptr[t]);
   for(int j=ptr[t];j<ptr[t+1];j++)if(set)w[v[j]]+=h;else s+=w[v[j]];
   if(!cone)return s*h;
   double z=1/sqrt(1+f[a+1]-f[a]+r[a+1]-r[a]);
   for(int j=f[a];j<f[a+1];j++)if(set)down[x[j]]+=z;else u+=down[x[j]];
   for(int j=r[a];j<r[a+1];j++)if(set)up[y[j]]+=z;else u+=up[y[j]];
   return s*h+u*z;
 };
 vector<int> rest;while(len<10000){
  for(int j=0;j<m;)if(!fits(batch[j]))batch[j]=batch[--m];else j++;
  while(off<n&&m<3){int t=seq[off++];if(fits(t))batch[m++]=t;}
  if(!m)break;
  int best=0;double low=1e99;
  for(int i=0;i<m;i++){double u=cost(batch[i],false);if(u<low){low=u;best=i;}}
  int t=batch[best];batch[best]=batch[--m];out[len++]=t;
  for(int j=0;j<m;j++)rest.push_back(batch[j]);m=0;cost(t,true);for(int k=0;k<4;k++)c[4*g[4*t+k]+k]++;
 }
 for(int t:rest){if(len>=10000)break;if(fits(t)){out[len++]=t;for(int k=0;k<4;k++)c[4*g[4*t+k]+k]++;}}return len;
}
