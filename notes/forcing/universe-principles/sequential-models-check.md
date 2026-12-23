# Check of the forcing part of `sequential-models-notebook.md` (B in cell 1 plain S)

Referee report, 23 December 2026. "Piece (k)" is item (k) of the section *PAPER: the forcing part with far relations*. "File 1" is `property-B-proof-side.md`.
Every proof was reconstructed. The Lean files named here were read. **Nothing was compiled**, the Lean statements in section 7 included. My repairs have had no second reader.

## 1. Verdicts, errors first

| Item | Verdict |
|---|---|
| **(6), the isomorphism condition for P**, with the q of file 1 (N_p, h[N_p], M_i, M_j) | **FALSE as written for the library's `IsPicIn`**: this q does not satisfy `Moves` (counterexample 2.1). **CORRECT AFTER REPAIR**: use only fully symmetric conditions (2.2, 2.3) |
| **"The library has every published theorem which is used"** | **FALSE** at one place: the size bound for the iteration. `csIter_size_le_aleph2` and `csIter_cardinal_upper_bounds` assume `stageB = laverNiceB`, i.e. conditions which are sets of finite sequences of integers. Conditions of P are not. Repair 2.4 |
| (6), "let the conditions be pairs (p, A*)" | CORRECT, and necessary. A* must contain more than the notebook lists; list in 3.1 |
| (4), P proper; S stays Souslin | CORRECT (3.4, 3.5), also for the repaired poset |
| (1), (2), (3) | CORRECT (3.2) |
| (5), the free sequence, and that it stays one to the end | CORRECT (3.6) |
| CH at intermediate stages | CORRECT: `csIter_ch` needs only `AllPic` and CH at the start |
| Reflection | CORRECT AFTER REPAIR: a coding by functions omega2 -> omega2 is needed, and it uses 2.4 (section 4) |
| Principle FP(S) in V[G] | CORRECT (section 4) |
| After forcing with S | CORRECT AFTER REPAIR: the recursion is garbled in the notebook; "by coherence" needs closure under merging, not only `Coherent` (section 5) |
| The 13 values | CORRECT (section 6), given Martin's axiom for S in the last model |

No GAP is left on paper. The theorem (B in cell 1 plain S, no large cardinal) stands after 2.2 and 2.4.

**The earlier failure (`normality-2.md`, Theorem 5) does not recur.** That proof used that names outside the common part of two models are treated alike by a generic condition. Here three facts replace this, and all are proved below:
(a) an isomorphism h which fixes A* is on M_1 = K_1 n H(aleph2) the collapse map h_{M_1 M_2}, so it is determined by the two models;
(b) h is the identity on M_1 n M_2 by (I), a theorem and not an assumption;
(c) for a in K_1 the models in h(a) are put into the condition by symmetry. They are not claimed to be equal to those of a.
Every other object of the argument (points, sets r_i, levels) has a countable index, which h fixes.

## 2. The errors

### 2.1 The condition q does not satisfy `Moves`
`IsPicIn` asks for q <= p, generic for K_1, such that *each* v with v <= q and v <= a, a in K_1 n P, satisfies v <= h(a). File 1 takes "s below both, symmetric at level D" and gets s <= h(a) for an *extension* s of v. That shows only that v forces h(a) into the filter. The order of P is not separative, so v <= h(a) does not follow.

**Counterexample.** By CH take K_1, K_2, h with an ordinal e in K_1 n omega2, h(e) != e, h fixing A*. Let M_i = K_i n H(aleph2), D their level, p the empty condition, q = ({M_1,M_2}; x_D).
By the main lemma q is generic for K_1. So there are v <= q and a in K_1 with v <= a such that some model N of a contains e. Let E be the level of N, a' = ({N}; x_E), v' = ({M_1,M_2,N}; x_D,x_E).
* v' is a condition: N is in M_1, and x_E has an index below D, as a is in K_1. v' <= q, since x_E is in W_q(D) because v <= q. v' <= a', and a' is in K_1.
* If h(N) = N, then N is in M_1 n M_2, so e is in N, contained in M_2; so e is in both models and h(e) = e by (I). Contradiction. So h(N) != N, and h(N) has level E, so it is not M_1 or M_2.
* v' <= h(a') would require h(N) in {M_1,M_2,N}. So `Moves` fails for q. QED

I did not decide whether some other q works for the old order. It does not matter.

