# Parcel menger-alpha: Mp, Al, the Miller principles and small hitting

Labels: PROVED HERE (informal proof in this file; no second reader unless stated), PUBLISHED (read) with the
theorem number, PUBLISHED (not read) = known from memory or from a quotation in another paper, LEAN (with the
declaration), GUESS/OPEN. b, d, r, s, t, g, u, h and cov, non of M (meagre) and N (null) are the usual cardinals.
Mp: the product of two Menger sets of reals is Menger. Al: every alpha2 space is alpha1.
SH = small hitting: every omega-hitting family H of infinite subsets of omega (every countable family of infinite
sets is hit, i.e. met in an infinite set, by one member of H) has an omega-hitting subfamily of size at most aleph1.
MR, MG, MA* are the Miller reaping, grouping and approximation principles of
`SelectionPrinciples.MillerReaping/MillerGrouping/MillerApproximation`.

## 1. Model table

| Model | SH | MR | MG | MA* | Mp | Al | reason for Mp | reason for Al |
|---|:-:|:-:|:-:|:-:|:-:|:-:|---|---|
| 1, 5a | T | T | F | F | F | F | CH (LEAN) | CH (LEAN) |
| 2, 5b | T | F | F | T | F | F | cov(M)=c | b=aleph1 |
| 3 | T | F | F | T | F | F | cov(M)=c | b=aleph1 |
| 4, 8, 12 | F | F | T | F | F | F | b=d=c | t=b=c |
| 6 | F | F | T | F | F | F | b=d=c | t=b=c |
| 6b | F | F | T | F | F | F | b=d=c | t=b=c |
| 7a | F | F | T | T | F | F | b=d=c | t=b=c |
| 7b | F | F | ? | T | F | F | b=d=c | s=b=d=c |
| 9, 9a | F | F | F | F | F | F | d=aleph1 | b=aleph1 |
| 9b, 9c | F | F | F | F | F | F | cov(N)=c, so r=c | b=aleph1 |
| 9d, 9e | F | F | F | F | F | F | b=d=c | cov(N)=b=d=c |
| 10 | F | F | T | ? | F | F | cov(M)=c | b=aleph2<d |
| 11, 11a | T | F | T | T | F | T | b=d=c | SH and b>aleph1 (LEAN) |
| 13, 13a | T | T | T | T | T | F | Miller principles (LEAN) | b=aleph1 |
| A, A1 | F | F | F | F | F | F | cov(M)=c | b=aleph1 |
| B, B1 | T | T | F | F | F | F | d=aleph1 | b=aleph1 |

Sources of the entries:
* Mp false: every reason gives d <= r, then 3.1 (PUBLISHED, read). Under CH also LEAN (`TbeOp0145.not_menger_productive`).
  Mp true in 13, 13a: LEAN (`menger_product_of_miller`, `mengerProductive_of_miller`, `millerPrinciplesIn_miller`).
* Al false: section 4, PROVED HERE; under CH also LEAN (`AlphaImplications.not_twoOne`). Al true in 11, 11a: LEAN (`twoOne_of_laver`).
* SH: 2.12. MR: 2.1, 2.11. MG: 2.2-2.4, 2.11. MA*: 2.6-2.10, with 2.9b for 6b.
* The two ? are discussed in section 7; neither affects Mp or Al.

## 2. The four principles

**2.1 MR <=> r = aleph1.** PROVED HERE. MR asks for at most aleph1 infinite sets such that each x contains or misses one of them exactly.
Given an unreaped family of size aleph1, close it under removing finite sets. The converse is immediate, and r is uncountable.
*b, cov(M), cov(N) <= r.* PROVED HERE (elementary): fewer than b sets are split by one set built from a coarse interval partition,
fewer than cov(M) by a set Cohen-generic over them, fewer than cov(N) by a set random over them. So MR gives b = cov(M) = cov(N) = aleph1.

**2.2 MG <=> g > aleph1.** PROVED HERE.
(<=) Let D be one of the families in MG and G_D = {infinite b : b is almost contained in a member of D}. It is closed under almost subsets.
For an interval partition let f(n) be the end of the first interval beginning after n. Some a in D contains [n, f(n)] for infinitely many n,
so contains infinitely many intervals. So G_D is groupwise dense, and a set in the intersection of aleph1 of the G_D is as required.
(=>) Let G be groupwise dense and f a function. Choose a partition [i_k, i_{k+1}) with f(i_k) < i_{k+1}. A union of infinitely many of its
intervals lies in G and contains [i_k, f(i_k)] for infinitely many k. So G satisfies the hypothesis of MG, and a set almost contained in members of
aleph1 such G lies in all of them. Both directions respect the form in Lean (exact inclusion of intervals in the hypothesis, almost inclusion in the conclusion).

**2.3 g <= d.** PROVED HERE. For f in a dominating family let G_f be the X that miss [n, f(n)] for infinitely many n. These are
groupwise dense, and no X lies in all of them, since n -> min(X \ n) is dominated by some f. So MG => d > aleph1.

**2.4 A criterion for g = aleph1.** PROVED HERE. If the reals are an increasing union of proper subsets R_xi (xi < omega1), each closed under
join and Turing reducibility, then g = aleph1. Let G_xi be the infinite X with no infinite subset in R_xi. Every X lies in some R_xi and so not in G_xi.
G_xi is groupwise dense: given a partition (I_k) in R_eta, eta >= xi, take x not in R_eta and K = {codes of x|n : n}. Every infinite subset of K computes x.
If Z in R_xi were an infinite subset of the union of the I_k, k in K, then {k : Z meets I_k} would be an infinite subset of K in R_eta.
This is the hypothesis of `not_isQSet_of_increasing_union` (LEAN). It applies to any extension by at least aleph1 Cohen or random reals (split the index
set into an increasing omega1-union), to finite-support iterations of ground-model Suslin ccc posets (split omega2; sub-iterations of such posets are
complete suborders), and is unaffected by a final forcing that adds no reals. It gives MG false in 2, 3, 5b, 9b-9e, A, A1 and in the Hechler model.

