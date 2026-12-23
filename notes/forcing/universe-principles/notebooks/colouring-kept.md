# Condition (G) in Lean: notebook

Check made before any Lean was written (rules of `tools/universe_rows.py`, level `lean`):
* The plain rows 3, 4, 7, 8, 9, 10, 11, 11P, 12, 12P without Souslin trees all have E (no uncountable Q-set) in a Lean profile. J is forced in each by `UniverseProperty.E_imp_J`. The same holds for the rows with 2^aleph1 > c.
* One model with the full profile and c = aleph_2 exists in Lean for every one of these rows, for example `UniverseProfile.realised_noSouslin_cohen_continuum` (cell 8).
* No value of IP is recorded for them.
* The 21 rows where J has no Lean value and no model all have ~E. Condition (G) gives E, so it cannot reach them.

Stopped here; no Lean file written. The plan (sections 3 and 7 of `property-B-check-4.md`) is useful only for the joint models with A, SA and B.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.

# Second task: `SplittingFarHasFreeSequence` (FP) in the plain rows without Souslin trees

Labels: PAPER = my proof, no second reader; LIB = in the library; GUESS. The set-up Q = P(omega)/fin with generic U, the ultrafilters K_0 and the dichotomy (D) are those of `sequential-models-notebook.md`; the second poset is different (countable conditions with promises, after Dow and Eisworth).

## Step 1, answer
* **Yes: FP can be forced directly, by a totally proper poset (PAPER).** No compacta. Shapirovskii's theorem is not needed: the part of it which is used is Lemma 3 below, about sets of integers.
* **J is not free.** The library gets E in these rows from a ground model with 2^aleph1 > c. The reflection of FP uses diamond for subsets of omega2, which gives 2^aleph1 = aleph2. So for B in one model, E must be proved again by the pair (A,W) (1.3 of file 3). FP alone gives SA.
* **Cheapest row: 8 or 10** (GUESS until the iteration theorems are compared): totally proper posets keep the one step conditions there (LIB), and (A,W) is kept by Cohen and by Miller forcing.
* **For A one needs more:** the same poset for a countably compact set X of points and z in cl X \ X, and the reflection by codes for iterated limits (1.15 of file 2). Not planned here.

## The proof (PAPER)
CH. R is a far relation on P(omega), splitting. All ultrafilters are nonprincipal. K_0 = {k_i : i < omega1} are ultrafilters, each infinite set is in one of them. For an ultrafilter y write *y << W* if R(W^c,F) for some F in y; then W is in y. Finite intersections and supersets of such W have the same property.
Q = infinite subsets of omega under inclusion mod finite; U is Q-generic; Q adds no countable sets. Work in V1 = V[U]. If R has a free sequence in V1, nothing is to be done. So **suppose that there is none in V1.** Let b_a (a < omega1) be a base of U, decreasing mod finite.

**Lemma 1.** (a) *For each y in K_0 there are W in y and b in U with R(W,b).* (b) *For each countable S in U there are W, K, b with R(W,b), b in U, R(W^c,K), and K meets each finite intersection of members of S in an infinite set.*
Proof. Density. (b) Below a lower bound b_0 of S let R(A,B) split b_0; take C with R(A,C), R(C^c,B); W = C^c, K = b_0 n A, b = b_0 n B. (a) R(A,B) splitting the given b_0, C with R(A,C), R(C^c,B): if C^c is in y take W = C^c, b = b_0 n B. If C is in y take W = C, b = b_0 n A. QED