### 2.2 Repair: fully symmetric conditions
Let P be the set of the conditions of file 1, 6.2 which also satisfy

(iv) if M, N in N_p have the same level and X in N_p n M, then h_{MN}(X) is in N_p.

The order is the old one, restricted.

**Closure lemma.** *Each p satisfying (i)-(iii) has p^s <= p, with the same levels and points, which satisfies (i)-(iv).*
*Proof.* Let D be a level. *One step at D:* add all h_{MN}(X), M, N in N_p of level D, X in N_p n M.
* (i): X is contained in M, and h_{MN} restricted to X is an isomorphism onto h_{MN}(X) for the structure A*. So the collapses agree.
* (ii): let X have level E and let D' > E be a level. For D' = D use N. For D' > D use a model of level D' which has N as a member, hence contains N. For D' < D take M_2 in N_p of level D' with X in M_2, and M_3 of level D with M_2 in M_3. X is in M n M_3, so h_{M_3 M}(X) = X; so h_{MN}(X) = h_{M_3 N}(X) is in h_{M_3 N}(M_2), which was added.
* (iv) at D: let Y = h_{M'N'}(X) be in M, of level D. Y is in N' n M, so h_{N'M}(Y) = Y, and h_{MN}(Y) = h_{MN} h_{N'M} h_{M'N'}(X) = h_{M'N}(X), which was added.

Now do the step at all levels from the top down. *Symmetry at a higher level B is kept by the step at D < B.* Let Y = h_{MN}(X) with M, N of level D, and Y in A_1, with A_1, A_2 of level B. By (ii) N is in some A_3 of level B. Y is in A_1 n A_3, so h_{A_1 A_2}(Y) = h_{A_3 A_2}(Y).
N' = h_{A_3 A_2}(N) was present before the step, by symmetry at B, and it has level D. On N the map h_{A_3 A_2} is h_{N N'}. So h_{A_3 A_2}(Y) = h_{N N'} h_{MN}(X) = h_{MN'}(X), which is added in the same step. The step adds nothing at level D or above. QED

### 2.3 The isomorphism condition for the repaired P
Let K_1, K_2, h be as in `IsPicIn` for the poset of pairs (p,A*). A* is the common second coordinate, so it is in K_1, and h(A*) = A*. Put M_i = K_i n H(aleph2). They are elementary in A*, as K_i is elementary in H(theta).
Both have the level D = K_1 n omega1 = K_2 n omega1, since h maps an initial segment of omega1 onto one. h|M_1 is an isomorphism of the structures induced by A*, so the collapses agree and h|M_1 = h_{M_1 M_2}. The index maps are in A*, so h fixes r_i and k_i for i < D.

Let p be in K_1 n P, and let q be the symmetric closure of N_p u h[N_p] u {M_1,M_2}, with the points of p and some x_D in K_0 n T(D).
* (i): N in N_p and h(N) = h[N] have the same collapse. (ii): apply h, and use M_1 or M_2 for the level D. (iii): the points of p have indices below D. The closure does not change levels and points. So q is a condition, and q <= p, since D is a new top level.
* q contains M_1, so it is generic for K_1 by the main lemma (3.4). (It contains M_2, so it is generic for K_2.)
* `Moves`: let a in K_1 n P, v <= q, v <= a. Each N in N_a is in M_1, as N_a is finite and in K_1. M_1, M_2 are in N_v, so h(N) = h_{M_1 M_2}(N) is in N_v by (iv). a and h(a) have the same levels and points. The requirement on new levels uses only levels and points. So v <= h(a). QED

Nothing was assumed about K_1 n K_2; `IsPicIn` gives nothing about it, and none is needed.

### 2.4 The size of the iteration
*Where size is needed.* (a) The diamond guesses functions omega2 -> omega2 (`exists_guessing_sequence`), so names for relations between reals must be coded by them. (b) The book for Martin's axiom needs aleph2 names. (c) 2^{aleph1} <= aleph2 at the end. `AllPic` gives c <= aleph2 (`AllPic.continuum_le`) without a size bound, but not (a)-(c).
*Repair.* Let e : omega2 -> H(aleph2)^{V1} be a bijection which is part of A* (2^{aleph1} = aleph2 in V1). If M is elementary in A*, then M = e[M n omega2]. So a condition is coded by a function omega -> omega2. Take the pool of all pairs (f, c), f a nice name of a function omega -> omega2 and c one fixed name of A*.
By induction |P_g| <= aleph2 and P_g has the aleph2-c.c. So there are at most (aleph2^{aleph1})^{aleph0} = aleph2 such names, by GCH in the ground model; at limits |P_g| <= aleph2^{aleph0} = aleph2.
For Lean one needs `csIter_size_le_aleph2` for this pool. The proof is the same, with omega x omega2 in place of the finite sequences of integers. The name c must be chosen definably, which is possible in a constructible ground model.
For (c) alone there is another way: MA(sigma-centred) at aleph1 gives 2^{aleph1} = c, by almost disjoint coding. I found no such theorem in the library.

