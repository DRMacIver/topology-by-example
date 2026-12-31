/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Reflections
public import TopologyByExample.Theorems.TriangleGroups.Spin
public import TopologyByExample.Theorems.TriangleGroups.Lift
import Mathlib.Tactic.Ring

/-!
# The linear action of the triangle group

We iterate the two-coordinate sine recurrence while the third height
remains fixed. One full turn gives the defining relations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Real

namespace TopologyByExample.TriangleGroups

namespace Signature

variable (t : Signature)

private theorem turn_step (i) {x : Coord} {u v : ℝ} {k : ℕ}
    (h : Spin (t.angle i) (k * t.angle i) u v (x (i + 2)) (x (i + 1))) :
    Spin (t.angle i) ((k + 2 : ℕ) * t.angle i) u v
      (t.ref (i + 1) (t.ref (i + 2) x) (i + 2))
      (t.ref (i + 1) (t.ref (i + 2) x) (i + 1)) := by
  have a := t.ref_last (i + 2) x
  have b := t.ref_next (i + 1) (t.ref (i + 2) x)
  rw [cyc₂₂, cyc₂₁] at a
  rw [cyc₁₁, cyc₁₂] at b
  rw [b, ref_self, ref_self, a]
  exact h.step_nat.step_nat

private theorem turn (i) (x : Coord) (k : ℕ) :
    let y := ((t.ref (i + 1) * t.ref (i + 2)) ^ k) x
    t.height i y = t.height i x ∧
      Spin (t.angle i) ((2 * k : ℕ) * t.angle i) (x (i + 2)) (x (i + 1))
        (y (i + 2)) (y (i + 1)) := by
  induction k with
  | zero =>
    simp only [mul_zero, Nat.cast_zero, zero_mul, pow_zero]
    exact ⟨rfl, Spin.start _ _ _⟩
  | succ k ih =>
    rw [pow_succ', Nat.mul_succ]
    refine ⟨?_, t.turn_step i ih.2⟩
    rw [mul_apply_eq_comp, mul_apply_eq_comp,
      height_ref_ne _ ((by decide : ∀ i : Fin 3, i ≠ i + 1) i),
      height_ref_ne _ ((by decide : ∀ i : Fin 3, i ≠ i + 2) i)]
    exact ih.1

theorem height_ext (i) {x y : Coord} (h : t.height i x = t.height i y)
    (hu : x (i + 1) = y (i + 1)) (hv : x (i + 2) = y (i + 2)) : x = y := by
  simp only [height, hu, hv, add_left_inj] at h
  exact coord_ext i (mul_left_cancel₀ (t.weight_pos _).ne' h) hu hv

theorem ref_pow (i) : (t.ref (i + 1) * t.ref (i + 2)) ^ t.n i = 1 := by
  apply LinearEquiv.ext
  intro x
  have h := t.turn i x (t.n i)
  simp only [Nat.cast_mul, Nat.cast_ofNat, mul_assoc, full_angle] at h
  have he := Spin.full (t.sin_angle_pos i) h.2
  exact t.height_ext i h.1 he.2 he.1

private theorem relations : t.matrix.IsLiftable t.ref :=
  liftable _ (fun i ↦ LinearEquiv.ext (t.ref_ref i)) (t.ref_pow)

/-- The wall representation on the three-dimensional vector space. -/
def act : t.W →* (Coord ≃ₗ[ℝ] Coord) :=
  t.matrix.toCoxeterSystem.lift ⟨t.ref, t.relations⟩

@[simp] theorem act_s (i) : t.act (t.s i) = t.ref i :=
  t.matrix.toCoxeterSystem.lift_apply_simple t.relations i

theorem act_one (x : Coord) : t.act 1 x = x := by rw [map_one]; rfl

theorem act_mul (u v : t.W) (x : Coord) : t.act (u * v) x = t.act u (t.act v x) := by
  rw [map_mul]; rfl

theorem act_cancel (u : t.W) (x : Coord) : t.act u (t.act u⁻¹ x) = x := by
  rw [← act_mul, mul_inv_cancel, act_one]

theorem act_cancel' (u : t.W) (x : Coord) : t.act u⁻¹ (t.act u x) = x := by
  rw [← act_mul, inv_mul_cancel, act_one]

@[simp] theorem invariant (w : t.W) (x y : Coord) :
    t.form (t.act w x) (t.act w y) = t.form x y := by
  induction w using t.matrix.toCoxeterSystem.simple_induction_left with
  | one => rw [act_one, act_one]
  | mul_simple_left w i ih =>
    change t.form (t.act (t.s i * w) x) (t.act (t.s i * w) y) = _
    rw [act_mul, act_mul, act_s, form_ref, ih]

theorem act_mem (w : t.W) {x : Coord} (h : x ∈ t.sheet) : t.act w x ∈ t.sheet := by
  induction w using t.matrix.toCoxeterSystem.simple_induction_left with
  | one => rwa [act_one]
  | mul_simple_left w i ih =>
    change t.act (t.s i * w) x ∈ t.sheet
    rw [act_mul, act_s]
    exact t.ref_mem _ ih

theorem act_rot (i) (x : Coord) (k : ℕ) :
    let y := t.act ((t.rot i).val ^ k) x
    t.height i y = t.height i x ∧
      Spin (t.angle i) ((2 * k : ℕ) * t.angle i) (x (i + 2)) (x (i + 1))
        (y (i + 2)) (y (i + 1)) := by
  rw [show (t.rot i).val = t.s (i + 1) * t.s (i + 2) from rfl,
    map_pow, map_mul, act_s, act_s]
  exact t.turn i x k

end Signature

end TopologyByExample.TriangleGroups
