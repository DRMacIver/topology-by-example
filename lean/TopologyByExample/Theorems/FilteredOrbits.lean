/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Order.Zorn

/-!
# Open orbits in well-filtered spaces

Each open orbit contains a maximal point of the specialisation preorder.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [WellFilteredSpace X]

/-- Each point of a well-filtered space lies below a maximal point. -/
theorem WellFilteredSpace.maximal_above (x : X) :
    ∃ m, SpecLE x m ∧ ∀ z, SpecLE m z → SpecLE z m := by
  let Y := {y : X // SpecLE x y}
  let R (a b : Y) := SpecLE a.val b.val
  have ub (D : Set Y) (hc : IsChain R D) : ∃ b, ∀ a ∈ D, R a b := by
    rcases D.eq_empty_or_nonempty with rfl | ⟨d, hd⟩
    · exact ⟨⟨x, specLE_refl x⟩, by simp⟩
    let K (a : Y) := saturation {a.val}
    have eq (a : Y) : K a = {z | SpecLE a.val z} := saturation_singleton_eq _
    have sub {a b : Y} (h : R a b) : K b ⊆ K a := by
      rw [eq, eq]
      exact fun _ hz ↦ SpecLE.trans h hz
    have hdir : DirectedOn (· ⊇ ·) (K '' D) := by
      rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
      by_cases h : a = b
      · subst b
        exact ⟨_, mem_image_of_mem K ha, Subset.rfl, Subset.rfl⟩
      rcases hc ha hb h with h | h
      · exact ⟨_, mem_image_of_mem K hb, sub h, Subset.rfl⟩
      · exact ⟨_, mem_image_of_mem K ha, Subset.rfl, sub h⟩
    have hn : (⋂₀ (K '' D)).Nonempty := by
      by_contra he
      obtain ⟨_, ⟨a, _, rfl⟩, h⟩ := WellFilteredSpace.exists_subset_of_sInter_subset
        (K '' D) ⟨_, mem_image_of_mem K hd⟩ hdir (by
          rintro _ ⟨a, _, rfl⟩
          exact ⟨isCompact_saturation_singleton _, isSaturated_saturation _⟩)
        ∅ isOpen_empty (fun z hz ↦ (he ⟨z, hz⟩).elim)
      exact h (mem_saturation_singleton a.val)
    obtain ⟨z, hz⟩ := hn
    have h (a : Y) (ha : a ∈ D) : SpecLE a.val z := by
      have hm : z ∈ K a := mem_sInter.mp hz _ (mem_image_of_mem K ha)
      rwa [eq, mem_ofPred_eq] at hm
    exact ⟨⟨z, d.property.trans (h d hd)⟩, h⟩
  obtain ⟨m, hm⟩ := exists_maximal_of_chains_bounded ub (fun a b ↦ SpecLE.trans a b)
  exact ⟨m.val, m.property, fun z hz ↦ hm ⟨z, m.property.trans hz⟩ hz⟩

/-- Open orbits make maximality invariant across each specialisation. -/
theorem OpenOrbitsSpace.r0_of_wellFiltered [OpenOrbitsSpace X] : R0Space X := by
  refine ⟨⟨fun y x hxy ↦ ?_⟩⟩
  obtain ⟨m, hxm, hm⟩ := WellFilteredSpace.maximal_above x
  obtain ⟨e, he⟩ := (specLE_iff_specializes.mp hxm).mem_open (OpenOrbitsSpace.out x)
    ⟨Homeomorph.refl X, rfl⟩
  have h : SpecLE m (e y) := he ▸ (specLE_iff_specializes.mpr hxy).map e.continuous
  have h' := (hm _ h).map e.symm.continuous
  rw [← he, e.symm_apply_apply, e.symm_apply_apply] at h'
  exact specLE_iff_specializes.mp h'

end TopologyByExample
