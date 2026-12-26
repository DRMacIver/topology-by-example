# Check of joint-values-2.md (second reader)

Read: `joint-values-2.md` and `values-joint-2.yaml` in full, and the places they cite (MA 2.10-3.4 and `menger-alpha-3.md` Theorem A; `al-6B-check.md`; PV 1.1-1.3 with `property-V-check.md`; `compact-convergence.md` 3.3, 3.4; B6 section 9 with `property-B-check-16.md`; AP with `property-A-check-2.md`; `perfect-normality-3.md` section 4; WD 6.4 with `perfect-normality-check-16.md`; R8 3-4 with `axioms-check-10.md`; `axioms-12.md` with `axioms-check-23.md`; `property-B-proof-side-9.md` 1-2).
Lean statements were read where named; nothing was compiled. Results already marked as checked were used and not proved again; so were the published theorems (the pic theorem, Moore 5.2), which I did not open. Section 6 of the manuscript was not refereed.

## 1. Errors and corrections first
No claimed value is false. All eleven entries and the rule stand.

* **C1 (3.5, source of Z).** The citation of Judah, Shelah, Woodin can be replaced by the Lean theorem; text in section 6. The words "relative to Judah, Shelah, Woodin" in 0.3, in 3.5 and in the source of `joint-random-over-laver` should then go.
* **C2 (1.1, wording).** "Each factor still treats the objects of V_a" should say what this means in each case: *the object is on the factor's list in V1, or it already has the free sequence (or discrete set) wanted.* The proof shows exactly this.
* **C3 (section 1, simplification).** K_a need not be one iterand. Use its factors at successive stages a, a+1, ..., and the real-adding iterand after them. Then no statement about the pic of a composition is needed. In MG and MB the stage beta of the Miller real is then a plus a finite number; nothing else changes.
* **C4 (3.2, wording).** The ground need not be L. What is used is c(V0) = b = aleph2 and 2^aleph2 = aleph3 in V0; GCH in the ground gives this. It matters because the Lean model behind model 4 starts from a model of GCH with a Souslin tree.
* **C5 (tables).** The comment "No second reader yet, so checked: false throughout" at the head of `values-joint-2.yaml` is out of date. I left it, as only the flags were to be changed. The copy in `notes/forcing/universe-principles/` was not touched and still has `checked: false`; the same holds for `values-joint-1.yaml` there.

| Claim | Verdict |
|---|---|
| Lemma 1.1 | CORRECT (C2, C3 are wording) |
| Model 1, power and plain | CORRECT |
| Model 2, power and plain | CORRECT |
| Rule MR, Me => PT; Mp and c = aleph2 refute Tr | CORRECT |
| 4.1, S* has (H); the four entries of section 4 | CORRECT |
| Model 3, both entries | CORRECT |
| Model 4 | CORRECT AFTER REPAIR (C1: only the source of Z changes) |

Relative to: the pic theorem (models 1, 2, 5); the earlier checks of the posets; Moore's Theorem 5.2 for ~N in models 3 and 4 and ~K in `joint-random-tr-noTree` (~K follows from ~O in the T rows).

