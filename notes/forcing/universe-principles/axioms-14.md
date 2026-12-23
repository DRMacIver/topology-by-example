# Universe principles, axioms parcel, round 14: Tr in cell 10 and in 6B Q

Labels: PROVED HERE (one author, no second reader), PUBLISHED (read here), MEMORY (published, not read here). "axioms-13" = Theorem T'' and the tree poset SP of axioms-13.md. A real g is *infinitely often equal (i.o.e.) over W in prod h* if g is in prod h and, for every t in W, a partial function in prod h with infinite domain, g(n) = t(n) for infinitely many n in dom t.

## 0. Errors first, and the result

**Superseded in part by section 7: Tr holds in models of all six rows of cell 10 (paper proof, no second reader); the reduction of 6B Q in section 5 is wrong. Section 8: Tr also in both rows of 6B Q (paper outline, no second reader). Section 9: 8.3, 8.4 and Borel's conjecture written out, with corrections; repairs of Report 27. Section 10: repairs of Report 29 (sections 8 and 9), and a second reading of its 2.3 and 2.4. Where section 10 differs from 8 and 9, section 10 is right.**

1. **The time asked for was not reached.** I worked about 20 minutes on realising Tr, about 6 minutes on refuting it (the refutation reasoning is interleaved with the other approaches and not separately clocked), and 2 minutes on 6B Q. Section 6 gives the `date` stamps. I stopped because each line ended at a step that I could neither prove nor refute.
2. *axioms-13 5.3* "cov(M) = aleph1 is not proved, and I expect it to fail", and "I recall a theorem (MEMORY)": both are replaced by **Lemma P** (1.1): with SP the value is cov(M) > aleph1, and the cell-10 iteration of axioms-13 is excluded.
3. *The coordinator's caution is right in general*: an i.o.e. real in a bounded product over **total** ground functions says nothing about cov(M). What makes cov(M) large is the **partial** version together with d > aleph1. SP gives the partial version (5.1 of axioms-13 works for any infinite domain).
4. *axioms-13 1, the remark on the literature.* SP is **not** Shelah's splitting forcing, which I have now read in Schilhan, arXiv 2106.07511, Definition 1.2 (PUBLISHED). There each cone need only *cover* almost every coordinate (both values occur); SP asks for a *splitting node* at each late level. SP is a stronger requirement, and the published results do not transfer to it automatically. They are consistent with mine: in Schilhan's Theorem 4.1 the countable-support iteration of splitting forcing has cof(M) = aleph1 = d = non(M) < r = non(N) = c (PUBLISHED, read with its proof).
5. **Result: neither direction settled, for cell 10 or for 6B Q.** What is proved is a list of necessary conditions for any proof of Tr by Theorem T'' in cell 10 (section 2), one candidate poset with its exact gap (section 3), and the reason why every known criterion for ~Tr fails in such models (section 4).

## 1. Checking the caution

**Lemma P (PROVED HERE).** Let V satisfy CH, and let P be a countable-support iteration of length omega2 with the aleph2-chain condition and d > aleph1 at the end. Suppose that cofinally often, for every bound h of the stage model W, some later stage adds a real which is i.o.e. over W in prod h. Then cov(M) > aleph1.
*Proof.* By Bartoszynski's characterisation (MEMORY), cov(M) is the least size of a family F of functions in omega^omega such that each g is eventually different from some member of F. Let F have size aleph1. F lies in some stage model, and since |F| < d some h in a later stage model W is dominated by no member of F, that is, A_f = {n : f(n) < h(n)} is infinite for every f in F. Take g i.o.e. over W in prod h. For each f in F, g(n) = f(n) for infinitely many n in A_f, so F is not a witness. QED
* SP adds such reals for every h (axioms-13 5.1; the proof uses only that dom t is infinite). With Miller forcing in the iteration, cov(M) > aleph1. **SP is excluded from cell 10.** This also settles the coordinator's variants: (a) restricting SP to trees with a fixed lag or bounding function does not help, because the coding windows of 5.1 can be put as late as needed; (b) "SP and Miller with a fusion keeping the ground meagre sets covering" contradicts Lemma P.
* The lemma does not apply when d = aleph1, so cells 12 and 12P (axioms-13) are untouched.

## 2. What an E2 poset Q for cell 10 needs (PROVED HERE, for Theorem T'' as the method)

