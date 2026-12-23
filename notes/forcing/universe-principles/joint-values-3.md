# Joint values, third parcel: K => B, A => B, L => ~Mp

Labels: PROVED HERE (one author, **no second reader**), READ (where), MEMORY (not looked up), LEAD (not proved). "jv1", "jv2" = `joint-values-1.md`, `-2.md`; "pn-n" = `perfect-normality-n.md`; "ma-n" = `menger-alpha-n.md`. Nothing here is claimed to be new. Entries: `values-joint-3.yaml` (one rule, no model).

## 0. Doubts first, and results

1. **None of the three implications is decided.** No side had 30 minutes (section 5), so none may go on the open list on the strength of this file.
2. 2.2 (iterations which can never give L) quotes the limit theorem for "a Cohen real over N stays Cohen over N[G]" and the game characterisation of P-points from memory.
3. 2.5 uses the space of `perfect-normality.md` 10 / pn-2 6.1 with a changed choice of the splitting sets; that the changed space is still HL is the argument of pn-2 6.1, which I did not write out again.
4. The plan in 2.6 is a LEAD with two missing steps.
5. Section 3 (second sitting) leaves "MA(aleph1) => B" undecided; 3.1, 3.3, 3.4, 3.6 are proofs written once, in haste, and not read by anyone else.

| Statement | State |
|---|---|
| A => SA (rule; it was missing in the tables) | PROVED HERE, short |
| a T5 compactum of uncountable tightness contains an "indecomposable" preimage of omega1 with one point at infinity (1.3, 1.4) | PROVED HERE |
| a model of A and ~B: what every witness must look like (1.5) | PROVED HERE |
| K, X, ~B: every witness contains L-spaces everywhere, is not HS, and SA fails (1.2) | PROVED HERE |
| L, Mp, c = aleph2: neither Cohen, random nor "freely fused" reals can be the way to L (2.1, 2.2) | PROVED HERE with quoted theorems |
| every strictly positive measure puts all systems on K into case (M) of pn-12 (2.4) | PROVED HERE |

## 1. K => B and A => B

**1.1 Reductions.** *A => SA (PROVED HERE).* Let S be a countably tight compactum and (x_n) a sequence of different points without convergent subsequence. If S is sequential, each subset E of {x_n} is closed: a convergent sequence in E takes finitely many values, since otherwise it would give a convergent subsequence of (x_n). So {x_n} is an infinite closed discrete subset of a compactum, a contradiction.
So (with SA, J => B, LEAN):
* A, ~B needs ~J, hence an uncountable Q-set, 2^aleph1 = c, no O1, not BN. Only the rows with a Q-set matter.
* K, ~B needs ~J or ~SA. It also has b > aleph1 (rule).
* MA(aleph1) gives K. So **a proof of K => B would prove "MA(aleph1) => B"**, which is itself on the list (144 combinations); a model of MA(aleph1) with ~B refutes K => B. MA(aleph1) with J failing is recorded (`nsv-martin-aleph3-V`); B is not known there.

**1.2 K with 2^aleph1 > c (PROVED HERE).** *Let K and 2^aleph1 > c hold, let S be a T5 compactum and D = (d_n) a sequence in S without convergent subsequence. Then for each infinite M in D the closure cl M has countable spread, is not HS, and contains an L-space; and SA fails.*
Proof. An uncountable discrete E in the separable T5 space cl M is closed discrete in an open, so separable normal, subspace; so 2^aleph1 <= c (Jones). If cl M were HS, it would be perfectly normal by K, so first countable, and M would have a convergent subsequence. So cl M has a left-separated subspace Y of type omega1. If a subspace of Y were not HL, it would contain an uncountable right-separated set, which is also left-separated, so it would have an uncountable discrete subset. So Y is HL, and not separable after passing to a subset of type omega1. J holds by X, so SA fails, as SA, J => B. QED
So Dow's space and all its relatives (HS) are useless for K. *Needed:* a T5 compactum of countable spread in which each cl M contains an L-space. All recorded models of K with 2^aleph1 > c in which SA is not known (tool: `no-compact-s-space-*-power`, `ultrafilter-mathias-notree-power`, `ultrafilter-laver-notree-power`) are the places to look. In the other rows (2^aleph1 = c) the first part of the proof still says: no cl M is HS.

