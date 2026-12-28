/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Carmichael
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.Subgroup.Center
import Mathlib.Tactic.Group

/-!
# Lifting three-cycles in a central extension

A commutator supplies a lift of order three compatible with simultaneous
inversion. No chosen section of the quotient is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Subgroup
open scoped commutatorElement

namespace TopologyByExample.TriangleGroups

namespace Extension

variable {E G : Type*} [Group E] [Group G] {f : E →* G}

/-- Commutators in a central extension depend only on the two images. -/
theorem commutator_congr (hc : f.ker ≤ center E) {x y x' y' : E}
    (hx : f x = f x') (hy : f y = f y') : ⁅x, y⁆ = ⁅x', y'⁆ := by
  have hz {a b : E} (h : f a = f b) (c : E) : ⁅b⁻¹ * a, c⁆ = 1 := by
    apply commutatorElement_eq_one_iff_mul_comm.mpr
    exact (mem_center_iff.mp (hc (show b⁻¹ * a ∈ f.ker from
      by simp [MonoidHom.mem_ker, h])) c).symm
  conv_lhs =>
    rw [← mul_inv_cancel_left x' x, ← mul_inv_cancel_left y' y]
  rw [commutatorElement_mul_left_eq_conj_mul, hz hx]
  have hy' := congrArg Inv.inv (hz hy x')
  rw [commutatorElement_inv, inv_one] at hy'
  rw [commutatorElement_mul_right_eq_mul_conj, hy']
  simp

/-- Lifts of generators generate a perfect central extension. -/
theorem lift_generates [Group.IsPerfect E] (hc : f.ker ≤ center E) {H : Subgroup E}
    (h : ∀ x, ∃ y ∈ H, f x = f y) : H = ⊤ := by
  rw [eq_top_iff, ← Group.IsPerfect.commutator_eq_top (G := E)]
  apply commutator_le.mpr
  intro x _ y _
  obtain ⟨x', hx', hx⟩ := h x
  obtain ⟨y', hy', hy⟩ := h y
  rw [commutator_congr hc hx hy, commutatorElement_def]
  exact H.mul_mem (H.mul_mem (H.mul_mem hx' hy') (H.inv_mem hx')) (H.inv_mem hy')

variable {u t v : E}

private theorem crosses (hc : f.ker ≤ center E) (ht : f t * f u * (f t)⁻¹ = (f u)⁻¹) :
    Commute (t * u * t⁻¹) u := by
  have hm : t * u * t⁻¹ * u ∈ f.ker := by simp [MonoidHom.mem_ker, ht]
  have h := mem_center_iff.mp (hc hm) u
  exact mul_right_cancel (b := u) (by simpa only [← mul_assoc] using h.symm)

/-- A lift inverted modulo the centre gives a canonical cube root of unity
after taking the commutator. -/
theorem lift_three (hc : f.ker ≤ center E) (h : (f u) ^ 3 = 1)
    (ht : f t * f u * (f t)⁻¹ = (f u)⁻¹) :
    f ⁅t, u⁆ = f u ∧ ⁅t, u⁆ ^ 3 = 1 := by
  have h₃ : u ^ 3 ∈ f.ker := by simpa [MonoidHom.mem_ker] using h
  constructor
  · rw [commutatorElement_def, map_mul, map_mul, map_mul, map_inv, map_inv,
      ht, ← mul_inv_rev, sq_eq_inv h, inv_inv]
  · rw [commutatorElement_def, (crosses hc ht).inv_right.mul_pow, conj_pow, inv_pow,
      mem_center_iff.mp (hc h₃) t, mul_inv_cancel_right, mul_inv_cancel]


/-- A common inverter commuting with the chosen inverter in the finite
group acts by inversion on this normalized lift. -/
theorem lift_inverted (hc : f.ker ≤ center E) (ht : f t * f u * (f t)⁻¹ = (f u)⁻¹)
    (hvt : Commute (f v) (f t)) (hv : f v * f u * (f v)⁻¹ = (f u)⁻¹) :
    v * ⁅t, u⁆ * v⁻¹ = ⁅t, u⁆⁻¹ := by
  have eqt : f (v * t * v⁻¹) = f t := by simp [hvt.eq]
  have equ : f (v * u * v⁻¹) = f (u⁻¹) := by simp [hv]
  calc
    _ = ⁅v * t * v⁻¹, v * u * v⁻¹⁆ := by simp only [commutatorElement_def]; group
    _ = ⁅t, u⁻¹⁆ := commutator_congr hc eqt equ
    _ = _ := by
      rw [commutatorElement_def, commutatorElement_def, inv_inv, ← conj_inv,
        (crosses hc ht).inv_left.eq]
      group

/-- The defect in a quadratic relation is killed by two. -/
theorem defect (hc : f.ker ≤ center E) (h : (f u * f v) ^ 2 = 1)
    (hu : t * u * t⁻¹ = u⁻¹) (hv : t * v * t⁻¹ = v⁻¹) : ((u * v) ^ 2) ^ 2 = 1 := by
  have hz := mem_center_iff.mp (hc (show (u * v) ^ 2 ∈ f.ker by simp [MonoidHom.mem_ker, h]))
  have eq : (u * v) ^ 2 = ((u * v) ^ 2)⁻¹ := by
    calc
      _ = t * (u * v) ^ 2 * t⁻¹ := by rw [hz, mul_inv_cancel_right]
      _ = (u⁻¹ * v⁻¹) ^ 2 := by rw [← conj_pow, ← conj_mul, hu, hv]
      _ = (u⁻¹ * (u * v) ^ 2 * (u⁻¹)⁻¹)⁻¹ := by simp only [sq]; group
      _ = _ := by rw [hz, mul_inv_cancel_right]
  rw [sq, ← eq_inv_iff_mul_eq_one]
  exact eq

end Extension

end TopologyByExample.TriangleGroups