**Lemma 2, (D).** *Let H in V1 be a subset of K_0 such that each b in U is in some y in H. Then there are a countable c in H and b in U such that no infinite a in b and A in all y in c have R(A,a).*
Proof. Otherwise, some condition forces this. Recursively choose in V conditions b_x (decreasing), y_x, A_x: let b^- be below all b_v, v < x; it is forced that for c = {y_v : v < x} there are a in b^-, A in all y_v with R(A,a) (apply the negation to a member of U below b^-, and strengthen). Put b_x = a, A_x = A, and strengthen to decide y_x in H containing b_x. For v < x: A_x is in y_v; for v >= x: b_x is in y_v, as b_v is in y_v and almost contained in b_x. So (A_x,b_x) is a free sequence with witnesses y_x; it is in V. Contradiction. QED
[Order of choice: after y_x is decided by a condition b', the next step starts below b'. y_v contains b_v, and b_v is almost contained in b_x for v >= x.]

**Lemma 3 (the part of Shapirovskii's theorem).** *Let S be a countable family closed under finite intersections, p an ultrafilter containing S and K, R(W^c,K). There are countably many pairs (O_k,K_k) with O_k in W, R(O_k^c,K_k), K_k n b infinite for all b in S, such that for each V with p << V there are k and b in S with O_k n b almost contained in V.*
Proof. Call (O,K') *good* if R(O^c,K') and K' n b is infinite for all b in S. Suppose not. Recursively choose V_a with p << V_a and F_a << F'_a << V'_a << V_a, F_a in p (X << Y: R(Y^c,X)). For finite s < t in a (all of s below all of t) let O_{s,t} = W n (the F'_v, v in s) n (the complements of the V'_v, v in t). Induction hypothesis: each O_{s,t} has a K' with (O_{s,t},K') good. For each of the countably many (s,t) fix such a K' and O' with K' << O' << O_{s,t}. So (O',K') and (O_{s,t},O') are good. By assumption some V_a with p << V_a has O' n b not almost contained in V_a, for all these O' and all b in S. So O' \ V_a meets each b in an infinite set, and R(V'_a, V_a^c): (O_{s,t} \ V'_a, O' \ V_a) is good. For t empty: O_{s,0} n F'_a is good with K n (the F_v, v in s) n F_a, which is in p. So the recursion goes on. The pairs (V'_a^c, F'_a) are a free sequence. Contradiction. QED

*Promise:* a function f on an uncountable set of a < omega1, f(a) = (y_a,W_a), y_a in K_0, b_a in y_a, y_a << W_a.
**Lemma 4.** *For each promise f there is b in U such that for each y in K_0 with b in y the set {a : y << W_a} is uncountable.*
Proof. Otherwise the set H of the y in K_0 for which it is countable meets every b in U. Take c and b from Lemma 2. For all large a in dom f, b is in y_a. Take C with R(W_a^c,C), F << C, F in y_a, that is R(C^c,F). If C^c were in all y in c, then a' = F n b and A = C^c contradict the choice of b. So C is in some y in c, and y << W_a. As c is countable, one y in c has uncountably many a. Contradiction. QED

