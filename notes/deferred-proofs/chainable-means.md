# TBE-OP-0940, Charatonik and Bacon on means on chainable continua

The exact target is PearlTopologyProceedings2.CharatonikBaconChainableWithMeanIsArc. A chainable nondegenerate compact connected metric X admits continuous surjections X→I with arbitrarily small fibres; if m:X×X→X is continuous, symmetric and idempotent, show X homeomorphic to I.

I read the author's preprint "Means on chainable continua", M. Sobolewski, https://sites.mst.edu/continua/files/2023/05/means5.pdf (published Proc. Amer. Math. Soc. 136 (2008), no. 10, 3701-3707, DOI 10.1090/S0002-9939-08-09414-8). Lemma 1 and Theorem 2 give the affirmative answer. The independent Illanes–Villanueva preprint "The arc is the only chainable continuum admitting a mean" dated 4 September 2006, https://sites.mst.edu/continua/files/2023/05/arencade.pdf, was located but the proof below takes its starting point from Sobolewski. We use a discrete parity proof of the needed special cases of the cohomological argument. It works at one sufficiently small scale; we need no cohomology framework or full inverse limit representation. We also obtain the fold directly from epsilon maps by maximizing total variation.

## Informal proof

**Locally connected case.** Choose charts f_n with fibres of diameter <1/(n+1), and endpoints a_n,b_n lying over 0,1. By compactness pass to a subsequence with a_n→a and b_n→b. Any compact connected set C containing a,b equals X. In fact choose arbitrarily small connected neighbourhoods of a,b, and adjoining these to C covers the ends of all sufficiently late charts. By connectedness the images are the entire interval. Thus all X is within arbitrarily small distance of C. This first excludes a=b by taking C={a} and then shows an arc from a to b covers X. We use the library path/arc theorem for locally connected compact connected metric spaces.

**Supply of oscillations.** If X is not locally connected, some component of an open set U is not a neighbourhood of one of its points x. Choose a ball B(x,2r) with closure inside U. Infinitely many components of its closure meet B(x,r), since each component is closed and finitely many others could be excluded by a neighbourhood of x. Every such component meets the boundary by boundary bumping. Pick a sequence of distinct components K_i and in each one point in the small ball and another on the boundary. Subsequence compactness gives two limit points a,b with distance d≥r>0 and pairs in K_i converging to (a,b).

By uniform continuity of m on X² choose η>0 smaller than d/4 such that if u=(x,y) and v=(x',y') both satisfy dist(x,y),dist(x',y')<η, the pair M(u,v)=(m(x,x'),m(y,y')) has distance between components < d/2. Choose a fine chart q, rescaled so 0≤q≤B and |q x−q y|≤100 implies dist x y<η. Indeed a chart with η-small fibres satisfies this condition for some positive tolerance by compactness off the η-diagonal; rescale. Swap a,b and the pairs if needed so q a < q b. Put α=q a+1 and β=q b−1, hence β−α>98. Arbitrarily many mutually disjoint compact connected K_i then each contain a point with q≤α and a point with q≥β. For any finite selection of such K_i a still finer chart s:X→I separates their images and satisfies |s x−s y|≤δ implies |q x−q y|≤1 for some positive δ, by compactness and uniform continuity. Sort the disjoint image intervals. Using alternate K_i, choose arbitrarily many pairs of points H_i,L_i with q H_i≥β, q L_i≤α, and s H_i ≤ s L_i ≤ s H_{i+1}. We specify the finite number before choosing s.

**Extremal choice of folds.** Choose integer N>B and 2N+1 pairs as above. Among all tuples satisfying those inequalities maximize the continuous sum ∑ (q H_i−q L_i), using compactness. On each intervening s-interval the q-values of all points are bounded by the two endpoint values: any exception can replace the wrong extremum and increase the sum. Adjacent s-positions differ by more than δ. There is an interior index i for which both q H_{i−1} and q H_{i+1} are at least q H_i−1. Otherwise starting at the middle one can take N steps to a neighbour each time decreasing q by more than one, impossible. If q L_{i−1}≥q L_i take the consecutive quadruple H_{i−1},L_{i−1},H_i,L_i. Otherwise take L_{i−1},H_i,L_i,H_{i+1} and replace q by −q, swapping a,b and replacing α,β by −β,−α.

