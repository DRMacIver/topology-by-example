/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Skew
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Defs

/-!
# A cyclic vector for the skew operator

Starting at a positive vector transverse to the pole and its orthogonal
plane, the first three iterates are independent. This makes the
centralizer of the skew operator commutative.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Function

namespace TopologyByExample.TriangleGroups

namespace Signature

variable {t : Signature} (w : t.D)

/-- Evaluation of quadratic polynomials in the skew operator at a vector. -/
@[expose] def frame (z : Coord) : Coord →ₗ[ℝ] Coord where
  toFun c := c 0 • z + c 1 • skew w z + c 2 • skew w (skew w z)
  map_add' a b := by simp only [Pi.add_apply, add_smul]; abel
  map_smul' a b := by simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, smul_add, mul_smul]

theorem frame_apply (z c) :
    frame w z c = c 0 • z + c 1 • skew w z + c 2 • skew w (skew w z) := rfl

theorem skew_perp (x) : t.form (skew w x) (pole w) = 0 := by
  rw [skew_pole, volume_flip, volume_same, neg_zero]

theorem cyclic {z} (hz : 0 < t.form z z) (hp : t.form z (pole w) ≠ 0)
    (hn : skew w z ≠ 0) : Surjective (frame w z) := by
  apply LinearMap.surjective_of_injective
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  intro c he
  have hq : t.form (skew w z) (skew w z) ≠ 0 :=
    fun h ↦ hn (t.tangent hz (by rw [form_symm, skew_self]) h.ge)
  have h₀ := congrArg (fun x ↦ t.form x (pole w)) he
  simp only [frame_apply, form_add, form_smul, skew_perp, mul_zero, add_zero, form_zero] at h₀
  have ha := (mul_eq_zero.mp h₀).resolve_right hp
  rw [frame_apply, ha, zero_smul, zero_add] at he
  have h₁ := congrArg (fun x ↦ t.form x (skew w z)) he
  simp only [form_add, form_smul, skew_self, mul_zero, add_zero, form_zero] at h₁
  have hb := (mul_eq_zero.mp h₁).resolve_right hq
  rw [hb, zero_smul, zero_add] at he
  have h₂ := congrArg (fun x ↦ t.form x z) he
  simp only [form_smul, skew_swap w z (skew w z), form_zero] at h₂
  have hc := (mul_eq_zero.mp h₂).resolve_right (neg_ne_zero.mpr hq)
  exact coord_ext 0 ha hb hc

theorem frame_natural {u : t.D} (hu : ∀ x, t.act u.val (skew w x) = skew w (t.act u.val x))
    (z a) : t.act u.val (frame w z a) = frame w (t.act u.val z) a := by
  simp only [frame_apply, map_add, map_smul, hu]

theorem frame_symm (z a b) :
    frame w (frame w z a) b = frame w (frame w z b) a := by
  simp only [frame_apply, map_add, map_smul, smul_add, smul_smul]
  simp only [mul_comm (a 0) (b _), mul_comm (a 1) (b _), mul_comm (a 2) (b _)]
  abel

theorem cyclic_commute {z} (h : Surjective (frame w z)) (u v : t.D)
    (hu : ∀ x, t.act u.val (skew w x) = skew w (t.act u.val x))
    (hv : ∀ x, t.act v.val (skew w x) = skew w (t.act v.val x)) : Commute u v := by
  obtain ⟨a, ha⟩ := h (t.act u.val z)
  obtain ⟨b, hb⟩ := h (t.act v.val z)
  have he : t.act u.val (t.act v.val z) = t.act v.val (t.act u.val z) := by
    rw [← ha, ← hb, frame_natural w hu, frame_natural w hv, ← ha, ← hb, frame_symm]
  apply act_ext (t := t) (u := u * v) (v := v * u)
  intro x
  obtain ⟨c, rfl⟩ := h x
  simp only [Subgroup.coe_mul, act_mul, frame_natural w hu, frame_natural w hv, he]

end Signature

end TopologyByExample.TriangleGroups
