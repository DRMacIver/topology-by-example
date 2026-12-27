/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerPowers
public import TopologyByExample.Axioms.RothbergerTower
public import TopologyByExample.Theorems.QSetExtent

/-!
# The Q-set hypothesis above the first uncountable tower number

Rothberger's theorem lets the cardinal bound on Q-sets apply to the
codes of every chain when the tower number exceeds ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers

open Set Cardinal PsiPartitions CardinalCharacteristics

/-- Relative Fσ witnesses give the relative Gδ formulation by complementation. -/
theorem qSet_of_relative {T : Set Bits} (h : IsQSubset T) : QSet T := by
  intro S
  obtain ⟨F, hf, he⟩ := h (Subtype.val '' (Sᶜ : Set T)) (image_subset_iff.mpr
    fun x _ ↦ x.property)
  have hS : S = ⋂ n, (Subtype.val ⁻¹' (F n) : Set T)ᶜ := by
    ext x
    have he' : x ∈ Sᶜ ↔ x.val ∈ ⋃ n, F n ∩ T := by
      rw [← he]
      exact Subtype.val_injective.mem_set_image.symm
    simpa only [mem_compl_iff, not_not, mem_iInter, mem_preimage, mem_iUnion,
      mem_inter_iff, x.property, and_true, not_exists] using not_iff_not.mpr he'
  rw [hS]
  exact IsGδ.iInter_of_isOpen fun n ↦ ((hf n).preimage continuous_subtypeVal).isOpen_compl

theorem largeQ_of_high_tower (h : 𝔱 ≠ ℵ₁) : LargeQ := by
  have hp : ℵ₁ < pseudoIntersectionNumber :=
    lt_of_le_of_ne aleph_one_le_pseudoIntersectionNumber
      fun he ↦ h (pseudoIntersectionNumber_eq_aleph_one_iff_towerNumber_eq.mp he.symm)
  have hc : #canonical.increments.codes = ℵ₁ := by
    rw [canonical.increments.cardinality_codes, OmegaOne, mk_toType, Ordinal.card_omega]
  exact ⟨_, fun h ↦ aleph0_lt_aleph_one.not_ge (hc.ge.trans h.le_aleph0),
    qSet_of_relative (isQSubset_of_lt_pseudoIntersectionNumber (hc.trans_lt hp))⟩

theorem canonical_bad_of_ch (h : continuum.{0} = ℵ₁) : ¬NormalSpace canonical.increments.Space :=
  fun hn ↦ no_largeQ_of_ch h (canonical.largeQ_of_normal hn)

end TopologyByExample.GammaTowers
