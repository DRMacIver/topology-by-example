# Lean plan: trivial automorphisms in cell 6B with an uncountable Q-set (rows T and S)

Both cases are now proved by
[`BranchingTower.exists_qSet_measured_automorphismsInduced true sh`](../../../lean/TopologyByExample/Forcing/AutomorphismModels/Silver/Slotted.lean).
The [construction](../topological-models/research.md#one-schedule-for-6bq-and-9q)
also covers 9Q. The following estimates and module names describe the original plan.

Mathematics: axioms-14.md sections 8-10 (section 10 is the final form), Report 29. Base: tr-cell10-lean-plan.md ("plan 10"; `Wip/MeasuredTrees`). Sizes are estimates in lines. READ = declaration read here; nothing was built for this plan.

**Target** (READ, `MeasuredModel/Final.lean`, with the last conjunct added):
`∃ N : CTM, (withQSet true true true false true true false sh).Holds N.carrier ∧ ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier`, for sh = false (T) and sh = true (S).

**Main decision.** Use the library's *two-sided* measured posets, not the one-sided Q(T, Y). Everything proved for them stays (values, points, Q-set, Souslin trees). Only (E) is missing, and it holds if x_l(j) begins with y_l|j for different reals y_l (axioms-14, 10.4).

## (a) Iterands and stages

Ground: L (GCH, diamond on cofinality omega1; for T a Souslin tree). Countable support, length omega2.

| Stage | Iterand |
|---|---|
| limit stages in a reaching set U1 | Silver forcing |
| limit stages in a disjoint reaching set U2 | MS (nearly fair measures), `measured h` of plan 10 |
| stages outside U1, U2 where the bookkeeping gives a set Y of indices | `D.poset _ omega_mem hY` (= `fullPoset`), D from the new ground family |
| further stages outside U1, U2, cofinally often | Laver forcing, `laverPoset` |
| row S only: tagged stages | the decoded Souslin trees (`withTrees`) |

No Laver real below the codes and no `treePoset` is needed. U1, U2 and the task stages are made disjoint as in `Forcing/SilverModels/FreeStages` (`exists_splitsFreeStages`, `exists_reaching_split`).

## (b) Facts needed for each iterand

(V) = `OneStepR` for the value tests with weights (section 1), over the ground points a_delta: gives s = aleph1, cov(M) = aleph1 and `Avoiding` at all stages. (P) = `StageSteps` (all points): Borel's conjecture. (E) = `KeepsEscape`: Tr. (S) = Souslin trees kept (row T). (C) = `Catching`, only on U2. Also `IsPicIn` and small names.

| | Silver | MS | measured poset | Laver | tree (S) |
|---|---|---|---|---|---|
| (V) | **new**, 300 | **new**, 500 after plan 10, part 5 | library proof, more general values | library proof, more general values | library (totally proper) |
| (P) | TrivialGluing | **new**, 400 | library (`KeepsPoints`) | TrivialGluing | TrivialGluing |
| (E) | library | plan 10, part 4 | **new**, 900 | `laverPoset_keepsEscape` | library |
| (S) | library | plan 10, part 4 | library | library (used in 6B T) | - |
| (C) | - | plan 10, part 4 | - | - | - |
| pic | library | plan 10, part 3 | library | library | library |

## 1. New files

1. **Weights as values (350, and about 60 changed lines in the library).** MS does not keep "narrow sets of points avoid K": it needs weights. No new kind of test is needed. Let a value at the place q be the code of a function v : P(q) -> multiples of eps_q, of total mass <= `width e q` in a test of rate e; a point p is the value 2 * (mass 1 at p); put `S q = {v : v(K_q) <= 1}`. Scaling is allowed inside N, so "all tests of N are good" is the condition (I) for all exponents c.
   * READ: `oneStepR_laver`, `exists_keepsAtR` and `oneStepR_values_of_settings` hold for an *arbitrary* sequence S. The restriction is in `Small.level`, `v < Num.P q`. Replace it by `v ∈ A e q`, A an increasing family of finite sets bounded by some V q. Then `gro (i + 1) = 4 * 2 ^ V i * gro i`, and `prod_le_of_tower` has to be read for V, a tower of fixed height over `Num.k i`. Places with `Num.P` (grep): States 12, Runs 2, Stages, StageArith, Start 1 each, Narrow 5, Tests 3; RandomKept/Admissible 4, Real 3.
   * These are library files. Work first on copies in Wip; the owner of the integration decides on the generalisation.
2. **Ground family (600).** Under CH: a_delta, K^delta, x_l as in axioms-11 Lemma 2.1, with K^delta_j large in *every* cone of the first j digits, x_l in K^l and y_l new. Pattern: `MeasuredModel/Stage.lean` and `Ground.lean`, `exists_recursion`. In place of `few`, `catch_`: K decreases modulo finite, and each narrow weight of the earlier reals has v(K_q) <= 1 for late q.
3. **`Valid` for narrow widths (250).** The library's `Avoiding` uses the width `s' = 2 ^ (k / 4)`. The tower gives only narrow widths (`width e` for all e), and more is not possible with omega1 steps. The uses of `s'` are in `CreatureQSet/{Params, Poset, Slaloms}`, `PointKept/{Threshold, Fix}`, `CreatureModel/Instance`. What is needed there is `(j+1) * D.W j`, which is narrow (`narrow_nodes`, `narrow_fix`); `Params.pow_le` has to be compared with a narrow width.
4. **`Avoiding` at every stage (150).** From (V) at the earlier stages: `suppliedR_base_of_supplied` (READ: its step may use the supply at that stage). It replaces `IsLocalizing`, which is false for MS.
5. **(E) for the measured posets (900).** axioms-14, 10.4 with axioms-11, 2.4 (b), for every N. Parts: sign function from cones (`BranchingTower/Separated.lean`, `exists_guesses`, as pattern); two promises do not contradict each other (`Creature.thin`, `Creature.colour`); the fusion of `CreatureQSet/{Thin, Homogeneous, Localize}`.
6. **MS: (V) (500), (P) (400).** (V): the good probability of plan 10, 5b-5e, with the event "a in a test" enlarged by "sum of v(K_q) from m_0 on > theta"; the mean of the weights over the candidates is a weight of N (Report 29, 2.1). One sequence of candidates serves for both. (P): `RandomPoint.lean` with the mass of a set of nodes in place of the measure.
7. **Silver: (V) (300).** `oneStep_of_finitelyDecisive` (READ) is for `OneStep`; the version for `OneStepR` is missing. `MeasuredModel/Bounded.lean` does not apply, since a rate has infinitely many tests of each order.
8. **Rows (450).** Mix, bookkeeping, `Prepared` with `Catching` in place of `Separable` (`automorphismsInducedIn_of_silver_of_catching`), values: Q-set `existsQSetIn_of_splitsAlong`; b, d, non(M) > aleph1 from Laver reals; s from `splittingNumberEqAleph1In_of_suppliedR`; Z from `borelIn_of_steps`.

Total: about 3900, after parts 3, 4 and 5 of plan 10 (about 2600 there).

## 2. Order

Independent of MS and of each other, can start now: **5** (with the cones as a hypothesis), **1**, **2**, **7**. Then 3, 4. Item 6 waits for plan 10, parts 3 and 5. Item 8 last.

## 3. Risks

1. **Item 5** is the mathematical risk: the two-sided form of (E) was proved in axioms-14, 10.4 only today and has no second reader. If it fails, the way out is the one-sided poset: change the clause `right`, then values, points and Q-set must be proved again (about 2500 more).
2. Item 1: `eventually_prod_sets_le` has to hold with `2 ^ V i` in place of `2 ^ Num.P i`. `Num.prod_le_of_tower` has the height of the tower as an argument, so I expect this to work with a larger height; not checked further.
3. Item 3 touches many files that other models use; keep the old theorems as special cases.
4. Item 6 inherits the main risk of plan 10, part 5.

This plan was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
