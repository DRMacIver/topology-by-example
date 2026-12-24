#include <iostream>
#include <random>
#include <algorithm>
#include <vector>
#include <cstdint>
using namespace std;
using W=uint64_t;
int n,m,a[10];
vector<vector<W>> b;
template<int k> inline void test(){
 int hit=0;
 for(int j=0;j<m;j++){
 W full=~W(0),one=0;
 for(int i=0;i<k;i++){
   W x=b[a[i]][j]; one=(one&x)|(full&~x);full&=x;
 }
 if(full)return;
 if(one)for(int i=0;i<k;i++) if(one&~b[a[i]][j])hit|=1<<i;
 }
 if(hit==(1<<k)-1){for(int i=0;i<k;i++)cout<<a[i]<<" ";cout<<"\n";}
}
template<int k> void sample(int trials){
 mt19937 gen(241226+k);
 uniform_int_distribution<int>d(0,2*n-1);
 for(int r=0;r<trials;r++){
 for(int i=0;i<k;i++){int x;bool ok;do{x=d(gen);ok=true;for(int j=0;j<i;j++)if(a[j]/2==x/2)ok=false;}while(!ok);a[i]=x;}
 test<k>();
 }
 cout.flush();
}
int main(){
 ios::sync_with_stdio(false);cin>>n>>m;b.assign(2*n,vector<W>(m));for(auto &v:b)for(auto &w:v)cin>>w;
 for(a[0]=0;a[0]<2*n;a[0]++)for(a[1]=(a[0]|1)+1;a[1]<2*n;a[1]++){
 test<2>();for(a[2]=(a[1]|1)+1;a[2]<2*n;a[2]++)test<3>();}
 cout.flush();sample<4>(5000000);sample<5>(5000000);sample<6>(5000000);sample<7>(5000000);sample<8>(5000000);
}
