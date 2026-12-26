# Property B, proof side, eighth file: cells 3 Q, 7 Q, 8 Q; and coins for E

Labels: PROVED HERE = my proof, no second reader; READ (where); LEAN = statement read in the library; MEMORY; LEAD = not proved. "File 7" is `property-B-proof-side-7.md`; its Theorem 1.2 (limits with countable supports, one test at a time) is used throughout. P, Q, R, S as there. CS = countable supports.

## 0. Results, errors first
1. **The question's premise for (1) is not right for the old codings.** The finite posets which make a given set X of reals a Q-set have points y of X as side conditions, and "each iterand keeps the property for each N" is what I could not show for them (file 7, 4.5). It is not verified here either. **I replace the coding**: Solovay's almost disjoint coding for a family which is refined by a tower with an unbounded family of gaps. There the strong form has a proof of a few lines (1.3).
2. **PROVED HERE: FP, SA, J, B hold together in the exact rows 3 Q, 7 Q, 8 Q** (no Souslin tree, c = 2^aleph1 = aleph2). Section 1.
3. **(2) is not solved. No plain row with b > aleph1 is obtained.** Coins on which no iterand depends do defeat every Q-set coding, by a short argument (2.1, under a properness hypothesis). But FP cannot be had with such coins by this method: the relation guessed at stage a may depend on all coins before a, so the poset P for it does as well (2.2). The symmetric form (2.3) comes down to a product of posets P, the stop of `property-B-proof-side-3.md` 2.5.

## 1. Cells 3 Q, 7 Q, 8 Q
**1.1 The tower and the family.** V satisfies CH. For B in [omega]^omega let next(B,k) be the least member of B which is >= k. Fix in V, for i < omega1, infinite sets B_i, decreasing modulo finite sets, and infinite A_i contained in B_i and almost disjoint from B_{i+1}, such that
 (U) for each h : omega -> omega there is i with next(B_i,k) > h(k) for infinitely many k.
(The library has a stronger tower under CH, `BoundedQSet/Ground.lean`, READ: description.) If i serves for h, so does each j > i, since B_j is almost contained in B_i. The A_i are almost disjoint: for i < l, A_l is almost contained in B_{i+1}.

**1.2 Tests.** N is countable elementary with the tower in N, d = N n omega1.
* T0: for each h in N there are infinitely many k with next(B_d,k) > h(k).
* T1, for x in 2^omega: for all h and s in N, s : 2^{<omega} -> 2^{<omega} with s(t) extending t, there are infinitely many k with next(B_d,k) > h(k) and x extending s(x|k).
* T2, for a subset a of omega: for all h in N there are infinitely many k with next(B_d,k) > h(k) and [k,h(k)) contained in a, and infinitely many with next(B_d,k) > h(k) and [k,h(k)) disjoint from a.

Each has the form of file 7, 1.1: E = the set of the h, or of the pairs (h,s), is closed, and "there is such a k >= m" is open in (h,s).
*T0 is the same as (U).* If (U) holds in the current model, then by elementarity each h in N has a good i in N, so i < d, and d is good too. Conversely let T0 be forced for N[G] by some N-generic q <= p, for each p and each name h; then (U) holds in the extension. So one may pass from one form to the other at each stage.
*Start.* For N in V there is x in V with T1: given T0, take x Cohen-generic over a countable model which contains N and B_d. There is a in V with T2: for each h in N the set of the k with next(B_d,k) > h(k) is infinite; put infinitely many of the intervals [k,h(k)) into a and infinitely many outside, treating the countably many h in turn with disjoint intervals.

