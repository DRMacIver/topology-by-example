/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.Pairing
public import TopologyByExample.Theorems.Banach.Reflexivity.Smulian
public import Mathlib.Analysis.Normed.Group.Quotient
import Mathlib.Analysis.Normed.Operator.Banach
import Mathlib.Topology.Algebra.Module.ContinuousLinearMap.Quotient

/-!
# Subspaces and quotients of reflexive spaces

Closed embeddings preserve the nested intersection property. For a continuous
linear surjection onto a Banach space the open mapping theorem puts the unit
ball inside the image of a bounded ball. These arguments prove stability of
reflexivity under closed subspaces and Banach quotients.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Topology NormedSpace

namespace TopologyByExample.Banach

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- A closed linear embedding into a reflexive space implies reflexivity. -/
theorem IsReflexive.of_isClosedEmbedding (h : IsReflexive F) (i : E →L[ℝ] F)
    (hi : IsClosedEmbedding i) : IsReflexive E := by
  apply HasNestedIntersection.isReflexive
  intro S hS hs
  obtain ⟨y, hy⟩ := h.hasNestedIntersection (fun n ↦ i '' S n)
    (fun _ _ hn ↦ image_mono (hS hn))
    (fun n ↦ ⟨(hs n).1.image i, hi.isClosedMap _ (hs n).2.1,
      (hs n).2.2.1.linear_image i.toLinearMap, i.lipschitzWith.isBounded_image (hs n).2.2.2⟩)
  obtain ⟨x, _, rfl⟩ := mem_iInter.mp hy 0
  exact ⟨x, mem_iInter.mpr fun n ↦ hi.injective.mem_set_image.mp (mem_iInter.mp hy n)⟩

/-- A complete linear isometric subspace of a reflexive space is reflexive. -/
theorem IsReflexive.of_isometry (h : IsReflexive F) [CompleteSpace E] (i : E →ₗᵢ[ℝ] F) :
    IsReflexive E :=
  h.of_isClosedEmbedding i.toContinuousLinearMap i.isometry.isClosedEmbedding

/-- Every closed subspace of a reflexive space is reflexive. -/
theorem IsReflexive.submodule (h : IsReflexive E) (S : Submodule ℝ E) (hs : IsClosed (S : Set E)) :
    IsReflexive S :=
  h.of_isClosedEmbedding S.subtypeL (S.isClosedEmbedding_subtypeL hs)

/-- A real Banach space is reflexive exactly when its dual is reflexive. -/
theorem isReflexive_iff_strongDual [CompleteSpace E] :
    IsReflexive E ↔ IsReflexive (StrongDual ℝ E) :=
  ⟨.strongDual, fun h ↦ h.strongDual.of_isometry (inclusionInDoubleDualLi ℝ)⟩

/-- A Banach space that is a continuous linear image of a reflexive space is reflexive. -/
theorem IsReflexive.of_surjective (h : IsReflexive E) [CompleteSpace F] (f : E →L[ℝ] F)
    (hf : Function.Surjective f) : IsReflexive F := by
  have := h.completeSpace
  obtain ⟨C, hC, hl⟩ := f.exists_preimage_norm_le hf
  apply isReflexive_iff_isCompact_weak_closedBall.mpr
  apply ((h.isCompact_weak_closedBall 0 C).image (WeakSpace.map f).continuous).of_isClosed_subset
    (isClosed_weak_image isClosed_closedBall (convex_closedBall 0 1))
  rintro _ ⟨y, hy, rfl⟩
  obtain ⟨x, rfl, hx⟩ := hl y
  rw [mem_closedBall, dist_zero_right] at hy
  exact ⟨toWeakSpace ℝ E x, mem_image_of_mem _ (by
    rw [mem_closedBall, dist_zero_right]
    exact hx.trans (mul_le_of_le_one_right hC.le hy)), rfl⟩

/-- Quotients of reflexive spaces by closed subspaces are reflexive. -/
theorem IsReflexive.quotient (h : IsReflexive E) (S : Submodule ℝ E) [IsClosed (S : Set E)] :
    IsReflexive (E ⧸ S) := by
  have := h.completeSpace
  exact h.of_surjective S.mkQL S.mkQ_surjective

end TopologyByExample.Banach