In either case we have points A,B₀,C,D in increasing s-order, with q alternating high, low, high, low and all intermediate values in the endpoint ranges on each intervening s-interval. Write L=q B₀, H=q C, R=H−L>98. We have q A≥H−1 and q D≤L+1. Set
  P(x) = L−q A                         before A,
         L−q x                         from A to B₀,
         q x−L                         from B₀ to C,
         2R+L−q x                      from C to D,
         2R+L−q D                      after D.
Use one-sided choices at junctions. If |s x−s y|≤δ then |P x−P y|≤2, since at most one junction can intervene and q is within 1 of its junction value on both sides. The point of using a fixed tolerance is that we do not need P continuous. Whenever −R+1<P x<2R−1 the exterior constant parts are excluded and
  q x = L + min(|P x|,2R−P x).
In particular for |P x|<R−1 we have q x=L+|P x|, and for |P x−R|<R−1 we have q x=L+R−|P x−R|.

**Diamond.** On X² classify u=(x,y) as inside if S(u)=|P x|+|P y−R| < R−20, outside otherwise. Call R−24≤S(u)≤R−16 the shell. For u in the shell the two formulas above show |q x−q y|≤24 and hence dist(x,y)<η. Mark a centre (t,w)=(α−L,β−L) in the (P x,P y) plane. We have 0≤t<w≤R and w−t>98. If |P x−t|≤2 and |P y−w|≤2 then u is inside and dist(x,y)>d/2. Indeed the margins exclude the exterior constant segments, the two formulas show |q x−q a|,|q y−q b|≤3 and hence dist(x,a),dist(y,b)<η. Thus M(u,v) cannot be near the centre when u,v are in the shell.

**Parity.** Work over F₂. Write e(u)=1 if P x≥t and 0 otherwise, f(u)=1 if P y≥w and 0 otherwise, and E(u,v)=(e(u)+e(v))f(u). Whenever a set of points has P coordinates varying by at most 2 in each coordinate, and contains one point not near the centre, either e or f is constant on the set. Thus E restricted to it has the form g(u)+g(v), taking g=0 or e times the constant f. Call such a cochain exact.

Choose ρ>0 small enough that among points at distance <ρ the P-values differ by ≤2, and among pairs of inputs at distance <ρ the outputs of m also have P-values differing by ≤2. Use max metrics. On the graph with vertices X² and edges between shell points at distance <ρ, E is exact. Here is a direct proof. For x,y,z vertices write T(x,y,z)=E(M(x,z),M(y,z)). For edges xy and st, the four outputs M({x,y}×{s,t}) avoid the centre, so E is exact among them. Symmetry of M gives
  T(x,y,s)+T(x,y,t)=T(s,t,x)+T(s,t,y).
Idempotence similarly gives E(x,y)=T(x,y,x)+T(x,y,y) on every edge xy. Take a base b in each graph component. For x in it there is a function g_x on all vertices with g_x(u)+g_x(v)=T(u,v,b)+T(u,v,x) on all edges uv. Obtain it by adding T(p,q,−) along any finite path from b to x, using the rectangle identity. For neighbouring x,y, the function g_x+g_y+T(x,y,−) is constant along edges, hence equal at b and x. Therefore
  φ(x)=g_x(b)+g_x(x)
satisfies φ(x)+φ(y)=T(x,y,x)+T(x,y,y)=E(x,y). This proves exactness on the shell graph.

Define a cochain J(u,v) on all of X² by φ(u)+φ(v) when u is inside, and E(u,v) when u is outside. On any set of diameter <ρ it is exact. If all inside this is direct, if all outside the centre is avoided, and in mixed sets S varies by ≤4 so all points lie in the shell, where the two formulas agree.

**Contradiction by transport across a square.** Put l=A, r=D, so P l≤−R+1, P r≥2R−1. Each side of the square with co-ordinates l and r is outside, hence J=E there. On both vertical sides E vanishes as e is constant. On the lower side E vanishes as f=0. On the upper side E is the difference of e, whose values at l and r differ. For y∈X say there is a horizontal potential h:X→F₂ if h(l)=h(r) and J((x,y),(x',y))=h(x)+h(x') whenever dist x x'<ρ. If this holds at y then it holds at every y' within ρ, by adding J((x,y),(x,y')) to h(x) and applying exactness on each four-corner rectangle. The endpoint values remain equal by the vertical-side computation. Hence by connectedness and the lower side it holds at r. Then h+e is locally constant, hence constant by connectedness, contradicting the different e values at l and r.

This finishes the proof in ZFC.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
