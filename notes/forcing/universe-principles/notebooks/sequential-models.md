# Notebook: B in cell 1 plain S (Lean)

Source: section 9 of `property-B-check-3.md`, Theorem 6.2(2) of `property-B-proof-side.md`. Files: `lean/TopologyByExample/Wip/SequentialModels/`.
Labels: LEAN = compiled; LIB = already in the library; PAPER = my rewriting of the proof, no second reader.

## State (23 December 2026)
* LEAN `FarRelation`: `IsFar`, `IsSplittingFar`, `IsFreeSequenceOfPairs`, `SplittingFarHasFreeSequence` (principle FP below); `seqCompactSpace_of_splittingFarHasFreeSequence`.
* LEAN `FarRelationIn`: `SplittingFarHasFreeSequenceIn`, `.exists_sentence`, `splittingFarHasFreeSequenceIn_univ_iff`.
* LEAN `Rules`: FP => SA; FP and J => B. (Steps 1-5 of section 9 are done; K(F), lifting of free sequences and the reduction to K(F) are not needed.)
* LEAN piece 5 `DenseFamilies`, `FarCore`, `TreeStep` (`splittingFarHasFreeSequenceIn_extend`: t > aleph1 and `FarSequencesOverTree N` give FP in N[S]).
* LEAN piece 4 `Homogeneous`, `FreeTransfer`, `GroundBound`, `GuessedSets`, `GuessedRelations`, `Restrict`, `FarReflect` (`StageReflect.splittingFarHasFreeSequenceIn_of_step`: a step hypothesis at each stage gives FP in the last model extended by S).
* LEAN size `SizeBound` (`csIter_size_le_aleph2_of_pools`, `hasInjectionIn_pool`, `hasInjectionIn_of_antichains`, `powersetIn_aleph1_le_of_size`).
* LEAN `StageLists` (`exists_list_of_stages`): a list c of all conditions, c below alpha computed from P_alpha.
* No circularity: g, e, i, H, W are chosen in M before the iteration S; the iterand at alpha reads P_alpha, computes c below alpha by `InList`, then nu(alpha) by `InGuess`. H must contain all P_alpha, to be shown from the size bound (not done).
* LEAN piece 3 `MartinIterand`, `MartinLast` (`CodedMartin.martinAxiomFor_withMartin`): mix any iterand R (pic, small names, preserves S) with the described posets on omega1. Uses the library framework `BoundedQSet.Described` (iterand given by a formula, bookkeeping b in M, generic filter), `PartitionForcing.Small` = H(aleph2) of M, `exists_book`, `mix`, `tasks`.
* LEAN H: take all sets of small sets (`exists_list_of_small`); the conditions are small if all names are.
* Next for P: R needs names in `Small` (countable subsets of omega x omega2 with A* fixed). `Described.names` allows all subsets of X and needs |X| <= aleph1, so it does not fit P as it stands. The bookkeeping must leave limit stages free (compare `EmptyAtLimits` in MillerModels/QSetGrouping).
* Open: the iterand R for P, the assembly with the poset of `Wip/SymmetricSystems` (referee).

## The principle FP
A *far relation* is a symmetric relation R between sets of integers: far sets are disjoint; subsets; finite unions; if R(A,B) there is C with R(A,C), R(C^c,B) (a proximity on omega, without separation).
*Splitting*: each infinite b has R(A,B) with b cap A, b cap B infinite. *Free sequence*: pairs (A_x,B_x) in R, x < omega1, such that for each y the sets B_x (x <= y), A_x (x > y) have the finite intersection property.
FP: every splitting far relation has a free sequence. No reals, no compacta: only sets of integers.

