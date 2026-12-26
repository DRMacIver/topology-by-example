# Parcel menger-alpha: Mp, Al, the Miller principles and small hitting

Labels: PROVED HERE (informal proof in this file), PUBLISHED (read) with the theorem number, PUBLISHED (not read) =
known from memory or from a quotation in another paper, LEAN (with the declaration), GUESS. **[2R]** after a label
means that a second reader has checked the proof (the two referee reports on this note, and the author checking
proofs first written by a referee); results without [2R] have had one reader only. Nothing in this note is claimed
to be open or new; section 7 records attempts on the undecided items. b, d, r, s, t, g, u, h and cov, non of M (meagre) and N (null) are the usual cardinals.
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
Here and below, MA* is the statement of `MillerApproximation` (LEAN, Theorems/MillerProductPrinciples.lean): for every F assigning to each sequence a = (a_n) of subsets of omega a set
F(a) of at most aleph1 functions there is d such that for every x there are a and, for every b in F(a), some n with b(n) < d(n) and x, a_n equal below b(n). "b defeats a (for d, x)"
means: for every n, b(n) >= d(n) or x and a_n differ below b(n). To refute MA* one gives F such that for every d some x has, for every a, a member of F(a) defeating a.

**2.7b Adding at least d random reals refutes MA\*.** PROVED HERE [2R]. Let lambda >= d(V) and let G be generic over V for the measure algebra of 2^(lambda x omega), with random reals
r_i (i < lambda). In V take an everywhere dominating family {d_xi : xi < d(V)} (a dominating family closed under finite modifications: every f of V is below some d_xi at every n).
Random forcing is omega^omega-bounding, so every function of V[G] is below a function of V at almost every n, hence below some d_xi at every n. Fix e : lambda -> d(V) onto, and h(n) = 2n.
In V[G] choose for each a a countable S_a in lambda with a in V[G|S_a], and let F(a) = {d_{e(i)} : i in S_a} together with all finite modifications of h (countable).
Given d, take xi with d <= d_xi everywhere and i with e(i) = xi, and let x = r_i. Let a be given. If i is in S_a, then b = d_xi is in F(a) and defeats a. Otherwise r_i is random over
V[G|S_a], which contains a, and so avoids the null set {y : y and a_n agree below 2n for infinitely many n} (measure of the n-th set: 2^(-2n); Borel-Cantelli), coded in V[G|S_a]. So x and
a_n agree below 2n for only finitely many n; let b equal d at these n and h elsewhere. Then b is in F(a) and defeats a. No hypothesis on c is used.
This covers the extensions by kappa random reals with kappa >= d(V) (not every kappa >= aleph2; corrected after the third report). Its two uses, cell 6 power S and cell 9 power S,
where c > aleph2 and 2.7 does not apply, have d(V) = aleph2.

