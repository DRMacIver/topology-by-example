/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoetherianBase.LargeAntichain

/-!
# Full-sized antichains in algebras of regular open sets

The trace and the tuple of local regular open sets provide two cardinal bounds.
One must be as large as the whole algebra. Either bound supplies the corresponding
family of pairwise incomparable regular open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.NoetherianBase

variable {X : Type} [TopologicalSpace X] {U : Set X}

theorem piSize_le_rho (U : Set X) : piSize U ≤ rho U := by
  obtain ⟨D, hd, he⟩ := pi_base U
  exact he.symm.trans_le (mk_le_mk_of_subset (show D ⊆ RO U from fun V hv ↦
    ⟨(hd.1 V hv).1.1, (hd.1 V hv).2⟩))

variable [RegularSpace X] [T1Space X]

theorem infinite_rho (hu : IsOpen U) (hi : U.Infinite) : ℵ₀ ≤ rho U :=
  (infinite_piSize hu hi).trans (piSize_le_rho _)

/-- The regular open algebra of any infinite regular open set contains an inclusion
antichain as large as the whole algebra. -/
theorem regular_open_antichain (hu : IsRegularOpen U) (hi : ℵ₀ ≤ rho U) :
    HasAntichain U (RO U) := by
  obtain ⟨G⟩ := exists_decomposition X
  by_cases h : rho U ≤ #(Set (G.trace U))
  · have hinf : ℵ₀ ≤ #(G.trace U) := by
      by_contra! hn
      have : Finite (G.trace U) := mk_lt_aleph0_iff.mp hn
      exact (show #(Set (G.trace U)) < ℵ₀ from mk_lt_aleph0).not_ge (hi.trans h)
    have hp : Packs U (G.trace U) := ⟨G.part U,
      fun i ↦ ⟨G.part_region hu i, inter_subset_left⟩, G.part_disjoint U⟩
    apply (hp.antichain hu hinf).smaller
    simpa only [mk_arrow, lift_id, mk_bool, mk_set, rho] using h
  · apply (G.tuple_antichain hu).smaller
    have hb := G.rho_bound U
    rw [mk_prod, lift_id, lift_id] at hb
    exact le_of_not_gt fun ht ↦ (mul_lt_of_lt hi (lt_of_not_ge h) ht).not_ge hb

/-- Obtain the requisite incomparable regular open sets, all nonempty. -/
theorem antichain_in (hu : IsRegularOpen U) (I : Type) (hi : ℵ₀ ≤ #I)
    (h : #I ≤ rho U) :
    ∃ f : I → Set X, (∀ i, Region (f i) ∧ f i ⊆ U) ∧ ∀ i j, f i ⊆ f j → i = j := by
  obtain ⟨f, hf, ht⟩ := (regular_open_antichain hu (hi.trans h)).smaller h
  have : Infinite I := aleph0_le_mk_iff.mp hi
  refine ⟨f, fun i ↦ ⟨⟨(hf i).1, ?_⟩, (hf i).2⟩, ht⟩
  obtain ⟨j, hj⟩ := exists_ne i
  exact ne_empty_iff_nonempty.mp fun he ↦ hj (ht _ _ (he ▸ empty_subset (f j))).symm

end TopologyByExample.NoetherianBase
