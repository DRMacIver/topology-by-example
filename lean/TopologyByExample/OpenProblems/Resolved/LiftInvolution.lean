/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.GroupTheory.Commutator.Basic

/-!
# Lifting a central involution given by quaternion relations

Suppose a normal subgroup maps onto a group and the kernel of the restriction
is central. A commutator of two lifts does not depend on the lifts chosen.
The quaternion relations imply this commutator is an involution. If the target
admits square roots and the commutator projects to a central element, the
involution is central even in the ambient group.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open scoped commutatorElement

namespace TopologyByExample.OpenProblems.Resolved.MinimalRetracts

variable {K L : Type} [Group K] [Group L]

private theorem same_commutator {C : Subgroup K} {p : K →* L}
    (h : ∀ x ∈ C, p x = 1 → ∀ y ∈ C, Commute x y)
    {x y z : K} (hx : x ∈ C) (hy : y ∈ C) (hz : z ∈ C) (he : p x = p y) :
    ⁅x, z⁆ = ⁅y, z⁆ := by
  have hd := h _ (C.mul_mem (C.inv_mem hy) hx)
    (by rw [map_mul, map_inv, he, inv_mul_cancel]) z hz
  calc
    ⁅x, z⁆ = ⁅y * (y⁻¹ * x), z⁆ := by rw [mul_inv_cancel_left]
    _ = ⁅y, z⁆ := by
      rw [commutatorElement_mul_left_eq_conj_mul, hd.commutator_eq, mul_one,
        mul_inv_cancel, one_mul]

/-- The commutator of lifts of quaternion generators is a central involution
in the full group, provided all target elements have square roots. -/
public theorem lift_involution (C : Subgroup K) [hC : C.Normal] (p : K →* L)
    (hs : ∀ x, ∃ y ∈ C, p y = x)
    (h : ∀ x ∈ C, p x = 1 → ∀ y ∈ C, Commute x y)
    (hr : ∀ x : L, ∃ y : L, y ^ 2 = x)
    {a b t : L} (ha : a ^ 2 = t) (hb : b ^ 2 = t) (hab : ⁅a, b⁆ = t)
    (ht : ∀ x, Commute x t) :
    ∃ c : K, p c = t ∧ c ^ 2 = 1 ∧ ∀ g : K, Commute g c := by
  obtain ⟨u, hu, eu⟩ := hs a
  obtain ⟨v, hv, ev⟩ := hs b
  let c := ⁅u, v⁆
  have hc : c ∈ C := C.mul_mem (C.mul_mem (C.mul_mem hu hv) (C.inv_mem hu)) (C.inv_mem hv)
  have ec : p c = t := by rw [show c = ⁅u, v⁆ from rfl, map_commutatorElement, eu, ev, hab]
  have eu2 : p (u ^ 2) = p c := by rw [map_pow, eu, ha, ec]
  have ev2 : p (v ^ 2) = p c := by rw [map_pow, ev, hb, ec]
  have hcu : Commute c u := commutatorElement_eq_one_iff_commute.mp
    ((same_commutator h hc (C.pow_mem hu 2) hu eu2.symm).trans
      ((Commute.refl u).pow_left 2).commutator_eq)
  have hcv : Commute c v := commutatorElement_eq_one_iff_commute.mp
    ((same_commutator h hc (C.pow_mem hv 2) hv ev2.symm).trans
      ((Commute.refl v).pow_left 2).commutator_eq)
  have h2 : c ^ 2 = 1 :=
    (hcu.symm.commutatorElement_pow_left 2).trans
      ((same_commutator h (C.pow_mem hu 2) hc hv eu2).trans hcv.commutator_eq)
  refine ⟨c, ec, h2, fun g ↦ ?_⟩
  obtain ⟨w, hw⟩ := hr (p g)
  obtain ⟨y, hy, ey⟩ := hs w
  have hd : ⁅y, c⁆ ∈ C := C.mul_mem (hC.conj_mem c hc y) (C.inv_mem hc)
  have hd' := h _ hd (by rw [map_commutatorElement, ec, (ht _).commutator_eq])
  have hy2 : Commute (y ^ 2) c := by
    apply commutatorElement_eq_one_iff_commute.mp
    rw [← (hd' y hy).symm.commutatorElement_pow_left, (hd' c hc).symm.commutatorElement_pow_right,
      h2, commutatorElement_one_right]
  let k := g * (y ^ 2)⁻¹
  have ek : p k = 1 := by
    rw [show k = g * (y ^ 2)⁻¹ from rfl, map_mul, map_inv, map_pow, ey, hw, mul_inv_cancel]
  have hk : Commute k c := by
    apply mul_right_cancel (b := k⁻¹)
    rw [show c = ⁅u, v⁆ from rfl, conjugate_commutatorElement,
      same_commutator h (hC.conj_mem u hu k) hu (hC.conj_mem v hv k)
        (by rw [map_mul, map_mul, map_inv, ek, one_mul, inv_one, mul_one]),
      mul_inv_cancel_right]
    apply inv_injective
    rw [commutatorElement_inv, commutatorElement_inv]
    exact same_commutator h (hC.conj_mem v hv k) hv hu
      (by rw [map_mul, map_mul, map_inv, ek, one_mul, inv_one, mul_one])
  simpa only [k, inv_mul_cancel_right] using hk.mul_left hy2

end TopologyByExample.OpenProblems.Resolved.MinimalRetracts
