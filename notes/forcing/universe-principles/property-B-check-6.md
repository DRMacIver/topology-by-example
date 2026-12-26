# Property B, proof side: sixth check

Object: `property-B-proof-side-4.md` ("file 4"), read in the order 5.1, 5.2, 5.3, 5.6, then 1.1-1.3 and 2.1-2.5. File 1 is `property-B-proof-side.md`. Statements A, B, E, J, SA were read in `UniverseProperties/Definitions.lean` and `UniverseProperties/SequentialBRules.lean`. Nothing was compiled.

## 1. Verdicts, errors first

No item is FALSE and none is a GAP. The repairs below are mine and have no second reader; all are short.

| Item | Verdict |
|---|---|
| 5.6 (Mahlo cardinal) | **CORRECT AFTER REPAIR.** Four steps are asserted without their reason, one of them (the club) false as worded (2.1) |
| 5.1 (4), and "free sequence" in 2.5 | **CORRECT AFTER REPAIR** (2.2): the separation is shown only at the lengths of conditions, not at every index |
| 5.1, Remark (collapse of aleph2) | **CORRECT AFTER REPAIR** (2.3): no proof is given. It is not used in any theorem |
| 1.3, "t = aleph1", quoted as published and not read | CORRECT; short proof in 2.4, so no citation is needed |
| 5.1, H', (1), (2), (3) | CORRECT |
| 5.2 | CORRECT |
| 5.3, with Borel's conjecture | CORRECT, relative to the preservation theorem for the Laver property (Lean: `laver_iteration`) |
| 1.1, 1.2 without A | CORRECT |
| 1.2, A for coherent S | CORRECT relative to Dow, *PFA(S) and countable tightness*, Theorem 2.1 (section 5) |
| 1.3 | CORRECT |
| 2.1 with (H), 2.2, 2.3, 2.4, 2.5 with the pic | CORRECT (with 2.2 below) |
| 3.2, 4.1, 4.2, 5.4, 5.7, 6.1 (first statement) | read once, CORRECT |
| 3.1 | not certified: the comparison of the named posets cell by cell was not done, there or here |
| 4.3-4.5, 5.5, 5.8, 6.2, 6.3 | attempts and stops; not refereed |

## 2. Repairs in full

### 2.1 Theorem 5.6
(a) *l = c = aleph2 in V[G_l], for l in I and l = kappa.* The text gives only the l-c.c. If l is not a limit of inaccessibles, the stages in I below l are bounded, so the collapses there do not help, and for 5.3 there is no other collapse in the list.
Reason: Mathias forcing is used at cofinally many stages below l, so each cardinal m < l has c >= |m| at some stage a < l. A countable support iteration of nontrivial posets adds, at the supremum of any omega1 nontrivial stages after a, a generic subset of omega1 for the countable conditions over V[G_a] (at each of these stages choose two incompatible conditions, and ask which one, if either, is in the generic filter). This collapses the continuum of V[G_a] to aleph1. So every cardinal between aleph1 and l is collapsed below l. As omega1 is kept and P_l has the l-c.c., l = aleph2, and c = l because P_l has size l.
(b) *The l-c.c.* needs iterands of size less than l at the stages below l, not only less than kappa. Each iterand is Mathias forcing, a poset of size at most c, a collapse of c, or the poset of 5.1. The last has size at most three or four iterated powers of |P_a|: K_a is a subset of [0,1]^F with |F| <= c, and promises are T-names of functions from K_a to a base. Since l is inaccessible, induction gives |P_a| < l for a < l. P_l is the direct limit at l, and P_a is the direct limit at each a < l of cofinality omega1, a stationary set in l; the usual Delta-system argument gives the l-c.c.
(c) *The club.* "There is a club of a < l for which each D_x n V[G_a] is in V[G_a] and dense there" is not justified at a of cofinality omega: new reals appear at such a, and nothing treats them. True and sufficient: there is a club E in V such that this holds for each a in E **of uncountable cofinality**. For such a each real of V[G_a] is in an earlier V[G_b], as the iteration is proper. For b < l there are fewer than l nice P_b-names of reals; for each name and each x an antichain (of size < l) decides whether it is in D_x, and another gives an extension in D_x. Take E closed under the resulting function. The proof uses only a of cofinality omega1, so it stands.
At such an a, let m be the Mathias real below b. For each x the conditions (s,A) with A in D_x are dense in the Mathias forcing of V[G_a], so m is almost contained in a member of D_x, and m is in D_x because D_x is open in V[G_l]. The stage a is not in I, since its cofinality is omega1.
(d) *Diamond.* For stationary I in V, adding a subset of kappa with conditions of size < kappa gives diamond on I. It keeps kappa inaccessible, and it keeps the stationary subsets of kappa of V: given a name of a club and a condition, define a decreasing sequence of length kappa from a fixed well-order, with unions at limits, which decides more and more of the club. The ordinals d such that the first d steps decide the club to be unbounded in d form a club, so one is in the given stationary set. So kappa stays Mahlo. No subsets of omega1 are added, so CH and W are not touched. The guessed object is a subset of kappa which codes a P_kappa-name for the set F of traces. For club many l, if l is in I, its part below l is a P_l-name of F n V[G_l].

