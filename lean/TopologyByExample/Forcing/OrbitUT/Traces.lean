/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitUT.Labels

/-!
# Gaps and traces on the coded club

The coding of a club preserves consecutive pairs. The coding of a tower
preserves eventual containment and exclusion on each trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.OrbitUT

open Set Filter TransitiveModel OrdinalCombinatorics

variable {C D : Set OmegaOne} {γ δ a b : OmegaOne}

theorem indexCode_subset : indexCode a ⊆ indexCode b ↔ a ≤ b := by
  have h := (isOrdinal_aleph1In.mem (spaceOmegaOneIso a).property).not_subset_iff_mem
    (isOrdinal_aleph1In.mem (spaceOmegaOneIso b).property)
  exact not_iff_not.mp (h.trans (spaceOmegaOneIso_mem_iff.trans not_le.symm))

private theorem indexCode_bot : indexCode ⊥ = ∅ := by
  refine (ZFSet.eq_empty _).mpr fun x hx ↦ ?_
  obtain ⟨i, rfl⟩ := exists_spaceOmegaOneIso_eq
    (isOrdinal_aleph1In.isTransitive _ (spaceOmegaOneIso ⊥).property hx)
  exact not_lt_bot (spaceOmegaOneIso_mem_iff.mp hx)

theorem zero_mem : ∅ ∈ codeSpaceClub D ↔ ⊥ ∈ D := by
  rw [← indexCode_bot]
  exact spaceOmegaOneIso_mem_codeSpaceClub_iff

theorem subclub : codeSpaceClub D ⊆ insert ∅ (codeSpaceClub C) ↔ D ⊆ insert ⊥ C := by
  have he (i) : indexCode i = ∅ ↔ i = ⊥ := by
    rw [← indexCode_bot]
    exact ⟨fun h ↦ spaceOmegaOneIso.injective (Subtype.ext h), fun h ↦ h ▸ rfl⟩
  constructor
  · intro h i hi
    exact (ZFSet.mem_insert_iff.mp (h (spaceOmegaOneIso_mem_codeSpaceClub_iff.mpr hi))).imp
      (he i).mp spaceOmegaOneIso_mem_codeSpaceClub_iff.mp
  · intro h i hi
    obtain ⟨i, rfl⟩ := exists_spaceOmegaOneIso_eq (codeSpaceClub_subset_aleph1In _ hi)
    exact ZFSet.mem_insert_iff.mpr
      ((h (spaceOmegaOneIso_mem_codeSpaceClub_iff.mp hi)).imp
        (he i).mpr spaceOmegaOneIso_mem_codeSpaceClub_iff.mpr)

theorem gap_iff : Gap (codeSpaceClub D) (indexCode γ) (indexCode δ) ↔
    γ ∈ D ∧ δ ∈ D ∧ γ < δ ∧ ∀ ξ ∈ D, γ < ξ → ¬ξ < δ := by
  unfold Gap indexCode
  rw [spaceOmegaOneIso_mem_codeSpaceClub_iff, spaceOmegaOneIso_mem_codeSpaceClub_iff,
    spaceOmegaOneIso_mem_iff]
  refine and_congr_right' (and_congr_right' (and_congr_right' ⟨?_, ?_⟩))
  · intro h ξ hξ hl hu
    exact h _ (spaceOmegaOneIso_mem_codeSpaceClub_iff.mpr hξ) (spaceOmegaOneIso_mem_iff.mpr hl)
      (spaceOmegaOneIso_mem_iff.mpr hu)
  · intro h ξ hξ hl hu
    obtain ⟨i, rfl⟩ := exists_spaceOmegaOneIso_eq (codeSpaceClub_subset_aleph1In _ hξ)
    exact h _ (spaceOmegaOneIso_mem_codeSpaceClub_iff.mp hξ) (spaceOmegaOneIso_mem_iff.mp hl)
      (spaceOmegaOneIso_mem_iff.mp hu)

variable {A : OmegaOne → Set ℕ} {W : Set ℕ}

theorem reads_iff {P : Prop} : Reads (codeOmegaOneTower A) (indexCode a) (indexCode b)
    (codeSetNat W) P ↔ ∀ᶠ m in atTop, m ∈ A b \ A a → (m ∈ W ↔ P) := by
  unfold Reads indexCode
  rw [apply_codeOmegaOneTower, apply_codeOmegaOneTower, eventually_atTop]
  constructor
  · rintro ⟨k, hk, h⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    refine ⟨k, fun m hm h' ↦ zfNat_mem_codeSetNat_iff.symm.trans ?_⟩
    exact h _ (zfNat_mem_omega m) (zfNat_subset_iff.mpr hm)
      (zfNat_mem_codeSetNat_iff.mpr h'.1) (mt zfNat_mem_codeSetNat_iff.mp h'.2)
  · rintro ⟨k, h⟩
    refine ⟨_, zfNat_mem_omega k, fun m hm h' hp hn ↦ ?_⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact zfNat_mem_codeSetNat_iff.trans (h m (zfNat_subset_iff.mp h')
      ⟨zfNat_mem_codeSetNat_iff.mp hp, mt zfNat_mem_codeSetNat_iff.mpr hn⟩)

theorem selects_iff : Selects (codeOmegaOneTower A) (indexCode γ) (indexCode δ)
    (indexCode a) (indexCode b) (codeSetNat W) ↔ SelectsInterval A γ δ a b W := by
  simp only [Selects, reads_iff, iff_true, iff_false, SelectsInterval]

end TopologyByExample.Forcing.OrbitUT