**The poset P.** p = (s,W,b,Phi): s a countable sequence of countable ordinals (points k_i), R(W,b), b in U, W in each point of s, Phi a countable set of promises. q <= p: s_q extends s_p, b_q is almost contained in b_p, new points contain b_p, and for f in Phi_p the set Y of the a in dom f with W_a in all new points is uncountable, and f|Y is in Phi_q. Transitive. The parameters are added as one more component, so that an isomorphism which fixes P fixes them.
**Lemma 5.** *p, D dense open. There are a countable T in D below p and b in U such that for all y in K_0, b in y, y << W some q in T has W in all points of s_q \ s_p.* Proof: by CH list the possible new parts Z_e; failure gives a promise f with W_a excluding Z_e, e < a; add f to p, extend into D. Contradiction.
**Lemma 6 (lower bounds).** *N countable elementary, p in P n N: there is an N-generic decreasing sequence from p with a lower bound.* Take (W_0,K_0,b*) from Lemma 1 (b) for S = U n N. Keep a good pair (O_n,K_n), O_n in W_0. Given p_n and D: a point y in K_0 which contains K_n and S; y << O_n; Lemma 5 in N gives p_{n+1} in D n N with O_n in all new points. Then treat one promise f in Phi_{p_m}, restricted to Y(f,p_{n+1},p_m): by Lemma 4 in N, y << W_a for uncountably many a; by Lemma 3 one k and one b in S serve for uncountably many a, O_k n b almost contained in W_a. Take (O_{n+1},K_{n+1}) = (O_k,K_k) and shrink b_{p_{n+1}} below b. In the end W_r = W_{p_0} u W_0, b_r in U below b*, b_{p_0} and all b_{p_n}; Phi_r = the promises and their restrictions. QED
So P is totally proper. By Lemma 4 and Lemma 1 (a) one can always add a point, so the generic sequence has length omega1. **Free sequence:** choose p_x in G with lengths l_x increasing and l_x < l_{x+1}; A_x = W_{p_x}, B_x = b_{p_x}: the point with index l_n contains all B_x, x <= n, and all A_x, x > n.
**pic:** h fixes integers, reals, countable ordinals, parameters. U n N_0 = U n N_1. In Lemma 6 treat f and h(f); r is below p_n and h(p_n).

## Order of lemmas
1. Lemmas 3, 4, 5 and the poset. 2. Lemma 6, `TotallyProper`. 3. `IsPicIn`. 4. Q: generic U, Lemmas 1, 2. 5. free sequence in the extension. 6. reflection and diamond (`OCAZFC.exists_guessing_sequence`). 7. rows. 8. (A,W) for E, then J and B.

## Step 2: Lean, state on 2026-12-23
`lean/TopologyByExample/Wip/FarRelationRows/` (each builds with `--wfail`; axioms propext, Classical.choice, Quot.sound; `lake lint` not run):
* `Setting`: structure `Setting V R k B` (far relation R, ultrafilters k : omega1 x reals, decreasing sequence B with B(0) = omega; field `far_empty`: R(empty, omega)), `Inside`, `Good`.
* `Families`: Lemma 3 = `Setting.exists_family` (hypothesis `NoFree V R`). Family of single good sets O; the cores K are not stored.
* `Promise`: `IsPromise` (set of pairs (a,W), no point y_a stored), `Close` = conclusion of Lemma 2, Lemma 4 = `exists_bound`, `exists_shrink`.
* `Poset`: conditions (s,b,Phi) + parameters, `Setting.poset`. W and the member of U are not stored, only `Apart`.
* `Dense`: Lemma 5 = `exists_countable_catch` (CH), and `exists_dense_step` in a submodel.
* `Proper`: Lemma 6 = `exists_master`; `Setting.totallyProper`, `Setting.isPicIn`. Hypotheses: `CHIn V`, `Close`, `NoFree`, `Supplied` (Lemma 1 (b)).
So items 1-3 of the order are LEAN. **Not in Lean: that the hypotheses hold anywhere** (item 4: the model V[U]). Nothing on FP itself is proved in Lean yet.
Next: item 4 (`far_empty` follows from any pair in R by `between`, `mono`, `union`; Lemma 1 (a) is needed to add one point); item 5 with (a) l_x unbounded.

