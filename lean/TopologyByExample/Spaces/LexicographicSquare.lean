/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Order.IsLUB
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.Separation

/-!
# The lexicographically ordered unit square

The lexicographically ordered unit square is `[0, 1] × [0, 1]` with the lexicographic order,
`(a, b) < (c, d)` iff `a < c`, or `a = c` and `b < d`, and the order topology. It is compact,
connected, first countable and Hausdorff, but not separable: the vertical open segments
`{x} × (0, 1)` are uncountably many pairwise disjoint nonempty open sets. In particular it is
not second countable and not metrizable.

We represent it as `unitInterval ×ₗ unitInterval`, Mathlib's lexicographic product of two copies
of `unitInterval`, with the topology `Preorder.topology` and an `OrderTopology` instance (the same
setup as Mathlib's `Counterexamples/SeparableNotSecondCountable.lean` uses for `ℝ ×ₗ Bool`).
Mathlib already gives `Lex (unitInterval × unitInterval)` its linear order and bounded order, and
no topology, so the order topology can be put on it without a diamond; every topological fact is
then a fact about the order topology, and Mathlib's results on order topologies apply directly.
(The factors carry their usual subspace topology, which is their order topology; it is used only
to obtain countable cofinal sequences in `unitInterval`.)

Compactness comes from Mathlib's instance `compactSpace_of_completeLinearOrder` once we show that
a lexicographic product of complete linear orders is a complete linear order. That, and the other
general facts about lexicographic products used here, are in `TopologyByExample.Theorems.ProdLex`.

## Main definitions

* `TopologyByExample.LexicographicSquare`: the type `unitInterval ×ₗ unitInterval`, with the
  order topology.

## Main statements

* `TopologyByExample.LexicographicSquare.exists_completeLinearOrder_orderTopology`
* `TopologyByExample.LexicographicSquare.instFirstCountableTopology`
* `TopologyByExample.LexicographicSquare.not_countableChainCondition`
* `TopologyByExample.LexicographicSquare.not_separableSpace`
* `TopologyByExample.LexicographicSquare.instCompactSpace`
* `TopologyByExample.LexicographicSquare.instLindelofSpace`
* `TopologyByExample.LexicographicSquare.instT2Space`
* `TopologyByExample.LexicographicSquare.instConnectedSpace`
* `TopologyByExample.LexicographicSquare.not_secondCountableTopology`
* `TopologyByExample.LexicographicSquare.not_metrizableSpace`

## Separation axioms

* `TopologyByExample.LexicographicSquare.not_perfectlyNormalSpace`: the lexicographic square is not
  perfectly normal.

## References

* L. A. Steen and J. A. Seebach, *Counterexamples in Topology*, Example 48.

## Tags

lexicographic order, order topology, unit square, separable, first countable, compact

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

/-! ### The lexicographically ordered unit square -/

/-- The unit interval is uncountable. -/
instance instUncountableUnitInterval : Uncountable unitInterval := by
  rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_Icc_real zero_lt_one]
  exact Cardinal.aleph0_lt_continuum

/-- The lexicographically ordered unit square: `[0, 1] × [0, 1]` with the lexicographic order
and (via `TopologyByExample.LexicographicSquare.instTopologicalSpace`) its order topology. -/
abbrev LexicographicSquare : Type := unitInterval ×ₗ unitInterval

namespace LexicographicSquare

/-- The lexicographic square carries the order topology. -/
instance instTopologicalSpace : TopologicalSpace LexicographicSquare := Preorder.topology _

/-- The topology of the lexicographic square is its order topology. -/
instance instOrderTopology : OrderTopology LexicographicSquare := ⟨rfl⟩

/-- The lexicographic square is first countable. -/
instance instFirstCountableTopology : FirstCountableTopology LexicographicSquare :=
  ProdLex.firstCountableTopology

/-- The lexicographic square is the order topology of a complete linear order. -/
theorem exists_completeLinearOrder_orderTopology :
    ∃ o : CompleteLinearOrder LexicographicSquare, letI := o; OrderTopology LexicographicSquare :=
  ⟨ProdLex.instCompleteLinearOrder, instOrderTopology⟩

/-- The lexicographic square does not satisfy the countable chain condition: the vertical open
segments `{x} × (0, 1)` are uncountably many pairwise disjoint nonempty open sets. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  obtain ⟨b, hb₀, hb₁⟩ := exists_between (show (0 : unitInterval) < 1 from zero_lt_one)
  exact ProdLex.not_countableChainCondition hb₀ hb₁

/-- The lexicographic square is not separable: the vertical open segments `{x} × (0, 1)` are
uncountably many pairwise disjoint nonempty open sets. -/
theorem not_separableSpace : ¬SeparableSpace LexicographicSquare := fun _ ↦
  not_countableChainCondition countableChainCondition_of_separableSpace

/-- The lexicographic square is compact, being a complete linear order with the order topology. -/
instance instCompactSpace : CompactSpace LexicographicSquare := inferInstance

/-- The lexicographic square is Lindelöf, being compact. -/
instance instLindelofSpace : LindelofSpace LexicographicSquare := inferInstance

/-- The lexicographic square is Hausdorff, as is every order topology. -/
instance instT2Space : T2Space LexicographicSquare := inferInstance

/-- The lexicographic square is connected, being a densely ordered complete linear order with the
order topology. -/
instance instConnectedSpace : ConnectedSpace LexicographicSquare where
  toNonempty := inferInstance

/-- The lexicographic square is not second countable, since it is not separable. -/
theorem not_secondCountableTopology : ¬SecondCountableTopology LexicographicSquare :=
  fun _ ↦ not_separableSpace inferInstance

/-- The lexicographic square is not metrizable: a compact metrizable space is second countable. -/
theorem not_metrizableSpace : ¬MetrizableSpace LexicographicSquare :=
  fun _ ↦ not_secondCountableTopology inferInstance

/-! ### Perfect normality -/

/-- The lexicographic square is not perfectly normal: a Lindelöf perfectly normal space is
hereditarily Lindelöf, hence satisfies the countable chain condition, which the lexicographic
square does not. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace LexicographicSquare := fun _ ↦
  have := hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
    (X := LexicographicSquare)
  not_countableChainCondition countableChainCondition_of_hereditarilyLindelofSpace

end LexicographicSquare

end TopologyByExample
