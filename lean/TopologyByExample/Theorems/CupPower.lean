/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.HSpaceObstruction

/-!
# Pairing even cup powers with cycles

Iterating a cap operation and taking the augmentation gives the pairing
with a cup power. If two maps pull the original class back to proportional
classes, then the pairings in power k have ratio the k-th power of that
scalar. The acyclic models comparison also deals with scalar zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CupPower

open OpenProblems.Solutions.HSpaceObstruction

variable {K X Y Z : Type} [Field K] [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z] {a : Total K Y →ₗ[K] K} (D : Cap a 1)

/-- Pairing with the pullback of the k-th power of an even class. -/
def pair (f : C(X, Y)) : ℕ → Total K X →ₗ[K] K
  | 0 => aug
  | k + 1 => (pair f k).comp (D.app f)

theorem pair_zero (f : C(X, Y)) (x : Total K X) : pair D f 0 x = aug x := rfl

theorem pair_succ (f : C(X, Y)) (k : ℕ) (x : Total K X) :
    pair D f (k + 1) x = pair D f k (D.app f x) := rfl

/-- The first power recovers the prescribed pairing. -/
theorem pair_one (f : C(X, Y)) (x : Total K X) :
    pair D f 1 x = a (push f x) :=
  D.augmentation f x

/-- Every power vanishes on boundaries. -/
theorem pair_boundary (f : C(X, Y)) (k : ℕ) (x : Total K X) : pair D f k (bd x) = 0 := by
  induction k generalizing x with
  | zero => exact aug_bd x
  | succ k ih => rw [pair_succ, ← one_smul K (D.app f (bd x)), ← D.boundary, ih]

/-- Naturality of the iterated cap pairing. -/
theorem pair_push (f : C(X, Y)) (g : C(Z, X)) (k : ℕ) (x : Total K Z) :
    pair D f k (push g x) = pair D (f.comp g) k x := by
  induction k generalizing x with
  | zero => exact aug_push g x
  | succ k ih => rw [pair_succ, D.nat, ih, pair_succ]

private def difference (f g : C(X, Y)) (t : K) : Op K X .left where
  app i _ := (aug.smulRight (D.app (f.comp i) - t • D.app (g.comp i))).flip
  nat i j p q x y := by
    simp only [LinearMap.flip_apply, LinearMap.smulRight_apply, LinearMap.smul_apply,
      LinearMap.sub_apply, aug_push, D.nat, Target.map, map_smul, map_sub]
    rfl

private theorem difference_apply {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
    (f g : C(X, Y)) (t : K) (i : C(A, X)) (j : C(B, X)) (x : Total K A) (y : Total K B) :
    (difference D f g t).app i j x y =
      aug y • (D.app (f.comp i) x - t • D.app (g.comp i) x) := rfl

private theorem difference_chain (f g : C(X, Y)) (t : K) :
    ChainRule (difference D f g t) 1 := by
  intro A B _ _ i j x y
  rw [diff_apply, difference_apply, difference_apply, difference_apply]
  simp only [map_smul, map_sub, D.boundary, one_smul, aug_bd, zero_smul, add_zero]

/-- Proportionality of the scalar pairings on cycles implies the same
proportionality of the cap operations up to a boundary. -/
theorem cap_sub_boundary [Nonempty X] (f g : C(X, Y)) (t : K)
    (h : ∀ x, bd x = 0 → a (push f x) = t * a (push g x)) (x : Total K X) (hx : bd x = 0) :
    ∃ z, D.app f x - t • D.app g x = bd z := by
  let i := ContinuousMap.id X
  have hz (u v : Total K X) (hu : bd u = 0) (_ : bd v = 0) :
      aug ((difference D f g t).app i i u v) = 0 := by
    rw [difference_apply, map_smul, map_sub, map_smul, D.augmentation, D.augmentation,
      show f.comp i = f from rfl, show g.comp i = g from rfl, h u hu, smul_eq_mul t,
      sub_self, smul_zero]
  obtain ⟨o⟩ := ‹Nonempty X›
  obtain ⟨z, hz⟩ := null_op (difference D f g t) 1 (one_mul _) (difference_chain D f g t)
    hz x (pt o) hx (bd_pt o)
  rw [difference_apply, aug_pt, one_smul] at hz
  exact ⟨z, hz⟩

/-- Pullbacks giving proportional pairings act by corresponding powers
of the scalar on every iterated pairing. -/
theorem pair_scale [Nonempty X] (f g : C(X, Y)) (t : K)
    (h : ∀ x, bd x = 0 → a (push f x) = t * a (push g x)) (k : ℕ)
    (x : Total K X) (hx : bd x = 0) :
    pair D f k x = t ^ k * pair D g k x := by
  induction k generalizing x with
  | zero => rw [pair_zero, pair_zero, pow_zero, one_mul]
  | succ k ih =>
    obtain ⟨z, hz⟩ := cap_sub_boundary D f g t h x hx
    have he := congrArg (pair D g k) hz
    rw [map_sub, map_smul, pair_boundary, smul_eq_mul, sub_eq_zero] at he
    rw [pair_succ, pair_succ, ih _ (by rw [D.boundary, hx, map_zero, smul_zero]), he,
      pow_succ, mul_assoc]

end TopologyByExample.CupPower
