# Referee report on `joint-values-1.md`, sections 8 and 9

Reader independent of the author. Read: sections 8, 9; Dow, arXiv 2012.02758 ([D]), Lemmas 15 and 30 with proofs; `property-B-5.md` 1 to 5, `property-B-6.md` 3, `property-B-check-7.md`, `-check-11.md` 4 to 6; `compact-convergence.md` 5.5, 5.6; `axioms.md` 2.0; `property-A.md` 6, `property-A-Q.md` 0, 1 with `property-A-check-3.md`; `j-and-t.md` 2 with `j-and-t-check.md`. Work done 05:42 to 05:55 UTC, 23 December 2026. Nothing compiled.

## 0. Errors first
No step is false. Two sentences to add, both in section 9:
1. **9.3, new branch at a limit.** State what is taken from [D], Lemma 30: it is in the *proof*, not in the statement. Section 1 gives it. The condition p' must be extended first so that it decides that l is outside hat a_F.
2. **9.4, "same centred piece".** The pieces must be pieces of V, not of the stage. Section 3.

| Item | Verdict |
|---|---|
| 8.2, 8.3 | CORRECT, relative to PA 6.2, 6.3, PAQ 1.1, jt Theorem 2, each of which has a reader, and to the theorems cited there |
| 9.3 | CORRECT AFTER REPAIR (1) |
| 9.4 | CORRECT AFTER REPAIR (2), relative to [D] and B5 5.3 |

## 1. 9.3, new branch at a limit m of cofinality w1
*From the proof of [D], Lemma 30 (read).* (α_ξ) is cofinal in E∩m, m_g = sup{α_η : η<g}. For g in a stationary set, p_g forces g in S, decides the length γ_g of the part of x split at α_g and the next value of x; supp(p_g)∩m_g is below one ζ (pressing down). In V[G_ζ] the set T of the g with p_g|ζ∈G_ζ is stationary, dom(p_g)⊂m_{g'} for g<g' in T, p_g(α_g) is one injection ψ, and the first dom ψ members of the enumeration of γ_g form one sequence, with range F. On a club γ_g=g.
*What follows.* Let p'|ζ∈G_ζ and let p' force l outside hat a_F. Take g∈T with l<g and supp(p')⊂m_g; all but countably many g∈T are such. Then p' and p_g|m_g are compatible, since supp(p_g)∩m_g is below ζ. Pass to a generic filter of stage α_g which contains both. The first index j whose piece contains l is not in dom ψ, as l is outside hat a_F. Extend ψ at j so that the piece goes to the side which hat a_g needs. The result is below p' and p_g and forces l∈hat a_g. It keeps all other decisions of p_g, so p_g may also decide r(g)=u_g, if this is done before the thinning. This is what 9.3 uses.
*Bad d.* If uncountably many d∈T were bad, with q_d<=u_d compatible with only countably many u_g, thin out so that u_e is incompatible with q_d for d<e. The q_d form an uncountable antichain of (P_C)^m. In V[G_ζ] this poset is still sigma-centred: the pieces of V stay centred. So some d∈T is not bad, p_d forces that d, F are as required, and p_d may be taken below any given condition. CORRECT.

## 2. 9.3, the other cases: the NSV posets keep SC\*
* *Q(A,C',S0,S1).* A condition is a member of P(A,C'), a finite object of V. By ccc there is a club C1 of V inside C∩C', so P_C and Q are parts of P_{C1} with the same compatibility. g↦(p_g,u_g) is in the current model. If p_g is compatible with q', the union has triples of S0 and S1 only, which avoid C'; so it is in Q. As (q',q)<=(p_d,u_d), SC\* applies to q' although q' is an arbitrary extension of p_d. That there are uncountably many g gives one beyond each v. This is the reason for "compatible" in the definition. (k=1.)
* *Old trees get no new uncountable branch.* The square of a sigma-centred poset is ccc. A stage of E adds only branches of countable length.
* *Countable iterands:* one condition serves for a stationary set.
* *Limits, x old.* Cofinality w: a stationary set is not a countable union of nonstationary ones; the part S_k is in V_{n_k}. Cofinality w1: the argument of [D], Lemma 15; p_g and q' agree with G_n below n, and beyond n their supports are disjoint for all but finitely many g. Larger cofinality: S, r, x have size aleph1.

With m=0, SC\* gives the stationary covering property.

## 3. 9.4
*Repair in B5 4.3.* At a coordinate s with Q(A,C_s,S0,S1): by ccc there is a club C'_s∈V which is forced to be inside C_s. Fix in V centred pieces of P(A,C'_s). Take conditions p_u whose value at s is an actual pair (dense, by induction on the largest coordinate), and thin out so that on the root the values lie in the same piece. Then the unions are conditions: their triples are in S0, S1 and avoid C_s, as forced by r0|s.
r0 = p_u∪p_v is the greatest lower bound: a condition below p_u and p_v contains both values at s. So if p_u, p_v are in G, r0 is in G, and the claim in 4.3 finds s∈G|e(y_u) below r0|e(y_u) as before. The coordinates in E are equal on the root, so r0 is still ψ_l there. Property K, used in B5 section 2, holds. CORRECT.
*B5 5.3* asks for sigma-centred iterands with finite supports, permutation posets at a cofinal set of limit stages, and the covering property at all stages. All hold, so X is HS, T5 and without nontrivial convergent sequences. ~A, ~B, ~K follow as written.
*~J.* NM needs every (C,S0,S1) and every family of aleph1 dense sets at some stage: aleph2-many tasks of size aleph1, ccc. cc 5.5.
*The row.* A permutation poset is a countable set of finite injections, case (ii) of cc 5.6; so the first aleph1 Cohen reals stay nonmeagre. TT and ~V: the ground has t=c=aleph2 and the iteration is ccc of size aleph2 (`compact-convergence-2.md` 1.2, 1.3); the added posets change nothing.

## 4. 8.2
* *Hypotheses of PA 6.3.* Check 3 of property A confirms the frame for 11 Q and 12 Q. The coding posets of jt Lemma 7 are of the same class, `codePoset` for a setting of the current model: proper, pic, bounding, with the slalom property. The gap property of the fixed tower persists by bounding.
* *What is lost against PAQ 1.1* is only the test for J. A does not use it: PA 6.2 needs pic, reflection to a club of S, FP (or Lemma R), and that T(X_a) acts in V_a itself. The new coding stages are outside S.
* *Uniformisation.* A task (C,h) of the last model has size aleph1, so it is in some V_a, also if a totally proper stage added it. It is treated later at a stage outside S; W serves in all later models.
* *Row.* d=aleph1 by bounding. Cell 12: the slalom property is trivial at totally proper stages, so non(M)=aleph1 and BL. Cell 11: the wide trees make non(M)=aleph2. Partitions and new Souslin trees are treated by bookkeeping. Constant h gives a Q-set.
* *8.3* is immediate: A and ~J hold together.

## 5. Values
`values-joint-1.yaml`: `uniformised-tower-12-noTree-A`, `uniformised-tower-11-noTree-A`, `nsv-qset-cohen-tree-dow-space` set to `checked: true`. Test on a scratch copy, level checked: 1357 to 1360 models, 251 clauses and 65728 combinations unchanged, no conflict; level paper unchanged. The two entries of section 12 were not read.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
