/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Periodic.Power
import Mathlib.Tactic

/-!
# An explicit null-homotopy in the punctured space

The map on pairs is the product of three factors. Cubing the first
coordinate is homotopic to cubing the quaternion. Conjugating and
squaring the second coordinate is homotopic to squaring the conjugate
quaternion, by two quarter turns and the power homotopy. With a copy
of the conjugate in between, the factors cancel up to a positive real
multiple.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace Topology
open scoped ComplexConjugate

namespace TopologyByExample.OpenProblems.Resolved.Periodic

open Complex

/-- Interpolate to a quarter turn in the plane of the two coordinates. -/
def turn (t : unitInterval) (x : Pair) : Pair :=
  (mix t x.1 x.2, mix t x.2 (-x.1))

private theorem turn_ne {x : Pair} (h : x ≠ 0) (t : unitInterval) : turn t x ≠ 0 := by
  intro e
  have a : mix t x.1 x.2 = 0 := congrArg Prod.fst e
  have b : mix t x.2 (-x.1) = 0 := congrArg Prod.snd e
  unfold mix at a b
  have hn : ((1 - (t : ℝ) : ℂ) ^ 2 + (t : ℝ) ^ 2) ≠ 0 := by
    exact_mod_cast (show (1 - (t : ℝ)) ^ 2 + (t : ℝ) ^ 2 ≠ 0 from
      ne_of_gt (by nlinarith [sq_nonneg ((t : ℝ) - 1/2)]))
  apply h
  apply Prod.ext
  · apply (mul_eq_zero.mp (show ((1 - (t : ℝ) : ℂ) ^ 2 + (t : ℝ) ^ 2) * x.1 = 0 from
      by linear_combination (1 - (t : ℝ) : ℂ) * a - (t : ℝ) * b)).resolve_left hn
  apply (mul_eq_zero.mp (show ((1 - (t : ℝ) : ℂ) ^ 2 + (t : ℝ) ^ 2) * x.2 = 0 from
    by linear_combination (t : ℝ) * a + (1 - (t : ℝ) : ℂ) * b)).resolve_left hn

/-- The first factor. -/
def cube (x : Pair) : Pair := (x.1 ^ 3, x.2)

/-- The last factor. -/
def square (x : Pair) : Pair := (x.1, (conj x.2) ^ 2)

/-- The complete product, before normalization. -/
def triple (x : Pair) : Pair := mul (mul (cube x) (adj x)) (square x)

variable {X : Type} [TopologicalSpace X] (f : X → Pair)
    (hf : Continuous f) (hne : ∀ x, f x ≠ 0)

include hf hne

theorem cube_moves : Moves (fun x ↦ cube (f x)) (fun x ↦ mul (mul (f x) (f x)) (f x)) := by
  have h₂ : Moves (fun x ↦ ((f x).1 ^ 2, (f x).2)) (fun x ↦ mul (f x) (f x)) := by
    simpa only [pow_one, Prod.mk.eta] using powers _ _ hf.fst hf.snd
      (fun x ↦ hne x) 1 1
  have h₃ : Moves (fun x ↦ cube (f x))
      (fun x ↦ mul ((f x).1 ^ 2, (f x).2) (f x)) := by
    simpa only [cube, pow_one, Prod.mk.eta] using powers _ _ hf.fst hf.snd
      (fun x ↦ hne x) 2 1
  exact h₃.trans (h₂.product (Moves.refl hf hne))

theorem square_moves :
    Moves (fun x ↦ square (f x)) (fun x ↦ mul (adj (f x)) (adj (f x))) := by
  have h₁ : Moves (fun x ↦ square (f x)) (fun x ↦ ((conj (f x).2) ^ 2, -(f x).1)) := by
    refine ⟨fun p ↦ turn p.1 (square (f p.2)), by unfold turn square; fun_prop,
      fun t x ↦ turn_ne ?_ t, by simp [turn, square], by simp [turn, square]⟩
    simpa [square, Prod.ext_iff] using hne x
  have h₂ : Moves (fun x ↦ ((conj (f x).2) ^ 2, -(f x).1))
      (fun x ↦ ((conj (f x).1) ^ 2, -(f x).2)) := by
    refine ⟨fun p ↦ ((conj (turn p.1 (f p.2)).2) ^ 2, -(turn p.1 (f p.2)).1),
      by unfold turn; fun_prop, ?_, by simp [turn], by simp [turn]⟩
    intro t x
    simpa [Prod.ext_iff, and_comm] using turn_ne (hne x) t
  refine (h₁.trans h₂).trans ?_
  simpa only [adj, pow_one, Prod.mk.eta] using
    powers (fun x ↦ conj (f x).1) (fun x ↦ -(f x).2) (by fun_prop) (by fun_prop)
      (fun x ↦ adj_ne (hne x)) 1 1

omit hf hne in
theorem cancel (x : Pair) :
    mul (mul (mul (mul x x) x) (adj x)) (mul (adj x) (adj x)) =
      ((((weight x) ^ 3 : ℝ) : ℂ), 0) := by
  have h (a b : Pair) : mul (mul a x) (mul (adj x) b) = mul a (mul ((weight x : ℂ), 0) b) := by
    rw [mul_assoc, ← mul_assoc x, mul_adj]
  rw [mul_assoc (mul x x) x, mul_adj]
  have hc (a : Pair) : mul a ((weight x : ℂ), 0) = mul ((weight x : ℂ), 0) a := by
    simp [mul, mul_comm]
  rw [hc, mul_assoc, h, ← mul_assoc x, hc, mul_assoc, mul_adj]
  simp [mul]
  ring

/-- The unnormalized product deforms to a positive real multiple of the unit. -/
theorem triple_moves :
    Moves (fun x ↦ triple (f x)) (fun x ↦ ((((weight (f x)) ^ 3 : ℝ) : ℂ), 0)) := by
  have u := (cube_moves f hf hne).product
    (Moves.refl (continuous_adj hf) (fun x ↦ adj_ne (hne x)))
  simpa only [triple, cancel] using u.product (square_moves f hf hne)

end TopologyByExample.OpenProblems.Resolved.Periodic