**1.3 Lemma (PROVED HERE).** *Let S be a T5 compactum, F closed in S, g : F -> omega1+1 continuous, P = g^{-1}[0,omega1) not compact. Then P has no infinite family of pairwise disjoint noncompact closed subsets P_n, each relatively open in Q = cl_P(union of the P_n).*
Proof. The sets g[P_n] are closed and unbounded in omega1 (g is perfect on P). Let C be the intersection, c_x its enumeration, and replace g by h o g, where h(v) is the least x with v <= c_x; h is continuous, and now each P_n meets each level. R = Q minus the union of the P_n is closed in P. Put V = the points of the P_n on limit levels, H = the points of R on successor levels. The closure of V in P lies on limit levels, so misses H. The closure of H in P lies in R, so misses V. By T5 there are disjoint open U containing V and W containing H. P_n minus U is closed in P, and its image is a closed subset of omega1 without limit ordinals, so it is bounded, by a_n. Take a successor b above all a_n. The sets P_n at level b are nonempty and contained in U. The level is compact, so points of different P_n accumulate at some y in Q. y is in no P_n, since these are open in Q and disjoint. So y is in H, and in the closure of U, a contradiction with W. QED

**1.4 Corollary (PROVED HERE).** *Each T5 compactum S of uncountable tightness contains a closed set P u {p}, p not in P, such that P is locally compact, countably compact, not compact, maps perfectly onto a closed unbounded subset of omega1, and any two closed noncompact subsets of P meet.* So each real continuous function on P is constant outside a compact set.
Proof. There is a free sequence (x_a) of length omega1. F = cl{x_a} is for each a the disjoint union of the closed sets cl{x_b : b < a} and G_a = cl{x_b : b >= a}; so g(x) = sup{a : x in G_a} is continuous into omega1+1, and P is not compact. If every closed noncompact P' in P contained two disjoint such sets, choose recursively A_n, B_n in B_{n-1}, disjoint, closed, noncompact. P is normal; there is an open O_n containing A_n whose closure misses B_n, and all later A_m lie in B_n. So the A_n contradict 1.3. So some P0 is indecomposable. Two points of cl P0 minus P0 would have disjoint closed neighbourhoods, whose traces on P0 are closed, not compact and disjoint. QED

**1.5 What a model of A and ~B needs (PROVED HERE).** *Let SA hold, S be T5 compact and D a sequence without convergent subsequence. Then for each infinite M in D the closure cl M contains a set P_M u {p_M} as in 1.4.* (Otherwise cl M is countably tight, and SA gives a convergent subsequence.) So the space is as far as possible from Dow's: there every closed subset is countably tight, here none of the form cl M is.
*Proof side: stop.* I looked for a contradiction between the sets P_M for a decreasing sequence M_0, M_1, ... or for a partition of D. 1.3 forbids infinitely many of them only if they are levelled by one common map g. Sets P_n with separate maps may shrink to a point, which is harmless in a T5 space (the one-point compactification of a sum of copies of omega1+1). So 1.3 gives no contradiction. No other tool was found.
*Model side: stop.* The candidate is a tree algebra as Dow's, with branches x whose spaces Y_x satisfy "each closed set is compact or contains a club", fed to the posets T(X) of the model of jv1, section 8. These posets add free sequences, so X loses countable tightness; new reals can keep D without convergent subsequences by property (H) of `menger-alpha.md` applied to b and to its complement. **What fails is T5**: after a free sequence of length omega1 has been added to a separable space, all separated pairs with uncountable discrete parts have to be separated by posets, as for a uniformising tower, but for the whole space and for 2^aleph1 many branches at once. I have no such poset. So for the model of jv1, section 8, B stays unknown, as recorded in jv1 8.3. LEAD.

