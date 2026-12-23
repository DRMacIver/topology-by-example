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

**1.4 One poset for all rows.** *In 6.3 the class may be enlarged as proposed (PROVED HERE):* a finite product of U-compact and sequentially compact spaces is countably compact (subsequence for the second kind, then U-limit along it). Steps 3 and 4 use only cluster points of sequences in such products. [This sentence is corrected in section 4.] (q3) holds in a countably compact Z when b > aleph1: if the intersection of decreasing cl D_(k,i) is in O, some cl D_(k,i) is. h keeps the kind of a space.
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

## 4. k-lean-plan 7: (q3') in place of (q3), and the one-step lemma (added later)

Started 04:31:07 UTC, written 04:32:33 UTC (`date`). READ: k-lean-plan 7; WDM 6.2-6.4; Check 16, sections 3, 4; Lean: `CountableTightness2/Spaces`, `Dense` (`exists_bound` with its proof; `exists_bound_model`, statement), parts of `Poset`, `Points`. No build.

**4.0 Correction of 1.4.** The remark there, "(q3) holds in a countably compact Z when b > aleph1", is not a proof, and the objection of the plan is right. At the stage CH holds, so r has to be reflected from W. For Z_B the closures are smaller than in Z or X, and B is added at the stage, so "the intersection of cl_{Z_B} D_(k,i) is contained in O" says nothing in M_a.

| claim | verdict |
|---|---|
| (q3') reflects, for E_a and for Z_B | CORRECT (4.1) |
| (q3') suffices in 6.3, step 3 | CORRECT AFTER REPAIR: O' must be chosen before the first pigeonhole, and countable dense sets are needed (4.2) |
| (q3') suffices in step 4 | CORRECT (4.3) |
| one-step lemma without CH and countable families | CORRECT; it is `exists_bound` (4.4) |
| promises with several boxes for one z; z must be kept | CORRECT (4.4) |
| `Spaces` in Lean is enough for the later steps | NO: regularity is missing (4.5) |

**4.1 Reflection (PROVED HERE).** Let D_(k,i) be countable subsets of Z_a (or E_a), decreasing in i, the sequence in V1. No countable sets are added between V[G_a] and V1, so the sequence is in M_a. In W let g_O(k) be the least i with D_(k,i) contained in O, and 0 if there is none. These are aleph1 functions, defined from the sequence and the base. As b > aleph1, one r dominates all of them; by elementarity there is such an r in M_a, so in V[G_a]. If D_(k,i) is contained in O for some i, then D_(k,r(k)) is, as the sets decrease. No closure occurs, so the statement is the same in each subspace which contains the points: in E_a, in Z_a, and in Z_B for *every* B, also one added by P(I) at the stage. A larger r serves as well.

**4.2 Step 3 (PROVED HERE).** Two points must be put in the right order.
 * *O' first.* The closed set R_k = cl Q_k cap A_(z_k) lies in O_z, but this gives no basic O' with R_k inside O' and cl O' inside O_z. So, for the point x in L and each of the uncountably many z with x in O_z, choose *at once* a basic box O'_z with x in O'_z and cl O'_z inside O_z. Run the first two pigeonholes of Check 16, section 4, (3) and (5), with O'_z: some member of the pi-base of L at x is inside O'_z for uncountably many z; the cluster points of the products of the R_k are in O'_z; so for one j and uncountably many z, R_k^i is inside O'_z(i) for all remaining k >= j. The O'_z are used in V1 only and need not be in N_0 or N_1; the promise is not changed.
 * *Countable sets.* Let b_j increase to z_k and F_(k,j) = cl Q_k cap A_(b_j). These closed sets are not countable. They are separable by (q1). Let E_(k,j) be countable and dense in F_(k,j), and D_(k,j) the union of the E_(k,l), l >= j. Then D_(k,j) decreases in j and is dense in F_(k,j).
 * *End.* The intersection over j of the F_(k,j) is R_k, inside O'_z(i). By countable compactness of the space some F_(k,j) is inside O'_z(i), so D_(k,j) is. By (q3') D_(k,r(k)) is inside O'_z(i) for almost all k, so F_(k,r(k)) is inside cl O'_z(i), which is inside O_z(i). The third pigeonhole on z gives one bound. QED
 The number of pigeonholes, and the return by the inverse of h, are unchanged.

**4.3 Step 4 (PROVED HERE).** Let V be basic at the cluster point x with cl V not in F. Choose R_k inside V, which holds for infinitely many k. As in 4.2 the sets F_(k,r(k)) are inside cl V for almost all k. So all later points are in cl V, which is enough. A second, smaller V is not needed.
 *Other uses.* Check 16 uses (q3) in steps 3 and 4 only. For Z_B the rest of "relevant" is: (q1), as Z_B is a subspace of the compact X of (B'), which may be assumed HS; countable compactness and not compact, by 1.2. Cluster points in mixed finite products: as the plan says, applied to the sequence restricted to the infinite set K in use.

**4.4 One-step lemma (CORRECT).** Let f be the set of the (z,b), b a box on u meeting A_z, for which no q <= p in D has its new points in b and in A_y. If f is unbounded, it is a promise on u. The condition p with f and the heights (i,y), i in u, is an extension of p, as no point is added. An extension q of it in D keeps an unbounded part of f, so at least one (z,b) with the new points of q in b, and in A_y by the heights. New points over the larger condition are new points over p. Contradiction. CH was needed in 6.3 only to list sets of new points; no list is used here. Safeness is not used either. The Lean proof is this one. In step 5 it is applied with z = z_k above the bound and b in N_0 (`exists_bound_model`).
 *Several boxes for one z* do no harm. Ban is the set of tuples which lie in boxes (z,b) of f for a bounded set of z only; choosing one box for each z gives a smaller promise with a larger ban. So "safe" has the same meaning for both kinds of promises, and one index is safe as before.
 *z must be kept:* in step 7 (iii) one needs for uncountably many z a pair (z,b) in f whose restriction to v contains all chosen points, and that b(Z) meets A_z of Z. As the closure in question contains A_z for large z, b(Z) contains one of the countably many points; one point serves uncountably many z. This works with (z,b restricted to v), since for each such pair some b in f extends it.

**4.5 For Lean.** `Spaces` has a T1 base (`cover`, `inter`, `separate`) and closed A, but no field for regularity. 4.2 needs it for O'_z and for Q_k. Add: *for x in U_g there is g' with x in U_g' and each y outside U_g has a basic neighbourhood disjoint from U_g'* (as in `IsRegularFamily.regular`). The lemmas proved so far do not need it and stay valid. (q3') can be stated with countable sets of points and numbers of basic sets, as the plan proposes; (q1) enters through separability and countable pi-character.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
