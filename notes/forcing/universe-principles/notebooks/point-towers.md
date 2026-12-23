# Notebook: ultrafilters with tower bases refute Tr (`Wip/PointTowers`)

## Stage 1 (done, UTC 23 December 2026, 03:00 to 03:10)
Files in `lean/TopologyByExample/Wip/PointTowers/`, all built with `--wfail`; axioms propext, Classical.choice, Quot.sound.
- `Extension.lean` (Mathlib only): `PointTower.exists_extension` (a countable coherent family of involutions extends to a set almost containing all their domains, prescribed on a subset almost disjoint from them), `exists_involutive`.
- `Tower.lean` (nothing from Forcing): `SetTheory.UltrafilterTower`, `.of_ultrafilter`, `.exists_ultrafilter` (the form with an ultrafilter U <= cofinite and a base), `StoneCechRemainder.exists_homeomorph_not_map_of_ultrafilterTower`.
- `Internal.lean`: `Forcing.UltrafilterTowerIn` (tower as a relation A, rows over aleph1In M), `.exists_sentence`, `.univ_iff`, `.nonempty_consistentWithZFC`.
- `NontrivialRemainder.lean` (imports OpenProblems, stands alone): `SetTheory.UltrafilterTower.not_tr`, `Forcing.UltrafilterTowerIn.not_tr`.
- Edited: `Theorems/BoundedLocalization/RemainderSlaloms.lean`: `Coherent` (exposed), `le_cofinite`, `exists_free`, `exists_homeomorph` made public, two docstrings added, no statement changed.

Differences from axioms-check-12.md 3.1: no thinning and no successor/limit distinction. Every stage uses a monotone cofinal sequence in the countable set of earlier indices. For given xi the least eta with A_xi minus A_eta infinite supplies the new points.

## Stage 2 (plan): cell 10, Q T and Q S
1. `IsPPointIn M U` with CH gives a base of length omega1 decreasing mod finite, in M (chain recursion as in `PPoint/CH.lean`, or enumerate U and use `pseudo`); if `generatedPPoint N U` is a P-point of N and aleph1 is the same, `UltrafilterTowerIn N`.
2. Proposition Q for the coding posets (axioms-check-12.md 3.3): Step Lemma from `exists_steps`-style choices in N, `Catches`, `Lists`, `exists_avoid`; recursion of `CodeGeneric.exists_generic` with numbers n_c.
3. `IsPPointIn.extend`, `extend_miller`, `TotallyProper.preservesPPoints`, `csIter_limit`; the iterations of `RandomGuess/Final.lean`.

## Stage 2 (done, UTC 23 December 2026)
Built with `--wfail`; axioms propext, Classical.choice, Quot.sound.
- `PPointTower.lean`: `IsPPointIn.exists_tower` (under CH each P-point has an omega1-base decreasing mod finite, in M), `IsPPointIn.ultrafilterTowerIn`, `SameReals.ultrafilterTowerIn` (hence through every `LastStep`), `ultrafilterTowerIn_iteration` (`CHIn`, `CSIterAllProper`, `AtStages S PreservesPPoints`), `souslinFree_ultrafilterTowerIn`.
- `CodingTowers.lean`: cell 10, Q T and Q S, with C2 and MR, MG, MB in one model. The preservation of P-points by the coding posets (Proposition Q) is `RandomGuess.preservesPPoints_codePoset` of `Wip/MillerModels/CodeUltra.lean`, not my formalisation of axioms-check-12.md 3.3 (it uses interpretations of names guessed on alternate intervals); the iteration is `exists_qSet_coding_pPoints` of `Wip/MillerModels/CodingModels.lean`.
- `BigFamilyTowers.lean`: cell 4 (big families), all four rows, with C2, MR, MG, MB.

Rows without a value of Tr at level lean that are compatible with r = aleph1 (needed for a tower), after this: cell 9 plain S, power T, power S; cell 11P all six. No model is recorded there with MR; they need one-bound localisation (cell 9: recombination, axioms-check-12.md 1.1) or the forcing with wide trees (11P).

