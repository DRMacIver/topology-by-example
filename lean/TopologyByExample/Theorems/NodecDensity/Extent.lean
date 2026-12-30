/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecDensity.Meagre
public import TopologyByExample.Theorems.RigidTraces.Hereditary
public import TopologyByExample.Operators.KolmogorovQuotient

/-!
# Counting points and distinguishability classes below the bounding number

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecDensity

open Cardinal CardinalCharacteristics KolmogorovQuotient

variable {X : Type*} [TopologicalSpace X] [SeparableSpace X]

/-- An uncountable subspace cannot have countable extent. -/
theorem small [T2Space X] {Y : Type*} [TopologicalSpace Y] {e : Y → X}
    (hb : ¬ boundingNumber = ℵ₁) (hn : NodecSpace X) (he : IsEmbedding e)
    (hc : ∀ D : Set Y, ¬ D.Countable → ∃ y, AccPt y (𝓟 D)) : Countable Y := by
  have hu : (range e).Countable := by
    by_contra hu
    obtain ⟨D, hd, ht, he'⟩ := thin hb hu
    apply he'
    refine ((RigidTraces.small_preimage hn he hc D ht).image e).mono fun _ hx ↦ ?_
    obtain ⟨y, rfl⟩ := hd hx
    exact ⟨y, hx, rfl⟩
  have := hu.to_subtype
  exact (Equiv.ofInjective e he.injective).symm.surjective.countable

theorem countable [T2Space X] (hb : ¬ boundingNumber = ℵ₁) (hn : NodecSpace X)
    (hc : ∀ D : Set X, ¬ D.Countable → ∃ y, AccPt y (𝓟 D)) : Countable X :=
  small hb hn .id hc

/-- In an R₁ space countability holds up to indistinguishability. -/
theorem quotient [R1Space X] (hb : ¬ boundingNumber = ℵ₁) (hn : NodecSpace X)
    (hc : ∀ D : Set X, ¬ D.Countable → ∃ y, AccPt y (𝓟 D)) :
    Countable (SeparationQuotient X) := by
  have : SeparableSpace (SeparationQuotient X) :=
    SeparationQuotient.surjective_mk.denseRange.separableSpace SeparationQuotient.continuous_mk
  by_contra he
  obtain ⟨D, -, hd, hu⟩ := thin hb (show ¬ (univ : Set (SeparationQuotient X)).Countable from
    fun h ↦ he (countable_univ_iff.mp h))
  apply hu
  have ht := RigidTraces.small_preimage hn (show IsEmbedding (@id X) from .id) hc _
    (isInducing_mkSection.isNowhereDense_image hd)
  exact countable_of_injective_of_countable_image mkSection_injective.injOn ht

end TopologyByExample.NodecDensity
