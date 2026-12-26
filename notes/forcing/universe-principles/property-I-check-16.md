# Property I, check 16: statements of `property-I-12.md`

Reader independent of the author, 23 December 2026, started 06:07 UTC. Refereed: Theorem 55 with Lemma 55.0, Propositions 57, 58, 59, 62, Lemmas 63, 64, Remark 67. Not refereed: Lemmas 4.1, 4.2, Example 60, Proposition 66, sections 5, 9, 11, 14, the log. Nothing compiled, no literature opened; MEMORY = from memory.
**All numbers here are those of `property-I-12.md`.** `property-I-10.md` uses 55 to 63 for other statements, so both files must be cited with the file name.

## 0. Errors first
1. **Lemma 64 is not well stated.** (a) The hypothesis "St(B) has no nontrivial convergent sequence" is used and is missing. (b) A sequence of points of St(B) is not in any V_{alpha0}, as a point is an ultrafilter on aleph2 sets. Repair below.
2. **Proposition 58, the limit clause:** "the least stage after the last zero" is undefined if the zeros are bounded but have no last element. Take the least r such that all zeros are below r.
3. **Section 6, text after Proposition 62** (a binary tree of height omega does not decide a MAD family M). The set J = {j_n}, with the j_n in different members of M, can still be almost contained in a further member M'. *Repair:* in that case choose also j'_n in B_{x|n} n M_n minus M', where M_n are different members with B_{x|n} n M_n infinite, and add these points to J. The new J is a pseudointersection and is almost contained in no member.
4. **Section 3, source.** From MEMORY the model of u = aleph1 < s is in Blass and Shelah, *There may be simple P_{aleph1}- and P_{aleph2}-points* (1987), not in *Ultrafilters with small generating sets*. To be looked up before it is cited.

| Item | Verdict |
|---|---|
| Lemma 55.0, Theorem 55 | CORRECT |
| Proposition 57 (a), (b) | CORRECT |
| Proposition 57 (c) | CORRECT, relative to Koppelberg's theorem (MEMORY) |
| Proposition 58 | CORRECT AFTER REPAIR (2) |
| Proposition 59 | CORRECT |
| Proposition 62 | CORRECT; the text after it AFTER REPAIR (3) |
| Lemma 63 | CORRECT |
| Lemma 64 | CORRECT AFTER REPAIR (1) |
| Remark 67 and the dichotomy after it | CORRECT; more general than stated |

No statement is WRONG. None settles a row.

## 1. Proposition 59
* *The common (G_n).* G_n is given by a countable set of coordinates below alpha and a closed set, so (G_n) has a code which is a real of V_alpha and a countable subset of alpha. CH in V_alpha and Fodor give one code for stationarily many alpha.
* *R_F is in V_beta:* g(alpha) < beta for alpha in F, so the cells C_e and the G_n are read off from X^beta, which is in V_beta.
* *The step.* The z_n are in V_beta, beta = alpha_{j+1}, and z_n is in G_n for all n, so Proposition 54 of `property-I-10.md` (read in check 13) applies: their limit y along m_beta is in Z_{g(beta)}. Almost all n in m_beta are in R_{F_j}, so y is in the clopen set C_e. As X^{g(beta)} = X^beta, both values at g(beta) occur over y inside C_e. For j = 0, R is omega.
* *Conclusion.* aleph2 = c independent clopen sets on X.
* *Simpler form of (I).* m_beta decides every subset of omega in V_beta. So (I) is equivalent to: m_beta n R_F is infinite.
* The hypotheses taken from Proposition 54 must be kept in every quotation: X^{g(alpha)} = X^alpha, the sequence is separated at that step, and no a_n is doubled there.

## 2. Remark 67
*Reduction to a set of old coordinates.* If Z_{g(a)} contains a G_delta set around the lift, it contains all z in X^{g(a)} with z|C = lift|C for a countable C. For b in C minus a the value at b is forced by a finite part of p|a, as the lift to X^{b+1} is unique. So a countable D_a inside a does the same.
*Fodor.* D_a is bounded in a, as cf(a) = omega1; enlarge it to a member of a cofinal family of aleph1 countable subsets of that bound. One D serves on a stationary set, and p|D is fixed. The independence proof of Theorem 42 uses only that each z in X^{g(a)} with z|D = p|D is in Z_{g(a)}. CORRECT. In the Mathias model p_a|D_a is old and CH in V_a replaces the argument with p|D.
*More general (PROVED here).* The ultrafilter is needed only to find g(a). **Let c = aleph2, X closed in 2^{omega2}, p in X. If for stationarily many a of cofinality omega1 there is a first g(a) >= a with p|g(a) in Z_{g(a)}, and Z_{g(a)} contains a G_delta set around p|g(a), then X contains beta N.**
*The dichotomy.* If no G_delta set around q lies in Z, the q_x exist and converge to q, as (W_x) is a base. They are outside Z, so they have one lift each. Uncountably many are on one side O, and their lifts converge to the O-lift of q, the only point over q with that value. CORRECT.

## 3. The others
**Theorem 55.** The traces of a base at y on D minus {y} have infinite finite intersections; fewer than p of them have a pseudointersection, which converges to y. K is compact, ccc, of pi-weight aleph1, so separable under MA(aleph1). A dense countable D stays dense without y, as y is not isolated. w(K) <= 2^{d(K)} = c. Cech and Pospisil give 2^c points. The use made of it is right: under MA neither character nor size excludes beta N.
**Proposition 57.** (a) If t is almost inside J and t' is a successor of t, then t' is almost inside J and t minus t' is infinite, so t' splits J. (b) A node is almost above t, almost disjoint from t, or almost inside one successor; so p_t is well defined and each of its neighbourhoods contains almost all q_k. (c) Two generators of A/fin are comparable or disjoint. For X_T itself: the remainder of a copy of beta N lies in X_T minus omega and contains a copy of beta N.
**Proposition 58.** From r on P is constant and T^z_d = A^P_d. A pseudointersection J has a half which is not in U^P, and the complement of this half almost contains some A^P_d. Only an almost decreasing base of length omega1 is used. The uses made of it in the text after the proof were not checked.
**Proposition 62.** The poset is sigma-closed, so z_G has length omega1. J forces S into G iff J is almost inside S, as the order is separative. If z_G is forced to be in V by some condition, a stronger one decides it.
**Lemma 63.** x|e_n has a second point above it at level e_n + 1, which extends to L by compactness. The y^n differ from x and agree with x up to e_n, so they converge to x.
**Lemma 64, repaired statement.** *In W let St(B) have no nontrivial convergent sequence, and let (a_n) be a sequence of distinct points of St(B). There is an enumeration of B such that for a club of alpha of cofinality omega1: B_alpha and (a_n|B_alpha)_n are in V_alpha, the a_n|B_alpha are distinct, (a_n|B_alpha : n in m_alpha) converges, and b_alpha splits it.*
 The proof is as written. The enumeration and the map (n,x) -> "b_x is in a_n" are objects of W of size aleph2 with values in the reals, so the reflection fact applies to them; the choice of b_alpha uses m_alpha, but the enumeration below alpha is in V_alpha. There is no circle. The gap named there (members a_n which are doubled themselves) remains.

## 4. For the record of attempts
The entry in section 4 of `property-I-check-15.md` needs no change. These may be cited: Proposition 59 (a sufficient condition for beta N in the Mathias model), Remark 67 in the form above, and Theorem 55 (under MA counting cannot exclude beta N).

No other file changed.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
