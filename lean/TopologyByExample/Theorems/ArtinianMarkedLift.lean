/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedQuotients
public import TopologyByExample.Theorems.ArtinianInflationActions

/-!
# Invariant summands from the Kolmogorov quotients

When every symmetry of the sum of the quotients preserves both
summands, each symmetry of the original sum must do so as well.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.HomeoGroups

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Invariance of the two summands can be tested after collapsing
indistinguishability classes. -/
theorem sum_invariant_of_quotient
    (hf : ∀ f : SeparationQuotient X ⊕ SeparationQuotient Y ≃ₜ
      SeparationQuotient X ⊕ SeparationQuotient Y, f '' range Sum.inl = range Sum.inl) :
    ∀ e : X ⊕ Y ≃ₜ X ⊕ Y, e '' range Sum.inl = range Sum.inl := by
  let p : X ⊕ Y → SeparationQuotient X ⊕ SeparationQuotient Y :=
    Sum.elim (Sum.inl ∘ SeparationQuotient.mk) (Sum.inr ∘ SeparationQuotient.mk)
  have hs : Surjective p := by
    rintro (x | y)
    · obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk x
      exact ⟨Sum.inl x, rfl⟩
    obtain ⟨y, rfl⟩ := SeparationQuotient.surjective_mk y
    exact ⟨Sum.inr y, rfl⟩
  have hi : IsInducing p := by
    refine (IsEmbedding.inl.isInducing.comp SeparationQuotient.isInducing_mk)
      |>.sumElim_of_separatedNhds
        (IsEmbedding.inr.isInducing.comp SeparationQuotient.isInducing_mk) ?_
    refine ⟨range Sum.inl, range Sum.inr, isOpen_range_inl, isOpen_range_inr, ?_, ?_, ?_⟩
    · rintro _ ⟨_, rfl⟩; exact mem_range_self _
    · rintro _ ⟨_, rfl⟩; exact mem_range_self _
    apply disjoint_left.mpr
    rintro _ ⟨_, rfl⟩ ⟨_, h⟩
    contradiction
  have h : IndiscreteFibres (fun z ↦ Cardinal.mk {w // p w = z}) p :=
    ⟨hi, hs, fun _ ↦ rfl⟩
  have keep (e : X ⊕ Y ≃ₜ X ⊕ Y) (x : X) : e (Sum.inl x) ∈ range Sum.inl := by
    obtain ⟨d, hd, -⟩ := h.descend e
    have hm : p (e (Sum.inl x)) ∈ range Sum.inl := by
      rw [hd, ← hf d]
      exact mem_image_of_mem _ (mem_range_self _)
    cases he : e (Sum.inl x) with
    | inl x => exact mem_range_self x
    | inr y =>
      rw [he] at hm
      obtain ⟨_, h⟩ := hm
      exact (Sum.inl_ne_inr h).elim
  intro e
  apply Subset.antisymm
  · rintro _ ⟨_, ⟨x, rfl⟩, rfl⟩
    exact keep e x
  rintro _ ⟨x, rfl⟩
  exact ⟨_, keep e.symm x, e.apply_symm_apply _⟩

end TopologyByExample.HomeoGroups