(N1) (Meet) of axioms-13 1.4 (countably many pieces suffice in 2.1-2.3 and in section 3 there). This gives (E), and Cohen reals over M stay Cohen, so non(M) = aleph1.
(N2) (*): no condition forces x(l) = x(l') for two different late coordinates. *This cannot be weakened to the Silver pattern.* With Silver forcing, G_{T,i} must be restricted to the free coordinates of T. Then the Claim needs an infinite set b inside a, free for T and with h[b] free for T'. But the T and T' produced by the two failures of density are arbitrary, and b can be finite. The Silver model satisfies ~Tr, so this is a real failure. A weaker form does suffice: the classes of coordinates tied under T are bounded in size (each T its own bound). The proof splits the relation into finitely many matchings and uses a weak form of Lemma D, "for each a in triv some infinite b inside a has h_a restricted to b almost inside a member of the family". I checked this form against all three steps of the proof of Lemma D.
(N3) No i.o.e. reals over the stage model in any prod h (Lemma P). *[FALSE as stated; corrected form in 9.1.]*
(N4) Not the Laver property, and no localisation of width w for bounds f with log log f(n) > w(n): (*) excludes both (axioms-13 1.6).
**Sufficient (PROVED HERE, given axioms-11 2.2 and 2.5):** if Q is Borel and proper, satisfies (N1) and (N2), and *keeps good models* in the sense of axioms-11 2.2, then Silver on E1, Q on E2, Miller forcing cofinally often elsewhere (and R for the S rows) over L or L[Add(omega1, omega3)] gives the four non-Q rows of cell 10 with Tr.
* Tr follows by T''. cov(M) = aleph1 by axioms-11 Cor. 2.5: Silver and Miller have the Laver property, hence (L_w); R adds no reals. non(M) = aleph1 by 2.2 and 2.6 of axioms-13, with Miller handled by its fusion using countably many pieces. b = s = aleph1 <= non(M). d > aleph1 from the Miller reals. Souslin trees as in axioms-13 2.3, with LEAN for Miller.
* "Keeps good models" needs localisation only for names in prod P(j), of width w(j)^eta. As log k_j is far below w(j)^eta, this does not conflict with (*) (N4).
* All three conditions are needed together, and none of the known posets has all three. Random forcing has (N2) and good models but not (N1). Silver forcing has (N1) and good models but not (N2). SP has (N1) and (N2) but not good models: its i.o.e. reals give infinite sums.

## 3. The candidate: measured service (approach R2; not proved)

**MSP.** Conditions are trees T inside 2^{<omega} such that for every s in T there are eps > 0 and K with mu_{T,s}(branches through a splitting node of level k) >= eps for all k >= K. Here mu_{T,s} is the branch measure of T above s, which gives each side 1/2 at every splitting node.
* (N2): yes, since a late level has a splitting node above every node.
* The coder of axioms-13 5.1 fails: in its tree T* the level l_c is served only by the region of code c, which has measure 1/P(j) tending to 0, so T* is not a condition. Removing the least likely value of a bounded name at sparse coordinates costs relative measure at most (number of protected nodes)/P(j). Fusion (axioms-13 1.3) keeps eps(s) for |s| <= n up to a factor (1 - delta_n) with summable delta_n, provided that each cone can be extended into the dense set by a member whose service at late levels is at least (1 - delta) of that of the cone.
* **Gap (exact point of failure).** I cannot prove this extension property for arbitrary dense sets, and in particular not for the sets D(i, k) of T'' or the dense sets of M. The natural attempt fails. Take the subtree of a closed positive set C on which the name is decided: its own branch measure gives each side 1/2 at every splitting node even where C is thin, so it can move almost all weight off the splitting nodes of p. Thinning to balanced splittings needs the density of C in cones to approach 1 at a summable rate (Kakutani's criterion), and Lebesgue's density theorem gives no rate.
* Not checked either: that MSP keeps good models (the averaging of axioms-11 2.2 (B) with Doob's inequality, run inside the fusion) and the isomorphism condition.
*Approach R3 (uniform trees in which x(l) is any function of the earlier free coordinates, (*) as "pairwise distinct functions")* stops earlier. Removing a free coordinate must be done in all pieces of a fusion step at once, and this can create a tie at the same pair in all pieces, against the control of K for short nodes.
*Approach R1 (product creatures, for example the decisive creatures of Kellner and Shelah)* is refuted for (N2). The bigness needed for pure decision lets one colour class of the colouring "value of x at l" keep a large norm. Doing this at infinitely many levels ties infinitely many pairs: three halvings by coordinates already force a tie (PROVED HERE).

## 4. Refutation: does cov(M) = non(M) = aleph1 < d give ~Tr? (approach F)

No proof. Every criterion for ~Tr in the files fails in any model obtained by T'' with an iterand satisfying (N2) at cofinally many stages (PROVED HERE):
* *P-point of character aleph1* (Theorem U): x is split from every ground infinite set by (N2), so no ground ultrafilter generates an ultrafilter. Hence r = c and u >= r > aleph1.
* *The slalom criterion* (Shelah-Steprans 2015, axioms.md 3.x): if f(n)/(g(n) k^{g(n)}) tends to infinity for all k, then f(n)! >= 2^{2^{g(n)}} for large n. So the blocks x restricted to I_n with |I_n| = log2 f(n)! are caught by no ground slalom of width g on any infinite set, and d_{f!,g}(F) > aleph1 for every tower filter F.
* *diamond(LP), bowties, localisation over a CH inner model*: (N4) and axioms-13 1.6.
* *CH, Cohen-type constructions*: excluded by c = aleph2 and cov(M) = aleph1.
What cov(M) = aleph1 gives directly is co-singleton slaloms (width f - 1), and non(M) = aleph1 gives capture on *infinite* sets only. Neither gives capture on a set of a tower filter. So a rule would have to be a new criterion that separates cell 10 from cells 12 and 12P by d > aleph1 alone (Tr there by axioms-13), and I found none. Note that the published splitting model already has cof(M) = aleph1 with the weak Sacks property failing below every condition (Schilhan, section 2, Lemmas 2.4-2.6 read; the statement that the property fails below every condition is from the abstract).

## 5. 6B Q (s = aleph1; approach Q)

The invariant "a splits intervals over M" of axioms-11 2.4 is kept by the bounding iterands (Silver, random, and Q(T, Y), which is bounding for good M) and by Miller forcing. So 6B Q reduces to one lemma: **Laver forcing keeps "a splits intervals over M" by a fusion** (then s = aleph1 by CH, and the rest is axioms-11 2.6 with Laver for Mathias). The lemma is proved for names decided by the immediate successors of a node: keep the successors i with I^{t i} inside a, using the sequence (I^{t i})_i in M. It is also proved, by a cruder argument, for names with finitely many possible values at each n. *Point of failure:* in general the sets are decided only above nodes of positive rank. The rank argument then needs, at each node, a sequence in M of sets decided by that node's own stem, with min tending to infinity. A Laver condition cannot lengthen a stem past a splitting node, and the choices further up depend on a, which is not in M. Neutrality (axioms-8 Lemma S) is kept by Laver forcing, but not known for Q(T, Y) (axioms-11 2.7). I know no single invariant kept by all four.

## 6. Log (UTC, 23 December 2026, from `date`)

* 04:46:01 start; checking the caution and the first part of R1 and R2 (Lemma P, the necessary conditions): until 04:56:19.
* 04:56:19 - 04:59:10 R2/R3 continued; 04:59:10 - 05:02:13 literature check (Shelah-Steprans slides, read; the criterion was already in axioms.md).
* 05:02:55 - 05:03:54 refutation (section 4).
* 05:03:54 - 05:05:36 MSP and lag variants; 05:05:36 - 05:06:50 Schilhan's paper read (Definition 1.2, Theorem 4.1, section 2).
* 05:06:50 - 05:08:21 6B Q. 05:08:21 - 05:10:00 MSP fusion, the gap of section 3. 05:10:32 - 05:11:29 writing.
* No Lean, no data file changed. Web searches concerned mathematics only.

## 7. Second session: Tr is realised in cell 10 (supersedes the "Result" of 0.5 and section 4)

### 7.0 Errors in the sections above, first

1. **Section 5 is wrong in its aim.** The lemma "Laver forcing keeps *a splits intervals over M*" is FALSE. No poset adding a dominating real keeps it: see 7.6. So 6B Q is *not* reduced to that lemma. (Cell 9 in axioms-11 2.4 is not affected; there b = aleph1.)
2. *Section 3, the gap of MSP.* The gap came from insisting on the uniform branch measure of the tree. If the condition may carry any measure, it disappears (7.1, 7.2). The remark about Kakutani's criterion is then irrelevant.
3. *Section 4* looked for a rule against Tr in cell 10. By 7.4 there is none, if 7.1-7.4 are right.
4. *Section 2, "Sufficient":* good models are not needed in the non-Q rows. It is enough that a random real over M stays random (7.3).

### 7.1 The poset MS (PROVED HERE)

For a probability measure mu on 2^omega and k < omega let b_k(mu) be the integral over x of |mu(x(k) = 1 given x|k) - 1/2|. Call mu *nearly fair* if b_k(mu) -> 0. A condition of **MS** is a closed set (tree) T that is the support of a nearly fair mu. Order: inclusion. Such mu has no atoms (an atom of mass m gives b_k >= m/2 - o(1)). For s in T, the part T_s carries mu( . | s), with b_k <= b_k(mu)/mu(s) for k >= |s|.

**Conditioning Lemma.** *If mu is nearly fair, C is closed and mu(C) = c > 0, then nu = mu( . | C) is nearly fair; so C contains the condition supp nu.*
*Proof.* Let D_k be the nu-mean of the relative entropy of the k-th conditional distribution of nu with respect to that of mu. By the chain rule sum_k D_k = log(1/c), which is finite. By Pinsker's inequality b_k(nu) <= b_k(mu)/c + (D_k/2)^(1/2) -> 0. QED (The chain rule and the bound were also tested numerically on 60 random finite trees.)

**No ties.** For k late some node of level k has both successors in T. So for late l < l' no condition forces x(l) = x(l') (as axioms-13 1.1). This is (N2).

**Fusion Lemma.** *Let (T, mu) be given, D a set of conditions with an extension in D below every condition below T, n < omega, eps > 0. There is (T', mu') with T' inside T, a finite union of members T'_u of D (u in a front of T'), such that mu' and mu agree on the nodes of length <= n and b_k(mu') <= b_k(mu) + eps for all k.*
*Proof.* Take N > n so large that each node of length N has mass <= eps; let w_1, ..., w_R be these nodes and L_0 = N. For j = 1, ..., R: follow T above w_j up to the level L_(j-1); above each node u there put some T'_u <= T_u in D, with a nearly fair mu_u scaled to the mass mu(u); choose L_j > L_(j-1) such that b_k(mu_u) <= eps/2 for these finitely many u and k >= L_j.
At a level k in [L_(j-1), L_j) the parts over w_i, i < j, contribute at most eps/2; the part over w_j at most eps/2; the parts over w_i, i > j, are still those of mu. For k < N nothing has changed. QED
*Limits.* If the n-th step uses eps_n with finite sum and freezes the masses of longer and longer nodes, the limit measure has b_k <= b_k(mu_n) + sum_(i >= n) eps_i for each n. So it is nearly fair, and its support is the intersection of the trees. QED

**Consequences.** (Meet) holds as in axioms-13 1.4, for dense subsets of MS cap M that need not be in M: this is (N1). Hence MS is proper, omega^omega-bounding, has (E), keeps Cohen reals over M Cohen, and keeps Souslin trees (axioms-13 2.1-2.3). The isomorphism condition holds as for SP.

*Why the i.o.e. coder of SP is no longer a condition:* there the level l_c is served only over the region of code c, of mass 1/P(j), so b_(l_c) is near 1/2.

### 7.2 MS keeps random reals random (PROVED HERE)

**Proposition.** *Let M be countable, y random over M, p in MS cap M. Some M-generic q <= p forces that y is random over M[G].*
*Proof.* A null set of the extension lies in {z : z in C_m for infinitely many m} for names C_m of clopen sets of measure <= 2^(-m). Conditions reading all C_m continuously are dense (fusion in M).

*Step.* Let (T, mu) in M read (C_m), let D in M be dense, eps > 0. For z let av(z) be the event "z is not in C_m for all m >= m_0". **Claim:** there is a countable family F in M of members of D below T, each with a nearly fair measure, such that for almost every z with mu(av(z)) > 0 some member of F gives av(z) probability >= 1 - eps.
Take F in M covering as much measure as possible. Suppose the set of remaining z has positive measure; let A be a closed subset of it of positive measure. For a branch b of T let A_b be the set of the z in A for which av(z) holds at b. The function b -> lambda(A_b) is an infimum of locally constant functions, so it is upper semicontinuous; and its mu-integral is the integral over A of mu(av(z)), which is positive. So for some eta > 0 the set {b : lambda(A_b) >= eta} is closed of positive mu-measure.
By Lebesgue's density theorem and countable additivity there are one string s and a closed subset C of it with mu(C) > 0 such that lambda(A_b cap [s]) >= (1 - eps/2) lambda([s]) for all b in C. By the Conditioning Lemma C contains a condition; let T' in D lie below it, with any nearly fair mu'. By Fubini the mean over z in [s] of mu'(z in A_b) is at least 1 - eps/2. So mu'(av(z)) >= 1 - eps on a subset of A of positive measure. So F was not maximal. QED(Claim)

*Fusion.* Keep in M a condition (T_n, mu_n) and numbers m_0, ..., m_n such that the probability under mu_n that y is in C^i_m for some i <= n, m >= m_i is less than beta_n < 1/2; here C^0, C^1, ... are the names in M. In the Fusion Lemma, at a node u: if the conditional probability of this bad event is 1, take any T'_u in D cap M. If not, then, y being random over M, the Claim (for the union of the n + 1 names) gives T'_u in D cap M under which the bad event has probability <= eps. In total beta grows by at most eps.
The sum over m of mu_(n+1)(y in C^(n+1)_m) is finite as y is random over M; choose m_(n+1) late. In the limit the bad event is open and its finite approximations have frozen masses, so its probability is <= sup beta_n < 1. Condition the limit measure on the complement. QED
The same argument with interpretations of names of bounded length gives the form used for iterations. If finitely many members of F are used at each step (all z outside a set of measure 2^(-i)), a further requirement "one of infinitely many light sets lies in S" can be met jointly.

### 7.3 The other iterands

*Every poset with the Sacks property* (Silver forcing) keeps y random, for every M-generic condition: null sets of the extension are covered by null sets of the ground, densely often in M. Miller forcing: PUBLISHED (Bartoszynski-Judah, MEMORY); in LEAN the one-step property for the systems of `RandomGuess`. R: no new reals. Countable-support limits: the usual preservation theorem (MEMORY), LEAN `RandomGuess/Limit.lean` for a stronger form.

### 7.4 Cell 10, power and plain, T and S (PROVED HERE, given T'' and 7.3)

Countable support, length omega2, over L[Add(omega1, omega3)]: Silver forcing on E1, MS on E2 (disjoint stationary sets of ordinals of cofinality omega1), Miller forcing cofinally often elsewhere, and R in the S rows. Plain rows by the collapse of Proposition C of Report 8.
* **Tr** by Theorem T'' with MS in place of SP (Remark (ii) there: only (Meet) and "no ties" are used). (E) for Silver, MS, Miller, R as above.
* **non(M) = aleph1:** (Meet) for Silver, MS, Miller keeps Cohen reals Cohen (axioms-13 2.2, 2.6). So b = s = aleph1.
* **cov(M) = aleph1:** V cap 2^omega is not null by 7.2 and 7.3, so cov(M) <= non(N) = aleph1 (Rothberger).
* **d > aleph1** by the Miller reals. ~Z since b = aleph1; ~Pa since d > aleph1. Souslin trees as in axioms-13 2.3 and 4.

*Tests.* (i) Lemma P: MS adds no real i.o.e. over W in the partial sense, in agreement with 7.2. (ii) No P-point of character aleph1: an MS real splits every ground set; r = c. (iii) Random forcing at E2 would give non(M) > aleph1; MS does not, because a condition may match a given ground real at infinitely many places on every branch (the regions where level j is unserved may have mass 1/j, say). (iv) Without the Miller stages one gets Tr with cof(M) = non(N) = aleph1.

### 7.5 Cell 10, Q rows, T and S (PROVED HERE on top of the library's step; the least checked part)

Add the coding posets of `RandomGuess` with bookkeeping. Two things are needed.
* *MS and Silver forcing have the one-step property for the systems of `RandomGuess`* (y stays random, and S catches the named sequences of light sets infinitely often). The second part is a requirement of the kind (Meet), and it is joined to the first as at the end of 7.2; for Silver forcing by a sequence of candidates in M and `Good.select`. So `Catching` holds at all stages, the coding posets are proper there, and the library's proof of s = b = cov(M) = non(M) = aleph1 < d with a Q-set applies.
* **(E) for the coding poset.** Let (A, z) escape N, and let N' contain N, A, z. Take S that catches the sequences of N'. The fusion is that of axioms-check-12 3.3, with all conditions in N but the choice of the index i made in N'. Let a be a finite set of l not in Y with x_l outside N. *New step:* refute z for a name e of N above an end node u with condition F in N, where F decides e(n) at all nodes of length >= l(n), the light set of F is small beyond |u|, and no x_l (l in a) meets it there.
  For a tuple y of |a| points x_l, l not in Y, which do not meet the light set of F beyond |u|, let F^y be the tree F_u without the strings of y at the big nodes. It is a condition. If F^y forces e(n) = 0 and F^y' forces e(n) = 1, then F^(y,y') is a condition forcing both. So "some F^y forces e(n) = v" defines a partial function e_u, which is in N. As (A, z) escapes N, there is n in A, n >= k, such that F^(x_a) does not force e(n) = z(n). So F^(x_a) has a node t such that F_t (a condition in N) forces e(n) different from z(n), and the walk from u to t contains no string of x_l, l in a.
  Do this for all successors v of the big node u_i at once; the walks have small total weight by the quadratic growth of the lengths. The sequence over i is in N'. Restrict it to the infinitely many i at which the sets chosen in N avoid the first few far points, and take i with everything inside S. Points l in Y with x_l outside N concern only missing successors of big nodes, which come from the sets chosen in N. The one-sidedness of the coding is essential here, as in axioms-11 2.3.
* Tr then follows by T''. In axioms-6 3.2 not Tr was obtained for these posets *without* Silver and MS stages, from a P-point; there is no conflict, since Silver and MS reals destroy it.

### 7.6 6B Q: the rank step (negative)

**Dominating reals kill "a splits intervals over M"** for every ground real a (PROVED HERE). Given a, infinite and coinfinite, let f(m) be the next element after m of the complement of a. If r dominates f and I_n = [r(n), r(r(n)) + 1), then I_n is not inside a for almost all n, and min I_n -> infinity. (This is the known fact that block splitting has the value max(b, s): cited in perfect-normality-check-7.) With b > aleph1 no family of aleph1 reals keeps the property. *So the rank step fails at limits which are infinite sets, and must fail.*
What the ranks do give (PROVED HERE): Laver forcing keeps the version for sequences with |I_n| <= h(min I_n), h in M increasing. At a node of positive rank the sets attached to the successors either have min -> infinity, or have bounded size and, along infinitely many successors chosen in M, a finite limit set (the root) and remainders with min -> infinity; a contains some root, then the remainders of infinitely many successors; go on by rank.
*This does not help Q(T, Y):* there a name of a set is read at a front whose number of nodes is not bounded in terms of min I_n. So 6B Q needs an invariant kept by Laver forcing and by Q(T, Y), and the choice of axioms-11 is excluded. **6B Q stays open** *(superseded by section 8)*.

### 7.7 The questions of the commission

* *(a) Mix.* [7.5 repairs and others: 9.1.] Random forcing lacks (N1), and no other stage can supply it: at cofinally many stages it gives cov(N) = c <= non(M). Each iterand must keep the ground reals nonmeagre and not null (or keep good models) by itself; only "no ties" is needed at E2 alone. MS does all of it.
* *(b), (c)* Not needed after 7.1. `KeepsEscape` was not used; the invariant is "y stays random".
* *Refutation.* If r = aleph1 < d then u = aleph1 (Aubrey, MEMORY), and every ultrafilter with fewer than d generators is a P-point: for f not bounded on a set of U, take g increasing, not dominated by the functions n -> min{x in B : f(x) >= n}, B in the base; then {x : x <= g(f(x))} is in U. So Tr fails by Theorem U (compare joint-values-2 5). So Tr in cell 10 needs r = c. This holds after Silver reals, so it gives no refutation, and by 7.4 none exists. Towers of functions and guessing were therefore not pursued.
* No paragraph for the open list is given for cell 10. For 6B Q: "Is it consistent that s = aleph1 < b, cov(M) = aleph1, Borel's conjecture holds, there is an uncountable Q-set, and all automorphisms of P(omega)/fin are trivial?" Known: every single requirement but s = aleph1 is met in a model (axioms-11 2.6 with Laver forcing); block splitting cannot be the invariant.

### 7.8 Points for a referee

1. Fusion Lemma: the contribution of each part at a level k. 2. The Conditioning Lemma for the limit measure in 7.2. 3. The Claim of 7.2: semicontinuity, and that D is met after passing to C. 4. 7.5, (E): F^(y,y') is a condition, and the joint one-step property.

### 7.9 Values (not written to a data file; no second reader)

All six: ~BN, D, ~Hu, Me, ~R, ~M, ~C, ~Co, ~Z, C2, ~TC, Tr, ~OC, ~PF, ~O1, ~Pa; with X, E (power), ~X, E (plain), ~X, ~E (Q); ~O (T) or O (S). Checked with `tools/universe_rows.py` (level paper): no conflict, each list fixes one row, and none of these rows had a model of Tr.

### 7.10 Log (from `date`)

* 05:17:26 start; 05:18:50 files read again; 05:23:10 MS, the entropy argument and the refutation by small ultrafilters found; 05:23:57 - 05:24:57 the library's cell 10; 05:27:28 (E) for the coding posets and 6B Q; 05:29:18 closure and numerical test done; then writing.
* Realising, refuting and 6B Q were worked on together, about 12 minutes in all by the clock. **The 24 further minutes on the refutation were not spent**, since the positive result makes a refutation impossible.
* No Lean, no data file changed, no web search in this session.

## 8. Cell 6B, Q rows: Tr is realised (supersedes section 5, 7.6 last line, and the 6B paragraph in 7.7)

Status: read in Report 29; both rows stand after repairs. Read this section with section 10.

### 8.0 Errors and corrections first

1. *7.6, 7.7 "6B Q stays open", "needs an invariant kept by Laver forcing and by Q(T, Y)".* I looked for an invariant of splitting type. The right one is **non(N) = aleph1**: it gives s = aleph1 and cov(M) = aleph1 at once. It was excluded only because random forcing stood at E2. MS keeps random reals random (7.2), so it can be used now. It is also the invariant of the library's own model of these rows (`MeasuredModel/Final.lean`, `RandomKept`: Laver forcing alternating with measured splitting posets), which satisfies ~Tr (localisation below one bound).
2. *7.2 does not contain the version of MS for good models*, that is, for K^delta and for points t. It is needed here and is given in 8.2.
3. *axioms-11 2.7, "Next: prove that Laver forcing keeps the summable form"* is done in 8.3.

### 8.1 The invariant and the model

Notation of axioms-11 2.1-2.4: P(j), w(j), weights, the tower K^delta, x_l, the one-sided posets Q(T, Y). Let N be countable, delta = N cap omega1.

**(I) for N, a, K:** a is random over N, and for every Borel function psi in N, psi(z) = (psi_j(z))_j with psi_j(z) a weight on P(j) of mass <= 1, the sum over j of w(j)^c psi_j(a)(K_j) is finite for all c. (So: K escapes N[a].)

*Ground.* Under CH take K = K^delta of Lemma 2.1. For psi in N the integral of psi_j(z) over z is a weight in N. So the expected sum is finite, and almost every a satisfies (I) for the countably many psi. Fix such a point a_delta in V for each delta.

**Model.** Over L, countable support, length omega2: Silver forcing on E1, MS on E2; elsewhere, each cofinally often, Laver forcing, the two-step posets "a Laver real T, then Q(T, Y)" with bookkeeping for Y, and R in the S row. If every iterand keeps (I) in the form with interpretations (axioms-11 (N'1), (N'2)), then each a_delta stays random, so V cap 2^omega is not null.

*Easy iterands.* R adds no reals. Silver forcing has the Sacks property: approximate psi_j by step functions with error 2^(-j) off a set of measure 2^(-j); at most j + 1 candidates remain for each j, and their mean is a function in N.

### 8.2 MS keeps (I), and keeps points t off weights

*Counting.* Suppose for each J and each sequence sigma of subsets of P(i), i < J, a condition and so a sequence of weights nu^(J, sigma) is chosen in N. At the place j there are at most N_j = (j+1) prod_(i<j) 2^(P(i)) pairs with J <= j, and N_j <= w(j) as k_j grows fast. The average b_j over these pairs is a weight of N. So the tails sum_(j >= J) w(j)^c nu^(J, K|J)_j(K_j) are at most tails of sum w(j)^(c+1) b_j(K_j), and tend to 0 as J grows. With a: choose the condition as a Borel function of z in N; then b_j(z) is a Borel function in N, and (I) applies.

*Step.* As in 7.2, with this event: "a avoids the tests from m_0 on, and for the names psi^i, i <= n, the sums from j_i on are below theta_n". Let u be a node at which the event has positive conditional probability. For each J and sigma = K|J the event with the sums cut at J is closed and has positive probability at a. The Claim of 7.2, applied to it, gives for almost every such z a condition T'(J, sigma, z) in D cap N under which it has probability >= 1 - eps. By the counting, for J large the expected tail from J on is at most eps^2 at z = a. So under T'(J, K|J, a), which is in N, the event with theta_(n+1) = theta_n + eps has probability >= 1 - 2 eps. The rest is as in 7.2.
*Points.* The same without a and with a point t, t(m) <= r(m), in place of K: "sum v(m)^c nu_m(t(m)) finite for all weights in M" ((T) of axioms-11 2.6). There are at most (m+1) prod_(i<m) (r(i)+1) <= v(m) strings to count, for almost all m.
*So the tower argument is not disturbed by MS:* x_l is in K^delta for l >= delta, and stays off the narrow slaloms of N[G].

### 8.3 Laver forcing keeps (I)

Let S in N be a Laver tree. A name psi of a sequence of Borel functions is determined by the numbers r(j, U, v) = integral over U of psi_j(z)(v), U clopen, v in P(j). By pure decision (finitely many colours) and fusion, S has a pure extension in N such that at each node t above the stem the tree above the i-th successor decides the first i of these numbers up to 2^(-i), and the values converge along the successors. (This is LEAN `RandomKept/Reading.lean` for measures of open sets.) The limits at t define psi^t in N, again Borel functions with values weights of mass <= 1, and psi^(t i) -> psi^t weakly, that is, integrals over clopen sets converge. The same is done for the indicator functions of clopen tests C_m, with limits c^t_m of integral <= 2^(-m).

**Fatou.** If f_i >= 0 converge weakly to f on 2^omega, then liminf f_i <= f almost everywhere, since the integral of liminf f_i over U is at most lim of the integrals of f_i over U.

*Step.* For z, J, sigma let F_i(z) = sum_(m >= m_0) c^(t i)_m(z) + sum_(j < J) w(j)^c psi^(t i)_j(z)(sigma_j), and F the same at t. The first sums have uniformly small tails in the mean, so F_i -> F weakly. By Fatou, for almost every z there is i = i(J, sigma, z) >= J with F_i(z) <= F(z) + eps; choose it in N. Then (J, sigma, z) -> psi^(t i)(z) is in N, and by the counting of 8.2 the tail from J on at z = a, sigma = K|J tends to 0. So **infinitely many successors t i satisfy: total sum at (a, K) for psi^(t i) <= total sum for psi^t + 2 eps.** Keep these. With finitely many names at a node, new ones entering with late thresholds, and with summable eps, this gives a Laver condition q. Dense sets of N are met because a pure extension of S in N has a bar of nodes above which the tree lies below a member of D (LEAN `Front.lean`); the bar is inherited.
Along a generic branch each C_m and each psi_j is decided, up to small errors, at some node; then c_m is 0 or 1 at a. As the sums stay below a bound < 1 from the thresholds on, a is in no C_m for m >= m_0, and the sums for psi are finite. QED

### 8.4 Q(T, Y) keeps (I)

By (I), K escapes N[a], so all choices which depend on a *in a Borel way* have fixed points in a narrow slalom of N[a], hence off K at late places. Work as in axioms-11 Prop. 2.4 (a), with N[a] in place of M for the choice of label sets, and with all trees p_i in N. (Properness, (E) and Lemma 2.3 are as there. They hold for each countable N with the parameters; so (E) and (I) need not be joined. **[Report 29: the reason first given here, "use a good N' containing N", is no proof. Proof: 10.4.]**)
State at an end node u: under the branch measure of p_i above u, the event av(a) ("no test from m_0 on contains a") has probability >= 1/2.
1. *Thinning to av.* The set of branches b on which av(a) holds, and on which the conditional probability of av(a) given b|n is >= 1 - eps for all n >= n*, is closed after cutting off an open set of small measure, has measure >= 1/4 for n* late, and is defined from a in N[a]. By LEAN `Tree.lean` (measure >= 1/8; one unit of the norm at each node) and compactness there is a pure thinning all of whose branches lie in it. Its fixed points are given in N[a].
2. *Weights.* In the thinned tree, psi_j(a) (rounded) has few values, so by the homogeneity argument (S2) of axioms-11, applied in N[a], it is decided by the nodes of length j + 1. The labels carrying too much weight on K_j form a tiny part of a label set. They are removed; by (F3) this creates no new fixed points. This is the only step which depends on K.
3. *Next tree.* At a late level n' each remaining node u' has probability >= 1 - eps for av(a) in p_i above u'. **Claim:** for almost every z with this property some pure p' <= p_i|u' in N, all of whose nodes at some level lie below members of D, has av(z) with probability >= 1 - 2 sqrt(eps) above u'. *Proof.* Otherwise let A be a closed set of positive measure of exceptions. Put A_b = {z in A : av(z) at b}. The closed set C = {b : lambda(A_b) >= (1 - sqrt eps) lambda(A)} has measure >= 1 - sqrt(eps). Thin p_i|u' purely into C, and extend purely into D. All branches of the result are in C, so by Fubini some z in A of positive measure have av(z) with probability >= 1 - 2 sqrt(eps). QED
   So p' is chosen as a Borel function of z from a countable family of N, and the state at u' is as required.
4. *Bookkeeping of levels.* As in axioms-11 2.3: the end n' of a block is a function in N[a] of its beginning, one candidate for each beginning n in T; the union over n <= j of the fixed points at level j is a narrow slalom of N[a]. So for late n nothing in K is fixed, and (R0), (R1*) hold for x_l, l >= delta. Each block costs a bounded number of units, and the norms of p_i exceed any bound at late levels.

### 8.5 The values

* **Tr** by Theorem T'': Silver forcing on E1, MS on E2. (E): Silver, MS, R as above; Laver forcing, Report 8, 4a; Q(T, Y), axioms-11 2.4 (b).
* **Q-set** by Q(T, Y) (~E), so 2^aleph1 = c = aleph2 (~X). **b, d, non(M) > aleph1** by Laver reals.
* **s = cov(M) = aleph1:** both are <= non(N) = aleph1 (Rothberger for cov(M); a real random over N splits the infinite sets of N, `SuppliedRates/Splitting.lean`).
* **Z** (Borel's conjecture): axioms-11 2.6 with Laver for Mathias reals. The tail keeps (T): Silver and Laver forcing by the Laver property, MS by 8.2 (Points), Q(T, Y) by 2.6 (ii), T being a Laver real over a model containing r. (I) is not needed there jointly.
* ~Pa since d > aleph1. Souslin trees: MS by (Meet), the others as in axioms-11 2.6; R in the S row.

List: ~BN, D, Hu, Me, ~R, M, ~C, ~Co, Z, C2, BE, ~TC, Tr, ~PF, ~Pa, ~X, ~E, with ~O (T) or O (S). `tools/universe_rows.py` (level paper): no conflict, each list fixes one row, and neither had a model of Tr. Not written to a data file.

### 8.6 The questions of the commission

* *(a)* No measured poset has to give Borel's conjecture. Laver forcing gives it and b > aleph1, and it keeps the same invariant as MS.
* *(b)* T'' needs no splitting property. The mix with Laver forcing affects the coding posets only through (I) and Lemma 2.3.
* *(c)* Z together with a Q-set gives none of the principles for ~Tr, if the above is right: P-points of character aleph1 are destroyed by Silver and MS reals, localisation (LB) by MS (no ties), and towers which give nontrivial automorphisms cannot exist by Tr itself.

### 8.7 Points for a referee

1. 8.4 as a whole, above all the passage from N to N[a] in step 2 and the candidates in step 4. 2. 8.3: convergence of all numbers at once, and the Borel choice of i. 3. 8.2: the closed event and the Claim. 4. That (T) for Laver in place of Mathias reals was only stated, not written out, in axioms-11 2.7.

### 8.8 Log (from `date`)

* 05:32:46 start (reading the library's model of the rows begins); 05:33:34 the invariant and 8.2-8.4; 05:36:01 closure check; 05:36:30 end of the mathematical work; then writing.
* 6B Q in earlier sessions: 05:06:50 - 05:08:21 (section 5), and a part of 05:24:57 - 05:27:28 (7.6), not separately clocked.
* **The 30 minutes for each side were not reached:** about 4 minutes by the clock in this session, all on one approach to realising. No separate approach to refuting was run or clocked, since the positive argument was found first.
* No Lean, no data file changed, no web search.

## 9. Written out in full: 8.3, 8.4 steps 2 and 4, Borel's conjecture; and the repairs of Report 27

### 9.0 Errors first

1. **8.3 as written has a gap.** The successors are chosen by the values at a of the *limit* functions psi^(t i). At the end, the bound has to pass to the value psi(a) of the generic function. Fatou's inequality goes the wrong way for that, giving liminf_n psi^(b|n)(a) <= psi(a) almost everywhere. *Repair (9.2):* restrict to **tabled** names, whose j-th value is a finite table on strings. A Lusin step reduces (I) to these. Then the true value is reached at a finite node, and no limit along the branch is needed.
2. **8.1, the choice of a_delta:** (I) must hold for *every* N with N cap omega1 = delta, not only for countably many psi. *Repair:* as in Lemma 2.1 of axioms-11, N contains the fixed enumeration of the reals, so the reals of N are the first delta reals. Choose a_delta random over them, satisfying (I) for the Borel psi among them.
3. **8.4 step 2, "in N[a]":** N[a] need not be an elementary submodel. Nothing is chosen *in* N[a]. All choices are functions in N of a string z, evaluated at a (9.3).
4. **[Withdrawn, Report 29: 8.5 was right, since Q(T, Y) does not need (I).]** *8.5 and 8.6, "(I) is not needed there jointly":* wrong. Q(T, Y) has generic conditions only for N satisfying (I), so the tail must keep (T) and (I) together. This is done in 9.4.
5. **8.2 (Points) was only a sketch, and its averaging is not enough as stated.** Blocks chosen late leave gaps. The proof in 9.4 works with the whole continuous reading instead.
6. **Checked here (not checked in 8.2):** the counting bound N_j = (j+1) prod_(i<j) 2^(P(i)) <= w(j) holds for the library's numbers. C(j) >= 2^(k_(j-1)) = P(j-1) gives k_j >= 2^(2^(P(j-1))). So L_j >= ((k_j/4)^(1/(j+2))) - 1, which is far above j P(j-1) + log(j+1). (Read from `CreatureQSet/Numbers.lean`: `colours`, `height`, `nextLog`.)

### 9.1 Repairs of Report 27 (axioms-check-27.md), put in

* **(N3)**, section 2, is replaced by: *from some stage on, there is an h in the stage model W for which no later stage adds a real i.o.e. over W in prod h* (Report 27, 1.1). The form "no i.o.e. reals in any prod h" is false: by (N2), x itself is i.o.e. in prod 2. Test (i) of 7.4 is meant in the corrected form. MS satisfies it with h = 2^(k_j), by 7.2 and Lemma P.
* **(N1)-(N4)** are what the proof by T'' uses, not necessary conditions for any proof. Necessary for the model, by any method, is only: from some stage on some nonmeagre set of aleph1 reals stays nonmeagre (Report 27, 1.6).
* **Section 1, variant (a):** a restricted lag function must be unbounded (1.7).
* **Section 4, "Cohen-type constructions":** the reason given is replaced by the Lemma of Report 27, section 3. A Cohen real over a model with d > aleph1 gives cov(M) > aleph1.
* **7.2, interpretations:** as in Report 27, 2.4. The functions phi_j(z) = sum over m >= j of mu_j(z in C_m) have integral at most 2^(1-j), and phi_j(y) -> 0 since y is random over M.
* **7.5, the joint one-step property:** replaced by Report 27, 2.5. Choose finitely many members serving the z outside a set of measure 2^(-i), with *clopen* domains Z_(i, j). Glue their relations to one relation R*_i of V whose value at each c has weight <= 2^(-i). For late i the member chosen at y serves y. For Silver forcing, `Good.select` with unions over the 2^i stems.
* **7.5, (E):** the indices l in N, not in Y, which have entered the list are avoided by F from the start (Report 12, 3.3, step 2), as Report 27, 2.6 notes.

### 9.2 8.3 in full: Laver forcing keeps (I)

*Tabled names.* A **table** of level j is a number h and a function from the strings of length h to weights on P(j), with values multiples of eps_j = 2^(-j) w(j)^(-j) / P(j) **[corrected, Report 29: without the factor 1/P(j) the errors are not summable over K_j]**. A **tabled function** psi gives psi_j(z) = the value of its j-th table at z|h_j. It is continuous.
*Reduction.* Let psi be Borel and theta < 1. By Lusin's theorem, applied in the model, there are closed F_k of measure > 1 - 2^(-k) and tabled psi^k with |psi_j(z)(v) - psi^k_j(z)(v)| <= eps_j on F_k. The error on all of P(j) is at most 2^(-j) w(j)^(-j), and the sum over j of w(j)^c times this is finite for all c. So if a is random over the model and (I) holds for all tabled functions, then (I) holds for all Borel psi (a lies in some F_k).

*Data in N.* Let S in N be a Laver tree, and C_m (m < omega), psi^e (e < omega) names in N of clopen tests (of measure <= 2^(-m)) and of tabled functions.
- **Reading.** For finitely many values, Laver's pure decision gives, at every node at once (level by level; each successor set is changed only at finitely many steps), a pure extension S' in N. For each node t above the stem with |t| = n, S'_t decides the following up to 2^(-n): the numbers integral over [s] of psi^e_j(z)(v) and the measures lambda(C_m cap [s]), for e, j, m, |s| <= n and v in P(j).
- **Limits.** Shrinking successor sets in N makes all these numbers converge along the successors of every node. The limits at t are finitely additive in s and bounded by lambda([s]). Their densities psi^(e,t), c^t_m (taken as lim sup of averages: Borel functions in N) are the **limit functions**.
- Because S'_(t i) already decided the numbers of the first i triples up to 2^(-i), the limit functions at t i differ from those decided at t i by at most 2^(1-i) on these triples. So psi^(e,t i) -> psi^(e,t) and c^(t i)_m -> c^t_m weakly (that is, on clopen sets). The tails integral of sum_(m >= M) c^(t i)_m <= 2^(1-M) are uniform in i.
- **Decided tables.** If S'_t decides the j-th table of psi^e (h_j included), then psi^(e,t)_j is this table, as a function, at every z. The same holds for C_m.

*Fatou for weak limits.* If f_i >= 0 converge weakly to f, then liminf f_i <= f almost everywhere. For clopen U, Fatou's lemma gives integral over U of liminf f_i <= integral over U of f. Pass to open sets by disjoint unions, and to Borel sets by outer regularity of the measure with density f.

*State at a node t:* finitely many names (e, c_e, j_e) and m_0, with
  Phi^t(a) = sum_(m >= m_0) c^t_m(a) + sum_e sum_(j >= j_e) w(j)^(c_e) psi^(e,t)_j(a)(K_j) < theta_t.

*Borel choice of the successors (PROVED HERE).* For J and sigma in prod_(i<J) P(P(i)) let F^i_(J,sigma) be Phi^(t i) with the j-sums cut at J and K|J replaced by sigma, and F_(J,sigma) the same at t.
1. By the weak limits and the uniform tails, F^i_(J,sigma) -> F_(J,sigma) weakly. By Fatou, the set E of z with liminf_i F^i_(J,sigma)(z) > F_(J,sigma)(z) for some (J, sigma) is null. E is Borel and in N, so a is not in E.
2. Let i(J, sigma, z, k) be the least successor i >= k with F^i_(J,sigma)(z) < F_(J,sigma)(z) + eps. It is a Borel function in N.
3. Fix k. Let Theta^e_j(z) be the average of psi^(e, t i(J,sigma,z,k))_j(z) over the at most N_j pairs (J, sigma) with J <= j. This is a Borel function in N whose values are weights of mass <= 1. Since N_j <= w(j) (9.0.6), the term at the pair (J, K|J) is at most w(j) Theta^e_j(a) for j >= J.
4. By (I) for N, sum_j w(j)^(c_e+1) Theta^e_j(a)(K_j) < infinity. So the tail from J of Phi^(t i) at i = i(J, K|J, a, k) tends to 0 as J grows. Choose J with tail < eps.
5. Then Phi^(t i)(a) <= F_(J,K|J)(a) + eps + eps <= Phi^t(a) + 2 eps, with i >= k.
For k = 0, 1, 2, ... this gives infinitely many successors. Keep them. The trees above them are in N, and the choice of the successors is not.

*Fusion.* At step n, names with late thresholds enter: a new term has limit value at most its expectation tail, which is small for late thresholds by (I) applied to the expectation, a function in N. Dense sets of N are met by fronts (LEAN `RandomKept/Front.lean`). eps is summable. Keep **one** bound Phi^t(a) < theta_t < theta* < 1 for the sum of both parts, the psi-sums being taken from thresholds so late that they are small **[corrected, Report 29: Fatou bounds only the sum; one part may rise while the other falls]**.
*End.* Along the generic branch b each C_m and each table psi^e_j is decided at some node b|n. From there on the corresponding limit term is the true value at a. So for every J the true partial sum up to J is at most Phi^(b|n)(a) < theta* for large n. Hence a is in no C_m for m >= m_0 (each decided c_m(a) is 0 or 1, and Phi stays below theta* < 1), and the psi-sums are finite. QED
(The randomness part is also LEAN: `RandomKept/OneStep.lean`, with a slalom in place of the weights.)

### 9.3 8.4 steps 2 and 4 in full: Q(T, Y) keeps (I)

**[Replaced by 10.2 and 10.3. Step 2 below is FALSE as printed: h_j has no bound in terms of k_j, so a table has too many values for (S2). Steps 1 and 3 ("probability >= 1 - eps") do not survive the repair either and are not needed. The counting in step 4 is right.]**

All choices are made in N, *for every string z* of the length at which they are needed, and evaluated at a only afterwards. This is the form of LEAN `MeasuredQSet/Runs.lean` ("nodes kept for a point").

*Step 2, weights (replaces "in N[a]").* Let the current tree p in N read a tabled psi (after the reduction of 9.2), and let s be a node of length j in T with label set D(s).
- For each string z of length h_j (the level of the j-th table of psi below p; p decides it at the nodes of length j + 1 by (S2), as a rounded table has at most an iterated exponential of fixed height of k_j values), let nu_(s,d)(z) be the value at z decided above s d.
- Let B_j(z) be the mean over s and d of nu_(s,d)(z). It is a weight, and B is a tabled function in N, of mass <= 1. The mean over d in D(s) of nu_(s,d)(z)(K_j) is at most (number of nodes of length j + 1) B_j(z)(K_j) <= w(j)^2 B_j(z)(K_j).
- **Remove** the labels d with w(j)^c nu_(s,d)(z)(K_j) > 1/w(j). For z = a and late j they are at most |D(s)|/w(j)^2, by (I) for B. By (F1) they are a tiny part of D(s), and by (F3) no new fixed point arises.
- The removal depends on z and on K_j. It is the only step outside N, and it is applied with z = a after the step is chosen. The label sets before removal, and their fixed points F_j(z, s), are functions in N of z.
*Step 1 (thinning to av) in the same form.* For each z the closed set of branches "z avoids the tests from m_0 on with conditional probability >= 1 - eps from level n* on" is a function in N of z|n*. The thinning by LEAN `MeasuredQSet/Tree.lean` (measure >= 1/8, one unit of the norm at each node) is chosen for every z.
*Step 4, candidates.* At step i, choose in N, for every z and every start level n in T, a candidate C_i^(n)(z). It has the same nodes as C_i up to n, meets the i-th dense set of N, reads the first i names, omits x_l beyond n for the first i members of delta minus Y, and keeps x_l possible on every branch for the first i members of delta cap Y. Let Fix_j(z) be the union over n <= j of the fixed points at level j of C_i^(n)(z) (with steps 1 and 2 above). It has at most (j+1) nodes(j) j C(j) <= w(j)^2 points.
- The uniform measure on Fix_j(z) is a tabled weight in N. By (I), Fix_j(a) is disjoint from K_j for j >= j_0. So for n >= j_0 the candidate C_i^(n)(a) fixes no point of K_j beyond n.
- The expected tails at a of the first i names under C_i^(n)(a) are, for n late, below 2^(-i) eps, by the counting of 9.2 (step 3) with n in place of (J, sigma).
- Take n_(i+1) >= j_0 so late. Then C_(i+1) = C_i^(n_(i+1))(a) has the same nodes as C_i up to n_(i+1).
*The limit q* is a condition. Each step costs a bounded number of units of the norm, beyond levels where the norms exceed 2i + 20.
- (R0) and (R1*) hold for l < delta by the steps.
- For l >= delta: x_l(j) is in K_j for almost all j (Lemma 2.1), hence not fixed; so it is omitted by some label and possible by at least a quarter of them, at every late node.
- q is N-generic, since each step meets a dense set of N.
- q keeps (I), since each step adds at most 2 eps to the sums and the removals of step 2 bound the tails.
These are the modifications of the library's two-sided `Right` clause (`Thread.isCond`, last case) to the one-sided clauses. I checked them against `Thread.lean`; not built.

### 9.4 Borel's conjecture in 6B Q

**(i) (T) at a Laver real r (PROVED HERE).** Let X in W = V[G_eta] have size aleph1, and r be a Laver real added at a later stage. Let M be good (in the sense of 9.2) with X, the partitions A_k, the stage, and the Laver poset in M. Let x be in X minus M, t(m) = z_x(r(m)), v(m) = 2^(m^2) w(r(m-1) + 1).
- Let nu^e (e < omega) be the names in M of sequences of weights, nu^e_m on {0, ..., r(m)}, rounded to multiples of 2^(-m^3)/(r(m) + 1).
- Laver's pure decision (finitely many values, since r(m) = k is fixed at s k) and the fusion of 9.2 give a pure extension q_0 in M. For every node s above the stem, |s| = m, every successor k, and e <= m, q_0 restricted to s k decides nu^e_m as a measure nu^(e,s,k).
- Transfer nu^(e,s,k) to a measure rho^(e,s,k) on 2^omega (mass of the i-th piece of A_k at a point of that piece chosen in M). In M shrink the successors of s so that these converge weakly to lambda^(e,s), which is in M. The atoms of lambda^(e,s) are countably many and in M, so x is not one.
- For every eta > 0 there is j with lambda^(e,s)(piece of A_j containing x) < eta. As A_k refines A_j for k >= j, nu^(e,s,k)(z_x(k)) <= rho^(e,s,k)(that clopen piece) < eta for almost all successors k. So nu^(e,s,k)(z_x(k)) -> 0.
- Outside M remove, at each node s, the finitely many successors k with nu^(e,s,k)(z_x(k)) > v(m)^(-m) for some e <= m. Here v(m) depends only on s. The result q is a Laver tree and is M-generic: the fronts below dense sets come from the trees q_n in M and are inherited by subtrees.
- If r passes s k and q is in the generic set, so is q_(s k). Hence nu^e_m(t(m)) <= v(m)^(-m) + 2^(-m^3)/(r(m)+1) for m >= e beyond the stem.
- r dominates every ground function of the previous value, so r(m) >= w(r(m-1)+1)^m for almost all m. Hence the sum over m of v(m)^c nu^e_m(t(m)) is finite for every c.
- Every weight of M[r] is one of the nu^e up to rounding, so (T) holds for M[r]. QED

**(ii) The tail keeps (T).** *[Joining with (I) is not needed: 10.4.]* For a name nu of weights and a point t:
- *Silver, Laver:* the Laver property. Slaloms with m + 1 candidates give the weight b_m = mean of the candidates, in M, with nu_m <= (m+1) b_m. This holds for every M-generic condition below the chosen ones, so jointly with (I).
- *R:* no reals.
- *MS (PROVED HERE):* nu is read continuously below a condition (T, mu), and b_m = E_mu[nu_m] is a weight in M. So E_mu of the sum over m >= m_0 of v^c nu_m(t(m)) is at most a tail of a finite sum. In the fusion of 7.2, at a node u, take candidates T^(M') in M (one for each M'), agreeing with T_u up to a level L(M') at which the first M' terms are read. Then the head (terms m < M') has the same distribution as under mu_u. Let b-bar = sum over M' of 2^(-M') E_(mu^(M'))[nu]. It is a weight in M, and the tail of candidate M' is at most 2^(M') times the tail of b-bar, which is at most the tail of sum v^(c+1) b-bar(t) since 2^(M') <= v(m). Choose M' with this tail < eps^2. By Markov's inequality the bad event "sum from m_0 > theta + eps" has probability <= beta + eps. It is open, so it joins the bad event of 7.2 and 9.2. *This replaces 8.2 (Points).*
- *Q(T, Y):* axioms-11 2.6 (ii), with T a Laver real (dominating, so at most one member of T in (r(m), r(m+1)] for almost all m). Its removals are tiny parts 2^(-i-4) of label sets and create no fixed point (F3), so they are made after those of 9.3.
- *Limits:* (N'2).
**(iii) End.** Suppose g in the last model has g(m) = z_x(r(m)) infinitely often for all x in X. Take M good containing the names and x in X minus M. The point masses of g form a weight of M[G], so g(m) = t(m) only finitely often, a contradiction. So X does not have strong measure zero: choose A_k determined by the cylinders of a length L(k), and eps_m = 2^(-L(r(m))); a set of diameter < eps_m lies in one piece. **Z holds.**
*Cross-check:* the library proves Borel's conjecture for Laver forcing together with posets having the one-step property for all points (LEAN `MeasuredModel/Borel.lean`, `Reflect.lean`). By the argument for MS above with heavy sets {s : mu(s in R_q) >= 2^(-2q)} (narrow), MS has that property too. For Q(T, Y) it is expected from `PointKept` and not checked.

### 9.5 State

* 6B Q, Tr: paper proof, now written out at the three points named. Weakest now: 9.3 step 4 (the counting at late n) and the joint removal in 9.4 (ii) for Q(T, Y).
* Log: 05:38:35 start; 05:40:32 library read (MeasuredModel, PointKept, RandomKept, NarrowRows headers); 05:43:53 numbers checked; 05:48:46 end of the mathematics; then writing. `borelIn_randomPoset` (Wip/NarrowRows) was read only as a header: it concerns random reals, not Laver reals, and was not used.
* No Lean built, no data file changed, no web search.

## 10. Repairs of Report 29, and a second reading of its 2.3 and 2.4

Notation as in Report 29. PROVED HERE = by me, without a further reader.

### 10.0 Errors first

1. **Report 29, 2.3, Claim (next tree): the proof has a gap.** The step "Thin C|u level by level [into Z] ... Extend purely into D by (S1)" is not justified: (S1) needs a condition, and the tree thinned into Z need not satisfy (R0) or (R1*): 10.1. The Claim is true, by a shorter proof without Z (10.2).
2. **Report 29, 2.3, Candidates: "Before that, prescribe at all nodes beyond n: omit x_l(j)" can destroy the event.** A promise made below u may say that x_l(n) is in u_d, for example if psi_(n-1) codes this bit. Prescribing "omitted" from n on then gives E_u(z) probability 0, and P_u(E_u(z)) >= beta is lost. Repair: prescribe only beyond the level at which the promises are decided (10.2).
3. **Report 29, error 5 and 2.4: "(E) must be joined with K-goodness for every iterand" is not so.** In each stage model all but countably many x_l avoid a given narrow slalom, and this suffices for properness and (E) of Q(T, Y) for *every* countable N (10.4). So the bracket in 8.4 was true, with a wrong reason, and T'' applies as stated in axioms-13. The changes to T'' in 2.4 (the relations G') are correct but not needed.
4. I found no error in the rest of 2.3 (kept nodes, promises, weights without removal, counting) or 2.4. The start with an interpretation is only quoted there; it is written out in 10.3.

**Both rows stand.**

### 10.1 Why the thinning into Z is not enough

Let l be outside Y, b* a branch above u, and s_j (j late) nodes of length j which leave b* at their last step. Let theta = (beta/2) lambda(A) be the bound in the definition of Z.
Let the tests decided along b* reduce A to a set of measure exactly theta, slowly enough that at s_j the tests still undecided can remove more than the excess over theta. At s_j d let these later tests do so if x_l(j) is not in u_d, and let them be disjoint from A if it is. The names are read continuously, as the indices of these tests tend to infinity.
Above s_j the set Z consists of the branches through labels d with x_l(j) in u_d. So it has about half of the measure there. The rule "keep d if Z has at least half of its previous measure" keeps s_j (remove also a clopen part of about 1/5 below b*, so that the previous measure is below 1 by a fixed amount), and at s_j it keeps only labels with x_l(j) in u_d. So x_l(j) is fixed at a node of level j for infinitely many j, and (R0) fails.

### 10.2 The next tree without Z (PROVED HERE; replaces the Claim and the Candidates of Report 29)

Let C = C_i in N be the current tree, reading the first i names. In N choose for each n in T:
* M(n) with (number of nodes of length n) * C(n) * 2^(1 - M(n)) <= 4^(-n);
* a level l(n) > n at whose nodes C decides the active tests of index < M(n) and all active psi_j with j < n, and beyond which the prescriptions for the first i + 1 indices are possible;
* **C^(n)**: C up to the level l(n); above each node t of that level a pure extension of C|t in N, which first gets the prescriptions for the first i + 1 members of delta (omit x_l if l is not in Y; put x_l in, where possible, if l is in Y), then lies below members of D at the nodes of some level (S1), reads the first i + 1 names, and has norms >= 2i + 22. The prescriptions are made on a condition (Lemma 2.3), so the result is a condition, and all its labels have the prescribed property.
C^(n) does not depend on z. *Claim.* For a random over N and n late: P^(C^(n))_u(E_u(a)) >= P^C_u(E_u(a)) - 2^(-n)/C(n) for every kept u of length n, also if the tests of the new name of index >= M(n) are added to E_u.
*Proof.* The promises below u and the old tests of index < M(n) are decided at the level l(n), where both trees have the same nodes with the same probabilities. Let phi_n(z) be the sum over the nodes u of length n, the active names and the indices m >= M(n) of P^(C^(n))_u(z in C_m). Its integral is at most (i + 1) 4^(-n)/C(n). So the sum over n of 2^n C(n) phi_n(z) has a finite integral, and it is finite at a. QED
As P^C_u(E_u(a)) is at least the product over j < n of 1/(4 V_j), which is far above 2^(1-n)/C(n), at least half of it remains. No unit of the norm is spent, and nothing depends on z before the kept nodes are formed.

### 10.3 Q(T, Y) keeps (I): the proof in its final form

* **Kept nodes and promises** as in Report 29, 2.3: at a kept node s of length j with P_s(E_s) = beta keep the labels d with P_sd(E_s) >= beta/2, promise at each the most probable value v of the active psi_j(z), and pass to an evenly rich subset. This costs one unit, as beta/2 >= 1/(16 C(j)) (LEAN `Creature.subset`). Then P_sd(E_sd) >= beta/(2 V_j).
* **Weights.** B_j(z) = the mean of the promised values over the starts n <= j and the kept nodes of length j + 1 of the trees C^(n). It is a Borel function in N, and each promised v has v(K_j) <= (j + 1) w(j) B_j(a)(K_j). No labels are removed.
* **Fixed points.** Fix_j(z) = the union over n <= j of the points fixed at level j by the kept sets of C^(n), formed from level n on. It has at most w(j)^2 points, so Fix_j(a) misses K_j for j >= j_0.
* **Choice of n_(i+1)** >= j_0, so late that 10.2 applies; the tails of w(j)^c times the largest promised v(K_j) from n_(i+1) on are < 2^(-i) for the first i + 1 names and c <= i; and each branch has a node beyond l(n_i) and below n_(i+1) at which x_l is possible, for the first i members of delta cap Y. Then C_(i+1) = the kept nodes of C_i for a up to n_(i+1), and C^(n_(i+1)) above them. It is a member of N.
* **Limit q.** All branches of q lie in all events E, as each kept node has positive probability for the promises and tests so far, and these are decided at finite nodes. Hence the promised values are the true ones, and a is in no test from its threshold on. (R0), (R1*): for l < delta by the prescriptions, which hold for all labels of C_(i+1) beyond l(n_(i+1)) and so for the kept ones; for l >= delta since x_l(j) is in K_j and is not fixed. q is N-generic.
* **Start with an interpretation** (r_e), psi*, thresholds. In N let r'_e <= r_e be reading, with the terms and tests of index < e decided as in the interpretation. As in Report 29, 2.1 (with e for M'), at a the expected psi-tail from e on and the probability of a test of index >= e tend to 0. Fix e such that the event F = "no test of index >= e, and psi-sums from e on < eps" has probability >= 1/2.
  For each n_0 there are a node u of length n_0 and values v_j (e <= j < n_0) such that, above u, F and psi_j(a) = v_j for these j has probability >= 1/2 times the product of the 1/V_j. So the sum over e <= j < n_0 of w(j)^c v_j(K_j) is < eps. For n_0 late this probability exceeds 1/C(n_0), and the tails from n_0 on are < eps by the bound with B. Take u as the stem, with these promises. u and the v_j depend on K, but this is a finite choice, so no fixed points arise from it. QED

### 10.4 All countable N are good enough for Q(T, Y) (PROVED HERE)

Let W = V[G_xi] be a stage model of 8.1.
1. *For every slalom S in W of width <= w(j)^c there is xi_S < omega1 such that for each l >= xi_S, x_l(j) is not in S(j) for almost all j.* S lies in some N[G_xi] with (I), delta = N cap omega1. The uniform weight on S(j) gives that S(j) and K^delta_j are disjoint for late j, and for l >= delta, x_l(j) is in K^delta_j for late j. (This is the library's `Avoiding`, for narrow widths. The induction is not circular: the stages below xi keep (I) for the models with (I).)
2. Let N be *any* countable elementary submodel of H(theta)^W with the parameters. By elementarity xi_S < delta for S in N. So each x_l, l >= delta, avoids each narrow slalom of N.
3. Axioms-11, Prop. 2.4 (a) without weights, and (b), use only this of goodness. The bound j_0 may now depend on l. This does no harm: in step i only the first i members l of [delta, delta') are treated, and n_(i+1) is chosen after them. For l >= delta' = M' cap omega1, where M' contains q, the fixed points of q form a narrow slalom of M', which x_l avoids.
So Q(T, Y) is proper and has (E) for every countable N. Silver, MS, Laver forcing and R have both by themselves. Hence **T'' applies in its original form**, and (I) is used only for non(N) = aleph1 and for point 1. For the same reason (T) in 9.4 need not be joined with K-goodness.

*Two-sided posets.* If x_l(j) has y_l|j as its first j digits, for different reals y_l, then (E) also holds for the two-sided posets ("at each late node some label d has: x_l(j) in u_d iff l in Y"). *Proof.* In 2.4 (b) let a be the first i members of [delta, delta') and take a function g in N from the strings of a length m to {in, out} with g(y_l|m) = the sign of l for l in a. Let promises consist of at most |a| points at each level >= m, not fixed by the candidate, prescribed with the sign which g gives to their first m digits. Two promises never contradict each other, so the uniqueness argument works, and e_u is in N. QED (Compare Report 17, 3.3.) So the library's posets can be used, with another ground family.

### 10.5 The other repairs of Report 29

* **8.2, 9.4 (ii) for MS:** use Report 29, 2.1: one sequence of candidates T^(M') serves the tests, the weights and the points. The Claim of 7.2 and the pairs (J, sigma) are not needed. I checked the weight B_j, the factor 2^M' <= w(j), and that the gaps of T^(M') above u count only with the mass of u.
* **9.2:** eps_j and the single bound are corrected in place. New names enter at a node t with a threshold depending on t.
* **8.5:** BE (b = c = aleph2) added to the list.
* **2.4 for MS:** correct, as far as I can see. The uniqueness of l in G' uses P(x(l) = x(l')) <= 1/2 + b_l'(mu_t) < 3/4 for l' late. By 10.4 plain (Meet) suffices.

### 10.6 State

Second reading of Report 29, 2.3 and 2.4: done. 10.2, 10.3 (start) and 10.4 have no further reader. Weakest: 10.4, the two-sided posets. Start of this round 06:03:41 UTC. No Lean built, no data file changed, no web search.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