### 2.2 The free sequence in 5.1 (4) and 2.5
For p in the generic filter, with sequence of length m(p), the text separates {y_v : v < m(p)} from {y_v : v >= m(p)}. Not every index need be such an m(p). *Repair.* Conditions with any prescribed countable length bound are met: P adds no new countable sequences, so if the generic sequence had countable length, some p would decide all of it, and p can be extended by a point. So the set of the m(p) is uncountable. Let m_x, x < omega1, be increasing members of it and z_x = y_{m_x}. The z_v with v < x are in [p] for a p with m(p) = m_x, and the z_v with v >= x are in b_p'. cl [p] and b_p' are disjoint compact sets of V, so finitely many coordinates separate them. So (z_x) is a free sequence of the required kind. In 1.2, 5.3 and 5.6 use (z_x). In 2.5 the proof is the same with cl_K A_p for b_p'.

### 2.3 The remark that aleph2 is collapsed
Let c = aleph2 in V, h > aleph1. By (P) of file 1 and c = aleph2, U has a base (b_a), a < omega2, decreasing under almost inclusion. For each a some p in the generic filter has b_p almost contained in b_a, by density; so y_v is in b_a' for all v from some k(a) < omega1 on. If omega2 of V1 had cofinality greater than omega1 in the extension, one value k would serve for cofinally many a, so for all a. Then y_k would be in b' for all b in U, but each point of K is outside some b'. So omega2 gets cofinality omega1. QED This shows also that no choice of the promises can avoid it: any forcing which adds such a sequence to K, after U, does this.

### 2.4 t = aleph1 after forcing with a Souslin tree S
By recursion on the levels choose infinite sets a_t in omega, t in S, with a_t almost contained in a_s for s < t, and a_s, a_t almost disjoint for incomparable s, t of the same level. At a limit level take a pseudointersection along the countable branch; at a successor split into countably many pieces. For a generic g the a_t, t in g, form a tower of length omega1. If b were an infinite pseudointersection in V[g], then b is in V, and some s forces this. Two incomparable extensions of s of the same level force b to be almost contained in two almost disjoint sets, a contradiction. QED With t <= add(M) <= cov(M) there is a second proof for 5.3.

## 3. Reconstruction

