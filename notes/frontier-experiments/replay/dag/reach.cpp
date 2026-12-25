#include <vector>
#include <algorithm>
#include <cassert>
#include <fstream>
#include <iostream>
using namespace std;
int main(int argc,char**argv){
 string p=argv[1];int n;ifstream f(p+"direct",ios::binary);f.read((char*)&n,4);assert(n>0);
 vector<vector<int>> g(n);vector<int> count(n),order,rank(n);
 int a,b;
 while(f.read((char*)&a,4)&&f.read((char*)&b,4)){g[a].push_back(b);count[b]++;}
 for(int i=0;i<n;i++)if(!count[i])order.push_back(i);
 for(int i=0;i<order.size();i++){rank[order[i]]=i;for(int j:g[order[i]])if(!--count[j])order.push_back(j);}
 assert(order.size()==n);vector<int> vis(n,-1),s,keep,lens(n);
 long long total=0,red=0;
 ofstream out(p+"targets",ios::binary);
 for(int i=n-1;i>=0;i--){
  int x=order[i];auto&adj=g[x];
  sort(adj.begin(),adj.end(),[&](int a,int b){return rank[a]<rank[b];});
  s.clear();keep.clear();
  for(int y:adj)if(vis[y]!=x){
   keep.push_back(y);vis[y]=x;int k=s.size();s.push_back(y);
   for(;k<s.size();k++)for(int z:g[s[k]])if(vis[z]!=x){vis[z]=x;s.push_back(z);}
  }
  adj.swap(keep);red+=adj.size();
  total+=s.size();lens[n-i-1]=s.size();out.write((char*)s.data(),4*s.size());
  if(total>1000000000){cerr<<"overflow";return 1;}
 }
 reverse(order.begin(),order.end());
 ofstream(p+"order",ios::binary).write((char*)order.data(),n*4);
 ofstream(p+"lens",ios::binary).write((char*)lens.data(),n*4);
 cerr<<n<<" reduced "<<red<<" reach "<<total<<endl;
}
