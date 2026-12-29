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
preparation adds generic patterns, and a countable support iteration of length `ω₂` then
follows them. At each coordinate a *guide* names a set of conditions closed under
intersection, and the next condition is chosen from it. If every order used satisfies
`CaptureWide.Guides`, the iteration has the countable chain condition, and `ℵ₁` meagre sets
cover the reals. Each new sequence through suitable finite alphabets of the ground model
lies, from some point on, in a sequence of short lists. This page says how to
use the iteration for further models.

## A new model

`Capture/Models/QSetNoTree` is a complete example, in two short theorems.

1. **Ground.** `CaptureWide.graph_ground` starts from diamond and `2 ^ ℵ₁ = ℵ₂`. It gives
   the set `X` of reals to protect, the space `S` of its finite configurations, the data
   for coding and prediction, and a calendar of all requests.
2. **Requests.** Say what an order must do for a request by a `CaptureWide.Task`. For fans
   give a `FanTask` `R` and use `R.task`. Then choose a `CaptureIteration.Requirement`: a
   formula, uniform in all transitive models, saying which families of guides are accepted.
   Prove `CaptureWide.Service` for these two. Its field `choose` finds an accepted family,
   and `read` recovers from any accepted family an order with the properties in
   `CaptureWide.Response`. Both work over one extension by a proper part of the iteration, of
   which only `CaptureWide.Prefix` is known. The task concerns the subsets of
   `Plan.requests`, which code functions on `ω` and subsets of `ω₁`. There are always
   requests about trees as well, and `Response.tree` asks that each be resolved. Use
   `joint _ trees` with `treeChoice_exists` and `TreeChoice.read`, as in `graph_service`.
3. **Iteration.** `Service.rules` gives `CalendarRules`. Then `CalendarRules.model` is a
   universe with every request answered, `cov(ℳ) = ℵ₁`, localisation for one bound and no
   Souslin tree. It also gives `𝔠 ≤ ℵ₂`. The proof of `CalendarRules.outcomes` works
   for every generic extension. See `Capture/Models/Joint` for uses of `CaptureResult`
   after a further collapse, forcing with a tree or adding a random real.
4. **Values.** `profile_holds` gives the values of all thirteen properties from four more
   facts: `𝔟 > ℵ₁`, the value of `𝔰 = ℵ₁`, an uncountable Q-set and the failure of Borel's
   conjecture. If the requests are answered by fans, `FanRuns.not_bounding` is the first.
   `CalendarRules.history` and `CalendarRules.history_columns` do this for the two tasks
   used so far. The second takes the splitting as a hypothesis, `SplitCuts`, which is the
   subject of the last section below.

## A new order

Prove `CaptureWide.Guides` for it. The theorems `Guides.fan`, `Guides.tree` and
`Guides.cone` are the proofs for fans of filters, trees with countable levels, and positive
Borel sets of tuples from `X`. There are four fields.

* `cover`: the conditions are nonempty sets ordered by inclusion, and the guides cover them.
* `small`: each guide is nonempty and has at most `𝔠` members.
* `ccc`: the countable chain condition.
* `transfer`: over every larger preparation some order with the same guides satisfies
  `GoodOrder`. This contains the estimates for one step and is most of the work.

Then use the order in a task, and prove `Service` as in step 2 for a requirement which
accepts its guides.

## Keeping a small splitting family

`ColumnSetup.prepare` chooses all the ground data from diamond and `2 ^ ℵ₁ = ℵ₂`. This
includes a matrix `ColumnSetup.signs`, whose rows split every infinite set of the final model.
Unlike the rest, this part is proved for one requirement, `ColumnSetup.requirement`. A further
order or task means changing `columnTask`, `column_service` and `ColumnGuides`, with its lemmas
`of_test` and `lift` and the theorem `exists_named_signed`. Then two things are needed for
`splitCuts_of_steps`.

* A `StepKind`, with one uniform formula for the certificates of the guides and one for the
  labels of names, and a proof that labelled names exist at every step.
* A proof that this kind `Solves` every step, that is, a `StepColumn` for names which read its
  formulas. It asks for the chain condition, for labels at each guide, and for the inequality
  `respects` at the height of a countable elementary submodel. The last field
  `crosses` says that the signs pass to the next stage, or that the guides in the submodel
  cover the order.

The theorems `fan_solves`, `cone_solves` and `tree_solves` treat the three orders, and
`Solves.orElse` combines them. Then `ColumnSetup.history` gives the final model, as in
`Capture/Models/SignedNoTree`.

## Where to look

* `Frame`: the set `X`, configurations of its points, Borel tests on them, names for tests,
  and the preparation.
* `Interface`: guides, tasks and services, that is, most of the declarations named above.
* `Iteration`: guided iterations, quotients and projections. `Iteration/Wide` has the
  iteration which chooses between several orders at a coordinate.
* `Localize`: short lists of values for new bounded sequences.
* `Steps`: fans, positive cones and trees, and their transfer to larger preparations.
* `Signs`: polynomials in signs, labels of names, and the preservation of splitting.
* `Mixed`: the second iteration, which adds antichains to all trees at once and leaves
  `2 ^ ℵ₁` large.
* `Models`: the resulting universes.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/