## Step 3: Lean, second state on 2026-12-23
Items 4 and 5 of the order are LEAN; this replaces "Not in Lean" and "Next" of step 2. All modules build with `--wfail`; axioms propext, Classical.choice, Quot.sound; `lake lint` not run.
* **Repair of check 10, 2.3:** `pars` is now ((R,k),(B,reals)). `reals V` stays: under CH it is small. `Small.lean`: `Setting.conds_subset_small` (hypotheses CH and R a subset of reals x reals): the conditions are in `PartitionForcing.Small V`. The set of conditions is not. `exists_list_of_small` has not been applied.
* `GoodSets`: `FarRel.exists_family`, Lemma 3 for a union J of arbitrary families; neither closure under subsets nor CH is used. `Setting.exists_family` is a corollary.
* `Ultra`: `ultraList`: the points of `SymmetricSystems.Points` are a list as in `Setting` (k = `Q.tab`).
* `InfStage`: the stage after P(omega)/fin, over `infPoset`, `exists_points`, `exists_nbhd(s)`, `InCl` and `Points.isFreeSequenceOn` of Wip/SymmetricSystems. **The shared statements are `exists_close` (the dichotomy without a tree, for a set H in M[U]), `exists_supplied`, `exists_tower`, and `exists_setting`,** which gives `Setting`, CH, `Supplied`, `Pointed` (Lemma 1 (a)) and, if there is no free sequence in M[U], `Close`. `Points.exists_decision` could not be used: it needs a Souslin tree none of whose branches adds a free sequence.
* `FreeSequence`: `Setting.exists_extend`, `Setting.hasFreeSequenceOver` (p_x in G need not be comparable, B_x = the b of `Apart`), and **`exists_step`**: under CH in M, R has a free sequence in M[U], or M[U] has a totally proper poset with `IsPicIn` which gives one. Conclusion `HasFreeSequenceOver M (extension) R`. It does not have the form of `hstep`, which needs a Souslin tree closed under merging.

**For the reflection (not begun):** diamond on the points of omega2 of cofinality omega1; `exists_stage_far` and `HasFreeSequenceOver.lift` directly, no tree.

**J in the FP model.** Rules for J in Lean: E, X, O1, OC, SR, IP. IP holds at each CH stage (`inseparableStepsIn_of_chIn`), and a totally proper step keeps a given inseparable sequence, as it adds no reals (PAPER, one line). But countable support limits add reals, and the preservation in Lean (`KeepsSteps`) is for finite support ccc iterations. So IP needs a new preservation theorem of the same kind as (A,W). Also the ten rows have the value E, so a model of such a row needs E in any case, and `E_imp_J` then gives J. So (A,W) is the better way.

## Step 4: Lean, third state on 2026-12-23: FP holds in the last model
This replaces "For the reflection (not begun)" of step 3. All modules build with `--wfail`; axioms propext, Classical.choice, Quot.sound; `lake lint` not run.
* `ProperFormula`, `SmallCode`, `CopyForm`, `SmallCopy`: copies of small posets on pairs of ordinals below omega2; `copyChoice A`, `infChoice`; `IsPicIn` and `TotallyProper` pass to these copies.
* `FreeForm`, `Guess`, `FreeStage`: the iterand `freeChoice B`; `Book M` = parameters of the bookkeeping (exists by `exists_book` under `DiamondStatIn`); `val_guessName`; `free_of_poset`; `exists_poset`.
* `Alternation`: `withFree B A`: limit stages P(omega)/fin, next stage `freeChoice`, other stages a copy of A. **`splittingFarHasFreeSequenceIn_withFree`: GCH, `Supplies A IsPicIn`, a `Book` => FP in the last model.** A need not be small for FP. `withFree_rest`: if A has small conditions, the other iterands are copies of A.
* `CohenModel`: `cofinally_withFree` (properties with `PassesToCopies`), `exists_cohen_freeSequences`: GCH ground, FP, c = aleph2, cov(M) > aleph1.

**Not in Lean:** no Souslin trees, non(M) = aleph1, the power coordinate, E.
**Obstacle (PAPER):** the library's iterand against Souslin trees (`TreePoset`) does not have small conditions: a promise may contain nodes of aleph2 trees, so there are 2^aleph2 conditions and no copy on pairs of ordinals below omega2. Then `copyChoice` gives the trivial order at these stages. So `withFree B (souslinFree A)` has FP, but it is not shown to be without Souslin trees. Way out (PAPER, not checked independently): guess one Souslin tree T by diamond as for R and force with T itself: size aleph1, totally proper, adds a branch; `isPicIn_of_countable` should give the isomorphism condition. A Souslin tree of the last model is Souslin at its stage, so it is guessed and killed.
**non(M) = aleph1:** needs that P(omega)/fin (sigma-closed) and its copies are totally proper, and that copies of Cohen forcing are row preserving.
**Power coordinate:** the proof uses GCH in the ground model, but the rows with 2^aleph1 > c start from `IsGround M true`. Open whether the last step of the library keeps FP: it adds no reals, but it may add new relations R.
`Guess` overlaps with `Guides`, `guess` in Wip/SequentialModels/StageName (written at the same time); merge at integration.

