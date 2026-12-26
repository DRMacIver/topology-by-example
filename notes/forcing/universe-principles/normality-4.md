# Parcel `normality`, fourth file: more rows with Hp and not F, and the attempts on (A), (B), (C)

**Status (23 December 2026).** A referee (`normality-check-7.md`) found Lemmas 2, 3 and the failure of F in Theorem 1 correct, and Proposition 4, Lemmas 5 (iii), 6, 7 correct after the repairs below. **Hp in Theorem 1 is withdrawn**: it used Theorem 5 of N2, which is false. Lemmas 2 and 3 (goodness) stand.

Labels, codes and principles as in `normality.md` ("N1"), `normality-2.md` ("N2"), `normality-3.md` ("N3"). No second reader has seen this file.

## 1. Hp without F in cells 11, 11P and 12

**Theorem 1 (PROVED HERE; Hp WITHDRAWN, see the status note).** In the rows **power T and plain T of cells 11, 11P and 12** there are models in which Hp holds, F fails and there is no uncountable Q-set.
With N3 this gives (F,Hp) = (0,1) in power T and plain T of cells 8, 10, 11, 11P, 12, 12P, and in CH T: 13 rows.

The construction is that of N3, section 1.3. The real-adding iterands A are now: promises (cell 12); wide trees (11P); both, cofinally often (11). What is new is Lemma 6 of N3 for these two posets.
M is a good model, e = M n omega1, sigma_i the first i pairs of the ladder at e. A *task* is (B,p,g,n0), with names in M for functions as in the definition of goodness.

**Lemma 2.** Every poset that is `FinitelyDecisive` (`Forcing/PartitionForcing/Poset.lean`) keeps goodness. In particular the forcing with promises does (LEAN `promisePoset_finitelyDecisive`), and so does the thin poset (LEAN `thinPoset_finitelyDecisive`).
*Proof.* The definition says: let D in V be a set of pairs (n,a), a a condition in M, such that for each n and each r in M there is (n,a) in D with a <= r. Then below each p in M there is q such that for each n every r <= q is compatible with some a with (n,a) in D. D itself need not be in M.
For a task let D' be the set of all conditions a in M which, for some i >= n0, either force the three requirements at i or force that e is not in B(sigma_i). Each r in M has an extension in D': define B*, p*, g* from the conditions below r, as for Cohen forcing in N3. If e is in B*(sigma_i) for almost all i, use goodness of M; the condition found is in M. Otherwise r itself forces e not in B(sigma_i) for some i >= n0.
Let D list the sets D' of all tasks and the sets (dense set of M) n M. The condition q is M-generic. A generic filter containing q meets each D', and each task occurs with all n0. So M[G] is good. QED

