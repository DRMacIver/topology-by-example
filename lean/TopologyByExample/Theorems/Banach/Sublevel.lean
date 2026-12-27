/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Body
import Mathlib.Analysis.Convex.Topology

/-!
# Geometry of coercive sublevel sets

A continuous convex function with a strict sublevel containing zero has
no flat spots at its bounding level. If it dominates the norm, the
sublevel, its closure and the level surface can be carried simultaneously
to an open ball, a closed ball and a sphere.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology Metric Bornology

namespace TopologyByExample.Banach.ConvexModel

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {p : E → ℝ} {r : ℝ}

/-- At a height above the value at zero, the closure of a strict sublevel
is the weak sublevel. -/
theorem closure_sublevel (hp : Continuous p) (hc : ConvexOn ℝ univ p) (hr : p 0 < r) :
    closure {x | p x < r} = {x | p x ≤ r} := by
  refine subset_antisymm
    (closure_minimal (fun x h ↦ (show p x < r from h).le) (isClosed_le hp continuous_const)) ?_
  intro x hx
  have hs : openSegment ℝ 0 x ⊆ {x | p x < r} := by
    rintro _ ⟨a, b, ha, hb, he, rfl⟩
    refine (hc.2 (mem_univ 0) (mem_univ x) ha.le hb.le he).trans_lt ?_
    calc
      _ < a * r + b * r := add_lt_add_of_lt_of_le
        (mul_lt_mul_of_pos_left hr ha) (mul_le_mul_of_nonneg_left hx hb.le)
      _ = r := by rw [← add_mul, he, one_mul]
  exact closure_mono hs (segment_subset_closure_openSegment (right_mem_segment ..))

/-- The boundary of a strict sublevel is a level surface. -/
theorem frontier_sublevel (hp : Continuous p) (hc : ConvexOn ℝ univ p) (hr : p 0 < r) :
    frontier {x | p x < r} = {x | p x = r} := by
  rw [frontier, closure_sublevel hp hc hr, (isOpen_lt hp continuous_const).interior_eq]
  ext x
  simp only [mem_sdiff, mem_ofPred_eq, not_lt, le_antisymm_iff]

/-- A simultaneous normalization of a sublevel and its boundary. -/
theorem normalize_sublevel (hp : Continuous p) (hc : ConvexOn ℝ univ p)
    (hn : ∀ x, ‖x‖ ≤ p x) (hr : p 0 < r) :
    ∃ e : E ≃ₜ E, e '' {x | p x < r} = ball 0 1 ∧
      e '' {x | p x ≤ r} = closedBall 0 1 ∧ e '' {x | p x = r} = sphere 0 1 := by
  have hu : Convex ℝ {x | p x < r} := by simpa using hc.convex_lt r
  have ho : IsOpen {x | p x < r} := isOpen_lt hp continuous_const
  have hne : (interior {x | p x < r}).Nonempty := ho.interior_eq.symm ▸ ⟨0, hr⟩
  have hb : IsBounded {x | p x < r} :=
    isBounded_iff_forall_norm_le.mpr ⟨r, fun x hx ↦ (hn x).trans (le_of_lt hx)⟩
  simpa only [ho.interior_eq, closure_sublevel hp hc hr, frontier_sublevel hp hc hr] using
    exists_homeomorph_image_interior_closure_frontier_eq_unitBall hu hne hb

end TopologyByExample.Banach.ConvexModel
