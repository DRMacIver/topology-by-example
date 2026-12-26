/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Models.QSetNoTree
public import TopologyByExample.Forcing.Capture.Models.SignedNoTree

/-!
# Building a universe with the wide iteration

The modules below `Forcing/Capture` build a model in two steps. A countably closed
preparation adds generic patterns, and an iteration of length `ω₂` then follows them.
At each coordinate a *guide* limits the choice of the next condition to one member of a
family closed under intersection. This gives the countable chain condition, short lists
of possible values for each new real, and a covering of the reals by `ℵ₁` meagre sets.
Everything else depends on the orders used at the single coordinates. This page says what
has to be proved about them.

## A new model

1. **Ground.** `CaptureWide.graph_ground` and `CaptureWide.ColumnSetup.prepare` start from
   diamond and `2 ^ ℵ₁ = ℵ₂`. They give the set `X` of reals to protect, the space `S` of
   its finite configurations and a calendar of all requests.
2. **Requests.** An `A : CaptureIteration.Requirement` is a formula, uniform in all
   transitive models, saying which families of guides answer a request. Prove
   `CaptureWide.Service M X S Z A R`. Its two main fields concern one extension by a
   prefix of the iteration, of which only `CaptureWide.Prefix` is known: `choose` finds a
   family answering the request, and `read` recovers from any accepted family an order
   with the properties in `CaptureWide.Response`.
3. **Iteration.** `Service.rules` gives `CalendarRules`. Then `CalendarRules.model` is the
   final universe with every request answered, and `CalendarRules.outcomes` states this
   for every generic extension.
4. **Values.** `CalendarRules.history` and `CalendarRules.history_columns` compute all
   thirteen values of the profile. Copy the last ten lines of
   `Capture/Models/QSetNoTree` to get a theorem `realised_…`.

The orders available for step 2 are fans over ultrafilters (`GoodOrder.fan`), positive
sets of configurations (`GoodOrder.cone`) and trees with marked levels
(`GoodOrder.tree`). A new order needs a proof of `GoodOrder`.

## Keeping a small splitting family

The rows of the matrix `ColumnSetup.signs` split every infinite set of the final model if
each step respects them. For a new kind of step provide two things.

* `StepKind`: a uniform formula recognizing the names chosen at the step.
* `StepColumn`: labels for the names at each guide, with the inequality `respects` for
  the signs at the height of a countable elementary submodel.

Then `splitCuts_of_steps` proves the splitting at every cut of the iteration, and
`ColumnSetup.history` gives the final model. The theorems `FanColumn.stepColumn`,
`ConeColumn.stepColumn` and `TreeColumn.stepColumn` treat the three orders above.

## Where to look

* `Frame`: configurations of points, Borel tests on them, and names for tests.
* `Iteration`: the preparation, guided iterations, quotients and projections.
* `Localize`: short lists of values for new reals.
* `Steps`: fans, positive cones and trees, and the choice between them at a coordinate.
* `Signs`: polynomials in signs, labels of names, and the preservation of splitting.
* `Mixed`: the second iteration, which adds antichains to all trees at once and leaves
  `2 ^ ℵ₁` large.
* `Models`: the resulting universes.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/