## 3. Piece 1, in full

### 3.1 Setting
V satisfies CH and 2^{aleph1} = aleph2; S is a Souslin tree; R is a splitting far relation in V; no node of S forces a free sequence for R. Q = infinite sets modulo finite; U is Q-generic; V1 = V[U].
Q is countably closed. So V1 has the same reals and the same countable sequences of members of V, CH holds, and S is Souslin in V1 (`countablyClosed_preserves_souslin_tree`).
K_0 = {k_i : i < omega1} in V consists of nonprincipal ultrafilters of V, one containing each infinite b. (r_i), i < omega1, lists the infinite sets. (W_y, b_y) for y in K_0 is as in (2).
**A*** = (H(aleph2)^{V1}, membership, a well-order, **S, R, U, i -> k_i, i -> r_i, y -> (W_y,b_y)**, e). R and each k_i have size at most aleph1, so they are in H(aleph2). The notebook says "all parameters": R and S must be there, since (D_E) is used inside models.
*Models*: countable elementary submodels M of A*, D_M = M n omega1. They are members of H(aleph2).

**(I)** If M, N have the same level D and a in M n N is not empty, let f be the least map of omega1 onto a. f is in both, so M n a = f[D] = N n a. By induction on membership the collapses agree on M n N. So if the collapses of M and N are the same structure, h_{MN} is the identity on M n N. Also h_{NK} h_{MN} = h_{MK}, and h_{MN} restricted to a model X in M is h_{X, h_{MN}(X)}.
h_{MN}(X) = h_{MN}[X] is a model: X is elementary in M, and h_{MN} is an isomorphism onto N, which is elementary in A*.

T(D) = {y in K_0 : r_i in y for all i < D with r_i in U}. It is not empty: the countable set of these r_i is in V and has a pseudointersection b; a k_i containing b is nonprincipal, so it contains every r_i in question.

### 3.2 Pieces (1), (2), (3)
int W = {y : R(W^c,E) for some E in y}. y in int W implies W in y, since E is contained in W. int is monotone and commutes with finite intersections: R(W^c,E), R(W'^c,E') give R(W^c u W'^c, E n E').
b is *in cl c* if there are no infinite a in b and A with R(A,a) and A in y for all y in c. This passes to infinite a almost contained in b.

(1) *If b is in cl c, b in x, x in int W, then some y in c is in int W.* R(W^c,E), E in x. Take C with R(W^c,C), R(C^c,E). If C is in some y in c, then y is in int W. Otherwise C^c is in all of them; a = E n b is in x, so infinite, and R(C^c,a). Contradiction. CORRECT.

(2) *Each y and b have W and infinite a in b with y in int W, R(W,a).* Let R(A,B) split b, with R(A,C), R(C^c,B). If C is in y, take D with R(A,D), R(D^c,C) and put W = D, a = b n A. If C^c is in y, take D with R(C^c,D), R(D^c,B) and put W = D^c, a = b n B: then R(W^c,C^c) and R(W,a). CORRECT. So the b which have some W with y in int W and R(W,b) are dense in Q, and (W_y,b_y) exists with b_y in U.

(3) **(D)** *Let h be S-generic over V1, H in V1[h], H contained in K_0. Then some b in U is in no y in H, or some b in U is in cl c for a countable c contained in H.*
V1[h] = V[h][U], and U is Q-generic over V[h] (product). S adds no countable sequences, so Q is countably closed in V[h]. Let b_0 force the negation for a name of H. In V[h] choose by recursion, for x < omega1, a_x and b_x in Q, A_x and y_x in K_0, with b_x almost contained in a_x, as follows.
Let b^- be a pseudointersection of b_0 and the b_v, v < x, and c = {y_v : v < x}. b^- forces that c is contained in H and that b^- is not in cl c. So there are an infinite a_x in b^- and A_x with R(A_x,a_x) and A_x in y_v for v < x. a_x forces that some member of H contains a_x; let b_x <= a_x decide it as y_x.
Then y_x contains a_x, hence also a_v for v <= x, and A_v for v > x. So (A_x,a_x) is a free sequence for R in V[h], with witnesses y_x. Contradiction. CORRECT. (c is in V, because no countable sequences are added.)

