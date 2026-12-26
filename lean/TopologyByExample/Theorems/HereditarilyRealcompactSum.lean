/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderExtra

/-!
# Hereditary realcompactness of disjoint sums

Each subspace of a disjoint sum splits as the disjoint sum of its
traces on the summands.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Sum Topology

namespace TopologyByExample

/-- A disjoint sum is hereditarily realcompact if and only if both summands are. -/
public theorem hereditarilyRealcompact_sum_iff {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] :
    HereditarilyRealcompactSpace (X ⊕ Y) ↔
      HereditarilyRealcompactSpace X ∧ HereditarilyRealcompactSpace Y := by
  constructor
  · intro h
    exact ⟨hereditaryRealcompact_of_embedding (IsEmbedding.inl (Y := Y)),
      hereditaryRealcompact_of_embedding (IsEmbedding.inr (X := X))⟩
  rintro ⟨hx, hy⟩
  refine ⟨fun D ↦ ?_⟩
  let A : Set X := inl ⁻¹' D
  let B : Set Y := inr ⁻¹' D
  let f : A → X ⊕ Y := fun x ↦ inl x.val
  let g : B → X ⊕ Y := fun y ↦ inr y.val
  have he : IsEmbedding (Sum.elim f g) := by
    refine IsEmbedding.sumElim_of_separatedNhds
      (IsEmbedding.inl.comp IsEmbedding.subtypeVal) (IsEmbedding.inr.comp IsEmbedding.subtypeVal)
      ⟨range inl, range inr, isOpen_range_inl, isOpen_range_inr, ?_, ?_,
        isCompl_range_inl_range_inr.disjoint⟩
    · rintro _ ⟨x, rfl⟩
      exact mem_range_self x.val
    · rintro _ ⟨y, rfl⟩
      exact mem_range_self y.val
  have hr : range (Sum.elim f g) = D := by
    apply Subset.antisymm
    · rintro _ ⟨x | y, rfl⟩
      · exact x.property
      · exact y.property
    · rintro (x | y) h
      · exact ⟨inl ⟨x, h⟩, rfl⟩
      · exact ⟨inr ⟨y, h⟩, rfl⟩
  have h : RealcompactSpace (A ⊕ B) := realcompactSpace_sum_iff.mpr ⟨hx.out A, hy.out B⟩
  rw [← hr]
  exact (Homeomorph.realcompactSpace_iff he.toHomeomorph).mp h

end TopologyByExample
