/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWPowerShuffleMixed
public import TopologyByExample.Spaces.CWPowerCupBase

/-!
# Evaluation of a cup square on the three shuffles

The first shuffle gives the product of evaluations on the two triangles
along the first axis. The other two have the same front triangle. Their
back triangles form a product of based edges, so their contributions cancel.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Convexity

namespace TopologyByExample.CWPower.Shuffle

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (μ : C(X × X, Y))
  (a : Co Y 2) (s t : Simplex X 2) {o : X}

private theorem triangle (u v : Fin 5 → Fin 3) (w : Fin 3 → Fin 5) :
    (grid μ s t u v).comp (faceMap4 w) = grid μ s t (u ∘ w) (v ∘ w) := by
  ext z
  simp only [grid, faceMap4, ContinuousMap.comp_apply, ContinuousMap.coe_mk, StdSimplex.map_comp]

private theorem first_square (hμ : ∀ x y, μ (x, y) = μ (y, x))
    (hs : Based o s) (ht : Based o t) :
    atSimplex (square a) (xxyy μ s t) =
      atSimplex (pull (axis μ o) a) s * atSimplex (pull (axis μ o) a) t := by
  simp only [square, atSimplex_ofFn, atSimplex_pull, xxyy]
  rw [triangle, triangle]
  rw [← grid_axis μ s t ht 0, ← grid_axis μ t s hs 2, swap μ hμ t s]
  apply congrArg₂ (· * ·)
  all_goals exact congrArg (atSimplex a) (congrArg₂ (grid μ s t) (by decide) (by decide))

private theorem second_square :
    atSimplex (square a) (xyxy μ s t) =
      atSimplex a (xy μ (s.comp (stdFaceMap 2)) (t.comp (stdFaceMap 2))) *
      atSimplex a (xy μ (s.comp (stdFaceMap 0)) (t.comp (stdFaceMap 0))) := by
  simp only [square, atSimplex_ofFn, xyxy, xy, grid_left, grid_right]
  rw [triangle, triangle]
  apply congrArg₂ (· * ·)
  all_goals exact congrArg (atSimplex a) (congrArg₂ (grid μ s t) (by decide) (by decide))

private theorem third_square :
    atSimplex (square a) (xyyx μ s t) =
      atSimplex a (xy μ (s.comp (stdFaceMap 2)) (t.comp (stdFaceMap 2))) *
      atSimplex a (yx μ (s.comp (stdFaceMap 0)) (t.comp (stdFaceMap 0))) := by
  simp only [square, atSimplex_ofFn, xyyx, xy, yx, grid_left, grid_right]
  rw [triangle, triangle]
  apply congrArg₂ (· * ·)
  all_goals exact congrArg (atSimplex a) (congrArg₂ (grid μ s t) (by decide) (by decide))

/-- Only the shuffle that separates the two triangles contributes to
the square on a pair of based simplices. -/
theorem total_square (hμ : ∀ x y, μ (x, y) = μ (y, x)) (ha : δ a = 0)
    (h₁ : Subsingleton (SingularHomology F X 1)) (hs : Based o s) (ht : Based o t) :
    total μ (square a) s t =
      atSimplex (pull (axis μ o) a) s * atSimplex (pull (axis μ o) a) t := by
  rw [total, first_square μ a s t hμ hs ht, second_square, third_square, add_assoc, ← mul_add,
    mixed_zero μ a ha h₁ _ _ (hs.face 0) (ht.face 0), mul_zero, add_zero]

end TopologyByExample.CWPower.Shuffle