## Step 5: Lean, fourth state on 2026-12-23: S and non(M) = aleph1
New files in `lean/TopologyByExample/Wip/FarRelationRows2/`, all built with `--wfail`; axioms propext, Classical.choice, Quot.sound; `lake lint` not run. This replaces the first two items of "Not in Lean" of step 4.
* `Proper`: countably closed => `TotallyProper`; a Souslin tree as a poset is totally proper, has `IsPicIn` and small conditions; a copy of a countable poset is row preserving.
* `GuessForm`: `guessChoice h B` for any `PureFormula` about ((omega1, reals), R): at stage beta it forces the formula for the relation guessed two stages before, if some small, totally proper poset with `IsPicIn` does so (`guess_of_poset`). `val_guessName_later`, `decodeRel_eq`. **Reusable for other single guessed objects.**
* `TreeChain`: a Souslin tree as a relation on reals (`treeRel`); a generic branch gives an omega1-chain; a chain in a larger model with the same omega1 => the tree is not Souslin there.
* `NoTree`: `withTree B A` = the tree iterand at stages alpha+2 (alpha without last element), A elsewhere. **`noSouslinTree_withTree`** for `withFree B (withTree B A)`: GCH, `Supplies A IsPicIn`, a `Book`. `cofinally_withTree`.
* `Uniformity`: **`meagreUniformityEqAleph1In_withTree`** if every iterand of A is totally proper or countable. **`exists_cohen_freeSequences_noTree`**: GCH ground, FP, no Souslin trees, c = aleph2, non(M) = s = b = aleph1, cov(M) > aleph1, d > aleph1.

**Which principles give B (rules in Lean).** `B_of_splittingFarHasFreeSequence : FP -> J -> B`. It is FP => SA (`SA_of_splittingFarHasFreeSequence`) and SA + J => B (`SA_and_J_imp_B`). So for B exactly J is missing in the model; SA is not a further task. S is not used for B.
J follows from any one of: E (`E_imp_J`; E = no uncountable Q-set), X = (c < 2^aleph1) (`X_imp_J`), O1, OC, SR, `InseparableSteps`.
**How `realised_cohen_noTree` gets E:** from its ground model (`IsGround M true`), where 2^aleph1 is large, so c < 2^aleph1 in the last model and there is no uncountable Q-set. With our GCH ground 2^aleph1 = c = aleph2, so X fails and this way is closed.
**How to get J here:** not by a further iterand but by preservation: E through the pair (A,W) of property-B-check-10.md, section 5 (PAPER). Then E gives J, and FP + J gives B. The (A,W) step must be proved for: totally proper iterands (no new reals), copies of Cohen forcing, and the countable support limit.

**Not in Lean:** E, J and hence B in this model; the power coordinate (left alone as agreed); the universe-level row.

