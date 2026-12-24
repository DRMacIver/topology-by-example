#include <cmath>
#include <vector>
#include <cstdint>
struct View{int *ptr; uint16_t *idx; double w;};
extern "C" void pick(int *order,int *out,int n,View *f){
 std::vector<double> count(n*65536);
 for(int i=0;i<10000;i++){
  double best=1e99;int winner=-1;
  for(int j=0;j<10;j++){
   int q=order[10*i+j];double score=0;
   for(int k=0;k<n;k++){
    int a=f[k].ptr[q],b=f[k].ptr[q+1];double s=0;auto c=count.data()+k*65536;
    for(int l=a;l<b;l++)s+=c[f[k].idx[l]];
    if(b>a)score+=s*f[k].w/std::sqrt(b-a);
   }
   if(score<best){best=score;winner=q;}
  }
  out[i]=winner;
  for(int k=0;k<n;k++){
   int a=f[k].ptr[winner],b=f[k].ptr[winner+1];auto c=count.data()+k*65536;
   if(a<b)for(int l=a;l<b;l++)c[f[k].idx[l]]+=1/std::sqrt(b-a);
  }
 }
}
