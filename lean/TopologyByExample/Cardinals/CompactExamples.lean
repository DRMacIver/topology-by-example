/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.CompactNumbers
public import TopologyByExample.Cardinals.LeafBundle001

/-!
# Compact cofinality on the rationals and on Baire space

The two spaces have the same compact cofinality, but their compact covering
numbers differ. Bounded boxes are cofinal in the compact subsets of Baire space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal Topology TopologicalSpace Filter

namespace TopologyByExample.Cardinals

open CardinalCharacteristics

/-- The compact subsets of the rationals have cofinality 𝔡. -/
theorem compactCofinality_rationals : compactCofinality ℚ = dominatingNumber := by
  rw [compactCofinality, Standard.cof_compacts_rationals,
    max_eq_right (aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber)]

private theorem bounded_box (K : Set (ℕ → ℕ)) (hk : IsCompact K) :
    ∃ f : ℕ → ℕ, K ⊆ Iic f := by
  choose f hf using fun i : ℕ ↦
    (hk.image (continuous_apply i)).finite_of_discrete.bddAbove
  exact ⟨f, fun _ hx i ↦ hf i (mem_image_of_mem _ hx)⟩

private theorem dominating_le_covering :
    dominatingNumber ≤ compactCoveringNumber (ℕ → ℕ) := by
  have h := aleph0_le_compactCoveringNumber (ℕ → ℕ)
  obtain ⟨C, hc, hcov, hm⟩ := (compactCoveringNumber_le_iff h).mp le_rfl
  choose f hf using fun K : C ↦ bounded_box K.val (hc _ K.property)
  refine le_trans (b := #(range f)) (IsDominating.dominatingNumber_le ?_)
    (mk_range_le.trans hm)
  intro g
  obtain ⟨K, hk, hg⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ g : g ∈ ⋃₀ C)
  exact ⟨_, mem_range_self (f := f) ⟨K, hk⟩, Eventually.of_forall (hf ⟨K, hk⟩ hg)⟩

/-- A pointwise cofinal family of bounds gives a cofinal family of compact boxes. -/
theorem compactCofinality_baire : compactCofinality (ℕ → ℕ) = dominatingNumber := by
  have hd := aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber
  refine le_antisymm ((compactCofinality_le_iff hd).mpr ?_)
    (dominating_le_covering.trans (compactCoveringNumber_le_compactCofinality _))
  obtain ⟨D, hD, hco⟩ := Standard.pointwise_cofinal ℕ
  refine ⟨Iic '' D, ?_, ?_, mk_image_le.trans hD⟩
  · rintro _ ⟨f, _, rfl⟩
    exact isCompact_pi_infinite fun i ↦ (finite_Iic (f i)).isCompact
  intro K hk
  obtain ⟨g, hg⟩ := bounded_box K hk
  obtain ⟨f, hf, hgf⟩ := hco g
  exact ⟨_, mem_image_of_mem _ hf, hg.trans (Iic_subset_Iic.mpr hgf)⟩

/-- The compact covering number of Baire space is 𝔡. -/
theorem compactCoveringNumber_baire : compactCoveringNumber (ℕ → ℕ) = dominatingNumber :=
  le_antisymm ((compactCoveringNumber_le_compactCofinality _).trans_eq
    compactCofinality_baire) dominating_le_covering

end TopologyByExample.Cardinals