### 3.1 Theorem 5.1: total properness without CH
*(H').* For a T-name Y in V1 and a node e let Y[e] = {y : e forces y in Y}. Dichotomy (D) of file 1 (needs only that Q is countably closed and that K is countably tight in V) gives b_e in U for each e. The sequence (b_e) has length aleph1 and is in V as h > aleph1, so one b* in U is almost contained in all b_e. A large Y_h meets b*' in a point y; some e in h forces y in Y; so the first case of (D) fails for e, and Y[e], a subset of Y_h, contains a countable c with b*' in cl c. This is the only use of h > aleph1. Countable tightness of K after T is not used.
*(1)* The set of bad points is large exactly if no b in U works, since U is closed under finite intersections. The function f is chosen in V1[h], so it has a name; the name is a legal promise since its values below other nodes are K. The contradiction uses only new(q,p') = new(q,p) and that one bad x is in Y(f,q,p').
*(2)* C is an intersection of countably many b_i' with (b_i) in V, so C is a compact set of V, and Sapirovskii's theorem applies to it. The sets cl V_j n b_i' \ O decrease in i and have empty intersection. A_y is a countable subset of V1 in V1[h], so it is in V1.
*(3)(i)* T is ccc, so N[h] n V1 = N and N[h] n omega1 = d_N. A* is in b' for the b of (2), so U_n contains a point y of N n c_k' with c_k almost contained in b. **This is the step which replaces CH:** y is in N, so A_y can be taken in N[h], and is then a subset of N. A point of A* itself would not do. The node t of (q,t) in D can be taken in h n N, so t < s.
*(3)(ii)* T_{f'} is small by (H') as in 2.4 (a), and the witness b is in N[h] n U = N n U. The intersection of the E_k is A*, a compact set of V, so cl V n E_k is in f'(x) for some k. A node s' of level N^+ n omega1 is generic over N^+, so it decides V and k, and V is in N^+. Points added later are in N (each p_n is in N), in c_k', and in V. Points added before are in f(x), because x is in dom f'. So the restriction of f to {x : [r] \ [p_m] in f(x)} has a large domain, forced by each node of this level.
*r is a condition below all p_n:* cl [r] is in cl [p_0] u cl U_0, b_r is almost contained in b_* and in all b_{p_n}, and Phi_r contains the restrictions which the order asks for.
*Conclusion.* N was arbitrary with p_0 in N, so P is proper, adds no countable sequences, and each (r,s), s of level d_N, is generic over N for P x T. If A in N names a maximal antichain of T, the dense set {(q,t) : q forces some a <= t into A} shows that each node of level d_N is above a member of A n N. So T is Souslin after P.

### 3.2 Theorem 5.2 (Theorem 3.1 of file 1 with h > aleph1)
D_t is closed under almost inclusion, dense, and in V. S has aleph1 nodes, so h > aleph1 gives one a. If every f in F_t converges on a for each t in g, then d|a converges, as the traces separate points of the compact K. Otherwise one t in g has no infinite a_1 in a on which all f in F_t converge. The space L is a compactum of V with a sequence without convergent subsequence, so SA in V gives the free sequence. *The one new point* is that z_x lies in q(closure of {d_n : n in a}). This holds: z_x is in the closure of {e_n|F_1} in V, the same basic open sets show it in V[g], and the image is compact. So t > aleph1 is not needed. E and J use only that S adds no reals and that no uncountable Q-set is left (file 1, 3.2). B is the Lean rule SA, J => B.

### 3.3 T at limits of the iteration
I proved Theorem 5.1 of file 1 again for the iterands of 5.6. The requirement at each stage is "for each dense open D in N of P_x x W and each e in W, p forces some (q,a) in D n N with q in the generic filter and a compatible with e". For a successor one uses that the iterand is proper and keeps W ccc. For a limit y one meets, for the n-th pair (D_n, trace of e_n), the set of (t,a) in P_{y_n} x W such that t is incompatible with s_n|y_n or is below s'|y_n for some s' <= s_n with (s',a) in D_n. It is dense and in N. There are countably many traces of nodes over W n N, since nodes of a tree have one trace for each node of the level N n omega1 and those below it. Only omega steps are taken, so the cofinality of y does not matter. No chain condition of the iterands is used.
The iterands: 5.1; countably closed posets; Mathias forcing (Lean: `Forcing/Mathias/Souslin.lean`, one step lemma `exists_row`); Cohen forcing; sigma-centred posets; Col * P_Y by 5.4a of file 1.

### 3.4 The Mahlo cardinal
The poset of stage l collapses l = aleph2. This is harmless: its size is less than kappa, the next inaccessible stage is the new aleph2 by 2.1 (a), and no pic or aleph2-c.c. of the iterand is used. A Mahlo cardinal is used for one thing: the stages at which l = aleph2 = c reflects the name must be stationary, and inaccessible for the l-c.c.
*Reflection.* K = cl {d_n} is the space of its set F of traces. For club many l, if l is in I then F_l = F n V[G_l] is in V[G_l], is guessed, and no infinite a in V[G_l] makes all f in F_l converge. The points of K_l are those of V[G_l].
An uncountable free sequence of points of K_l, with separations by finitely many coordinates and existing in any model between V[G_l] and V[G], lifts to K: map K to [0,1]^{F_l}; the image is compact and contains the e_n, so it contains the points. So K_l is countably tight in V[G_l], h > aleph1 holds there by 2.1 (c), and stage l adds such a sequence. omega1 is kept later. Contradiction. K_l need not be countably tight after T, and need not be compact later.

### 3.5 Theorem 5.3 and Borel's conjecture
*Class C:* posets without new reals have the Laver property trivially; Mathias forcing has it and keeps Souslin trees. cov(M) = aleph1: the meagre sets coded in V, aleph1 many, cover the reals. s <= non(M), b <= non(M) and h <= s, b <= d give the other cardinals; they are kept by S, because each set of aleph1 reals of V[G][g] is covered by one of V[G].
*Borel's conjecture.* X of size aleph1 has an S-name of hereditary size aleph1, so it is in V[G_l][g] for a Mathias stage l. S and Mathias forcing M of V[G_l] are both there, and M is computed in the same way in V' = V[G_l][g]. By the product lemma m is M-generic over V'.
The sequence (s_n) is a real of V[G], so the Laver property of the tail over V[G_l][m], not over V'[m], applies to it; the bound n -> 2^{m(n)} is in V[G_l][m]. *This is the place where S could have done harm, and it does not.*
In V' the pure decision gives H_{t,k} in 2^k of size at most 2^n, n = |u| + |t|. Write H_{t,k} as {h_1,...,h_{2^n}} and thin out so that each h_i converges in 2^omega. If x extends a member of H_{t,k} for infinitely many k, then one i occurs infinitely often and x = lim h_i is in C_t. So x outside the countable union of the C_t is missed for almost all k, for each t. After the diagonal choice (u,A') forces x to extend no member of H(n), n >= |u|. But x extends s_n in H(n) for infinitely many n. Correct.
The Mathias stages are unbounded in 5.3 (Laver function) and in 5.6 (cofinality omega1).

### 3.6 Sections 1 and 2
*1.1:* P has size less than the closure of the target model, so H and j|P are in M[G*H], and the image of H generates the filter. M computes "proper", "keeps W" and "Laver property" of P correctly. The tail is a proper iteration in the class. *1.2:* the dense sets decide z_x and its separation; compatible conditions make the decided separations true. *1.3* is 5.2 over 1.1.
*2.3:* the points x^{h|a} are in A^a, each only for countably many a, so an uncountable set of indices gives a large set of different points; the index a is chosen above e and above the level of t, so that u >= t and (q,u) is in D. CH is used for the list (Z_e), so that e < a makes sense. *2.4* and *2.5 (i), (ii)* are as in 3.1, with A^a for b'. In (i) the point may be in A^d and outside N, because Z_e is in N. *(H) for the first poset:* the filter is generic over V[h] by the product lemma, and Q is still countably closed there.
*pic:* the isomorphism fixes countable ordinals, so the sequences, the Z_e, the A^a and the nodes below level d; only promises move. (ii) treats f and h(f); the conditions r is below are p_n and h(p_n), which decide membership of q and h(q) in the generic filter in the same way.

## 4. Does it prove too much?
* **Closure under the rules.** With the code of `tools/universe_rows.py` at level "paper" (222 clauses) none of the three entries is contradictory. Consequences include ~Dia, ~LS, ~FG, ~DP, ~UT, ~NM for all three.
* **Models where A or B fails.** Diamond, LS, FG and DP are the sources of the recorded failures. LS => ~MG and DP, FG => D. h > aleph1 gives s, g > aleph1, so 5.1 and 5.2 do not apply in any of these models (Cohen, random, Hechler, Laver, Miller, Sacks, 1, 5a). In 7b A fails because of a countably compact sub-Ostaszewski space (`compact-convergence.md` 4.4); this concerns A, which is not claimed for cells 1 and 2B.
* **`dow-efimov`** (cell 1 plain T, not A, not B). J holds there, so the space is countably tight and SA fails. If h > aleph1 there, 5.1 gives a proper poset which destroys the example. This is no contradiction: that iteration never uses such a poset. So both values of B occur in this row, the positive one from a Mahlo cardinal.
* **`dow-sigma-centred-tree-not-A`**, and the MA models with not A. There t > aleph1. Their example is a compactification of a first countable, countably compact space, so sequences converge, and 5.1 says nothing. 5.1 does not give A, and 5.5 states the stop correctly.
* **`coherent-tree-B-not-A`, `oca-ma-SA-B-not-A`:** SA and B with not A; consistent with the claims.
* **Models where J fails** all have ~E, that is, an uncountable Q-set. In the first entry ~E holds and J comes from O1; the rules then give ~NT and ~NS, which is no conflict.
* **The space K_T of file 1, 8.5.1.** No proper poset keeping T adds a free sequence to it (4.2). 5.1 fails for it at the first step, since b' is one point for a convergent subsequence. beta omega is excluded because (D) needs countable tightness.
* **h > aleph1 dropped.** Then (H') fails: aleph1 sets b_e need not have a common lower bound. This is where a proof for the rows with s = aleph1 or b = aleph1 would break.
* **Recorded models in the same rows** (`realised_mathias`, `realised_all_large`, 6b, 7a, `realised_largeTowerNumber_tree` and others) have no recorded value of A, B or SA which conflicts. The new models are not these models.

## 5. Theorem 2.1 of Dow
I read sections 1 and 2 (author's copy). The statement is: PFA(S) implies that compact spaces of countable tightness are sequential, for a coherent Souslin tree S closed under finite changes. So W must be such an S; this should be said in the record. The correction noted in file 1 is needed and is enough: with Y[s,l] the set of all y in X which s forces into Y_l, the point is not in the closure of Y[s,l] by countable tightness, and limit points of b inside closed neighbourhoods missing the Y[s,l] avoid them. p > aleph1 is used there for aleph1 nodes at one point, which is why the same proof does not give A in 5.3, where t = aleph1. I did not prove the rest of that section again.

## 6. The thirteen values
| | t > aleph1, W | cell 1 plain T | cell 2B plain T | Reason |
|---|---|---|---|---|
| BN | no | no | no | c = aleph2 |
| X | no | no | no | 2^aleph1 = c: kappa inaccessible, kappa-c.c., size kappa; S is ccc of size aleph1 |
| D | no | no | no | s >= h > aleph1 |
| C | **yes** | no | no | sigma-centred posets; 2.4 |
| Hu | yes | yes | yes | b >= h |
| Me | yes | yes | yes | d >= b |
| R | yes | yes | **no** | t <= cov(M); Cohen reals; Laver property |
| M | yes | yes | yes | non(M) >= s |
| E | **no** | yes | yes | p > aleph1 makes sets of size aleph1 Q-sets; none after forcing with S |
| Z | no | no | **yes** | R => ~Z; 3.5 |
| Co | no | no | no | a Souslin tree |
| O | no | no | no | a Souslin tree |
| Pa | no | no | no | Pa => ~Me |

These agree with the three entries, and with the cells 1 and 2B, row "plain", of `universe-combinations.yaml`. C2 holds in all three; TC and O1 in the first. All thirteen values are given in each entry.

## 7. Records
On the mathematics all three may be marked `checked: true`, with this file, 2.1-2.4, in the source:
* `pfa-tree-forced-plainTree-B` and `laver-property-tree-forced-plainTree-B`: relative to a Mahlo cardinal.
* `pfa-tree-A-B`: relative to a supercompact cardinal, S coherent and closed under finite changes, and A relative to Dow's Theorem 2.1. Without A a Mahlo cardinal is enough, as the source says.

**A point of policy before that is done.** `BRIEF.md` says that a row obtained from a large cardinal is a lead until the axiom and the forcing model are formalised, and that leads are left out of the values files. `tools/universe_rows.py` has no field for this: at the level `checked` a variant with `checked: true` counts as a realised combination. So either the entries keep a separate mark for the large cardinal which the tool respects, or they should not be counted as realised. This is for the coordinator to decide.

## 8. What was read
File 4 (all), file 1 (sections 0-8), the head of `property-B-check-2.md` and of `property-B-check-4.md`, the values files (the entries which mention A, B, SA, J, LS, FG), the two Lean files named above, and statements in `Forcing/Mathias/Souslin.lean` and `Forcing/ProperPreservation/Iterate.lean`. From outside: Dow, *PFA(S) and countable tightness*, sections 1 and 2. Known and used without reading: Sapirovskii's theorem on pi-character, Arhangelskii's theorem on free sequences, the standard facts on countable support iterations quoted in 2.1.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
