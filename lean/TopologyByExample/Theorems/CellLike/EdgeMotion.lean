/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.VertexMix
public import TopologyByExample.Theorems.CellLike.TrimWeights
public import TopologyByExample.Theorems.CellLike.HalfInterval
import Mathlib.Tactic.Linarith

/-!
# A deformation that collapses all edges

Start moving toward the chosen vertex only after removing
enough mass to reach an edge. This keeps the motion in the
two-dimensional skeleton. On the edges themselves the motion
starts immediately and reaches the vertex at time one.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

namespace Weights

open HalfInterval

variable {P : Type*} [Fintype P] {s : Finset P} {x : Weights P} {o : P}

/-- The edge collapse through maps into the same skeleton. -/
def motion (o : P) (x : Weights P) (t : I) : Weights P :=
  toward o (shrink x t) (clip ((t : ℝ) - 6 * residual x))

theorem motion_zero (o : P) (hx : On s x) : motion o x 0 = x := by
  have he : (↑(0 : I) : ℝ) - 6 * residual x ≤ 0 := by
    change 0 - 6 * residual x ≤ 0
    linarith [residual_nonneg hx]
  rw [motion, clip_zero he, toward_zero, shrink_zero hx]

theorem motion_one (o : P) (hx : x ∈ Skel 2 s) : motion o x 1 = vertex o := by
  rw [motion, residual_zero hx, mul_zero, sub_zero, clip_val, toward_one]

theorem motion_mem (ho : o ∈ s) (hx : x ∈ Skel 3 s) (t : I) :
    motion o x t ∈ Skel 3 s := by
  rcases le_total ((t : ℝ) - 6 * residual x) 0 with ht | ht
  · rw [motion, clip_zero ht, toward_zero]
    exact shrink_mem hx t
  · exact toward_mem ho (shrink_edge hx t (by linarith)) _

variable {Y : Type*} [TopologicalSpace Y] {f : Y → Weights P} {t : Y → I}

theorem continuous_trim (hf : Continuous f) (ht : Continuous t) (i : P) :
    Continuous (fun y ↦ trim (f y) (t y) i) := by
  unfold trim
  fun_prop

theorem continuous_shrink (hf : Continuous f) (ht : Continuous t) (hm : ∀ y, f y ∈ Skel 3 s) :
    Continuous (fun y ↦ shrink (f y) (t y)) := by
  refine continuous_pi fun i ↦ (continuous_trim hf ht i).div ?_
    (fun y ↦ (trim_sum_pos (hm y) (t y)).ne')
  exact continuous_finsetSum _ fun j _ ↦ continuous_trim hf ht j

theorem continuous_motion (o : P) (hf : Continuous f) (ht : Continuous t)
    (hm : ∀ y, f y ∈ Skel 3 s) : Continuous (fun y ↦ motion o (f y) (t y)) := by
  unfold motion
  exact continuous_toward (continuous_shrink hf ht hm) (by fun_prop) _

end Weights

end TopologyByExample.CellLike
