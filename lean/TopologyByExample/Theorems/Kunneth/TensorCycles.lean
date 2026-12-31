/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Kunneth.Cycles
public import TopologyByExample.Theorems.Kunneth.Models

/-!
# Tensor products of cycles

The Leibniz rule makes a tensor of cycles a cycle, and a tensor
with one boundary and one cycle a boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.Kunneth

open CWComplexes.Hopf

universe u

set_option linter.concreteInstances false

variable [ChainCoefficients]

variable {A B : Chains.{u}}

theorem tensor_cycle (x : Cycles A) (y : Cycles B) :
    (tensor A B).d (tens x.val y.val) = 0 := by
  rw [d_tens, show A.d x.val = 0 from x.property, show B.d y.val = 0 from y.property]
  simp only [map_zero, LinearMap.zero_apply, add_zero]

/-- Elementary tensors of total cycles. -/
def tensorCycle : Cycles A →ₗ[𝕜] Cycles B →ₗ[𝕜] Cycles (tensor A B) :=
  LinearMap.mk₂ 𝕜 (fun x y ↦ ⟨tens x.val y.val, tensor_cycle x y⟩)
    (fun x x' y ↦ Subtype.ext (LinearMap.congr_fun (map_add tens x.val x'.val) y.val))
    (fun a x y ↦ Subtype.ext (LinearMap.congr_fun (map_smul tens a x.val) y.val))
    (fun x y y' ↦ Subtype.ext (map_add (tens x.val) y.val y'.val))
    (fun a x y ↦ Subtype.ext (map_smul (tens x.val) a y.val))

theorem tensor_boundary_left (x : Cycles A) (y : Cycles B) {w : V A.B}
    (hx : A.d w = x.val) : ∃ z, (tensor A B).d z = (tensorCycle x y).val := by
  refine ⟨tens w y.val, ?_⟩
  rw [d_tens, hx, show B.d y.val = 0 from y.property, map_zero, add_zero]
  rfl

theorem sign_sign (A : Chains.{u}) (x : V A.B) : sign A (sign A x) = x := by
  induction x using lin with
  | zero => simp only [map_zero]
  | add a b ha hb => simp only [map_add, ha, hb]
  | smul r a ha => simp only [map_smul, ha]
  | basis i => rw [sign_e, map_smul, sign_e, smul_smul, ← mul_pow, neg_mul_neg, one_mul,
      one_pow, one_smul]

theorem tensor_boundary_right (x : Cycles A) (y : Cycles B) {w : V B.B}
    (hy : B.d w = y.val) : ∃ z, (tensor A B).d z = (tensorCycle x y).val := by
  have hd := sign_d A x.val
  rw [show A.d x.val = 0 from x.property, map_zero, eq_comm, neg_eq_zero] at hd
  refine ⟨tens (sign A x.val) w, ?_⟩
  rw [d_tens, hd, map_zero, LinearMap.zero_apply, zero_add, sign_sign, hy]
  rfl

end TopologyByExample.Kunneth
