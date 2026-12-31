/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.LocalProperties

/-!
# A Gδ diagonal from semimetrizability and local Hausdorffness

Only pairs lying in a common Hausdorff open subspace need to be
separated by stars of balls. Use two independent radii to allow
symmetric neighbourhood bases that need not be nested.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Develop

variable {X : Type*} [TopologicalSpace X]

/-- A common open Hausdorff chart allows disjoint open sets in the
ambient space. Symmetry then separates the two points by a star. -/
theorem Semi.gdelta_local [Semi X] [LocallyHausdorffSpace X] : IsGδ (diagonal X) := by
  obtain ⟨-, B, hs, hb⟩ := Semi.out (X := X)
  choose V hv ht using LocallyHausdorffSpace.out (X := X)
  let W (i j : ℕ) (z : X) := interior (V z ∩ (B i z ∩ B j z))
  let G (i j : ℕ) := ⋃ z, W i j z ×ˢ W i j z
  have he : diagonal X = ⋂ i, ⋂ j, G i j := by
    ext ⟨x, y⟩
    refine ⟨fun (e : x = y) ↦ ?_, fun h ↦ ?_⟩
    · subst y
      refine mem_iInter₂.mpr fun i j ↦ mem_iUnion.mpr ⟨x, ?_⟩
      have hx : x ∈ W i j x := mem_interior_iff_mem_nhds.mpr
        (inter_mem (hv x) (inter_mem ((hb x).mem_of_mem (i := i) trivial)
          ((hb x).mem_of_mem (i := j) trivial)))
      exact ⟨hx, hx⟩
    change x = y
    by_contra hn
    obtain ⟨z, hx, hy⟩ := mem_iUnion.mp (mem_iInter₂.mp h 0 0)
    let H := interior (V z)
    have hxH : x ∈ H := interior_mono inter_subset_left hx
    have hyH : y ∈ H := interior_mono inter_subset_left hy
    have : T2Space H := (IsEmbedding.inclusion (interior_subset (s := V z))).t2Space
    obtain ⟨U, T, hu, hw, hxu, hyt, hd⟩ := t2_separation
      (show (⟨x, hxH⟩ : H) ≠ ⟨y, hyH⟩ from fun e ↦ hn (congrArg Subtype.val e))
    have ho : IsOpen H := isOpen_interior
    obtain ⟨i, -, hi⟩ := (hb x).mem_iff.mp
      ((ho.isOpenEmbedding_subtypeVal.isOpenMap _ hu).mem_nhds (mem_image_of_mem _ hxu))
    obtain ⟨j, -, hj⟩ := (hb y).mem_iff.mp
      ((ho.isOpenEmbedding_subtypeVal.isOpenMap _ hw).mem_nhds (mem_image_of_mem _ hyt))
    obtain ⟨p, hp, hq⟩ := mem_iUnion.mp (mem_iInter₂.mp h i j)
    exact disjoint_left.mp (disjoint_image_of_injective Subtype.val_injective hd)
      (hi (hs i p x (interior_subset hp).2.1)) (hj (hs j p y (interior_subset hq).2.2))
  rw [he]
  exact IsGδ.iInter fun _ ↦ IsGδ.iInter fun _ ↦
    (isOpen_iUnion fun _ ↦ isOpen_interior.prod isOpen_interior).isGδ

end TopologyByExample.Develop
