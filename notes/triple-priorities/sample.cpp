// Uniform rejection sampling for the fixed 305-variable experiment.
// Compile clauses of width <= 3 into a counting circuit. A node branches on
// one variable. A branch fixes its unit consequences, multiplies the counts of
// its disjoint residual components and counts each free variable twice.
// Draw from this relaxation, then reject rows violating any omitted clause.
// The complete cache keys are the sorted residual clauses, with zero
// separators.
#include <algorithm>
#include <cassert>
#include <ctime>
#include <fstream>
#include <iostream>
#include <numeric>
#include <random>
#include <stdexcept>
#include <unordered_map>
#include <vector>
using namespace std;
using Key = vector<short>;
using Weight =
    __uint128_t; // Checked for these inputs, including the relaxation.
struct Hash {
  size_t operator()(const Key &k) const {
    size_t h = 0;
    for (auto x : k)
      h = (h ^ unsigned(x)) * 0x9e3779b185ebca87ULL;
    return h;
  }
};
constexpr int M = 310;
struct Branch {
  Weight weight = 0;
  Key fixed;
  vector<int> parts;
};
struct Node {
  Branch pos, neg;
};
vector<Node> nodes;
unordered_map<Key, int, Hash> cache;
using Cnf = vector<Key>;
int n;
int compile(const Cnf &);
Branch simplify(Cnf cs, Key vars, int lit = 0) {
  Branch b;
  signed char vals[M] = {};
  if (lit)
    vals[abs(lit)] = lit > 0 ? 1 : -1;
  bool change = true;
  while (change) {
    change = false;
    int count = 0;
    for (auto &c : cs) {
      int j = 0;
      bool sat = false;
      for (int l : c) {
        int v = vals[abs(l)];
        if (!v)
          c[j++] = l;
        else if ((l > 0) == (v > 0)) {
          sat = true;
          break;
        }
      }
      if (sat)
        continue;
      if (!j)
        return {};
      if (j == 1) {
        int l = c[0];
        vals[abs(l)] = l > 0 ? 1 : -1;
        change = true;
      } else {
        c.resize(j);
        if (&c != &cs[count])
          cs[count] = move(c);
        count++;
      }
    }
    cs.resize(count);
  }
  int parent[M] = {}, id[M] = {};
  auto find = [&](int x) {
    while (parent[x] && parent[x] != x) {
      parent[x] = parent[parent[x]];
      x = parent[x];
    }
    return x;
  };
  for (auto &c : cs) {
    int a = abs(c[0]);
    if (!parent[a])
      parent[a] = a;
    a = find(a);
    for (int l : c)
      parent[find(abs(l))] = a;
  }
  b.weight = 1;
  for (int x : vars) {
    if (vals[x])
      b.fixed.push_back(vals[x] * x);
    else if (!parent[x]) {
      assert(b.weight < (Weight(1) << 126));
      b.weight *= 2;
    }
  }
  vector<Cnf> comps(1);
  for (auto &c : cs) {
    auto a = find(abs(c[0]));
    if (!id[a]) {
      id[a] = comps.size();
      comps.emplace_back();
    }
    comps[id[a]].push_back(move(c));
  }
  for (int j = 1; j < int(comps.size()); j++) {
    auto &sub = comps[j];
    sort(sub.begin(), sub.end());
    sub.erase(unique(sub.begin(), sub.end()), sub.end());
    int i = compile(sub);
    Weight w = nodes[i].pos.weight + nodes[i].neg.weight;
    assert(w >= nodes[i].pos.weight);
    if (!w)
      return {};
    assert(b.weight <= ((~Weight(0)) / w));
    b.weight *= w;
    b.parts.push_back(i);
  }
  return b;
}
int compile(const Cnf &cs) {
  Key k;
  for (auto &c : cs) {
    k.insert(k.end(), c.begin(), c.end());
    k.push_back(0);
  }
  if (auto it = cache.find(k); it != cache.end())
    return it->second;
  int occ[M] = {};
  Key vars;
  for (auto &c : cs)
    for (int l : c) {
      if (!occ[abs(l)])
        vars.push_back(abs(l));
      occ[abs(l)] += 1;
    }
  int x = 0;
  for (int v : vars)
    if (occ[v] > occ[x] || (occ[v] == occ[x] && v < x))
      x = v;
  Node a{simplify(cs, vars, x), simplify(cs, vars, -x)};
  int index = nodes.size();

  if (index >= 3000000)
    throw runtime_error("component cache limit exceeded");
  cache.emplace(move(k), index);
  nodes.push_back(move(a));
  return index;
}
mt19937_64 rng;
char val[M];
// Before draw(), assign independent fair bits to *all* variables. A variable
// free on the chosen path simply retains that bit.
void draw(const Branch &b) {
  for (int x : b.fixed)
    val[abs(x)] = x > 0;
  for (int i : b.parts) {
    auto &d = nodes[i];
    auto a = d.pos.weight, f = d.neg.weight;
    if (!f)
      draw(d.pos);
    else if (!a)
      draw(d.neg);
    else if (a + f <= UINT64_MAX)
      draw(uniform_int_distribution<uint64_t>(0, a + f - 1)(rng) < a ? d.pos
                                                                     : d.neg);
    else {
      Weight r, limit = (-(a + f)) % (a + f);
      do {
        r = Weight(rng()) << 64;
        r += rng();
      } while (r < limit);
      draw(r % (a + f) < a ? d.pos : d.neg);
    }
  }
}
string decimal(Weight w) {
  return w ? decimal(w / 10) + char('0' + w % 10) : "";
}
int main(int argc, char **argv) {
  if (argc != 4)
    return 1;
  ifstream input(argv[1]);
  int width = 3, need = stoi(argv[2]), m;
  string p, cnf;
  rng.seed(stoi(argv[3]));
  input >> p >> cnf >> n >> m;
  assert(input && n == 305);
  Cnf cs, omitted;
  for (int i = 0; i < m; i++) {
    Key c;
    int l;
    while (input >> l && l) {
      assert(-n <= l && l <= n);
      c.push_back(l);
    }
    assert(input && !c.empty());
    (int(c.size()) <= width ? cs : omitted).push_back(c);
  }
  Key vars(n);
  iota(vars.begin(), vars.end(), 1);
  auto root = simplify(move(cs), vars);
  cerr << "nodes " << nodes.size() << " count " << decimal(root.weight)
       << " omitted " << omitted.size() << endl;
  assert(root.weight);
  long long tries = 0;
  for (int i = 0; i < need;) {
    ++tries;
    for (int j = 1; j <= n;) {
      auto r = rng();
      for (int k = 0; k < 64 && j <= n; k++, j++)
        val[j] = (r >> k) & 1;
    }
    draw(root);
    bool ok = true;
    for (auto &c : omitted) {
      bool sat = false;
      for (int l : c)
        if (val[abs(l)] == (l > 0)) {
          sat = true;
          break;
        }
      if (!sat) {
        ok = false;
        break;
      }
    }
    if (ok) {
      cout.write(val + 1, n);
      ++i;
    }
  }
  cerr << need << " samples in " << tries << " draws "
       << clock() / double(CLOCKS_PER_SEC) << "s" << endl;
}
