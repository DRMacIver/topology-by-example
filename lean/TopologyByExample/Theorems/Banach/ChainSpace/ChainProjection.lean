/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.ChainSpace.ChainNorm
public import Mathlib.Analysis.Normed.Operator.NormedSpace

/-!
# Coordinate projections for the chain norm

Coordinate projections and their complements are contractions. For two
vectors with disjoint supports the squared norm of the sum is bounded by
the sum of squared norms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Banach.ChainSpace

variable {I : Type*} [PartialOrder I]

/-- Coordinate evaluation. -/
def eval (i : I) : StrongDual ℝ (ChainSpace I) :=
  LinearMap.mkContinuous
    { toFun := fun x : ChainSpace I ↦ x i
      map_add' := fun _ _ ↦ rfl
      map_smul' := fun _ _ ↦ rfl }
    1 fun x ↦ by rw [one_mul]; exact norm_apply_le x i

@[simp] theorem eval_apply (i : I) (x : ChainSpace I) : eval i x = x i := rfl

open Classical in
/-- The unit vector at a coordinate. -/
def single (i : I) : ChainSpace I :=
  ofBound (fun j ↦ if j = i then 1 else 0) 1 fun s _ ↦ by
    by_cases hi : i ∈ s <;> simp [ite_pow, hi]

open Classical in
@[simp] theorem single_apply (i j : I) :
    single i j = if j = i then 1 else 0 := rfl

/-- Keep only coordinates in the specified finite set. -/
def truncate (s : Finset I) (x : ChainSpace I) : ChainSpace I :=
  ∑ i ∈ s, x i • single i

open Classical in
@[simp] theorem truncate_apply (s : Finset I) (x : ChainSpace I) (i : I) :
    truncate s x i = if i ∈ s then x i else 0 := by
  classical
  rw [← eval_apply, truncate, map_sum]
  simp [single_apply]

/-- Pointwise domination of absolute values controls the norm. -/
theorem norm_le_of_forall {x y : ChainSpace I} (h : ∀ i, |x i| ≤ |y i|) : ‖x‖ ≤ ‖y‖ := by
  refine le_of_sq_le_sq ?_ (norm_nonneg _)
  exact norm_sq_le x fun _ hs ↦ (Finset.sum_le_sum fun i _ ↦
    sq_le_sq.mpr (h i)).trans (sum_sq_le y hs)

/-- Finite coordinate projections are contractions. -/
theorem norm_truncate_le (s : Finset I) (x : ChainSpace I) : ‖truncate s x‖ ≤ ‖x‖ := by
  refine norm_le_of_forall fun i ↦ ?_
  classical
  by_cases hi : i ∈ s <;> simp [hi]

/-- Complementary projections are contractions. -/
theorem norm_sub_truncate_le (s : Finset I) (x : ChainSpace I) :
    ‖x - truncate s x‖ ≤ ‖x‖ := by
  refine norm_le_of_forall fun i ↦ ?_
  classical
  by_cases hi : i ∈ s <;> simp [hi]

/-- Disjointly supported vectors satisfy an upper Euclidean estimate. -/
theorem norm_add_sq_le {x y : ChainSpace I} (h : ∀ i, x i = 0 ∨ y i = 0) :
    ‖x + y‖ ^ 2 ≤ ‖x‖ ^ 2 + ‖y‖ ^ 2 := by
  apply norm_sq_le
  intro s hs
  have he (i : I) : (x + y) i ^ 2 = x i ^ 2 + y i ^ 2 := by
    rcases h i with hx | hy
    · simp [hx]
    · simp [hy]
  simp only [he, Finset.sum_add_distrib]
  exact add_le_add (sum_sq_le x hs) (sum_sq_le y hs)

/-- Truncation of a functional in the coordinate basis. -/
def truncateDual (s : Finset I) (f : StrongDual ℝ (ChainSpace I)) :
    StrongDual ℝ (ChainSpace I) :=
  ∑ i ∈ s, f (single i) • eval i

@[simp] theorem truncateDual_apply (s : Finset I) (f : StrongDual ℝ (ChainSpace I))
    (x : ChainSpace I) : truncateDual s f x = f (truncate s x) := by
  simp only [truncateDual, _root_.sum_apply, _root_.smul_apply,
    eval_apply, truncate, map_sum, map_smul, smul_eq_mul]
  exact Finset.sum_congr rfl fun _ _ ↦ mul_comm _ _

end TopologyByExample.Banach.ChainSpace
