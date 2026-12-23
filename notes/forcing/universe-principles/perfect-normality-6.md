# Perfect normality 6: L without a Souslin tree in the cells 8 (power), 10, 11, 11P
One question: does L imply non(M)>aleph1 or d>aleph1? Times are from `date -u`, 23 December 2026. Nothing here has been read by a second reader.

## 0. Correction to part 5, 3.3 and section 4
"K holds in W_ENS iff (a)" was too strong. (a) => K uses the posets P(Z) of part 4, 7.4, for spaces with (r1)-(r4); the ENS iteration uses P(X), for first countable spaces. So the correct statement is: in W_ENS, K implies (a); and in the iteration *with P(Z) in place of P(X)*, (a) implies K. (K => (a): a compact HS space is then perfectly normal, so first countable.)

## 1. What a compact L-space looks like over its countable quotients
(Read again 01:49-: part 1 section 10, part 2 section 6, part 3 7.2, part 4 section 8.)
Let K be zero-dimensional, compact, HL, of weight aleph1, with no nonempty separable open set. (If K is compact, HL and not separable, the union G of the separable open sets is Lindelof, so separable, and K\cl(G) is a nonempty open set without separable open parts.) Write K as the inverse limit of a continuous system of metrizable quotients K_e, e<w1, with maps p_e.

**Lemma 1.1 (PROVED HERE).** For all e in a club, every nonempty clopen V in K contains a nonempty clopen W such that p_e(W) is nowhere dense in K_e.
Proof. (1) *For all but nonstationarily many e there is no clopen W such that p_e(W) and p_e(K\W) both contain one nonempty open set of K_e.* Otherwise there are a stationary set S of limits e, clopen W_e and basic clopen B_e in K_e with B_e contained in both images. B_e comes from a stage before e, so by pressing down B_e=B for e in a stationary set, and we may thin it so that W_e is a set from a stage before the next member.
Then the W_e are independent on B: given a nonempty clopen C in B from a stage <=e, C meets both W_e and K\W_e. So a closed subset of K maps onto 2^{w1}, which contradicts countable tightness.
(2) Let e be as in (1), and V nonempty clopen such that p_e(W) has interior for every nonempty clopen W in V. Let Q=p_e(W), Q'=p_e(K\W). By (1) the interior of Q is not contained in the closed set Q', so some nonempty basic open G of K_e is disjoint from Q', and p_e^{-1}(G) is contained in W. So countably many open sets form a pi-base of V, and V is separable. Contradiction. QED

**Lemma 1.2 (PROVED HERE).** Let X=K_e for some e. If in an extension there are an uncountable set I, clopen sets W_i and points z_i in P_i=p_e(W_i), i in I, such that z_i is not in P_j for i≠j, then K is not HL there. Proof: points y_i in W_i over z_i form a discrete set. QED
The relation "z_i not in P_j and z_j not in P_i" is an **open colouring** of a set of pairs (z,P) in the separable metrizable space X x K(X) (hyperspace). So a poset which adds an uncountable 0-homogeneous subset to a set A of such pairs destroys K. This is a question about reals only.

## 2. non(M)=aleph1 refutes L   (PROVED HERE, in ZFC; no second reader yet)
(Found while trying to show that Miller forcing destroys the space of part 1, section 10: after thinning, only a summable list of approximations to a new closed set is needed, and such lists can be served in advance.)

**Theorem 2.1. If there is a nonmeagre set of reals of size aleph1, there is a zero-dimensional compact Hausdorff space of weight aleph1 which is HL (so perfectly normal) and not HS. So L fails.** Hence **L implies non(M)>aleph1**.

**2.2 Lists.** Let Y be compact, metrizable, zero-dimensional, with a Borel probability m. A *list* is a sequence l=(C_j,r_j), j<w, C_j clopen in Y, r_j>0, sum r_j finite. It *captures* a closed F if for infinitely many j: F is contained in C_j and m(C_j\F)<r_j.
*Lemma. If non(M)=aleph1 there are lists l_a, a<w1, such that every closed F in Y is captured by one of them.* Proof. Clop(Y) is countable; let {g_a : a<w1} be nonmeagre in Clop(Y)^w, and l_a=(g_a(j),2^{-j}). Given F choose f(j) clopen containing F with m(f(j)\F)<2^{-j}. The set of g with g(j)≠f(j) for almost all j is meagre, so some g_a agrees with f infinitely often. QED

