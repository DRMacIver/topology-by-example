/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreLSpace.Space

/-!
# Separating the remainders of finite supports

Thin a family of finite supports containing their indices so that the remainders after
removing a common root are successively ordered and above that root.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWuPowers

theorem separate_remainders (G : Ω → Finset Ω) (hm : ∀ ξ, ξ ∈ G ξ) :
    ∃ (S : Set Ω) (R : Finset Ω), ¬BddAbove S ∧
      (∀ ξ ∈ S, R ⊆ G ξ ∧ ξ ∈ G ξ \ R) ∧
      (∀ ξ ∈ S, ∀ a ∈ G ξ \ R, R.sup id < a) ∧
      ∀ ξ ∈ S, ∀ η ∈ S, ξ < η → ∀ a ∈ G ξ \ R, ∀ b ∈ G η \ R, a < b := by
  have hunc : ¬(G '' univ).Countable := by
    intro hc
    refine not_countable_univ (α := Ω)
      ((hc.biUnion fun t _ ↦ t.finite_toSet.countable).mono ?_)
    exact fun ξ _ ↦ mem_biUnion (mem_image_of_mem G (mem_univ ξ)) (hm ξ)
  obtain ⟨S₀, _, h₀, hi⟩ := exists_injOn_not_bddAbove G hunc
  obtain ⟨S₁, _, h₁, R, hR⟩ := exists_indexed_deltaSystem h₀ G hi
  have hsub (ξ) (hξ : ξ ∈ S₁) : R ⊆ G ξ := by
    obtain ⟨η, hη, hξη⟩ := not_bddAbove_iff.mp h₁ ξ
    rw [← hR ξ hξ η hη hξη.ne]
    exact Finset.inter_subset_left
  let D (ξ) := G ξ \ R
  let P (γ ξ) := ∀ a ∈ D ξ, γ < a
  have fail (γ) : (S₁ ∩ {ξ | ¬P γ ξ}).Countable := by
    refine ((OmegaOne.countable_Iic γ).biUnion fun a _ ↦
      (show {ξ ∈ S₁ | a ∈ D ξ}.Subsingleton from ?_).countable).mono ?_
    · intro ξ hξ η hη
      by_contra hn
      have hx := Finset.mem_inter.mpr ⟨(Finset.mem_sdiff.mp hξ.2).1,
        (Finset.mem_sdiff.mp hη.2).1⟩
      rw [hR ξ hξ.1 η hη.1 hn] at hx
      exact (Finset.mem_sdiff.mp hξ.2).2 hx
    · rintro ξ ⟨hξ, hh⟩
      change ¬ ∀ a ∈ D ξ, γ < a at hh
      push Not at hh
      obtain ⟨a, ha, he⟩ := hh
      exact mem_biUnion he ⟨hξ, ha⟩
  obtain ⟨T, ht, hT, hs⟩ := exists_thin' h₁ (fun ξ ↦ (D ξ).sup id) P fail
    fun _ _ _ h h' a ha ↦ h.trans_lt (h' a ha)
  have h := not_bddAbove_diff hT (R.finite_toSet.countable.union (fail (R.sup id)))
  refine ⟨_, R, h, fun ξ hξ ↦ ⟨hsub _ (ht hξ.1),
    Finset.mem_sdiff.mpr ⟨hm _, fun he ↦ hξ.2 (Or.inl he)⟩⟩, ?_, ?_⟩
  · intro ξ hξ
    by_contra hn
    exact hξ.2 (Or.inr ⟨ht hξ.1, hn⟩)
  · intro ξ hξ η hη hlt a ha b hb
    exact (Finset.le_sup (f := id) ha).trans_lt (hs ξ hξ.1 η hη.1 hlt b hb)

end TopologyByExample.PengWuPowers
