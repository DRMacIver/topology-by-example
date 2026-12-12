/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Spaces.MooreLSpace.ClosingOff

/-!
# Thinning two cofinal families

Choose a row and then a marked tuple beyond the row at each ordinal.
At closure points all choices from earlier stages lie below the current stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

/-- Thin two families so that a row below the tuple also lies below its marker. -/
theorem thin_pairs {k l : ℕ} (A : Set (Fin k → Ω)) (T : Set (Ω × (Fin l → Ω)))
    (ha : ∀ γ, ∃ a ∈ A, ∀ i, γ < a i) (ht : ∀ γ, ∃ p ∈ T, γ < p.1)
    (hb : ∀ p ∈ T, ∀ j, p.1 ≤ p.2 j) (hl : 0 < l) :
    ∃ A' ⊆ A, ∃ T' ⊆ T, (∀ γ, ∃ a ∈ A', ∀ i, γ < a i) ∧
      (∀ γ, ∃ p ∈ T', γ < p.1) ∧
      ∀ a ∈ A', ∀ p ∈ T', (∀ i j, a i < p.2 j) → ∀ i, a i < p.1 := by
  choose a haA hag using ha
  have next (γ : Ω) : ∃ p ∈ T, γ < p.1 ∧ ∀ i, a γ i < p.1 := by
    obtain ⟨b,hb⟩ := (finite_range (a γ)).bddAbove
    obtain ⟨p,hp,h⟩ := ht (max γ b)
    exact ⟨p,hp,(le_max_left ..).trans_lt h,fun i ↦
      (hb (mem_range_self i)).trans_lt ((le_max_right ..).trans_lt h)⟩
  choose p hpT hpg hp using next
  let F (γ : Ω) := range (p γ).2
  let C := {δ | ClosedUnder F δ}
  have hc (γ : Ω) : ∃ δ ∈ C, γ < δ := by
    obtain ⟨δ,h,_,hd,_⟩ := exists_closedUnder F (fun _ ↦ countable_range _) γ
    exact ⟨δ,hd,h⟩
  refine ⟨a '' C,image_subset_iff.mpr (fun x _ ↦ haA x),p '' C,
    image_subset_iff.mpr (fun x _ ↦ hpT x),?_,?_,?_⟩
  · intro γ
    obtain ⟨δ,hd,h⟩ := hc γ
    exact ⟨_,mem_image_of_mem a hd,fun i ↦ h.trans (hag δ i)⟩
  · intro γ
    obtain ⟨δ,hd,h⟩ := hc γ
    exact ⟨_,mem_image_of_mem p hd,h.trans (hpg δ)⟩
  rintro _ ⟨α,hα,rfl⟩ _ ⟨β,hβ,rfl⟩ h i
  let j : Fin l := ⟨0,hl⟩
  rcases lt_trichotomy α β with hlt|rfl|hgt
  · exact (hp α i).trans (((hb _ (hpT α) j).trans_lt
      (hβ α hlt _ (mem_range_self j))).trans (hpg β))
  · exact hp α i
  exact ((hag α i).not_ge ((h i j).trans (hα β hgt _ (mem_range_self j))).le).elim

end TopologyByExample.PengWu