**2.3 The construction.** By recursion on d<w1 define compact metrizable zero-dimensional K_d with probabilities m_d and maps p: K_d→K_e (e<d) which carry m_d to m_e. K_0=2^w with the usual measure; inverse limits at limits. When K_d is defined, fix lists l^d_a, a<w1, for (K_d,m_d) as in 2.2, where l^d_0 is the constant list C_j=K_d, r_j=2^{-j}.
*The set N_d.* It is a closed subset of K_d with m_d(N_d)>=1/2 such that
(Reg) for every e<=d, every a<max(d,1), and every clopen U in K_d, for almost all j, with l^e_a=(C_j,r_j) and A=U∩p^{-1}(C_j): N_d∩A is empty or m_d(N_d∩A)>=2r_j.
*Existence.* There are countably many triples t=(e,a,U). Choose n_t such that the sum of 2r_j over all t and all j>=n_t is <1/2. Start with P=K_d. As long as there are t and j>=n_t such that the clopen set A=A_{t,j} has P∩A nonempty and m_d(P∩A)<2r_j, replace P by P\A; at limits take intersections. P is always closed, each pair (t,j) is used at most once, as P∩A is empty from then on. So the process stops at a countable stage, and the measure removed is <1/2. QED
Put K_{d+1}=K_d×{0} ∪ N_d×{1}, and let m_{d+1} divide the measure on N_d equally between the two copies. K is the limit.

**2.4 Main property.** *Let F be closed in K_e. For all but countably many d>=e and all clopen U in K_d: N_d∩U∩p^{-1}(F) is empty or has positive measure.* So if F is null, N_d∩p^{-1}(F) is empty for all but countably many d.
Proof. Let l^e_a capture F, and d>max(e,a). Given U, there is j, as large as we like, with F⊆C_j, m_e(C_j\F)<r_j, and (Reg) for (e,a,U,j). If N_d∩U∩p^{-1}(F) is not empty, neither is N_d∩U∩p^{-1}(C_j), so its measure is >=2r_j, and N_d∩U∩p^{-1}(F) has measure >r_j. QED

**2.5 K is not HS.** By the constant list N_d is not empty. Let q_d in K have the coordinate 1 at d and 0 at all later stages. The clopen set "coordinate d is 1" contains q_d and no q_c, c<d. So K has a left-separated subspace of type w1.
**2.6 K is HL.** Let F⊆K be closed, F_d its image in K_d. m_d(F_d) does not increase with d, so it is constant from some e0 on. Let x=F_{e0}, x_d its preimage in K_d; F_d⊆x_d, with equal measure. Let e1>=e0 be such that 2.4 holds for x for all d>=e1. Let S be the support of m restricted to x_{e1}, and S_d its preimage, d>=e1.
(i) *Every nonempty relatively open subset of S_d has positive measure.* Induction; limits are clear, as clopen sets come from earlier stages. In K_{d+1}: a clopen subset V×{0} which meets S_{d+1} has V∩S_d nonempty, so of positive measure, and the copy 0 has at least half of it. For V×{1}: V∩N_d∩S_d is nonempty, so V∩N_d∩x_d is nonempty, so of positive measure by 2.4; and x_d\S_d is null.
(ii) *The preimage P of S in K is contained in F.* Otherwise a clopen b of some stage d>=e1 meets P and misses F. Then m_d(b∩S_d)>0 and F_d⊆x_d\b, so m_d(F_d)<m_d(x_d).
(iii) x_{e1}\S is a countable union of closed null sets Z_n. By 2.4 there is e>=e1 such that N_d misses the preimages of all Z_n for all d>=e. Let z in K with p_e(z) in F_e. If p_e(z) is in S_e, z is in P⊆F. Otherwise p_e(z) lies over some Z_n, no later stage splits this point, so z is the only point of K over it, and z is in F. So F is the preimage of the closed subset F_e of a metrizable space, a G_delta. QED
**2.7 L fails.** K is compact and HL, so first countable. If every closed subspace were separable: let {q_d} be left-separated, E_d=cl{q_c : c<d}, E the union. E is closed (first countability), so separable, so a countable dense subset lies in some E_d, and E=E_d; contradiction with q_d not in E_d. So some closed subspace is perfectly normal, compact and not separable. QED

