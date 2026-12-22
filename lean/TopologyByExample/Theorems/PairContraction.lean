/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HilbertPairs
public import Mathlib.Topology.Homotopy.Contractible

/-!
# Contracting the ordered pairs of distinct points of the Hilbert cube

Interpolate both points towards their right shifts. This preserves
distinctness by the first coordinate at which the two points differ.
Both new zeroth coordinates are now zero, so we can move one to zero
and the other to the first basis vector without a collision.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set
open scoped unitInterval

namespace TopologyByExample.HilbertPairs

private def shift (x : Cube) : Cube
  | 0 => 0
  | n + 1 => x n

private theorem continuous_shift : Continuous shift := by
  apply continuous_pi
  rintro (_ | n)
  · exact continuous_const
  · exact continuous_apply n

private theorem shift_injective : Function.Injective shift :=
  fun _ _ h ↦ funext fun n ↦ congrFun h (n + 1)

private def blend (t : I) (x y : Cube) : Cube := fun n ↦ Icc.convexComb (x n) (y n) t

private theorem blend_zero (x y : Cube) : blend 0 x y = x := funext fun _ ↦ Icc.convexComb_zero _ _

private theorem blend_one (x y : Cube) : blend 1 x y = y := funext fun _ ↦ Icc.convexComb_one _ _

private theorem injective_blend_shift (t : I) :
    Function.Injective (fun x : Cube ↦ blend t x (shift x)) := by
  intro x y he
  by_cases ht : t = 1
  · exact shift_injective (by simpa only [ht, blend_one] using he)
  have hn : 1 - (t : ℝ) ≠ 0 := sub_ne_zero.mpr (fun h ↦ ht (Subtype.ext h.symm))
  have step (n : ℕ) (h : shift x n = shift y n) : x n = y n := by
    have hv := congrArg Subtype.val (congrFun he n)
    simp only [blend, Icc.coe_convexComb, h, add_left_inj] at hv
    exact Subtype.ext (mul_left_cancel₀ hn hv)
  funext n
  induction n with
  | zero => exact step 0 rfl
  | succ n ih => exact step (n + 1) ih

private def target : Total :=
  ⟨(0, fun n ↦ if n = 0 then 1 else 0), fun h ↦ by simpa using congrFun h 0⟩

private theorem blend_target_ne (t : I) (p : Total) :
    blend t (shift p.val.1) target.val.1 ≠ blend t (shift p.val.2) target.val.2 := by
  by_cases ht : t = 0
  · simpa only [ht, blend_zero] using shift_injective.ne p.property
  intro he
  exact ht (by simpa [blend, target, shift] using (congrFun he 0).symm)

/-- Ordered pairs contract by first shifting both points, then separating
their initial coordinates as the remaining coordinates decrease to zero. -/
theorem contractible : ContractibleSpace Total := by
  let S : C(Total, Total) :=
    ⟨fun p ↦ ⟨(shift p.val.1, shift p.val.2), shift_injective.ne p.property⟩, by
      apply Continuous.subtype_mk
      have := continuous_shift
      fun_prop⟩
  let H : (ContinuousMap.id Total).Homotopy S := {
    toFun := fun z ↦ ⟨(_, _), (injective_blend_shift z.1).ne z.2.property⟩
    continuous_toFun := by
      apply Continuous.subtype_mk
      have := continuous_shift
      fun_prop
    map_zero_left := fun _ ↦ Subtype.ext (Prod.ext (blend_zero _ _) (blend_zero _ _))
    map_one_left := fun _ ↦ Subtype.ext (Prod.ext (blend_one _ _) (blend_one _ _))
  }
  let K : S.Homotopy (ContinuousMap.const Total target) := {
    toFun := fun z ↦ ⟨(_, _), blend_target_ne z.1 z.2⟩
    continuous_toFun := by
      apply Continuous.subtype_mk
      have := continuous_shift
      fun_prop
    map_zero_left := fun _ ↦ Subtype.ext (Prod.ext (blend_zero _ _) (blend_zero _ _))
    map_one_left := fun _ ↦ Subtype.ext (Prod.ext (blend_one _ _) (blend_one _ _))
  }
  exact (contractible_iff_id_nullhomotopic _).mpr ⟨target, ⟨H.trans K⟩⟩

end TopologyByExample.HilbertPairs