## Stage 3: the rows with not Tr on paper only (gap.py, minus cells 7, 9, 10, 11P)
- **C. Cell 8 (R, no M): plain T, power T, plain S (3 rows).** Theorem K, axioms-6.md 2 and axioms-check-12.md 2; Cohen models. No tower method (non(M) = aleph1, u = aleph2). Independent of `Wip/TowerAutomorphisms`. Chosen first.
- **A. Cell 3 (R M, no D, no Hu): Q T, Q S, plain T, power T (4 rows).** Shelah-Steprans towers with ultrafilter posets, axioms-6.md 4.5, axioms-check-11.md 2. Needs the iteration of `Wip/TowerAutomorphisms` with free iterands.
- **B. Cell 5 (D Hu Me R M): plain T, power T (2 rows).** Theorem H, axioms-7.md, axioms-check-15.md: towers and Hechler reals. Needs the same iteration.
- **D. C-rows (no D, C Hu Me R M, no E, O): with Co, with not Co (2 rows).** axioms.md 3.4, axioms-3.md 3, axioms-check-5.md 2. Needs the same iteration.

Group C, plan. ZFC: a filtration of P(omega) of length omega2 by families of size aleph1, unions at limits, such that the members of each union below a set x have a countable cofinal set, together with cov(M) > aleph1, refutes Tr.

Group C, done (UTC 23 December 2026). Folder `lean/TopologyByExample/Wip/FilteredReals/`, each module built with `--wfail`; axioms propext, Classical.choice, Quot.sound.
- ZFC, nothing from Forcing: `Separation`, `PartialAutomorphism`, `Filtration`: `SetTheory.TracedFiltration`, `StoneCechRemainder.exists_homeomorph_not_map_of_tracedFiltration` (needs cov(M) > aleph1).
- `Internal`: `Forcing.TracedFiltrationIn`, `.exists_sentence`, `.univ_iff`, `.nonempty_consistentWithZFC`.
- `NontrivialRemainder` (imports OpenProblems, stands alone): `SetTheory.TracedFiltration.not_tr`, `Forcing.TracedFiltrationIn.not_tr` (hypothesis R).
- `CohenFiltration`: `tracedFiltrationIn_cohenAleph2` (ground model CH), `SameReals.tracedFiltrationIn`. `CohenModels`: `LastStep.tracedFiltrationIn`, `UniverseProfile.exists_cohen_tree_tracedFiltration (power)`: plain T and power T.
- `MildIterations`: `Book.tracedFiltrationIn` (CH, `Mild omega`), by induction on the stage. The coloured iterands of `SouslinFree/Preserve` give one set per colour. `SouslinFreeModel`: `UniverseProfile.exists_noSouslin_cohen_tracedFiltration`: plain S.
- `SouslinFreeModel.exists_ctm_noSouslin_noQSet_tracedFiltration` repeats about 60 lines of `SouslinFree/Model.exists_ctm_noSouslin_noQSet_cohen`, because that theorem hides its iteration. At integration the older theorem should be derived from the new one.
- Cell 8 power S is not covered: (E1) is open for countable supports (axioms-6.md 5.3).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.

## Task E, ZFC part done (ConvergentCompacta)
`Wip/ConvergentCompacta/`: `Traces` (principle `SequenceFreeNodes`, trace form), `Universe` (P + aleph1 < c => not I; IS => P; imports OpenProblems), `Internal` (sentence), `Bridge` (universe, certificate).
All built with --wfail; axioms propext, Classical.choice, Quot.sound. Plan: `i-fails-lean-plan.md`. Private helpers of `Forcing/IndependentSplitting/{Internal,Bridge}` are reached with `import all`.

## Task G: the ~Tr rows (2026-12-23)

- Task F (the sealing poset Q_T, Theorem P) is paused with nothing in Lean; resume from section 6 of `i-fails-lean-plan.md`.
- Finished: group D (C with Co, C with not Co and O). Files in `lean/TopologyByExample/Wip/MixedTowers/`.
- Design: `Code` extends `Tower.Code` by the set `T` of tower stages; the other (free) stages are arbitrary. Normal
  conditions contain with each free coordinate the last tower stage before it (`NormalAt.prev`). We use
  `T = limitStages`, all stages which are not successors. The order is Normal, Coding, Order, Chain, Formula, Meaning,
  Merge, Book, Exists, Dense, Amalgam, Pairs, Good, Follow, Step, Martin, Permutations, Automorphism, Fills, then the
  rows MartinRow and FillingRow.
