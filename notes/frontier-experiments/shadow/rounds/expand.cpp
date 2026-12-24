#include <algorithm>
#include <fstream>
#include <iostream>
#include <vector>
#include <array>
#include <cstdint>
using namespace std;
using W=uint64_t;
constexpr int N=626;
static unsigned char seen[N][N][N];
int main(int argc,char**argv){
 int n,m,h;ifstream old(string(argv[1])+".old"),add(string(argv[1])+".bits");
 if(!(old>>n>>m) || !(add>>h)|| 2*n!=N)return 1;
 vector<vector<W>> b(N,vector<W>(m)),d(N,vector<W>(h));
 for(auto&v:b)for(auto&x:v)old>>x;
 for(auto&v:d)for(auto&x:v)add>>x;
 if(!old||!add)return 2;
 vector<array<int,3>> delta;
 for(int a=0;a<N;a++)for(int i=(a|1)+1;i<N;i++)for(int j=(i|1)+1;j<N;j++){
  bool hit=false;
  for(int l=0;l<m;l++)if(b[a][l]&b[i][l]&b[j][l]){hit=true;break;}
  if(hit)seen[a][i][j]=1;
  else for(int l=0;l<h;l++)if(d[a][l]&d[i][l]&d[j][l]){seen[a][i][j]=2;delta.push_back({a,i,j});break;}
 }
 ofstream out(string(argv[1])+".quad"),faces(string(argv[1])+".new");
 long long total=0;
 for(auto [a,i,j]:delta){
  faces<<a<<' '<<i<<' '<<j<<'\n';
  for(int x=0;x<N;x++){
   if(x/2==a/2||x/2==i/2||x/2==j/2)continue;
   bool hit=false;for(int l=0;l<h;l++)if(d[a][l]&d[i][l]&d[j][l]&d[x][l]){hit=true;break;}
   if(hit)continue;
   int q[]={a,i,j,x};sort(q,q+4);
   int g[]={seen[q[1]][q[2]][q[3]],seen[q[0]][q[2]][q[3]],seen[q[0]][q[1]][q[3]],seen[q[0]][q[1]][q[2]]};
   if(!g[0]||!g[1]||!g[2]||!g[3])continue;
   int r=0;while(g[r]!=2)r++;
   if(q[r]!=x)continue;
   out<<q[0]<<' '<<q[1]<<' '<<q[2]<<' '<<q[3]<<'\n';total++;
  }
 }
 cout<<argv[1]<<" "<<delta.size()<<" "<<total<<endl;
}
