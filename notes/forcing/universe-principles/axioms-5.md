# Universe principles, axioms parcel, round 5: Tr with d = aleph1; NSV towers in the Laver models

Continues `axioms-4.md`. Labels as in BRIEF.md. Times from `date`.

## 1. Question 3, side not Tr: cell 11P, power T and plain T

**Theorem P1.** Tr is false in a model of cell 11P (s = b = d = cov(M) = aleph1 < non(M) = c = aleph2, [0,1] is partitioned into aleph1 closed
sets) with a Souslin tree and no uncountable Q-set, both with 2^aleph1 > c and with 2^aleph1 = c. The ground models satisfy CH; no large cardinal is used.
Status: PROVED HERE from published theorems, those named as (read) or (not read) below. No second reader yet.

### 1.1 The poset Q
Choose recursively integers N_0 < N_1 < ..., functions f, w on omega and F, b as follows: f on [N_(l-1), N_l) is chosen after F(0..l-1);
w(n) = product of the F(m), m < l, for n in [N_(l-1), N_l); f grows as fast as wanted over w; b(l) exceeds the number of functions in the product
over n < N_l of 2^(2^f(n)); F(l) >= b(l)^(l+1). For a finite set S put norm_l(S) = log_(b(l)) |S|. A condition is a tree T of finite sequences t with
t(l) < F(l), with a stem, such that the norm of the set of successors tends to infinity with the level above the stem. Order: inclusion.
*Bigness.* If the successors at level l are coloured with b(l) colours, some colour keeps the norm up to 1.
*Finite decisions.* **Lemma 1.** If all norms above the stem of T are >= k+1, and tau is a name of an ordinal, there is T' in T with the same stem and all norms >= k
such that some level of T' decides tau. Proof. Call a node good if the claim holds above it. If the successors of a node that are good have norm at least
the old norm minus 1, the node is good (take the maximum of finitely many levels). So a node that is not good has a set of successors that are not good of norm at least
the old norm minus 1. If the stem were not good we would get a condition T' all of whose nodes are not good, with norms >= k. Some S inside T' decides tau, and a node
of S beyond which the norms of S are >= k is good: contradiction. QED
By the usual fusion (keep the successor sets up to the level where the norms exceed n+1), Q is proper and omega^omega-bounding.
*Localisation.* **Lemma 2.** If x is a name with x(n) < 2^f(n), then below each T there is T' such that for every large l each node of T' of length l decides x|N_l.
Hence x is caught by a ground slalom of width w. Proof. By fusion from Lemma 1, assume that x|N_l is decided at a level g(l). For each L go down from
level g(L) to the stem and thin the successor set of each node of level m so that all successors that remain give the same value of x|N_min(m,L); this costs 1 in the norm
once at each level, by bigness. The finite trees obtained for the various L have, by Koenig's lemma, a limit T' such that for every l there are infinitely many L
agreeing with T' up to level g(l). In T' a node of length l decides x|N_l, because this is visible at level g(l). There are at most w(n) nodes of length l,
for n in [N_(l-1),N_l). QED
*Ground reals become meagre.* For x in the ground model with x(l) < F(l), delete the successor x(l) at each node of length l. So the generic branch is
eventually different from x, and the ground part of the product of the F(l) is meagre. This compact space is homeomorphic to 2^omega by a ground homeomorphism.
*Definability.* Q and its order are Borel, and incompatibility is Borel (compatibility means that the intersection contains a condition; the norms of the largest such tree are
computed arithmetically or by a Sigma^1_1 statement, which suffices for MHD's Remark 6.7: the poset is computed from a real and remains a forcing notion).

### 1.2 Souslin trees
**Lemma 3.** Let P be a poset with orders <=_n admitting fusion, such that every name of an ordinal can be decided up to finitely many values by a <=_n-extension; let P
be defined from a real by a definition for which this is a theorem of ZFC, and let the set of conditions be computed from the reals. Then P preserves Souslin trees.
Proof. Let A be a name of a maximal antichain of the Souslin tree S. *Claim:* for p, n, s0 there are q <=_n p and s above s0 such that q forces that s is
above a member of A. Force with S below s0: V[b] has no new reals, so P is the same set. If G is P-generic over V[b], then G x b is generic for the product, so b is S-generic over V[G] and meets A[G].
So in V[b] there is a name of a member of A in b; by the hypothesis in V[b], some q <=_n p forces it into a finite subset of b. Let s in b be above this finite set
(and s0). q is in V, and some extension of s in S forces the statement about q, which is about V. This proves the claim. Take a countable elementary N with
delta = N cap omega1 and enumerate S_delta as t_0, t_1, ... . For p in N build p_(n+1) <=_n p_n in N: the set of s satisfying the claim for p_n is in N, open and dense, so it
contains some s below t_n (S is Souslin, so t_n is generic over N). The fusion forces that each t_n is above a member of A, so A is contained in the levels below delta. QED
Countable-support iterations of proper posets that preserve a Souslin tree preserve it: PUBLISHED (Miyamoto; not read); used in the library for the CS models with trees.

### 1.3 The model
V satisfies CH and has a Souslin tree (and 2^aleph1 = aleph3 in the power case: `exists_ctm_ch_large_power` with diamond, as in `axioms-check-5.md` 3.2; for the plain case
2^aleph1 = aleph2). At the first omega1 steps of each interval [omega1 i, omega1 i + omega1) and everywhere else use the poset P(2)+ x Q (a free bit and Q); countable support, length omega2.
- *Invariants.* Proper, omega^omega-bounding, aleph2-c.c.: d = aleph1, so s = b = cov(M) = aleph1 and c = aleph2; non(M) = aleph2 since every aleph1 reals are in a stage.
- *not Tr.* Each iterand localises by Lemma 2 (names of slaloms are covered by bounding 2^f(n)); the iteration theorem for localisation with widths tending to
  infinity (`localizesIn_iteration`, LEAN, for its class of widths; the parameters have to be fitted: w and its powers w^h, h -> infinity slowly; in print this is the
  preservation of (f,h)-bounding, Bartoszynski-Judah, not read) catches every function below f in V[G] by a slalom of V of width w^h. Choosing f fast enough over w^n, Lemma 3.2.1 of `axioms.md`
  gives not Tr.
- *Partition.* Moore-Hrusak-Dzamonja, Theorem 6.6 with Remark 6.7 (read): in V[G], since d = aleph1, diamond(d) holds; their Theorem 7.6 (read) gives a partition
  of omega^omega into aleph1 compact sets, hence one of [0,1] into aleph1 closed sets (omega^omega is homeomorphic to the irrationals; add the rational points).
- *Souslin tree.* Lemma 3 and the iteration theorem.
- *No uncountable Q-set* (PROVED HERE, with MHD Lemmas 6.8-6.11). Let X = {x_i : i < omega1} be in V[G_alpha], alpha = omega1 i0. By Lemma 6.11 applied to the
  iteration from alpha on, V[G] = W_0[f], where W_0 contains V[G_alpha], f : omega1 -> 2 is the sequence of the free bits of the steps alpha + xi, and f is generic over W_0 for a tree that adds no reals and
  is nowhere c.c.c.; so f is not in W_0. If X were a Q-set in V[G], then {x_i : f(i)=1} would be the intersection of X with an F_sigma set, whose code is a real, so in W_0; then f would be in W_0. QED
  This argument does not use 2^aleph1 > c, so it covers the plain row directly.
Other values as in the cell 11 entries, with Pa in place of its negation.

### 1.4 The other four 11P rows (attempts)
- *Power S, plain S:* one must destroy all Souslin trees. Final forcing over the model of 1.3 that adds no reals: no iteration theorem is available with c = aleph2. Mixing the poset R of the library
  into the iteration: the choice of these posets depends on the free bits (new trees on omega1 appear with f), which Remark 6.7 forbids. *Stops here.*
- *Q T, Q S:* by the argument just given, a free nowhere c.c.c. tree of bits over the final model excludes Q-sets with an enumeration in an earlier stage. So diamond(d) cannot be obtained in this way in a
  Q row; one needs the direct construction of 12P. There the guess at delta must bound a function enumerated outside the countable model N. For definable posets this can be done inside a countable model containing N and the enumeration;
  the coding posets are not definable. *Next:* prove that a fusion for the splitting posets can be built in N relative to a function k dominating a countable model that contains N and the enumeration of delta.

## 2. Question 3, side Tr: Farah-Shelah's iteration, and an inaccessible in place of the measurable

Source: Farah-Shelah, "Trivial automorphisms", arXiv 1112.3571 (sections 2, 4, 5 read). Their iteration: countable support, length omega2, over CH; the iterands are random forcing R and
creature posets Q_x with x in the ground model, all Suslin with ground codes, the sequence being chosen in the ground model. They prove from a measurable cardinal that all
automorphisms are trivial; d = aleph1. The cardinal is used only in the final step ("Proof of Theorem 1") for: (M1) all Sigma^1_2 sets have the Baire property; (M2) uniformisation of Pi^1_2 relations and the Baire
property of Pi^1_2 sets.

### 2.1 Preservation of "omega1 is inaccessible to reals" (PROVED HERE, given the standard facts named)
**Lemma I.** Let omega1 be inaccessible in L[b] for every real b of V. Let P be the countable-support iteration of length <= omega2 of the posets R and Q_x, chosen in V, with codes in V.
Then the same holds in V[G].
Proof. Let y be a name of a real, p a condition. By continuous reading of names (their Proposition 4.2, read) there are q <= p, a countable S and a continuous h, coded in V, with
q forcing y = h(g_i : i in S). Let b in V be a real coding h, the order type of S, the codes of the iterands with index in S, and q (we may take q in P_S, of hereditarily countable
form). Let mu be the cardinal 2^(2^|P_S|) of L[b], computed for P_S as defined in L[b]. As omega1^V is a strong limit in L[b], mu < omega1^V. Let N = L_gamma[b],
with mu < gamma < omega1^V a cardinal of L[b] large enough that N satisfies a large fragment of ZFC. N is a countable transitive set in V, with q and P_S^N in it. By properness of Suslin iterations
of these posets with respect to countable transitive models (the fact that they use in the proof of their Lemma 4.4), there is q' <= q forcing (g_i : i in S) to be
P_S^N-generic over N. N contains all dense subsets of P_S^(L[b]) lying in L[b], so the sequence is generic over L[b] for a poset of size at most mu. Hence every cardinal of L[b] above mu
remains a cardinal in L[b][g], and omega1^(L[y]) <= omega1^(L[b][g]) <= (mu^+)^(L[b]) < omega1^V = omega1^(V[G]). As omega1^V remains a strong limit in L[y], or by applying this to all reals: omega1^(L[z]) < omega1 for all reals z implies that omega1 is
inaccessible in every L[z] (standard). QED
The referee's objection (a ccc poset can code a set making omega1 = omega1^(L[b])) concerns posets that are not Suslin with ground codes; it does not apply here.
**Consequence.** If omega1 is inaccessible to reals in V, all Sigma^1_2 sets of reals have the Baire property in V[G] and in each stage (standard: the Cohen reals over L[z] are comeagre). This is (M1).

### 2.2 Removing (M2) (attempt T1 of axioms-3.md, section 4, now with its hypothesis)
Let xi be a stage as in their proof: cf(xi) = omega1, Q_xi = R, Phi restricted to xi locally topologically trivial (by their Lemmas 4.11 and 2.2, with (M1)). Their Lemma 4.13 gives a Sigma^1_2 ideal
K = Triv^1(Phi restricted to xi) that contains the finite sets and is nonmeagre. By (M1) K has the Baire property. A nonmeagre ideal with the Baire property containing the finite sets is improper: by the 0-1 law it is comeagre, so it contains
some a together with its complement. So omega is in K: Phi restricted to xi has a continuous representation, hence it is trivial (Velickovic; PUBLISHED, not read), given by some e_xi in V[G_xi].
Since cf(xi) = omega1, e_xi is in V[G_eta] for some eta < xi. The set of xi is stationary and each V[G_eta] satisfies CH, so one e = e_xi serves for stationarily many xi, and e induces Phi. QED

**Theorem P2.** If V satisfies CH and omega1 is inaccessible to reals in V (for instance V = the Levy collapse of an inaccessible cardinal to omega1), then the Farah-Shelah iteration over V forces Tr. No measurable is needed.
Status: PROVED HERE from the parts of their paper that were read and the standard facts named. No second reader. Farah and Shelah ask (Question 6.1) whether large cardinals are necessary; this does not answer that, and I have not searched whether the weakening is in print.

### 2.3 The row
- d = aleph1, so s = b = cov(M) = aleph1; non(M) >= cov(N) = aleph2 = c (random reals cofinally often): cell 1111>.
- *Partition:* let the first omega1 iterands, and the first omega1 iterands of each interval [omega1 i, omega1 i + omega1), be random forcing (R is equivalent to P(2)+ x R); this does not disturb the
  stationary sets of their proof. The sequence is chosen in V and consists of posets computed from reals, so MHD 6.6 with 6.7 gives diamond(d), and 7.6 gives Pa: cell 11P.
- *No uncountable Q-set:* the argument of 1.3.
- *Souslin tree:* R and Q_x satisfy the hypotheses of Lemma 3 (they have <=_n-orders for which every name of an ordinal is essentially decided, i.e. up to finitely many values: their section 4.1, read). A ground Souslin tree survives
  (in the Levy collapse there is one: diamond holds there; or add a Cohen real first).
- *Power:* with 2^aleph1 = aleph3 in the ground (countable conditions, so no new reals) the row is power T; with 2^aleph1 = aleph2 it is plain T.
So **Tr is true in 11P power T and 11P plain T**, and by Theorem P1 also false there.
*Realisation.* Model 12 of the library starts from a transitive model with a supercompact cardinal, defined in Lean, with `isStronglyInaccessibleIn_of_isSupercompactIn`. The model of P2 is a forcing by named posets (Levy collapse, then the iteration) over that same
ground, so by the rule for paper entries it counts as REALISED (paper). A measurable is available there too, so their own theorem gives Tr without 2.1 and 2.2; only the row needs 2.3.

### 2.4 The other rows (attempts)
- *11 without Pa:* one must add at cofinally many stages the posets destroying partitions. They depend on families of size aleph1, are not Suslin with ground codes, and break both Lemma I and the complexity computations (their Lemmas 4.3-4.5). *Stops here.*
- *Rows S and Q of 11P:* tree posets and the coding posets are not Suslin with ground codes either. Same failure point.
- *Over L:* Lemma I fails at the start, omega1 is not inaccessible to reals. Over L no real is Cohen over L in the extension, so (M1) fails. No idea.
- *12, 12P, Sacks:* Tr is false in all twelve rows (Lemma 3.2.1); nothing to do.

## 3. Question 4: NSV towers in the Laver models

Facts: `axioms.md` 2.0-2.4 and 9.3. Only NT is unsettled. Write B_d for the complement of A_d.

### 3.1 Side T, attempt 5: which invariant must be guessed?
Run the construction of 2.1 in the final model with parametrised diamonds; MHD 6.6 applies to the Laver iteration, so diamond(A,B,E) holds for every Borel invariant of value aleph1. One may count traces on B_d instead of on n: beyond some n0 the sets of h_d avoid A_d, so
only the part of q on B_d matters. If B_d = {b_0 < b_1 < ...}, then for a cut between b_i and b_(i+1) at most 4^(i+n0) members q of the task are needed (in place of 4^n), and one needs that U(q) misses {b_j : j > i} for these q.
Each U(q) is almost disjoint from B_d, but the place from which it is disjoint is a function of i depending on the task. So what is guessed is a set B_d whose enumeration is infinitely often above a function given by the task. The value of that invariant is b, and b = aleph2 in the Laver model.
*Stops here:* diamond(b) is not available.
**Attempt 6: thin towers.** Require that all A_a are small for a fixed sequence of submeasures on intervals I_m. In the Laver model b > aleph1, so the rates at which aleph1 many sets U(q) become small are all bounded by one function psi -> 0. For the step one needs 4^i psi(m) < 1 for the
intervals that contain b_j, j > i. So again b_(i+1) must exceed a function computed from psi infinitely often. *Stops at the same point.* It is a sign that the obstacle is b, not the coding.
**Attempt 7: preserve a ground tower by fusion, as for Souslin trees (Lemma 3).** For a ground club C let R = P(A,C), and D a name of a maximal antichain of R. One wants a Laver condition q generic over N such that every r in R is compatible with a member of D cap N. For fixed r, call a node of a Laver tree good if a
<=_0-extension above it forces that some member of D in a fixed countable set is compatible with r. If infinitely many successors are good, so is the node; so there is a good stem for every r. *Stops at:* the extension has to be found in N for r not in N. For Souslin trees this holds because S is
omega-distributive, so that Laver forcing is the same in V[b]. R adds reals. If the traces of all r on N came from countably many conditions (as for the worst case: r with the same finite error on A_delta), one could enumerate them; but the sets A_a minus A_delta, a > delta, are infinite and give uncountably many traces.

### 3.2 Side F
**Attempt 5: derive the failure from b > aleph1.** Impossible: Model 6 satisfies MA(aleph1), so b > aleph1, and has an NSV tower (`axioms.md`, 9.2 summary: G3 T in 6). So a refutation must use t = aleph1 together with a special property of the Laver model.
**Attempt 6: from the Borel conjecture.** An NSV tower with P(A,C) ccc would have to give an uncountable strong measure zero set. The natural set {A_a : a < omega1} is mapped by a uniformly continuous map to any set coded by the tower, but ccc of P(A,C) gives a separating set only after forcing with it, and says nothing on the reals of the
model. *Stops here.*
**Attempt 7: another witness for the row.** Cell 6B requires the Borel conjecture. Adding aleph1 random reals to a model of MA(aleph1) gives the same invariants (s, cov(M) <= non(N) = aleph1; b unchanged) and keeps NSV towers, but this is the known model for cell 6, and it has uncountable strong measure zero sets (GUESS, not needed). For 6B one would need a model of the Borel conjecture obtained by Knaster forcing from CH; FS iterations add Cohen reals, which destroy it.
*Next to try:* (i) a fusion lemma for P(A,C) with an ultrafilter-guided Laver forcing (sigma-centred steps are harmless), so that only the sigma-closed parts need attention; they add no reals, and the product of all sigma-closed parts, taken first, might be separated from the sigma-centred ones; (ii) a tower for which the sets A_a minus A_delta, a > delta, have only countably many traces on each P(A,C) cap N up to compatibility.

### 3.3 Attempt 8 (side T): pure decreasing sequences for the whole iteration
Lemma A of `axioms.md` 9.3 would extend to the countable-support Laver iteration if every name of an ordinal could be decided by a pure extension followed by changes of finitely many stems: build a
decreasing omega1-sequence of pure extensions, decide the v-th member of the antichain by finitely many stems, and find uncountably many v with the same stems; these conditions are compatible, and the ground antichain is uncountable.
**This decision property is false (PROVED HERE), already at length omega.** Let x(n) be the first value of the n-th Laver real and let h : omega^omega -> omega1 be injective in V (CH).
Let tau = h(x)+1 if x is in V and tau = 0 if not. Let q have empty stems at all but finitely many coordinates. No pure extension of q, even with finitely many stems changed, decides tau: it has extensions
fixing the remaining first values as either of two different ground sequences, which give different values of tau. So infinitely many stems must be changed to decide tau, there are aleph1 many such changes, and
two of them are in general incompatible. Taking these changes into the decreasing sequence fails at limits, because a stem may then grow infinitely often. *Stops here;* it explains why limits of countable cofinality are the obstacle.
*Next:* treat the choice of ground sequences of stems separately, as the part of the iteration that adds no reals.

## 4. Log (UTC, 23 December 2026, from `date`)
- 02:07:35-02:10:37 question 3, not Tr in 11P: attempts, reading Moore-Hrusak-Dzamonja 6.5-6.12 and 7.6; written 02:12:19.
- 02:10:37-02:14:04 question 3, Tr: reading Farah-Shelah sections 2, 4, 5; Lemma I, Theorem P2; written by 02:14:04 (overlaps with the previous item).
- 02:12:32-02:14:59 question 4, both sides, in the same period as the writing of section 2.
- The questions marked unsettled in 1.4, 2.4 and 3 have not had 30 minutes on each side.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