## The library has every published theorem which is used (LIB)
* aleph2-pic: `ProperIteration/`: `IsPicIn`, `AllPic`, `csIter_hasAleph2CC`, `csIter_ch`, `AllPic.continuum_le`, `AllPic.exists_stage_of_subset`, `AllPic.aleph2CC`, `isPicIn_of_countable` (for posets on omega1).
* a Souslin tree survives if each step keeps it: `PartitionForcing.souslin_iteration_of_step` (also `FilterMiller.souslin_of_steps`). So 5.1 of file 1 is not needed.
* diamond at the right stages: `OCAZFC.exists_guessing_sequence` (`CountablyBounded` stages, with a closure test), `diamondStatIn_of_satisfies_axL`.
* coherent tree: `SouslinPair.diamondIn_exists_merging_souslin`, `CoherentTree.coherent_of_merging`, `extend_subset_of_branch`; after S no uncountable Q-set, no Souslin tree: `souslinTree_not_existsQSetIn`, `not_existsBinarySouslinTreeIn`; values: `SouslinExtension/Cardinals`.
Missing, but proofs are in the papers: the poset P; Martin's axiom for S (`MartinAxiomFor`) after a countable support iteration (`CoherentTree/Martin` and `Book` are for finite supports).

## PAPER: the forcing part with far relations
*Setting.* CH; S Souslin; R a splitting far relation; S adds no free sequence to R. Q = infinite sets mod finite, U generic, V1 = V[U].
Points: K_0 = {k_i : i < omega1} nonprincipal ultrafilters in V such that each infinite b is in some k_i. int W = {y : R(W^c,E) for some E in y}; so y in int W implies W in y (far sets are disjoint), and int commutes with finite intersections (unions, subsets).
For a countable c in K_0: b is *in cl c* if there are no infinite a in b and A with R(A,a) and A in y for all y in c.
(1) If b is in cl c, b in x, x in int W, then some y in c is in int W. Proof: R(W^c,E), E in x; take C with R(W^c,C), R(C^c,E). If no y in c is in int W, then C is in no y, so C^c is in all; a = E cap b is infinite and R(C^c,a). Contradiction. (This is the only use of the interpolation axiom apart from (2).)
(2) For each y and b there are W and an infinite a in b with y in int W, R(W,a). Proof: R(A,B) splits b. Take C with R(A,C), R(C^c,B). If C is in y: take D with R(A,D), R(D^c,C), W = D, a = b cap A. If C^c is in y: take D with R(C^c,D), R(D^c,B), W = D^c, a = b cap B. By genericity choose for y in K_0: W_y, b_y in U with y in int W_y, R(W_y,b_y).
(3) (D) for H in V1[h], H subset of K_0: some b in U is in no y in H, or some b in U is in cl c for a countable c in H. Otherwise in V[h]: b_x decreasing, y_x: with c = {y_v : v < x} and b^- take a in b^-, R(A_x,a), A_x in all y_v, v < x; b_x = a; then y_x in H, b_x in y_x. (A_x,b_x) is a free sequence with witnesses y_x: b_x is in y_v for v >= x. Contradiction.
(4) T(D), the poset P, (S), the main lemma as in 6.2, with "x in W" read as "x in int W" everywhere (N' counts for N iff x_N is in int W_{N'}); transitivity is unchanged; the last step uses (1).
(5) Free sequence: A = finite union of the W_{u_i}, B = finite intersection of the b_{u_i}.
(6) pic: use two stages, Q and then P, instead of Q * P. `IsPicIn` gives only that h fixes the poset, so let the conditions be pairs (p, A*), A* the structure with all parameters; then h fixes A*.
*Reflection.* R cap V_g is a far relation at club many g, splitting, and a free sequence in it is literally one in R. No lifting.
*Principle for the ground model* FP(S): for each splitting far relation (below some b), some node of S forces that it has a free sequence.
*After forcing with S.* Let t_0 force R splitting without free sequence. For t <= t_0 let R_t be the union of all symmetric relations F with t forcing F subset of R, F in V, such that F satisfies the interpolation axiom. R_t is a far relation (subsets and unions of such F: for (X,Y), (X',Y') with interpolants C, C' use (X cup X', Y cap Y') and C cap C'). R is the union of R_t, t in g: close (A,B) off to a countable interpolating subset of R; it is in V.
Recursion through the t <= t_0 (t > aleph1): either R_t is splitting below some b, or there is b with no infinite set below b mod finite outside the splitting problem; in the end one a is split by no R_t, but R splits a. So some R_t is splitting below b; FP(S) gives s; move s above t by coherence: R_t has a free sequence in an extension by a branch through t, against t_0.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.

