/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CupPower

/-!
# Comparing powers of different cocycles

If two maps from X pull even cocycles back to proportional classes, the
two cap operators on a cycle differ by the same scalar up to a boundary.
Apply the comparison for a single cap operator to the difference over X,
whose scalar cocycle evaluates to zero on cycles. Iteration compares all
cup powers, even when the two target spaces or the chosen operators differ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.CupPower

open OpenProblems.Solutions.HSpaceObstruction

variable {K X Y Z : Type} [Field K] [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z] {a : Total K Y →ₗ[K] K} {b : Total K Z →ₗ[K] K}
  (D : Cap a 1) (E : Cap b 1) (f : C(X, Y)) (g : C(X, Z)) (t : K)

private def defect : Cap (a.comp (push f) - t • b.comp (push g)) 1 where
  app i := D.app (f.comp i) - t • E.app (g.comp i)
  nat i p x := by
    simp only [LinearMap.sub_apply, LinearMap.smul_apply, D.nat, E.nat, map_sub, map_smul]
    rfl
  boundary i x := by
    simp only [LinearMap.sub_apply, LinearMap.smul_apply, map_sub, map_smul, D.boundary,
      E.boundary, one_smul]
  sign i x := by
    simp only [LinearMap.sub_apply, LinearMap.smul_apply, map_sub, map_smul, D.sign,
      E.sign, one_smul]
  augmentation i x := by
    simp only [LinearMap.sub_apply, LinearMap.smul_apply, map_sub, map_smul, D.augmentation,
      E.augmentation, LinearMap.comp_apply, push_push]

variable [Nonempty X]

/-- Pullbacks of proportional scalar cocycles give proportional cap operations
on cycles modulo boundaries. -/
theorem cap_compare (h : ∀ x, bd x = 0 → a (push f x) = t * b (push g x))
    (x : Total K X) (hx : bd x = 0) : ∃ z, D.app f x - t • E.app g x = bd z := by
  let i := ContinuousMap.id X
  obtain ⟨z, hz⟩ := cap_sub_boundary (defect D E f g t) i i 0 (by
    intro c hc
    simp only [i, push_id, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.comp_apply,
      h c hc, smul_eq_mul, sub_self, mul_zero]) x hx
  rw [zero_smul, sub_zero] at hz
  exact ⟨z, hz⟩

/-- Comparing two even classes on cycles compares their k-th powers by
the k-th power of the original scalar. -/
theorem pair_compare (h : ∀ x, bd x = 0 → a (push f x) = t * b (push g x)) (k : ℕ)
    (x : Total K X) (hx : bd x = 0) :
    pair D f k x = t ^ k * pair E g k x := by
  induction k generalizing x with
  | zero => rw [pair_zero, pair_zero, pow_zero, one_mul]
  | succ k ih =>
    obtain ⟨z, hz⟩ := cap_compare D E f g t h x hx
    have he := congrArg (pair E g k) hz
    rw [map_sub, map_smul, pair_boundary, smul_eq_mul, sub_eq_zero] at he
    rw [pair_succ, pair_succ, ih _ (by rw [D.boundary, hx, map_zero, smul_zero]), he,
      pow_succ, mul_assoc]

end TopologyByExample.CupPower
