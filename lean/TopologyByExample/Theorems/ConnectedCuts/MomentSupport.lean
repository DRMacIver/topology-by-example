/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.BooleanCube
public import TopologyByExample.Theorems.ConnectedCuts.Restriction
public import TopologyByExample.Theorems.ConnectedCuts.Fill
import Mathlib.Data.Finset.Max

/-!
# Support and descriptive complexity of the moment space

A nonzero function of finite support has a persistent nonzero moment.
Choose a support point whose set of nonzero basis coordinates is maximal.
The corresponding monomial detects precisely this point of the support.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Moment

theorem full_finFree : FinFree full := by
  classical
  intro f hf hfin
  by_contra hn
  have hne : hfin.toFinset.Nonempty := by
    obtain ⟨x, hx⟩ := Function.ne_iff.mp hn
    exact ⟨x, hfin.mem_toFinset.mpr hx⟩
  obtain ⟨a, ha, hmax⟩ := hfin.toFinset.exists_max_image (fun x ↦ x.support.card) hne
  obtain ⟨m, hm⟩ := exists_initial a
  obtain ⟨N, hN⟩ := mem_full.mp hf a.support.card
  let n := max N m
  have hm' : a ∈ (initial n).property.toFinset :=
    (initial n).property.mem_toFinset.mpr (initial_mono (le_max_right _ _) hm)
  have hv := hN n (le_max_left _ _) a.support le_rfl
  rw [atStage, sumOn_apply, Finset.sum_eq_single_of_mem a hm'] at hv
  · apply hfin.mem_toFinset.mp ha
    simpa only [mono_eq, ite_eq_left (Finset.Subset.refl _), mul_one] using hv
  · intro x _ hxa
    rw [mono_eq]
    by_cases hx : f x = 0
    · rw [hx, zero_mul]
    have hn' : ¬a.support ⊆ x.support := by
      intro h
      have he := Finset.eq_of_subset_of_card_le h (hmax x (hfin.mem_toFinset.mpr hx))
      exact hxa (support_injective he.symm)
    rw [ite_eq_right hn', mul_zero]

theorem space_finFree : FinFree space := full_finFree.restrict

theorem full_FSigmaDelta : IsFSigmaDeltaSet (full : Set Full) := by
  apply IsFSigmaDeltaSet.of_closed
    (fun k N : ℕ ↦ {f : Full | ∀ n ≥ N, Vanish f k n})
  · intro k N
    have he : {f : Full | ∀ n ≥ N, Vanish f k n} =
        ⋂ n ≥ N, ⋂ s : Finset ℕ, ⋂ _ : s.card ≤ k, {f | atStage n s f = 0} := by
      ext f
      simp only [Set.mem_iInter, Set.mem_ofPred_eq, Vanish]
    rw [he]
    exact isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦
      isClosed_iInter fun s ↦ isClosed_iInter fun _ ↦
        isClosed_eq (sumOn_continuous _ _) continuous_const
  · exact fun _ ↦ Iff.rfl

theorem space_FSigmaDelta : IsFSigmaDeltaSet (space : Set Bits) :=
  restriction_FSigmaDelta full_FSigmaDelta

end Moment

end TopologyByExample.ConnectedCuts.Boolean