**(D_E)** *For each S-name Y in V1 of a subset of K_0 there is b* in U such that for every h: if b* is in some y in Y_h, then Y_h is positive*, i.e. some b in U is in cl c for a countable c in V contained in Y_h. Take a countable maximal antichain of nodes t which decide the case of (D) and a set b_t, and b* in U almost contained in all b_t. CORRECT. The statement is about members of H(aleph2) and forcing with S, so it can be evaluated in A*.

### 3.3 The poset
A condition is (p,A*), with p a finite set N_p of models and points x_D for the levels D of N_p, such that
(i) models of the same level have the same collapse; (ii) if M is in N_p and D' > D_M is a level, M is in some M' in N_p of level D'; (iii) x_D is in T(D), and x_D = k_i with i less than the next level, if there is one; (iv) of 2.2.
A level D' >= D *counts for* D if x_D is in int W_{x_{D'}}. D counts for itself. q <= p if N_p is contained in N_q, the points agree, and for each level D of q which is not one of p and has a next level D^+ of p above it: x_D is in int W_{x_{D'}} for all levels D' of p which count for D^+.
*Transitivity.* Let r <= q <= p, let D be a level of r not in p, with next level B of p. If D is a level of q, use q <= p. Otherwise let B_1 be the next level of q; B_1 <= B. If B_1 = B, what counts for B in p counts for B in q. If B_1 < B, let D' in p count for B; then x_{B_1} is in int W_{x_{D'}} by q <= p, so D' counts for B_1 in q, and x_D is in int W_{x_{D'}} by r <= q.
*Adding a model N on top of p in N:* a condition below p, with any x_D in T(D), D = D_N. (iv) is trivial at the new level.

### 3.4 Main lemma
*Let N* be a countable elementary submodel of H(theta)^{V1} containing the poset, N_0 = N* n H(aleph2), D_0 its level, N_0 in N_p, h S-generic over V1, Z in N*[h] open dense in P. Then p is compatible with a member of Z n N*.*
*Proof.* We may assume p in Z. Let r be the part of p in N_0. Each level E < D_0 of p is a level of r: a model of level E is in some M_3 of level D_0, and h_{M_3 N_0} moves it into N_0, inside N_p by (iv).
r is a condition. (ii): if M is in N_0 and D_M < D' < D_0, take M_2 of level D' with M in M_2, and M_3 of level D_0 with M_2 in M_3; then h_{M_3 N_0} fixes M, and M is in h_{M_3 N_0}(M_2). (iv): h_{MN}(X) is in N, contained in N_0. So r is in N*, and p <= r, because the other levels of p are above those of r.

Let D_0 < ... < D_{l-1} be these levels, x_0, ..., x_{l-1} their points. C_l is the set of (y_0,...,y_{l-1}) such that some q <= r in Z has the levels of r and l further ones above them, with these points. C_i is the set of (y_0,...,y_{i-1}) for which {y : (y_0,...,y_{i-1},y) in C_{i+1}} is positive.
These are subsets of finite powers of K_0, so they have S-names in H(aleph2) n N* = N_0.

*(x_0,...,x_{i-1}) is in C_i.* For i = l use q = p. From i+1 to i: Y = {y : (x_0,...,x_{i-1},y) in C_{i+1}} contains x_i. Let M be N_0 if i = 0, and otherwise a model in N_p of level D_i with N_0 in M. M contains the name of C_{i+1}, and x_0,...,x_{i-1} by (iii). So M contains the set b* of (D_E) for Y. b* = r_j with j < D_i, and x_i is in T(D_i), so b* is in x_i. Hence Y is positive.

