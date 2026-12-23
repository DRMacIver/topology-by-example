# Property I without CH: further attempts on the proof side, and a ZFC construction from not CH

Continues section 2 of `property-I-5.md`. Notation as there: a counterexample to I in RO form is K = St(B) with
Clop(2^{omega1}) inside B inside RO(2^{omega1}), no nontrivial convergent sequence, no copy of beta N. The frame is
s = c > aleph1; the test case is MA(aleph1) + c = aleph2, or PFA.

*Use of Theorem 1 of property-I-5.md.* After the report property-I-check-5.md, Theorem 1 holds under
MA_{aleph1}(Fn(omega1,2)) (for example p > aleph1), or under cov(M) > aleph1 with a countable family **A**. This file
uses it only under p > aleph1 (in (a) and (c) below), which is covered by the repaired form.

Times are `date` stamps (UTC, 2026-12-23). They include writing.

## 0. Two facts used throughout (PROVED HERE, ZFC)

**F1.** If Clop(2^{omega1}) is inside B' inside RO(2^{omega1}) (any size), no point of St(B') has countable
pi-character. *Proof.* Let c_n (n < omega) be nonzero members of B' forming a local pi-base at y. Each c_n is regular
open with countable support S_n. Take xi outside the union of the S_n. The clopen set {x_xi = y_xi} is a neighbourhood
of y, so it contains some c_n. But c_n does not depend on xi, so it meets {x_xi = 1 - y_xi} as well. QED

**F2.** If |B'| < s and B' is a Boolean algebra, St(B') is sequentially compact. *Proof.* Let (u_n) be points; the
sets {n : b in u_n}, b in B', are fewer than s, so some infinite J is not split by any of them. The b with
{n in J : b in u_n} cofinite form an ultrafilter u, and (u_n : n in J) converges to u. QED
*Consequence.* In the frame s = c, for every subalgebra B' of B of size < c, St(B') has nontrivial convergent
sequences (it is infinite). A counterexample K must have weight c, and none of the convergent sequences of its
quotients of smaller weight lifts. Every argument that only meets aleph1 elements of B is therefore useless unless
the statement it gives about the quotient passes up to K.

## 1. Approach (a): PFA, or MA with a proper poset