## Step 6: Lean, fifth state on 2026-12-23: the row 8 plain S with FP, E, J, B
New files in `lean/TopologyByExample/Wip/FarRelationRows3/`, all built with `--wfail`; axioms propext, Classical.choice, Quot.sound; `lake lint` not run. This replaces "Not in Lean: E, J and hence B" and "the universe-level row" of step 5; the power coordinate is still left alone.
* (A,W) needs **no new iteration theorem**: it is a case of `IndexedRows.CatchesRows.preserved` (Forcing/ConvergenceModels/Rows), rows indexed by omega1 = traces of x_{w xi}, family = traces of x_a, a in A.
* `AvoidingPair`: `exists_avoiding_pair` (CH, any omega1-sequence r of sets of naturals), `not_isQSetIn_of_catches`.
* `NoQSet`: **`not_existsQSetIn_of_rowPreserving`**: CH ground, `AllPic S`, every iterand `IndexedRows.RowPreserving` => no uncountable Q-set in the last model. No Souslin tree, FP or GCH is used.
* `CopyRows`: `not_existsQSetIn_withFree` (hypothesis: the COPIES of the iterands of A are row preserving), `not_existsQSetIn_withTree` (iterands totally proper or countable). For other iterands (Miller, Sacks, ...) row preservation is in Requirements.lean for the posets themselves, but not yet for their copies.
* `Row`: `exists_cohen_freeSequences_profile`, `cohenFreeSequenceHypothesesConsistentWithZFC`. `RowRule`: `CohenFreeSequenceHypotheses.principles`: E, J, SA, B.
* Duplicates to merge at integration: the proof of `IsCopy.hasReductions_of_countable` (CopyRows) is the one inside `IsCopy.rowPreserving_of_countable` (FarRelationRows2/Proper); `Witnessed` in Row is that of Wip/SequentialModels2/Certificate.

## Step 7: Lean, sixth state on 2026-12-23: copies of Miller and Sacks forcing, rows 10 and 12P plain S
New files in `lean/TopologyByExample/Wip/FarRelationRows4/`, all built with `--wfail`; axioms propext, Classical.choice, Quot.sound; `lake lint` not run.
* **Copy lemma.** A submodel containing a copy R of Q need not contain a copy map. If Q itself lies in all suitable submodels containing R (`InSubmodels R Q`), then it does (`IsCopy.exists_mem_submodel`), and row preservation passes to R (`CopyRows`, `IsCopy.indexedRowPreserving`). Same for `PreservesLines` (`CopyLines`, Q proper). The Laver property depends only on the extension (`Stages`, `copiesHave_laver`).
* `TreePosets`: `IsCopy.inSubmodels` for subsets of a set S with a bounded definable shape, ordered by inclusion; `inSubmodels_miller`, `inSubmodels_sacks`.
* `Stages`: **`atStages_withTree`** for any property which holds for totally proper posets and for all copies of the iterands of A; `meagreCoveringEqAleph1In_withTree`, `closedPartitionIn_withTree`; **`freeSequences_profile`**: one theorem for all row preserving iterands, parameters d, c, P.
* `Rows`: **`exists_miller_freeSequences`** (cell 10), **`exists_sacks_freeSequences`** (cell 12P).
**IP is not proved.** The rows carry `UnseparatedStepsIn` (Wip/FarQSetRows) in its place, which gives J, and B with FP. Row catching does not visibly keep one g whose steps are inseparable for all uncountable index sets.
**Other rows.** 12: non(M) = aleph1, so `freeSequences_profile` applies once copies of the promise iterand are treated; it has a parameter, so `InSubmodels` must be weakened to submodels containing the parameter (compare `rowPreservingOn_of_param`; not tried). 3, 4, 7, 9, 11, 11P have non(M) > aleph1: their iterands are not row preserving for all rows, and a weaker property is needed for E and US; `atStages_withTree` accepts any property.