So the empty sequence is in C_0. Choose y_i in N* with (y_0,...,y_i) in C_{i+1} and y_i in int W for all W which count for D_0 in p: by elementarity of N*[h] there are witnesses c, b for positivity in N*[h] n V1 = N* (S is ccc). b = r_j with j < D_0, so b is in x_0. x_0 is in the interior of the finite intersection of these W. By (1) some y_i in c is in this interior, and c is contained in N*.
Take q in Z n N* for (y_0,...,y_{l-1}). Let s_0 consist of N_p, all h_{N_0 N}[N_q] for N in N_p of level D_0, and the points of p and q.
* (i): a model of p of level E < D_0 is in some N of level D_0, so it is h_{N_0 N}(X) for an X in N_r, contained in N_q. (ii): for h_{N_0 N}(X) and D' < D_0 apply h_{N_0 N} to (ii) for q; for D_0 use N; above, a model which has N as a member. (iii): the points of q have indices below D_0.
* s = closure of s_0. s <= q: the new levels are above those of q. s <= p: the new levels are the l upper levels of q; the next level of p above them is D_0, and y_i is in int W for all W which count for D_0. QED

### 3.5 Consequences
*Proper:* put N_0 on top of a condition in N*; every extension contains N_0. `IsNGenericIn` speaks of dense sets which need not be open; pass to the downward closure and choose a member above in N*.
*S stays Souslin.* Let A in N* be a P-name for a maximal antichain of S, p contain N_0, G x h generic over V1 with p in G. D = {(q,e) : for some a in S above or equal to e, q forces a in A} is dense and open. Z = {q : (q,e) in D for some e in h} is in N*[h] and open dense.
By 3.4 the conditions below a member of Z n N* are dense below p. So G has a member q of N* with (q,e) in D, e in h, and both can be taken in N*. So h meets A n N*. As h was arbitrary, A = A n N* is countable. The first three clauses of `IsBinarySouslinTreeIn` need only that omega1 is preserved. CORRECT.

### 3.6 Piece (5), the free sequence
Let L be the set of levels in the generic filter. It is uncountable, since any condition can be extended by a model of any large level. For D in L let D^- in L u {-1} be the predecessor of D in some condition p in G. If u in L is in (D^-,D], a common extension of p and a condition with level u shows x_u in int W_{x_D}.
Start with u_0 = D and continue with u_{i+1} = u_i^-. After finitely many steps this gives u_0 > ... > u_m such that each u <= D in L has x_u in some int W_{x_{u_i}}. Put A_D = union of the W_{x_{u_i}}, B_D = intersection of the b_{x_{u_i}}. Then R(A_D,B_D).
For u <= D, A_D is in x_u. For u > D in L let a condition in G have the levels u and all u_i. A model M of level u in it contains a model of level u_i, and x_{u_i} by (iii), so b_{x_{u_i}} = r_j for some j < u. As r_j is in U and x_u in T(u), B_D is in x_u.
List L increasingly as (d_x), x < omega1. For given y the ultrafilter x_u with u = d_{y+1} contains B_{d_x} for x <= y and A_{d_x} for x > y. This is `IsFreeSequenceOfPairs`. CORRECT.
*It stays one:* the property speaks of integers, finite sets of indices and membership in R. It holds in every larger model with the same omega1 and for every larger R.

## 4. The iteration, reflection, FP(S)
Ground model: constructible, S closed under merging (`diamondIn_exists_merging_souslin`). Countable supports, length omega2. At countably bounded g: Q at stage g, and at stage g+1 the repaired P for the guessed R_g, if R_g is a splitting far relation of V_g and no node of S forces a free sequence for it; otherwise trivial posets. At the other stages a poset on omega1 from a book, if it is a poset whose product with S is ccc; otherwise trivial. (`limitMix` treats limits; a definable case distinction at g+1 is needed too.)
* `AllPic`: Q, and posets on omega1, by `isPicIn_of_countable` (members of Q are sets of integers, so hereditarily countable); P by 2.3. V_g satisfies CH for g < omega2 by `csIter_ch`, and 2^{aleph1} = aleph2 by 2.4. aleph2-c.c. by `AllPic.aleph2CC`.
* S stays Souslin by `souslin_iteration_of_step`: its hypothesis is about one iterand over a stage where S is Souslin. Q: countably closed. X with X x S ccc: `b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree`. P: 3.5.
* *Martin's axiom for S* (`MartinAxiomFor`): a poset X on omega1 of V[G] with X x S ccc, and aleph1 dense sets, are in some V_g (`exists_stage_of_subset`). X x S is ccc in all V_g' with g' >= g, since an uncountable antichain there would still be one. The book treats X after g.
* *Coding.* By 2.4 list in M all nice names of sets of integers as (n_x), x < omega2. A name for R gives f : omega2 -> omega2, where f(<x,y>) is the index of a maximal antichain with labels which decides whether (n_x,n_y) is in R. The monotone test P(x,y) says: for indices below x the names and antichains concerned are P_y-names, all P_x-names of reals have an index below y, and for pairs of names below x the witnesses C of interpolation and the splitting pairs have names below y.
At a guessed countably bounded g each real of V_g is in some V_x, x < g. So R n V_g is in V_g, and it is a splitting far relation there. No lifting is needed: CORRECT.

