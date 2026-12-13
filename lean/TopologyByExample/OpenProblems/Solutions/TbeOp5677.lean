/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ

/-!
# TBE-OP-5677: the nested rectangles space is not rigid

We disprove `FrontierMined.PartialMatchNestedRectanglesHasRigid`. The nested rectangles space is
the union of the lines `x = ±1` with boundaries of rectangles centred at the origin; it is
symmetric under the reflection `(x, y) ↦ (-x, y)` of the plane. That reflection restricts to a
homeomorphism of the space which moves the point `(1, 0)` to `(-1, 0)`. A short argument; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5677

open TopologyByExample TopologyByExample.OpenProblems NestedRectangles

private theorem mem_reflect {p : ℝ × ℝ} (hp : p ∈ nestedRectangles) :
    ((-p.1, p.2) : ℝ × ℝ) ∈ nestedRectangles := by
  simpa [nestedRectangles, rect, abs_neg] using hp

/-- The reflection `(x, y) ↦ (-x, y)`, restricted to the nested rectangles. -/
private def reflect : NestedRectangles ≃ₜ NestedRectangles where
  toFun p := ⟨(-p.val.1, p.val.2), mem_reflect p.property⟩
  invFun p := ⟨(-p.val.1, p.val.2), mem_reflect p.property⟩
  left_inv p := by simp
  right_inv p := by simp
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

/-- TBE-OP-5677 fails: the reflection in the vertical axis is a homeomorphism of the nested
rectangles other than the identity. -/
theorem disproved : ¬FrontierMined.PartialMatchNestedRectanglesHasRigid := by
  intro h
  have := congrArg (fun p : NestedRectangles ↦ p.val.1) (congrFun (congrArg DFunLike.coe
    (h.out reflect)) one)
  simp [reflect, one] at this
  norm_num at this

end TopologyByExample.OpenProblems.Solutions.TbeOp5677