## 2. Lemma 1.1
Let V1 be V_a after some of the factors. Each factor is proper and adds no reals, so V1 has no new countable sets of elements of V_a; omega1 and CH remain, and 2^aleph1 is still aleph3.
* *Far relations.* Q * P comes first, so nothing precedes it. A free sequence of pairs is a sequence of length omega1 of reals with the finite intersection property; it stays one as long as omega1 is kept.
* *Compacta.* A relation R of V_a is a set of pairs of reals, and V1 has the same reals. So K_R and X_R are computed from the same data. T_a, defined in V1, lists **all** compacta of V1 of weight at most aleph1, not only those of V_a. If K_R is still countably tight and is not X_R, it is on the list; if it is not countably tight, there is nothing to do.
* *Spaces.* A noncompact countably compact space is not Lindelof. So X_a has an open cover without a countable subcover, and a countable subfamily in V1 is old; so X_a is not compact in V1. First countable, regular, countably compact and of size aleph1: as in the text. An uncountable free sequence in V1 is an uncountable discrete set, witnessed by basic open sets, and it would stay one in the last model. This is the contradiction wanted. Otherwise X_a is relevant in V1.
* *The factors P(Z), P(I), P(Z') of model 2.* U_a is still an ultrafilter in V1. "E_a is relevant" is proved in WD 6.4 for any V1 with the same countable sets. A P-ideal of countable sets is still one. If E_a became compact, this is what 6.4 wants.
* *What could have failed.* A factor could make new objects that a previous factor should have treated. This is harmless: the reflection argument only needs the traces of the final object on V_a.

## 3. Models 1 and 2
**Model 1.**
* *MR.* The ultrafilter stays a P-point base through Miller forcing, trivially through posets without new reals, and through limits. This gives b = cov(M) = aleph1 (LEAN rules).
* *MG.* V_(a+1) has the reals of V_a, so the traces D_xi n V_a satisfy the hypothesis of MG there, and the Miller real of stage a+1 is almost inside a member of each.
* *MB.* W = V_(a+1) in Theorem A. For x in W, x is in V_a and F(x) is contained in V_a. The Miller real is generic over W; the name for the slalom S is a Miller name in W, since the Laver property is applied to the tail over W[m]. The fusion takes place in W. The tail from a+2 has the Laver property. Nothing else about stage a is used.
* *SH.* All iterands have (H). The passage to SH needs H n V_a in V_a for a club of a of cofinality omega1; E5 of `al-6B-check.md` gives it from CH at the stages and the aleph2-chain condition. The tail from a starts with K_a, which has (H).
* *The other values* follow by the rules, or by the preservation of cardinals for all totally proper posets.
* *V in the plain row.* (E) for the posets without new reals does not use their size. The genericity argument of `compact-convergence.md` 3.4 needs only that supports are bounded. The code of the collapse of N_i is a real even when the iterands have size aleph3. 2^{<c} = c is used in 3.4 only to find x and the y_i, and in PV 1.3.1 these are found after the collapse. So V holds in W[C].
* *FP, A, N, MR, MG, MB, SH after the collapse:* the hypotheses of the cited statements are c = aleph2 and the property in W (for FP also E). For N the space decided along the descending sequence lies in W, and steps 3 and 4 of 4.1 apply with Lemma 1.1.

**Model 2.** The proof of Borel's conjecture in `perfect-normality-check-16.md` places the set Y in V[G_b] for a Laver stage b and uses the Laver property of the tail from b+1. Factors without new reals at the limit stages do not matter. BL: the tail over V_a has the Laver property, a bound h is in some V_a, and V_a has aleph1 slaloms by CH. SH and Hu give Al. V is rightly left out.

## 4. The rule MR, Me => PT
I checked it against the Lean definitions (`MillerReaping`, `SetTheory.UltrafilterTower`).
* *Step 1.* h can be taken strictly increasing with h(n) > n and h(n) > g_F(g_F(n)) infinitely often, for each F. If [i_k,i_(k+1)) misses a member of F, then g_F(i_k) > i_(k+1). The chain h(n) < h(i_(k+1)) = i_(k+2) < g_F(i_(k+1)) <= g_F(g_F(i_k)) <= g_F(g_F(n)) is right; it needs the failure at k and at k+1, and g_F weakly increasing. f is finite-to-one, so the sets f[s] are infinite, and by the claim so are their finite intersections. For y some s is inside f^(-1)[y] or disjoint from it, by MR as stated, so f[s] is inside y or disjoint from y. So U is a nonprincipal ultrafilter with a base of size aleph1.
* *Step 2.* B_x n A_n is infinite, so g_x is defined. Y contains g_x(n) whenever g_x(n) < g(n), which happens infinitely often, and g_x(n) >= n. So the complement of Y contains no B_x mod finite and is not in U. For n >= m, A_n is contained in A_m, so Y \ A_m is contained in the union of the g(n), n < m.
* *Step 3.* Countable recursion with the P-point property. The tower satisfies the three clauses of the Lean definition.
* *Consequence.* Mp => Me and C2, Mp => MR are LEAN rules, and so is PT => ~Tr. So Mp, C2 => ~Tr. No recorded model has MR and Me with Tr or with ~PT.
* *5.2* is right: Step 2 works for a base of fewer than d sets.

## 5. Section 4: S* and the four entries
**4.1 is correct.** Points attacked:
* *The conditions stay conditions.* r extends p_n u t and t is defined on all of F_n, so r restricted to F_n is t. Only the part outside F_n is added, so the first n free intervals are the same for p_n and p_(n+1). In the union q all of them are free, so q misses infinitely many intervals.
* *Predense.* Given q' <= q and n, extend q' to all of F_n; this keeps infinitely many free intervals. The result extends p_(n+1) u t for t its part on F_n, hence the r chosen for t. So q is N-generic.
* *Hitting.* E is in N, and it is infinite because p_n u t forces A to be infinite. So B n E is infinite, and for j in B n E, j > k, elementarity gives r in N. B itself need not be in N. Each pair (A,k) is treated at some n for all t on F_n.
* *Finitely many values* on each interval are enough, so the variant of `axioms-12.md` 1.3 also has (H).
* *No conflict with MA 2.13* (thin branches refute SH). One cannot thin a condition of S* so as to avoid one value on a free interval and keep the interval free; so the hypothesis of 2.13 fails.

**4.2, 4.3.** Hechler forcing: I went through the rank argument of MA 2.12 (iv) again; it is right. Cohen forcing and R are clear. So (H) for the iteration, SH by E5, b = aleph2, and Al by the LEAN rule. Tr and the exact values are those of the recorded entries for the same iteration. The collapse keeps Tr (Proposition C) and SH (MA 2.14 (b')).

## 6. Models 3 and 4
**Model 3.** V0 has c = aleph2 and 2^aleph2 = aleph3, so PV 1.1 applies with kappa = aleph3. L in the S row: 9.2 puts no bound on the measure algebra, and Martin's axiom is applied only in V0, to a ccc poset with aleph1 dense sets. In the T row ~L by ~O. NE and NU: aleph1 of the random reals are not null, and fewer than aleph3 null sets lie in an intermediate model. LS: `randomPoset_supportedSplittingIn` (LEAN) is stated for each kappa with c <= kappa in the extension and an injection of kappa x omega into kappa, so it covers aleph3. ~A, ~B, ~Mp, ~Al by LEAN rules. Tr with V is also in `values-joint-1.yaml`; L with V is new there.

**Model 4, the repair of 3.5, to be put in place of its third sentence.**
*Let M satisfy GCH and have a Souslin tree, and let V0 be the extension of M by `laverIterPoset M`. CH in M gives `HitAvoidanceIn` in V0 (LEAN, `LaverHits.hitAvoidanceIn_laver`) and b > aleph1 in V0 (LEAN, `not_boundingNumberEqAleph1In_laver`). These are the two hypotheses of `RandomTable.borelIn_randomPoset` (LEAN, `Wip/NarrowRows/RandomBorel.lean`). That theorem holds for every kappa in V0 which contains omega, with no bound on kappa or on c. Take kappa = aleph3 of V0. So Borel's conjecture holds after aleph3 random reals.*
* *Does it apply with aleph3?* Yes. The statement has only `hκ : κ ∈ M.carrier` and `hω : ω ⊆ κ`, where its M is V0; for aleph3 these are `alephNatIn_mem 3` and `omega_subset_alephNatIn 3`. The library itself applies the theorem only with aleph2 (`exists_random_laver`), so the case aleph3 is an instance and not a named theorem.
* *State of the Lean file:* no `sorry` in it, an `.olean` newer than the source is present, and `RandomRow.lean` has `assert_standard_axioms` for the theorem. I did not build it. It is in `Wip/`.
* *The other values.* GCH in M gives c = aleph2 and 2^aleph2 = aleph3 in V0, so V by PV 1.1 with kappa = aleph3. The tree survives Laver forcing (LEAN) and random forcing (property K). E: `randomPoset_not_existsQSetIn` (LEAN, any kappa containing aleph1). Nothing is said on Tr, rightly.

## 7. The tables
Scratch copy of the values files, with `checked: true` in `values-joint-2.yaml`, loaded with the code of `tools/universe_rows.py` at the levels checked and paper.
* No contradiction with the rules in any of the eleven entries, and the new rule contradicts no recorded model.
* Each entry fixes all thirteen exact values, and each is one of the 101 rows, the row of a library model: `realised_miller_noTree(_power)`, `realised_laver_noTree(_power)`, `realised_random_martin`, `realised_random_bounding`, `realised_laver`, `realised_hechler(_noTree)(_power)`.
* The 14 implications of section 0 are refuted by the entries named there. Mp, Tr, C2 together are excluded by the rules.
* Level checked, the two versions compared on one copy of the tables (they were being edited by others meanwhile): 248 -> 249 clauses, the only new one being the rule, and 1294 -> 1305 models, the new ones being the eleven entries. The number of combinations of the 27 topological properties stays 65732, since Mp with Tr is excluded only when c = aleph2. Level paper is unchanged.

In `values-joint-2.yaml` I set `checked: true` for the rule and the eleven entries. Nothing else was changed.

Times (`date`, UTC, 23 December 2026): first tool runs 05:25:36 to 05:27:42, one more after 05:28:56; the reading before them was not timed.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
