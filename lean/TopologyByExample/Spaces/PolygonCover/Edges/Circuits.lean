/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Edges.Products
public import TopologyByExample.Spaces.PolygonCover.Arithmetic.Even

/-!
# Reading the two halves of a circuit

A crossed integer on a circuit has even value. The three half-values
are precisely the differences read off by eliminating the square
equations, with a harmless change of sign.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover.Edges

variable {H : Type*} [Group H] {s : H → F} (E : Edges H) (hs : Character s)

include hs

theorem loop_zero (i j : V) : s (E.loop 0 i j) = 0 := by
  have h := hs (E.loop 0 i j) (E.step (0 + label j) i)
  rw [show E.loop 0 i j * E.step (0 + label j) i = E.step 0 i by
    rw [loop, inv_mul_cancel_right], E.stable hs i (0 + label j)] at h
  exact add_right_cancel (h.symm.trans (zero_add _).symm)

theorem circuits_zero (i : Fin 3) : s (E.circuits i) = 0 := by
  fin_cases i
  · exact E.loop_zero hs 2 0
  · exact E.loop_zero hs 7 5
  · exact E.loop_zero hs 10 5

variable (t : Crossed s)

theorem loop_val (i j : V) : t.val (E.loop 0 i j) = 2 * -E.half t i (label j) := by
  have h := t.mul (E.loop 0 i j) (E.step (0 + label j) i)
  rw [E.loop_zero hs, sign_zero, one_mul, show
    E.loop 0 i j * E.step (0 + label j) i = E.step 0 i by rw [loop, inv_mul_cancel_right],
    zero_add] at h
  have e := E.twice t i (label j)
  omega

/-- The three circuit values and their reductions. -/
theorem circuit_values :
    ∃ v : Fin 3 → ℤ, (∀ i, t.val (E.circuits i) = 2 * v i) ∧
      (fun i ↦ (v i : F)) = circuit (E.row t.parity) (E.row (s + t.parity)) := by
  let v : Fin 3 → ℤ := ![-E.half t 2 a, -E.half t 7 c, -E.half t 10 c]
  refine ⟨v, ?_, ?_⟩
  · intro i
    fin_cases i
    · exact E.loop_val hs t 2 0
    · exact E.loop_val hs t 7 5
    · exact E.loop_val hs t 10 5
  obtain ⟨-, hx, hy, hz⟩ := (E.linear t hs).eliminate
  have minus (z : ℤ) : ((-z : ℤ) : F) = z := by
    rw [Int.cast_neg, neg_eq_iff_add_eq_zero]
    exact add_same _
  funext i
  fin_cases i
  · exact (minus _).trans hx.symm
  · exact (minus _).trans hy.symm
  · exact (minus _).trans hz.symm

end TopologyByExample.PolygonCover.Edges
