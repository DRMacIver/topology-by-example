/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.Basic
public import TopologyByExample.Theorems.Banach.Reflexivity.BidualTests

/-!
# Šmulian's intersection characterization of reflexivity

For each point of the bidual unit ball, Goldstine and the finite-test
argument give a sequence in the unit ball whose closed convex tail
hulls can meet only at a representative. Applying the nested intersection
property to these hulls forces surjectivity onto the bidual.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric NormedSpace

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A real normed space is reflexive exactly when its closed unit ball is weakly compact. -/
theorem isReflexive_iff_isCompact_weak_closedBall :
    IsReflexive E ↔ IsCompact (toWeakSpace ℝ E '' closedBall (0 : E) 1) := by
  refine ⟨fun h ↦ h.isCompact_weak_closedBall 0 1, fun hc ↦ isReflexive_of_unitBall fun Φ hΦ ↦ ?_⟩
  have hi := (hc.image (inclusionInDoubleDualWeak ℝ E).continuous).isClosed
  rw [image_image] at hi
  obtain ⟨x, _, hx⟩ := hi.closure_subset (goldstine Φ hΦ)
  exact ⟨x, StrongDual.toWeakDual.injective hx⟩

/-- If closed balls are compact in norm, as in finite dimensions, the space is reflexive. -/
theorem isReflexive_of_properSpace (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [ProperSpace E] : IsReflexive E :=
  isReflexive_iff_isCompact_weak_closedBall.mpr
    ((isCompact_closedBall (0 : E) 1).image (toWeakSpaceCLM ℝ E).continuous)

/-- The sequence intersection test forces surjectivity onto the bidual.
No separate completeness assumption is needed. -/
theorem HasNestedIntersection.isReflexive (h : HasNestedIntersection E) : IsReflexive E := by
  apply isReflexive_of_unitBall
  intro Φ hΦ
  obtain ⟨u, hu, hu'⟩ := exists_seq_of_mem_weakStar_closure (goldstine Φ hΦ)
  let F (n : ℕ) := closure (convexHull ℝ (u '' Ici n))
  have hF : Antitone F := fun _ _ hn ↦
    closure_mono (convexHull_mono (image_mono (Ici_subset_Ici.mpr hn)))
  have hB (n : ℕ) : F n ⊆ closedBall 0 1 :=
    closure_minimal (convexHull_min (image_subset_iff.mpr fun m _ ↦ hu m)
      (convex_closedBall _ _)) isClosed_closedBall
  obtain ⟨y, hy⟩ := h F hF fun n ↦
    ⟨⟨u n, subset_closure (subset_convexHull _ _ (mem_image_of_mem _ self_mem_Ici))⟩,
      isClosed_closure, (convex_convexHull _ _).closure, isBounded_closedBall.subset (hB n)⟩
  exact ⟨y, hu' y (mem_iInter.mp hy)⟩

/-- **Šmulian's criterion.** Surjectivity of the canonical embedding is equivalent to
nonempty intersection for every decreasing sequence of nonempty closed bounded convex sets. -/
theorem isReflexive_iff_hasNestedIntersection :
    IsReflexive E ↔ HasNestedIntersection E :=
  ⟨IsReflexive.hasNestedIntersection, HasNestedIntersection.isReflexive⟩

end TopologyByExample.Banach
