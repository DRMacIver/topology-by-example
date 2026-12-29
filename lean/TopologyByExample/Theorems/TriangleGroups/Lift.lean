/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Rotations
import Mathlib.Tactic.Group

/-!
# Lifting assigned rotations by a two-sheeted action

A reflection interchanges two copies of a group. Products of consecutive
reflections multiply on the left by the prescribed rotations on one sheet.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv Subgroup

namespace TopologyByExample.TriangleGroups

namespace Signature

variable {G : Type*} [Group G] {t : Signature}

/-- It suffices to check the three cyclically ordered relations. -/
theorem liftable (r : Fin 3 → G) (h : ∀ i, r i * r i = 1)
    (hp : ∀ i, (r (i + 1) * r (i + 2)) ^ t.n i = 1) :
    t.matrix.IsLiftable r := by
  intro i j
  by_cases he : i = j
  · rw [he, h, one_pow]
  have orient : ∀ i j : Fin 3, i ≠ j → ∃ k : Fin 3,
      (i = k + 1 ∧ j = k + 2) ∨ (j = k + 1 ∧ i = k + 2) := by decide
  obtain ⟨k, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩ := orient i j he
  · rw [matrix_pair, hp]
  · have hi (a) : (r a)⁻¹ = r a := (eq_inv_of_mul_eq_one_left (h a)).symm
    rw [t.matrix.symmetric, matrix_pair]
    have eq := congrArg Inv.inv (hp k)
    rwa [← inv_pow, mul_inv_rev, hi, hi, inv_one] at eq

private def switch (a : G) : Perm (Bool × G) where
  toFun x := if x.1 then (false, a⁻¹ * x.2) else (true, a * x.2)
  invFun x := if x.1 then (false, a⁻¹ * x.2) else (true, a * x.2)
  left_inv := by rintro ⟨b, x⟩; cases b <;> simp
  right_inv := by rintro ⟨b, x⟩; cases b <;> simp

@[simp] private theorem negative (a x : G) : switch a (true, x) = (false, a⁻¹ * x) := rfl

@[simp] private theorem positive (a x : G) : switch a (false, x) = (true, a * x) := rfl

private theorem switch_sq (a : G) : switch a * switch a = 1 := by
  ext ⟨b, x⟩ <;> cases b <;> simp


private theorem switch_pow {a b : G} {n : ℕ} (h : (a⁻¹ * b) ^ n = 1) :
    (switch a * switch b) ^ n = 1 := by
  have h' : (a * b⁻¹) ^ n = 1 := by
    rw [show a * b⁻¹ = a * (a⁻¹ * b)⁻¹ * a⁻¹ by group, conj_pow, inv_pow, h]
    simp
  have hm (k : ℕ) (x : G) :
      ((switch a * switch b) ^ k) (false, x) = (false, (a⁻¹ * b) ^ k * x) ∧
      ((switch a * switch b) ^ k) (true, x) = (true, (a * b⁻¹) ^ k * x) := by
    induction k with
    | zero => simp
    | succ k ih => simp [pow_succ', ih.1, ih.2, mul_assoc]
  apply Equiv.ext
  rintro ⟨c, x⟩
  cases c
  · simpa [h] using (hm n x).1
  · simpa [h'] using (hm n x).2

private def onSheet (σ : Perm (Bool × G)) : Prop :=
  ∃ a : G, ∀ x : G, σ (false, x) = (false, a * x)

private def allowed (ρ : t.W →* Perm (Bool × G)) : Subgroup t.D where
  carrier := {g | onSheet (ρ g)}
  one_mem' := ⟨1, fun x ↦ by simp⟩
  mul_mem' {x y} hx hy := by
    obtain ⟨a, ha⟩ := hx
    obtain ⟨b, hb⟩ := hy
    exact ⟨a * b, fun z ↦ by rw [Subgroup.coe_mul, map_mul, Perm.mul_apply, hb, ha, mul_assoc]⟩
  inv_mem' {x} hx := by
    obtain ⟨a, ha⟩ := hx
    exact ⟨a⁻¹, fun z ↦ by rw [Subgroup.coe_inv, map_inv, Perm.inv_eq_iff_eq, ha,
      mul_inv_cancel_left]⟩

/-- Any two elements satisfying the three rotation relations determine a
homomorphism from the even subgroup. -/
theorem exists_hom (t : Signature) (a b : G)
    (ha : a ^ t.n 0 = 1) (hb : b ^ t.n 1 = 1) (hc : (a * b) ^ t.n 2 = 1) :
    ∃ f : t.D →* G, f (t.rot 0) = a ∧ f (t.rot 1) = b := by
  let r (i : Fin 3) := switch (![b, a⁻¹, 1] i)
  have hr : t.matrix.IsLiftable r := by
    refine liftable r (fun _ ↦ switch_sq _) ?_
    intro i
    apply switch_pow
    fin_cases i
    · change ((a⁻¹)⁻¹ * 1) ^ t.n 0 = 1
      rwa [inv_inv, mul_one]
    · change (1⁻¹ * b) ^ t.n 1 = 1
      rwa [inv_one, one_mul]
    · change (b⁻¹ * a⁻¹) ^ t.n 2 = 1
      rw [← mul_inv_rev, inv_pow, hc, inv_one]
  let ρ := t.matrix.toCoxeterSystem.lift ⟨r, hr⟩
  have hρ (i) : ρ (t.s i) = r i := t.matrix.toCoxeterSystem.lift_apply_simple hr i
  have h₀ (x : G) : ρ (t.rot 0) (false, x) = (false, a * x) := by
    change ρ (t.s 1 * t.s 2) _ = _
    rw [map_mul, hρ, hρ, Perm.mul_apply]
    change (false, (a⁻¹)⁻¹ * (1 * x)) = _
    rw [inv_inv, one_mul]
  have h₁ (x : G) : ρ (t.rot 1) (false, x) = (false, b * x) := by
    change ρ (t.s 2 * t.s 0) _ = _
    rw [map_mul, hρ, hρ, Perm.mul_apply]
    change (false, 1⁻¹ * (b * x)) = _
    rw [inv_one, one_mul]
  have he : allowed (t := t) ρ = ⊤ := t.generated ⟨a, h₀⟩ ⟨b, h₁⟩
  let f (w : t.D) := (ρ w (false, 1)).2
  have hf (w : t.D) (x : G) : ρ w (false, x) = (false, f w * x) := by
    obtain ⟨z, hz⟩ := (show w ∈ allowed (t := t) ρ by rw [he]; exact mem_top _)
    simp [f, hz]
  refine ⟨⟨⟨f, by simp [f]⟩, fun x y ↦ ?_⟩, ?_, ?_⟩
  · change f (x * y) = f x * f y
    unfold f
    rw [Subgroup.coe_mul, map_mul, Perm.mul_apply, hf y, hf x]
  · change f (t.rot 0) = a
    simp [f, h₀]
  · change f (t.rot 1) = b
    simp [f, h₁]

end Signature

end TopologyByExample.TriangleGroups