**Start 02:33:39** (thought only until 02:35:16; then the referee's message; written from 02:47:40).

(a1) *The reflection obstruction (PROVED HERE).* Let Q be any poset in V with ⊩_Q "St(B) has a nontrivial convergent
sequence", and let Q be proper (for example Col(omega1, omega2) followed by a ccc poset). PFA gives, for a model N of
size aleph1 with N cap omega2 in omega2 and a filter G meeting the dense sets of Q in N, a sequence (x_n) of
ultrafilters of B cap N which converges in St(B cap N). By F2 and s = c such sequences exist anyway. What the
reflection adds is N-genericity of the sequence, a property relative to B cap N only. A convergent sequence of St(B)
needs the decision of aleph2 = |B| sets. So the forcing axiom, applied to any poset adding a convergent sequence,
gives no information unless one has a lemma "convergence in St(B cap N) for N-generic sequences, for stationarily
many N, implies convergence of a lift in K". For arbitrary convergent sequences of the quotients such a lemma is
false: under PFA (b = c) the Efimov space of Dow-Shelah (PUBLISHED, read in an earlier parcel at the level of the
statement) has no convergent sequence, while its quotients of weight aleph1 have them by F2. For N-generic sequences
I have no such lemma.
The same holds for copies of beta N: beta N in K needs c = aleph2 independent clopen sets, and B cap N has only
aleph1. Of the three outcomes of I only "a point of countable pi-character" is a statement about a countable object,
and F1 shows that it never holds in RO form. So a PFA proof of I must, in the RO form, produce an object of size
aleph2 from aleph1-sized reflections.

(a2) *Collapsing first (PROVED HERE).* Let Q = Col(omega1, omega2) * R. Col(omega1, omega2) is countably closed, so
it adds no omega-sequences of ordinals: the reals, RO(2^{omega1}) and B are unchanged, and F1 still applies. It does
add new subsets of omega2, so St(B) may acquire new points. In V^Col CH holds, so I holds there (CH => I), and by F1
St(B) has a nontrivial convergent sequence or a copy of beta N in V^Col. Neither need come from V: the convergent
sequence may consist of new points, and a copy of beta N there needs only aleph1 = c independent sets. So after the
collapse the hypotheses on K are no longer usable, and R works with a space for which I already holds.
*Exact point:* the hypothesis "no map onto [0,1]^c" has to be turned into a combinatorial statement about B in V
before the collapse. Corollary 6 and Theorem 7 of property-I-5.md are statements of this kind (about clopen sets and
countable families of fibres), and the collapse does not strengthen them.

(a3) *Moore-Mrowka/Balogh pattern.* Under PFA a compactum of countable tightness is sequential (Balogh, PUBLISHED,
not read). So K has uncountable tightness, hence a free omega1-sequence, and some closed Y in K maps onto omega1 + 1
(property-I-4.md, P5). Balogh's posets are side-condition posets of finite chains of countable elementary models
which choose points x_delta in the fibres over delta with neighbourhood promises, adding a copy of omega1 or a
convergent sequence. *Exact point:* the promises are clopen sets of B; a generic for N meets only B cap N, so the
continuity of delta -> x_delta holds in St(B cap N) only (a1), and in Balogh's proof countable tightness supplies
points of countable character in closures of countable sets. Here every point in the closure of a countable set,
not in the set, has character aleph2 (characters <= aleph1 < p give convergent sequences; property-I-5.md, proof of
Theorem 7). The step "countable tightness gives a G_delta point" has no substitute.

(a4) *OCA on pairs (PROVED HERE, the dichotomy; the conclusion fails).* Fix a countable A and generic points as in
Theorem 1 (under p > aleph1), and aleph2 sets b_a (a < omega2) splitting every point over p = u|A (Corollary 2). For
a, a' put a ~ a' if all four Boolean combinations of b_a, b_a' meet the fibre over p. Each b_a has countable support,
and b_a is coded by a real r_a; ~ is not open in the reals r_a in general (meeting a fibre is a closed condition),
so OCA does not apply directly. With an open strengthening (all four combinations contain a basic cylinder meeting
the fibre) OCA gives an uncountable ~-homogeneous set or a cover of the aleph2 reals by countably many
anti-homogeneous sets. *Exact point:* homogeneous for pairs gives 2-independence only, and OCA homogeneous sets have
size aleph1 only; beta N needs aleph2 sets independent in all finite combinations.

(a5) *Partition form of Corollary 6 (PROVED HERE).* Let M map onto T^omega, T with a point p of character c = kappa
regular, and suppose that for kappa many e there are clopen partitions b^e_0, b^e_1, b^e_2 of M such that each piece
misses infinitely many of the fibres F^e_k over q^e_k and contains infinitely many of them. Then M contains beta N.
*Proof.* Theorem 5 applies to b^e_0 directly: it contains infinitely many F^e_k and is disjoint from infinitely many
(those in b^e_1). QED. So partitions give nothing beyond Theorem 5. *The case left by Theorem 5* is: for almost all
e and every clopen b, only finitely many F^e_k lie inside b, or only finitely many are disjoint from b; all other
F^e_k are split by b.

(a6) *Centredness of the limit sets (PROVED HERE that the obvious route fails).* With L_J as in Corollary 6, the sets
L_J are pairwise intersecting. If they had a common point h, every neighbourhood of h would meet almost all F^e_k.
*Exact point:* pairwise does not give centred. If L_{J_1}, L_{J_2}, L_{J_3} (J_i disjoint) have empty intersection, take
clopen c_i containing L_{J_i} with empty intersection. Each c_i contains almost all F^e_k, k in J_i (a point of
F^e_k outside c_i for infinitely many k in J_i would give a cluster point in L_{J_i} outside c_i). Then b = c_1 cap c_2
misses almost all F^e_k, k in J_3, so by Corollary 6 it contains only finitely many F^e_k; it still meets L_{J_1} cap
L_{J_2}. This does not contradict Corollary 6, and I have no argument excluding such triples.

**End of (a): 02:50:58.** Recorded for (a): 02:33:39-02:35:16 and 02:47:40 to this stamp.

## 2. Approach (b): an iteration of length omega2 that catches small counterexamples

**Start 02:51:03.**

Setting: V satisfies GCH; P_{omega2} is a finite-support iteration of ccc posets Q_alpha of size <= aleph1, with
Cohen reals added cofinally; G is generic; B in V[G] refutes I in RO form. Then c = aleph2 and V[G_alpha] satisfies CH
for alpha < omega2.

(b1) *Reflection (standard closure argument, PROVED HERE in outline).* Each b in B has a code (a countable support and
a regular open subset of the Cantor cube on it), and each code lies in some V[G_beta], beta < omega2 (a nice name for
a real uses countably many antichains). Fix a nice name for the set of codes. The set C of alpha < omega2 such that
B_alpha := B cap V[G_alpha] is in V[G_alpha], with a P_alpha-name obtained by restricting the name, contains a club
relative to cofinality omega1. For alpha in C of cofinality omega1, St(B_alpha) has, in V[G_alpha], no point of
countable pi-character (F1), so by CH => I it has a convergent sequence or a copy of beta N there.
*Exact point 1.* The quotient St(B_alpha) is never itself a counterexample at the stage alpha (CH => I), so there is
no small counterexample to catch. What can be caught is only the trace B_alpha of the final algebra, and Q_alpha has
to force a property Phi(B_alpha) such that no counterexample B with B cap V[G_alpha] = B_alpha exists in the final
model. The copy of beta N, or the convergent sequence, which St(B_alpha) has in V[G_alpha], is useless as Phi: by F2
the sequence does not lift, and the copy of beta N stops being one when new subsets of omega are added after alpha.

(b2) *Generic points from the iteration (PROVED HERE).* Assume also that Q_alpha = Fn(omega1,2) for alpha in a set
S of stage indices of cofinality omega1 in C, and that p > aleph1 holds in V[G] (the iteration also forces MA(aleph1)
by bookkeeping). For alpha in S let x_alpha in 2^{omega1} be the generic point added by Q_alpha.
(i) Over x_alpha there is exactly one point u_alpha of St(B_alpha): for c in B_alpha, c and its complement not c in
RO(2^{omega1}) have dense open union, coded in V[G_alpha], so x_alpha is in one of them.
(ii) For every countable delta, A = Clop(2^delta), and every c in B_alpha, the point x_alpha|delta (that is, u_alpha|A)
is not on the boundary of pi_A(c): this boundary is closed nowhere dense in 2^delta and coded in V[G_alpha], and
x_alpha|delta is Cohen over V[G_alpha].
(iii) Hence the claim in the proof of Theorem 1 (a) of property-I-5.md holds at u_alpha for **every** b in B with
support inside delta (it uses genericity only for the members c of the point y, which lie in B_alpha): b splits all
points of St(B_alpha) over x_alpha|delta or none. And (b) holds as well.
(iv) A b_alpha as in (b) exists: St(B_alpha) is separable (it maps irreducibly onto the separable 2^{omega1}), and
u_alpha has character <= aleph1 < p and is not isolated, so a nontrivial sequence y_j converges to u_alpha; lifts in K
have no convergent subsequence, so some b_alpha in B contains infinitely many of them and misses infinitely many.
Let delta_alpha be a countable ordinal containing supp(b_alpha).
So the Cohen points of the iteration give the conclusion of Theorem 1 for all the algebras B_alpha at once.

(b3) *Many b_alpha with the same delta, and the exact point where it stops (PROVED HERE).* aleph2 many alpha in S have
the same delta_alpha = delta; thin them further so that b_alpha is in V[G_alpha'] for alpha < alpha' in the set S'.
Put A = Clop(2^delta). For alpha < alpha' in S', b_alpha is in B_alpha'. The closed sets pi_A(b_alpha) and
pi_A(not b_alpha) cover 2^delta (if some a in q misses b_alpha, then a is below not b_alpha, and every member of q
meets a), and their intersection lies in the boundary of b_alpha in 2^delta (if q is in the open set b_alpha, a
cylinder of q lies inside b_alpha and misses not b_alpha). This boundary is nowhere dense and coded in V[G_alpha'],
so x_alpha'|delta lies in the interior of exactly one of the two sets, and the whole fibre of K over x_alpha'|delta
lies on one side of b_alpha, while b_alpha' splits it.
*Consequence.* The b_alpha (alpha in S') are regular open subsets of 2^delta; they are independent in K iff they are
independent in RO(2^delta), since Boolean combinations in B are computed in RO(2^{omega1}). Independence of size c is
possible in RO(2^delta), but the construction does not give it: over each x_alpha'|delta the earlier b_alpha are
constant, and a prescribed combination of sides of b_{alpha_1}, ..., b_{alpha_m} is reached only if the corresponding
regular open intersection is nonzero, which is exactly what is to be proved.
*The constraints of (b2)-(b3) do not give independence (PROVED HERE, an example in 2^omega).* For z in 2^omega let
b_z be the union of the cylinders [z|n, 1 - z(n)] with n even, and Delta(w,z) the first place where w and z differ;
so b_z = {w : Delta(w,z) even}, a regular open set whose boundary is {z}. Thus z is on the boundary of b_z and every
z' different from z is in the interior of b_z or of its complement, as in (b3). But take z_1, z_2, z_3 with
z_2(0) = z_3(0) different from z_1(0). If w is outside b_{z_1}, then Delta(w,z_1) is odd, so w(0) = z_1(0) and
Delta(w,z_2) = Delta(w,z_3) = 0, so w is in b_{z_2}. Hence the complements of b_{z_1} and b_{z_2} are disjoint, and no
three of these sets, indeed no two, need be independent. So any proof along (b) must use more of K than the fact that
the later b_alpha split the fibre over the new generic point and are constant over the others.

**End of (b): 02:53:53.**

## 3. Approach (c): clopen sets that split almost all fibres on one side

**Start 02:53:53.**

Setting of Theorem 5 and Corollary 6 of property-I-5.md: pi : M -> T^omega onto, M zero-dimensional without beta N,
T with a point p of character c = kappa regular, fibres F^e_k over q^e_k, and F_infty the fibre over (p, p, ...).

(c1) *Reformulation by ultrafilter limits (PROVED HERE).* For fixed e, k -> F^e_k extends to a continuous map Phi_e
from beta omega into the hyperspace of closed sets of M (Vietoris topology; the hyperspace of a compactum is compact
Hausdorff). For W in omega* and clopen b: Phi_e(W) is inside b iff {k : F^e_k inside b} is in W, and Phi_e(W) meets b
iff {k : F^e_k meets b} is in W (the sets {F : F inside b} and {F : F meets b} are clopen in the hyperspace). Each
Phi_e(W) is nonempty and lies in F_infty (q^e_k -> (p, p, ...) and the graph of pi is closed).
Hence the conclusion of Corollary 6 for e says exactly: **the closed sets Phi_e(W), W in omega*, pairwise intersect**
(two disjoint ones are separated by a clopen b, which then contains F^e_k for a set of k in W and misses F^e_k for
a set of k in W'; conversely such b gives disjoint limits). And "b splits F^e_k for W-almost all k" says "b splits
Phi_e(W)". If a clopen b contains x^e_k for k in an infinite J and misses x^e_k for k in an infinite J' (lifts
x^e_k in F^e_k), then by Corollary 6 either almost no F^e_k lies inside b, and b splits F^e_k for almost all k in J,
or almost no F^e_k misses b, and b splits F^e_k for almost all k in J'. So b splits Phi_e(W) for all W containing J,
or for all W containing J'. This is point (i) in the present language.

(c2) *Openness gives each side separately (PROVED HERE).* Assume pi is open, and for kappa many e let b_e split
F^e_k for all k in an infinite set J_e. Then pi(b_e) and pi(M minus b_e) are open neighbourhoods of q^e_k, k in J_e.
Define O(e,k), g(e,k), t(e,k), t(e) and the thin set G exactly as in the proof of Theorem 5, with O(e,k) a basic open
set around q^e_k inside pi(b_e) or inside pi(M minus b_e) as prescribed. The same choice of k_m < ... < k_1 and of the
point y shows: **for e_1 < ... < e_m in G and prescribed sides, the fibre over y meets each prescribed side of each
b_{e_j}.** It does not show that the fibre meets their intersection.

(c3) *The gap is real at this level (PROVED HERE, an example).* Let X = kappa + 1 with the order topology, M = T^omega x X,
pi the projection (open), and b_e = T^omega x [0, e] for e < kappa. Each b_e is clopen and splits every fibre {t} x X,
so the hypotheses of (c2) hold for all e. The b_e form a chain, so no two of them are independent. So a proof along
(c) cannot use arbitrary sets b_e that split almost all fibres; it has to choose them, and the only freedom is in the
lifts x^e_k, since the b_e are supplied by the failure of convergence of the lifts.
(Whether this M has the properties of a counterexample is irrelevant; the example tests only the implication.)

(c4) *Choosing the lifts (PROVED HERE for countably many neighbourhoods; then the exact point).* Fix W in omega* and
a point h of Lambda_e = Phi_e(W). For clopen neighbourhoods N_0, N_1, ... of h, the sets
A_n = {k : F^e_k meets N_0 cap ... cap N_n} are in W and decrease. For k in A_0 let n(k) be the largest n <= k with k in
A_n, and pick x^e_k in F^e_k cap N_0 cap ... cap N_{n(k)}. For k in A_n with k >= n, n(k) >= n, so x^e_k is in N_n
for W-almost all k. QED. So the W-limit of the lifts can be made to lie in any prescribed G_delta set around h.
For aleph1 neighbourhoods the same diagonalisation needs a choice of finite sets F_k inside omega1 with every i in
almost all F_k and F^e_k meeting the intersection over F_k for each k; I have not proved this from p > aleph1
(GUESS: it is the statement that h is a limit point of a W-sequence in a quotient of weight aleph1, which needs an
argument like F2 that I do not have for sets in place of points).
*Exact point:* h has character aleph2, and a splitter b_e can be any clopen set outside the neighbourhoods controlled
by the choice. So the lifts can be steered against at most aleph1 (proved: countably many) of the aleph2 possible
splitters, which is the reflection obstruction of (a1) inside a single fibre.

(c5) *A product inside every counterexample, without openness (PROVED HERE).* For a countable I inside omega1 let
B_I = B cap RO(2^I) (the members of B with support inside I) and T_I = St(B_I).
**Lemma 8.** (i) T_I contains no beta N. (ii) If I_n (n < omega) are pairwise disjoint countable sets, K maps
continuously onto the product of the T_{I_n}. (iii) If |B| = c = aleph2, then |B_delta| = aleph2 for all large
countable ordinals delta.
*Proof.* (i) Let D be a countable discrete subset of T_I with closure beta N, and choose one preimage in K for each
point of D, giving D'. For disjoint E, E' inside D' the images have disjoint closures in T_I, separated by a clopen set
of T_I, whose preimage separates E from E'. So D' is discrete and its closure is beta N. But K has no beta N.
(ii) Let C be the subalgebra of B generated by the B_{I_n}. If c_1, ..., c_m are nonzero members of B_{I_{n_1}}, ...,
B_{I_{n_m}} with n_1, ..., n_m distinct, then c_1 cap ... cap c_m is nonzero in RO(2^{omega1}): the c_i are nonempty
open sets depending on disjoint sets of coordinates. So C is the free product of the B_{I_n}, St(C) is the product of
the T_{I_n}, and the inclusion of C in B gives the map. (iii) B is the union of the increasing chain B_delta
(delta < omega1), since every member has countable support, and cf(omega2) > omega1. QED
**Theorem 9 (PROVED HERE; c regular).** Let K refute I in RO form. If there are pairwise disjoint countable I_n
(n < omega) such that each T_{I_n} has a point p_n of character c, then the conclusion of Corollary 6 holds for K with
T^omega replaced by the product of the T_{I_n}: for all but fewer than c of the e, no clopen set of K contains
infinitely many of the fibres F^e_k and misses infinitely many.
*Proof.* Theorem 5 and its proof go through for a product of different factors T_n with points p_n of character
kappa: choose bases (N^n_d : d < kappa) at p_n and z^n_e different from p_n in the intersection of the N^n_d, d < e; let
q^e_k have z^k_e at the place k and p_n at every other place n. An open set O around q^e_k restricts finitely many
places; at each restricted place i different from k its factor is a neighbourhood of p_i, so it contains N^i_d for
some d and hence z^i_{d'} for all d' > d. This gives t(e,k), and the rest of the proof is unchanged (it never used
that the factors are equal). Apply this to M = K and the map of Lemma 8 (ii). QED
This removes the openness hypothesis of Theorem 7, at the price of the hypothesis on the blocks.
**Dichotomy (PROVED HERE).** Either infinitely many pairwise disjoint countable I have T_I with a point of character c
(and Theorem 9 applies), or there is a countable D inside omega1 such that for every countable I disjoint from D all
points of T_I have character < c. *Proof.* A maximal family of pairwise disjoint such I is finite in the second case;
let D be its union. QED
In the second case, with c = aleph2 and p > aleph1, every T_I (I disjoint from D) is a separable compactum
(irreducible preimage of 2^I) all of whose non-isolated points are limits of nontrivial convergent sequences
(character <= aleph1 < p, and every point is in the closure of a countable set not containing it).
*Exact point in the second case:* I have no argument that K, which maps onto T_D x St(B cap RO(2^{omega1 minus D})),
gets a convergent sequence or beta N from the factor over omega1 minus D, whose countable sub-blocks are all
"Frechet at every point" quotients. The convergent sequences of the T_I do not lift (F2 in spirit: their splitters
have supports leaving I).

(c6) *The second case of the dichotomy (PROVED HERE; p > aleph1, c = aleph2).* Let J = omega1 minus D and
B_J = B cap RO(2^J). Then St(B_J) is sequentially compact.
*Proof.* (1) For countable I inside J, T_I is sequentially compact: if (y_j) is a sequence in T_I and x a cluster
point, the sets {j : y_j in N}, N in a local base of size <= aleph1 at x, have infinite finite intersections, so by
p > aleph1 they have an infinite pseudointersection L, and (y_j : j in L) converges to x.
(2) Write J as the union of an increasing continuous chain of countable sets I_a (a < omega1). Given points x_j of
St(B_J), choose infinite sets L_a decreasing mod finite such that the images of (x_j : j in L_a) converge in T_{I_a}:
at successors and at limits first take a pseudointersection of the earlier L's (countably many), then apply (1) in
T_{I_a}. By t >= p > aleph1 the L_a have an infinite pseudointersection L. Every member of B_J has countable support,
hence support inside some I_a, so it contains almost all or almost none of the x_j, j in L. So (x_j : j in L)
converges in St(B_J). QED
So in the second case K maps onto T_D x St(B_J), with T_D of countable pi-weight and without beta N (Lemma 8) and
St(B_J) sequentially compact. *Exact point:* the members of B that mix coordinates of D and of J are not controlled.
A convergent subsequence in St(B_J) of the images of a sequence in K is split by a member of B whose support meets D,
and I do not have a lemma that converts these mixed splitters into points of character c in blocks disjoint from D.

**End of (c): 02:58:19.**

(d) *Addendum on the proof side, start 02:58:48.* **Lemma 10 (PROVED HERE; p > aleph1, c = aleph2).** If K refutes I in RO
form, some countable I has T_I with a point of character c. *Proof.* Otherwise every T_I is sequentially compact by
(c6)(1), and the tower argument of (c6)(2) with J = omega1 makes K sequentially compact; an infinite sequentially
compact space has a nontrivial convergent sequence. QED (In (c6)(1) only character < p was used; here every
character is <= aleph1 < p.) So the dichotomy is about whether such blocks can be found disjoint from one another.
*Recursion, and why it does not end.* In the second case, a fibre of K over a point of T_D maps onto St(B_J) and so onto
2^J; an irreducible closed part of it is again a counterexample in RO form, over the coordinates J. The dichotomy
applies again, giving D_1 inside J, and so on; an irreducible closed part of the intersection after omega steps is again a
counterexample in RO form over omega1 minus (D u D_1 u ...) (by compactness the intersection maps onto that cube). Nothing forces the first case to occur, and the first case gives only Theorem 9, not a
contradiction.

**End of (d): 03:01:24.**

## 4. The other side: a ZFC construction of a counterexample from not CH alone

**Start 03:01:34.** Since SL (s < c, s < aleph_omega) gives not I, a ZFC proof of "not CH implies not I" would have to
construct a counterexample when s = c > aleph1 (or s >= aleph_omega), with no further hypothesis.

(z1) *What not CH supplies (PROVED HERE).* The measure criterion 4.3 of property-I-2.md needs |B_0| < c and fewer than
c colours. With B_0 = Clop(2^{omega1}) these are exactly provided by not CH: |B_0| = aleph1 < c, and aleph1 colours
are allowed. Every space built over B_0 by a continuous chain of simple extensions B_{a+1} = B_a(b_a) (a < c) maps onto
2^{omega1}, so an irreducible closed part of it has no point of countable pi-character (F1), and 4.3 excludes beta N
whenever the colouring condition holds. So a ZFC construction "from not CH" naturally has the form: a chain of
length c of simple extensions over Clop(2^{omega1}), killing all convergent sequences, with a colouring by aleph1
colours as in 4.3. Under CH this form is not available (B_0 would have to be countable).

(z2) *Which sets can be split (PROVED HERE).* (i) Over B_0 = Clop(2^{omega1}) no simple extension inside
RO(2^{omega1}) splits a single point: the split set of b is the boundary of the regular open set b, which is a
cylinder over the boundary of b in 2^{supp b}, nonempty and of size 2^{aleph1}. (ii) Cylinders over single points
occur: for countable S enumerated as (s_m), z in 2^S, M inside omega infinite and coinfinite, let
b(S,z,M) = {w : Delta(w|S, z) is in M}, Delta the first m with w(s_m) different from z(s_m). It is a union of
cylinders, its closure adds exactly C(S,z) = {w : w|S = z} (each set {Delta = m} is clopen), so it is regular open
with boundary C(S,z). (iii) *Killing one sequence.* If x_n -> x in St(B_a), with distinct images y_n -> y in
2^{omega1}, choose a countable S such that the y_n|S are distinct and different from y|S, and pass to a subsequence
with distinct values Delta(y_n|S, y|S). With M = {Delta(y_n|S, y|S) : n in A}, A infinite and coinfinite, the set
b(S, y|S, M) contains y_n for n in A and misses it for the other n, so no lift of (x_n) converges. Sequences with
eventually constant images (inside one fibre) are killed as well (PROVED HERE): pass to a subsequence with pairwise
disjoint clopen neighbourhoods c_n in B_a of the x_n (possible for distinct points converging to x, choosing c_n
not containing x and thinning), and let b be the join of the c_n, n in A, in RO(2^{omega1}). Then c_n is below b for
n in A and disjoint from b otherwise (complete distributivity of finite meets over joins), so x_n is in b exactly for
n in A, and every neighbourhood of x meets both sides. This works for every convergent sequence, inside a fibre or
not; its split set contains x and may be larger. Its split set is the set of points in the closure of both
unions (of the c_n with n in A, and with n not in A), a closed subset of the remainder of the disjoint family (c_n).
For 4.3 this is the difficulty of (z3) again: two such remainders, for different sequences, meet in general without
either lying on one side of the other set, so they need different colours unless the kills are arranged in a tree.

(z3) *The colouring condition, and the exact point where it fails (PROVED HERE up to the last step).* For kills of
the same colour with disjoint cylinders C(S_a, z_a) the condition of 4.3 holds. For nested cylinders it can be met
by killing only a subsequence that lies almost on one side of each earlier set of the same colour whose split set it
meets: fewer than c sets do not split all subsequences, since s = c (if s < c, not I is already known). The rest of
the sequence is killed later inside the other side. *Exact point:* the new set b_beta must have its whole split set
on one side of each such earlier b_alpha, that is, b_beta must be constant, on each of these earlier sides, outside
the chosen one. These are up to aleph1 or more constraints (a colour class has c members, and c = aleph2 > aleph1),
while b_beta is a single regular open set with countable support; I see no way to meet them, and with aleph1 colours
the pigeonhole puts c kills into one class. This is the same difficulty as Lemma Pi in a new form: one countable
object (b_beta) against uncountably many earlier ones.

(z4) *Bookkeeping (an observation, not a theorem).* In a chain of length c the space X_a has
weight |a| + aleph1 and up to 2^{|a| + aleph1} points; a CH-style construction must treat every sequence of every X_a,
or at least every sequence of the final space, at some stage. A sequence of the final space is a countable set of
ultrafilters of B; it is determined by its projection to X_a only for large a, and the number of candidates at stage
a is |X_a|^omega, which can be 2^{aleph1} > c in ZFC + not CH (for example in the row with 2^{aleph1} = aleph4 of
property-I-5.md, section 1.2). So the construction would have to kill sequences without listing them, as
Dow-Shelah do under b = c with a dominating-function argument (PUBLISHED, read in an earlier parcel at the level of
the statement). s = c gives d = c (s <= d); whether s = c > aleph1 is consistent with b < c and
2^{aleph1} > c together I have not checked, so I do not claim that the bookkeeping fails in the frame s = c.

(z6) *A level-by-level construction (PROVED HERE: the reduction and the colouring; the construction itself
stops at one point).* Write T_delta = St(B cap RO(2^delta)) for countable delta (Lemma 8).
(i) If cf(c) is not omega1 and no T_delta contains beta N, then K contains no beta N: this is the beta N part of the
proof of 4.2 of property-I-2.md, since K is the limit of the T_delta (every member of B has countable support).
With Lemma 8 (i): **for cf(c) different from omega1, K contains beta N iff some T_delta does.** (In ZFC cf(c) = omega1
is possible, so this reduction is not available from not CH alone.)
(ii) Build all T_delta along one chain of stages a < c, so that a new set b with support inside delta', added at
stage a, is put into every algebra of level delta'' >= delta'. Colour such a b by its level delta' (countably many
colours below any delta''). Suppose that each b of level delta' splits, in T_{delta',a}, exactly one point t'. Then the
colouring condition of 4.3 holds in every T_{delta''}: for alpha < beta of the same colour delta', the split set
Z_beta in T_{delta''} lies over the single point t'_beta of T_{delta',beta} (a point over any other point of T_{delta'}
decides b_beta already there), and the preimage of Z_alpha lies over the closed set Q of points of T_{delta',beta}
descending from the two points into which t'_alpha was split; each point of Q lies in b_alpha or in its complement.
If t'_beta is not in Q, the two sets are disjoint; if it is, Z_beta lies over a point inside b_alpha or inside its
complement, hence on one side of b_alpha. So by 4.3 (with B_0 =
Clop(2^{delta''}) countable and countably many colours) no T_{delta''} contains beta N, and by (i) neither does K when
cf(c) is not omega1.
(iii) *Single-point kills are possible at points of countable character (PROVED HERE).* If t' is a point of countable
character in T_{delta',a}, the limit of distinct t'_n, and A is infinite and coinfinite, take clopen U_0 = T, U_m
decreasing with intersection {t'}. Each annulus U_m minus U_{m+1} is compact open and contains finitely many t'_n;
split it into clopen pieces separating these points, and let W_0 be the union of the pieces containing some t'_n with
n in A, together with one fixed choice for the others. W_0 and its complement W_1 in T minus {t'} are open and both
accumulate at t'; the regular open element of RO(2^{delta'}) corresponding to W_0 splits exactly t'. Every simple
extension, and every inverse limit of countable cofinality, keeps countable character.
(iv) *Exact point.* At stages a of cofinality omega1 (and larger) the limit points acquire character aleph1 or more,
and then (iii) is not available; in 2^{omega1} itself no point can be split alone (z2 (i)). A length-c chain must pass
through such stages, while sequences appearing there must still be killed. Under CH the chain has length omega1 and
all stages are countable, which is why the CH construction works. I have no single-point kill at points of
uncountable character, and without it the colouring of (ii) is lost.

(v) *A restriction on where kills are needed (PROVED HERE).* If a point t' of a compactum has a decreasing
neighbourhood base (U_xi : xi < omega1), no sequence of points different from t' converges to it: each such point
t'_n lies outside some U_{xi_n}, and U_zeta, zeta the supremum of the xi_n, contains none of them. So the kills of
(iii)-(iv) are needed only at limit points whose character is not carried by such a tower; points split cofinally
often along a chain of cofinality omega1 need not have such a base, and I have not determined which points of the
limit stages are limits of sequences.

(vi) *Larger split sets with aleph1 colours (PROVED HERE under a stated assumption; then the exact point).* 4.3
allows aleph1 < c colours, so kills may split larger sets. Read the condition of 4.3 as: Z_beta meets the preimage of
Z_alpha only on one side of b_alpha. Call the earlier kills alpha of the colour of beta whose split-set preimage
contains the new limit point t'_beta the branch of beta. *Assumption:* Z_beta can be chosen inside a closed
neighbourhood of t'_beta that meets the preimages of the split sets of no other earlier kill of that colour (I have
not shown this; it fails if t'_beta is in the closure of the union of infinitely many such preimages).
Under it, only the branch matters. Take b_beta = b' meet s, where s is the meet in RO(2^{omega1}) of the chosen sides
of the b_alpha, alpha in the branch. This s is in RO(2^{omega1}) and has countable support (every
element of RO(2^{omega1}) has, by ccc); every point outside one of the sides decides b_beta, so Z_beta lies in all the
sides, and the condition holds for the whole branch.
*Exact point:* the kill needs infinitely many terms of the sequence inside every side of the branch. The subsequence
given by s = c lies almost inside each side separately, and for a branch of infinite length that leaves possibly no
term in all of them. The kills of the subsequences of one sequence form a tower of length up to c = aleph2 > aleph1, so
some colour is used aleph2 times among them, and I have no way to keep its branches finite.
*Refinement (PROVED HERE).* Each chosen side contains t'_beta, so the sides meet in a closed set G containing t'_beta.
If almost all terms x_n lie outside G, each such x_n is outside some single side, while each side contains almost all
terms (the sequence converges to t'_beta). So the obstruction is exactly that t'_beta is a limit of the sequence but
not of its part inside G, and it can occur as soon as the branch has infinitely many members.

(vii) *Why uncountable character cannot be avoided when t > aleph1 and cf(c) > omega1 (PROVED HERE).* Consider a
chain construction as in (ii) which succeeds (the final space has no convergent sequence), with single-point kills.
Let (t_n : n in J_0) converge at some stage. Recursively, let xi_{e+1} be the first stage after xi_e at which the
current limit of the lifts along J_e is split (it exists, as the final space has no convergent sequence), and let
J_{e+1} be an infinite part of J_e lying on one side of that split; at limits e < omega1 take a pseudointersection.
By t > aleph1 the tower (J_e : e < omega1) has an infinite pseudointersection J*. Let a be the supremum of the xi_e,
of cofinality omega1, and a < c since cf(c) > omega1. The lifts along J* converge at every stage below a to the point
of the branch, hence at stage a to its limit t*. t* has uncountable character: a countable base at stage a comes
from some stage xi_0 < a, and a later split of an ancestor of t* has both sides accumulating at that ancestor, so a
basic set from stage xi_0 around t* contains points of the other side. So J* has to be killed at a point of
uncountable character, where (iii) is not available. Under CH (c = aleph1) there is no such stage a < c.

(z7) *Cardinal invariants available (PUBLISHED, standard).* s <= d and s <= non(M), so in the frame s = c also
d = non(M) = c; b and cov(M) are not determined. If b = c, Dow-Shelah give an Efimov space, but (as recorded in
property-I-check-4.md) not one mapping onto [0,1]^{omega1}; a version of their construction relative to 2^{omega1} was
not attempted in this interval. For b < c no construction method from the literature is known to me in this frame;
I did not search for one in this interval.

(z8) *Summary of this side.* Not CH supplies exactly the room that the measure criterion against beta N needs
(z1), and single kills are easy (z2). A ZFC construction fails at these points: the colouring condition against c kills
(z3), sharpened in (z6) (vi) to infinite branches of the colour trees; kills at points of uncountable
character at stages of cofinality omega1 (z6 (iv)); the reduction (z6 (i)) needs cf(c) different from omega1; and
the bookkeeping when 2^{aleph1} > c (z4), which is not shown to occur together with s = c. By (z6) (vii), when
t > aleph1 and cf(c) > omega1 the single-point kills necessarily meet limit points of uncountable character. None of
these points uses CH in a way that not CH could replace, and no construction from not CH alone was found.

**End of section 4: 03:10:43.**

## 5. Recorded time

* "I holds in some universe without CH" (proof side), in this file: (a) 02:33:39-02:35:16 and 02:47:40-02:50:58;
  (b) 02:51:03-02:53:53; (c) 02:53:53-02:58:19; (d) 02:58:48-03:01:24. Total about 15 minutes. Between 02:35:16 and
  02:47:40 the work was interrupted by the referee's message and by reading property-I-check-5.md; that interval is
  not counted. Together with the 17.7 minutes of property-I-5.md, 2.2, this side has about 33 minutes in all; this file alone has
  only 15 of them.
* "Not CH implies not I" by a ZFC construction (counterexample side): 03:01:34-03:10:43, section 4, about 9 minutes:
  **short of the 10 minutes asked**, by about one minute.
* All stamps are tool stamps and include writing. No value of I results, and values-I.yaml is unchanged.

This file was written by Claude (Anthropic's AI model).
