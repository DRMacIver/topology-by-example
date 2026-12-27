/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.SquareCaps

/-!
# The class of the capped square

Whenever a map takes both squares to based squares, it
takes the two caps to constant squares. Thus the difference
in the second homotopy group is represented by the capped map.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

namespace RimPair

variable {X Z : Type*} [TopologicalSpace Z] {p : Z} {Q : X → Z} {u v : I → I → X}

omit [TopologicalSpace Z] in
theorem joint_post (Q : X → Z) (u v : I → I → X) :
    postSquare Q (joint u v) =
      pasteS (postSquare Q u) (fun s t ↦ postSquare Q v (σ s) t) :=
  postSquare_first _ _ _

theorem class_capped (hu : BasedSquare p (postSquare Q u))
    (hv : BasedSquare p (postSquare Q v)) :
    squareClass p (postSquare Q (capped u v)) =
      squareClass p (postSquare Q u) - squareClass p (postSquare Q v) := by
  have hl : postSquare Q (lower u) = fun _ _ ↦ p := funext fun _ ↦ funext fun _ ↦ hu.bottom _
  have hr : postSquare Q (upper u) = fun _ _ ↦ p := funext fun _ ↦ funext fun _ ↦ hu.top _
  have hj := hu.paste_first hv.reverse_first
  have hc := BasedSquare.const p
  rw [capped, postSquare_second, postSquare_second, hl, hr, joint_post,
    hc.add_second (hj.paste_second hc), hj.add_second hc, hu.add_first hv.reverse_first,
    hv.neg_first, BasedSquare.class_const, zero_add, add_zero, sub_eq_add_neg]

end RimPair

end TopologyByExample.CellLike
