# Check of k-lean-plan.md, section 2, and of menger-alpha-8.md, Theorem R and Lemma N

Second reader. Started 04:08:54 UTC, written 04:12:29 UTC, 23 December 2026 (`date`). Labels: PROVED HERE, READ (where), MEMORY. "Part 4" is `perfect-normality-4.md`, "Check 16" is `perfect-normality-check-16.md`, "WDM" is `weak-diamond-more.md`. No Lean was built. I read `Wip/CountableTightness/Principle.lean` in full.

## 0. Errors first

1. **k-lean-plan 2, "Z_a = Z in V[G_a]" is wrong** in size, and in the power rows not even clearly a set of V[G_a]. Repair in 1.1.
2. **k-lean-plan 2, third point: the proof that Z_B is sequentially compact has a gap.** The path argument of part 4, 7.3 needs *closures* of the U_i; clause (B) speaks only of the U_i. Repair in 1.2, by one change of J. The Lean statement of (B) need not change.
3. **k-lean-plan 3, "6.3 serves all 12 rows if its class is enlarged": not proved for (B) as it is stated in Lean.** Condition (q1) of 6.3 (a closure in a cube which is HS) does not follow from `IsLeavingFamily`, and 6.3 needs it for countable pi-character. It is true after a change of (B), given in 1.4.
4. **The order in WDM 6.4 must be changed if only one poset is used:** P(I) before P(Z), not after it (1.4).
5. **(B) is not shown in the plain rows.** They come from a collapse, which adds new families Z of size aleph2. K itself passes (part 4, 7.5; Check 16, section 5). The plan says this for 2B and 6B; it is the same for cells 1 and 5, where only (A) holds directly.
6. menger-alpha-8: Theorem R and Lemma N are CORRECT. One statement in Attempt 1 needs a reason (2.3). The status note of TBE-OP-0575 in the catalogue is too weak (2.4).

| Claim | Verdict |
|---|---|
| (A) from cov(M) > aleph1 | CORRECT (1.3) |
| (B) from part 4, 7.3 and 7.4, power and Q rows | CORRECT AFTER REPAIR (1.1, 1.2) |
| K in cells 1 and 5 without a Souslin tree, with 7.4 only | CORRECT AFTER REPAIR; plain rows through K, not through (B) |
| 6.3 as the only poset for the 12 rows | CORRECT AFTER REPAIR (1.4), not for the present (B) |
| Lemma N | CORRECT |
| Theorem R and its consequences | CORRECT, given the cited facts (2.2) |

## 1. The reduction for K

**1.1 Reflection (PROVED HERE).** 7.4 needs |Z_a| = aleph1. But over CH the set Z in V[G_a] may have 2^aleph1 >= aleph2 members. In the power rows Z may have more than aleph2 members, and then no club of stages makes its part in V[G_a] a set of V[G_a].
Do as in part 4, 7.2 and WDM 6.4: let (M_a) be a continuous chain of elementary submodels of size aleph1 which contain Z, J, with M_a cap w2 = a and M_a cap [a]^w = V[G_a] cap [a]^w for a club of a of cofinality w1. List Z cap (union of the M_a) in type w2. Put Z_a = {z_i : i<a}. Its traces are in V[G_a] for a club of a.
The hypotheses pass to Z_a, since witnesses for countable data of M_a are in M_a: limits and the infinite set A in `sequences`; the point z and the indices o_k in `points`. The points x_a are taken in Z_a. If Z_a, or a subset of it, has a left-separated sequence in an extension by the stage, so has Z in W.

**1.2 The gap in 7.3, and its repair (PROVED HERE).** Let c_n be in Z_B, with no subsequence converging in Z. By `sequences` almost all c_n (on an infinite set) are outside U_i, for each i in J. The argument takes b_n in B near c_n and wants b_n outside U_i for almost all n. This fails if c_n is in cl(U_i) minus U_i: then points of U_i converge to c_n.
In part 4 the assumption was made for the *closed* sets cl V_xi, and sequences converged in the compact X. *Repair.* Let J' be the set of all j such that cl U_j is contained in U_i for some i in J.
 * J' covers Z, by regularity. No countable part of J' covers Z, since the corresponding countable part of J would.
 * Choose x_a outside U_j for all j in J', j<a, and i_a in x_a cap J'. Define the ideal I by *all* U_j, j in J', not only by the U_(i_a).
 * If c_n leaves every U_i, i in J, then for j in J' almost all c_n are outside cl U_j. Let s_n be a sequence in B converging to c_n (constant if c_n is in B). For j in J' let F_j(n) be such that s_n(k) is outside U_j for k >= F_j(n), when c_n is outside cl U_j. A function r dominates all F_j. So b_n = s_n(r(n)) is outside U_j for almost all n. As each point of B is in some U_j, the set {b_n} is infinite; so it is in I, a contradiction.
 * If c_n converges to c in Z, domination (part 4, 7.1 (d), true in every space of weight aleph1 when b > aleph1) gives b_n = s_n(r(n)) converging to c. So c is in Z_B. **One step of limits is enough**; the trees of 7.3 are not needed. This shortens K6.
 * Z_B is not compact: U_j cap {x_b} is contained in {x_b : b <= j} for j in J'.
 * (r3) for Z_B: closures of the unions of D_m, m >= n, are the closures of D_n, so the decreasing form in Lean is enough. For the point z given in Z choose d_k in O_k cap D_k; then d_k converges to z, so z is in Z_B.
 * First alternative of P(I): each U_(i_a) contains only finitely many points of B; thin B by a free set for a finite set mapping, or only from the left. This gives the left-separated sequence.
 * 7.4 assumes a subspace of a cube. I find no use of this in (A)-(D): regularity, weight aleph1, (r1)-(r4) and CH are used. So a regular family is enough.