- `Amalgam.amalgam` amalgamates any finite number of normal conditions with the same height and last stem. No blocks
  and no case distinction on the cofinality are needed (this simplifies axioms-check-5.md 2.3): the stems at all
  coordinates outside the common part are continued by the same stem `G`.
- `Fills.fillsRel_tower`: a tower stage keeps a filling family. `Fills.fillsRel_stages`: all stages fill if the free
  iterands do. `FillingRow.Filling.final_model` is the common end of the proofs in `Forcing/MixedIteration/Model.lean`
  and `Forcing/UniformisingRows/LargeTower.lean`; those two still have their own copies.
- To get another row with towers: choose the condition `A` in `Exists.exists_book` (definable, on free iterands), prove
  what the row needs, and take the automorphism from `Automorphism.nontrivialAutomorphismIn`.
- Open: group A (cell 3: Q T, Q S, plain T, power T) and group B (cell 5: plain T, power T).

## Task H (23 Dec 2026): the sealing poset Q_T and Theorem P, `Wip/SealingTrees`

All in a transitive model V; no `OpenProblems` import; all files build with `--wfail`; standard axioms only.
Demand, Kill (k1), Meet (deciding chains), Extend (X), Poset (conditions, k2, adding promises), Reach (O, R1, R3),
Step (Fits, IsBound, Rich, one step), Fusion, LowerBound (fusion theorem, total properness), Boxes (internal
compactness), Names (TraceSet, IsName, Free), Obstacles (P0 = `exists_free`, one step for a name = `NameRich.exists_box`),
Strong (`NameRich.exists_strong`, `tagged`, `exists_totallyProper`).

Changes against section 6 of i-fails-lean-plan.md:
- No CH. Reach(D,p,E): some a<omega1 such that every demand outside a with colours in E which p satisfies is satisfied by a
  q <= p in D of height <= a. The negation gives the set Z of (O) directly by separation.
- (R2) is not needed: P0 uses reachability only below p itself (`taller` keeps all colours of E free at all nodes).
- In P0 no fusion is needed: for each a<delta one trace misses all late beta (`exists_trace_not_late`).
- IsName is stated for a set of triples (q,(S,R)); `Selects V 𝒯 K B` replaces "hits delta" by any family B of boxes.
- `tagged`: conditions carry a parameter X, so that Q.P in K gives X in K (needed for `TotallyProper`).

Hypotheses still to be supplied by a user:
1. `Bounded V T` (Dom): from a real dominating a model containing T. Not proved in Lean.
2. `TraceSet`, `¬ Vanishing` for the traces at a branch: from `NoVanishingTracesIn` (translation of sequences).
3. `Selects` for K, and `IsName` for actual forcing names; then the iteration (iterand form, preservation).
4. The generic colouring makes A special: density of large heights is `exists_taller`; not written as a statement on V[G].

### Task H continued (`Wip/SealingTrees2`), stopped for the pull request
Families: hitting relations H, `traceSet_traces` (TraceSet for the traces of H), coherent families of boxes, `Catches` implies `Selects`.
Tables (any poset): `Yes`, `Coh`, `Coh.coherent` (possible boxes form a ground family), `exists_coh` (coherence is forced).
Next, not written: (a) variant of `exists_strong`: for every 𝒟 in K some d in K above q meets a box of B or has no extension
below which 𝒟 accumulates (use the dense set of conditions deciding this; its code comes from `exists_section_code`);
(b) IsName for {(q,x) : Coh and Yes at (X,q)} in the poset `tagged`; (c) `TracePreserving`, modelled on `RowPreserving`, and
its meaning in M[G] via `genericSubmodel` (table of a name: copy `LaverHitting.positive_submodel` with boxes instead of omega);
(d) not Vanishing from Catches applied to tails; (e) `Bounded` from a dominating real; (f) A is special in V[G].