## 2026-12-23: the row theorem

* `CodedOrder, ForcedFormula, FreeFormula, FreeSteps, StageName, PrepareOrder`: each iterand is an order on `pairs (aleph2In M)` chosen by a uniform formula from the guess.
  At a stage alpha of cofinality omega1 the order is free for the guessed relation or prepares it (`infPoset`); at alpha + 1 it is free (`symPoset`).
* `FreeIteration`: a book which is empty at alpha and alpha + 1 for alpha not a successor (`exists_nearBook`), `supplies_choice`, `exists_step_eq`, `hasFreeSequenceOver_mixed`.
* `FreeModel`: `exists_ctm_martinAxiomFor_free`: S coherent, MA(aleph1) for posets with ccc product with S, c = 2^aleph1 = aleph2, free sequences after every branch of S.
* `FreeRow`: `UniverseProfile.exists_all_large_noTree_free`: profile `realised_all_large_noTree` with C2, the far relation principle, MG, GK, SE, unpredictability and FB.
* B follows by the rules far relation principle => SA, E => J, and SA, J => B. There is no closed sentence for "no uncountable Q-set" in the library, so no `ConsistentWithZFC B` certificate from this model.
* The mixed Martin axiom theorem alone gives no new value in this row (checked against the Lean-level table).

## 2026-12-23: after the row theorem (files in Wip/SequentialModels2)

* Label: the notes write S for Souslin's hypothesis and T for a Souslin tree. The row proved is cell 1 plain S, not T.
* `QSetSentence` (closed sentence and universe form for `ExistsQSetIn`), `BeforeBranch` (profile of V and of V[b]), `Certificate` + `CertificateRule` (consistent hypothesis giving E, J, SA, B).
* V itself: `largeTowerNumber false`, C2. FP and SA there are not proved: at a stage we need that no branch of S adds a free sequence for the guessed relation. J there is not known either.
* Power row: impossible with this model. t > aleph1 in V gives an uncountable Q-set, so 2^aleph1 = c in V, and S keeps this. Also the CS iteration uses diamond on omega2 and 2^aleph1 <= aleph2 at the stages.
* Q row: impossible with S last, by `souslinTree_not_existsQSetIn`. It needs FP without S, a kept unfilled tower, and `InseparableStepsIn` for countable supports.

## Q-set rows (Wip/FarQSetRows), 2026-12-23
First piece finished, built with --wfail, axioms standard. Weaker principle `UnseparatedSteps` (two classes S, T of
pairs alpha < beta, intervals of S disjoint from those of T, no W separates the steps) gives J. No partition of omega1
is needed: for delta in the club C of closure points of g take S = {(delta, g delta)}, T = {(g delta, g g delta)}.
Pairs are coded as sets meeting all rows {(m,0),(m,1)}, so the CS limit step is the library's `CatchesRows.preserved`
(Theorem 1.2 of manuscript 7 was not needed as a new theorem). Linked colouring => RowPreservingFor pairRows.
`exists_hechler_freeSequences_steps`: FP, two classes, no Souslin tree in one model with Hechler iterands.
Next: avoiding posets as iterands of A, bookkeeping for X, then `RowPreservingFor tailRows` (5 Q) or the tower (1 Q).

## Row 5 Q S (2026-12-23)

