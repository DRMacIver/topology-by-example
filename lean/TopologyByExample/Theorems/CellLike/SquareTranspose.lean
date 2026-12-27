/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.ClippedRotation
public import TopologyByExample.Theorems.CellLike.SquareGroup
public import TopologyByExample.Theorems.CellLike.SquareSweep

/-!
# Transposing a based square negates its class

The clipped rotation gives a homotopy from the initial square
to the transpose reflected in its first coordinate.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

namespace BasedSquare

open HalfInterval

variable {X : Type*} [TopologicalSpace X] {p : X} {u : I → I → X}

theorem transpose (h : BasedSquare p u) :
    squareClass p (fun s t ↦ u t s) = -squareClass p u := by
  let H := fun r s t : I ↦ u (clip (ClippedRotation.x r s t)) (clip (ClippedRotation.y r s t))
  have hc : Continuous (fun z : I × I × I ↦ H z.1 z.2.1 z.2.2) := by
    have hv : Continuous (fun z : I × I × I ↦ ((z.1 : ℝ), (z.2.1 : ℝ), (z.2.2 : ℝ))) :=
      by fun_prop
    exact h.apply_continuous (continuous_clip.comp (ClippedRotation.continuous_x.comp hv))
      (continuous_clip.comp (ClippedRotation.continuous_y.comp hv))
  have hb (r s t : I) (he : s = 0 ∨ s = 1 ∨ t = 0 ∨ t = 1) : H r s t = p :=
    h.boundary (ClippedRotation.boundary _ _ _ he)
  have e : squareClass p u = squareClass p (fun s t ↦ u t (σ s)) := by
    apply SquareSweep.eq
    refine ⟨H, hc, ?_, ?_, ?_⟩
    · intro s t
      exact congrArg₂ u (ClippedRotation.start s t).1 (ClippedRotation.start s t).2
    · intro s t
      exact congrArg₂ u (ClippedRotation.finish s t).1 (ClippedRotation.finish s t).2
    · intro r
      exact ⟨hc.comp (continuous_const.prodMk continuous_id), fun t ↦ hb r 0 t (.inl rfl),
        fun t ↦ hb r 1 t (.inr (.inl rfl)), fun s ↦ hb r s 0 (.inr (.inr (.inl rfl))),
        fun s ↦ hb r s 1 (.inr (.inr (.inr rfl)))⟩
  rw [e.trans h.swap.neg_first, neg_neg]

end BasedSquare

end TopologyByExample.CellLike
