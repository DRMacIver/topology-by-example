# Lean proofs of the eight capture models

26 December 2026

All eight assignments of the [table of universes](../universe-combinations.md) which
use these constructions are proved in Lean. Each theorem below is in the namespace
`TopologyByExample.Forcing.UniverseProfile` and proves `Realised` for the full
profile of thirteen properties.

| Assignment | Theorem | Module below [`Forcing/Capture/Models`](../../../lean/TopologyByExample/Forcing/Capture/Models/) |
|---|---|---|
| 2 power T | `realised_capture_power` | `Trees` |
| 2 power S | `realised_capture_power_noTree` | `PowerPlainNoTree`, from `Mixed/Final/Models` |
| 2 plain T | `realised_capture_plain` | `Trees` |
| 2 plain S | `realised_capture_plain_noTree` | `PowerPlainNoTree`, from `Mixed/Final/Models` |
| 2 $Q$ T | `realised_capture_qset` | `Trees` |
| 2 $Q$ S | `realised_capture_qset_noTree` | `QSetNoTree` |
| 6 $Q$ T | `realised_capture_random_qset` | `Trees` |
| 6 $Q$ S | `realised_signed_qset_noTree` | `SignedNoTree` |

To build a further model start from
[`Forcing/Capture`](../../../lean/TopologyByExample/Forcing/Capture.lean). Its opening
comment lists the steps, what has to be proved about a new forcing order, and which theorems
then give the final universe and its thirteen values.

## From the written arguments to the modules

Module names are relative to
[`Forcing/Capture`](../../../lean/TopologyByExample/Forcing/Capture/).

| Written argument | Modules |
|---|---|
| [Supports](supports.md) | `Frame/Patterns`, `Iteration/Basic`, `Iteration/Pure`, `Localize` |
| [Local orders and guides](guides.md) | `Frame/Base`, `Frame/Formula`, `Steps/Fan` |
| [The points of $U$](vertices.md) | `Frame/Vertices`, `Frame/Start`, `Frame/Configurations` |
| [Coding the subsets of a $Q$-set](coding.md) | `Frame/Base`, `Iteration/Schedule`, `Steps/Wide` |
| [Handling one tree at a time](extensions.md) | `Steps/Branch`, `Steps/Cone`, `Iteration/Projection`, `Localize`, `Steps/Wide` |
| [Antichains in all trees at once](promises.md), [their iteration](towers.md), [alignment](alignment.md) | `Mixed` |
| [One random real](one-random.md) | `Signs/Small/Model` |
| [Polynomials](polynomials.md), [signs](signs.md) | `Signs/Small` |
| [Labels](labels.md), [transfer](transfer.md) | `Signs/Germs`, `Signs/Letters`, `Signs/Models`, `Signs/Guided`, `Signs/Stages` |

## How the last model keeps the splitting number small

The model for 6 $Q$ S is the iteration for 2 $Q$ S with different ultrafilters at the
nodes of its fans, and with all the guides chosen to respect a matrix of signs from the
ground model. This matrix splits every infinite set of the final model. The proof takes a
countable elementary submodel and the row of signs at its height, and shows by induction on
the stages in the submodel that no polynomial named there exceeds its bound at this row.

* **Stages.** `Signs/Stages/AllStages` is the induction. Limit stages are in `LimitPasses`.
  At a successor either the step passes the signs on, or the guides in the submodel cover
  the order. The second case is in `CoveredStep`, and `SuccessorPasses` combines the two.
* **One step.** `StepColumn` asks for labels of the names at each guide, for the inequality
  which carries a bound from the names to their labels, and for one of the two cases just
  described. The three orders have separate proofs in `FanStep`, `ConeStep` and `TreeStep`.
* **Arithmetic in the submodel.** The three proofs use that the tests in the submodel are
  closed under arithmetic (`SectionTests`, `ModelArithmetic`). Fans need this also for codes
  of names (`NameArithmetic`).
* **Conclusion.** `splitCuts_of_steps` in `AllCuts` combines these at every cut, and
  `ColumnSetup.history` gives the model.

This note was written by Codex (OpenAI's AI model) and rewritten by Claude (Anthropic's AI
model), both working under the direction of David R. MacIver.
