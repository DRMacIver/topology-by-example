/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Period

/-!
# Periods detect divisibility

When the periods vanish modulo an integer, a potential descends
modulo that integer to the surface. Lifting one value on each
chamber orbit and subtracting the corresponding boundary makes
the edge chain divisible. The argument includes modulus zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted.Surface

attribute [local instance] vertexAction edgeAction

variable {t : Signature} (L : Surface t) (m : ℤ)

theorem potential_subtract (z) (h : ∀ k, reduce ℤ m (L.period (L.π z) k) = 0) :
    ∃ b, ∀ w, reduce ℤ m (L.primitive z w - sign w * atCell L.K w b) = 0 := by
  let b : L.F₂ := Finsupp.equivFunOnFinite.symm
    (fun i : Orbits L.K t.W ↦ sign i.out * L.primitive z i.out)
  refine ⟨b, fun w ↦ ?_⟩
  let i := orbitOf L.K w
  obtain ⟨k, hk⟩ := (orbitOf_eq L.K w i.out).mp (Quotient.out_eq i).symm
  have e : k.val.val * i.out = w := hk
  have H := h k
  rw [L.period_apply _ (L.primitive_spec z) k i.out, e] at H
  change reduce ℤ m (L.primitive z w - sign w * (sign i.out * L.primitive z i.out)) = 0
  have he : sign w = sign i.out := (congrArg sign e.symm).trans (sign_translate k.val i.out)
  rw [he, ← mul_assoc, sign_square, one_mul]
  exact H

theorem divide_cycle (z : L.Z) {p} (hp : L.Potential (L.inc z) p)
    (h : ∀ w, reduce ℤ m (p w) = 0) : ∃ y, m • y = z := by
  have hd (e : Edge t) : reduce ℤ m (atCell L.K e (L.inc z)) = 0 := by
    induction e using edge_cases with
    | h d i =>
      have he := hp d.val i
      rw [sign_even, one_mul] at he
      rw [← he, map_sub, h, h, sub_self]
  obtain ⟨w, hw⟩ := divide m (L.inc z) hd
  by_cases hm : m = 0
  · rw [hm, zero_smul] at hw
    exact ⟨0, by rw [smul_zero]; exact Subtype.ext hw⟩
  have he : L.ends w = 0 := by
    apply (smul_eq_zero_iff_right hm).mp
    rw [← map_smul, hw, ends_inc]
  exact ⟨⟨w, he⟩, Subtype.ext hw⟩

theorem period_divisible (v) (h : ∀ k, reduce ℤ m (L.period v k) = 0) :
    reduce L.V m v = 0 := by
  obtain ⟨z, rfl⟩ := L.onto v
  obtain ⟨b, hb⟩ := L.potential_subtract m z h
  have he : L.Potential (L.inc (z - L.bound b))
      (fun w ↦ L.primitive z w - sign w * atCell L.K w b) := by
    rw [map_sub, inc_bound]
    exact (L.primitive_spec z).sub (L.sides_potential b)
  obtain ⟨y, hy⟩ := L.divide_cycle m _ he hb
  exact (reduce_zero _ _).mpr ⟨L.π y, by rw [← map_smul, hy, map_sub, π_bound, sub_zero]⟩

theorem period_injective : Function.Injective L.period := by
  apply (injective_iff_map_eq_zero _).mpr
  intro v hv
  have h := L.period_divisible 0 v (by simp [hv])
  obtain ⟨w, hw⟩ := (reduce_zero _ _).mp h
  rw [← hw, zero_smul]

instance torsion_free : Module.IsTorsionFree ℤ L.V := by
  apply Module.IsTorsionFree.of_smul_eq_zero
  intro m x h
  have he := congrArg L.period h
  rw [map_smul, map_zero, smul_eq_zero] at he
  exact he.imp_right (fun hx ↦ L.period_injective (hx.trans (map_zero _).symm))

instance free_lattice : Module.Free ℤ L.V := by
  have := L.finite_lattice
  infer_instance

theorem fixed_modulo (hr : ⁅(⊤ : Subgroup t.D), L.K⁆ = L.K) (v)
    (h : ∀ g, reduced L.action m g v = v) : v = 0 := by
  obtain ⟨x, rfl⟩ := (multiples L.V m).mkQ_surjective v
  apply L.period_divisible
  apply character_zero L.K hr (fun k ↦ reduce ℤ m (L.period x k))
  · intro k l
    rw [period_mul, map_add]
  intro g k
  have he := h g⁻¹
  change reduce L.V m (L.action g⁻¹ x) = reduce L.V m x at he
  rw [← sub_eq_zero, ← map_sub, reduce_zero] at he
  obtain ⟨y, hy⟩ := he
  have hv := congrArg (fun a ↦ reduce ℤ m (L.period a k)) hy
  simp only [map_smul, map_sub, Pi.smul_apply, Pi.sub_apply, period_action, inv_inv] at hv
  rw [← map_smul, reduce_smul] at hv
  exact sub_eq_zero.mp hv.symm

end TopologyByExample.TriangleGroups.Dual.Twisted.Surface