**2.8 Consequences.** Rule **~M => ~L**, i.e. L => non(M)>aleph1. So L is false in *every* universe of the cells 8, 10, 12, 12P, in all rows (with cov(M)>aleph1 or not, with or without SH). New: **8 power S** and **all rows of cell 10 S**. The theorem contains Theorem L of part 1, section 10, and the result for cof(N)=aleph1, as non(M)<=cof(N).
In the open part of the question remain the cells 11 and 11P: d=aleph1<non(M).
*Literature (02:01).* One search for compact L-spaces from cardinal invariants. It found the abstract/snippets of Plebanek, *Musing on Kunen's compact L-space* (arXiv 2012.01849; cof(N)=aleph1), and nothing with non(M). That is too little to say whether 2.1 is known.
*Check against the values.* No universe in the tables has L together with non(M)=aleph1 (script, 02:03). The rule settles 12 rows with ~M whose value of L was not forced before.

## 3. Cells 11 and 11P: d=aleph1<non(M)   (02:01-, both sides; unsettled)
### 3.1 Side "L fails"
(a) *Lists again.* Lists as in 2.2 for all closed sets are not available if a real in some product of finite sets H(n) is eventually different from all old ones (wide trees): if closed sets coded by such a real s have approximations of error about 1/k which determine s|k, a summable list capturing them gives, by diagonalising over blocks, an old real infinitely often equal to s. (Heuristic: I did not check that approximations determine s|k.) *Failure point:* 2.1 cannot be repeated from d=aleph1 alone.
(b) *Random closed sets N_d in place of lists.* One would need a distribution under which each point z is in N with probability 0 while m(N)>=1/2. By Fubini the mean of P(z in N) is m(N). *Impossible.*
(c) **Lemma 3.1 (PROVED HERE).** *If cov(N)>aleph1, every compact HL space K of weight <=aleph1 with a strictly positive Borel probability m is separable.* Proof. Let {y_d : d<w1} be dense, E_d=cl{y_c : c<d}. If K is not separable, the open sets V_d=K\E_d are nonempty, so of positive measure, and decreasing; the measures are constant, >0, from some a on. V_a is not covered by the aleph1 null sets V_a\V_d, as cov(N)>aleph1 (for a measure of type <=aleph1; an atom is clear).
So some z is in all V_d. But K is first countable, so the union of the E_d is closed, and it is dense, so it contains z. Contradiction. QED
So every construction with a measure, as in section 2, fails in the models of 11 and 11P with cov(N)=aleph2 (random reals); it is not excluded with wide trees.
### 3.2 Side "L holds in one such universe"
**Lemma 3.2 (PROVED HERE).** *Let Z be compact, HL, of weight aleph1, without nonempty separable open sets. Forcing with the nonempty open subsets of Z (a ccc poset) makes Z not HL.* Proof. Let {y_d : d<w1} be dense, E_d as above; E_d is closed and separable, so nowhere dense. The generic point z of Z is in no E_d. If Z were HL in the extension it would be first countable, so z would be in the closure of a countable part of {y_d}, so in some E_d, as w1 is preserved. QED
*Plan.* Over CH iterate with countable supports, length w2: random forcing or wide trees (non(M)>aleph1), Souslin trees, partition posets for 11, and the posets of 3.2 for closed nonseparable Z⊆K for which they are w^w-bounding. All are proper and bounding, so d=aleph1 at the end. A compact L-space of the last model has one of weight aleph1 as an image, which is reflected at a stage of cofinality w1 (an uncountable right-separated sequence, or a countable dense set of points, of the stage persists), so there it is a compact L-space of a model of CH.
In the plain rows (2^{aleph1}=aleph2 at the stages) bookkeeping reaches all of them. *If* the space K has a closed nonseparable Z whose open sets form a bounding poset, K is destroyed.
*Failure points.* (i) **Does every compact L-space (under CH) have a closed nonseparable subspace without separable open parts whose algebra of open sets is w^w-bounding?** Not every one is bounding itself: 2^w×K is HL if K is, and adds a Cohen real; there {c}×K helps. In general, shrinking Z inside finite unions from w given antichains keeps Z closed, but I have no argument that it can be kept nonseparable, nor for all aleph1 names at once.
(ii) The poset of all closed nonseparable subsets of K, ordered by inclusion, would treat K without (i), and Zapletal's theorems on ideals generated by closed sets suggest that it is proper and bounding (from memory; they are for Polish spaces). In the usual proof one avoids a closed separable set S by basic open sets of a countable submodel M; here the image of S in the quotient K_d, d=M∩w1, may have interior, by Lemma 1.1, and the proof stops.
(iii) Power rows need one poset for all K of a stage. Not attempted.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
