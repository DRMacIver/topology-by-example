/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.FinCases

/-!
# A trace test using two functionals

Multiply by an odd determinant to avoid denominators. If the second
matrix of pairings has even trace then the endomorphism cannot have
trace minus one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Module LinearMap

namespace TopologyByExample.PolygonCover

variable {M : Type*} [AddCommGroup M] [Module ℚ M] [FiniteDimensional ℚ M]

private theorem scaled_trace (z w : M) (u v : M →ₗ[ℚ] ℚ) (D : ℚ) (hd : D ≠ 0)
    (uz : u z = D) (uw : u w = 0) (vz : v z = 0) (vw : v w = D)
    (rank : finrank ℚ M ≤ 2) (f : M →ₗ[ℚ] M) :
    finrank ℚ M = 2 ∧ D * trace ℚ M f = u (f z) + v (f w) := by
  have hi : LinearIndependent ℚ ![z, w] := by
    rw [linearIndependent_fin2]
    change w ≠ 0 ∧ ∀ a : ℚ, a • w ≠ z
    refine ⟨fun h ↦ hd ?_, fun a h ↦ hd ?_⟩
    · rw [← vw, h, map_zero]
    · rw [← uz, ← h, map_smul, uw, smul_zero]
  have he : Fintype.card (Fin 2) = finrank ℚ M :=
    le_antisymm hi.fintype_card_le_finrank (by simpa using rank)
  let B := basisOfLinearIndependentOfCardEqFinrank hi he
  have h : D • f = u.smulRight (f z) + v.smulRight (f w) := by
    apply B.ext
    intro i
    have b : B i = ![z, w] i := congrFun (coe_basisOfLinearIndependentOfCardEqFinrank hi he) i
    rw [b]
    fin_cases i <;> simp [uz, uw, vz, vw]
  have h' := congrArg (trace ℚ M) h
  rw [map_smul, smul_eq_mul, map_add, trace_smulRight, trace_smulRight] at h'
  exact ⟨by simpa using he.symm, h'⟩

/-- Two pairings congruent to the standard coordinates modulo two rule
out trace minus one when the two diagonal entries have even sum. -/
theorem rank_trace (z w : M) (u v : M →ₗ[ℚ] ℚ) (f : M →ₗ[ℚ] M)
    (rank : finrank ℚ M ≤ 2) {a b c d A B C D : ℤ}
    (ha : u z = a) (hb : u w = b) (hc : v z = c) (hd : v w = d)
    (hA : u (f z) = A) (hB : u (f w) = B) (hC : v (f z) = C) (hD : v (f w) = D)
    (ea : (a : ZMod 2) = 1) (eb : (b : ZMod 2) = 0)
    (ec : (c : ZMod 2) = 0) (ed : (d : ZMod 2) = 1)
    (e : (A : ZMod 2) + D = 0) :
    finrank ℚ M = 2 ∧ trace ℚ M f ≠ -1 := by
  have odd : ((a * d - b * c : ℤ) : ZMod 2) = 1 := by
    simp [ea, eb, ec, ed]
  have nz : (a : ℚ) * d - (b : ℚ) * c ≠ 0 := by
    have h : a * d - b * c ≠ 0 := fun h ↦ one_ne_zero (odd.symm.trans (by rw [h, Int.cast_zero]))
    exact_mod_cast h
  obtain ⟨r, t⟩ := scaled_trace z w ((d : ℚ) • u - (b : ℚ) • v) ((a : ℚ) • v - (c : ℚ) • u)
    _ nz (by simp [ha, hc]; ring) (by simp [hb, hd]; ring) (by simp [ha, hc]; ring)
    (by simp [hb, hd]; ring) rank f
  refine ⟨r, ?_⟩
  intro ht
  simp only [ht, LinearMap.sub_apply, LinearMap.smul_apply, smul_eq_mul, hA, hB, hC, hD] at t
  have h : (a * d - b * c) * -1 = d * A - b * C + (a * D - c * B) := by
    exact_mod_cast t
  have h' := congrArg (Int.cast : ℤ → ZMod 2) h
  simp only [Int.cast_mul, Int.cast_sub, Int.cast_add, Int.cast_neg, Int.cast_one,
    ea, eb, ec, ed, mul_zero, zero_mul, one_mul, sub_zero, e] at h'
  exact neg_ne_zero.mpr one_ne_zero h'

end TopologyByExample.PolygonCover
