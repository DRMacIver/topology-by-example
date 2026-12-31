/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.ChainMap
public import TopologyByExample.Theorems.TriangleGroups.Dual.FiniteOrbits
public import TopologyByExample.Theorems.TriangleGroups.Dual.Orientation

/-!
# The signed sum of chambers on a compact quotient

Reading an edge coefficient downstairs adds the coefficients of
its incident chambers. Thus in a cycle adjacent chambers alternate
in sign, and the cycle is determined by its value at the origin.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual

attribute [local instance] act₀ act₁ act₂

variable {t : Signature} (P : Subgroup t.D)

theorem coeff_boundary (z : Ch t.W) (w : t.W) (i : Fin 3) :
    coeff P (d₂ t z) (edge w i) = coeff P z w + coeff P z (w * t.s i) := by
  have := chamber_free P
  have := edge_free P
  have h : sample P (edge w i) (d₂ t z) = sample P w z + sample P (w * t.s i) z := by
    ext g
    simp only [sample_apply, Finsupp.add_apply]
    change d₂ t z (tr₁ g.val (edge w i)) =
      z (g.val.val * w) + z (g.val.val * (w * t.s i))
    rw [tr₁_edge, d₂_coeff, mul_assoc]
  rw [coeff_sample, h, map_add, ← coeff_sample, ← coeff_sample]

theorem orientation [P.FiniteIndex] : ∃ z : Ch t.W, ∀ w, coeff P z w = sign w := by
  have := finite₂ P
  obtain ⟨z, hz⟩ := lift_invariant P (S := t.W) (m := 0) (fun w ↦ (sign w : ZMod 0))
    fun g w ↦ congrArg (fun n : ℤ ↦ (n : ZMod 0)) (sign_translate g.val w)
  exact ⟨z, fun w ↦ hz w⟩

theorem orientation_cycle (z : Ch t.W) (h : ∀ w, coeff P z w = sign w) :
    descend P (d₂ t z) = 0 := by
  rw [descend_eq_zero]
  intro e
  induction e using edge_cases with
  | h d i => rw [coeff_boundary, h, h, sign_step, add_neg_cancel]

theorem cycle_coeff (z : Ch t.W) (h : descend P (d₂ t z) = 0) (w : t.W) :
    coeff P z w = coeff P z 1 * sign w := by
  induction w using t.matrix.toCoxeterSystem.simple_induction_right with
  | one => simp [sign]
  | mul_simple_right w i ih =>
    change coeff P z (w * t.s i) = coeff P z 1 * sign (w * t.s i)
    have he := (descend_eq_zero P _).mp h (edge w i)
    rw [coeff_boundary, ih] at he
    rw [sign_step, mul_neg]
    exact eq_neg_of_add_eq_zero_right he

theorem cycle_multiple (u : Ch t.W) (hu : ∀ w, coeff P u w = sign w)
    (z : Ch t.W) (hz : descend P (d₂ t z) = 0) :
    descend P z = coeff P z 1 • descend P u := by
  ext x
  obtain ⟨w, rfl⟩ := orbitOf_surjective P x
  rw [Finsupp.smul_apply, smul_eq_mul]
  exact (cycle_coeff P z hz w).trans (congrArg (coeff P z 1 * ·) (hu w).symm)

end TopologyByExample.TriangleGroups.Dual
