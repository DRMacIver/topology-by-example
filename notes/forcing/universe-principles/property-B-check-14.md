# Referee report on property-B-8.md: sections 1 to 3 and 4.1

23 December 2026 (UTC). Reader independent of the author. [5], [6] = `property-B-5.md`, `-6.md`; [D] = Dow, arXiv 2012.02758. Nothing was compiled.

## 0. Errors first
1. **4.1 (specialising posets) has a gap.** SC\*(A) speaks of *all* uncountable branches of the final model. The proof treats branches of the ground model only. A sigma-centred poset adds no new branch through an old tree; P_T is not sigma-centred, so this needs a proof. Repair in section 4. No value depends on it.
2. **3.2 and 3.3 use the same fact silently** (there it is easy: property K). One sentence is missing; section 3.
3. No error in 1.1, 1.2, 2.1, 2.2, 3.3, 3.4. The four values stand.

| Item | Verdict |
|---|---|
| 1.1 LS+ excludes uncountable Q-sets | CORRECT |
| 1.2 aleph1 Cohen or random reals exclude them | CORRECT |
| 1.3 values after a last step | CORRECT; that exactly eight rows of the list are reached was not compared with the list again |
| 2.1 cell 6B T, power and plain | CORRECT, relative to Judah-Shelah-Woodin, whose theorem I have now read |
| 2.2 cell 11P S, power | CORRECT, relative to Hirschorn (statement read, proof not) |
| 3.2 Cohen, permutation posets, R(Y), limits | CORRECT (add section 3, first item) |
| 3.3 narrow posets | CORRECT (same addition) |
| 3.4 cell 7 Q T: not A, not B, not K | CORRECT, relative to [5] 5.3 and [D] |
| 4.1 specialising posets | CORRECT AFTER REPAIR |
| 2.3 to 2.5, 4.2, 4.2', 4.3, 5 | outlines or obstacles by their own label; not judged |

## 1. Section 1
*Conflicts with known theorems.* 1.1 would be refuted by a model of LS+ with an uncountable Q-set. LS gives s = aleph1 only, and Q-sets with s = aleph1 exist, so the two are not in conflict by cardinals; in every model for which LS+ was proved, 1.2 or CH or c < 2^aleph1 excludes Q-sets anyway.
*1.1.* F and x_u compute c_{t_u} as a function; replace the set by its complement if it is finite. It lies in L[F,x_u], so c_{t_u} would split itself. Used: E additive and countable, the t_u different. Correct.
*1.2.* Pass to a subset of size aleph1. For i_u outside the supports of F and x_u the statement "x_u in F" is decided without the coordinate i_u. For the measure algebra use the product decomposition. Correct for any number >= aleph1 of reals.
*1.3.* Random reals, aleph2 or more: non(N) = aleph1, so s, cov(M) <= aleph1; cov(N) >= aleph2, so non(M) >= aleph2; bounded by ground functions, so "b = aleph1" and "d = aleph1" keep their truth value; property K keeps Souslin trees. Correct. For LS+ take the injection j on nodes with j(t) outside the support of t.