## 2. L => ~Mp

**2.1 The frame (READ: ma-4, section 4; rules).** With c = aleph2, Mp gives r = aleph1 < d, so b = cov(M) = cov(N) = aleph1. L gives non(M) > aleph1 and no Souslin tree. So only the cells 4 and 9 matter. Mp is true in cell 4 (power and plain, T and S; the big-family, that is Blass-Shelah, model). There L is unknown; in the T rows it is false. **So the target is cell 4 power S or plain S, with posets against compact L-spaces added.**
There some P-point U of the ground model generates an ultrafilter at the end.
*(PROVED HERE) If U is a P-point which generates a P-point in V[G], every countable set E of reals of V[G] is contained in one null and meagre F_sigma set {x : x is almost constant on X}, X in U.* Proof. Each e in E is constant on a member X_e of U; take X in U almost contained in all X_e. QED
So no such poset adds a Cohen or a random real, and no countable set of new points meets all closed sets of positive measure of V. This excludes P*_Z of pn-3 section 5, measure algebras (pn-12, 1.3), and any poset that makes a space with a strictly positive measure separable.

**2.2 Freely fused posets cannot help (PROVED HERE, with quoted theorems).** Say that Q has *free fusion* if for each p in Q there is a strategy for the following: at step i a finite set F_i of conditions below p is given; an opponent replaces each w in F_i by an *arbitrary* stronger condition w'; the strategy answers with a finite F_{i+1} of conditions, each below some w'; at the end some q <= p has every F_i predense below it. Sacks forcing, the partition posets of Miller, and all finitely branching tree posets in which levels may be left unsplit have it.
* (a) *Q preserves P-points.* Let X be a name of a subset of omega. A limit below r is the union of the decided parts along some decreasing r_0 = r, r_1, ..., r_j deciding X n j. Either below some r <= p each r' <= r has a limit in U, or some r <= p has only limits outside U, so then the complement of X has the first property. In the first case choose for w in F_i a limit x_w in U with its sequence. Player I plays Z_i, the intersection of the x_w, w in F_i; if II answers with a finite s_i in Z_i, replace w by a member of its sequence which decides X above max s_i. As U is a P-point, this is no winning strategy for I (MEMORY: Galvin, Shelah), so in some run the union of the s_i is in U; the q of this run forces it to be contained in X. QED
* (b) *If c is Cohen over a countable elementary N containing p, some N-generic q <= p forces c to be Cohen over N[G].* For a name D of a dense open set and w in N the set of strings t for which some w' <= w forces [t] in D is dense and in N, so c has an initial segment in it. Do this for all names and dense sets of N, at all w in F_i. QED For Miller forcing the same with infinite fronts.
* (c) By (b) and preservation at limits of countable supports (MEMORY: Bartoszynski-Judah, section 6.3) the ground reals are not meagre at the end. So ~M, so LC, so ~L.
**So iterations of freely fused posets, Miller forcing and totally proper posets never give L.** The easy reason for preserving P-points and the wanted effect exclude each other. A poset for L with P-points has to split at almost all places, as big-family forcing does.

**2.3 The dichotomy of pn-12 for K = cl{x_d}, open U_d (READ, checked).** (Q): the proper bounding poset Q_K destroys K. (M): some measure mu has mu(K minus E_c) >= 1/n for all c; the only known way is the measure algebra. By 2.1 it is forbidden here.

**2.4 (PROVED HERE).** *If K carries a strictly positive Radon probability, case (M) holds for every choice of (x_d) and (U_d) in K.* Proof. mu(U_d) >= 1/n for uncountably many d and one n. For the family E of these singletons every finite list d_1, ..., d_k has a point in at least k/n of the sets, by integration. So (Q) fails. QED So shrinking the U_d does not help. One has to pass to closed null subsets, and in the spaces under CH these are second countable, until new closed null sets appear.

