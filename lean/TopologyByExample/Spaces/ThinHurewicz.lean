/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Spaces.SpikedHurewiczSet
public import TopologyByExample.Theorems.SelectionImages
public import TopologyByExample.Theorems.CountableCompactSubsets
import TopologyByExample.Theorems.TinyBundle014

/-!
# A thin set of reals with the Hurewicz property in all finite powers

Use the set of size 𝔟 chosen in the spiked examples. It contains no nonempty
perfect subset, so every compact subset is countable. The finite power
selection property also holds after adding the countable sets of spikes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample

open CardinalCharacteristics SelectionPrinciples

namespace ThinHurewicz

open SpikedHurewiczSet

/-- The chosen subset of the real line with its subspace topology. -/
abbrev Space : Type := ↥hurewiczSet

/-- The size used in the bounding scale construction. -/
theorem size : #Space = boundingNumber :=
  ScaleSets.exists_real_hurewicz_finite_powers_not_sigmaCompact.choose_spec.1

/-- The bounding number is uncountable. -/
theorem uncountable : ¬Countable Space := by
  intro h
  have hle : #Space ≤ ℵ₀ := mk_le_aleph0
  rw [size] at hle
  exact (aleph_one_le_iff.mp aleph_one_le_boundingNumber).not_ge hle

instance : Infinite Space := by
  have : Uncountable Space := not_countable_iff.mp uncountable
  infer_instance

/-- The finite powers have the Hurewicz property. -/
theorem omegaHurewicz : OmegaHurewicz Space := spec.1

/-- The only compact subsets are countable. -/
theorem compactSetsCountable : CompactSetsCountable Space := by
  intro K hk
  have he := ScaleSets.exists_real_hurewicz_finite_powers_not_sigmaCompact.choose_spec.2.2.2
  have h : (Subtype.val '' K : Set ℝ).Countable := by
    by_contra hu
    obtain ⟨P, hp, hP, hs⟩ := exists_perfect_nonempty_of_isClosed_of_not_countable
      (hk.image continuous_subtypeVal).isClosed hu
    exact hP.ne_empty (he P hp (hs.trans (image_subset_iff.mpr fun x _ ↦ x.property)))
  exact (h.preimage Subtype.val_injective).mono (subset_preimage_image _ _)

/-- This example has size ℵ₁ precisely when the bounding number is ℵ₁. -/
theorem size_aleph_one : #Space = aleph 1 ↔ boundingNumber = aleph 1 := by
  rw [size]

/-- When 𝔟 is ℵ₁ and CH fails, the example has size below the continuum. -/
theorem small (hb : boundingNumber = aleph 1) (hc : ¬continuum.{0} = aleph 1) :
    #Space < continuum := by
  rw [size, hb]
  exact lt_of_le_of_ne aleph_one_le_continuum (Ne.symm hc)

/-- CH forces this uncountable set to have size continuum. -/
theorem not_small (hc : continuum.{0} = aleph 1) : ¬ #Space < continuum := by
  rw [size, hc]
  exact aleph_one_le_boundingNumber.not_gt

end ThinHurewicz

open SpikedSet

/-- Adding countably many points to a nonempty subspace preserves the finite power
Hurewicz property. -/
theorem SpikedSet.omegaHurewicz {M ι : Type*} [TopologicalSpace M] [Countable ι]
    {A : Set M} [Nonempty A] {d : ι → M × ℝ} (h : OmegaHurewicz A) :
    OmegaHurewicz (Space A d) := by
  let f : Option ι → A → Space A d
    | none => base
    | some i => fun _ ↦ added i
  refine h.of_countable_images f ?_ fun y ↦ ?_
  · rintro (_ | i)
    · change Continuous (base : A → Space A d)
      unfold base
      fun_prop
    · exact continuous_const
  obtain ⟨a | i, rfl⟩ := surjective_cover y
  · exact ⟨none, a, rfl⟩
  · exact ⟨some i, Classical.arbitrary A, rfl⟩

namespace SpikedHurewiczSet

/-- Adding the isolated points preserves the finite power Hurewicz property. -/
theorem isolated_omegaHurewicz : OmegaHurewicz Isolated :=
  SpikedSet.omegaHurewicz ThinHurewicz.omegaHurewicz

/-- Adding the dense set preserves the finite power Hurewicz property. -/
theorem dense_omegaHurewicz : OmegaHurewicz Dense :=
  SpikedSet.omegaHurewicz ThinHurewicz.omegaHurewicz

end SpikedHurewiczSet

end TopologyByExample