**1.3 (A) in cells 1 and 5 (PROVED HERE from Shapirovskii's theorem, which Check 16, section 1, proves).** A compact regular family without left-separated sequence is a compact Hausdorff HS space (different points are different sets), countably tight, so it has a countable pi-base. For cl U_j contained in U_i the members V of it with cl V contained in U_i or V disjoint from U_j are dense. A filter meeting these aleph1 sets, closed under shrinking closures, has exactly one point z in all cl V. So z is a G_delta, has countable character by compactness, and a countable c in z determines it. This is the clause in Lean. cov(M) > aleph1 passes to the plain rows.

**1.4 One poset for all rows.** *In 6.3 the class may be enlarged as proposed (PROVED HERE):* a finite product of U-compact and sequentially compact spaces is countably compact (subsequence for the second kind, then U-limit along it). Steps 3 and 4 use only cluster points of sequences in such products. (q3) holds in a countably compact Z when b > aleph1: if the intersection of decreasing cl D_(k,i) is in O, some cl D_(k,i) is. h keeps the kind of a space.
*But (q1) is needed too*, for countable pi-character of L and of the A^i_z. For Z in `IsLeavingFamily` nothing gives a compactification which is HS. In the application Z is part of the compact HS space Y, but (B) forgets Y. *Repair:* replace (B) by
 (B') "Let X be a compact regular family in which each sequence has a convergent subsequence, and J a set of indices such that no countable part of J covers the set of points of X covered by J. Then X has a left-separated sequence."
Then (q1) holds, and the clause `points` can be dropped for 6.3, which does not use (r3) or (r4). In 1.2 a sequence in Z then converges in X, to a point of Z or outside; in the second case it leaves cl U_j for j in J'. K follows from (A) and (B') by the same Lean proof with less to verify. (With 7.4 in place of 6.3 for (B') one needs (r3), which comes from (A).)
*Order at a stage:* P(X), P(I), then P(Z) for the maximal safe family of V1 = V[G_a][H]. A noncompact E_a stays relevant after P(I), since no countable sets are added and U_a remains an ultrafilter. So one use of P(Z) serves both (A) and (B').
*State of 6.3:* the plan waits for its confirmation. Check 16 has confirmed 6.3 and 6.4 after small repairs. I read steps 1-6 again and found no further error.
*Recommendation:* if 2B and 6B are wanted at all, build only 6.3 with (B'). 7.4 first is right only if cells 1 and 5 are to be finished early.

## 2. menger-alpha-8

**2.1 Lemma N: CORRECT.** C_f is a countable union of closed subsets of P(omega) x V, which is Menger (compact times Menger). K_f is a projection, and a in K_f is infinite as v is. For a infinite and n -> min(a minus (n+1)) below f_i on v in U, a meets (n, f_i(n)] for all n in v. So b(U) Menger sets cover the set of all infinite sets, which is not Menger. (U is not principal, as V consists of infinite sets.) The method is that of READ arXiv math/0510680, Theorem 4 and Lemma 5.

**2.2 Theorem R: CORRECT.** add = d, b <= u < d and add = max{b, g} give g = d > u. Cited facts:
 * Mp implies add(Menger) = d: READ, arXiv 1903.03170, Theorem 2.14 (statement; proof through 2.12 and 2.15 seen).
 * b <= add(Menger) <= cf(d), g <= add(Menger): READ, math/0510680, introduction and Corollary 7. (Spaces there are zero-dimensional; the sets used here are.)
 * cf of the ultrapower >= g: READ, math/9611210, Theorem 3.
 * NCF iff u < b(U) for all U: READ in arXiv 2503.18615, section 6, as a quotation.
 * r < d implies r = u (Aubrey); g <= b^+ (Shelah); u < g implies g = d = c, and the Filter Dichotomy (Blass, Laflamme): MEMORY; I know them as stated.
 *Consequences:* if u < g, then b <= u < g <= b^+ gives b = u, so c >= aleph3 in group B. With R and not Hu, u = b = aleph1 contradicts cov(M) <= r = u. The rows are counted correctly (31 + 18 = 49).
 *"Settles" is right for the Lean statements:* `FilterDichotomyConsistentWithContinuumAtLeastAlephThree` asks for one universe, and `AddMengerEqualsMaxBAndGroupwiseDensity` holds under CH, so a universe where it fails makes it independent. The definition of groupwise dense families there is the usual one.

**2.3 To add in 4.3, Attempt 1.** "U lies in some V_f iff U and W are nearly coherent" is false for general W: for a Q-point U = W and any f some a in U has all gaps longer than f. It is true here because W has a base of fewer than d sets: then the functions n -> next element of B after n, B in the base, are bounded modulo W, as b(W) = d. (After a finite-to-one map for U different from W.) The use made of it, that U lies in no V_f when b(U) < d, needs only the other direction, which is standard.

**2.4 Catalogue.** The status note of TBE-OP-0575 says that add >= min{b, g} is proved. Known is add >= max{b, g} (2.2), as its note on axioms says. For the owner or coordinator to change; I changed nothing.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
