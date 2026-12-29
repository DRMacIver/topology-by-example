/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Potential
import Mathlib.Tactic.Abel

/-!
# Local differences and compatible potentials

Local primitives on the two edges incident at each vertex give the
dihedral cycle condition. On a product a mixed square condition
allows the two families of primitives to be chosen compatibly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Weight

open Equiv

variable {t u : Signature} {A : Type*} [AddCommGroup A]

theorem local_closed (U : Weight t A) (p : t.W → Fin 3 → A)
    (hp : ∀ w i j, i ≠ j → U.val w i = p (w * t.s i) j - p w j) : U.Closed := by
  intro i d a
  have ht (w : t.W) (b : A) :
      U.turn i (w, b) = (w * (t.rot i).val, b + p w i - p (w * (t.rot i).val) i) := by
    rw [turn_apply, hp _ _ _ ((by decide : ∀ i : Fin 3, i + 1 ≠ i) i),
      hp _ _ _ ((by decide : ∀ i : Fin 3, i + 2 ≠ i) i)]
    congr 1
    change _ = _ - p (w * (t.s (i + 1) * t.s (i + 2))) i
    rw [← mul_assoc]
    abel
  have pow (m : ℕ) : (U.turn i ^ m) (d.val, a) =
      ((d * t.rot i ^ m).val, a + p d.val i - p (d * t.rot i ^ m).val i) := by
    induction m with
    | zero => simp
    | succ m ih =>
      rw [pow_succ', Perm.mul_apply, ih, ht, pow_succ, ← mul_assoc, Subgroup.coe_mul]
      congr 1
      abel
  rw [pow, Signature.rot_pow, mul_one, add_sub_cancel_right]

/-- Integrate a compatible family of weights on the two chamber graphs. -/
theorem integrate_product (U : u.W → Weight t A) (V : t.W → Weight u A)
    (hu : ∀ y, (U y).Closed) (hv : ∀ x, (V x).Closed)
    (square : ∀ x y i j, (U y).val x i + (V (x * t.s i)).val y j =
      (V x).val y j + (U (y * u.s j)).val x i) :
    ∃ p : t.W → u.W → A, (∀ x y i, p x y - p (x * t.s i) y = (U y).val x i) ∧
      (∀ x y j, p x y - p x (y * u.s j) = (V x).val y j) := by
  obtain ⟨a, -, ha⟩ := (U 1).integrate (hu 1)
  choose b hb kb using fun x ↦ (V x).integrate (hv x)
  refine ⟨fun x y ↦ a x + b x y, ?_, ?_⟩
  · intro x y i
    induction y using u.matrix.toCoxeterSystem.simple_induction_right with
    | one => simp only [hb, add_zero, ha]
    | mul_simple_right y j ih =>
      change a x + b x (y * u.s j) - (a (x * t.s i) + b (x * t.s i) (y * u.s j)) =
        (U (y * u.s j)).val x i
      dsimp only at ih
      rw [eq_sub_iff_add_eq'.mpr (square x y i j).symm, ← ih, ← kb, ← kb]
      abel
  · intro x y j
    dsimp only
    rw [← kb]
    abel

end TopologyByExample.TriangleGroups.Dual.Weight