- Files in `Wip/FarQSetRows`: `FreeBook` (bookkeeping shifted by three stages, so that every small value occurs at
  late stages outside `limits`, `nexts`, `thirds`), `CopyTests` (`HasTests` passes to copies; Hechler and avoiding
  iterands: copies keep `tailRows`, linked colouring, small conditions), `QSetStages` (`withFreeAvoid D hB hb T` =
  `withFree D (withTree D (withAvoid hB hb T))`; `exists_free_copy`, `exists_task_copy`,
  `existsQSetIn_withFreeAvoid`, `cofinally_withFreeAvoid`; `T` is any pic iterand with small conditions),
  `HechlerRow` (profile, certificate), `RowRule` (J, SA, B).
- The avoiding posets as CS iterands existed already: `Forcing/HittingRows/AvoidPoset`, `AvoidRows`,
  `AvoidIteration` (`withAvoid`). Nothing of the bookkeeping in CompactRows or PointFamilies2 was needed.
- For 1 Q S: `T` = Laver-Prikry with an ultrafilter chosen at the stage; needs pic, small conditions, copies.
  The avoiding posets are then as here; only `tailRows` has to be replaced (s > aleph1).

## Row 1 Q S (2026-12-23), Wip/FarQSetRows2: finished
Iteration: `withFreeAvoid D (twoIterands hb Mathias Hechler)`; Mathias at free stages with book value ∅,
Hechler at the other stages without a task (value `pair ∅ ∅`, which contains `tag`). No Laver-Prikry.
- MathiasCopies: `inSubmodels_mathias`, `rowPreservingFor_of_isCopy`, `rowPreservingFor_mathias_copy`
  (from `mathiasPoset_keepsEscape`), smallness, `KeepsTowers` and `AddsUnsplit` pass to copies.
- TwoIterands: `cofinally_twoIterands`. MathiasRow: model, certificate. RowRule: J, SA, B.

## FP in the remaining Q rows (Wip/FarQSetRows3)

FP needs no preservation by the other iterands (free sequences are upward absolute). Needed: infinite sets mod finite at limit
stages, `freeChoice` right after them, pic, small conditions. Both are totally proper, and every companion notion of the Q-set
iterations holds for totally proper posets (`IsFiller`). Tasks avoid the reserved stages by `IsClearBook`.
Rows done: 9, 4, 11, 12, 11P, 12P with FP (Rows.lean); 10 with FP + J, certificate and rule for J, SA, B (CodingRow, RowRule; J uses
`RandomGuess.rowPreservingFor_codePoset` of Wip/StepRows). J in 9 and 4: needs the one-sided label trees (worker ac76, Wip/StepRows2).
Not covered: 2B, 6B (even stages, including limits, are used by the tower or Laver posets).

## FarQSetRows4 (stopped for the wrap-up)

Done: `PartitionRows.lean` (12P, 11P Q S with FP and J; reusable `partitionStages`), `MeasuredRow.lean` (6B Q S with FP).
FP and J in 11 Q S: `Wip/OneSidedCoding/Row.lean`.
Open: FP in 2B Q S. Nothing in Lean yet; the plan below is unchecked on paper by anyone else.
Tower stages E = even stages which are not limits; limit stages: infinite sets mod finite; stages after
limits: free posets; other odd stages: splitting posets or the small tree poset. `Spaced` fails at λ+2.
1. Selectivity at λ+2: the tower is the same as at λ, and the iterands at λ, λ+1 are totally proper, so no
   new sequences of reals; hence `HasCountableBase` or `Decides` passes from M_λ to M_{λ+2}. Use the private
   lemmas `base_of_countable`, `decides_of_not_countable` at λ.
2. Restate `UsesTower.stage/cofinally`, `capturesTower`, `sparseAgreementIn_of_tower`, `borelIn_of_tower`
   with the hypothesis that `SelectiveAt` holds at all stages of E. Simplest: generalise the library files in
   this way (they use `Spaced` only through `selectiveAt`). `LocalizesBelow` must also admit iterands which
   localize for all bounds.
3. Same for Assembly.lean with general E; the bookkeeping is `exists_oddBook_empty` shifted by two stages.
