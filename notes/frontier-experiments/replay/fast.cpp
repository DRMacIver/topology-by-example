#include <cstdint>
#include <vector>
#include <algorithm>
#include <cstdlib>
using namespace std;
using W=uint64_t;
// masks for one left operand, blocks of 64 right operands
extern "C" int invoke(int n,int width,int D,int *rules,unsigned char *lhs,W *rhs,int nq,short *queries,int *ans){
 vector<W> data(width*D);
 vector<int> count(D); vector<vector<int>> idx(D);
 vector<int> live(nq); for(int i=0;i<nq;i++)live[i]=i;
 for(int i=0;i<n;i++){
  fill(data.begin(),data.end(),0);fill(count.begin(),count.end(),0);
  for(auto&z:idx)z.clear();
  bool change=true;
  while(change){
   change=false;
   for(int *p=rules;*p>=0;){
    int dst=*p++,k=*p++;bool ok=true;
    for(int l=0;l<k;l++){
     int x=p[l];
     if(x>=2*D?!lhs[i*D+x-2*D]:x<D&&!count[x]){ok=false;break;}
    }
    if(ok){
     W* d=data.data()+dst*width;
     W *a[64];int size=0;
     for(int l=0;l<k;l++)if(p[l]<2*D)a[size++]=p[l]<D?data.data()+p[l]*width:rhs+(p[l]-D)*width;
     W diff=0;
     for(int j=0;j<width;j++){
      W g=size?a[0][j]:~W(0);
      for(int h=1;h<size;h++)g&=a[h][j];
      diff|=g&~d[j];d[j]|=g;
     }
     if(diff){change=true;count[dst]=1;}
    }
    p+=k;
   }
  }
  for(int j=0;j<D;j++)if(count[j]){
   for(int k=0;k<width;k++)if(data[j*width+k]){
    if(data[j*width+k]&data[(j^1)*width+k])return -1;
    idx[j].push_back(k);
   }
  }
  int m=0;
  for(int t:live){
   auto q=queries+8*t;int a=q[0],L=1;
   for(;L<8&&q[L]>=0;L++)if(idx[q[L]].size()<idx[a].size())a=q[L];
   int got=-1;
   for(int j:idx[a]){
    W w=data[q[0]*width+j]&data[q[1]*width+j]&data[q[2]*width+j];
    for(int u=3;w&&u<L;u++)w&=data[q[u]*width+j];
    if(w){got=j*64+__builtin_ctzll(w);break;}
   }
   if(got>=0)ans[t]=i*width*64+got;else live[m++]=t;
  }
  live.resize(m);
 }
 return live.size();
}
