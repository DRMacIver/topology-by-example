# Lean proofs of the eight capture models

All eight assignments of the [table of universes](../universe-combinations.md) which
use these constructions are proved in Lean. Each theorem below is in the namespace
`TopologyByExample.Forcing.UniverseProfile` and proves `Realised` for the full
profile of thirteen properties.

| Assignment | Theorem | Module |
|---|---|---|
| 2 power T | `realised_capture_power` | [`Models/Trees`](../../../lean/TopologyByExample/Forcing/Capture/Models/Trees.lean) |
| 2 power S | `realised_capture_power_noTree` | [`Mixed/Final/Models`](../../../lean/TopologyByExample/Forcing/Capture/Mixed/Final/Models.lean) |
| 2 plain T | `realised_capture_plain` | [`Models/Trees`](../../../lean/TopologyByExample/Forcing/Capture/Models/Trees.lean) |
| 2 plain S | `realised_capture_plain_noTree` | [`Mixed/Final/Models`](../../../lean/TopologyByExample/Forcing/Capture/Mixed/Final/Models.lean) |
| 2 $Q$ T | `realised_capture_qset` | [`Models/Trees`](../../../lean/TopologyByExample/Forcing/Capture/Models/Trees.lean) |
| 2 $Q$ S | `realised_capture_qset_noTree` | [`Models/QSetNoTree`](../../../lean/TopologyByExample/Forcing/Capture/Models/QSetNoTree.lean) |
| 6 $Q$ T | `realised_capture_random_qset` | [`Models/Trees`](../../../lean/TopologyByExample/Forcing/Capture/Models/Trees.lean) |
| 6 $Q$ S | `realised_signed_qset_noTree` | [`Models/SignedNoTree`](../../../lean/TopologyByExample/Forcing/Capture/Models/SignedNoTree.lean) |

To build a further model start from
[`Forcing/Capture`](../../../lean/TopologyByExample/Forcing/Capture.lean). Its opening
comment lists the steps, what has to be proved about a new forcing order, and which theorems
then give the final universe and its thirteen values.

## From the written arguments to the modules

Module names are relative to
[`Forcing/Capture`](../../../lean/TopologyByExample/Forcing/Capture/), unless they begin with `Forcing`.

| Written argument | Modules |
|---|---|
| [Supports](supports.md) | `Frame/Patterns`, `Iteration/Basic`, `Iteration/Pure`, `Localize` |
| [Local orders and guides](guides.md) | `Frame/Base`, `Frame/Formula`, `Interface/Guides`, `Steps/Fan`; the orders themselves are in `Forcing/FanOrder` |
| [The points of $U$](vertices.md) | `Frame/Vertices`, `Frame/Start`, `Frame/Configurations` |
| [Coding the subsets of a $Q$-set](coding.md) | `Frame/Base`, `Iteration/Schedule`, `Iteration/Wide` |
| [Handling one tree at a time](extensions.md) | `Steps/Branch`, `Steps/Cone`, `Iteration/Projection`, `Iteration/Wide`, `Localize`, `Interface` |
| [Antichains in all trees at once](promises.md), [their iteration](towers.md), [alignment](alignment.md) | `Mixed` |
| [One random real](one-random.md) | `Forcing/OneRandomReal/Model` |
| [Polynomials](polynomials.md), [signs](signs.md) | `Signs/Certificates`, `Signs/Polynomials`, `Signs/Projections`, `Signs/Choices`, `Signs/SignedGuides` |
| [Labels](labels.md), [transfer](transfer.md) | `Signs/Germs`, `Signs/Letters`, `Signs/Exams`, `Signs/Guided`, `Signs/Stages` |

## How the last model keeps the splitting number small

The model for 6 $Q$ S is the iteration for 2 $Q$ S with different ultrafilters at the
nodes of its fans, and with all the guides chosen to respect a matrix of signs from the
ground model. This matrix splits every infinite set of the final model. The proof takes a
countable elementary submodel and the row of signs at its height, and shows by induction on
the stages in the submodel that no polynomial named there exceeds its bound at this row.

