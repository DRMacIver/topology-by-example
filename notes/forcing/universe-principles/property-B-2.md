# Property B, second worker

B: every completely normal compact Hausdorff space is sequentially compact. A: every countably tight compact Hausdorff space is sequential.
A second reader has checked this file (`property-B-check.md`); the repairs of that report are worked in below and marked [R].
Labels as in the brief. This file does not repeat `property-B.md`; it says where it differs from it. Times are UTC, from `date`.

## 0. Results
1. **B and A fail in the Sacks models B, B1 and the Miller models 13, 13a** (sections 2-4). PROVED HERE, given published facts about the iterations
   listed in 4.1. The space is hereditarily separable, completely normal, of weight aleph1, and has no nontrivial convergent sequence.
2. The candidate principle is **FG** (fan guessing, section 2). Diamond implies FG, and FG implies not A and not B.
3. **B and A also fail in the Hechler models of cell 5 with a Souslin tree** (`realised_hechler`, `realised_hechler_power`), by LS (section 5). PROVED HERE.
4. **Rule for t > aleph1** (section 7): t > aleph1, J and KC imply B, where KC says that every nonempty countably tight compact Hausdorff space has a point of character at most aleph1 (a conjecture of Juhasz). PROVED HERE.
5. **Second correction [R]:** SZ fails in 7b, because K fails there (section 7.4), so B in 7b cannot come from SZ.
6. **Correction to `property-B.md`**: the principle SPR used there fails whenever there is an uncountable Q-set, so it cannot give B in 4, 6, 6b, 7a, 8, 8a, 10 (section 7.1).
7. *Not settled:* B in 11, 11a (section 6), in 4, 6, 6b, 7a, 8, 8a, 10 (section 7) and in 7b (section 7.4); A in 4, 6, 6b, 7a, 8, 8a, 10. The recorded time on these is far below the 30 minutes on each side
   which the owner requires (section 1), so none of them can be listed as an open question on the strength of this file.

## 1. Log
| Attempt | Start | End | Side, model | Outcome |
|---|---|---|---|---|
| 1 | 22 Dec 23:44 | 23 Dec 00:06 | reading; both sides, Sacks and Miller | proof of not B (sections 2-4), written up 00:06-00:07 |
| 2 | 23 Dec 00:07 | 00:10 | mainly not B, Laver | stops at a conflict between two kinds of splitting (section 6) |
| 3 | 23 Dec 00:10 | 00:12 | literature, then both sides, t > aleph1 | SPR refuted; obstructions to hereditarily separable examples (sections 7.1, 7.3) |
| 4 | 23 Dec 00:12 | 00:15 | not B, Hechler and 7b | Hechler settled (section 5); 7b not |
| 5 | 23 Dec 00:15 | 00:16 | B, t > aleph1 | the rule with KC (section 7.2) |

Total from the first to the last reading of the clock before the final write-up: 32 minutes, of which about 3 on the Laver models and about 6 on t > aleph1 and 7b.

Attempt 1 went through these stages, kept here because the failures say why the final construction has its shape.
* *All points split at each stage* (the LS space and its relatives). Restrict to level 2 of such a space: it is 2^omega x 4 with reals c_p in 4^omega (p in 2^omega) such
  that for every countable D and all but countably many limits p of D, c_p takes all four values on the levels at which D leaves p. If c_p is a Borel function of p, a perfect set on which
  the pair (value on the left, value on the right) is constant shows that only two values can be guaranteed. In iterated Sacks and Miller extensions a fusion for the pair (p, c_p), followed by
  pressing down on aleph2 many stages, appears to give the same for every function p -> c_p. HEURISTIC (not written out). So I looked for spaces of weight aleph1 instead.
* *Finitely or countably many points split at each stage* over a compact metrizable space. By the Lemma of section 3 of `property-B.md` unsplit points give convergent sequences when c > aleph1.
* *A closed set split at each stage, everything metrizable.* This works. The two needs conflict: the closed set must contain the (new) limit points which have to be split, and must not
  contain the countable sets D that have to accumulate at both halves. Thin closed sets given by the Laver property resolve the conflict.
* *First version:* all D with a uniform rate of accumulation bounded by a guessed function. This needs d = aleph1, so it covers Sacks and not Miller. *Second version (below):* finite "fans" guessed
  infinitely often, and random colours. This needs only that the reals of an intermediate model are nonmeagre.

