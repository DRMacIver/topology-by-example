/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Lift
import Mathlib.Tactic.Abel

/-!
# Integrating weights on a triangle group

A weight attached to a chamber and a wall is negated when the wall
is crossed. If it sums to zero on the dihedral cycles through even
chambers, it is a difference of vertex potentials on the chamber graph.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual

open Equiv

variable {t : Signature} {A : Type*} [AddCommGroup A]

/-- An antisymmetric weight on the chamber graph. -/
structure Weight (t : Signature) (A : Type*) [AddCommGroup A] where
  /-- The weight leaving a chamber across a specified wall. -/
  val : t.W → Fin 3 → A
  /-- Reversing a crossing negates its weight. -/
  rev : ∀ w i, val (w * t.s i) i = -val w i

namespace Weight

variable (U : Weight t A)

/-- Crossing a wall, subtracting the weight from the running potential. -/
def step (i : Fin 3) : Perm (t.W × A) where
  toFun p := (p.1 * t.s i, p.2 - U.val p.1 i)
  invFun p := (p.1 * t.s i, p.2 - U.val p.1 i)
  left_inv p := by simp [U.rev]
  right_inv p := by simp [U.rev]

theorem step_apply (i : Fin 3) (w : t.W) (a : A) :
    U.step i (w, a) = (w * t.s i, a - U.val w i) := rfl

@[simp] theorem step_inv (i : Fin 3) : (U.step i)⁻¹ = U.step i := rfl

theorem step_sq (i : Fin 3) : U.step i * U.step i = 1 :=
  (show (U.step i)⁻¹ * U.step i = 1 from inv_mul_cancel _)

/-- One two-step turn about the vertex of type `i`. -/
def turn (i : Fin 3) := U.step (i + 2) * U.step (i + 1)

/-- The dihedral cycles preserve the potential at every even chamber. -/
def Closed : Prop := ∀ (i : Fin 3) (d : t.D) (a : A),
  (U.turn i ^ t.n i) (d.val, a) = (d.val, a)

theorem turn_apply (i : Fin 3) (w : t.W) (a : A) :
    U.turn i (w, a) = (w * (t.rot i).val,
      a - U.val w (i + 1) - U.val (w * t.s (i + 1)) (i + 2)) := by
  simp only [turn, Perm.mul_apply, step_apply, Signature.rot, mul_assoc]

private theorem step_move (i : Fin 3) (n : ℕ) :
    U.step (i + 1) * U.turn i ^ n =
      ((U.turn i)⁻¹) ^ n * U.step (i + 1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ← mul_assoc, ih, mul_assoc, pow_succ, mul_assoc]
    congr 1

theorem turn_pow (h : U.Closed) (i : Fin 3) : U.turn i ^ t.n i = 1 := by
  ext ⟨w, a⟩ : 1
  by_cases hw : t.parity w = 1
  · exact h i ⟨w, hw⟩ a
  have hneg : t.parity w = -1 := (Int.units_eq_one_or _).resolve_left hw
  have hp : w * t.s (i + 1) ∈ t.D := by
    simp [Signature.D, MonoidHom.mem_ker, hneg]
  have he : (U.turn i ^ t.n i) (U.step (i + 1) (w, a)) =
      U.step (i + 1) (w, a) := h i ⟨_, hp⟩ _
  apply (U.step (i + 1)).injective
  rw [← Perm.mul_apply, step_move, Perm.mul_apply, inv_pow, Perm.one_apply]
  apply (U.turn i ^ t.n i).injective
  rw [← Perm.mul_apply, mul_inv_cancel, Perm.one_apply, he]

theorem integrate (h : U.Closed) :
    ∃ p : t.W → A, p 1 = 0 ∧ ∀ w i, p w - p (w * t.s i) = U.val w i := by
  have lift : t.matrix.IsLiftable U.step := by
    apply Signature.liftable _ U.step_sq
    intro i
    have e := congrArg Inv.inv (U.turn_pow h i)
    rw [← inv_pow, inv_one, turn, mul_inv_rev, step_inv, step_inv] at e
    exact e
  let F := t.matrix.toCoxeterSystem.lift ⟨U.step, lift⟩
  have simple (i) : F (t.s i) = U.step i :=
    t.matrix.toCoxeterSystem.lift_apply_simple lift i
  have stepF (w : t.W) (i) :
      F (w * t.s i)⁻¹ = U.step i * F w⁻¹ := by
    rw [mul_inv_rev, t.inv, map_mul, simple]
  have fst (w : t.W) : (F w⁻¹ (1, (0 : A))).1 = w := by
    induction w using t.matrix.toCoxeterSystem.simple_induction_right with
    | one => simp
    | mul_simple_right w i ih =>
      change (F (w * t.s i)⁻¹ _).1 = w * t.s i
      rw [stepF, Perm.mul_apply]
      exact congrArg (· * t.s i) ih
  refine ⟨fun w ↦ (F w⁻¹ (1, (0 : A))).2, by simp, fun w i ↦ ?_⟩
  dsimp only
  rw [stepF, Perm.mul_apply]
  change _ - ((F w⁻¹ (1, (0 : A))).2 - U.val (F w⁻¹ (1, (0 : A))).1 i) = _
  rw [fst, sub_sub_cancel]

end Weight

end TopologyByExample.TriangleGroups.Dual