**2.5 New null sets do appear, and give nonseparable null subspaces (PROVED HERE, modulo doubt 3).** Under CH take the space K of pn-2 6.1, its splitting sets chosen thus: for a limit l and n < omega, N_{l+n} is the preimage in K_{l+n} of a compact set N'_n in K_l with measure at least 1 - 2^{-n}, with strictly positive measure, disjoint from the first l null G_delta sets in a list of all those of all K_x, x < omega1 (those of index < l which live below l).
*Let V[G] be an extension with the same omega1 in which U as in 2.1 generates a P-point, and H a closed null subset of 2^omega = K_0 in V[G] which no null G_delta set of V contains. Then the preimage L_H of H in K is closed, null and not separable.*
Proof. Let H_l be the preimage of H in K_l. If H_{l+n} misses N_{l+n} for all n, then H_l is contained in the intersection T of the complements of the N'_n, which is a null G_delta set of V. So H is contained in the set of the y whose whole fibre is in T. This is a null set (Fubini) and a G_delta set (compact fibres) coded in V, a contradiction. So for each limit l some d in [l,l+omega) has a point of L_H with last coordinate 1 at d. Let E be a countable subset of L_H. By 2.1 its projection to 2^omega lies in one null F_sigma set of V, so in one null G_delta set of the list. So for all late d no point of E has coordinate 1 at d, while some nonempty open subset of L_H consists of such points. So E is not dense. QED
Such H exist after posets which make the ground reals meagre, as far as I remember (cof of the closed null sets in the null ideal is non(M), Bartoszynski-Shelah; one-step form MEMORY, not checked).
*Use.* In L_H the old measure is 0, so the dichotomy can be applied again, now in V[G]. **Exact stop:** L_H can carry new measures of V[G], and case (M) can come again, at each stage. The decreasing sequences of closed sets so obtained have countable length (HL), and at limits of cofinality omega the intersection may be separable (this is also the stop of pn-7, 2.4).

**2.6 Plan (LEAD).** Ground CH, U a Ramsey ultrafilter. Countable supports: big-family forcing, R (the poset against Souslin trees), and Q_K in case (Q). Two things are missing.
1. *Case (M) without random reals:* a proper poset which adds H and a colouring of uncountably many points of L_H in one step. This is the point on which L => ~Mp depends; the same step is missing for L in cells 2B and 4 (pn-14, 4.4).
2. *Q_K keeps U.* Q_K has no free fusion: a new value of f needs at least two choices at each place, so a front node may not be replaced by one arbitrary condition. A name can be decided at one place n with loss of half the norm, so for finitely many places at a time only if their number is bounded by the norm. For Ramsey U this suffices in the first step (pn-20, 3.4); later U is not Ramsey, as d > aleph1. *Candidate for the property to be carried:* for each map t : omega -> 2^omega of the current model and each k tending to infinity there is Y in U with |{t(n)|l : n in Y}| <= k(l) for all l. A Ramsey ultrafilter has it. It does not imply rapid, so d > aleph1 is no obstacle in principle. Not proved for one Miller step, for big families, for Q_K, or for limits.
Mp also needs MB at the end: Q_K would have to keep the good systems of ma-3; not looked at.

**2.7 Refuting side, that is, L-spaces from Mp.** Mp gives a tower generating U, so 2^omega is an increasing union of aleph1 null sets N_x (2.1). This is enough for a Corson compact nonseparable space (split at step x along a closed set disjoint from N_x). *Exact stop: HL.* For it every closed null set, not only every point, must be in some N_x; that is cof(closed null sets, null sets) = aleph1, which is non(M) = aleph1 (MEMORY: Bartoszynski-Shelah), and L excludes it. So the measure constructions give nothing beyond the rule ~M => LC.

## 3. "Does MA(aleph1), or K with X, give B?" (second sitting; stopped early at the coordinator's request)