## 2. The published theorems
**Judah, Shelah, Woodin, Ann. Pure Appl. Logic 50 (1990) 255-269: read** (section 3 and the introduction; paper 339 of Shelah's archive, scanned text).
* *Theorem 3.9, in own words.* V is any model of ZFC. Suppose Q is such that each Q-name of an omega1-sequence of reals is a name for some P with P * Laver a factor of Q, and that the rest of Q has the Laver property over that model. Then Q followed by a measure algebra forces Borel's conjecture.
* The measure algebra is that of a product {0,1}^k, k arbitrary; the introduction says that the continuum can be made any cardinal of uncountable cofinality in this way. The paper notes that the countable support iteration of omega2 Laver reals is such a Q.
* *Application.* The library's model for the power row is exactly this iteration over a model of CH with 2^aleph1 large and a Souslin tree (`LargePower/Models.lean`, `exists_ctm_laver_large_power`); the plain row is the same over GCH (`exists_ctm_laver_souslinPair`). No further step follows the iteration there. The factor condition holds by the aleph2-chain condition (CH in the ground). So the hypothesis is met, with k = aleph2.
* *A warning.* The variants in `JointProfiles` may have a last step with a Souslin tree or a collapse (`LastStep`). The first adds omega1-sequences of reals, so 3.9 does not apply as it stands. Use the two models named above.
* *What I checked of their proof.* 3.5 to 3.9 make sense and give the theorem from 3.4. (3.8 is printed with "Laver condition"; the proof uses the Laver property.) In 3.4 I followed the outline; the formulas of the scan are partly illegible, so that step rests on the paper.
* *The preprint* 2609.28669, section 2, quotes it correctly.

**Hirschorn, Israel J. Math. 157 (2007) 123-153: not public as far as I found.** The abstract says: it is consistent with CH that Souslin's hypothesis holds in every forcing extension by a measure algebra. The author's own summary in arXiv math/0604085, section 1.2 (read), says that under his principle (\*) *every* measurable algebra, separable or not, keeps Souslin's hypothesis, and that (\*) is consistent with CH.
* *The size of k does not matter.* A Souslin tree after k random reals has a name with aleph1 coordinates, and is Souslin already after these. So the case of aleph1 random reals gives all k, beth_{omega1} included.

*2.1, values.* BC gives b > aleph1 and cov(M) = aleph1, both true here; no conflict. c = aleph2, k^omega = k >= c, 2^aleph1 is not changed. Correct.
*2.2, values.* beth_{omega1} is a strong limit of cofinality omega1, so k^omega = k and 2^aleph1 >= k^aleph1 > k = c. d = aleph1 from CH. Pa from `randomPoset_closedPartitionIn` (statement read: any k containing omega, ground CH). Correct.

## 3. The covering property and cell 7 Q T
* *No new branches (to be added to 3.2 and 3.3).* Let Gamma be a tree of a stage V'. If a later iterand has property K, it adds no uncountable branch x with all x|g in Gamma: uncountably many conditions p_g decide x|g; a linked uncountable subfamily defines x in V'. At a limit of cofinality omega uncountably many p_g lie in one stage; at cofinality omega1 the p_g have disjoint supports above the root and are compatible, so x is in V[G_n]. New branches therefore occur only at limits of E, through new nodes.
* *3.2.* Cohen, permutations: one condition for stationarily many g. R(Y): apply the ground property to r(g) together with the points of the side condition; agreement up to i keeps the basic sets already chosen; those points lie in A. Limits, x old: as in [6]. *Limits, x new:* I read [D], Lemma 30, again. Each xi in L gets its least index j(xi) with xi in hat a_{e(j)}; j(xi) is not in dom psi since F = {e(j) : j in dom psi}. There are finitely many j(xi), and infinitely many values are free in the prescribed block, so psi has an injective extension serving all of L. The indices are decided by a condition below alpha_g, which is free there. One g serves all of L. Correct.
* *3.3.* "Width at most k" is closed in 2^omega, also when levels are infinite. The sets T_{i,L} are nonempty (uncountably many points in a compact metric space) and directed: T_{max i, union L} is contained in both. So Y\* exists. q = (s, Y\* u Y_d) is legal (narrow sets are closed under finite unions, LEAN `IsNarrow.union`) and has the stem s, so it extends p_d. For (s',Y') <= q the condition "Y misses the finitely many new terms" is open and holds at Y\*. So uncountably many g with the demands qualify, and (s', Y' u Y_g) extends p_g. d is chosen before Y\* and does not change. Correct. The poset uses narrow sets of the current stage; this plays no part, as only finite objects i, L are passed on and r has values in A^m, A in V.
* *3.4.* The iterands are as in `RandomTreeIteration/QSet.lean` (read): Cohen reals first, then posets of size aleph1 with a colouring or narrow posets, and without tree posets all are sigma-centred. Permutation posets are countable, R(Y) are the posets for the Q-set. So b = s = aleph1, cov(M), non(M) > aleph1, c = 2^aleph1 = aleph2, a Q-set and a Souslin tree. [5] 5.3 asks for conditions with decided stems whose union is a lower bound: (s,Y), (s,Y') have (s, Y u Y'). Its referee report is `property-B-check-7.md`.
  The space is HS, T5, without convergent sequences. So it is countably tight and not sequential (not A), not sequentially compact (not B), and not first countable, hence not perfectly normal (not K).
* *Consistency.* non(M) > aleph1 refutes fan guessing and a Q-set refutes LS+; neither is used.

## 4. The repair of 4.1
**Lemma (PROVED HERE).** Let T be an Aronszajn tree in V' and Gamma in V' a tree of 0-1 sequences. P_T adds no uncountable branch of Gamma.
*Proof.* Suppose x is forced by p to be a new one. P_T x P_T is the specialising poset of two disjoint copies of T, which is again an Aronszajn tree; so it is ccc. For each h < omega1 choose, as x is new, a sequence s_h in V' of length at least h and p_h^0, p_h^1 <= p forcing s_h^0 and s_h^1 to be initial segments of x. Choose an uncountable set H such that for h < h' in H the length of s_h is less than h'. By ccc there are h < h' in H with (p_h^0, p_h^1), (p_h'^0, p_h'^1) compatible.
Compatibility of the first coordinates says that s_h^0 and s_h'^0 are comparable, so s_h' has the value 0 at the length of s_h; the second coordinates give the value 1. Contradiction. QED
At limits the argument of section 3 needs only that no single step adds a branch, so it covers iterations with P_T too.

*The rest of 4.1.* S_h is a stationary set because S minus (h+1) is the union of countably many sets (traces at h). d_h > h, so uncountably many d_h occur. In V[G] all but countably many h0 with p_{d_h0} in G give condensation points, and p_{d_h0} in G puts d_h0 into S. Given q' <= q, a condition below q' finds h above the heights of q' itself with p_{d_h} in G; so q' and p_{d_h} are compatible.
A node of q' below t_g^j is below w_h^j, hence below t_{d_h}^j; so its colour differs from c_j. The common root agrees. Hence q' u p_g is a condition for each g in S_h. The property for S_h with F_h = F gives the uncountably many g. Correct.

## 5. values-B.yaml
Marked `checked: true`: `narrow-7-Q-T`, `random-over-laver-power`, `random-over-laver`, `random-over-hirschorn-power`. All stay relative to the sources named there.

## 6. Not checked
The proof of [5] 5.3 (reported on elsewhere), the proof of Hirschorn's theorem, Fact 3.4 of the 1990 paper line by line, the Lean proofs, the outlines 2.3 to 2.5, 4.2 to 4.3. No claim of novelty is made. No memory note was used.

Time: from 03:47:42 to about 03:58 UTC (`date`), including part of the reading for `axioms-check-18.md`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
