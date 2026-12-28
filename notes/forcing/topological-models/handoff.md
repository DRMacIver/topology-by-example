# Continuing the forcing experiments

Continue on `codex/topological-universe-models`, stacked on
[PR 1776](https://github.com/DRMacIver/topology-by-example/pull/1776)
at `a0bf2c0975`. This is a research checkpoint. The main library imports
the completed proofs. The two [narrow validity modules](narrow-valid.md)
build separately under `Wip`. Everything needed to resume is on the branch.

## What has been checked

Read the [property key](../universe-properties.md) and [101-row matrix](matrix.md).
The unit of the first question is one exact profile and one further property.

| Conclusion | Count | Required evidence |
|---|---:|---|
| Implied | 108 | The profile and the opposite sign violate checked rules |
| Refuted | 491 | The profile and the positive sign violate checked rules |
| Independent | 309 | Two models of the same exact profile with opposite signs |
| Independent with an additional hypothesis | 2 | The positive witnesses start with a supercompact cardinal |
| One sign known | 338 | One model, including three conditional positive witnesses |
| Neither sign known | 166 | No witness recorded for either sign |

The two conditional independence results are J and Tr for
`realised_largeTowerNumber_tree`. The total is **910 of 1,414**,
or **908** without those two. The [column counts](../universe-properties.md#the-state-of-the-calculation)
show where the 504 gaps are. A fresh model in a column with one sign known
is useful precisely when it supplies the missing sign or additional joint information.

The broader [SAT calculation](basis.md) gives 220 prime implicates on the
27 variables and a minimum equivalent set of 47 clauses. They admit 55,216
total assignments. Only five have a single simultaneous model witness so
far. The clause computation and projection are external to Lean. The
Lean checks cover the original statements used as input. The
[implication audit](../universe-implications.md) and
[equation search](../universe-functions.md) keep informal evidence separate.

## Reproduce the calculation

Use the pinned toolchain and cached Mathlib as in [the Lean guide](../../../docs/agents/lean.md).
Run these from the repository root. On a fresh checkout fetch the Mathlib
cache before building. On a machine with limited resources run the Lean
build, lint and catalogue checks sequentially.

```sh
uv sync
(cd lean && lake exe cache get && lake build --wfail)
(cd lean && lake lint -- --no-build TopologyByExample TopologyByExample.OpenProblems TopologyByExample.StudyCertificates)
uv run python -m topology_by_example.catalogue universe-profiles universe-interpretations universe-rules universe-joint
uv run python -m topology_by_example.universes matrix
uv run python -m topology_by_example.universes matrix --row realised_all_large_noTree --csv
uv run python -m topology_by_example.universes basis
uv run python -m topology_by_example.universes implications --level lean
uv run pytest tests/test_universe_rows.py -n 0
```

Expect 101 exact profile claims, 90 interpretation claims, 315 signed
rules and 1,009 joint model claims. Each record must use the same existential
witness for all of its signs. In [the theorem table](../universe-theorems.yaml)
use `profiles` with Boolean arguments for a family and `project` for a
projection within the existential. Preserve the ground hypotheses. See
[verification](../../../docs/verification.md) for what the checker elaborates.
The [matrix code](../../../src/topology_by_example/universe_matrix.py)
returns a derivation or the named witnesses. Regenerate the displayed matrix
after a change and review any counts that change. In particular, an allowable
completion of a partial record gives no new witness.

## Forcing interfaces worth reusing

* Keep the certified description of an iterand separate from the property
  needed in the extension. `Iterand.exists_spec_of_property` and
  `TreePoset.Uniform.of_sentence` package the choices. Use
  `Preservation/Power.lean` for the common ccc cardinal arithmetic.
  [CaptureResult](../../../lean/TopologyByExample/Forcing/Capture/Models/Result.lean)
  retains the intermediate model, so [joint applications](../../../lean/TopologyByExample/Forcing/Capture/Models/Joint.lean)
  can read several facts from the same construction.
* Split the ground recursion from the combinatorics of a single stage.
  [StageData](../../../lean/TopologyByExample/Forcing/MeasuredModel/Stage.lean)
  has constructors `exists_cover` and `exists_stageData`.
  [exists_isBase_of](../../../lean/TopologyByExample/Forcing/MeasuredModel/Ground.lean)
  runs the recursion with a definable stage predicate and the proof of
  eventual avoidance. `exists_isBase_few` gives the old individual slalom
  bound to uniformising towers. Requiring it of every base would prevent
  using the tagged slaloms below.
* Use [table_row_of_rate](../../../lean/TopologyByExample/Forcing/TestSystems/TableRow.lean)
  for weighted tests. The [decisive step](../../../lean/TopologyByExample/Forcing/MeasuredQSet/Decisive.lean)
  works for every finitely decisive order. Its Silver instance is
  `MeasuredQSet.oneStepR_finitelyDecisive (Silver.silver_finitelyDecisive hw) he hi hJ hz`.
  Avoid copying a separate fusion or table proof for each order.
* Consult the [research notes](research.md) for earlier constructions,
  including the separation, compact point, covering and uniformising tower
  arguments. Check the actual declarations before following older plans.

## Two concrete next proofs

### Refined splitting in 1S

The [branch argument](branch-limits.md) gives a short list of lemmas
to connect. Start by generalising `EfimovSpace/PairStage.lean` so that
the old ultrafilter can live in a smaller model. Reuse the existing 5S
construction. The desired row is `realised_all_large_noTree` with C2 and RS.
RS implies TS and hence the missing negative sign for B. The model for
1QS already exists. The 1S model is still a target.

### Trivial automorphisms in 6BQT and 6BQS

Both targets are the existential in the [6BQ plan](../universe-principles/tr-cell6BQ-lean-plan.md)
with the stated value of `sh`. Neither is registered. The following
updates supersede the estimates in that plan.

1. Items 1 and 2 have a shared construction.
   [Slots.exists_ground](../../../lean/TopologyByExample/Forcing/MeasuredModel/Slots/Ground.lean)
   provides an ordinary base with `Ground.tagged` and
   [Ground.separated](../../../lean/TopologyByExample/Forcing/MeasuredModel/Slots/Separation.lean).
   Distinct reals eventually vote for different digit positions. One
   extra position encodes the prefix used to separate finite sets of
   labels. In [slit](../../../lean/TopologyByExample/Forcing/MeasuredModel/Slots/Digits.lean)
   a tag excludes its own value as well as values carrying that digit.
   This is needed for the tagged bound.
2. Item 3 needs the [narrow validity change](narrow-valid.md).
   Retain the original wide bound for the Capture arguments that use it.
3. Item 4 is the next independent lemma to try. Deduce
   `Avoiding W d (functions V U)` for a narrow `d` from a supplied family
   of base systems. Follow the submodel selection in
   [SuppliedRates/Splitting](../../../lean/TopologyByExample/Forcing/SuppliedRates/Splitting.lean)
   with the pair of the slalom S and `primSet`. This gives an arithmetic
   submodel N containing both, an index δ and `GoodR`. Rewrite
   `valueTests` using agreement on the first uncountable ordinal.
   Apply `MeasuredQSet.free_of_goodR`, then
   [Free.eventually_subset](../../../lean/TopologyByExample/Forcing/MeasuredQSet/Free.lean)
   with the family independent of i and w given by
   `H i q w = {v | v < Num.P q ∧ ZFSet.pair (zfNat q) (zfNat v) ∈ S}`.
   Arithmeticity should follow from `PointKept.ar_of_mem`, the size
   bound from the slice of S, and stabilization from constancy in w.
   Fix a sufficiently late i and apply `IsBase.misses_slalom` to every
   later function, using `mem_functions` for its values. Feed the
   result into [suppliedR_base_of_supplied](../../../lean/TopologyByExample/Forcing/SuppliedRates/Base.lean),
   whose step hypothesis already supplies the family at the current stage.
   This route avoids assuming localization for measured trees.
4. Item 5 uses [Separated.keepsEscape](../../../lean/TopologyByExample/Forcing/CreatureQSet/Escape/Separation.lean).
   For item 6 use [stageSteps_measured](../../../lean/TopologyByExample/Forcing/MeasuredTrees/Rates/Points.lean)
   and [oneStepR_measured_values](../../../lean/TopologyByExample/Forcing/MeasuredTrees/Rates/Values.lean).
   Item 7 is the finitely decisive step above.
5. Item 8 still requires the common iteration. Use
   [Prepared.of_reaching](../../../lean/TopologyByExample/Forcing/AutomorphismModels/Silver/Prepared.lean)
   with the scheduled Silver, measured tree, Laver, measured Q-set and
   optional Souslin tree stages. Check the exact profile, C2 and Tr
   together for each value of `sh` before registering either model.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