**Undecided on both sides.** MA(aleph1) gives 2^aleph1 = c, so MA(aleph1) and X exclude each other and the two forms of the question are disjoint. Everything below has one author and no second reader; 3.1 and 3.3 are the statements most in need of one.
Throughout, a *counterexample* is a T5 compactification K of omega in which no infinite subset of omega converges; K* = K minus omega; a' = cl a minus omega.

### Realising ~B
**3.1 Many towers (PROVED HERE, unchecked). MA(aleph1) is consistent with a T5 compactification of omega whose remainder contains uncountably many disjoint relatively open copies of omega1+1.** So the main lemma of `property-B-proof-side.md` 2a (which refutes this from OCA(aleph1)) does not follow from MA(aleph1).
*Space.* An almost disjoint family a_x (x < omega1), in each a_x an increasing omega1-tower A^x; the remainder is the sum of the copies C_x = omega1+1 and one point.
*Types.* A type t gives for each x a club D_x and g_x < omega1. Allowed sets: (A^x_a minus A^x_c) minus k with a <= g_x or (c,a] disjoint from D_x, and the tail (a_x minus A^x_{g_x}) minus k. P(t) consists of pairs of finite sets of these with disjoint unions; again linked = centred. For separated H, L take D_x = cl H cap cl L in C_x if this is unbounded; otherwise one of H, L is bounded in C_x, by g_x, and the tail goes to the other. If the last point is in H or L, the other set lies in finitely many C_x.
*Under CH all finite products of the P(t) can be made ccc.* Build A^x_d (x < d) and a_d at stage d. Let conditions p_e form an antichain; by pressing down p_e = r u h_e for stationarily many e, where h_e uses only levels from e on in the towers with x in a fixed finite F, and new x >= e; the tails for x in F are in r. A countable set E of the h_e contains each trace on n that occurs. At stage d, for infinitely many n, the sets of chosen q in E with all the traces on n are put, beyond n, into A^x_d for x in F (this meets a_x in the part of q at x, which is almost below d, and in finite sets). A later a_y is chosen almost disjoint from the earlier ones and, for infinitely many of the n still in use, disjoint beyond n from these q. After finitely many thinnings some q is compatible with h_d. For products use tuples of conditions.
*Persistence.* Force with the finite-support product of countably many copies of each P(t); then all P(t), t in the ground, are sigma-centred. In a ccc extension each type is refined by a ground type (ground clubs inside D_x, ground bounds above g_x), so all P(t) stay sigma-centred. Force MA(aleph1); a generic for P(t) restricted to the points of H and L separates them.
*Stop.* The space has many convergent sequences and is scattered. All types refer to ground points; after splitting points one needs types for the new space.

**3.2 What T5 asks of the iterands.** For a pair (H,L), P(H,L) is the poset of finite choices of neighbourhoods with disjoint unions on omega. An uncountable antichain for one pair at one stage kills T5 for ever. So all P(H,L) of all stages must be ccc, for pairs named later too; MA for powerfully ccc or sigma-centred posets helps only if later pairs refine to ground types, as clubs do. Neighbourhood choices at points of countable character are new functions into omega and do not refine; they are harmless only since finite changes keep "sigma-centred".

**3.3 Reduction lemma (PROVED HERE, unchecked).** *Let K be the limit of K_a (a < k), M an elementary submodel containing the system and H, L, with M cap k = d and the bases of the K_a, a < d, inside M. Let H, L be separated, H0 = H cap M, L0 = L cap M. If for every accumulation point y of the images of both H0 and L0 in K_d the fibre over y lies in cl H0 cap cl L0, and K_d is T5, then H and L have disjoint neighbourhoods.*
Proof. H0 is dense in the image of H in K_d, and the same for L. Let y be in the closures of both images in K_d. If y is the image of h in H0, then some neighbourhood of h in M misses L and is a neighbourhood of y, a contradiction. So y is an accumulation point of both, and its fibre lies in cl H cap cl L. So the images of H, L are separated in K_d; pull back open sets. QED
If moreover (M countable) every accumulation point of the image of H0 has its fibre in cl H0, for every H, then K is HS. So:
* *For K with X:* all constructions in which every guessed countable set is captured give HS spaces, and these are useless by 1.2. Splitting along a closed set as for compact L-spaces makes new points outside the closures of old countable sets; then T5 is open just for pairs H, L of which neither both are Lindelof nor both are caught by countable subsets. *Stop:* no construction for these pairs.
* *For MA(aleph1):* the same with |M| = aleph1 and K_d of weight aleph1.