## 2. The construction
### 2.1 Notation
Points of K will be elements of 2^{omega1}. For omega <= b < omega1 let X_b be the set of restrictions to b; X_b is a closed subset of 2^b, X_omega = 2^omega, X_{b+1} is contained in X_b x 2 and
maps onto X_b, and X_b is the inverse limit at limits b. K = X_{omega1}. All restriction maps are onto.
Along with X_b we have a finite-to-one function e_b: b -> omega, *coherent*: e_b and e_{b'}|b differ at finitely many places for b < b'. Put L_b(N) = {x < b : e_b(x) < N}, a finite set.
Order b in type omega by x <_b y iff (e_b(x), x) is lexicographically before (e_b(y), y). For distinct p, q in X_b let D_b(p,q) be the <_b-least coordinate at which they differ.
D' is the set of accumulation points of D.

*Fans.* A fan of index k at stage d is F = (N, E, H) with N > k, E and H sets of functions from L_d(N) to 2, E contained in {x|L_d(N) : x in X_d}, such that for every t in H there are at least k
coordinates x in L_d(N) with e_d(x) >= k at which some member of E leaves t (that is, x is <_d-least with ε(x) != t(x), for some ε in E).
A set D in X_d *realises* F if p|L_d(N) is in H for all p in D', and every member of E is the restriction of a point of D.

**2.2 Lemma.** Every D in X_d realises a fan of each index k. *Proof.* If p is in D' then points of D leave p at infinitely many coordinates. So there is N_p for which k coordinates x with e_d(x) >= k
occur, witnessed inside L_d(N_p); the same N_p works in a neighbourhood of p. By compactness of D' some N works for all p in D' (a larger N remains good). Take E, H to be the restrictions of D and D'. QED

### 2.3 What is guessed
A *response* at stage d is a pair (v, Z): v(k) is, for each k, a pair of fans (F_k^0, F_k^1) of index k at stage d, and Z is a closed subset of X_d. A *challenge* at stage d consists of two countable subsets D^0, D^1 of X_d and a
point x of X_d. The response *meets* the challenge if
(i) for infinitely many k, D^0 realises F_k^0 and D^1 realises F_k^1; (ii) x is in Z; (iii) |{z|L_d(N) : z in Z}| <= f(N) for all N.
Here f = f_d is a function with values >= 1 tending to infinity, which is defined explicitly from (X_b, e_b : b <= d), from the earlier responses and from v (2.5).
[R] A *run* is a sequence (X_b, e_b, f_b, c_b, g(b)), omega <= b < omega1, which obeys 2.1 and 2.5, with (J) at every stage for every system announced so far; at limits X_b is the inverse limit and e_b is any coherent finite-to-one function for which (J) holds.
By 2.5 and 2.6 every partial run can be continued with any prescribed response, so runs exist. The choices (rates f_b, colourings c_b, functions e_b) are part of the run.
**FG.** There is a run such that for all f: omega1 -> 2 there are stationarily many limit d for which g(d) meets the
challenge coded by f|d. (Fix a coding by which f|d codes two sequences in X_d of length d, that is D^i = {y^i_x|d : x < d}, and a point of X_d.)
All the maps involved are Borel at each countable stage, so FG has the form of a parametrized diamond, except that the requirement (iii) on the response at d depends on the run below d.

### 2.4 Promises
Write (d,j), j < 2, for the system of fans F_k = (N_k, E_k, H_k) given by the j-th part of the response at stage d; it is announced at stage d. For b >= d and p in X_b with p|L_d(N_k) in H_k let M_b^k(p) be the set of x in L_d(N_k) with e_d(x) >= k such that
some ε in E_k satisfies: ε leaves p|d at x, and *every* q in X_b with q|L_d(N_k) = ε satisfies q(y) = p(y) for all y in L_b(N_k) \ d.
Let r_b(k) = r_b^{d,j}(k) be the least size of M_b^k(p) over all these p (infinity, or k, if there are none), and s_b(k) = |L_b(N_k) \ d|. The promise is:
**(J)** log r_b(k) / log k has lower limit at least 1, and s_b(k)/log k tends to 0, as k tends to infinity.
At b = d it holds, since r_d(k) >= k and s_d(k) = 0.

**2.4.1 Lemma.** Suppose that (J) holds at all b with d <= b < omega1. Let D be a subset of K such that D|d realises F_k for infinitely many k. Then every p in K with p|d in (D|d)' is in D'.
*Proof.* Let A be a finite set of coordinates and take b > d containing A. For large k, A is contained in L_b(N_k), e_d < k on A cap d, and r_b(k) > 0. Take such k with D|d realising F_k. Then p|L_d(N_k) is in H_k, so there is x in M_b^k(p) with some ε.
There is q in D with q|L_d(N_k) = ε. So q agrees with p on A \ d by the definition of M, and on A cap d because q|d leaves p|d at x and e_d(x) >= k. And q != p. QED

### 2.5 Successor step
At stage b we have countably many systems (d,j), d <= b, including those announced at b, with (J). Choose f_b nondecreasing, tending to infinity, with values >= 1, such that for each system f_b(N_k) <= r_b(k)/8 for all but finitely many k.
(Possible: N_k -> infinity and r_b(k) -> infinity; for one system take N -> min{r_b(k)/8 : N_k >= N}, and diagonalise.) Put e_{b+1}(b) = 0.
If the response at b does not satisfy (iii), or if Z is empty, or b is not a limit, put X_{b+1} = X_b x {0}; then M does not change, s grows by at most 1, and (J) persists. Otherwise let Z be as in (iii).
For z in Z and a coordinate x put C(z,x) = {q in X_b : q agrees with z before x in <_b, q(x) != z(x)}. The nonempty sets C(z,x) which do not meet Z are the *cones*. They form a partition of X_b \ Z into clopen sets, and only finitely many cones have x in a given finite set.
For a colouring c of the cones by 0, 1 let X_{b+1} = {(q,i) : q in Z, or q is in a cone of colour i}. This is closed in X_b x 2 and maps onto X_b.

**Lemma.** For almost all c, (J) holds at b+1 for all the systems, with r_{b+1}(k) >= r_b(k)/8 for all large k.
*Proof.* Fix a system (d,j), and let k be so large that: k exceeds e_d and e_b on the finite set where they differ; N_k > 0 = e_{b+1}(b); r = r_b(k) >= 8; f_b(N_k) <= r/8. Write N = N_k, L = L_b(N).
(1) *If x is in M_b^k(p), with ε, and q in X_b extends ε, then D_b(p,q) = x.* Coordinates below d where p, q differ are x and others after x in <_d, so they have e_d >= e_d(x) >= k; hence e_b = e_d there, or, if e_d >= N, both are as large, and x is first among them
in <_b too. Coordinates in b \ d where they differ have e_b >= N > e_b(x).
(2) Let p in X_b, and let x* be the <_b-largest coordinate at which some point of Z leaves p (x* = infinity if p is in Z). For x in M = M_b^k(p) there are four cases. (a) x after x*: q lies in the cone of p. (b) x = x*: at most one x. (c) x before x* and C(p,x) meets Z:
choosing a point of Z in each of these sets gives points with different restrictions to L, so there are at most f_b(N) <= r/8 such x. (d) x before x* and C(p,x) is a cone, the same as C(z,x) for a point z of Z that leaves p at x* (or z = p); all q in X_b extending ε are in it.
(3) Suppose that (p,i) is in X_{b+1}. If x is of type (a), all (q,i') in X_{b+1} with q extending ε have i' = i, as i is the colour of the cone of p. The same holds for x of type (d) if the cone C(p,x) has colour i. So these x are in M_{b+1}^k((p,i)). If there are at least r/8 of type (a) we are done.
Otherwise there are at least r - r/8 - r/8 - 1 >= r/2 of type (d).
(4) For z in Z and a function π from L \ d to 2 let Q(z,π) be the set of x in L_d(N) with e_d(x) >= k such that C(z,x) is a cone and some ε in E_k leaves z|d at x while all q in X_b extending ε agree with π on L \ d. This depends only on z|L and π, so there are at most f_b(N) 2^{s_b(k)} such sets.
Its members give different cones. For p as in (3), with z as in (d) and π = p|(L \ d), the set of x of type (d) is an initial part of Q(z,π) in the order <_b: z and p agree before x*, and the coordinates up to x in <_d are, by the choice of k, before x* in <_b.
So it suffices that for each Q(z,π) with at least r/2 members, each colour occurs at least r/8 times among the first ceil(r/2) of them.
By Hoeffding's inequality this fails for a given set with probability at most 2 exp(-r/16). The sum over k of (r/8) 2^{s_b(k)} 2 exp(-r_b(k)/16) converges, by (J). So for each system, almost surely, the statement holds for all large k. There are countably many systems. QED
The choice of c can be made in a definable way (c Borel in the data), but this is not needed when the construction is done in a model with a fixed well-ordering of its reals.

### 2.6 Limit step
Let b be a limit > omega, b_i increasing to b, (S_i) an enumeration of the systems announced before b (each system occurs; S_i announced before b_{i+1}, by repeating or delaying). Define e_b = e_{b_0} on b_0 and e_b(x) = max(e_{b_{i+1}}(x), h_i) for b_i <= x < b_{i+1}, with h_0 < h_1 < ... chosen by
recursion. Then e_b is finite-to-one and coherent with the earlier functions. Choose h_i larger than all values which e_{b_{i+1}} and e_b take at the finitely many places x < b_i where they differ (this depends only on h_l, l < i), and larger than N_k for all k < m_i, for the systems S_0, ..., S_i, where m_i is such that for k >= m_i and each of these systems
r_{b_{i+1}}(k) >= k^{1 - 2^{-i}} and s_{b_{i+1}}(k) <= 2^{-i} log k.
**Lemma.** (J) holds at b. *Proof.* Fix a system S_l, announced at d, and k. Let i be the largest index such that L_b(N_k) meets [b_i, b_{i+1}). Suppose first that i >= l. As e_b >= h_i on this interval, N_k > h_i, so k >= m_i.
Also L_b(N_k) is contained in L_{b_{i+1}}(N_k): on the interval e_b >= e_{b_{i+1}}, and below b_i the places of difference have both values less than h_i < N_k. So M_b^k(p) contains M^k_{b_{i+1}}(p|b_{i+1}) (fewer coordinates have to agree, and points of X_b restrict to points of X_{b_{i+1}}).
Hence r_b(k) >= k^{1 - 2^{-i}} and s_b(k) <= 2^{-i} log k. If i < l, then L_b(N_k) is contained in b_l', l' = l+1, and for all large k in L_{b_{l'}}(N_k); so the bounds at the fixed stage b_{l'} apply. As the values k with i(k) <= any fixed bound are governed by finitely many earlier stages, (J) follows. QED
At b = omega let e_omega(n) = n. This completes the construction; K depends only on the run.

### 2.7 Theorem. FG implies that K is a hereditarily separable, completely normal compact Hausdorff space of weight aleph1, infinite and without nontrivial convergent sequences. So FG refutes A and B.
*Consequence (*).* Let D^0, D^1 be countable subsets of K and x a point of K. Enumerate D^0, D^1 (with repetitions) in type omega1 so that all members occur before omega. By FG there are stationarily many d such that the response at d meets the challenge (D^0|d, D^1|d, x|d); for these d, by 2.4.1,
**p|d in (D^j|d)' implies p in (D^j)', for all p in K and j < 2, and x|d is in Z_d**, where Z_d was used in the successor step, as (iii) holds.
* *No convergent sequence.* Let D = {d_n} be infinite and converge to x, x not in D. Choose d as in (*) so large that d_n|d != x|d for all n (countably many conditions). Then x|d is in (D|d)', and x|d is in Z_d, so X_{d+1} contains (x|d, 0) and (x|d, 1). Let p in K extend the one which is not x|(d+1). By (*) p is in D', but
  D' = {x}. Contradiction. K is infinite since it maps onto 2^omega.
* *Hereditarily separable.* Otherwise there is y: omega1 -> K with y_x not in the closure of {y_w : w < x}. For club many d: whenever A is a basic clopen set given by finitely many coordinates below d and y_x is in A for uncountably many x, then {y_w|d : w < d} cap A is infinite (enlarge d countably often; uncountably many distinct points of K in A have infinitely
  many distinct restrictions to some countable ordinal). For such d only countably many x have y_x in some A of this kind which contains only countably many y_w. So there is x >= d such that y_x|d is an accumulation point of {y_w|d : w < d}. Use FG for y (in both places) to choose such d with infinitely many fans realised by {y_w|d : w < d}. By 2.4.1, y_x is in the closure of {y_w : w < d}. Contradiction.
* *Completely normal.* Let A, B be separated, C and E countable dense subsets of A and B. Choose d as in (*) for D^0 = C, D^1 = E, and so large that c|d != e|d for all c in C, e in E. Claim: A|d and B|d are separated in X_d. Suppose a in A and a|d is in the closure of B|d, which is the closure of E|d. If a|d is in (E|d)', then a is in cl E = cl B, a contradiction.
  Otherwise a|d = e|d for some e in E. This is in the closure of A|d, so of C|d. If e|d is in (C|d)' then e is in cl C = cl A, a contradiction. Otherwise e|d = c|d for some c in C, a contradiction. The other half is symmetric. X_d is metrizable, so A|d, B|d are contained in disjoint open sets, whose preimages separate A and B.
* *A.* A hereditarily separable compactum is countably tight. An infinite sequential compactum has a nontrivial convergent sequence. QED

**Diamond implies FG** (PROVED HERE). Under diamond f|d is guessed exactly at stationarily many d. Given the guessed (D^0, D^1, x), let v(k) be fans of index k realised by D^0, D^1 (2.2), and Z = {x}.

## 3. FG in countable-support iterations
MHD = Moore, Hrusak, Dzamonja, arXiv math/0608641; I read section 6 (Theorem 6.6 and Lemmas 6.8-6.12 with their proofs) for this.

**Theorem.** Let V satisfy CH and let P be the countable-support iteration of length omega2 of Borel posets Q_a, each equivalent to (two-atom algebra without 0) x Q_a, with P proper. Suppose that for W_1 = V^{P_{omega1}} and W_2 = V^{P_{omega2}}
(a) the pair (W_1, W_2) has the Laver property: for h in omega^omega cap W_1, y in W_2 with y <= h, and f in W_1 tending to infinity with values >= 1, there is S in W_1 with |S(n)| <= f(n) and y(n) in S(n) for all n;
(b) omega^omega cap W_1 is nonmeagre in W_2. Then W_2 satisfies FG, hence not A and not B.
*Proof.* As in MHD 6.8-6.11 write P_{omega1} = P0 * T, where P0 uses the conditions with trivial first coordinates and T is a tree of height omega1 of countable sequences, nowhere ccc, adding no reals; and P = P0 * (T x P'), where P' is the rest of the iteration, the same whether computed in W^0 = V^{P0} or in W_1 = W^0[t]
(MHD 6.9). T adds no reals over V_1 = W^0[G'] either: by the proof of MHD 6.9 it adds no new P'-names of reals. So W_1 and W^0 have the same reals, and W_2 = V_1[t] and V_1 have the same reals and the same countable sequences of ordinals.
In W^0 the CH holds (CH and proper Borel posets, length omega1). Let (r_i), i < omega1, in W^0 enumerate the reals of W^0, and for each s in T let h_s: omega1 -> T enumerate a maximal antichain above s [R]. Define g in W_1 by: g(d) = r_i if h_{t|d}(i) is in the branch t (0 if there is no such i; there is at most one). Read r_i as a response.
The construction of section 2 from g is carried out in W_1 (choices by the enumeration (r_i)), and each initial part of it is coded by a real of W_1, computed in W^0 from g|d.
*Each challenge at d in W_2 is met by a response in W_1.* By 2.2 let u(k) be a pair of fans of index k realised by D^0 and D^1. By (b) there is v in W_1, with v(k) in the countable set of pairs of fans of index k for all k, such that v(k) = u(k) for infinitely many k [R]. So (i) holds. Now f_d is in W_1, as it is computed from v and from the construction up to d. The function
N -> x|L_d(N) is bounded by a function of W_1, so (a) gives S in W_1 with |S(N)| <= f_d(N) and x|L_d(N) in S(N) for all N. Put Z = {z in X_d : z|L_d(N) in S(N) for all N}. So (ii), (iii) hold.
*Guessing.* Let f: omega1 -> 2 be in W_2, with T-name f' in V_1, and let C' be a T-name for a club; let s_0 in T. In W_2 the set of d such that t|d decides f'|d (f|d is in V_1, so some t|e decides it) and forces d in C' contains a club: it contains the limits in C of closure points of the function d -> least e such that t|e decides f'|d and the least member of C' above d. Choose d in it above the height of s_0 for t through s_0,
and s = t|d. So s extends s_0, decides f'|d = u and forces d in C'. The initial part g|d is decided by s, as it is computed from t|(d+1) at places below d and limits d; if necessary take d also closed under the heights of the h_{t|e}(i) with g(e) = r_i, e < d. By the previous paragraph some r_i meets the challenge coded by u. The extension h_s(i) of s forces g(d) = r_i. QED

**Remark.** MHD 6.6 itself gives the version of the theorem for iterations with cof(N) = aleph1 (for example Sacks), in this form [R]: f codes the two sequences, the point and a run; F(f|d) is the challenge with the initial run R; (D^0,D^1,x,R) is met by (v,Z) if (i), (ii) hold and Z obeys the rate computed from R and v. This Borel invariant is at most cof(N) = aleph1. The diamond sequence g is fixed first, then the run is built from g, then f codes that run. The argument with W_1 is needed for Miller, where d = aleph2.

## 4. Sacks and Miller
**4.1** The hypotheses hold for Sacks forcing and for Miller (rational perfect set) forcing over any ground model of CH.
* Both are Borel, proper, and equivalent to their product with the two-atom algebra (MHD, remark before 6.6, read).
* *Sacks.* The tail of the iteration has the Sacks property (LEAN for the ground model: `sacksIter_slalom` in `Forcing/Sacks/Localize.lean`; the same for the tail over W_1). It implies (a), and (b): every meagre set of W_2 is contained in a meagre set coded in W_1 (Bartoszynski; PUBLISHED, not read).
* *Miller.* Miller forcing has the Laver property and preserves nonmeagreness of the ground reals, and both are preserved by countable-support iterations of proper posets (LEAN [R]: `hasLaverProperty_miller`, `laver_iteration`, `miller_meagreUniformityEqAleph1In`; for the change of width and the witness see `property-B-check.md` 2.3). The second gives non(M) = aleph1 in the model
  (LEAN: the library proves the value of non(M) for 13 and 13a).
**4.2** Hence **not A and not B in B, B1, 13 and 13a**, with the hypothesis FG. The ground model of B1 and 13a has 2^aleph1 > aleph2; this is not used. In B1 and 13a the value agrees with Jones' lemma, since K is hereditarily separable. J holds in B1 and 13a because 2^aleph1 > c; for B and 13 nothing is claimed about J [R].
K has weight aleph1 = s, which is the least possible value (`property-B.md` 4.2.1).
**4.3 Leads.** The rows "power S", "plain S" of cells 10 and 12P, and cells 12 and 11, use iterations in which other posets alternate with these, or are collapsed afterwards. FG needs the splitting P0 * (T x P') for them. A collapse which adds no omega1-sequences of ordinals preserves FG and K (all of 2.7 speaks of subsets of omega1),
so the rows obtained by such a collapse follow from the uncollapsed ones. I did not check the alternating iterations.
**4.4 What the Laver model lacks.** (a) holds for Laver forcing. (b) fails, since non(M) >= b = aleph2 there. See section 6.

**4.5 Souslin forcing after the iteration [R].** Let S be a Souslin tree of the ground model V which is still Souslin in V[G], and s generic over V[G]. Then V[G][s] = V[s][G]. S adds no countable sequences over V or over any V[G_b], so the Sacks, Miller or Hechler poset of V[s][G_b] is that of V[G_b],
and G is generic over V[s] for the same iteration. V[s] satisfies CH. So V[G][s] is itself an extension of a model of CH by the iteration, and the theorem of section 3 applies to it. If S is not in V, it is in some V[G_a], and the same holds over V[G_a].
`realised_miller` is of this form; `realised_miller_power` is the extension of 13a without further forcing. So not A and not B in both. The models `realised_sacks` and `realised_sacks_power` come from a different, short iteration, and are not covered; their rows (cell 12P, power T and plain T) are realised by B1 and B, which are.

## 5. Hechler models: LS holds
Hechler forcing in the library (`HechlerIteration/Poset.lean`): conditions (s,φ), s in omega^{<omega}, φ: omega^{<omega} -> omega; (t,ψ) <= (s,φ) if t extends s, ψ >= φ, and t(i) >= φ(t|i) for |s| <= i < |t| (say t is *above* (s,φ)). It is Suslin ccc.

**Lemma H (PROVED HERE).** Let M be contained in M', transitive models of ZFC, c in M' a subset of omega which splits every infinite set of M, and d Hechler generic over M'. Then c splits every infinite set of M[d].
*Proof.* As Hechler forcing is Suslin ccc, d is generic over M. Let X in M be a name for an infinite subset of omega. For a stem t let F(t) in M be the set of x such that no (t,ψ) in M forces x not in X. *If x is in F(t) and φ is in M', then some (u,ψ), ψ in M, forces x in X, with u above (t,φ).* For φ in M this is the definition of F;
the statement "for all φ there is u in W above (t,φ)", with W in M the set of stems u for which some (u,ψ) forces x in X, is Pi^1_1, so it passes to M'. Then (u, max(ψ,φ)) extends (t,φ) and forces x in X.
Now let (s,φ) in M', n in omega and a colour e (c or its complement) be given. We look for u above (s,φ) and x > n of colour e with x in F(u). Note that if x is in F(t^k) for infinitely many k, then x is in F(t).
[R] Put R_m(t) = union over k >= m of F(t^k) \ F(t). Call t *good* if F(t) is infinite, or F(t) is finite and R_m(t) is infinite for every m. The set of good t is in M.
(i) Suppose that for every φ' in M some good t is above (s,φ'). By absoluteness this holds for φ. If F(t) is infinite, c splits it: take x > n of colour e in F(t), and u = t. Otherwise R_{φ(t)}(t) is an infinite set of M, so c splits it: take x > n of colour e in it, x in F(t^k) with k >= φ(t), and u = t^k, which is above (s,φ).
(ii) Otherwise some φ' in M has no good t above (s,φ'). For t above (s,φ'), F(t) is finite and some R_m(t) is finite; raise φ'(t) to m. Each member of R_m(t) is in only finitely many F(t^k), so after raising φ'(t) again F(t^k) is contained in F(t) for all k >= φ'(t). Raising φ' leaves fewer t above (s,φ'), so this is consistent.
By induction on the length F(t) is contained in F(s), a finite set, for all these t. But some extension (t,ψ) of (s,φ') forces some x > max F(s) into X, so x is in F(t). Contradiction. QED

**Theorem.** After the finite-support iteration of length omega2 of Hechler forcing over a model of CH, LS holds in its additive form. So A and B fail there, and also after forcing with a Souslin tree as in 4.5 [R].
*Proof.* For S contained in omega2 the iteration P_S along S is a complete suborder (PROVED in `property-B-check.md` 3.2), and every real is in V[G_S] for some countable S. Let c^a be the parity of the values of the a-th generic sequence, a Cohen real over V[G_a]. **Claim.** If a is not in S, then c^a splits every infinite set of V[G_S].
By induction on b <= omega2 for S cap b. For b <= a+1 it is clear, as c^a is Cohen over V[G_a]. Successor b+1, b in S, b > a: Lemma H with M = V[G_{S cap b}], M' = V[G_b]. Limit b of countable cofinality: let p in P_b, a name X in P_{S cap b} for an infinite set, n and a colour be given; let a, supp p < b' < b. In V[G_{S cap b'}] there are distinct x_m and conditions r_m of
P_{S cap b}/G_{S cap b'} forcing x_m in X. By the induction hypothesis c^a has the given colour at some x_m > n. As P_S is a complete suborder and p is in P_{b'}, r_m is compatible with p and G_{b'}. Uncountable cofinality: no new reals.
In V[G] there are aleph2 nodes t in 2^{<omega1}. [R] Enumerate them in type omega2 with restrictions first, and choose a(t) by recursion, different from all earlier values, larger than all a(t|b), and such that t and the sequence (a(t|b))_{b<|t|} have a support S' in V contained in a(t). Put c_t = c^{a(t)}.
Cover {a(t|b) : b < |t|} by a countable A in V contained in a(t) (ccc). For z with countable support S_z in V let E_z = {t : a(t) in S_z}, countable as a is injective. For t not in E_z put S = S_z u S' u A. Then a(t) is not in S, and M(z,t), with its sequence of reals, lies in V[G_S]; by the claim c_t splits its infinite sets.
*The clause on H: omega1 -> HC.* Take a name for H and a continuous chain of countable elementary submodels N in V which contain names for H and a. For d = N cap omega1 the sequence H|d has a name with support N cap omega2. If a(t) is in N then t is in N[G], so |t| < d. This holds for club many d, with this choice of the support of H|d. So LS holds, and it refutes A and B
(section 2 of `property-B.md`, which I also read as a check of the theorem "LS implies not B": I found no error). QED

**Library models.** `exists_hechler_extension` (`HechlerIteration/Model.lean`) is this iteration over CH, with the library's coded copy of Hechler forcing at each stage. `realised_hechler_power` is this extension; `realised_hechler` is followed by a Souslin tree of the ground model, so by 4.5 it is a Hechler extension of V[s] [R]. So **not A and not B in both** (cell 5, power T and plain T). The rows of cell 5 without a Souslin tree
or with a Q-set use further posets which are not Suslin; there it is a lead.

## 6. Laver models 11, 11a: attempt 2
Work with W_1 and W_2 as in section 3, for Laver forcing. The Laver property gives thin closed sets Z containing any new point. The second requirement fails: a new set D need not realise infinitely many fans of a system of W_1.
*Test case.* Let K in W_1 be a compactification of omega without convergent sequences, and D the range of a Laver real l. Laver conditions can be thinned so that the successor set A_s at each node s converges, in a given X_d, to a point q_s, and so that A_s is contained in clopen sets U_s, pairwise disjoint at a later stage.
*What works (sketch, not checked in detail).* Choose points q_s^(1) = q_s and q_s^(k+1) = lim q_{s^n}^(k) in W_1. For a stage b at which Z_b contains only finitely many of these points, l dominates the finite sets of exceptions, so for almost all j the colour of l(j) is that of q^(k)_{s0} with j = |s0| + k - 1, s0 a fixed initial part of l. So at such stages D behaves like the sequence
(q^(k)_{s0})_k, which is in W_1 and can be captured. This is a substitute for the fans.
*Where it stops.* Points x which are limits of the q_{l|j} are new, and must be split at some stage by a set Z of W_1. By genericity Z contains q_s for all nodes s of some condition. At such a stage the sets A_s (which are in W_1, and are themselves captured) should be split at q_s, while the sets l(j) in A_{l|j} require that A_s has one colour, depending on the parity of |s| for example.
If A_s is split for infinitely many s below the condition, then a stronger condition makes D one-coloured, and D does not accumulate at one of the two halves of p in D'. So the promise "all points over D' are in D'" cannot be kept for all D. This is an obstruction to this method (complete capture of every countable set), not to a space in the Laver model.
*What to try next.* (a) Keep the A_s one-coloured at these stages, and accept that the points (q_s, other colour) are lost from the closure of A_s. The set of lost points of one A_s gives a right-separated sequence of length omega1, which hereditary separability allows; one must see whether complete normality survives.
(b) For B: try to derive from two interleaved sequences l(2j), l(2j+1) a pair of separated sets without separation, for every K of W_1.

## 7. Models with t > aleph1, and 7b
### 7.1 SPR fails if there is an uncountable Q-set (PROVED HERE)
SPR says that every separable completely normal compactum has countable spread. Let A in 2^omega be an uncountable Q-set. Let Y = 2^{<omega} u A, the nodes isolated and x in A having neighbourhoods {x} u {x|n : n >= m}. Y is a locally compact separable Moore space, and it is normal because A is a Q-set. A normal Moore space is perfectly normal, so hereditarily normal.
Its one-point compactification Y u {∞} is completely normal: let H, L be separated. If ∞ is in neither set and in both closures, use Y. Otherwise one of the closures, say of L, misses ∞ (if ∞ is in H it is not in cl L); it lies in a compact open metrizable subset C of Y; separate H cap C and L in C, and add the complement of C to the open set for H. The set A is discrete and uncountable. QED
So ~E implies not SPR. As t > aleph1 gives an uncountable Q-set, SPR is false in 4, 6, 6b, 7a, 8, 8a and 10, and the plan of `property-B.md` 5.4 for these models (prove SPR) cannot succeed. A refutation of uncountable discrete sets must use that no sequence of the dense set converges. SPR remains true in the power rows (7b), but SZ fails in 7b (7.4), so the rule SPR, SZ => B gives nothing there [R].
### 7.2 Theorem (PROVED HERE). t > aleph1, J and KC imply B.
*Proof.* Let K = omega u R be a completely normal compactification of the discrete omega in which no sequence of omega converges (`property-B.md` 4.1). By J, K is countably tight, and so is R. By KC some x in R has character at most aleph1 in R. R is a closed G_delta in K, so in the compact space K the point x is the intersection of aleph1 open sets, and has character at most aleph1. The traces of its neighbourhoods on omega form a filter
with a base of size aleph1 < t = p, which contains the cofinite sets, as x is in R. It has an infinite pseudointersection, which converges to x. Contradiction. QED
So a counterexample to B in a model of J and t > aleph1 (8, 8a) gives a countably tight compactum all of whose points have character at least aleph2. KC is stated as a conjecture by Juhasz and Weiss (*On the spectrum of characters...*; I saw the statement only in a search result). Under PFA there is even a point of countable character (Dow), and this does not follow from Martin's axiom (Koszmider);
both are quoted in Dow's survey *Set-theoretic update on topology*, where I read them. In 12 this again gives B. I did not determine KC in the library models.
### 7.3 Not B for t > aleph1: what a construction must do
A counterexample has weight at least s, so weight c when c = aleph2, and must be built in omega2 steps X_a, a < omega2, each of weight at most aleph1. It cannot be hereditarily separable under MA(aleph1) (Szentmiklossy's theorem and `property-B.md` 4.2.4). At a stage of cofinality omega1 the points to be split have character aleph1.
*Splitting such a point p* needs a clopen partition of X_a \ {p} (or a continuous function to [0,1]) which splits all the at most aleph1 captured sequences converging to p. For one sequence it exists if X_a is completely normal, since X_a \ {p} is normal. For aleph1 sequences the natural poset (pairs of disjoint compact open subsets of X_a \ {p}) need not be ccc.
*Obstruction (PROVED HERE).* If X_a is the limit of a construction of length omega1 of the kind of section 2, or an LS space, such a partition does not exist: if A, B are disjoint closed noncompact subsets of X_a \ {p}, take countable dense subsets; both accumulate at p, so by capture both closures contain the whole fibre over p|d for some d < omega1, which has more than one point. So these spaces cannot be continued beyond omega1, and capture has to refer to
stages of cofinality omega1 below omega2 instead. *Missing lemma:* a condition on X_a, preserved at limits, which makes the poset ccc (or sigma-centred, for 7a), and implies that X_a is completely normal.
*Leads for A.* Dow (*Generalized side-conditions and Moore-Mrowka*, Theorem 0.1 and introduction, read) and Dow-Juhasz (arXiv 2012.02751, section 2, read) state that MA + c = aleph2 is consistent with a countably tight compactum which is not sequential. So A should take both values in the row MA(aleph1) (A holds in 12). The model is not in the library. The examples quoted there are sequentially compact, or not said to be completely normal, so nothing follows for B.
### 7.4 7b
(Here t = aleph1; 7.2 and 7.3 do not apply [R].) s = aleph2 there, so LS and FG fail (FG gives a space of weight aleph1, hence s = aleph1). Hereditarily separable counterexamples are not excluded, but by 7.3 would have to be of another kind. B does not follow from SZ here [R]: **SZ implies K** (a hereditarily separable compactum is countably tight and has countable spread, so under SZ it is hereditarily Lindelof, that is perfectly normal), and K fails in 7b (`perfect-normality.md`, sections 4 and 6). Not settled; see `property-B-3.md`.

## 8. Values

| Model | A | B | hypothesis | status |
|---|:-:|:-:|---|---|
| 1, 5a | - | - | diamond | LEAN |
| 2, 3, 5b, 9, 9a-9e, A, A1 | - | - | LS | `property-B.md`, section 2 |
| B, B1, 13, 13a | - | - | FG | PROVED HERE, sections 2-4 |
| realised_hechler, realised_hechler_power | - | - | LS | PROVED HERE, section 5 |
| 12 | + | + | PFA | LEAN |
| 11, 11a | - | ? | | section 6 |
| 7b | - | ? | | section 7.4 |
| 4, 6, 6b, 7a, 8, 8a, 10 | ? | ? | in 8, 8a B would follow from KC | section 7 |

**Rules.** Dia => FG. FG => ~A, ~B, D. C, J, KC => B. ~E => ~SPR.

## 9. What needs checking
Sections 2, 3, 5, 7.1-7.3 have been checked (`property-B-check.md`). The points where an error would have mattered most: the successor lemma in 2.5, step (4) (that the set of x of type (d) is an initial part of one of at most f_b(N) 2^{s_b(k)} sets); the coherence argument in 2.6; in section 3 that W_1 and W^0, and W_2 and V_1, have the same reals, and that f_d is in W_1; Lemma H for φ outside M.
Published facts used and not read: Laver property and preservation of nonmeagreness for iterated Miller forcing; the Sacks property implies that meagre sets are covered by ground-model ones; complete suborders in iterations of Suslin ccc posets; Szentmiklossy's theorem.

## 10. Literature
Read after attempts 1 and 2: MHD section 6 (during attempt 1, for 6.6); Dow-Juhasz, sections 1-2; Dow, *Generalized side-conditions*, introduction and section 1.1 in part; Dow's survey, the page quoted in 7.2. Searches: completely normal compacta and Martin's axiom; Moore-Mrowka and MA; minimum character of points in countably tight compacta.
I found no statement of B in the Sacks, Miller, Laver or Hechler models or under MA; these were three short searches, which support no claim about what is known.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
