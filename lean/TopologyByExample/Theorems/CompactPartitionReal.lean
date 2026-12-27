/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPartitionNumber
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.NumberTheory.Real.Irrational
import TopologyByExample.Theorems.PolishSpacesOrderDim
import TopologyByExample.Theorems.PolishSpacesZeroDimChar

/-!
# Compact partitions of the line

A compact partition of Baire space can be transferred to the irrationals.
Assigning the rationals injectively to the same parts preserves compactness.
This gives a compact partition of the whole real line of the same size.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.CompactPartitions

open CardinalCharacteristics

universe u

variable {X : Type u}

/-- Extend a compact partition across a complementary set admitting
an injection into the labels. -/
theorem extend {K : Type*} [TopologicalSpace K] {B : Set K}
    {p : B → X} (hp : ∀ x, IsCompact (p ⁻¹' {x})) (j : (Bᶜ : Set K) ↪ X) :
    ∃ q : K → X, (∀ t : B, q t = p t) ∧ (∀ t : (Bᶜ : Set K), q t = j t) ∧
      ∀ x, IsCompact (q ⁻¹' {x}) := by
  classical
  let q (t : K) := if h : t ∈ B then p ⟨t, h⟩ else j ⟨t, h⟩
  have hb (t : B) : q t = p t := dite_eq_left t.property
  have hc (t : (Bᶜ : Set K)) : q t = j t := dite_eq_right t.property
  refine ⟨q, hb, hc, fun x ↦ ?_⟩
  have hj : (j ⁻¹' {x}).Subsingleton :=
    fun _ hu _ hv ↦ j.injective ((show j _ = x from hu).trans (Eq.symm hv))
  have he : q ⁻¹' {x} =
      Subtype.val '' (p ⁻¹' {x}) ∪ Subtype.val '' (j ⁻¹' {x}) := by
    ext t
    constructor
    · intro h
      by_cases ht : t ∈ B
      · exact Or.inl ⟨⟨t, ht⟩, (hb ⟨t, ht⟩).symm.trans h, rfl⟩
      exact Or.inr ⟨⟨t, ht⟩, (hc ⟨t, ht⟩).symm.trans h, rfl⟩
    rintro (⟨z, hz, rfl⟩ | ⟨z, hz, rfl⟩)
    · exact (hb z).trans hz
    · exact (hc z).trans hz
  rw [he]
  exact ((hp x).image continuous_subtypeVal).union
    (hj.finite.isCompact.image continuous_subtypeVal)

/-- The irrationals are homeomorphic to Baire space. -/
theorem irrational_homeomorph :
    Nonempty (↥{x : ℝ | Irrational x} ≃ₜ (ℕ → ℕ)) := by
  let B := {x : ℝ | Irrational x}
  have : Nonempty B := dense_irrational.nonempty.to_subtype
  have : PolishSpace B := IsGδ.setOfPred_irrational.polishSpace
  have hd : Dense Bᶜ := by
    have h : Dense (range ((↑) : ℚ → ℝ)) := Rat.denseRange_cast
    exact h.mono fun _ hx hi ↦ hi hx
  have : NowhereLocallyCompactSpace B :=
    ⟨fun _ hk ↦ interior_eq_empty dense_irrational hd hk⟩
  have : EmbeddableInRealLine B := ⟨Subtype.val, IsEmbedding.subtypeVal⟩
  have : ZeroDimensionalSpace B :=
    PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional
  exact PolishSpaces.nonempty_homeomorph_baireSpace_of_nowhereLocallyCompact_zeroDimensional_polish

/-- At or above the compact partition number the real line admits a
partition indexed by the given set, each part compact. -/
theorem exists_real (h : lift.{u} compactPartitionNumber ≤ #X) :
    ∃ p : ℝ → X, ∀ x, IsCompact (p ⁻¹' {x}) := by
  obtain ⟨p, hp⟩ := compactPartitionNumber_le_iff.mp h
  obtain ⟨e⟩ := irrational_homeomorph
  let B := {x : ℝ | Irrational x}
  have hb : (Bᶜ : Set ℝ).Countable :=
    (countable_range ((↑) : ℚ → ℝ)).mono fun _ hx ↦ by_contra hx
  have ha : ℵ₀ ≤ compactPartitionNumber := aleph0_lt_boundingNumber.le.trans
    (boundingNumber_le_dominatingNumber.trans dominatingNumber_le_compactPartitionNumber)
  obtain ⟨j⟩ : Nonempty ((Bᶜ : Set ℝ) ↪ X) := by
    apply lift_mk_le'.mp
    simpa using (lift_le.{u}.mpr ((mk_le_aleph0_iff.mpr hb.to_subtype).trans ha)).trans h
  obtain ⟨q, -, -, hq⟩ := extend (p := p ∘ e) (fun x ↦ e.isCompact_preimage.mpr (hp x)) j
  exact ⟨q, hq⟩

end TopologyByExample.CompactPartitions