**2.5 MR and MG together** say r = aleph1 < g. Then g <= d (2.3), and b = aleph1 (2.1). Since r < d, r = u (Aubrey; PUBLISHED, not read, quoted as
r >= min{u, d}), so u = aleph1 < g. Shelah's g <= b^+ (PUBLISHED, read the statement, math/0612353) gives g = aleph2; with u < g also g = d = c
(Blass 1990, PUBLISHED, not read), so c = aleph2. Conversely u < g with c = aleph2 gives r <= u = aleph1 and g > aleph1. So **MR + MG <=> u < g and c = aleph2**.

**2.6 MA* => d > aleph1.** PROVED HERE. If D has size aleph1 and every function is everywhere below some member of D, let F(a) = D for all a.

**2.7 c = aleph2 and cov(N) > aleph1 => not MA*.** PROVED HERE. List the sequences as a_alpha and the functions as d_delta (alpha, delta < omega2).
Let h(n) = 2n. Let F(a_alpha) consist of max(d_delta, h), delta <= alpha, and all finite modifications of h. Suppose d = d_delta works. Only aleph1 of the
alpha are below delta, so there is an x outside all the null sets {x : x and a_{alpha,n} agree below 2n for infinitely many n}, alpha < delta. For alpha >= delta the
function max(d_delta, h) defeats a_alpha; for alpha < delta a finite modification of h does. So MA* fails in 4, 6, 8, 12, 9b-9e, A, A1, and under MA(aleph1) with c = aleph2.

