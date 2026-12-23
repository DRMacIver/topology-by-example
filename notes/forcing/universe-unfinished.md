# Universe properties: unfinished Lean work

This is a list of the Lean files on [properties of universes](universe-combinations.md) which stop before a
theorem about a row of the table. They are kept in `lean/TopologyByExample/Wip/`. Each file builds without `sorry`,
but **none of them settles a value, and no value of the table rests on them**. The arguments behind them are drafts in
[universe-principles](universe-principles/README.md); the letters are those of
[universe-properties.md](universe-properties.md), and "cells" are the values of the cardinal characteristics in
[universe-combinations.md](universe-combinations.md).

## The eight rows still open in Lean

`EightModels` is meant to give the eight remaining rows of the thirteen exact properties.

- `Iteration`: the final iteration. `exists_final_model` is conditional on `Solvable`.
- `Ground`: a ground model with the tree system, Borel codes, and the translation of properties into formulas.
  `Solvable` is not proved: the ultrafilter property must still be written as a formula, and the section property and
  localization must be proved after the ccc stages.
- `Trees`: the ultrafilter for the tree step.
- `Mixed`: the mixed iteration for the rows without Souslin trees.

See [the plan](universe-principles/eight-lean-plan.md), [the mixed iteration](universe-principles/eight-mixed-plan.md)
and the notebooks [ground](universe-principles/notebooks/eight-ground.md) and
[trees](universe-principles/notebooks/eight-trees.md).

## Fourteen further properties

| Property | Folders | What is there | What is missing |
|---|---|---|---|
| L fails | `PnAronszajn` | auxiliary results on chains | The three [covered-node models](../../lean/TopologyByExample/Forcing/PnRows/Rows.lean) now use thinning by blocks. The [Canjar variant](universe-principles/perfect-normality-18.md) still needs preservation of labelled unboundedness. |
| L fails | `CompactLSpaces2`, `GenericLSpace3` | the poset of a thin tree is proper and gives bounding extensions; catching with labels | the systems stay tight, a generic antichain, the iteration ([plan](universe-principles/l-fails-lean-plan.md)) |
| K | `PointFamilies3`, `PointFamilies4`, `CompactRows2` | the one-step mathematics for cells 4 and 9 | the internal sentence, the iterand and the rows ([plan](universe-principles/k-lean-plan.md), [notebook](universe-principles/notebooks/point-towers.md)) |
| N | `FilterLaver3`, `PermutedTrees`, `SealingTrees`, `SealingTrees2` | the poset for coding along the rows of a relation; kept Souslin trees | coding keeps the guess, then the iteration ([notebook](universe-principles/notebooks/filter-laver.md)) |
| A, B, J | `FarRelationRows6`, `JointFar3` | one poset adding free sequences for all splitting far relations of a model (`exists_stagePoset`) | the iterand built from it; then the conditional rows in `Forcing/FarRelationRows` hold ([plan](universe-principles/joint-far-lean-plan.md)) |
| J | `StepRows2`, `OneSidedLabels`, `BranchingTower6` | the one-sided label trees up to fusion | properness, localization, and that pairs are kept; cells 4 and 9 with a Q-set ([notebook](universe-principles/notebooks/step-rows.md)) |
| T, V | `CountableTightness4`, `CountableTightness5`, `HereditaryRows3`, `HereditaryRandom` | free or bounded sets, and towers, in further models | the supports for random reals, and the rows ([notebook](universe-principles/notebooks/joint-lean.md)) |
| I fails | `GoodnessModels`, `GoodnessModels2`, `GoodnessModels3` | the book of ultrafilters for a given setup | a setup with right guesses, and the last model ([plan](universe-principles/i-goodness-lean-plan.md)) |
| Mp, Al | `FanCriterion`, `FanCriterion2` | criteria for fans, and readings of names | the iterations ([notebook](universe-principles/notebooks/fan-criterion.md)) |
| Tr | `RandomAutomorphisms`, `RandomAutomorphisms2` | automorphisms after random reals over Martin's axiom | additivity for an automorphism which is not induced ([plan](universe-principles/tr-cell6-lean-plan.md)) |
| Tr | `MeasuredTrees`, `MeasuredEscape` | the poset of trees with nearly fair measures | fusion over a model, and that a real stays random ([plan](universe-principles/tr-cell10-lean-plan.md)) |
| Tr | `TrivialInPowerRows4`, `TrivialMillerQ`, `NarrowRows3` | kept systems of small sets | the one-step property for the remaining posets ([notebook](universe-principles/notebooks/trivial-power.md)) |
| Proper trees | `ProperTreeAxiom5` | a closed chain | the general case ([notebook](universe-principles/notebooks/pfa-tree.md)) |

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
