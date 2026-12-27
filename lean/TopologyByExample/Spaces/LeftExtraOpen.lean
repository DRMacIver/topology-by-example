/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionHereditary
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.CozeroComplements

/-!
# Ordinary interiors and cozero complements

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.LeftDeletion.Line

variable {I : Rule}

/-- Each point outside the ordinary interior of an open set is isolated
from the right among all such exceptions. -/
theorem exceptions {U : Set (Line I)} (hu : IsOpen U) :
    (val '' U \ interior (val '' U)).Countable := by
  apply (endpoints_countable (val '' U \ interior (val '' U))).mono
  intro t h
  obtain ⟨x, hx, rfl⟩ := h.1
  obtain ⟨b, hb, hs⟩ := right (hu.mem_nhds hx)
  refine ⟨h, b, hb, fun t ht hxt ↦ le_of_not_gt fun htb ↦ ht.2 ?_⟩
  apply isOpen_Ioo.subset_interior_iff.mpr _ (show t ∈ Ioo x.val b from ⟨hxt, htb⟩)
  exact fun y hy ↦ ⟨⟨y⟩, hs ⟨hy.1.le, hy.2⟩, rfl⟩

/-- A closed subset is the pullback of an ordinary Gδ. -/
theorem gdelta (I : Rule) : GDeltaSpace (Line I) := by
  refine ⟨fun S hs ↦ ?_⟩
  let T := val '' Sᶜ
  have hc : (T \ interior T).Countable := exceptions hs.isOpen_compl
  have hd : IsGδ ((T \ interior T)ᶜ) := by
    rw [show (T \ interior T)ᶜ = ⋂ x ∈ T \ interior T, ({x} : Set ℝ)ᶜ by
      ext; simp; grind]
    exact IsGδ.biInter_of_isOpen hc fun _ _ ↦ isClosed_singleton.isOpen_compl
  have he : S = val ⁻¹' ((interior T)ᶜ ∩ (T \ interior T)ᶜ) := by
    have h : val ⁻¹' T = Sᶜ := (coord I).injective.preimage_image _
    rw [← compl_union, union_sdiff_self, union_eq_self_of_subset_left interior_subset,
      preimage_compl, h, compl_compl]
  rw [he]
  exact (isOpen_interior.isClosed_compl.isGδ.inter hd).preimage continuous_val

theorem cozero (I : Rule) : CozeroComplementedSpace (Line I) := by
  constructor
  intro U _
  let T := closure (val '' U)
  have hc : IsCozero Tᶜ := by
    unfold IsCozero
    rw [compl_compl]
    exact isZeroSet_of_closed_perfectlyNormal isClosed_closure
  refine ⟨val ⁻¹' Tᶜ, hc.preimage continuous_val, disjoint_left.mpr ?_, dense_iff.mpr ?_⟩
  · exact fun x hx hn ↦ hn (subset_closure (mem_image_of_mem _ hx))
  rw [image_union, image_preimage_eq _ (show Surjective (val : Line I → ℝ) from
    (coord I).surjective)]
  intro x
  rw [closure_union]
  exact (em (x ∈ T)).imp_right fun hx ↦ subset_closure hx

end TopologyByExample.LeftDeletion.Line