**1.3 Lemma (PROVED HERE): the coding.** For Y contained in omega1 let S_Y be the set of the pairs (s,F), s in 2^{<omega}, F a finite subset of Y; (s',F') <= (s,F) if s' extends s, F' contains F, and s' is 0 at all points of dom s' \ dom s which lie in some A_i, i in F.
*(a)* S_Y is sigma-centred, of size at most aleph1. If W is the set where the generic function is 1, then W n A_i is finite exactly for i in Y. So {A_i : i in Y} is a relative F_sigma subset of {A_i : i < omega1}.
*(b)* **S_Y keeps T0, T1 and T2.**
*Proof.* (a) For l not in Y and F a finite subset of Y, A_l minus the A_i, i in F, is infinite.
(b) *T1.* Let N contain Y, let h, s be names in N, (t,F) a condition, m < omega. Put F_0 = F n N = F n d, F_1 = F \ F_0. Work in N. For each k > |t|, m let z_k be t continued by 0 up to k. (z_k,F_0) is a condition below (t,F_0). Below it take a condition (z_k u_k, F_k) which decides h(k) and s(r) for all r in 2^k. Let H(k) be larger than the decided h(k) and than the length of z_k u_k, and let s*(r), r in 2^k, be the decided value. H and s* are in N.
For i in F_1, i >= d, so A_i is almost contained in B_d. So there is m' such that all points >= m' of these A_i are in B_d. By T1 there is k >= m', m, |t| + 1 with next(B_d,k) > H(k) and x extending s*(x|k). Then no point of the A_i, i in F_1, lies in the interval where u_k is defined. At the points of A_i, i in F_0, z_k u_k is 0 there, as (z_k u_k, F_k) <= (z_k,F_0). So (z_k u_k, F_k u F) is a condition below (t,F). It forces h(k) < H(k) < next(B_d,k) and "x extends s(x|k)". By density this holds for infinitely many k in the extension. S_Y is ccc, so all conditions are N-generic.
*T0:* the same without s. *T2:* the same; "[k,H(k)) contained in a" gives it for the smaller number h(k). QED
The labels, here the i in F_1, cause no trouble, because all A_i with i >= d are inside *one* sparse set B_d. This is what a general X does not give.

**1.4 The other iterands.**
* *Q, P, R* add no reals: N[G] and N have the same reals for a suitable q. They keep all tests (file 7, 1.5).
* *Cohen forcing* keeps T0, T1, T2: for a condition t and k take in N an extension t_k which decides h(k) and s(r), r in 2^k; this gives H and s* in N; use a good k for them. QED
* *Random forcing* keeps T0 and T2: each h in N[G] is bounded by some H in N, and the tests for H give those for h. QED
* *For cell 3:* K = the F_sigma filters on omega which contain the cofinite sets, ordered by reverse inclusion. It is countably closed. Its generic filter U is an ultrafilter. M(U) = Mathias-Prikry forcing.

**1.5 Lemma (PROVED HERE; that M(U) is almost omega^omega-bounding for such U is known, MEMORY).** *K * M(U) keeps T0.*
*Proof.* It is enough that (U) is kept, by 1.2. Suppose (F,(s,A)), with A in F, forces that h is a name of a function with next(B_i,k) <= h(k) for all i and almost all k. K adds no countable sets. For finite t and n let X_{t,n} be the set of the finite u with min u > max t for which some (t u u, B), B in U, decides h(n). Strengthen F so that it decides all X_{t,n} and the decided values. Each set C which is positive for F contains a member of each X_{t,n}: F and C generate a filter in K which forces C into U, and (t, C minus a finite set) has an extension which decides h(n).
Let F be the union of an increasing sequence of compact sets C_n; we may suppose that F is closed under finite changes. *Claim:* there are finite X'_{t,n} contained in X_{t,n} such that for each C in C_n and each partition of omega into n pieces D_j there is j such that C n D_j contains a member of X'_{t,n} for each of the first n finite sets t. For given C and (D_j) some C n D_j is positive for F, so finitely many finite sets suffice; this is an open condition on (C,(D_j)), which ranges over a compact space.
Let g(n) be the largest value decided for members of X'_{t,n}, t among the first n. g is in V. By (U) take i such that I = {n : next(B_i,n) > g(n)} is infinite. For finite t and m let Z(t,m) be the set of the A' which contain no member of X'_{t,n} for n in I, n >= m. It is compact. Let F'' be generated by F and all complements of members of the Z(t,m). *F'' is a proper filter:* otherwise some C in F, after a finite change, is covered by A_1,...,A_r with A_j in Z(t_j,m_j). Take n in I, n >= r and all m_j, with C in C_n and the t_j among the first n. Take a partition with C n D_j contained in A_j. Some C n D_j contains a member of X'_{t_j,n}, against A_j in Z(t_j,m_j). F'' is sigma-compact, so it is in K.
F'' forces that no member of any Z(t,m) is in U. So for (t,A') in M(U) and m there are n in I, n >= m, and u in X'_{t,n} contained in A'; some extension of (t,A') then decides h(n) <= g(n) < next(B_i,n). So (F'',(s,A)) forces h(n) < next(B_i,n) for infinitely many n. Contradiction. QED

