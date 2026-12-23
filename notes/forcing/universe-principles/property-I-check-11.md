# Property I, check 11: `property-I-10.md`, Theorems 42, 44, 46, 47, Corollary 45, Proposition 48

Second reader, 23 December 2026. Nothing was compiled. READ: property-I-10.md in full; property-I-6.md, F1; Dow and Shelah, *An Efimov space from Martin's Axiom*, sections 2, 3 and the start of 4 (for Proposition 48). The facts on Mathias forcing are standard and were not looked up. Lemma 43 was checked because 44 and 45 use it. Sections 2 and 3 (mixed chains, (R2), (R3)) are attempts and get no verdict.

## 0. Errors first
**No statement is false and no proof has a gap that matters.** To add or to say more carefully:
1. **42, 45, the coding for Fodor.** Fix in W a bijection of all old pairs (D,s) with omega2. For a in a club, of cofinality omega1, the pairs in V_a are those with number < a. This uses that a real or a countable subset of a in V_a is already in some V_b, b < a (cofinality omega1, proper countable supports). The text says so in half a sentence.
2. **44, the threads must be sequences of distinct points,** as the class C contains only such s. They can be: each H^d_n has at least aleph2 points, so choose the t^d_n different for different n.
3. **45, E is in W and not in V_a.** So "avoid E" must be done through a family in V_a: aleph3 pairwise disjoint injective sequences lie in V_a, and E, of size at most aleph2, meets at most aleph2 of them. aleph3 is preserved, by the aleph2-chain condition.
4. **47, the enlargement.** Two steps of pressing down: first b(a) = sup D_a + 1 < a is constant, = b, on a stationary set; then D_a is replaced by a member of the fixed family for b, of size aleph1. The larger set is still inside a, and a larger D_a keeps the property needed.
5. **48, "maximal by definition"** needs the definition: t is maximal iff S(B_t) minus {u_t} is sequentially compact, which is the case iff no infinite sequence of points of S(B_t) converges to u_t (their 2.6 and 3.1). With this the argument is right.
6. **(R1) says too much.** Theorem 44 and Corollary 45 are proved for X in RO form (clopen algebra between Clop(2^{omega1}) and RO(2^{omega1})) over a base of weight aleph1. So (R1) excludes single-point doubling in this form only. Theorem 42 has no such restriction.

| Item | Verdict |
|---|---|
| Theorem 42 | CORRECT |
| Lemma 43 | CORRECT |
| Theorem 44 | CORRECT (add 2) |
| Corollary 45 | CORRECT (add 3) |
| Theorem 46 | CORRECT |
| Theorem 47 | CORRECT (add 4) |
| Proposition 48, and its form for 2^{omega1} | CORRECT (add 5) |
| (R1) | CORRECT AFTER REPAIR (6) |

**No row is settled,** and the text does not claim one: 42, 45 and 47 show that certain constructions of counterexamples fail, not that I holds. No values were entered.

## 1. Theorem 42
*p_a|D is old.* p_a(x) = 1 iff {n : a_n(x) = 1} is in U_a. For countable D in V_a the function x -> p_a(x) on D is decided by countably many questions on U_a, and the forcing which adds U_a is sigma-closed. So p_a|D is in V_a, although p_a is not. The sequence (a_n|a) is in V_a for a in a club of cofinality omega1. CORRECT.
*The first doubled step.* X has no convergent sequence, so (a_n : n in m_a) has two cluster points; both extend p_a. Unique lifts pass through limits, so g(a) exists and p'' is well defined.
*Reduction to a countable part of a.* Z_g, a closed G_delta of a compactum, is an intersection of countably many clopen sets of X^g; C = the union of their supports. For b in C, b >= a, the closed set of the z in X^{b+1} with z(b) different from p''(b) has a closed image in X^a, which misses p_a, as the lift is unique up to X^g. This gives the finite s_b. So z|D' = p_a|D' gives z|C = p''|C and z in Z_g. CORRECT.
*The cover.* D' is in W, not in V_a. The tail is proper, so D' is inside some countable D_a in V_a, D_a inside a. Then p_a|D_a is old by the first point, and it extends p_a|D'. **This order (first cover, then restrict) is the right one; p_a|D' itself need not be old.** CORRECT.
*Fodor.* See 0.1. The set of a in question is stationary in W, inside the points of cofinality omega1. The constant value (D,s) satisfies: for every a in S', every z in X^{g(a)} with z|D = s is in Z_{g(a)}. CORRECT.
*Independence.* Start with p_{a_1}, a point of X^{a_1} with p_{a_1}|D = s. At g(a_i) the current point extends s, so both values are possible; projections of X are onto, so it extends to X^{g(a_{i+1})}. This gives a point of X for each finite pattern. aleph2 = c independent clopen sets give a map onto 2^c, which contains beta N; a countable set of preimages of the points of N has beta N as its closure. CORRECT.
*Where could it prove too much?* The Dow-Shelah space of W is not covered, since its Z_g are points which are not G_delta. No conflict.