* **Stages.** `BookModel.passesAt` in `Signs/Stages/AllStages` is the induction. It starts with
  `BookModel.passesAt_zero`, and limit stages are `BookModel.limit` in `LimitPasses`.
  At a successor either the step passes the signs on, or the guides in the submodel cover
  the order. The second case is `BookModel.covered` in `CoveredStep`, and
  `BookModel.passesAt_succ` in `SuccessorPasses` combines the two.
* **One step.** `StepColumn` asks for labels of the names at each guide, for the inequality
  which carries a bound from the names to their labels, and for one of the two cases just
  described. The three orders have separate proofs, `fan_solves` in `FanStep`, `cone_solves`
  in `ConeStep` and `tree_solves` in `TreeStep`.
* **Arithmetic in the submodel.** The three proofs use that the tests in the submodel are
  closed under arithmetic (`SectionTests`, `ModelArithmetic`). Fans need this also for codes
  of names (`NameArithmetic`).
* **Conclusion.** `splitCuts_of_steps` in `AllCuts` combines these at every proper cut.
  `SplitCuts.final` passes to the final model, because an infinite set there already belongs
  to an earlier cut. `ColumnSetup.history` gives the model.

## Approaches which do not work

* *One countable-support iteration.* It loses localization at the first limit of cofinality $\omega$; see [the separate note](short-iteration.md).
* *Tree steps without extra vertices.* Without the orders $\Theta_{i,n}$ and the vertex steps two chain conditions fail. (a) A tree step gives a model $V[G_S]$ in which $L\times Q_m$ has to be ccc, where $Q_m$ is the algebra of
  Borel subsets of $X^m$ modulo small sets. It is only known that $L$ is ccc, and a Souslin tree need not stay Souslin after forcing with $Q_m$. (b) With $\aleph_1$ guides the pattern order is not ccc, so
  at a limit of cofinality $\omega_1$ one cannot bound the witnesses for all levels and at the same time close the countable family of cuts. The [choice rule](extensions.md#choosing-a-step) with extra vertices avoids both,
  and it does not assume that $Q_m$ keeps arbitrary Souslin trees.
* *One random real over 2 $Q$ S,* for 6 $Q$ S. It gives $\mathfrak s=\aleph_1$ ([details](details.md#one-random-real-makes-the-splitting-number-small)), but nothing shows that Souslin's hypothesis stays.
* *The mixed iteration over 2 $Q$ T,* for the $Q$ rows without a tree. It adds subsets of $\omega_1$ which no coding step treats.
* *Treating the patterns as countably closed.* The union of countably many patterns can differ from a given pattern at infinitely many places. Work instead over a generic for the patterns above the cut, where the prefix is still ccc and
  countable sets are old.
* *The powers $J^n$ as an ordinary first step.* Two conditions with the same guide must have a common strengthening with that guide, uniformly, and incompatible trees have none. `Iteration/Basic/Seed` lets each
  letter of the guide be a condition of a dense set.

Five statements which look harmless are false, and formal versions of the induction have to avoid them.

1. *The ultrafilters of the model with one more vertex lie in the model without it.* The extra vertex is a new real.
2. *A set splits all infinite sets* (or a sign is balanced on all sequences), without reference to a model. The inequality is only for sequences inside the model at the cut.
3. *Counts are fixed between the model before the reals and the model at the cut.* Reals are added in between.
4. *The recipe of a segment above a cut $\delta>0$ lies in the ground model.* It lies in the model at the cut.
5. *Localization with no extra vertices suffices.* The step with positive Borel sets needs it for every number $n$ of extra vertices.

This note was written by Codex (OpenAI's AI model) and rewritten by Claude (Anthropic's AI
model), both working under the direction of David R. MacIver.