**2.7c Product lemma.** PROVED HERE [2R]. *Suppose c = aleph2 and H(n) are finite sets, |H(n)| >= 2, such that for every aleph1 members of prod H there is a member of prod H eventually
different from all of them. Then MA\* fails.* Fix an injection c : prod H -> P(omega) and numbers h(n) increasing such that c(z) below h(n) determines z(0), ..., z(n) and conversely (blocks of
bits). List all sequences as a_alpha and all functions as d_delta (alpha, delta < omega2). From a_alpha read w_alpha in prod H: w_alpha(n) = the value at n coded by a_{alpha,n} below h(n)
(any fixed value if it codes none). Let F(a_alpha) = {max(d_delta, h) : delta <= alpha} together with all finite modifications of h. Given d = d_delta, take z in prod H eventually different from
the aleph1 functions w_alpha, alpha < delta, and x = c(z). For alpha >= delta, max(d_delta, h) defeats a_alpha. For alpha < delta: if x and a_{alpha,n} agree below h(n) then z(n) = w_alpha(n),
which happens for finitely many n; a finite modification of h equal to d there defeats a_alpha. (2.7 is the case of random reals, which are eventually different on prod 2^(2n) after recoding.)
*Application.* If an iteration of length omega2 with c = aleph2 adds, cofinally often, a branch g through a fixed finitely branching tree in prod H, and each condition can be thinned by removing one
successor of each node (any ground-model choice) to a stronger condition, then for given aleph1 members w (all in some V_alpha) a branch g added after alpha avoids the successors t^w(|t|)
above its stem, by density, so it is eventually different from each w. The measured creatures (cell 6B, Q rows) and the unmeasured creatures (cell 9, Q rows) have this property:
LEAN `IsCond.exists_thin` (CreatureQSet/Thin.lean) with `BigAt.remove` (CreatureQSet/Poset.lean: a label can be removed from a big set of labels at the cost of one in the norm), and
`Creature.subset`, `Creature.remove` (MeasuredQSet/Creature.lean). So **MA\* fails in 6B Q T, Q S and 9 Q T, Q S**.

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
* *Reflection lemma* (repaired after the third report: the earlier version assumed iterands of size aleph1, which fails for the tree poset R, and counted "aleph1 nice names of a real
  under CH", which is false for proper posets that are not ccc). PROVED HERE [2R]. *Hypotheses:* P = P_omega2 is a countable-support iteration (or a finite-support ccc iteration), P has the
  aleph2-chain condition, each V_alpha (alpha < omega2) satisfies CH, and every real and every antichain of size aleph1 of V[G] is captured before omega2. No bound on the size of the
  iterands. (In Lean the first two are `csIter_hasAleph2CC` and `csIter_ch`, from `IsPicIn`, which R satisfies.)
  *Proof.* Let D' name a set of reals. For each alpha, V_alpha satisfies CH, so there are names sigma_{alpha,i} (i < omega1) in V forced by 1 to enumerate the reals of V_alpha. For each choose a
  maximal antichain A_{alpha,i} deciding "sigma_{alpha,i} in D'"; it has size at most aleph1 and lies in some P_beta, beta < omega2; let beta(alpha) be the supremum over i. The alpha closed
  under beta form a club C. For alpha in C of cofinality omega1 every real of V_alpha lies in some V_gamma, gamma < alpha, so equals some sigma_{gamma,i}, and its membership in D is decided by the member
  of G_alpha in A_{gamma,i}. The sequence of names and antichains is in V, so D cap V_alpha is in V_alpha. For the MG hypothesis choose in addition, for the names of interval partitions in the same lists,
  antichains of conditions deciding a name (from the lists) of a witness in D, and close under these too; at alpha in the club of cofinality omega1, D cap V_alpha meets the hypothesis of MG in
  V_alpha. For aleph1 families D_xi intersect aleph1 clubs; the sequence of traces lies in V_alpha because the sequence of names is in V. All uses in 2.11 satisfy these hypotheses.
* *Generic reals at reflection stages.* PROVED HERE [2R]. Suppose, in an iteration as above, that for club many alpha of cofinality omega1 there is a stage beta >= alpha using Laver,
  Miller or Mathias forcing of V_beta, or the big-family poset of cell 4, and every iterand in [alpha, beta) is omega^omega-bounding (countable supports preserve this). Then MG holds.
  Fix the aleph1 families D_xi and alpha in the club of the reflection lemma, with T_xi = D_xi cap V_alpha in V_alpha. Since V_beta is an omega^omega-bounding
  extension of V_alpha, every interval partition P of V_beta has an interval partition Q in V_alpha each of whose intervals contains an interval of P (bound the function
  n -> end of the second P-interval after n by a function of V_alpha); so T_xi meets the hypothesis of MG in V_beta too.
  It is enough to show that the stage-beta generic real is almost contained in a member of T_xi, by density over V_beta:
  - Laver: for a condition with stem s, choose an interval partition whose k-th interval meets the successor sets of the first k nodes above the stem; a member A of T_xi containing
    infinitely many intervals meets every successor set in infinitely many points, and the condition thinned to successors in A forces the range of the Laver real almost into A.
  - Miller: the record values of the Miller real do the same (LEAN, `miller_records_grouping`).
  - Mathias: thin the second coordinate into A.
  - Big families (cell 4): if (Z, S) is a condition and the intervals I_k are windows for Z of strength k (Forcing/FilterMiller/Windows.lean: finitely many members of Z handling all
    colourings with k colours), then for A, a union of infinitely many I_k, the members of Z inside A form a big family Z'; thin the tree S as well, to the nodes s whose part above the
    stem lies in A; then (Z', S') is a condition forcing the generic set almost into A.
  - Good families (cell 4, Q rows): use the intervals that contain a member of the good family of norm at least k, and thin the tree in the same way.
  Bookkeeping: in `alternate A B` (ProperIteration/Alternate.lean) A is used at even stages and all limit ordinals are even (`mem_evens_of_isLimitOrdinal`, ProperModels/LimitStages.lean),
  and `limitMix` uses A at limits; so in the S rows beta = alpha. In the Q rows (bookkeeping only cofinal, `exists_book` in PartitionForcing/Hereditary.lean) beta is the next stage with
  the Laver, Miller or good poset, and the iterands in between are creature posets (bounding: `poset_bounding`, CreatureQSet/Proper.lean), the coding posets and Souslin-tree forcings.
  So **MG holds** in 11, 11a, 13, 13a; in cell 1 power S (Mathias, Cohen/R) and, by the S-lemma of 2.14, in cell 1 plain T and plain S (the bases have t > aleph1; third report); in cell 2B power and plain, T and S (Mathias, Mathias/R); in cell 3 power S and plain S (big
  families, Cohen/R); in all six rows of cell 4; in all six rows of 6B; in 9 Q T and Q S; in all six rows of cell 10.
  In the Mathias, Cohen/R and big, Cohen/R models the Cohen stages are not bounding; there MG is used at stages alpha which are themselves Mathias (or big-family) stages, beta = alpha.
* t <= h <= g gives MG in 4, 6, 6b, 7a, 8, 10, 12 (the numbered models with t > aleph1).
* MR in 13, 13a: LEAN. MR in B, B1: Sacks forcing preserves P-points (PUBLISHED, not read). MR in the big-family models: LEAN for the power rows (`iter_reaping`; `souslinFree_reaping` for the S row); in the plain rows Lean proves it before the collapse, and 2.14 (a) carries it over (paper; label corrected after the third report). Likewise Al, SH in `realised_laver` and MA\* in `realised_miller` are LEAN only for the iteration, and pass to the plain T row through the S-lemma of 2.14.
  MR in Miller/R and Sacks/R: R adds no subsets of omega, so preserves P-points trivially; the limit steps are those of the general P-point library (`PPoint.LimitGenerate`, LEAN);
  Miller forcing preserves P-points (PUBLISHED, not read; used by the Lean proof of `millerPrinciplesIn_miller`).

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
  subset of labels of relative measure below 1 - 1/(16C), `Creature.subset`, `Creature.remove`; take B with at most one label per node, against creatures of size at least 32C), and the
  unmeasured creatures of CreatureQSet used in cell 9, Q rows (LEAN `BigAt.remove`: one label can be removed from a big set at the cost of one in the norm; `IsCond.exists_thin` applies
  this at every node from a given level on and keeps only right labels, so the requirement that conditions use right labels is met).
  So SH fails in 6B Q T, Q S and 9 Q T, Q S as well as in the wide-tree and narrow models. [2R]
* SH is false wherever s > aleph1 or cov(N) > aleph1, and in the models covered by 2.13.