**3.4 Splitting one point with t > aleph1 (PROVED HERE, unchecked).** *Let x in K_a have character < p, U a countable family of clopen sets not containing x, and F fewer than p sequences (E_n) of closed sets such that each neighbourhood of x contains some u in U which contains some E_n. Then x can be split into two points so that both are limits of members E_n of each sequence in F.* Proof. The poset of finite sequences from U with a promise "later members lie in O" is sigma-centred; it gives u_n converging to x, so locally finite outside x. One side is the union of the even u_n, the other the rest. QED
This property of (E_n), with E_n the full fibres over points d_n, passes to later splittings and to limits, as neighbourhoods come from earlier levels. For subsets of omega take U = the singletons; so all subsets of omega of the stage can be captured.
*Stop.* T5 (3.3) also needs countable nowhere dense subsets of the remainder; aleph1 many of them have no common countable U at a point of character aleph1. Capturing all of them would give HS, which MA(aleph1) forbids to a counterexample (SZ); so the right intermediate capture is unknown.

### Excluding ~B
**3.5 A poset in place of OCA in the main lemma. Stop.** The poset which covers the triples (x,a,b) by countably many homogeneous sets has an uncountable antichain already at one fixed x, just because C_x is not metrizable. If only one pair (a_x,b_x) for each x is used, the poset is ccc by T5 and gives no contradiction. 3.1 shows that this cannot be repaired from MA(aleph1) alone.

**3.6 One end at every limit (PROVED HERE, unchecked).** *Let t = c and K a counterexample. Each infinite a contains the first member of an almost decreasing sequence b_i (i < c) deciding every subset of omega; the b_i' shrink to one point x. Call a closed subset Y of K* minus {x} large if it meets every b_i'. Then:*
(i) *finitely many, and countably many, large sets have a large intersection;* (ii) *no large set is a union of fewer than c compact sets;* (iii) *for all z_i in b_i' minus {x} there is d < c such that the closure of {z_i : i < d} in K* minus {x} is large.*
Proof. A compact set without x misses some b_i'; as c is regular this gives (ii). If two disjoint sets were large, normality of K minus {x} would give c with one set in its interior and the other outside its closure; c is decided by some b_i, so b_i' misses one of them. If Y0 cap Y1 misses b_i' apply this to Y0 cap b_i', Y1 cap b_i'. If Y_n are large, decreasing, and the intersection misses b_i', points z_n of Y_n cap b_i' accumulate only at x, so converge to x, and then an infinite subset of omega converges to x (`property-B-3.md` 2.2 (a)). (iii) Otherwise choose recursively i_j (j < c) and w_j = z_{i_j} so that b_{i_j}' meets cl{w_k : k < j} at most in x and contains no w_k, k < j. Then {w_j} is discrete of size c in a separable T5 space, against Jones. QED
So free sequences of type omega1 are never large, and P u {p} of 1.4 gives no contradiction.
*Stop.* A contradiction needs two large sets which meet only in x. Building them by recursion of length c, the closures of the two parts can meet at limits of countable cofinality, at stationarily many limits; no finite-condition poset was found that avoids this.