**1.6 Frame.** As in file 7, 4.1: V satisfies CH, 2^aleph1 = aleph2 and diamond on S; CS iteration of length omega2; at stages in S the poset Q * P for the guessed relation; at the other stages, by bookkeeping, R for Souslin trees, S_Y for all Y contained in omega1, and the posets of the row, each cofinally often. S_Y, Cohen, random and K * M(U) have size at most aleph1 under CH, so the pic. So c = 2^aleph1 = aleph2, FP and SA hold, there are no Souslin trees, and {A_i} is an uncountable Q-set.
*J:* S_Y, Cohen, random and M(U) are sigma-linked and keep pairs (file 7, 3.1); Q, P, R, K add no reals. So J holds by file 7, 2.3, and **B** by SA and J. The preservation of pairs and of T0-T2 are separate applications of file 7, 1.2.
*In all three rows:* T0 at the end gives (U), so the aleph1 functions k -> next(B_i,k) are unbounded: b = aleph1, hence t = aleph1. Cohen reals give cov(M) > aleph1, so d > aleph1; Borel's conjecture fails, and [0,1] is not a union of aleph1 disjoint closed sets in the sense of Pa (rules of the tool).

| Row | Further posets | Why |
|---|---|---|
| 8 Q | none | T1: for a meagre set coded in N[G] choose dense open U_n with intersection outside it and s(r) with [s(r)] in U_n for n <= length of r. Then x is in all U_n. So 2^omega n V is not meagre, non(M) = aleph1, and s <= non(M). |
| 7 Q | random | A random real makes the old reals meagre, so non(M) = aleph2. T2: for infinite W in N[G] take h(k) = next(W,k)+1; then a splits W. So the aleph1 reals of V split all W: s = aleph1. |
| 3 Q | K * M(U) | The generic set of M(U) is not split by an old set, so s = aleph2, and non(M) >= s. |

**Exact rows** (~BN, ~X, ~C, ~Hu, Me, R, ~E, ~Z, ~Co, O, ~Pa in all): 3 Q with ~D, M; 7 Q with D, M; 8 Q with D, ~M. File 7 already checked with the clauses of the tool that SA and J are consistent there and that B follows. With files 7 and check 10: **16 exact rows** with FP, SA, J, B.

**1.7 Other attempts for (1).**
* *The library's coding with countable conditions* (`BoundedQSet/Coding.lean`, partial functions free on some B_i, bounding). A fusion with (U) in place of "gaps eventually longer" seems to keep T0-T2. It is not used, because J is not clear: the coding separates A_i from A_l, i in Y, l not in Y, by one set, and such pairs can be good for N in the sense of file 7. So this poset does *not* keep goodness of all pairs. This explains part of the difficulty in file 7, 4.6. S_Y does not separate them: W n A_l is only infinite for l not in Y.
* *Rothberger's property for X* (LEAD of file 7, 4.5): no longer needed.
* *Rows with cov(M) = aleph1* (4, 9-12P, 2B, 6B with Q): S_Y adds Cohen reals (a finite F leaves infinitely many free places), so it cannot be used there.

## 2. E in the plain rows with b > aleph1
**2.1 Lemma (PROVED HERE): coins on which nothing depends.** *Let T be the poset of countable partial functions from omega2 x omega1 to 2, Z a poset in V, Z x T proper, and suppose that each set of aleph1 reals of V[G x A] is in V[G x A|(g x omega1)] for some g < omega2. Then there is no uncountable Q-set in V[G x A].*
*Proof.* Let X = {x_v : v < omega1}, different points, have a name which uses only coins in g x omega1, and let A_g = {v : A(g,v) = 1}. Suppose (p,t) forces that a name C of a code of an F_sigma set satisfies: x_v in C iff v in A_g. Take N with all this in it, d = N n omega1, and an N-generic (q,t') <= (p,t). The set of the coins in N decided by an N-generic condition has the domain N n (omega2 x omega1), and (g,d) is not in it. We may choose t' without (g,d) in its domain: N-genericity needs only the part of t' on N, since changing coins outside N is an automorphism of Z x T which fixes all its members in N. Let G x A be generic below (q,t') and A' = A changed at (g,d) only. G x A' is generic below (q,t') as well, and V[G x A] = V[G x A']. G x A and G x A' have the same members in N. So C has the same value in both, and x_d too. But v = d is in A_g for exactly one of them. Contradiction. QED
So the answer to the question is **yes**: with countable supports too, one coin at one place outside N defeats a coding, whatever Z is, so also with b > aleph1. Properness of Z x T is a hypothesis: a countably closed poset of V need not stay proper after a proper Z, for instance if Z specialises a tree whose branches T adds (MEMORY). I have not checked it for iterations.
I compared with the finite-support version by its descriptions (`Wip/CompactnessFails/Bit.lean`, `Rows.lean`, READ: docstrings).

