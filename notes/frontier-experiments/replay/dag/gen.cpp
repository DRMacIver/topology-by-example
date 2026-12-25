#include <algorithm>
#include <array>
#include <fstream>
#include <iostream>
#include <vector>
#include <unordered_map>
#include <numeric>
#include <thread>
#include <atomic>
#include <cassert>
#include <cstring>
using namespace std;
using W=uint64_t; using T=uint16_t;
struct Bits{
 W w[10]={};
 bool has(int x)const{return (w[x/64]>>(x%64))&1;}
 void add(int x){w[x/64]|=W(1)<<(x%64);}
 bool operator==(const Bits& b)const{return !memcmp(this,&b,80);}
};
struct Hash{size_t operator()(const Bits &a)const{W s=0;for(W x:a.w)s=(s^x)*0x9e3779b97f4a7c15ULL;return s^(s>>33);}};
struct Rule{T l,n,q[16];};
struct Op{string name;vector<Rule> direct,dep;Bits relevant;};
vector<Op> ops;
vector<T> clauses[700],bins[700],sizes,units;
vector<array<T,12>> cl;
struct Sat{
 T cnt[6000],stack[700];int n; W b[11];
 bool put(int l){
  W m=W(1)<<(l%64);if(b[l/64]&m)return true;
  if((b[l/64]>>((l%64)^1))&1)return false;
  b[l/64]|=m;stack[n++]=l;return true;
 }
 bool close(Bits &out,const Op&op,const Bits &in){
  n=0;memset(b,0,sizeof(b));memcpy(cnt,sizes.data(),sizes.size()*2);
  for(int i=0;i<10;i++)for(W u=out.w[i];u;u&=u-1)if(!put(64*i+__builtin_ctzll(u)))return false;
  for(int x:units)if(!put(x))return false;
  int pos=0;
  do{
   for(;pos<n;pos++){
    int x=stack[pos];
    for(int y:bins[x])if(!put(y))return false;
    for(int h:clauses[x])if(--cnt[h]==1){
     for(int j=0;j<sizes[h];j++){
      int y=cl[h][j];if(!(b[y/64]>>(y%64)&1)){if(!put(y^1))return false;break;}
     }
    }
   }
   for(auto &r:op.dep){
    bool ok=true;
    for(int j=0;j<r.n;j++){int x=r.q[j];if(!(x>=700?((b[(x-700)/64]>>((x-700)%64))&1):in.has(x))){ok=false;break;}}
    if(ok&&!put(r.l))return false;
   }
  }while(pos<n);
  memcpy(out.w,b,80);out.w[9]&=(W(1)<<50)-1;return true;
 }
};
using Q=array<T,3>;
vector<Q> q;vector<Bits> z,base;
struct Item{T x;int to;};
vector<Item> idx[626*626];
Bits nb[626];int freq[626];vector<int> rep;
void indexq(const vector<char>&skip){
 for(auto&v:idx)v.clear();
 memset(nb,0,sizeof(nb));
 for(int i=0;i<q.size();i++)if(!skip[i]){
  auto t=q[i];sort(t.begin(),t.end(),[](int x,int y){return freq[x]<freq[y];});
  idx[t[0]*626+t[1]].push_back({t[2],rep[i]});nb[t[0]].add(t[1]);
 }
}
void lookup(const Bits&a,vector<int>&res){
 for(int i=0;i<10;i++)for(W u=a.w[i];u;u&=u-1){
  int x=64*i+__builtin_ctzll(u);
  for(int j=0;j<10;j++)for(W w=a.w[j]&nb[x].w[j];w;w&=w-1)
   for(auto item:idx[x*626+64*j+__builtin_ctzll(w)])if(a.has(item.x))res.push_back(item.to);
 }
}
struct Slot{int op;Bits raw,dep;vector<int> targets;bool used=false;};
string prefix;
atomic<int> task;vector<char> skip;
void worker(int tid,bool test){
 Sat s;vector<Slot> cache(131072);vector<int> res;vector<int> seen(q.size(),-1);
 auto& inputs=test?base:z;
 ofstream f(prefix+(test?"basehit":"edges")+to_string(tid),ios::binary);
 while(true){
  int start=task.fetch_add(512);if(start>=inputs.size())break;
  if(!test && start%16384==0)cerr<<start<<" / "<<inputs.size()<<endl;
  for(int i=start;i<min(start+512,(int)inputs.size());i++){
   if(!test&&(rep[i]!=i||skip[i]))continue;
   const Bits& a=inputs[i];
   auto emit=[&](vector<int>&v,int op){
    for(int y:v)if(seen[y]!=i&&(test||i!=y)){
     seen[y]=i;int e[]={i,y,op};f.write((char*)e,12);
    }
   };
   res.clear();lookup(a,res);emit(res,-1);
   for(int k=0;k<ops.size();k++){
    const auto&op=ops[k];Bits raw,dep;
    for(auto &r:op.direct){
     int j=0;while(j<r.n&&a.has(r.q[j]))j++;
     if(j==r.n)raw.add(r.l);
    }
    for(int j=0;j<10;j++)dep.w[j]=a.w[j]&op.relevant.w[j];
    size_t hash=Hash()(raw)^((Hash()(dep)+k)*0x9e3779b97f4a7c15ULL);
    auto&slot=cache[(hash^(hash>>32))&(cache.size()-1)];
    if(!slot.used||slot.op!=k||!(slot.raw==raw)||!(slot.dep==dep)){
     slot.raw=raw;slot.dep=dep;slot.used=true;slot.op=k;slot.targets.clear();
     if(s.close(raw,op,a))lookup(raw,slot.targets);
     else if(test){cerr<<"base conflict "<<i<<" "<<op.name<<endl;abort();}
     sort(slot.targets.begin(),slot.targets.end());slot.targets.erase(unique(slot.targets.begin(),slot.targets.end()),slot.targets.end());
    }
    emit(slot.targets,k);
   }
  }
 }
}
int main(int argc,char**argv){
 prefix=argv[1];int threads=atoi(argv[2]);ifstream f(prefix+"spec");int nc,no,n;f>>nc>>no>>n;
 for(int i=0;i<nc;i++){
  int m;f>>m;assert(m<=12&&m>0);array<T,12> row={};for(int j=0;j<m;j++)f>>row[j];
  if(m==1)units.push_back(row[0]^1);
  else if(m==2){bins[row[0]].push_back(row[1]^1);bins[row[1]].push_back(row[0]^1);}
  else {for(int j=0;j<m;j++)clauses[row[j]].push_back(cl.size());cl.push_back(row);sizes.push_back(m);}
 }
 assert(cl.size()<6000);
 for(int i=0;i<no;i++){
  Op op;int m;f>>op.name>>m;
  while(m--){Rule r;f>>r.l>>r.n;assert(r.n<=16);bool dep=false;
   for(int j=0;j<r.n;j++){f>>r.q[j];dep|=r.q[j]>=700;}
   if(dep){op.dep.push_back(r);for(int j=0;j<r.n;j++)if(r.q[j]<700)op.relevant.add(r.q[j]);}
   else op.direct.push_back(r);
  }
  ops.push_back(op);
 }
 assert(f);base.resize(n);ifstream(prefix+"base",ios::binary).read((char*)base.data(),n*80);
 ifstream in(prefix+"q",ios::binary|ios::ate);n=in.tellg()/6;q.resize(n);in.seekg(0);in.read((char*)q.data(),6*n);
 z.resize(n);ifstream(prefix+"z",ios::binary).read((char*)z.data(),80*n);skip.resize(n);
 unordered_map<Bits,int,Hash> map;
 for(int i=0;i<n;i++){rep.push_back(map.emplace(z[i],i).first->second);for(auto l:q[i])assert(z[i].has(l));}
 for(auto&a:z)for(int j=0;j<626;j++)freq[j]+=a.has(j);
 ofstream(prefix+"rep",ios::binary).write((char*)rep.data(),4*n);
 auto run=[&](bool test){task=0;vector<thread> th;for(int i=0;i<threads;i++)th.emplace_back(worker,i,test);for(auto&t:th)t.join();};
 indexq(skip);run(true);
 for(int i=0;i<threads;i++){
  ifstream g(prefix+"basehit"+to_string(i),ios::binary);int e[3];while(g.read((char*)e,12))skip[e[1]]=1;
 }
 for(int i=0;i<n;i++)skip[i]=skip[rep[i]];
 cerr<<"Solved "<<count(skip.begin(),skip.end(),1)<<", reps "<<map.size()<<endl;
 ofstream(prefix+"skip",ios::binary).write(skip.data(),n);
 indexq(skip);run(false);
}