**Lemma 3.** The forcing with wide trees keeps goodness.
*Proof.* A wide tree is a finitely branching tree in which the number of immediate successors of a node tends to infinity with its length. For k >= 1 and a node t, call a wide tree U, all of whose nodes are comparable with t, *k-wide from t* if t and every node of U above t has at least k immediate successors. [A,t] is the part of A comparable with t. Below, the k-wide trees inside [A,t] are k-wide from t. "Above t" includes t.
(1) *Dichotomy.* Let E be an open set of conditions, A a tree, t in A, such that all nodes of A above t have at least 2k successors. Call a node t' of A above t *fine* if there is a k-wide U below [A,t'] with a finite front of nodes s such that [U,s] is in E. If k successors of t' are fine, so is t'. So if t is not fine, the nodes above t that are not fine, with the nodes below t, form a tree N in which each node above t has lost fewer than k successors. **N forces that no member of E is in the generic filter**: if q' <= N were in E, take s in q' so long that [q',s] is k-wide. Then s is fine, with front {s}, a contradiction. Here k is fixed, and q' may split as slowly as it likes.
(2) *What is kept in the fusion.* Trees A_n in M; trees C_n in V, not in M in general; numbers k_n with k_n > n + k_0 + ... + k_{n-1}; levels m_n such that nodes of A_n of length at least m_n have at least 2(k_0 + ... + k_n) + n successors. At a node of length at least m_n, C_n has lost at most k_0 + ... + k_{n-1} of the successors in A_n. Let T_n be the intersection of A_n and C_n.
(3) *Step for a task.* Let t be one of the finitely many nodes of T_n of length m_n, and A = [A_n,t], which is in M; k = k_n. We may assume that g(sigma + (b,j)) does not depend on j (take the supremum over j). Let E(sigma,b) be the open set of conditions which force b in B(sigma) and decide p(sigma,b) and g(sigma + (b,0)). Put b in B*(sigma) iff some k-wide U below A has a finite front all of whose parts are in E(sigma,b), and fix such a U in M. Let p*(sigma,b) and g*(sigma + (b,j)) be the largest of the finitely many values decided. All this is in M.
 *Case 1:* e is in B*(sigma_i) for almost all i. Goodness gives i >= n0 with h_e(i) in B*(sigma_i), p* <= f_e(i), g*(sigma_{i+1}) < h_e(i+1). Replace A by the corresponding U in M. Every branch of U passes the front, so U forces the requirements at i.
 *Case 2:* there is i >= n0 with e not in B*(sigma_i). Apply (1) in V to E(sigma_i,e). The node t is not fine. Keep A, and replace C_n above t by its intersection with N. This costs fewer than k_n successors, and N forces that e is not in B(sigma_i), since E(sigma_i,e) is dense below any condition forcing the contrary.
(4) *Step for a dense set of M.* Let A, k = k_n be as in (3). By (1) there is a k_n-wide U in M below A with a finite front whose parts are in the dense set. Replace A by U.
(5) *Limit.* At each n do only one of (3) and (4), so that every task and every dense set of M is treated. The number k_n is chosen first and then m_n; after step n choose k_{n+1}, and then m_{n+1} above the fronts and so large that A_{n+1} splits enough. All nodes of T_n of length m_n are kept. Between m_n and m_{n+1} the nodes of T_{n+1} have at least k_n - (k_0 + ... + k_{n-1}) > n successors after a replacement in M, and at least 2(k_0 + ... + k_n) + n - (k_0 + ... + k_n) > n in Case 2. (In a replacement by U in M nothing is lost in C_n at that step.) So the limit q is a wide tree.
 It is below p, and M-generic, since each q' <= q has a node on each front, and the part of q above it lies below a condition of the dense set in M. Each task is fulfilled at some i >= n0, or e is not in B(sigma_i) for some i >= n0. So q forces M[G] to be good. QED

*Proof of Theorem 1.* As N3, section 1.3, with Lemmas 2 and 3.
* The isomorphism condition holds for wide trees and promises (LEAN `supplies_wide_isPicIn`, `Forcing/PartitionPromise/Iterand.lean`). Both keep Souslin trees (LEAN `supplies_wide_preservesSouslin`; `FinitelyDecisive.souslin` for promises), as do U and Add(omega1,1).
* U and Add(omega1,1) add no countable sequences. So the values of the thirteen properties are computed as for cells 11, 11P, 12 in N1, Theorem 11, with U in place of U_E and with Add(omega1,1).
* F fails by Lemma 5 of N3 and Lemmas 2, 3. UC fails by N2, Theorem 5, so Hp holds.
* There is no uncountable Q-set in the power rows, as 2^aleph1 > c. The plain rows follow by the collapse, as in N3. QED

## 2. (A) A model of F and not Hp, with E: results on the three approaches

**Proposition 4 (PROVED HERE).** Let V' be the extension of V by a finite-support product of aleph1 copies of Cohen forcing, over any V. Then UC fails in V'. So **Hp holds and there is no uncountable Q-set in V'**.
*Proof.* Let data for UC in V' be given: E0 and for each e in E0 countable information d(e). By the ccc there is k : omega1 -> omega1 in V with d(e) in V[G|k(e)], k(e) >= e. Let A be the set of e in E0 for which the Cohen real with number k(e) has first value 1. Suppose p forces that r witnesses UC for A. For club many e the restriction r|e is in V[G|e]. As p has finite support there is e in E0, in this club, with k(e) not in the support of p. Below k(e) extend p, inside the product of the first k(e) copies, so as to decide what r|e and d(e) say about the colour of e; this extension does not use the coordinate k(e), which is still free. Choose its first value to be the wrong one. An uncountable Q-set gives UC, by N2, Theorem 4. QED

* *Third approach (start from F by many Cohen or random reals, and keep a space without Hp).* **It cannot work in this form.** aleph2 Cohen or random reals at the end give F+ (N1, Theorem A), and F+ gives Hp; aleph1 Cohen reals at the end give Hp by Proposition 4. The space without Hp would have to come from reals added later, and these must not be cofinal Cohen reals.
* *Second approach (a Corson compactum from Lindelof cones without uniformisation of aleph1 points).* **It cannot work literally:** by N2, Theorem 4a every failure of Hp gives UF, a uniformisation for all A contained in a stationary set of tips. One can only hope to replace ladders by the type Fin x Fin.
* So a model has to satisfy UF and must avoid the following: a Souslin tree as last iterand (N2, Theorem 1), Add(omega1,1) cofinally in the iterations of N2, Theorem 5, and aleph1 Cohen reals at the end. All proofs of F that I know go through one of these or through weak diamonds, and each also refutes UC. **A new kind of proof of F is needed.**
* *First approach (scheme UF with free colours).* No progress beyond N3 (log, Q3): it stops at keeping the tip of the test system in S(p) while the ladder is passed neutrally. Not taken up again in this file.

## 3. (B) not Hp in S rows with b > aleph1: partial results for cells 1 and 5

In the T rows (0,0) is known (N1), so (B) concerns the S rows. N1, section 10, A2 stopped at a Souslin tree T which destroys the family of cones. The plan is: finite supports; an LC family Y; Hechler forcing; uniformise ladders; for each Souslin tree T force with T if this keeps Y, and otherwise with A(T), the finite antichains of T. **The plan is not complete; no value follows.**

**Lemma 5 (PROVED HERE).** Let U_f be the poset of pairs (v,F), v a finite function, F a finite set of tips e with numbers n_e, such that v together with the functions f_e on the ladder of e from n_e on is a function. (i) For every uncountable family of conditions there are an uncountable subfamily (p_d) and a condition r such that each q <= r is compatible with p_d for all but countably many d. The subfamily can be taken centred. (ii) U_f keeps LC for each cone space Y. (iii) Let (x_d : d < omega1) be distinct reals and A contained in omega1 such that the closure of {x_d : d in Z} meets {x_d : d not in A}, for each uncountable Z contained in A. Then U_f keeps this property.
*Proof.* (i) For all but finitely many limits d there is a condition of the family with index at least d which does not have d as a tip. Its part below d, including the finite traces of the ladders of its tips above d, is bounded in d. By Fodor it is constant on a stationary set, and it gives r. A condition q <= r contains these traces, so it is compatible with p_d once d is above the ordinals in q. Centredness: thin out so that the conditions agree on the common part; then their finite unions are conditions.
(ii) If uncountably many p_d force that the clopen set w_d is not covered by the earlier ones, take a centred subfamily. In V some w_d is covered by finitely many earlier members of it; a common lower bound is a contradiction. Point-countability in the same way, by compactness.
(iii) Suppose r forces that Z is uncountable and contained in A, and has closure disjoint from {x_d : d not in A}. Take p_d <= r forcing d in Z, for uncountably many d, and a subfamily as in (i), with condition r'. After removing countably many d each remaining x_d is a condensation point. There is c not in A such that each neighbourhood of x_c contains x_d for uncountably many d of the subfamily. Choose q <= r' forcing a neighbourhood of x_c to miss Z. It is compatible with p_d for such a d. Contradiction. QED

**Lemma 6 (PROVED HERE; the proof below has a gap, repaired in `normality-check-7.md`, section 5: the level b need not exist, and one colours by pairs (k,i)).** Let T be an Aronszajn tree. Then A(T) keeps the property in Lemma 5 (iii).
*Proof (superseded).* Let r, Z, p_d as before, with A(T) for U_f. We may assume that p_d consists of r and nodes of height at least d. Let M be a countable elementary submodel with all data, j = M n omega1, and let z = (z^1,...,z^n) be the restrictions to level j of the nodes in p_d minus r, the same z for uncountably many d. Take c not in A such that each neighbourhood of x_c contains x_d for uncountably many of these d. The set r u {z^1,...,z^n} is a condition; some q^ below it forces a basic neighbourhood O of x_c to miss Z.
Let v list the restrictions of the high nodes of q^ to a level b < j at which all of them are already different. Let W be the set of conditions q <= r which force that O misses Z, contain the nodes of q^ of height below j, and have their remaining nodes above the members of v. W is in M and q^ is in W. Suppose that every q in W n M has, for some k, its node above z^k|b below z^k. Then every finite subset of W n M has a colouring by k <= n for which the nodes of each colour form a chain. By elementarity this holds for finite subsets of W, and by compactness for W. So M contains n chains, countable as T is Aronszajn, one of which contains a node of each member of W. But q^ has the nodes z^k, of height j. Contradiction.
So some q in W n M has no node below any z^k. Its nodes have height below j, so it is compatible with every p_d in question, although O contains x_d and p_d forces d in Z. Contradiction. QED

**Lemma 7 (PROVED HERE; for compact sets of reals, e.g. in 2^omega or [0,1]; for R first cut down to an interval [-m,m]).** Let (J_a : a < omega1) be nonempty closed sets of reals, each real in only countably many of them. If T is a Souslin tree, A(T) keeps this property.
*Proof.* Suppose that p_a forces the new real x to be in J_a, for uncountably many a. The poset R of countable antichains with promises adds no reals. Below a suitable condition its generic antichain contains p_a for uncountably many a (add the promise derived from the family (p_a); compare N2, Lemma 5a). These p_a are pairwise compatible, so the J_a with these indices are centred and, by compactness, have a common point. It is in V, since R adds no reals, and lies in uncountably many J_a. Contradiction. QED

**Dichotomy (sketch; LEAD).** Let Y be a cone space over the Cantor set in which the fibre over each real meets only countably many cones, and suppose that products of finitely many pairwise disjoint clopen subsets of Y are hereditarily Lindelof. If T destroys this property and A(T_t) also destroys it *by means of points of V*, one gets a contradiction: at stationarily many i combine the family for A(T_t) with members of the family for T, read off from the nodes of the i-th condition restricted to level i, and separated from the other points by clopen sets of a countable submodel.
**It stops** because A(T_t) adds reals, so Y has new points, and the family for A(T_t) may consist of new points. In terms of V one needs, for some j, finitely many earlier conditions which are compatible *together with each other* and with p_j, and whose clopen sets cover w_j. The argument gives a compatible earlier condition for each point of w_j, hence a finite cover, but the conditions of this cover need not be compatible with each other.
*Also missing:* a cone space with these two properties whose products stay hereditarily Lindelof after sigma-centred forcing over V with CH. (The sigma-centred step itself is as in Lemma 5 (ii).)
*Note.* The property cannot be asked for all finite powers of Y: if Y x Y is hereditarily Lindelof and Y compact, then Y is metrizable.
*Next:* (1) replace A(T) by a Souslin tree, built by diamond at the intermediate stage, which adds an uncountable antichain to T and no reals; then only points of V occur, but one must keep the products hereditarily Lindelof. (2) Or prove the joint compatibility above.
*If this is completed*, cell 5 plain S gets (0,0): Hechler forcing and U_f, T, A(T) have countable traces or are treated in `Forcing/HechlerSouslin`, so s = aleph1 should survive (EXPECTED, not checked). Cell 1 needs t = aleph1 in addition. Power rows are not reached, as there are more than aleph2 colourings.

## 4. (C) Rows with an uncountable Q-set

No new result.
* *Hp true.* By the rules of N1 only Q S rows matter, and LC must fail if b > aleph1. One would have to destroy every cone space by ccc posets and keep the cardinals. I have no such poset with controlled values.
* *Hp false outside 8, 12, 12P.* For cells 1 and 5 the plan of section 3 would also serve: LC, a Q-set and b > aleph1 refute Hp (N1, Theorem 12), and there no uniformisation of ladders is needed. The same gap remains.

## 5. Dated log (UTC, from `date`, 23 December 2026)

**The 30 minutes of clock time per side were not reached for any question.** The stamps below are those of the commands run; work between two stamps is attributed to the question named, and where two questions share an interval this is said.

* 00:48:46 - 00:49:09. Repairs to `normality-2.md` and the yaml after the second reader's report. (Not an attempt.)
* 00:49:32 - 00:49:54. Reading Lean files for (D). I had announced this interval as the start of (A); it was used for (D).
* 00:49:54 - 00:51:12. No separate record of its use.
* 00:51:12 - 00:54:45. Shared by (A), not Hp side (section 2), and the start of (B).
* 00:54:45 - 01:00:02. (B), counterexample side (section 3).
* 01:00:02 - 01:02:51. (D) (section 1, with two repairs to the proof of Lemma 3 and the merge test), and at the end a few thoughts on (C) (section 4), without a stamp of their own.

(A), (B), (C) are unfinished work, not candidates for the open-problem list. No literature search was made for this file.

*This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.*