**2.2 Why this does not give FP. Exact stop.** Let K be a splitting far relation of V[G x A]. T adds no reals over V[G] when Z x T behaves well, but K is a set of aleph2 pairs of reals and depends on the coins. Its part at stage a lies in V[G_a x A|a], and P for this part is a poset of that model, not of V[G_a]. In 2.1 the block g is chosen after X, and the code of the F_sigma set may appear at a later stage; the stages a between them see block g through K. Hiding all coins from all iterands would treat only the K in V[G].
To ask in V[G_a] for a new generic set A* of coins and a free sequence for K computed from A* does not help: A* is uncountable and in the model of stage a+1, so it is not part of the real A.

**2.3 Symmetric iterands. Exact stop.** A second way: let the iterand at a be the same poset for A and for A'. This is so if one forces with the countable-support product of the posets P(K^B), B running through all sets of coins which differ from A|a at countably many places (aleph1 many under CH). A change of one coin does not move the poset; it only changes which factor a given name in N means. Then one needs a sequence of conditions, generic for the factors named in N by A, which has a lower bound and whose copy in the factors named by A' has one too.
* *For one factor and its copy this works (PROVED HERE, the choice of the start; the rest as in Lemma 6 of the notebook).* Let K, K' agree on N. Given K-far sets and infinite k = b_0 n A, b = b_0 n B as in Lemma 1 (b), split k by K' into A', B', and take C with K'(A',C), K'(C^c,B'). If C n b is infinite use A' and C; otherwise C^c n b is infinite, use B' and C^c. This gives smaller k', b' which serve for K and K' together. So both families of open sets can be respected by one sequence.
* *For two factors with different B in N it fails.* To meet a dense set of the product one needs one condition whose new parts lie in prescribed sets in *both* factors. With separate promises the two uncountable sets of indices may be disjoint; with joint promises the lower bound fails. This is exactly 2.5 of `property-B-proof-side-3.md`. In the language of Lemma 2: from failure one gets pairs of ultrafilters and, for v < x, a factor i(v,x) in {1,2} in which v is separated from x. A free sequence in one factor needs an uncountable set on which i is constant, and omega1 has no such partition theorem.
* *LEAD.* For compact spaces a product of two countably tight spaces is countably tight (Malykhin, MEMORY). So one should look for a proof of Lemma 2 for pairs through a compactification for K, and not by a recursion of length omega1. If Lemma 4 holds for joint promises with one b in U for all pairs (y_1,y_2), then the lower bound works and E follows in the rows 1 and 5 by the symmetric iteration; 2B and 6B need Borel's conjecture besides. Not proved.

**2.4 Definable iterands.** For Hechler, Laver, Mathias forcing alone, "some condition with stem t forces x into C" is definable from a real, and A can be chosen against the aleph1 definable sets. With P between them the lower bound at stage a depends on reals outside N (a strategy in Lemma 6 is one real, but its name uses coordinates outside N). Same stop as 4.2 there. Counting the names of closed sets up to isomorphism of their models does not help either: whether x_v is forced into the named set depends on these reals, not only on the isomorphism type.

## 3. What to check first
1. 1.3 (b): F_1 and the interval [k,H(k)). 2. The equivalence of T0 and (U) at limits. 3. 1.5: the partitions and that F'' is proper. 4. That file 7, 1.2 and 2.3 are right: nothing here stands without them; no second reader yet.
*For Lean:* 1.3 is short and does not need labels.
No values file was changed. No build was run.

## 4. Log (`date`, 23 December 2026, UTC)
| Work | Times |
|---|---|
| (1): start; reading `BoundedQSet`, file 7; the coding with countable conditions; pairs for it; 1.3; 1.5; the rows | 03:45:58 - 03:54:01 |
| (2): start; reading the notebook, check 10; 2.1-2.3 | 03:54:01 - 03:57:24 |
| of which: reading `property-B-proof-side-3.md` section 2, joint promises, 2.3 second half, 2.4 | 03:55:23 - 03:57:24 |
| writing and reading once more | 03:57:24 - 03:57:40 |

**Not as asked:** the attempts inside (1), and those inside (2), were made in one run of thought each, so they have common marks, not one pair per approach.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