**2.14 Persistence through a collapse.** PROVED HERE. Let W be a model and K generic over W for a poset adding no new omega1-sequences (for instance an omega2-closed collapse).
(a) K adds no reals, no countable spaces and no families of size aleph1 of reals, and keeps aleph1. So MR, and the failures of MG, SH, MA\* and Al, persist from W to W[K]: an unreaped family
of size aleph1 stays unreaped; a counterexample to MG (aleph1 families) or to MA\* (the function F) has the same members, and every candidate of size at most aleph1 for which it must be
checked lies in W; an omega-hitting family without omega-hitting subfamilies of size aleph1 keeps this; a countable alpha2 space which is not alpha1 keeps both properties, which speak about
countably many sequences.
(b) If W = V[G] for an iteration P of length omega2 over a ground V with CH, and K is generic for an omega2-closed poset Q of V (not of W), then W[K] = V[K][G], and since Q adds no subsets of
size aleph1 to V, the maximal antichains of size aleph1 of each P_alpha, and hence P itself up to a dense subset, are the same in V and V[K]. V[K] satisfies CH. So every proof of this note that
works over a ground with CH by reflection to stages (2.4, 2.8-2.11, 2.12, 2.13) applies to W[K] = V[K][G] directly, and truth of MG, SH, MA\*, Al and Mp is kept too.
(b) is correct as stated, but it applies to none of the Lean plain rows (third report): the Lean collapse `collapseAleph2Poset W A` is defined in the final model W, and 14 of the
30 plain rows use no collapse but force with a Souslin tree, which adds an omega1-sequence, so (a) does not apply to them either. The two lemmas below replace (b).
(b') *Collapse in W.* PROVED HERE [2R]. Let W satisfy c = aleph2 and Q in W be closed under decreasing sequences of length at most omega1. Then a statement "for all A subset R, phi(A)",
phi first order over (R, A) with quantifiers over reals, has the same truth value in W and W[K]. Proof: Q adds no reals and keeps aleph1, aleph2, so truth goes down. Conversely let q force that A'
is a counterexample. Build in W a decreasing sequence q_alpha (alpha < omega2) below q which decides at each step one of the aleph2 pairs (formula, real parameters) for (R, A') and, when an
existential statement is forced, a witness (no new reals); use closure at limits. Let A* = {x : some q_alpha forces x in A'}; by induction on formulas, some q_alpha forces phi(A', r) iff
(R, A*) satisfies phi(r), so A* is a counterexample in W. aleph1 subsets of R are coded by one. For MG decide the reflected families D_xi*; for SH an omega-hitting H* of W contains an
omega-hitting H' of size aleph1 which one q_alpha forces inside H; for MA* decide each F(a) entirely (aleph2 dense sets; |F(a)| <= aleph1). Al concerns filters on omega; Mp for sets of reals has
the form of the scheme. In the positive cases the sequence is built below an arbitrary q, so density gives the conclusion in W[K].
*S-lemma.* PROVED HERE [2R]. Let P in W have size at most aleph1, preserve aleph1 and add no reals (for example a Souslin tree). Then each of MR, MG, MA*, SH holds in W[P] iff it holds in W.
Every set of at most aleph1 old reals in W[P] is covered by a set in W of size at most aleph1 (list the possible values, one for each condition and index). MR: an unreaped family of W stays
one; conversely cover a family of W[P], closed under finite changes, by an old family of infinite sets of size aleph1. MG true in W: for t in P let D_xi^t = {a : some t' <= t forces a in D_xi}; these
satisfy the MG hypothesis in W (all partitions are old); apply MG in W to these aleph1 families; the X obtained is almost inside a member of D_xi^t for each t, so a dense set of t' forces X almost
inside a member of D_xi. SH true in W: H^t = {B : some t' <= t forces B in H} is omega-hitting; take H'_t inside it of size aleph1 omega-hitting and H' the union; H cap H' is forced to be omega-hitting.
MA* true in W: F*(a) = {b : some t forces b in F(a)} has size at most aleph1, and a d for F* works for F. Failures in W persist: counterexamples keep their hypotheses (no new reals) and every candidate
of size at most aleph1 of W[P] is covered by an old one. Al and Mp follow through SH, Hu => Al and MR, MG, MA* => Mp; their failures persist (countable spaces, sets of reals of W and countable
sequences of open sets are old).
Use in the Lean plain rows: the ten collapse rows (filterMiller, filterMiller_noTree, mathias_noTree, bigFamilies_cohen_noTree, laver_noTree, miller_noTree, noPartition_uniformity_noTree,
partition_uniformity_noTree, noPartition_noTree, sacks_noTree) by (b'); the fourteen Souslin-pair rows (`realised_of_pair`) and the two coherent-tree rows (all_large_noTree, hechler_noTree)
by the S-lemma; the four rows with no last step (random_martin, noSouslin_narrow, noSouslin_cohen, random_keeping) by direct analysis. With (b') and the S-lemma every plain-row value of section 6
transferred from a power row stands.

## 3. Mp

**3.1 d <= r => not Mp.** PUBLISHED (read): Szewczak-Tsaban, arXiv 1603.03361, Theorems 2.7, 3.2, 3.3, proofs followed; d <= r is equivalent to the existence of a
bi-d-unbounded set. It covers CH, d = aleph1, b = d, cov(M) = c, cov(N) = c and singular d.
**3.2 add(Menger) < d => not Mp.** PUBLISHED (read): Szewczak-Tsaban-Zdomskyy, arXiv 1903.03170, Theorem 2.14 with Remark 2.18. In the Blass-Shelah model V(delta, nu)
(delta Cohen reals over GCH, then a finite-support Mathias-Prikry iteration of length nu along ultrafilters) r = u = b = nu < d = delta and add(Menger) = nu (Lemma 2.17), so Mp fails
(Theorem 2.16). With nu = aleph1, delta = aleph2 this model has MR true (2.1) and MG false (2.4: its reals are the increasing omega1-union of the reals of V(delta, xi)).
**So Mp => r = u < d = add(Menger)**, with d regular, and **MR alone does not give Mp**.
**3.3 MR + MG + MA* => Mp.** LEAN (`menger_product_of_miller`).
**3.4 Rules with c = aleph2.** Mp => r = aleph1 < d = aleph2, so b = cov(M) = cov(N) = aleph1 (2.1).

*Lemmas under u = aleph1 < d* (so under MR + MG, by 2.5). Fix an ultrafilter F with a base {F_alpha : alpha < omega1}. Menger is meant for sets of reals and their finite products;
for a sequence of open covers U^n = {U^n_k : k} of Z, each increasing in k (replace a cover by its finite unions), Z is Menger iff for every such sequence some b has Z inside the union of
the U^n_{b(n)}.

**3.5 Aleph1 functions are bounded modulo F.** PROVED HERE [2R]. Let f_alpha (alpha < omega1) be given and suppose no b has {n : f_alpha(n) <= b(n)} in F for all alpha. For increasing b
some f_alpha has {n : f_alpha(n) > b(n)} in F, hence containing some F_beta, and then g_{alpha,beta}(n) = f_alpha(min(F_beta minus n)) > b(min(F_beta minus n)) >= b(n) for all n.
So the aleph1 functions g_{alpha,beta} dominate, against d > aleph1.

**3.6 Lemma.** PUBLISHED (read): Zdomskyy, arXiv 1806.10385, Lemma 2.7 (proof read; it uses his Lemma 2.3, which he derives from Miller-Tsaban-Zdomskyy, APAL 165 (2014), Theorem 4.4,
not read, together with u = aleph1, and 3.5): *if u = aleph1 < d and Z is Menger, then for every sequence of increasing open covers U^n of Z there is b with
{n : z in U^n_{b(n)}} in F for every z in Z.* Zdomskyy's Lemma 2.3 (same provenance): *a Menger set inside a G_delta set G is covered by aleph1 compact subsets of G.*

**3.7 Lemma.** PROVED HERE [2R] from 3.6. *Let X, Y be Menger, A a sigma-compact subset of X, A = union of compact K_m, and (U^n) increasing open covers of X x Y. There are b and R containing A,
an intersection of aleph1 open sets, with {n : (x,y) in U^n_{b(n)}} in F for all x in R cap X and y in Y.*
Proof. A x Y is Menger, so 3.6 gives b with {n : z in U^n_{b(n)}} in F for z in A x Y. This set meets every F_alpha, so A x Y lies inside O_alpha = union of U^n_{b(n)}, n in F_alpha.
For each m, {y : K_m x {y} inside O_alpha} is open (tube lemma), so G_alpha = {y : A x {y} inside O_alpha} is a G_delta containing Y. By 3.6 (Lemma 2.3) Y is covered by aleph1 compact Z inside
G_alpha. For such Z and each m, K_m x Z is a compact subset of O_alpha, so some open V_m containing K_m has V_m x Z inside O_alpha; let V_{alpha,Z} be the union of the V_m. Let R be the
intersection of the V_{alpha,Z} (aleph1 sets). For x in R cap X and y in Y and each alpha, y lies in some Z of the cover, so (x,y) lies in O_alpha: the set {n : (x,y) in U^n_{b(n)}} meets every
F_alpha, so its complement is not in F, so it is in F.

**3.8 Criterion.** PROVED HERE [2R]. *Suppose u = aleph1 < d and X is Menger, and for every assignment of sets R_A containing A, each an intersection of aleph1 open sets, to the sigma-compact
subsets A of X, aleph1 of the R_A cover X. Then X x Y is Menger for every Menger Y.* Proof. Given increasing covers U^n of X x Y take b_A, R_A by 3.7 and A_xi (xi < omega1) with the
R_{A_xi} covering X. By 3.5 some b has B_xi = {n : b_{A_xi}(n) <= b(n)} in F for every xi. For (x,y) with x in R_{A_xi}, the set {n : (x,y) in U^n_{b_{A_xi}(n)}} meets B_xi, and for n in both,
(x,y) lies in U^n_{b(n)} as the covers increase. So X x Y lies in the union of the U^n_{b(n)}.

**3.9 Consequence.** PROVED HERE [2R]. *Under u = aleph1 < d, if X is Menger and has a sigma-compact A with |X minus U| <= aleph1 for every open U containing A, then X x Y is Menger for every
Menger Y.* Indeed X minus R_A has at most aleph1 points, and for each such x the set A = {x} gives R_{{x}} containing x; these aleph1 sets with R_A cover X. So the concentrated sets
(sets concentrated on a countable or sigma-compact set, which include the usual ZFC examples of Menger sets that are not sigma-compact, the d-concentrated sets) give no
counterexample to Mp under u < g.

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
* **cov(N) >= b and (c = d or non(N) <= d) => not Al.** PROVED HERE [2R]. Assume b = d (else 4.3). Partition omega into intervals I_k with |I_k| >= 2^k, and let E be the family of
  infinite B with |B cap I_k|/|I_k| -> 0. We find an omega-hitting H' inside E of size at most max(d, non(N)) <= b; then H' has no hitting subfamily of size less than b, and 4.4 gives not Al.
  *Fewer than b members of E are not hitting.* For B in E let m_B(i) be the least m with |B cap I_k| <= 2^(-i) |I_k| for all k >= m. For fewer than b sets B take an increasing m dominating
  all m_B, and k_i = m(i). Choose a(i) in I_{k_i} uniformly and independently. For each B, a(i) is in B with probability at most 2^(-i) for almost all i, so by Borel-Cantelli almost every
  selection meets B in a finite set. As fewer than b <= cov(N) null sets do not cover, one selection does this for all the given B, and {a(i) : i} is an infinite set met finitely by each.
  *An omega-hitting H' of size max(d, non(N)).* For an interval partition Q = (Q_j)_{j >= 1} of the indices k, let mu_Q be the product measure under which the sets B cap I_k are independent and
  B cap I_k is a uniformly random subset of I_k of size ceil(|I_k|/(j+1)) for k in Q_j. Every such B lies in E, and a fixed point of I_k (k in Q_j) is in B with probability at least 1/(j+1).
  Let countably many infinite A_i be given and K_i = {k : A_i meets I_k}, infinite as the I_k are finite. Let phi(n) be the least m > n such that [n, m) contains at least n members of each
  K_i, i <= n. Fix d functions g_gamma dominating omega^omega and let Q^gamma have endpoints q_0 = 0, q_{j+1} = max(g_gamma(q_j), q_j + 1). If g_gamma >=* phi, then for almost all j and all i <= q_j
  the block Q^gamma_j = [q_j, q_{j+1}) contains at least q_j >= j members of K_i. For such Q and i, the probability that B misses A_i inside the I_k, k in Q_j, is at most (1 - 1/(j+1))^j <= e^(-1/2),
  independently for different j, so mu_Q-almost every B meets every A_i in an infinite set. Measure mu_Q is an atomless Borel probability measure on a Polish space, so a set S_Q of size non(N)
  is not mu_Q-null; it then meets the conull set of B hitting all A_i. Let H' be the union of the S_{Q^gamma}, gamma < d. With c = d, or non(N) <= d, |H'| <= d = b; list it as E_beta,
  beta < b (repetitions allowed), and 4.4 applies.
* **Al => t < b = d, s < b**, and with c = d also cov(N) < b.

**4.6 Positive side.** PROVED HERE, sharpening `one_of_two_of_smallHitting` (LEAN): *if every omega-hitting family has a hitting subfamily of size less than b, then Al.* Let I be alpha2
with columns C_n in I. The sets B for which some V in I almost contains every B cap C_n form an omega-hitting family (Dow; in the Lean proof). Let G be a hitting subfamily of size < b, with
V_B for B in G, and f dominate n -> max(B cap C_n \ V_B). If {(n,m) : m >= f(n)} were not in I, some J in I^perp would lie infinitely above f with finite columns; some B in G hits J there, and
then V_B cap J is infinite, a contradiction.

**4.7 Exact form.** If b = c (in particular c = aleph2 and b > aleph1): **Al <=> HS**, where HS says every omega-hitting family has a hitting subfamily of size less than b. By 4.4 and 4.6.
In ZFC, SH + b > aleph1 => HS => Al => b = d and HS for families of size at most b.

**4.8** cov(M) does not decide Al (Hechler: SH, b = cov(M) = c = aleph2), and **Mp and Al exclude each other** (Mp => b <= r < d, Al => b = d).

## 5. Rules (ZFC)

Hu: b > aleph1, Me: d > aleph1, R: cov(M) > aleph1, C: t > aleph1, D: s = aleph1, C2: c = aleph2, Co: MA(aleph1).
*Outright* (no hypothesis on c):
* ~Hu => ~Al (4.3).  ~Me => ~Mp, ~MG, ~MA\* (3.1, 2.3, 2.6).  Mp => ~Al (4.8).  b < d => ~Al.  t = b => ~Al.  s >= b => ~Al.  cov(N) >= b and (c = d or non(N) <= d) => ~Al (4.5).
* d <= r => ~Mp (3.1); so Mp => b < d and cov(M) < d.  MR, MG, MA\* => Mp (LEAN).  MR, MG => C2 (2.5).
* SH, Hu => Al (LEAN `one_of_two_of_smallHitting`).  SH => D, SH => cov(N) = aleph1 (2.12), so ~D => ~SH.  BN => SH, MR.
* MR => ~Hu, ~R (hence ~C, ~Co), cov(N) = aleph1 (2.1).  C => MG (t <= g).  MA\* fails after adding at least d random reals (2.7b).
*With c = aleph2* (C2):
* ~D => ~Al (s = c >= b).  Hu => ~Mp and R => ~Mp (then b = d = c or cov(M) = d = c, so d <= r).  ~MR => ~Mp (r = c >= d).
* cov(N) > aleph1 => ~MA\* (2.7); in particular Co => ~MA\*.  The product lemma 2.7c.
None of these rules fixes c, and the rows of section 6 do not fix c either; each entry there states which rule it uses, and an entry from a C2-rule holds only in models of the row
with c = aleph2.

## 6. Over the 101 rows

Codes: **Z** decided outright by section 5 for every model of the row; **Z2** decided by a rule needing c = aleph2, so for every model of the row with c = aleph2 (all models named
below have c = aleph2 except cell 6 power S and cell 9 power S, kappa random reals with c = kappa > aleph2, which are treated separately, and Models 3 and 10);
**T: rows / F: rows** values proved in the models of the row named in the combinations note (pT, pS, lT, lS, QT, QS = power T, power S, plain T, plain S, Q T, Q S); **?** unknown.
Cells fix s, b, d, cov(M), non(M) (1 for aleph1, > for larger) as in the combinations note.

| Cell | MR | MG | MA* | SH | Mp | Al |
|---|---|---|---|---|---|---|
| CH (T, S) | Z T | Z F | Z F | Z T | Z F | Z F |
| t>aleph1 T | Z F | Z T | T 7a, F 6b | Z F | Z2 F | Z2 F |
| t>aleph1 S | Z F | Z T | ? | Z F | Z2 F | Z2 F |
| MA(aleph1) | Z F | Z T | Z2 F | Z F | Z2 F | Z2 F |
| 1 | Z F | T pS, lT, lS (lT, lS added after the third report: t > aleph1 in the base, S-lemma); rest ? | T pT (7b), QT (2.9), lT (2.9 for the base, S-lemma); F lS (2.7: cov(N) > aleph1, c = aleph2 in the base, kept by S); rest ? | Z F | Z2 F | Z2 F |
| 2 | Z F | no model | no model | Z F | Z2 F | Z2 F |
| 2B | Z F | T pT, lT, pS, lS; QT, QS ? | ? | Z F | Z2 F | Z2 F |
| 3 | Z F | T pS, lS; rest ? | ? | Z F | Z2 F | Z F |
| 4 | T pT, lT, pS, lS; QT, QS ? | T all six | ? | Z F | ? | Z F |
| 5 | Z F | F pT, lT (2.4); rest ? | T pT, lT, QT (2.9); rest ? | T all six | Z2 F | T all six |
| 6 | Z F | F all four (2.4) | F all four (2.7, 2.7b) | F all four (cov(N) > aleph1) | F all four | F all four |
| 6B | Z F | T all six | T pT, lT (2.10); F QT, QS (2.7c); pS, lS ? | T pT, lT, pS, lS; F QT, QS | Z2 F | T pT, lT, pS, lS; F QT, QS |
| 7 | Z F | F pT, lT (2.4); rest ? | F pT, lT (2.7); rest ? | F all six | Z2 F | Z F |
| 8 | Z F | F pT, lT (2.4); rest ? | T pT, lT (2.8); rest ? | T pT, lT, pS, lS; Q ? | Z2 F | Z F |
| 9 | F pT, lT, pS, lS; QT, QS ? | F pT, lT, pS, lS (2.4); T QT, QS | F all six | F all six | F pT, lT, pS, lS; QT, QS ? | Z F |
| 10 | T pT, lT, pS, lS; QT, QS ? | T all six | T pT, lT; rest ? | T pT, lT, pS, lS; Q ? | T pT, lT; rest ? | Z F |
| 11 | ? | Z F | Z F | F all six | Z F | Z F |
| 11P | F pT, lT; rest ? | Z F | Z F | F all six | Z F | Z F |
| 12 | ? | Z F | Z F | ? | Z F | Z F |
| 12P | T pT, lT, pS, lS; Q ? | Z F | Z F | T pT, lT, pS, lS; Q ? | Z F | Z F |

Further models of rows (variants, not in the library), each giving the other value in its row:
* Cell 5, power T and plain T: the finite-support Hechler and random iteration (6.2): Al, SH, MG, MA\*, MR, Mp all false.
* Cell 6B, plain T: aleph2 random reals over Model 11 (6.4): Al, SH, MG, MA\*, MR, Mp all false (one published step, not read).
* Cell 10, plain T: the Blass-Shelah model with nu = aleph1, delta = aleph2 (6.6): MR true, MG and Mp false, Al false.

Justifications of the entries that are not in sections 2-5:

**6.1 Al true in all six rows of cell 5.** PROVED HERE [2R]. With b > aleph1, SH gives Al (`one_of_two_of_smallHitting`). SH holds in: Hechler, power and plain T (finite-support
tame iteration, 2.12); Hechler/R, power S (countable supports, Hechler and R have (H)); Hechler with a coherent tree, plain S (a tame finite-support tail followed by forcings adding no
countable sequences); the avoiding models, Q T (Hechler and avoiding posets, all tame) and Q S (with ccc posets with countable traces, also tame).

**6.2 Al false in cell 5, power T and plain T** (a model not in the library). Iterate Hechler forcing and random forcing alternately with finite supports, length omega2, over CH (with
2^aleph1 = aleph3 for the power row). Hechler reals give b = d = aleph2, Cohen reals give cov(M) = non(M) = aleph2, random reals over every intermediate model give cov(N) = aleph2 = b, so
Al fails (4.5, c = d), SH fails (2.12), MA\* fails (2.7) and MR fails. MG fails by 2.4 (finite-support iteration of Suslin ccc posets of the ground). The posets have property K, so a Souslin tree
of the ground survives; 2.4 also removes uncountable Q-sets when 2^aleph1 = c. That s = aleph1: the ground reals stay a splitting family in a finite-support iteration of Suslin ccc posets
over CH (Judah-Shelah, "Suslin forcing", J. Symbolic Logic 53 (1988), PUBLISHED, not read; known to me as quoted in arXiv 2007.13500; a different full proof for this iteration, with Hechler at
limit stages, is Bartoszynski, arXiv math/9905115, Lemmas 2.7, 2.10, 2.11, PUBLISHED, read by the second referee, not by me).

**6.3 Cell 6.** PROVED HERE [2R]. The four rows are random-real extensions: 9e (power T) and 9d (plain T) add aleph2 random reals over a model of b = d = c = aleph2; the r/MA rows add kappa random
reals over a model of MA(aleph1) with c = aleph2, where in power S kappa is a strong limit of cofinality omega1, so c = kappa > aleph2 = b = d. In all four, cov(N) = c >= b and non(N) = aleph1 <= d
(the ground reals are non-null after adding random reals), so Al fails by 4.5 (second branch, which does not need c = d). MA\* fails: by 2.7 where c = aleph2 and by 2.7b in power S (lambda = kappa >= d).
Mp fails: b = d <= r (3.1). MG fails by 2.4 (split the random coordinates into an increasing omega1-union of proper sets; kappa has cofinality omega1). SH fails (cov(N) > aleph1).

**6.4 Cell 6B.** Al and SH true in 11a, 11 (LEAN `twoOne_of_laver`, `smallHittingIn_laver`) and in Laver/R (power and plain S): Laver and R have (H), so SH (2.12) and b > aleph1 give Al. [2R]
Al and SH false in both Q rows: the measured-creature iterations add thin generic branches cofinally (2.13), so HS fails, and with b = c Al fails (4.7). [2R]
Al false in plain T in a model outside the library: add aleph2 random reals (measure algebra) to Model 11. Random forcing is omega^omega-bounding, so d = aleph2 stays and aleph1 new
functions are bounded by aleph1 old ones, so b = aleph2 stays. (Corrected after the third report: "the old reals stay non-null" does not give non(N) = aleph1, as Model 11 has aleph2 old reals.)
The first omega1 random reals form a non-null set: a null set of the extension is coded on a countable set of coordinates, and a random real whose coordinate is below omega1 and outside that
set avoids it. So non(N) = aleph1, and s <= non(N) and cov(M) <= non(N) (a non-null set is splitting; Rothberger) give s = cov(M) = aleph1; cov(N) = aleph2 (aleph1 null sets are coded on aleph1 coordinates),
so non(M) >= cov(N) = aleph2. The measure algebra is sigma-linked, so the Souslin tree of Model 11 survives; 2^aleph1 = c = aleph2; and no uncountable Q-set by 2.4 (the reals are the increasing omega1-union of the reals of
Model 11 extended by the random reals of a part of omega2). Borel's conjecture survives: Judah-Shelah-Woodin, The Borel conjecture, Ann. Pure Appl. Logic 50 (1990), PUBLISHED, not read (known
to me as quoted in arXiv 2609.28669, proof of Theorem 2.9: random reals added to the Laver model keep the Borel conjecture). Then cov(N) = c >= b gives not Al (4.5), and 2.7, 2.12, 2.4,
3.1 give MA\*, SH, MG, Mp false; MR fails as b > aleph1. The same over 11a (2^aleph1 = aleph3) needs the original proof checked; I list only the plain row.

**6.5 MR, SH in cells 9-12P.** cov(N) = c in 9b, 9c, r/rMA, 9, 9a refutes MR and SH. 2.13 refutes SH in every model which uses wide trees, narrow posets or creatures cofinally:
all rows of cell 11, 11P power S, plain S, Q T and Q S, and 9 Q T, Q S. SH holds in B, B1, Sacks/R (2.12) and in 13, 13a, Miller/R.
In cell 9, power S (kappa random reals over a restricted Martin model, c = kappa > aleph2): r >= cov(N) = c >= d, so Mp fails (3.1), MR fails and SH fails, without c = aleph2. [2R]

**6.6 Mp, cell 10.** True in 13, 13a (LEAN). False in plain T in the Blass-Shelah model with nu = aleph1, delta = aleph2 (3.2): it has c = 2^aleph1 = aleph2, b = s = cov(M) = non(M) = aleph1
(r = aleph1 and nu has cofinality omega1), d = aleph2, a Souslin tree (Cohen reals add one and sigma-centred posets keep it), and no uncountable Q-set by 2.4; MR holds (r = aleph1) and MG fails (2.4).
[2R, given the cited analysis of the model.] The power T analogue over a ground with 2^aleph1 = aleph3 would need the Blass-Shelah analysis rechecked; it is not used here.
## 7. Items not settled, with the attempts made

**7.1 MR + MG => Mp** (equivalently, with c = aleph2: u < g => Mp; this is Question 1.2 of Zdomskyy, arXiv 1806.10385, read, and Problem 4.3 of 1903.03170, read).
* *Attempt 1: derive MA\* from u < g.* MA* fails in 6b and in every model with cov(N) > aleph1, and MR excludes both mechanisms. The natural choice a_n = x reduces MA* to escaping the
  union of c many families, which fails; so a must come from a small submodel. I could not find a combinatorial substitute for Laver's lemma, which is a statement about forcing names.
  Stopped: no way to produce the finite sets U_s from u < g alone. Next: test MA* in the big-family model (u = aleph1 < g = aleph2 by 2.11), the natural u < g model not built from Miller forcing.
* *Attempt 2: prove Mp directly.* This led to 3.5-3.9: Mp holds under u < g for every X satisfying the covering hypothesis of 3.8, in particular for the concentrated sets (3.9).
  The hypothesis must be stated with sigma-compact sets A and not with countable ones: with countable A it fails for X = 2^omega as soon as c = aleph2 and some prod H has eventually
  different members over every aleph1 members (2.7c): identify 2^omega with prod H and for A = {a_k : k} let R_A = {z : z(n) = a_k(n) for infinitely many n with some k <= n}, a G_delta
  containing A; a z eventually different from the aleph1 points of A_xi, xi < omega1, lies in none of the R_{A_xi}. What is missing is the hypothesis of 3.8 for every Menger X.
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
  countable supports, over CH: Miller gives d = aleph2 and MG; wide trees give non(M) = aleph2 and are omega^omega-bounding, so cov(M) = aleph1 (a bounding iteration adds no Cohen reals); MR needs P-point preservation by
  wide trees (halving a node's successors keeps their number tending to infinity if done along a fusion, so the Sacks-forcing proof should adapt; PUBLISHED for related tree posets P_{f,g},
  not read). MA\* fails there by 2.7c if the wide trees live in a fixed prod H (removing one successor per node keeps a wide tree), so Mp would need the route of 3.8 (7.6).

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

**7.6 Dated attempts (round of 2026-12-22/23, times UTC from `date`).** Wall-clock times are short because the reasoning was done between the two `date` calls; the
recorded time per item is far below the owner's 30 minutes on each side, so none of these items may be listed as open on this record. Items were worked in an interleaved way,
so some intervals overlap.

* *(a1) MR + MG => Mp, proof side, through a Laver-type lemma; 2026-12-22 23:53:12 to 2026-12-23 00:07:59 (with reading of Zdomskyy 1806.10385, section 2).*
  Zdomskyy's proof in the Miller model (Lemmas 2.4-2.8, read) uses u < g only through 3.5-3.7, and the model only through Lemma 2.4: finite sets U_s of ground reals with each
  name forced near U_s by almost all successors of s. Lemma 2.4 implies MA\* (as in 2.10), so it fails wherever 2.7c applies, in particular in the candidate model D below (Miller
  alternated with trees in a fixed prod H). Generalisation tried: compact sets K_s of V_alpha instead of finite U_s. For a branch g of the stage-beta tree poset one may take K_s = the body
  of the stage condition, so the lemma holds; but Zdomskyy's final step needs F = X minus R_A disjoint from K_s, that is X cap K_s inside a sigma-compact A inside X, and X cap K_s is an
  arbitrary subset of a compact set. **Stops at:** a sigma-compact subset of X around X cap K_s. Next: a version of 3.7 for A = X cap K, which needs A x Y Menger, the very question.
* *(a2) MR + MG => Mp, counterexample side, in the candidate model D; 2026-12-23 00:07:59 to 00:09:54.* D: countable-support alternation over CH of Miller forcing and the poset T_H
  of trees inside prod H whose nodes beyond the stem have successor sets of large norm (|H(n)| growing fast). MG holds (2.11), MA\* fails (2.7c), MR is not proved (the preservation of
  an ultrafilter through T_H is the gap recorded as a lead by the second referee). Test set: X = all T_H-generic branches g_beta. (The outline given here first was wrong: f was not defined on all of X, since T'_k is itself a condition and later generic
branches pass through it; repaired after the third report.) Repaired finding, PROVED HERE [2R]: *Case A, the norms tend to infinity along each condition* (as `IsCond.big` in the creature
posets of the library): X is not Menger. Choose in V nested E^0_n inside ... inside E^n_n inside H(n), norm of E^k_n between k and k+1, and U^k_m = {y : y(n) not in E^k_n for some k <= n <= m},
clopen, increasing in m. Each {U^k_m : m} covers X (a condition has successor sets of norm above k+1 from some level on, so by density each generic branch leaves E^k). Given increasing b in
V_beta with b(n) >= n, put k(n) = min{k <= n : b(k) >= n}, which tends to infinity; the tree with successor sets E^{k(n)}_n at level n is a condition, so a later generic g passes through it, and
if k <= n <= b(k) then g(n) is in E^{k(n)}_n inside E^k_n, so g is not in U^k_{b(k)} for any k. *Case B, a fixed threshold phi(n) for the norms at level n*, with d > aleph1: X is Menger
(compactness gives for each k and stem s an m_k(s) such that no tree with stem s and norms >= phi lies in the complement of U^k_m; a bound b >= m_k(s) from V_alpha catches each branch added from
alpha on infinitely often, and d > aleph1 handles the aleph1 branches of V_alpha). So the answer depends on which T_H is meant; for the creature posets of the library it is case A, so the
generic branches give no Menger counterexample directly. **Stops at:** no Menger set of branches with uncountably many points outside every
  sigma-compact-centred G_omega1 set found. Next: X = branches g_beta with beta in a set chosen so that f[X] stays non-dominating for the aleph1 functions f of each stage (diagonal
  thinning), then test 3.8 for it.
* *(b1) Mp in cell 10, power S and plain S (Miller/R), proof side; 2026-12-23 00:05:08 to 00:07:23.* MR and MG hold there (2.11), so MA\* suffices (3.3). The Lean proof of MA\* in
  the Miller model (`millerApproximationIn_miller`, Forcing/Miller/Approximation.lean, with `MillerApprox.Site.predictor`, Forcing/Miller/StagePredictor.lean) is specific to the tree
  iteration `millerTreeIteration`; it has no interface stated for tails with other iterands. Zdomskyy says his Lemma 2.4 is proved by an almost literal repetition of Laver's Lemma 14
  (Acta Math. 137 (1976), not read). R adds no reals and decides every name of a real below some condition, so in an induction on the length of the tail its coordinates add nothing to
  approximate; the Miller coordinates are those of Zdomskyy's proof. **Stops at:** Laver's Lemma 14 not available to me, so I cannot check that its induction tolerates coordinates that
  are only ccc and add no reals (in particular the step "the remainder of the iteration is equivalent to the iteration in the intermediate model", Zdomskyy's footnote 2, for R stages).
  Next: read Laver's proof and redo it with R stages, or prove the Lean predictor for `alternate`.
* *(b2) Mp in cell 4 and in 9 Q T, Q S, the MA\* route; 2026-12-23 00:07:59 to 00:11:12.* In 9 Q T, Q S MA\* fails (2.7c), so only the route of 3.8 remains (and MR there is not known:
  P-point preservation by the unmeasured creatures; 2-colourings of labels keep a big monochromatic set at each node (`BigAt.colour`), but the colour may differ between the nodes of a
  level, so the generic set {n : g(n) in E_n} is not decided level by level; this is where a P-point argument stops). In cell 4: in the big-family poset, a window of strength k + 1 minus
  one member is a window of strength k (recolour one point of the removed member with a new colour; a member monochromatic for the new colouring avoids that point, if members have at
  least two points). So conditions can be thinned to avoid one given member per window, and if the generic determines a member of each window, it is eventually different from every
  ground choice of one member per window: that is the hypothesis of 2.7c and would refute MA\*. **Stops at:** whether the generic of FilterMiller picks exactly one member of each window
  (I did not read the definition of the generic set). Next: read Forcing/FilterMiller/ and either finish 2.7c for cell 4 or find the Laver-type lemma.
* *(c1) Al false in 6B power S, plain S; 2026-12-23 00:11:12 to 00:12:08.* Alternate Laver, random forcing and R with countable supports over CH. Laver and random
  forcing preserve positive outer measure of ground sets (PUBLISHED, not read: Judah-Shelah; Bartoszynski-Judah, chapter 6), R adds no reals, and countable supports preserve this
  (PUBLISHED, not read: Shelah's preservation theorem), so non(N) = aleph1, hence s = cov(M) = aleph1 (s, cov(M) <= non(N)); b = d = c = aleph2 by Laver; cov(N) = c by the random stages;
  so Al, SH, MA\* and Mp fail (4.5, 2.12, 2.7, 3.1), and MG holds (Laver at limit stages, 2.11). A Souslin tree is destroyed by R. **Stops at:** Borel's conjecture through the
  random and R stages: arXiv 1112.4424 (Fact 2.4, read by the referee) gives it for Laver and random; the R stages enter the Laver-type lemma exactly as in (b1).
* *(c2) Al true in 6B Q T, Q S and in cell 6; 2026-12-23 00:11:12 to 00:12:08.* By 4.5 and 4.7, Al with b = c needs cov(N) < b, hence (b > aleph1) cov(N) = aleph1 under SH-type arguments, and no thin generic branches
  (2.13). In 6B Q the Q-set coding must add no Cohen reals (cov(M) = aleph1), no random reals over the intermediate models of size aleph2 in total (cov(N) < b), and no thin branches.
  The almost-disjoint coding is sigma-centred and adds Cohen reals; measure-based codings add random reals; the creature codings add thin branches. In cell 6: an uncountable strong
  measure zero set with b = c = aleph2 and cov(M) = aleph1: by Goldstern-Judah-Shelah (arXiv math/9306214, read: 0.10-0.11 and the statements 0.14-0.16) Unif(S) and b = c give
  add(M) = c, so cov(M) = c; hence in cell 6 only strong measure zero sets of size aleph1 are possible and Unif(S) fails; their constructions with uncountable strong measure zero sets
  and no Cohen reals have b = aleph1 (0.14-0.16), and Laver stages tend to make strong measure zero sets countable. **Stops at:** a coding (6B Q) or a strong measure zero set (cell 6)
  compatible with b = aleph2, (H) and cov(M) = cov(N) = aleph1; I have no candidate poset.
* *(c3) Al false in cell 5, plain S and Q rows; 2026-12-23 00:11:12 to 00:12:08.* Add random reals to the Hechler/avoiding iterations (finite supports), giving cov(N) = c = b and so not Al (4.5). What must be kept is
  s = aleph1. PROVED HERE: an omega^omega-bounding extension keeps the ground reals splitting (bound the enumeration of a new set A by a ground h, take intervals I_j each meeting A, and
  the union of the I_j, j in T, for T infinite and coinfinite in V, splits A); so random stages are harmless one at a time, but the finite-support iteration with Hechler stages is not
  bounding. **Stops at:** s = aleph1 for finite-support iterations mixing random forcing with the avoiding posets (Judah-Shelah covers Suslin posets only).
* *(d1) MG in Model 7b; 2026-12-23 00:09:54 to 00:11:12.* The ultrafilters of 7b come from `b3_exists_nonprincipal_ultrafilter_of_ch` (Examples/SigmaCentredModel7b.lean), an
  arbitrary non-principal ultrafilter of the stage model; nothing is assumed of it. A Mathias-Prikry real for U lies almost inside A only if A is in U (mod finite) (if A is in U^+ minus U,
  conditions (s, B) extend by points of B minus A). So MG at a stage needs U to meet the reflected trace of each groupwise dense family, which an arbitrary ultrafilter need not do.
  **Stops at:** MG for every choice of ultrafilters; for ultrafilters chosen to meet the traces the proof of 7.5 works, but that is a different model.
* *(d2) MG in 7b and 2B Q rows, refutation side; 2026-12-23 00:09:54 to 00:11:12.* Literature search (web, 2026-12-23): Yorioka proved g = aleph1 in the Hechler model (as quoted by Mildenberger, "On the groupwise
  density number for filters", not read in full); Brendle-Mejia, arXiv 1501.03649 (abstract read), obtain large g by finite-support template iterations, so there is no general theorem
  that finite-support iterations give g = aleph1. The criterion 2.4 is a ZFC statement once the reals are an increasing omega1-union of proper Turing ideals; in 7b the natural ideals
  (reals of V[G | A]) are not available because the Mathias-Prikry posets depend on the whole earlier generic. For the 2B Q rows (creature and tower posets), the only posets adding
  unbounded reals are the tower (Mathias-Prikry) stages, and their reals lie in a groupwise dense family only through its intersection with the tower filter, which can be empty.
  **Stops at:** neither an omega1-chain of Turing ideals nor an argument that the ultrafilters (tower filters) meet the traces.

**Corrections after the third report (2026-12-23).** 7.6 (a2), the reflection lemma in 2.11, 2.14 (b) (replaced by (b') and the S-lemma), 6.4 (non(N)), 2.7b (kappa >= d(V)), five `kind: lean`
labels in the values file, new values in cell 1 plain. The rule 'Mp, C2 => MG' had no proof here and is not used.

## 8. Suggested additions to the working list

HS (every omega-hitting family has a hitting subfamily of size < b; Al <=> HS when b = c), existence of an unbounded tower, s < b, cov(N) < b, cov(N) = aleph1, u < g,
add(Menger) = d, and ED_H (for some finite-valued H, every aleph1 members of prod H have an eventually different member; with c = aleph2 it refutes MA\*, 2.7c).

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
