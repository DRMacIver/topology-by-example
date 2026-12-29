/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Realization.Basic
public import Mathlib.Algebra.BigOperators.Field
public import Mathlib.Topology.Algebra.Field

/-!
# Positive reweighting of simplicial coordinates

Multiplying the coordinates by positive factors and normalizing again
gives a homeomorphism preserving each open simplex. Its inverse uses
the reciprocal factors.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

namespace Realization

variable {V : Type*} [Fintype V] {K : PreAbstractSimplicialComplex V}
  {a b : V → ℝ}

private theorem reweight_sum_pos (ha : ∀ i, 0 < a i) (x : Realization K) :
    0 < ∑ i, a i * x.val i := by
  obtain ⟨i, hi⟩ := x.support_nonempty
  exact sum_pos' (fun j _ ↦ mul_nonneg (ha j).le (x.nonneg j))
    ⟨i, mem_univ i, mul_pos (ha i) ((x.mem_support i).mp hi)⟩

/-- Multiply all barycentric coordinates by prescribed positive factors
and normalize to total mass one. -/
def reweight (ha : ∀ i, 0 < a i) (x : Realization K) : Realization K :=
  ⟨fun i ↦ a i * x.val i / ∑ j, a j * x.val j, by
    have hs := reweight_sum_pos ha x
    refine ⟨fun i ↦ div_nonneg (mul_nonneg (ha i).le (x.nonneg i)) hs.le,
      ?_, x.support, x.support_mem, fun i hi ↦ ?_⟩
    · rw [← sum_div]
      exact div_self hs.ne'
    · exact (x.mem_support i).mpr ((mul_pos_iff_of_pos_left (ha i)).mp
        ((div_pos_iff_of_pos_right hs).mp hi))⟩

theorem reweight_val (ha : ∀ i, 0 < a i) (x : Realization K) (i : V) :
    (reweight ha x).val i = a i * x.val i / ∑ j, a j * x.val j := rfl

@[simp] theorem support_reweight (ha : ∀ i, 0 < a i) (x : Realization K) :
    (reweight ha x).support = x.support := by
  ext i
  rw [mem_support, mem_support, reweight_val, div_pos_iff_of_pos_right (reweight_sum_pos ha x),
    mul_pos_iff_of_pos_left (ha i)]

theorem continuous_reweight (ha : ∀ i, 0 < a i) :
    Continuous (reweight (K := K) ha) := by
  have hc (i : V) : Continuous (fun x : Realization K ↦ a i * x.val i) :=
    continuous_const.mul (continuous_coord _ _)
  exact Continuous.subtype_mk (continuous_pi fun i ↦
    (hc i).div (continuous_finsetSum _ (fun j _ ↦ hc j))
      (fun x ↦ (reweight_sum_pos ha x).ne')) _

/-- Reweighting twice by mutually inverse coordinate factors cancels. -/
theorem reweight_cancel (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (hba : ∀ i, b i * a i = 1) (x : Realization K) : reweight hb (reweight ha x) = x := by
  let s := ∑ j, a j * x.val j
  have hs : 0 < s := reweight_sum_pos ha x
  have hi (i : V) : b i * (reweight ha x).val i = x.val i / s := by
    rw [reweight_val, ← mul_div_assoc, ← mul_assoc, hba, one_mul]
  have he : (∑ i, b i * (reweight ha x).val i) = 1 / s := by
    rw [sum_congr rfl (fun i _ ↦ hi i), ← sum_div, x.sum_eq_one]
  refine Subtype.ext (funext fun i ↦ ?_)
  rw [reweight_val, he, hi, div_div_div_cancel_right₀ hs.ne', div_one]

/-- Reweighting by positive factors is a homeomorphism. -/
def reweightHomeomorph (K : PreAbstractSimplicialComplex V) (ha : ∀ i, 0 < a i) :
    Realization K ≃ₜ Realization K where
  toFun := reweight ha
  invFun := reweight (a := fun i ↦ (a i)⁻¹) (fun i ↦ inv_pos.mpr (ha i))
  left_inv := reweight_cancel _ _ (fun i ↦ inv_mul_cancel₀ (ha i).ne')
  right_inv := reweight_cancel _ _ (fun i ↦ mul_inv_cancel₀ (ha i).ne')
  continuous_toFun := continuous_reweight _
  continuous_invFun := continuous_reweight _

end Realization

end TopologyByExample.PL