**FP(S) in V[G].** *Each splitting far relation R has a node of S forcing a free sequence.* Suppose not, and let g be as above, with R_g = R n V_g. If a node t forced over V_g a free sequence for R_g, take h containing t generic over V[G]; it is generic over V_g, and the sequence is one for R in V[G][h]. So no node does this, P is used at g+1, and by 3.6 R_g, hence R, has a free sequence in V[G]. Contradiction. QED
*Below b:* if each infinite a in b is split by R, restrict R to subsets of b (interpolant C n b) and move it to omega by a bijection. A free sequence of the restriction is one of R.

## 5. After forcing with S
Let W = V[G], t_0 in S force that R is a splitting far relation without free sequence. For t <= t_0 (stronger) let **R_t** be the union of all symmetric F in W, closed under interpolation, with t forcing "F is contained in R".
*R_t is a far relation.* Disjointness holds as t forces it. Closing F under subsets keeps the interpolants. For unions let E = F u F', and let F'' consist of all (X u X', Y n Y') and (Y n Y', X u X') with (X,Y), (X',Y') in E. If C, C' are interpolants, (X,C), (C^c,Y), (X',C'), (C'^c,Y') are in E, so (X u X', C n C') and (C^c u C'^c, Y n Y') are in F''; for the reversed pair use (C n C')^c. t forces F'' to be contained in R. CORRECT.
*In W[h], h containing t_0, R is the union of the R_t, t in h.* A pair in R lies in a countable symmetric F contained in R and closed under interpolation. S adds no countable sets of reals, so F is in W, and some t in h, t <= t_0, forces it to be contained in R. CORRECT.

*The recursion, repaired.* List the nodes below t_0 as (t_x), x < omega1. Choose a_x almost decreasing, at limits by pseudointersections. If R_{t_x} splits every infinite subset of a_x, stop. Otherwise let a_{x+1} in a_x be infinite and not split by R_{t_x}. "Not split" passes to infinite sets almost contained in a_{x+1}.
If this never stops, t > aleph1 in W gives an infinite a almost contained in all a_x, split by no R_t, t <= t_0. But in W[h] some pair of R splits a, and it is in some R_t. Contradiction. So some R_t, t <= t_0, is splitting below some b.

*Homogeneity.* FP(S) gives s forcing a free sequence for R_t below b. Extend s, t to s', t' of the same height. Let h contain t', and let h* be the branch generated by the nodes s' u (u \ t'), u in h above t'.
These nodes are in S **by closure under merging**: s' u (u \ t') is contained in u u y for any y in S above s' of the height of u. h* is a cofinal branch of the Souslin tree S, so it is generic (`IsBranch.isGeneric`); W[h*] = W[h] by `extend_subset_of_branch`, used twice.
So R_t, hence R, has a free sequence in W[h], although t_0 is in h. Contradiction. QED
*For Lean:* `exists_ctm_martinAxiomFor_coherent` keeps only `Coherent S`. That says that two nodes of the same height differ finitely, not that finite changes stay in S. The new model must export the merging property as well. It is absolute here: z is determined by x, y and finitely many changes.

So FP holds in W[h]. With J (from "no uncountable Q-set", in Lean) B holds, by `B_of_splittingFarHasFreeSequence`.

## 6. The 13 values
In V[G]: Martin's axiom for S gives MA for sigma-centred posets, so not CH, t > aleph1, and with it s, b, d, cov(M), non(M) > aleph1; c = aleph2 by `AllPic.continuum_le`; 2^{aleph1} = c by 2.4. Then `holds_withoutTree_souslinTree` applies as it stands; its hypotheses are these facts and "no Souslin tree after S".

| Property | Value at the end | Reason |
|---|---|---|
| CH | false | c = aleph2, unchanged by S |
| 2^{aleph1} > c | false | 2.4; S keeps both values |
| s = aleph1 | false | `souslinTree_splittingNumberEqAleph1In_iff` |
| t > aleph1 | **false** | true in V[G], false after S, like every row of this cell |
| b, d > aleph1 | true | `souslinTree_boundingNumberEqAleph1In_iff`, b <= d |
| cov(M) > aleph1 | true | `souslinTree_meagreCoveringEqAleph1In_iff` |
| non(M) > aleph1 | true | b <= non(M) |
| every Q-set countable | true | `souslinTree_not_existsQSetIn` |
| Borel's conjecture | false | cov(M) > aleph1 |
| MA(aleph1) | false | t = aleph1 |
| Souslin's hypothesis | true | `CoherentTree.not_existsBinarySouslinTreeIn`; S itself has a cofinal branch |
| aleph1 disjoint closed sets | false | cov(M) > aleph1 |

These are the values of `realised_all_large_noTree`. "t > aleph1" must be used only in V[G] (in section 5), never after S. The notebook does this correctly.

## 7. Statements for Lean, piece 1 (not compiled)

### 7.1 Finite combinatorics, without forcing
Do this first. The structure lists exactly what the proofs in 2.2, 3.3 and the end of 3.4 use.
```lean
structure ModelSystem (𝓜 : Type*) (o : Type*) [LinearOrder o] where
  lev : 𝓜 → o
  mem : 𝓜 → 𝓜 → Prop                       -- X ∈ M
  same : 𝓜 → 𝓜 → Prop                      -- same level and same collapse
  map : 𝓜 → 𝓜 → 𝓜 → 𝓜                      -- map M N X = h_{MN}(X)
  same_equiv : Equivalence same
  lev_eq : ∀ {M N}, same M N → lev M = lev N
  lev_lt : ∀ {X M}, mem X M → lev X < lev M
  mem_trans : ∀ {X M N}, mem X M → mem M N → mem X N
  map_mem : ∀ {M N X}, same M N → mem X M → mem (map M N X) N
  map_same : ∀ {M N X}, same M N → mem X M → same X (map M N X)
  map_mono : ∀ {M N X Y}, same M N → mem X Y → mem Y M → mem (map M N X) (map M N Y)
  map_fix : ∀ {M N X}, same M N → mem X M → mem X N → map M N X = X          -- (I)
  map_comp : ∀ {M N K X}, same M N → same N K → mem X M → map N K (map M N X) = map M K X
  map_restrict : ∀ {M N X Y}, same M N → mem Y M → mem X Y →
    map Y (map M N Y) X = map M N X

structure IsSystem (𝔖 : ModelSystem 𝓜 o) (A : Finset 𝓜) : Prop where
  coll : ∀ M ∈ A, ∀ N ∈ A, 𝔖.lev M = 𝔖.lev N → 𝔖.same M N
  up : ∀ M ∈ A, ∀ N ∈ A, 𝔖.lev M < 𝔖.lev N → ∃ K ∈ A, 𝔖.lev K = 𝔖.lev N ∧ 𝔖.mem M K

def IsSymmetric (𝔖 : ModelSystem 𝓜 o) (A : Finset 𝓜) : Prop :=
  ∀ M ∈ A, ∀ N ∈ A, 𝔖.same M N → ∀ X ∈ A, 𝔖.mem X M → 𝔖.map M N X ∈ A

theorem IsSystem.exists_symmetric (hA : IsSystem 𝔖 A) : ∃ B, A ⊆ B ∧ IsSystem 𝔖 B ∧
    IsSymmetric 𝔖 B ∧ B.image 𝔖.lev = A.image 𝔖.lev                          -- 2.2

theorem IsSystem.trace (hA : IsSystem 𝔖 A) (hs : IsSymmetric 𝔖 A) (hN : N ∈ A) :
    let r := A.filter (𝔖.mem · N)
    IsSystem 𝔖 r ∧ IsSymmetric 𝔖 r ∧
      r.image 𝔖.lev = (A.image 𝔖.lev).filter (· < 𝔖.lev N)

theorem IsSystem.amalgam (hA : IsSystem 𝔖 A) (hs : IsSymmetric 𝔖 A) (hN : N ∈ A)
    (hB : IsSystem 𝔖 B) (hBN : ∀ X ∈ B, 𝔖.mem X N) (hr : A.filter (𝔖.mem · N) ⊆ B) :
    ∃ C, A ⊆ C ∧ B ⊆ C ∧ IsSystem 𝔖 C ∧ IsSymmetric 𝔖 C ∧
      C.image 𝔖.lev = A.image 𝔖.lev ∪ B.image 𝔖.lev
```
Then the order, for a point function `x : o → K` and a relation `inn : K → K → Prop` (`inn y z` for "y in int W_z", `inn y y`): prove transitivity as in 3.3, which uses no models.

### 7.2 The forcing statements
`M : CTM` with CH, `R ∈ M.carrier`, `hS`, `hT` for the tree S. `infPoset V` is Q (I found no such poset in the library). `N := M.extend _ hU` for a generic U. `params ∈ N.carrier` is A* of 3.1, with e. `symPoset params : ForcingPoset N.carrier` has the conditions (p, params), p fully symmetric. Hypotheses, called (H):
```lean
  (hCH : CHIn M.carrier)
  (hfar : IsFarOn ZFSet.omega (powersetIn M.carrier ZFSet.omega) R)
  (hsplit : IsSplittingFarOn ZFSet.omega (powersetIn M.carrier ZFSet.omega) R)
  (hfree : ∀ b (hb : IsGeneric (b3SouslinTreePoset S hS hT) b),
    ¬ HasFreeSequenceIn (M.extend _ hb).carrier R)
```
where `HasFreeSequenceIn K R` is `∃ A ∈ K, ∃ B ∈ K, IsFreeSequenceOn K (aleph1In K) (powersetIn K ω) ω R A B`.
```lean
theorem isPicIn_infPoset (V) [TransitiveModel V] : IsPicIn V (infPoset V)
  -- countably closed, then isPicIn_of_countable
theorem main_lemma (H) {θ K p b} (hK : IsCountableElemSubmodel N.carrier K (heredCardLtIn N.carrier θ))
    … (hp : modelOf K ∈ models p) (hb : IsGeneric (b3SouslinTreePoset S _ hT') b) {τ} (hτ : τ ∈ K)
    (hZ : (symPoset params).IsDense (val b τ)) : ∃ q ∈ K, q ∈ val b τ ∧ (symPoset params).Compat p q
theorem isPicIn_symPoset (H) : IsPicIn N.carrier (symPoset params)
theorem symPoset_keeps_souslin (H) {G} (hG : IsGeneric (symPoset params) G) :
    IsBinarySouslinTreeIn N.carrier S → IsBinarySouslinTreeIn (N.extend _ hG).carrier S
theorem symPoset_hasFreeSequenceIn (H) {G} (hG : IsGeneric (symPoset params) G) :
    HasFreeSequenceIn (N.extend _ hG).carrier R
theorem HasFreeSequenceIn.mono {K L} (h : K ⊆ L) (h1 : aleph1In L = aleph1In K) (hR : R ⊆ R') :
    HasFreeSequenceIn K R → HasFreeSequenceIn L R'
```
* `isPicIn_symPoset`: from `apply h (symPoset params).P = …` derive `apply h params = params`, then 2.3. Properness is `IsPicIn.proper`; do not prove it separately. `moves_of_filter` is not the right tool, since q is not a lower bound of a generic sequence. Prove `Moves` directly from (iv).
* `symPoset_keeps_souslin` is, together with `countablyClosed_preserves_souslin_tree`, the argument `hS` of `PartitionForcing.souslin_iteration_of_step`. The argument `hprop` is `AllPic.proper`.
* `isPicIn_symPoset` and `isPicIn_infPoset` give `AllPic` through `Supplies` and `supplies_limitMix`; then `csIter_hasAleph2CC`, `csIter_ch`, `AllPic.continuum_le`, `AllPic.aleph2CC` apply without change.

### 7.3 Missing in the library, beyond the notebook's list
1. The size bound of 2.4 for a pool of names of functions omega -> omega2.
2. `infPoset`, its countable closure, and genericity of U over V[h] (`prod_generic_split`, `prod_generic_comm`).
3. The coding of names for relations on reals for `exists_guessing_sequence` (section 4).
4. The merging property in the exported model, and the branch h* (section 5).
5. `MartinAxiomFor` after a countable-support iteration (named in the notebook).
Order: 7.1; 3.2; 3.4; 2.3; 3.6; then 1 and 3 of this list, which are the largest remaining risk; section 5 needs no new forcing.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