## 2. Lemma 43, Theorem 44, Corollary 45
**43.** Regular open sets of 2^{omega1} have countable supports. The base sets U^n_x, x < d, n < omega, are countably many, so one i_d outside all supports serves all n. Finite intersections are nonempty open and do not depend on i_d. H^d_n is a nonempty closed G_delta set of X^a. A G_delta point of H^d_n would be one of X^a, against F1; so all its points have uncountable character in it, and the theorem of Cech and Pospisil gives 2^{aleph1} points. All this takes place in V_a. Convergence: for d > x the points t^d_n lie in U^n_x. CORRECT.

**44, minimality of g.** For fixed a (and m_a) the class C is a set of W, so a least g(s) exists. The step at which convergence stops is a successor step, as convergence passes to limits.
- E_{g+1} has at most aleph1 points (one for each step in [a,g]). For each d at most aleph1 of the aleph2 disjoint candidates are spoiled, so t^d exists; the choice d -> t^d is made in W, and only the single t^d must be in V_a. This is what the proof uses.
- *If t^d stopped at g' < g:* its range misses E_{g+1}, so it misses E_{g'+1}; hence t^d is in C with a smaller value. CORRECT. **The minimality is used only here, and in the right direction.** t^d may stop converging at g itself; this is not excluded and not needed.
- All lifts of the t^d_n and s_n to X^g are unique; for s_n also to X^{g+1}. So neighbourhoods of the lift of s_n in X^g are generated by those in X^a, and t^d_n -> s_n in X^g as d -> omega1.
- p^d(i_d) is the limit of t^d_n(i_d) = 1 - s_n(i_d) along m_a, so it is 1 - p(i_d). Hence p^d is in O or O', and almost all t^d_n, n in m_a, are on its side. An uncountable set of d has the same k and the same side; it is cofinal in omega1, so s_n is in cl(O) for n in m_a, n >= k. As cl(O) is inside O together with p, and s_n is not p, s_n is in O.
- So the coordinate g is constant on almost all s_n, and they converge in X^{g+1}. Contradiction. CORRECT.
The gap described in remark (c) is real: if s_n is doubled before g, its lift is not determined by X^a and the third point fails.

**45.** At most aleph2 steps, so |E| <= aleph2. With 0.3 there is an injective s in V_a which misses E. All lifts are unique at all steps. If (s_n : n in m_a) converged in all X^g, it would converge in X. So g(s) exists, and s contradicts Theorem 44. In V_a still 2^{aleph1} >= aleph3. CORRECT.

## 3. Theorems 46 and 47
**46.** U must be nonprincipal; a pseudointersection J in U of a base at p is infinite, and (a_n : n in J) converges to p. CORRECT. *Existence under p = c > aleph1:* build a sequence of length c, decreasing modulo finite sets, deciding all subsets of omega; c is regular, so aleph1 members of U lie above one member of the sequence. CORRECT.
**47.** *g(a) exists:* if no p|g, g >= a, were doubled, p would be the only point of X over p|a, so {p} would have a base of size |a| <= aleph1, against 46. Before g(a) no p|g is doubled, so p|g(a) is the only lift of p|a, and the reduction to a countable D_a inside a is as in 42. *Enlargement:* see 0.4; the family exists in ZFC, since for |b| <= aleph1 the initial segments of an enumeration in type omega1 are cofinal in the countable subsets. *Pressing down:* the nonstationary ideal on omega2 is aleph2-complete, so one of aleph1 values is taken on a stationary set. Now p is one point, so p|D_a = p|D without any further argument. *Independence* as in 42, starting with p|a_1. CORRECT. No model is involved: this is a theorem from "c = aleph2 and an aleph2-good ultrafilter exists".
*Consequences.* The one for (BT) is right: U decides a branch z, a pseudointersection J in U of the aleph1 sets, or complements, on the branch is unsplit there. That no X_Gamma refutes I then needs that X_Gamma has a point U-lim a_n of character <= aleph1, true if all its points have length <= omega1; I took this from the earlier parts.

## 4. Proposition 48
*No maximal path shorter than c.* Let t in T^sigma have length < c = p, with the convention a_n = omega minus n. u_t is a proper filter which contains the cofinite sets, generated by fewer than p sets; so it has an infinite pseudointersection D. The points x_n, n in D, of S(B_t) converge to u_t, so t is not maximal, by 0.5. By (2) of their Lemma 3.2 both sides at the next step give proper filters. Limits of proper filters are proper. The strategy is defined at all nodes of length < c, as b = c. So every node of length < omega2 has extensions of length omega2, and every point of T outside omega has length exactly omega2. CORRECT. (Under b = c alone this is not claimed, and need not hold.)
*The counting.* d(p) < omega2, as omega2 is regular. If p is in A_d and q' in P extends q|d, then q'_k and p_k agree up to d >= x_k(p) for all k, so q' is in W(p). Such q' exists by the first part. So |A_d| <= aleph1 under the assumption. There are at most aleph2 pairs to be treated; when p in A_d is listed at a step e >= d, one coordinate, q_0, leaves p_0 if it has not done so. At the end q is in P. If q were in some A_d, it would be listed, and q_0 would leave itself. But p = q satisfies d(q) <= d(q) and q|d(q) = q|d(q), so q is in A_{d(q)}. Contradiction. CORRECT. The recursion is not circular, since A_d depends on q|d only.
*The form for 2^{omega1}:* the same with omega1 steps and bad sets of size <= aleph1. CORRECT, in ZFC.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
