/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.TinyBundle005
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin013

/-!
# `TopologyByExample.Theorems.TinyBundle026`

Antichain bundle of 2 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CardinalityTransfers
section _Consolidated_001

/-!
# Cardinal upper bounds under constructions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
open Cardinal
namespace TopologyByExample
universe u
variable {X Y : Type u}

private theorem aleph0_le_two_power_continuum : ℵ₀ ≤ (2 : Cardinal.{u}) ^ 𝔠 :=
  aleph0_le_continuum.trans (cantor 𝔠).le

/-- Finite sums preserve the upper cardinal bound. -/
theorem cardinalityAtMostTwoToContinuum_sum (hX : CardinalityAtMostTwoToContinuum X)
    (hY : CardinalityAtMostTwoToContinuum Y) : CardinalityAtMostTwoToContinuum (X ⊕ Y) := by
  unfold CardinalityAtMostTwoToContinuum at *
  rw [mk_sum, lift_id, lift_id]
  exact (add_le_add hX hY).trans_eq (add_eq_self aleph0_le_two_power_continuum)

/-- Finite products preserve the upper cardinal bound. -/
theorem cardinalityAtMostTwoToContinuum_prod (hX : CardinalityAtMostTwoToContinuum X)
    (hY : CardinalityAtMostTwoToContinuum Y) : CardinalityAtMostTwoToContinuum (X × Y) := by
  unfold CardinalityAtMostTwoToContinuum at *
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' hX hY).trans_eq (mul_eq_self aleph0_le_two_power_continuum)

/-- Countable powers preserve the upper cardinal bound. -/
theorem cardinalityAtMostTwoToContinuum_power (hX : CardinalityAtMostTwoToContinuum X) :
    CardinalityAtMostTwoToContinuum (ℕ → X) := by
  unfold CardinalityAtMostTwoToContinuum at *
  rw [mk_arrow, mk_nat, lift_aleph0, lift_uzero]
  calc
    #X ^ ℵ₀ ≤ (2 ^ 𝔠) ^ ℵ₀ := power_le_power_right hX
    _ = 2 ^ 𝔠 := by rw [← power_mul, continuum_mul_aleph0]

/-- Adding a point preserves the upper cardinal bound. -/
theorem cardinalityAtMostTwoToContinuum_option (hX : CardinalityAtMostTwoToContinuum X) :
    CardinalityAtMostTwoToContinuum (Option X) := by
  unfold CardinalityAtMostTwoToContinuum at *
  rw [mk_option]
  exact (add_le_add hX (one_le_aleph0.trans aleph0_le_two_power_continuum)).trans_eq
    (add_eq_self aleph0_le_two_power_continuum)

/-- Open extensions preserve the upper cardinal bound. -/
theorem cardinalityAtMostTwoToContinuum_openExtension
    (hX : CardinalityAtMostTwoToContinuum X) :
    CardinalityAtMostTwoToContinuum (OpenExtension X) :=
  cardinalityAtMostTwoToContinuum_option hX

/-- Closed extensions preserve the upper cardinal bound. -/
theorem cardinalityAtMostTwoToContinuum_closedExtension
    (hX : CardinalityAtMostTwoToContinuum X) :
    CardinalityAtMostTwoToContinuum (ClosedExtension X) :=
  cardinalityAtMostTwoToContinuum_option hX

/-- Adjoining the point at infinity preserves the upper cardinal bound. -/
theorem cardinalityAtMostTwoToContinuum_onePoint (hX : CardinalityAtMostTwoToContinuum X) :
    CardinalityAtMostTwoToContinuum (OnePoint X) :=
  cardinalityAtMostTwoToContinuum_option hX

/-- The discrete real line has continuum cardinality. -/
theorem discreteReals_cardinalityContinuum : CardinalityContinuum (WithDiscreteTopology ℝ) := by
  unfold CardinalityContinuum
  rw [mk_congr (WithTopology.equiv ℝ ⊥), mk_real]

/-- The first uncountable ordinal has cardinality at most continuum. -/
theorem omegaOne_cardinal_le_continuum : #OmegaOne ≤ 𝔠 := by
  change #(Ordinal.ToType (Ordinal.omega 1)) ≤ 𝔠
  rw [mk_toType, Ordinal.card_omega]
  exact aleph_one_le_continuum

/-- The first uncountable ordinal satisfies the upper chart bound. -/
theorem omegaOne_cardinalityAtMostTwoToContinuum : CardinalityAtMostTwoToContinuum OmegaOne :=
  omegaOne_cardinal_le_continuum.trans (cantor 𝔠).le

end TopologyByExample
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CountableExtentEmbeddings
section _Consolidated_002

/-!
# Countable extent and closed embeddings

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology
namespace TopologyByExample

/-- Countable extent passes to closed subspaces. -/
theorem countableExtent_of_isClosedEmbedding {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hf : IsClosedEmbedding f)
    (hY : ∀ s : Set Y, ¬ s.Countable → ∃ y, AccPt y (𝓟 s)) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  apply countableExtent_iff.2
  intro s hs hd
  have hc := countableExtent_iff.1 hY (f '' s) (hf.isClosedMap s hs)
    (hd.image hf.isEmbedding.isInducing)
  exact countable_of_injective_of_countable_image hf.isEmbedding.injective.injOn hc

/-- An uncountable discrete closed subspace obstructs countable extent. -/
theorem not_countableExtent_of_uncountable_closed_discrete {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [DiscreteTopology X] [Uncountable X]
    {f : X → Y} (hf : IsClosedEmbedding f) :
    ¬ ∀ s : Set Y, ¬ s.Countable → ∃ y, AccPt y (𝓟 s) := by
  intro h
  have hc := countable_of_countableExtent (countableExtent_of_isClosedEmbedding hf h)
  exact not_countable hc

/-- An uncountable particular-point space does not have countable extent. -/
theorem ClosedExtension.not_countableExtent_of_discrete {X : Type*}
    [TopologicalSpace X] [DiscreteTopology X] [Uncountable X] :
    ¬ ∀ s : Set (ClosedExtension X), ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
  not_countableExtent_of_uncountable_closed_discrete ClosedExtension.isClosedEmbedding_some

/-- The Ellentuck space does not have countable extent. -/
theorem Ellentuck.not_countableExtent :
    ¬ ∀ s : Set Ellentuck, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  intro h
  have hF := countableExtent_of_isClosedEmbedding
    Ellentuck.isClosed_oddSupersets.isClosedEmbedding_subtypeVal h
  have hc := countableExtent_iff.1 hF _ Ellentuck.isClosed_relativeChoices
    (isDiscrete_iff_discreteTopology.2 inferInstance)
  have hcount := hc.to_subtype
  exact Cardinal.aleph0_lt_continuum.not_ge
    (Ellentuck.continuum_le_relativeChoices.trans Cardinal.mk_le_aleph0)

end TopologyByExample
end

end _Consolidated_002
