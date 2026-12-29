/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ReflectedPower.Permutation
public import Mathlib.Algebra.Group.Fin.Basic

/-!
# A threefold lift of the permutation label

Above the two fixed letters of the first rotation, add opposite
phases. They cancel around the thirteen-cycle of the product,
so the lifted permutations still satisfy the triangle relations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv Subgroup

namespace TopologyByExample.TriangleGroups.Reflected

open Letters Signature

/-- Each letter now carries a phase modulo three. -/
abbrev Triple := Fin 17 × Fin 3

/-- The two opposite phase increments. -/
@[expose] def increment (i : Fin 17) : Fin 3 := if i = 2 then 1 else if i = 6 then 2 else 0

/-- The lift of the rotation of order three. -/
@[expose] def firstLift : Perm Triple where
  toFun p := (c p.1, increment p.1 + p.2)
  invFun p := (c⁻¹ p.1, p.2 - increment (c⁻¹ p.1))
  left_inv := by decide +kernel
  right_inv := by decide +kernel

/-- The lift of the rotation of order seven. -/
@[expose] def secondLift : Perm Triple where
  toFun p := (d p.1, p.2)
  invFun p := (d⁻¹ p.1, p.2)
  left_inv := by decide +kernel
  right_inv := by decide +kernel

theorem exists_lift : ∃ f : second.D →* Perm Triple,
    f (second.rot 0) = firstLift ∧ f (second.rot 1) = secondLift := by
  apply second.exists_hom
  · change firstLift ^ 3 = 1
    apply Equiv.ext
    decide +kernel
  · change secondLift ^ 7 = 1
    apply Equiv.ext
    decide +kernel
  · change (firstLift * secondLift) ^ 13 = 1
    apply Equiv.ext
    decide +kernel

/-- The representation on the threefold cover of the letters. -/
def liftLabel := exists_lift.choose

theorem lift_left : liftLabel (second.rot 0) = firstLift := exists_lift.choose_spec.1

theorem lift_right : liftLabel (second.rot 1) = secondLift := exists_lift.choose_spec.2

private theorem equivariant {α β : Type} (f : second.D →* Perm α)
    (g : second.D →* Perm β) (p : α → β)
    (h₀ : ∀ a, p (f (second.rot 0) a) = g (second.rot 0) (p a))
    (h₁ : ∀ a, p (f (second.rot 1) a) = g (second.rot 1) (p a))
    (x : second.D) (a : α) : p (f x a) = g x (p a) := by
  let H : Subgroup second.D := {
    carrier := {z | ∀ b, p (f z b) = g z (p b)}
    one_mem' := by simp
    mul_mem' := by
      intro u v hu hv b
      rw [map_mul, map_mul, Perm.mul_apply, Perm.mul_apply, hu, hv]
    inv_mem' := by
      intro u hu b
      rw [map_inv, map_inv, eq_comm, Perm.inv_eq_iff_eq, ← hu]
      simp }
  exact (show x ∈ H by
    rw [second.generated (H := H) h₀ h₁]
    exact mem_top _) a

theorem forget (x : second.D) (p : Triple) :
    (liftLabel x p).1 = second_realizes.hom x p.1 := by
  apply equivariant liftLabel second_realizes.hom Prod.fst _ _ x p
  · rw [lift_left, Realizes.left]
    exact fun _ ↦ rfl
  rw [lift_right, Realizes.right]
  exact fun _ ↦ rfl

theorem phase (x : second.D) (i : Fin 17) (b : Fin 3) :
    (liftLabel x (i, b)).2 = (liftLabel x (i, 0)).2 + b := by
  let p : Triple → Triple := fun z ↦ (z.1, z.2 + b)
  have he : ∀ u, p (liftLabel x u) = liftLabel x (p u) := by
    apply equivariant liftLabel liftLabel p _ _ x
    · rw [lift_left]
      intro u
      exact Prod.ext rfl (add_assoc _ _ _)
    rw [lift_right]
    exact fun _ ↦ rfl
  have h := congrArg Prod.snd (he (i, 0))
  rw [show p (i, 0) = (i, b) by simp [p]] at h
  exact h.symm

end TopologyByExample.TriangleGroups.Reflected
