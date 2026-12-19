/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin025
import all TopologyByExample.Spaces.SparseTwin025

/-!
# Translation on the rational affine plane with the co-line topology

Translation increases the first coordinate by one, giving both a fixed-point-free
homeomorphism and an element of infinite order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace

attribute [local instance] planeTopology

private noncomputable def move : Space ≃ₜ Space :=
  (equivPlane.trans (affineHomeo (AffineEquiv.constVAdd ℚ Plane (1, 0)))).trans equivPlane.symm

private theorem move_fst (x : Space) : (move x).val.1 = 1 + x.val.1 := rfl

/-- The first coordinate of every point changes under translation. -/
theorem not_homeomorphismFixedPointProperty : ¬HomeomorphismFixedPointProperty Space := by
  intro h
  obtain ⟨x, hx⟩ := h.out move
  have he := move_fst x
  rw [hx] at he
  exact one_ne_zero (add_right_cancel (he.symm.trans (zero_add _).symm))

/-- Translation along the first axis has infinite order. -/
theorem not_torsionHomeomorphismGroup : ¬TorsionHomeomorphismGroup Space := by
  intro h
  obtain ⟨n, hn, he⟩ := h.out move
  have hf (m : ℕ) : ((move : Space → Space)^[m] ⟨0⟩).val.1 = m := by
    induction m with
    | zero => exact (Nat.cast_zero (R := ℚ)).symm
    | succ m ih => rw [Function.iterate_succ_apply', move_fst, ih, Nat.cast_succ, add_comm]
  have hz := hf n
  rw [he] at hz
  exact hn.ne' (Nat.cast_eq_zero.mp (show (n : ℚ) = 0 from hz.symm))

end TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace
