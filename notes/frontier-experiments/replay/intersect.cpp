#include <cstdint>
extern "C" void screen(int n,int m,int16_t *q,uint64_t *b,int *hit){
 for(int t=0;t<n;t++,q+=8){
  hit[t]=-1;
  for(int j=0;j<m;j++){
   uint64_t w=b[m*q[0]+j]&b[m*q[1]+j]&b[m*q[2]+j];
   if(!w)continue;
   for(int k=3;k<8&&q[k]>=0&&w;k++)w&=b[m*q[k]+j];
   if(w){hit[t]=j*64+__builtin_ctzll(w);break;}
  }
 }
}