**3.7 A free sequence by finite conditions, case J. Stop.** By (i), for a continuous chain M_i (i < omega1) of countable models choose y_i in all large sets of M_i. In the quotient of weight aleph1 given by the chain, y_i converges to x. An uncountable free subsequence needs, at every countable limit, a neighbourhood of x missed by the earlier points; a finite condition cannot promise this. This is the place where PFA finds a preimage of omega1 in K* minus {x}. Without T5 the step is false under MA(aleph1) (Dow, see `property-B-3.md` 4.1), so a proof must use T5 in the poset; I found no way.

### 3.8 Entry for the open list (draft; **not recommended for listing**, the times are too short)
**Question.** *Does MA(aleph1) imply that every completely normal compactum is sequentially compact?* *Special case of:* does K imply B?
**Status.** Undecided here. MA(aleph1) with OCA(aleph1) gives B (`property-B-proof-side.md` 2.2). *Literature search:* four web searches in this sitting; three papers scanned by text search (Dow, arXiv 2012.02758; Dow, *Set-theoretic update on topology*; Corral, Dow, Szeptycki, arXiv 2507.14973); the question was not found in them. Nyikos's list (arXiv math/0312456, read by an earlier author) says that for 2003 the compatibility of MA + not CH with a negative answer was not known. *Rows:* K, ~B has 8784 combinations by the coordinator's count, 8544 in my tool run (section 4); the difference was not traced.
*Refute.* Towers with types (3.1), *fails at* splitting points; capture along an iteration (3.3, 3.4), *fails at* nowhere dense countable sets; for K with X (3.3), *fails at* pairs neither Lindelof nor countably caught. Earlier ones: `property-B-4.md` A.
*Realise (prove B).* Covering poset (3.5), *fails at* one fixed x; two large sets (3.6), *fails at* limits of countable cofinality; finite free sequences (3.7), *fails at* the promise at limits.
*Time.* Section 5: under 15 minutes for both sides together in this sitting, reading and searching included. **Recommendation:** do not list on this basis; the 30 minutes a side were not reached.

## 4. Checks

`universe_rows` read through its class at the levels checked and paper: the rule A => SA was not implied by the tables (A with ~SA was allowed). It changes no count of the topological properties (64608), since "A, J => B" is there already, and contradicts no model. Counts now: A, ~B 4264; K, ~B 8544; L, Mp 9200. In the file of models no model of K has a recorded ~SA.
A second reader should look at: 1.3, the renumbering by h and the point y; 2.2 (a), the two cases; 2.5, the case "all H_{l+n} miss N_{l+n}", and HL.

## 5. Log (`date`, UTC, 23 December 2026)

| Reading | Work since the reading before |
|---|---|
| 05:57:28 | start |
| 06:02:58 | reading; then A => B, K => B, both sides, and first thoughts on L => ~Mp (one interval) |
| 06:06:51 | reading of the K and L records; L => ~Mp, both sides: 2.1, 2.2, 2.7 |
| 06:10:04 | pn-12, ma-3, ma-4, ma-5; 2.3 to 2.6 |
| 06:10:34, 06:11:15 | tool runs |
| 06:12:37 | writing |

`date` was not run between the approaches inside an interval, contrary to the instruction, so the sides are not separated. In all 15 minutes for both questions, reading and writing included.

*Second sitting (section 3).* The readings again do not fall exactly at the borders of the approaches; intervals which hold two approaches are marked.

| Interval | Work |
|---|---|
| 06:13:59 - 06:14:35 | reading |
| 06:24:33 - 06:26:07 | reading; first thoughts, excluding side |
| 06:26:07 - 06:28:05 | 3.5 (excluding) |
| 06:28:05 - 06:30:58 | 3.1 (realising), then 3.6 (i), (ii) (excluding) |
| 06:30:58 - 06:32:42 | 3.3, K with X (realising) |
| 06:32:42 - 06:33:19 | literature |
| 06:33:19 - 06:35:09 | 3.6 (iii) (excluding), 3.2, 3.3 (realising) |
| 06:35:09 - 06:37:57 | 3.4 (realising), 3.7 (excluding); the search was then stopped by the coordinator |

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
