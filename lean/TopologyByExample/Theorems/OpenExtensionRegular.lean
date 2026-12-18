/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GridProperties

/-!
# Semiregularity of the open extension

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenExtension

variable {X : Type*} [TopologicalSpace X]

/-- The open extension is semiregular exactly when the original space is semiregular
and has no focal point. -/
theorem semiregularSpace_iff :
    SemiregularSpace (OpenExtension X) ↔ SemiregularSpace X ∧ ¬HasFocalPoint X := by
  constructor
  · intro h
    refine ⟨semiregularSpace_of_semiregularSpace, fun hf ↦ ?_⟩
    obtain ⟨p, hp⟩ := hf.out
    obtain ⟨U, hu, hpU, hU⟩ :=
        (semiregularSpace_iff_isRegularOpen.mp h).exists_subset_of_mem_open
          (mem_range_self p) isOpen_range_some
    have ho : IsOpen U := (show IsRegularOpen U from hu).isOpen
    have hc : closure U = univ := by
      apply eq_univ_of_forall
      rintro (_ | x)
      · exact point_mem_closure ⟨_, hpU⟩
      exact subset_closure ((hp x).mem_open ho.1 hpU)
    have he := isRegularOpen_iff.mp hu
    rw [hc, interior_univ] at he
    rw [← he, range_some] at hU
    exact hU (mem_univ point) rfl
  · rintro ⟨h, hf⟩
    refine semiregularSpace_iff_isRegularOpen.mpr
      (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_)
    intro z U hz hu
    cases z with
    | point =>
      exact ⟨univ, isRegularOpen_univ, trivial, (eq_univ_of_isOpen_of_point_mem hu hz).ge⟩
    | coe x =>
      have hex : ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ W ≠ univ := by
        by_contra! hn
        exact hf ⟨x, fun y ↦ specializes_iff_forall_open.mpr
          fun W hw hx ↦ (hn W hw hx).symm ▸ mem_univ y⟩
      obtain ⟨W, hw, hx, hn⟩ := hex
      obtain ⟨R, hr, hxr, hs⟩ :=
        (semiregularSpace_iff_isRegularOpen.mp h).exists_subset_of_mem_open
          (a := x) (by exact ⟨hx, hz⟩) (hw.inter hu.1)
      refine ⟨_, isRegularOpen_image_some hr ?_, ⟨x, hxr, rfl⟩,
        image_subset_iff.mpr fun _ hy ↦ (hs hy).2⟩
      intro hd
      have he := isRegularOpen_iff.mp hr
      rw [hd, interior_univ] at he
      exact hn (eq_univ_of_univ_subset (he.trans_subset (hs.trans inter_subset_left)))

end TopologyByExample.OpenExtension
