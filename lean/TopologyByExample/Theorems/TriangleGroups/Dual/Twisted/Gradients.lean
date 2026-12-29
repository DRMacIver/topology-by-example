/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Balance
public import TopologyByExample.Theorems.TriangleGroups.Dual.Upper
import Mathlib.Tactic.Abel

/-!
# The prism coefficients of a potential

A signed difference on either family of walls satisfies the three
incidence equations. The two vertex sums telescope around the
dihedral orbits and the mixed square sums cancel in pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

open Product Finset

variable {t u : Signature} {A : Type} [AddCommGroup A]

theorem gradient_sum (p : t.W → A) (F : Edge t → A)
    (h : ∀ (d : t.D) i, F (edge d.val i) = p d.val - p (d.val * t.s i))
    (d : t.D) (i : Fin 3) : ∑ k ∈ range (t.n i),
      (F (edge (around d i k).val (i + 1)) - F (edge (around d i k).val (i + 2))) = 0 := by
  let q (k : ℕ) := p ((around d i k).val * t.s (i + 2))
  have step (k : ℕ) : (around d i (k + 1)).val * t.s (i + 2) =
      (around d i k).val * t.s (i + 1) := by
    rw [around, around, pow_succ, ← mul_assoc, Subgroup.coe_mul]
    change _ * (t.s (i + 1) * t.s (i + 2)) * t.s (i + 2) = _
    rw [← mul_assoc, t.cancel']
  have end_eq : q 0 = q (t.n i) := by
    simp only [q, around, pow_zero, t.rot_pow, mul_one]
  rw [← sub_eq_zero.mpr end_eq, ← sum_range_sub']
  apply sum_congr rfl
  intro k _
  unfold q
  rw [h, h, step]
  abel

variable (p : t.W × u.W → A)

/-- Signed differences across walls, computed from the even chamber. -/
def gradient : C₃ t u → A
  | .inl (x, e) => phase x e.pos.val • (p (x, e.pos.val) - p (x, e.pos.val * u.s e.index))
  | .inr (e, y) => phase e.pos.val y • (p (e.pos.val, y) - p (e.pos.val * t.s e.index, y))

theorem gradient_left (x : t.W) (y : u.W) (i) :
    gradient p (i12 (edge x i) y) = phase x y • (p (x, y) - p (x * t.s i, y)) := by
  change phase (pos x i).val y • (p ((pos x i).val, y) - p ((pos x i).val * t.s i, y)) = _
  rcases pos_cases x i with h | h
  · rw [h]
  rw [h, phase_left, t.cancel', neg_smul, ← smul_neg, neg_sub]

theorem gradient_right (x : t.W) (y : u.W) (j) :
    gradient p (i21 x (edge y j)) = phase x y • (p (x, y) - p (x, y * u.s j)) := by
  change phase x (pos y j).val • (p (x, (pos y j).val) - p (x, (pos y j).val * u.s j)) = _
  rcases pos_cases y j with h | h
  · rw [h]
  rw [h, phase_right, u.cancel', neg_smul, ← smul_neg, neg_sub]

/-- The mixed square and vertex equations for a signed gradient. -/
def gradientBalance : Balance t u A where
  fst e y := gradient p (i12 e y)
  snd x e := gradient p (i21 x e)
  fst_sum y := by
    apply gradient_sum (fun x ↦ sign y • p (x, y)) (fun e ↦ gradient p (i12 e y))
    intro d i
    rw [gradient_left, phase, sign_even, one_mul, smul_sub]
  snd_sum x := by
    apply gradient_sum (fun y ↦ sign x • p (x, y)) (fun e ↦ gradient p (i21 x e))
    intro d j
    rw [gradient_right, phase, sign_even, mul_one, smul_sub]
  mixed x y i j := by
    rw [gradient_left, gradient_left, gradient_right, gradient_right, phase_left, phase_right,
      neg_smul, neg_smul, ← sub_eq_add_neg, ← sub_eq_add_neg, ← smul_sub, ← smul_sub]
    exact congrArg (phase x y • ·) (by abel)

end TopologyByExample.TriangleGroups.Dual.Twisted
