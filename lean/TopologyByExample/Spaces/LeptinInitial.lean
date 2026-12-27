/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinCharacter
public import TopologyByExample.Theorems.Collectionwise

/-!
# Nested tests at the first uncountable cardinal

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

variable {I J : Type}

/-- At size ℵ₁ the countable tests admit a cofinal chain. -/
theorem initial (h : #I = ℵ₁) :
    ∃ C : OmegaOne → Set I, Monotone C ∧ CofinalTests (range C) := by
  obtain ⟨e⟩ := Cardinal.eq.mp (omega_size.trans h.symm)
  refine ⟨fun a ↦ e '' Iic a, fun _ _ h ↦ image_mono (Iic_subset_Iic.mpr h),
    forall_mem_range.mpr fun a ↦ (OmegaOne.countable_Iic a).image e, fun K hk ↦ ?_⟩
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (hk.image e.symm)
  exact ⟨_, mem_range_self a, fun i hi ↦
    ⟨e.symm i, ha (mem_image_of_mem e.symm hi), e.apply_symm_apply i⟩⟩

theorem first_weight [Countable J] [Nonempty J] (h : #I = ℵ₁) :
    Cardinals.weight (Power I J) = ℵ₁ := by
  obtain ⟨C, _, hc⟩ := initial h
  exact le_antisymm (weight_upper J aleph0_lt_aleph_one.le hc (mk_range_le.trans omega_size.le))
    (h.symm.trans_le (density_lower.trans (Cardinals.density_le_weight _)))

theorem monotone [Finite J] (hi : #I = ℵ₁) : MonotonicallyNormalSpace (Power I J) := by
  classical
  let := Fintype.ofFinite J
  obtain ⟨C, hm, hc⟩ := initial hi
  let W (x : Power I J) (a : OmegaOne) := window x Finset.univ (C a)
  have h (x : Power I J) (U : Set (Power I J)) (ho : IsOpen U) (hx : x ∈ U) :
      ∃ a, W x a ⊆ U := by
    obtain ⟨R, A, ha, hs⟩ := small (ho.mem_nhds hx)
    obtain ⟨_, ⟨a, rfl⟩, he⟩ := hc.2 A ha
    exact ⟨a, fun y hy ↦ hs fun j _ ↦ (hy j (Finset.mem_univ _)).mono he⟩
  choose! a ha using h
  constructor
  refine ⟨fun x U ↦ W x (a x U), fun x U _ _ ↦
    ⟨window_open _ _ (hc.1 _ (mem_range_self _)), mem_window⟩, ?_⟩
  rintro x U hu hx y V hv hy ⟨z, hx', hy'⟩
  rcases le_total (a x U) (a y V) with h | h
  · exact Or.inr (ha x U hu hx (fun j hj ↦
      ((hy' j hj).mono (hm h)).symm.trans (hx' j hj)))
  exact Or.inl (ha y V hv hy (fun j hj ↦
    ((hx' j hj).mono (hm h)).symm.trans (hy' j hj)))

end TopologyByExample.Leptin
