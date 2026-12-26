/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.Projection
public import TopologyByExample.Theorems.Banach.Reflexivity.WeakGeneration
public import Mathlib.Topology.Algebra.Module.ContinuousLinearMap.Restrict

/-!
# Differences of nested coordinate projections

The difference of two compatible coordinate projections maps onto the
part of the larger subspace annihilated by the smaller projection.
These subspaces inherit weak compact generation and have generating
sets bounded in cardinality by the larger coordinate set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Banach

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- A continuous linear image of a vector in a closed span lies in the
closed span of the images. -/
theorem map_mem_closedSpan (L : E →L[ℝ] F) {D : Set E} {x : E}
    (hx : x ∈ (Submodule.span ℝ D).topologicalClosure) :
    L x ∈ (Submodule.span ℝ (L '' D)).topologicalClosure := by
  have he : L '' (Submodule.span ℝ D : Set E) = (Submodule.span ℝ (L '' D) : Set F) := by
    exact congrArg (fun S : Submodule ℝ F ↦ (S : Set F))
      (Submodule.map_span L.toLinearMap D)
  change L x ∈ closure (Submodule.span ℝ (L '' D) : Set F)
  rw [← he]
  exact image_closure_subset_closure_image L.continuous (mem_image_of_mem _ hx)

/-- Weak compact generation passes to surjective continuous linear images. -/
theorem IsWeaklyCompactlyGenerated.map (h : IsWeaklyCompactlyGenerated E)
    (L : E →L[ℝ] F) (hs : Surjective L) : IsWeaklyCompactlyGenerated F := by
  obtain ⟨K, hc, hd⟩ := h
  refine ⟨L '' K, ?_, fun y ↦ ?_⟩
  · rw [image_image]
    have hm := hc.image (WeakSpace.map L).continuous
    rw [image_image] at hm
    exact hm
  · obtain ⟨x, rfl⟩ := hs y
    exact map_mem_closedSpan L (hd x)

namespace CoordinateProjection

variable {f : E → StrongDual ℝ E} {D B : Set E}
    (P : CoordinateProjection f D) (Q : CoordinateProjection f B)

/-- The part of the larger closed span killed by the smaller projection. -/
def block (B : Set E) : Submodule ℝ E :=
  (Submodule.span ℝ B).topologicalClosure ⊓ P.toMap.ker

/-- A projection block is a closed linear subspace. -/
theorem isClosed_block (B : Set E) : IsClosed (P.block B : Set E) :=
  (Submodule.isClosed_topologicalClosure _).inter P.toMap.isClosed_ker

/-- The difference projection onto the block between two nested coordinate sets. -/
noncomputable def blockProjection (h : D ⊆ B) : E →L[ℝ] P.block B :=
  (Q.toMap - P.toMap).codRestrict _ fun x ↦ by
    refine ⟨Submodule.sub_mem _ (Q.mem x)
      (Submodule.topologicalClosure_mono (Submodule.span_mono h) (P.mem x)), ?_⟩
    change P.toMap (Q.toMap x - P.toMap x) = 0
    exact (P.map_eq_zero_iff _).mpr fun v hv ↦ by
      rw [map_sub, Q.eval x v (h hv), P.eval x v hv, sub_self]

/-- The difference projection fixes the corresponding block. -/
theorem blockProjection_apply (h : D ⊆ B) (x : P.block B) :
    P.blockProjection Q h x.val = x := by
  apply Subtype.ext
  change Q.toMap x.val - P.toMap x.val = x.val
  rw [Q.map_eq_self x.property.1, show P.toMap x.val = 0 from x.property.2, sub_zero]

/-- Every block is the image of the difference projection. -/
theorem surjective_blockProjection (h : D ⊆ B) : Surjective (P.blockProjection Q h) :=
  fun x ↦ ⟨x.val, P.blockProjection_apply Q h x⟩

/-- The image of the larger coordinate set has dense linear span in the block. -/
theorem dense_span_blockProjection (h : D ⊆ B) :
    Dense (Submodule.span ℝ (P.blockProjection Q h '' B) : Set (P.block B)) := by
  intro x
  have hx := map_mem_closedSpan (P.blockProjection Q h) x.property.1
  rw [P.blockProjection_apply Q h] at hx
  exact hx

end CoordinateProjection

end TopologyByExample.Banach
