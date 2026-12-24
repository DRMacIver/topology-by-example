#include <vector>
#include <cmath>
#include <cstdint>
#include <algorithm>
#include <random>
#include <unordered_map>
using namespace std;
extern "C" void group(int n,int *ptr,uint16_t *v,int *out,int seed){
 mt19937 gen(seed);
 for(int k=0;k<4;k++){
 vector<uint32_t> a(22000),b(22000);
 for(auto &i:a)i=gen();
 for(auto &i:b)i=gen();
 unordered_map<uint64_t,int> dict;
 for(int t=0;t<n;t++){
 uint32_t x=UINT32_MAX,y=x;
 for(int i=ptr[t];i<ptr[t+1];i++){x=min(x,a[v[i]]);y=min(y,b[v[i]]);}
 uint64_t z=(uint64_t(x)<<32)+y;
 out[4*t+k]=dict.emplace(z,dict.size()).first->second;
 }
 }
}
extern "C" int pick(int n,int *seq,int *ptr,uint16_t *v,int *g,int *out,int cap,int choice,int size){
 vector<double> w(22000);vector<int> c(size*4);
 int len=0,off=0;vector<int> rest;int batch[3];
 auto fits=[&](int t){for(int k=0;k<4;k++)if(c[4*g[4*t+k]+k]>=cap)return false;return true;};
 while(len<10000&&off<n){
 int best=-1,got=0;double low=1e99;
 while(off<n&&got<choice){
 int t=seq[off++];if(!fits(t))continue;batch[got++]=t;
 double s=0;
 for(int j=ptr[t];j<ptr[t+1];j++)s+=w[v[j]];
 s/=sqrt(ptr[t+1]-ptr[t]);
 if(s<low){low=s;best=t;}
 }
 if(best<0)break;for(int j=0;j<got;j++)if(batch[j]!=best)rest.push_back(batch[j]);
 out[len++]=best;
 for(int k=0;k<4;k++)c[4*g[4*best+k]+k]++;
 double z=1/sqrt(ptr[best+1]-ptr[best]);
 for(int j=ptr[best];j<ptr[best+1];j++)w[v[j]]+=z;
 }
 for(int t:rest){if(len>=10000)break;if(fits(t)){out[len++]=t;for(int k=0;k<4;k++)c[4*g[4*t+k]+k]++;}}return len;
}