## Step 8: Lean, seventh state on 2026-12-23: the power versions, relative to a joint iterand
New files in `lean/TopologyByExample/Wip/FarRelationRows5/`, all built with `--wfail`; axioms propext, Classical.choice, Quot.sound; `lake lint` not run.
* `Reflect`: `exists_stage_relation`, `splittingFarHasFreeSequenceIn_of_stages`: reflection of relations between reals, with CH and `AllPic` only (no diamond, no bound on 2^aleph1).
* `Joint`: `withJoint J A = souslinFree (limitMix J A)` (J at limit stages); interface `JointIterand M J Psi`; `JointIterand.of_frees`, `.holds_profile`, `.unseparatedStepsIn`. No copies, no small conditions.
* `PowerRows`: nine profiles with 2^aleph1 > c = aleph2, no Souslin tree, no Q-set and Psi: Cohen, Miller, Sacks, Hechler (these with `UnseparatedStepsIn`), Laver, Mathias, filter Miller, narrow, wide.
**Conditional.** All nine have the hypothesis `HasJointIterands Psi`. For Psi = FP it is NOT proved: it is parts B and C of `joint-far-lean-plan.md`, then `hasJointIterands_of_frees`. For Psi = True it is satisfied by the poset against Souslin trees.
**Not covered.** Rows whose A already uses the limit stages (`limitMix`: Mathias+Cohen, filter Miller+Cohen); plain versions of 3 and 11.
**Clean-up.** The import list of PowerRows is a copy of those of JointProfiles/SouslinFree and Iterations and can be shortened.

## Step 9: Lean, eighth state on 2026-12-23: plain versions and rows with two iterands
In `Wip/FarRelationRows5/`; this replaces what step 8 says about `PowerRows` (now `Rows.lean`, theorems `exists_*_joint` with a Bool `power`) and "Not covered".
* `Collapse`: FP is kept by the collapse of 2^aleph1 when c = aleph2 (`SplittingFarHasFreeSequenceIn.collapseAleph2`), by the library's `collapseAleph2_reflection`; so are unseparated steps (`LastStep.unseparatedStepsIn`).
* `Joint`: the field `last` now speaks of every iteration which agrees with J at limit stages; `withJointTwo J A B` for two iterands (B at successors of limits); `JointIterand.exists_profile`.
* `Rows`: thirteen rows, power and plain. New: promises (12), promises + wide (11), Mathias + Cohen, filter Miller + Cohen (3). All conditional on `HasJointIterands Psi`, which for FP is still parts B, C.
* Rule `MR, Me => PT` in `Wip/MillerPrincipleRule`.

## Step 10 (2026-12-23): Wip/FarRelationRows6

* `CollapseStructure.lean`: `Ensured`, `collapseAleph2_structure`. A general form of the reflection below the collapse: a structure
  U in the extension, aleph2 requirements, each ensured by a set of members and a set of non-members in the ground model.
* `CompactPointsKept.lean`: `SeqCompactPointsFullIn.collapseAleph2`, `LastStep.seqCompactPointsFullIn`,
  `FarRelationRows.keptByLastStep_seqCompactPoints`. The witnesses for sequential compactness are part of the coded structure.
* `GroundChoice.lean`: `HasDefinableChoice`, `hasDefinableChoice_extend` (all generic extensions of models of V = L),
  `exists_isGround_choice` (diamond, 2^aleph1 > aleph2 and definable choice in one ground model).
* Not begun in Lean: the iterand J from definable choice. Plan: for a good property R given by a pure formula, let Good(P, le, A, L)
  say that A, L are P-names and that the poset (P, le, empty) forces "(A, L, empty) is a poset with R" (`forcesF`,
  `forces_iff_forall_generic`). `Joint.exists_forcedPoset` (Wip/JointFar3/NamedPoset) gives such names for each P. Definable choice picks
  them; stageB = insert empty (niceNamePool ..) (`ZFFormula.isNicePoolInsertF`). R = `PicF` and `TotF` and (CH implies free sequences
  for all far splitting relations, `freePsi`); where CH fails take the trivial poset. Then `Supplies` and `JointIterand.of_frees`.
* Change of the interface: `HasJointIterands` must say "there is a ground model M with `IsGround M true` and a joint iterand over M",
  not "for every M". `exists_model` and `exists_model_two` in FarRelationRows5/Rows use only one M.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