**2.8 MA* holds after adding Cohen reals** (2, 3, 5b). PROVED HERE. Let F be given. There is a set S of aleph1 coordinates such that F(a) lies in V[G_S]
for a in V[G_S], as CH holds there. (In Model 3, with aleph_omega Cohen reals and c = aleph_{omega+1}, the same closure works; there cov(M) = c because a function
equal on the n-th block K_n of a partition of omega in V to a Cohen real over V[G_{S_n}] meets every member of a family F = union of F_n, |F_n| = aleph_n, F_n in V[G_{S_n}].)
Let d in omega^omega be the Cohen real of a block of coordinates outside S. Any x lies in V0[d][c'] with V0 = V[G_S] and d, c' Cohen. List conditions (s_n, p_n) in V0
with |s_n| = n so that every condition has an extension in the list. For each j take a decreasing sequence below (s_n^j, p_n) deciding all of x, with result x_{n,j}, and let
a_n be a limit of the x_{n,j} for j in an infinite set J_n. Let b be in F(a) and extend a condition to some (s_n, p_n). Take j in J_n above b(n) with x_{n,j} and a_n
equal below b(n). An extension of (s_n^j, p_n) forces d(n) = j > b(n) and x = a_n below b(n).

**2.9 MA* after sigma-centred iterations which add dominating reals** (7a, 7b; also the Hechler model and the Q models of cells 1 and 5 built from Hechler,
avoiding and Laver-Prikry posets). PROVED HERE, using the standard fact that a finite-support iteration of length below (2^aleph0)^+ of sigma-centred posets is
sigma-centred. Reflect F to a stage alpha of cofinality omega1 with F(a) in V_alpha for a in V_alpha, and let d dominate V_alpha (dominating reals are added cofinally).
Any x appears by a stage beta < omega2, and the poset from alpha to beta is the union of centred sets P_k. For each k there is z_k such that no p in P_k forces
x|m != z_k|m for any m (compactness of 2^omega). Let a_n = z_{k(n)}, where k(n) takes each value infinitely often. Given p and b in V_alpha, extend p to p' deciding N
with b(n) < d(n) for n >= N. If p' is in P_k, take n >= N with k(n) = k; p' does not force x and a_n to differ below b(n). The argument is unchanged if a forcing adding
no reals (a Souslin tree) follows, since the closure point alpha is computed in the final model and x is then a real of the iteration. It uses that b > aleph1 in a
crucial way; without dominating reals (Fischer-Steprans, cell 3) I have no proof.

**2.9b MA* fails in Model 6b.** PROVED HERE, checked against `exists_ctm_model6b_st_ma_sigma_centred_nsv` (Forcing/Examples/SuslinNSVModel.lean) and
`nsvPoset`, `nsvProdPoset` (NSVGammaNDefs.lean, NSVGammaNModel.lean). Model 6b is not a sigma-centred iteration over CH: over M1 = L[c], c Cohen, it forces with the
finite-support product Q of the posets P(A, C), C a club of L (omega copies of each), and only then with a length-omega2 iteration of sigma-centred posets.
*Notation.* A = (A_xi) is the increasing omega1-tower of L. A triple (xi, alpha, k), xi < alpha < omega1, has u = A_alpha \ A_xi \ k; it is allowed for C if (xi, alpha]
misses C. A condition of P(A, C) is a pair (F0, F1) of finite sets of allowed triples whose unions u(F0), u(F1) are disjoint. A real z separates it if z contains u(F0)
and misses u(F1). For N elementary of size aleph1 and closed under countable sequences, V_N = M1[G cap N] satisfies CH (the whole forcing is ccc). Choose N_delta increasing,
delta < omega2, so that every real lies in some V_delta = V_{N_delta}.
*Lemma.* Let C be a club of L with C \ C0 countable for each club C0 of L in N. For q in P(A, C), no countable family X in V_N separates every p <= q in P(A, C).
Proof. Suppose X does. Since N[G] cap L = N cap L, elementarity gives: for every club C0 of L some club C' of L with C' \ C0 countable has q in P(A, C') and X separating all
p <= q in P(A, C'). Claim: for some g* < omega1, every p with all ordinals above g*, compatible with q (no club restriction), has q u p separated by X. Otherwise for each g
take a bad p_g with ordinals in (g, h(g)). By ccc, h is bounded by a function of L, so some club C0 of L is closed under h. Take C' for this C0 and g in C' with C' \ g inside C0.
The next point of C' lies in C0, so above h(g); hence p_g is allowed for C' and q u p_g <= q is not separated: a contradiction. Now fix xi0 above g* and the ordinals of q, and
for alpha > xi0 let p_alpha = ({(xi0, alpha, k)}, {(alpha, alpha+1, k)}) with k = k_alpha so large that p_alpha is compatible with q (u(q) is almost contained in A_xi0).
One X_n separates p_alpha for uncountably many alpha. For two of them, alpha < beta, X_n almost contains A_beta \ A_xi0 and almost misses A_{alpha+1} \ A_alpha, which is infinite and
almost contained in A_beta \ A_xi0. Contradiction.
*MA\* fails.* Let rho(a) be the least delta with a in V_delta and F(a) = all functions of V_{rho(a)} (size aleph1). Given d in V_delta, use the ccc covering lemma to cover the clubs of L
in N_delta by aleph1 clubs listed in L, and let C in L be their diagonal intersection. C is not in N_delta (else the limit points of C would be a club C0 in N_delta with C \ C0 uncountable),
so the generic of the factor (C, 0) is generic over V_delta. Let x be the union of the u(F0) over conditions (F0, F1) of that filter.
* a not in V_delta: d is in F(a), and b = d defeats a.
* a in V_delta: by the Lemma, the p separated by only finitely many a_n are dense, and this dense set lies in V_delta. Take such p in the filter. x separates p, so for almost all n,
  x and a_n differ below b(n) = (least place where a_n fails to separate p) + 1. This b lies in V_{rho(a)}. Change finitely many values to make b(n) >= d(n) where a_n separates p.
  Then b, in F(a), defeats a.
So 6b and 7a both satisfy MA(sigma-centred), c = 2^aleph1 = aleph2 and have a Souslin tree, and **these hypotheses do not decide MA***.

**2.10 MA* in 11, 11a.** PROVED HERE from Laver's lemma, PUBLISHED (read): Lemma 3.3 of Miller-Tsaban, arXiv 0910.4063, for the countable-support iteration of Laver forcing:
for a name x and p there are q <= p and finite sets U_s of reals, s in q(0) above the root, such that for every n and almost all immediate successors t of s,
q(0)_t followed by q on [1, omega2) forces x|n to agree with some member of U_s. (Zdomskyy, arXiv 1806.10385, Lemma 2.4, read, is the Miller version.)
Reflect F to alpha, let l be the Laver real of stage alpha, let N code (s, i), put d(N) = l(|s|) if s is an initial segment of l and 0 otherwise, and a_N = the i-th member of U_s.
For b in V_alpha and the node s of l at the root, almost all successors j of s exceed b(code(s, i)) for all i and make x agree with some member of U_s up to that length.
MA* in 13, 13a: LEAN (`millerPrinciplesIn_miller`).

**2.11 MG and MR in further models.**
* *Stationary generic reals.* PROVED HERE. Let a countable-support iteration of length omega2 over CH use Laver, Miller or Mathias forcing at every stage of cofinality omega1
  in a stationary set (or right after such a stage, with only forcings adding no reals in between). Then MG holds. Given aleph1 families as in MG, the stages alpha of cofinality
  omega1 at which their traces on V_alpha satisfy the hypothesis of MG in V_alpha contain an omega1-club. At such alpha: for Laver, choose an interval partition whose k-th interval
  meets the successor sets of the first k nodes above the stem; a member A of the reflected family containing infinitely many intervals meets every successor set infinitely,
  and thinning to successors in A forces the range of the Laver real almost into A. For Miller, the record values of the Miller real do the same (LEAN, `miller_records_grouping`).
  For Mathias, thin the second coordinate into A. So MG holds in 11, 11a, 13, 13a and in Laver/R, Miller/R, Mathias, Mathias/R and Mathias, Cohen/R, provided the bookkeeping puts these
  posets at such stages (I did not check the order of the iterands in the Lean constructions of the R-rows; it can always be arranged).
* *Big families* (cell 4). PROVED HERE. If (Z, S) is a condition and the intervals I_k are windows for Z of strength k (Forcing/FilterMiller/Windows.lean: finitely many members handling all
  colourings with k colours), then for A, a union of infinitely many I_k, the members of Z inside A form a big family Z' and (Z', S) is a condition forcing the generic set almost into A.
  With reflection as above, MG holds in the big-family models (cell 4, power and plain, T and S).
* t <= h <= g gives MG in 4, 6, 6b, 7a, 8, 10, 12.
* MR in 13, 13a: LEAN. MR in B, B1: Sacks forcing preserves P-points (PUBLISHED, not read). MR in the big-family models: LEAN (`FilterMiller.iter_generates`, `IsPPointIn.extend_fm`).
  MR in Miller/R and Sacks/R: R adds no subsets of omega, so preserves P-points trivially; the limit steps are those of the general P-point library (`PPoint.LimitGenerate`, LEAN);
  Miller forcing preserves P-points (PUBLISHED, not read; used by the Lean proof of `millerPrinciplesIn_miller`, not checked by me).

**2.12 SH.**
* CH => SH, trivially.
* **SH => s = aleph1.** PROVED HERE. The graphs of characteristic functions in omega x 2 form an omega-hitting family; an omega-hitting subfamily gives a splitting family.
* **SH => cov(N) = aleph1.** PROVED HERE. Let |I_k| >= 2^k be disjoint intervals and H the infinite B with sum_k |B cap I_k|/|I_k| finite. H is omega-hitting. If
  cov(N) > aleph1, a random selection a(k) in I_k gives an infinite set almost disjoint from any aleph1 given members.
* **Tame posets.** P is tame if for each name A of an infinite set there is a countable family E in V of infinite sets such that every B hitting all members of E is forced to hit A.
  PROVED HERE: (i) finite-support ccc iterations of tame posets are tame (successors: replace the countable family of names by countable families; limits of cofinality omega:
  A_n = {k : some q with q|delta_n in G puts k in A}, a P_{delta_n}-name, and the union of their families works); (ii) Cohen forcing is tame (E = {k : some q <= p puts k in A}, p in P);
  (iii) **ccc posets with countable traces are tame** (`HasCountableTraces`: every countable set A of conditions has a countable L such that every condition has the same
  compatibilities with A as some member of L). Let A be the union of the countably many antichains deciding the name, and E_p the set of k such that p is compatible with a member of A
  forcing k into the name. E_p depends only on the trace of p, so the E_q, q in L, are countably many; E_p is infinite, and if p forced the name to meet B below m, a k > m in B cap E_p would give
  a contradiction. Souslin trees and the slim orders of HechlerQSet/Slim.lean are of this kind. (iv) **Hechler forcing is tame**: let a_k = min(A \ k), call s good for k if for some j no
  (s, F) forces a_k != j, give good nodes rank 0 and s a rank if infinitely many s^i have smaller rank. Every s is ranked (otherwise some (s, F) has only unranked extensions, one of which
  decides a_k). By induction each s not good for k has a countable family which B must hit: either infinitely many s^i have families, or infinitely many are good with values j_i, and
  j_i -> infinity because s is not good; use {j_i}. If s is good for almost all k, with values j_k >= k, use {j_k}. (v) **The avoiding posets are tame** (HechlerQSet: successors avoid a
  small set, small meaning every infinite subset meets some b_xi, xi in A, infinitely). Same proof, with "infinitely many s^i" replaced by "a non-small set of s^i": a non-small set
  contains an infinite D almost disjoint from all b_xi, and D then has finite intersection with every small set, so every condition with stem s allows all but finitely many i in D.
* **Property (H).** P has (H) if for N countable elementary, B hitting every infinite subset of omega in N, and p in N, some N-generic q <= p forces B to hit every infinite subset of
  omega in N[G]. PROVED HERE: tame ccc posets have it (every condition is N-generic; the family E of a name in N can be taken in N); posets adding no reals have it (N[G] cap V = N for
  N-generic G); Sacks and Miller forcing have it (in the fusion, each new node r in N is extended inside N to force some k in B cap {k : some r' <= r puts k in A} into A).
  Laver forcing: LEAN (`laver_extension`). Countable supports preserve (H): the limit step is LEAN in general (`LaverHitting.extension_limit`, any countable-support specification);
  the successor step is the one-step property in the intermediate model.
* **Hence SH holds**, over CH (or a ground with CH and large 2^aleph1), in every finite-support length-omega2 iteration of tame posets, in every countable-support length-omega2
  iteration of posets with (H), and after a following forcing that adds no countable sequences: reflect an omega-hitting H to a stage alpha of cofinality omega1 at which H cap V_alpha
  (a set of at most aleph1 reals of V_alpha, not necessarily a member of V_alpha) hits every countable family of V_alpha, and apply tameness or (H) to the tail.
  This gives SH in 2, 3, 5b, 13, 13a, B, B1 and in the Hechler, avoiding, Cohen/R, Hechler/R, Laver/R, Miller/R and Sacks/R models. SH in 11, 11a: LEAN (`smallHittingIn_laver`).
* **2.13 Thin generic branches refute SH and HS.** PROVED HERE. Suppose an iteration of length omega2 adds, cofinally often, a branch g through a finitely branching tree T of the ground
  model (T fixed, with level sizes tending to infinity), and every condition can be thinned, removing from each node a set of successors given by any ground-model set B of nodes with at most
  one successor per node, to a stronger condition. Let H be the family of all sets of nodes with at most one successor of each node. H is omega-hitting: an infinite set of nodes
  has infinitely many parents, so one child per parent can be chosen diagonally for countably many sets. Any aleph1 members of H lie in some V_alpha, and a later branch g avoids all of them
  above its stem, by density. So {nodes of g} is hit by no member of the subfamily: SH fails, and so does HS of 4.7 (the subfamily is not even hitting).
  The hypothesis holds for: wide trees (successor counts tend to infinity, removing one successor keeps that), narrow posets (the generic sequence avoids any narrow Y added to the
  second coordinate, and the width-one sets of strings are a family H as above), and the measured creatures of MeasuredQSet (a creature keeps a creature with norm one less after removing a
  subset of labels of relative measure below 1 - 1/(16C), `Creature.subset`; take B with at most one label per node, against creatures of size at least 32C. I checked the requirement that
  conditions contain right labels only in the docstrings: removing one label keeps one of the many right labels of an evenly rich creature).
* SH is false wherever s > aleph1 or cov(N) > aleph1, and in the models covered by 2.13.

## 3. Mp

**3.1 d <= r => not Mp.** PUBLISHED (read): Szewczak-Tsaban, arXiv 1603.03361, Theorems 2.7, 3.2, 3.3, proofs followed; d <= r is equivalent to the existence of a
bi-d-unbounded set. It covers CH, d = aleph1, b = d, cov(M) = c, cov(N) = c and singular d.
**3.2 add(Menger) < d => not Mp.** PUBLISHED (read): Szewczak-Tsaban-Zdomskyy, arXiv 1903.03170, Theorem 2.14 with Remark 2.18. In the Blass-Shelah model V(delta, nu)
(delta Cohen reals over GCH, then a finite-support Mathias-Prikry iteration of length nu along ultrafilters) r = u = b = nu < d = delta and add(Menger) = nu (Lemma 2.17), so Mp fails
(Theorem 2.16). With nu = aleph1, delta = aleph2 this model has MR true (2.1) and MG false (2.4: its reals are the increasing omega1-union of the reals of V(delta, xi)).
**So Mp => r = u < d = add(Menger)**, with d regular, and **MR alone does not give Mp**.
**3.3 MR + MG + MA* => Mp.** LEAN (`menger_product_of_miller`).
**3.4 Rules with c = aleph2.** Mp => r = aleph1 < d = aleph2, so b = cov(M) = cov(N) = aleph1 (2.1).

## 4. Al

**4.1 Reduction.** PROVED HERE. Al fails as soon as there is a family J of infinite subsets of a countable set W such that I = {A : A almost disjoint from all members of J}
is alpha2 (for infinite A_i in I there is B in I with every B cap A_i infinite) but not a P-ideal. The space is W with isolated points and one further point whose neighbourhoods have
complements covered by finitely many members of J and a finite set (Hausdorff and zero-dimensional). Take W = {(n,m) : m >= n} with columns C_n and phi(n,m) = m, finite-to-one.
All members of J will be graphs of functions on omega, so C_n is in I, and I is not a P-ideal if for every f some member of J lies above f infinitely often.

**4.2 Unbounded tower => not Al.** PUBLISHED (read the statement): Nyikos, quoted in Miller-Tsaban, arXiv 0910.4063. PROVED HERE directly: let T_xi (xi < b) be almost decreasing
with n -> next(T_xi, n) = min(T_xi \ n) unbounded, and J_xi = {(n, next(T_xi, n))}. Let A_i in I be infinite. The T_xi have no pseudo-intersection, so for one xi all phi(A_i) \ T_xi are
infinite. Let B be the union of the A_i cap phi^{-1}(omega \ T_xi) minus finite sets F_i. For gamma >= xi, J_gamma cap B is finite because T_gamma \ T_xi is. For gamma < xi choose the F_i to work
for these fewer than b many gamma.

**4.3 t = b or b < d => there is an unbounded tower.** For b < d: Miller-Tsaban, Lemma 2.2 (PUBLISHED, read). For t = b and b = d: PROVED HERE. Let f_xi (xi < b) be dominating and build
T_xi inside a pseudo-intersection of the earlier ones (possible as xi < t) so thin that next(T_xi, .) is not dominated by f_xi. If g bounded all next(T_xi, .), take f_xi >=* g: contradiction.
**So Al => aleph1 <= t < b = d.** In particular b = aleph1 refutes Al.

**4.4 Theorem.** PROVED HERE. Suppose b = d and some omega-hitting family {E_beta : beta < b} has no *hitting* subfamily of size less than b (hitting: every infinite set meets some member
infinitely). Then Al fails.
Proof. Let f_beta (beta < b) be a dominating scale, strictly increasing mod finite, with f_beta(n) >= n. For gamma < b choose A_gamma infinite and almost disjoint from all E_beta, beta < gamma,
and J_gamma = {(n, min(A_gamma \ f_gamma(n)))}. Given infinite A_i in I, replace each one with infinite intersection with a column by that intersection X_i. The others lie, mod finite,
below one f_{beta0}. Take beta with E_beta hitting all phi(X_i), and delta > beta, beta0. For gamma >= delta, J_gamma has finite intersection with phi^{-1}(E_beta), as A_gamma cap E_beta is finite,
and with the region below f_{beta0}. Let B be the union of the X_i cap phi^{-1}(E_beta) and the other A_i, minus finite sets F_i chosen to serve the gamma < delta; F_i also contains the finite
part of A_i above f_{beta0}.

**4.5 Consequences.** PROVED HERE.
* **s >= b => not Al.** If b < d use 4.3, so let s = b = d. Let tau_j list, for m = 1, 2, ..., all binary strings of length m; so |tau_j| -> infinity and every z in 2^omega extends infinitely
  many tau_j. On the set of all strings, level n is the strings of length n. For an interval partition P let E_P be the strings sigma whose level lies in a block P_j and which extend tau_j.
  *Omega-hitting with d sets*: let P range over d partitions such that for each P0 almost all blocks of some P contain a block of P0. Thin each A_i to a sequence converging to some z_i.
  Choose P0 so that for each i almost every block P0_l has a level containing a member of A_i agreeing with z_i up to |tau_l| + 1. If P dominates P0, then P_j contains some P0_l with
  l >= j - const, and |tau_l| + 1 >= |tau_j| for large j, so E_P contains a member of A_i from block j for almost every j with tau_j an initial segment of z_i.
  *No hitting subfamily of size < s*: given fewer than s partitions, let S_{P,q} be the set of n whose tau_j (n in P_j) has q-th digit 1. Some infinite X is split by none of them,
  so along X the tau_j for P converge to a point z_P. As s <= c some z differs from all z_P, and {z|n : n in X} is almost disjoint from every E_P. Apply 4.4.
* **cov(N) >= b and (c = d or non(N) <= d) => not Al.** Assume b = d (else 4.3). For c = d use the family H of 2.12: fewer than b members are missed by a random selection on the I_{k_i},
  where k_i is chosen with g_B(k_i) >= 2^i for each of these B (dominating fewer than b functions); in general use the sets B with |B cap I_k| <= |I_k|/g(k), g -> infinity, and a nonnull set of random B for each of d partitions
  Q (density 1/(j+1) on the j-th block, each block containing at least j/2 numbers k with A_i meeting I_k): the blocks are independent with success probability bounded below, so this
  family of size max(d, non(N)) is omega-hitting.
* **Al => t < b = d, s < b**, and with c = d also cov(N) < b.

**4.6 Positive side.** PROVED HERE, sharpening `one_of_two_of_smallHitting` (LEAN): *if every omega-hitting family has a hitting subfamily of size less than b, then Al.* Let I be alpha2
with columns C_n in I. The sets B for which some V in I almost contains every B cap C_n form an omega-hitting family (Dow; in the Lean proof). Let G be a hitting subfamily of size < b, with
V_B for B in G, and f dominate n -> max(B cap C_n \ V_B). If {(n,m) : m >= f(n)} were not in I, some J in I^perp would lie infinitely above f with finite columns; some B in G hits J there, and
then V_B cap J is infinite, a contradiction.

**4.7 Exact form.** If b = c (in particular c = aleph2 and b > aleph1): **Al <=> HS**, where HS says every omega-hitting family has a hitting subfamily of size less than b. By 4.4 and 4.6.
In ZFC, SH + b > aleph1 => HS => Al => b = d and HS for families of size at most b.

**4.8** cov(M) does not decide Al (Hechler: SH, b = cov(M) = c = aleph2), and **Mp and Al exclude each other** (Mp => b <= r < d, Al => b = d).

## 5. Rules (ZFC)

Hu: b > aleph1, Me: d > aleph1, R: cov(M) > aleph1, C: t > aleph1, D: s = aleph1.
* ~Hu => ~Al.  ~Me => ~Mp.  Mp => ~Al.  b < d => ~Al.  t = b => ~Al.  cov(N) >= b and c = d => ~Al.  d <= r => ~Mp.
* SH, Hu => Al.  SH => D.  SH => cov(N) = aleph1.  BN => SH, MR.
* MR => ~Hu, ~R (hence ~C), cov(N) = aleph1.  MG => Me.  MA* => Me.  C => MG.  MR, MG, MA* => Mp.  MR, MG => c = aleph2.
* With c = aleph2: ~D => ~Al.  Hu => ~Mp.  R => ~Mp.  ~MR => ~Mp.  cov(N) > aleph1 => ~MA*.

## 6. Over the 101 rows (c = aleph2 off CH)

Codes: **Z** decided by the rules of section 5; **T: models / F: models** realised values; **?** unknown. "pT, pS, lT, lS, QT, QS" are the rows
(power, plain, Q; with a Souslin tree or with SH). A model of the combinations note is named as there. [b] marks MG values that use 2.11 and hence an ordering of the iterands
that I did not check in the Lean construction.
With c = aleph2 the rules give: MR false off cells 4, 9, 10, 11, 11P, 12, 12P; MG and MA* false in cells 11-12P; MG true when t > aleph1; MA* false when cov(N) > aleph1;
SH false when s > aleph1; Mp false off cells 4, 9, 10; Al false off cells 5, 6, 6B.

| Cell | MR | MG | MA* | SH | Mp | Al |
|---|---|---|---|---|---|---|
| CH (T, S) | Z T | Z F | Z F | Z T | Z F | Z F |
| t>aleph1 T | Z F | Z T | T 7a, F 6b | Z F | Z F | Z F |
| t>aleph1 S | Z F | Z T | ? | Z F | Z F | Z F |
| MA(aleph1) | Z F | Z T | Z F | Z F | Z F | Z F |
| 1 | Z F | T pS, lS (Mathias, Cohen/R) [b]; rest ? | T pT (7b), QT; rest ? | Z F | Z F | Z F |
| 2 | Z F | no model | no model | Z F | Z F | Z F |
| 2B | Z F | T pT, lT (Mathias), pS, lS [b]; Q ? | ? | Z F | Z F | Z F |
| 3 | Z F | T pS, lS (big, Cohen/R) [b]; rest ? | ? | Z F | Z F | Z F |
| 4 | T pT, lT, pS, lS; Q ? | T pT, lT, pS, lS (big) [b]; Q ? | ? | Z F | ? | Z F |
| 5 | Z F | F pT, lT (Hechler, 2.4); rest ? | T pT, lT, QT (2.9); rest ? | T all six; F pT, lT (Hechler + random) | Z F | **T all six; F pT, lT** |
| 6 | Z F | F all four | Z F (cov(N) = c) | F all four | Z F | **F pT, pS, lT, lS**; Q no model |
| 6B | Z F | T pT, lT (11a, 11), pS, lS [b]; Q T [b] | T pT, lT; rest ? | T pT, lT, pS, lS; F QT, QS | Z F | **T pT, lT, pS, lS; F QT, QS; F pT, lT given JSW** |
| 7 | Z F | F pT, lT (A1, A); rest ? | F pT, lT; rest ? | F all six | Z F | Z F |
| 8 | Z F | F pT, lT (5b, 2); rest ? | T pT, lT (2.8); rest ? | T pT, lT, pS (Cohen/R), lS (Cohen, trees); Q ? | Z F | Z F |
| 9 | F pT, lT, pS, lS (cov(N) = c); Q ? | F pT, lT, pS, lS (2.4); Q T [b] | F pT, lT, pS, lS; Q ? | F pT, lT, pS, lS; Q ? | **F pT, lT, pS, lS; Q ?** | Z F |
| 10 | T pT, lT, pS, lS; Q ? | T pT, lT (13a, 13), pS, lS [b]; F lT (Blass-Shelah); Q T [b] | T pT, lT; rest ? | T pT, lT, pS, lS; Q ? | **T pT, lT; F lT (Blass-Shelah); rest ?** | Z F |
| 11 | ? | Z F | Z F | F all six (wide trees, 2.13) | Z F | Z F |
| 11P | F pT, lT (9a, 9); rest ? | Z F | Z F | F all six (random; wide trees) | Z F | Z F |
| 12 | ? | Z F | Z F | ? | Z F | Z F |
| 12P | T pT, lT (B1, B), pS, lS (Sacks/R); Q ? | Z F | Z F | T pT, lT, pS, lS; Q ? | Z F | Z F |

Justifications of the entries that are not in sections 2-5:

**6.1 Al true in all six rows of cell 5.** PROVED HERE. With c = aleph2 and b > aleph1, SH gives Al (`one_of_two_of_smallHitting`). SH holds in: Hechler, power and plain T (finite-support
tame iteration, 2.12); Hechler/R, power S (countable supports, Hechler and R have (H)); Hechler with a coherent tree, plain S (a tame finite-support tail followed by forcings adding no
countable sequences); the avoiding models, Q T (Hechler and avoiding posets, all tame) and Q S (with ccc posets with countable traces, also tame).

**6.2 Al false in cell 5, power T and plain T.** Iterate Hechler forcing and random forcing with finite supports, length omega2, over CH (and 2^aleph1 = aleph3 for the power row).
Hechler gives b = d = aleph2 and Cohen reals give cov(M) = non(M) = aleph2; random reals over every intermediate model give cov(N) = aleph2 = b, so Al fails (4.5); the posets have property K, so a
Souslin tree survives; 2.4 removes uncountable Q-sets when 2^aleph1 = c. That s = aleph1: Judah-Shelah, finite-support iterations over CH of Suslin ccc posets keep the ground reals splitting
(PUBLISHED, statement read only as quoted in arXiv 2007.13500). This model is not in the library.

**6.3 Cell 6.** Al false in the four realised rows (9e, 9d, two r/MA models): they add aleph2 random reals over a model of b = c, so cov(N) = c = b (4.5).

**6.4 Cell 6B.** Al true in 11a, 11 (LEAN) and in Laver/R (power and plain S): Laver and R have (H), so SH (2.12) and b = c give Al. Al false in both Q rows: the measured-creature
iterations add thin generic branches cofinally (2.13), so HS fails, and with b = c Al fails (4.7). Al false in power T and plain T, given one citation: add aleph2 random reals to 11a or 11;
b and d stay aleph2, the old reals stay nonnull (so s = cov(M) = aleph1), cov(N) = c, a Souslin tree survives (property K), and Borel's conjecture survives random reals over the Laver model
(Judah-Shelah-Woodin, PUBLISHED, not read: recalled from memory; this is the one unchecked step).

**6.5 MR, SH in cells 9-12P.** cov(N) = c in 9b, 9c, r/rMA, 9, 9a refutes MR and SH. 2.13 refutes SH in every model which uses wide trees cofinally: all rows of cell 11, and
11P power S, plain S, Q T and Q S. SH holds in B, B1, Sacks/R (2.12) and in 13, 13a, Miller/R.

**6.6 Mp, cell 10.** True in 13, 13a (LEAN). False in plain T in the Blass-Shelah model with nu = aleph1, delta = aleph2 (3.2): it has c = 2^aleph1 = aleph2, b = s = cov(M) = non(M) = aleph1
(r = aleph1 and nu has cofinality omega1), d = aleph2, a Souslin tree (Cohen reals add one and sigma-centred posets keep it), and no uncountable Q-set by 2.4. The power T analogue would
need the Blass-Shelah analysis over a ground with 2^aleph1 = aleph3; I did not check it.

## 7. Items not settled, with the attempts made

**7.1 MR + MG => Mp** (equivalently, with c = aleph2: u < g => Mp; this is Question 1.2 of Zdomskyy, arXiv 1806.10385, read, and Problem 4.3 of 1903.03170, read).
* *Attempt 1: derive MA\* from u < g.* MA* fails in 6b and in every model with cov(N) > aleph1, and MR excludes both mechanisms. The natural choice a_n = x reduces MA* to escaping the
  union of c many families, which fails; so a must come from a small submodel. I could not find a combinatorial substitute for Laver's lemma, which is a statement about forcing names.
  Stopped: no way to produce the finite sets U_s from u < g alone. Next: test MA* in the big-family model (u = aleph1 < g = aleph2 by 2.11), the natural u < g model not built from Miller forcing.
* *Attempt 2: prove Mp directly.* With u = aleph1 (and NCF), every Menger X inside a G_delta set G is covered by aleph1 compact subsets of G (Zdomskyy, Lemma 2.3, from his reference [21],
  read as quoted). With d = aleph2 > aleph1, X x Y is Menger iff the same holds for X x Y. Given G containing X x Y, compact K inside the section G_y gives a G_delta H_K containing y with
  K x H_K inside G (tube lemma for each open set). So for each y one gets aleph1 compacta K^y_xi covering X and a G_omega1 set R_y containing y on which they all work. What is missing is that
  Y is covered by aleph1 of the R_y (weak G_omega1-concentration of Menger sets); Zdomskyy proves exactly this in the Miller model with his forcing Lemma 2.4. Stopped there.
* *Attempt 3: a counterexample.* Both known refutations are excluded: d <= r by u < d, and add(Menger) < d because, under u < g, unions of fewer than g Menger sets are Menger (as quoted by
  Zdomskyy from his reference [35], Theorem 4; not read), so add(Menger) = d = aleph2. The Blass-Shelah counterexample uses that the reals are an increasing omega1-union of proper
  submodels, which forces g = aleph1 (2.4). An omega2-length analogue needs a Menger set S of size aleph2 = d mapping with a Menger X onto [N]^infinity; I found no such S.
  Next: try the big-family model, where Laver-type lemmas may fail (7.3).

**7.2 Mp in cell 4, the Q rows of cells 9 and 10, cell 9 T, and the S rows of cell 10.** In each case MR and MG are available or nearly so, and MA* is the gap.
* Cell 4: MR, MG hold in all four big-family rows (2.11), so Mp would follow from MA*, and the model is a u < g model, so this is a case of 7.1. Attempt: a Laver-type lemma for the big
  poset. Pure decision holds (FilterMiller/Decide.lean), so for each step from a node s a pure extension decides x up to any length. The lemma needs finitely many limit points U_s for almost
  all steps; this needs a colouring of steps, while bigness controls colourings of points. Using windows (finitely many members handling all colourings with k colours) one can colour windows by
  the decided values, but steps inside a window still vary. Stopped there. Mp false in cell 4: d <= r would need r = aleph2 with b = cov(M) = aleph1; attempt: alternate the big poset with
  random forcing (countable supports); then cov(N) = c gives r = c and MR, Mp fail, but b = aleph1 and cov(M) = aleph1 need preservation of unboundedness and of "no Cohen reals" through the
  random stages, which I did not prove (the P-point argument used for the big poset is lost).
* Cell 10, Miller/R (pS, lS): MR and MG hold (2.11). MA* needs Zdomskyy's Lemma 2.4 for the mixed iteration of Miller and R. Its proof follows Laver's Lemma 14, which builds the finite U_s
  by amalgamating tail conditions over the successors of s; R adds no reals and has lower bounds for generic sequences, so I expect the proof to go through, but did not write it out.
  Second attempt: avoid R by destroying Souslin trees with a Miller-type poset; none is known to me with the needed fusion.
* Cell 10, Q rows (slalom coding with Miller): MG holds [b]. MR needs P-point preservation by the coding poset; one test (the set of levels where the generic takes value 1 in its first bit)
  is reaped by making the levels of a ground set single-successor levels, which the poset allows; I did not prove preservation in general. MA* also needs a Laver-type lemma through the coding stages.
* Cell 9: the four non-Q rows have cov(N) = c, so Mp fails there. For Mp true one needs cov(N) = cov(M) = b = aleph1, d > aleph1, non(M) > aleph1. Candidate: alternate Miller forcing with wide trees,
  countable supports, over CH: Miller gives d = aleph2 and MG; wide trees give non(M) = aleph2 and are bounding with the Sacks property, so cov(M) = aleph1; MR needs P-point preservation by
  wide trees (halving a node's successors keeps their number tending to infinity if done along a fusion, so the Sacks-forcing proof should adapt; PUBLISHED for related tree posets P_{f,g},
  not read). MA* needs the Laver-type lemma through the wide-tree stages, where finitely many successors are kept at each node; this is the point where it stops.

**7.3 Al in the remaining rows.**
* Cell 5, S and Q rows, Al false: add random forcing to the iterations. (1) The Lean preservation of an eventually splitting sequence (HechlerQSet/Preserve.lean) does not extend to random forcing:
  under CH there is an eventually splitting sequence of sets B with sum |B cap I_k| 2^-k finite, and a random selection from the I_k meets each of them finitely (PROVED HERE). (2) Taking the
  splitting sets random over countable submodels fails because Hechler stages add Cohen reals, which make the ground reals null. (3) Judah-Shelah covers Suslin posets only; countable-trace posets
  are not Suslin. They are splitting-tame (the sets E_q of 2.12(iii) also show that a set splitting all infinite E_q splits the name), so what is missing is a combination of splitting-tameness
  with the Judah-Shelah argument for random stages. For the Q rows the avoiding posets are defined from an uncountable parameter, so Judah-Shelah does not apply either.
* Cell 6, Al true: needs not Borel, cov(M) = aleph1 < b = c and cov(N) < b, so cov(N) = aleph1. All four realised rows add random reals. (1) Making a fixed set X' of size aleph1 strong measure zero
  after Laver steps by localising forcing adds Cohen reals, giving cov(M) = aleph2. (2) A ZFC proof that cov(M) = aleph1 < b and not Borel imply cov(N) >= b: I could not start it; an uncountable
  strong measure zero set with cov(M) < b is sigma-thin (`IsStrongMeasureZero.isSigmaScattered`, LEAN) but this gives no random reals. What is missing is the capturing lemma of "Constraints on the
  open cells" without its Q-set part.
* Cell 6B, Al false in the S rows: alternate Laver, random forcing and R with countable supports. Old reals stay nonnull (Laver preserves outer measure, PUBLISHED, not read; random forcing and R
  too; countable supports preserve it), giving s = cov(M) = aleph1, and cov(N) = c. Borel's conjecture through the random stages is the gap; the measure-based preservation used for the
  measured creatures suggests the same proof. Al true in the Q rows needs a Q-set coding with (H); creature codings fail by 2.13, and the Judah-Shelah coding needs d = aleph1.

**7.4 MA\* in Model 10** (c = aleph_{omega+1}, MA(aleph1), iterands of size aleph1). (1) 2.7 needs every function to have only aleph1 predecessors in the listing; with c = aleph_{omega+1} the same
F built from aleph1-sized elementary hulls requires x random over c many hulls. (2) The sigma-centred argument 2.9 needs the tail to be sigma-centred, and Model 10's iterands are only ccc of size aleph1.
Next: use the bookkeeping of Model 10 to find a stage after which the tail is a finite-support iteration of posets of size aleph1 over a model of MA(aleph1); there every such poset is sigma-centred.

**7.5 MG in Model 7b.** (1) 2.4 does not apply: the Mathias-Prikry posets of 7b depend on ultrafilters of intermediate models, so sub-iterations are not complete suborders. (2) If every
ultrafilter U_alpha meets every groupwise dense family of V_alpha (possible under CH in V_alpha: given a countably generated filter with pseudo-intersection p and a groupwise dense G, a union
of intervals each meeting p lies in G, and its intersection with p can be added), then the Mathias-Prikry real lies in every reflected family and MG holds. Whether the ultrafilters of the Lean
construction of 7b have this property I did not check.

## 8. Suggested additions to the working list

HS (hitting subfamilies of size < b), SH, existence of an unbounded tower, s < b, cov(N) < b, cov(N) = aleph1, r = aleph1, g > aleph1, r < d, add(Menger) = d, MA*, u < g.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
