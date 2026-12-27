/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Order.Preorder.Chain
import Mathlib.Analysis.Normed.Group.Seminorm

/-!
# The chain norm on a partially ordered set

A real family on a partially ordered set has finite chain norm if its
restrictions to finite chains have uniformly bounded Euclidean norms.
The supremum of these norms defines a norm on the space of such families.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Banach

namespace ChainSpace

variable {I : Type*} [PartialOrder I]

/-- The Euclidean norms of all finite chain restrictions. -/
def lengths (x : I → ℝ) : Set ℝ :=
  {r | ∃ s : Finset I, IsChain (· ≤ ·) (s : Set I) ∧ √(∑ i ∈ s, x i ^ 2) = r}

theorem lengths_nonempty (x : I → ℝ) : (lengths x).Nonempty :=
  ⟨_, ∅, by simp, rfl⟩

omit [PartialOrder I] in
theorem sqrt_sum_add (s : Finset I) (x y : I → ℝ) :
    √(∑ i ∈ s, (x i + y i) ^ 2) ≤ √(∑ i ∈ s, x i ^ 2) + √(∑ i ∈ s, y i ^ 2) := by
  have hx : 0 ≤ ∑ i ∈ s, x i ^ 2 := Finset.sum_nonneg fun _ _ ↦ sq_nonneg _
  have hy : 0 ≤ ∑ i ∈ s, y i ^ 2 := Finset.sum_nonneg fun _ _ ↦ sq_nonneg _
  rw [Real.sqrt_le_iff]
  refine ⟨by positivity, ?_⟩
  simp only [add_sq, Finset.sum_add_distrib, mul_assoc, ← Finset.mul_sum,
    Real.sq_sqrt hx, Real.sq_sqrt hy]
  linarith [Real.sum_mul_le_sqrt_mul_sqrt s x y]

omit [PartialOrder I] in
theorem sqrt_sum_smul (s : Finset I) (x : I → ℝ) (c : ℝ) :
    √(∑ i ∈ s, (c * x i) ^ 2) = ‖c‖ * √(∑ i ∈ s, x i ^ 2) := by
  simp only [mul_pow, ← Finset.mul_sum, Real.sqrt_mul (sq_nonneg c), Real.sqrt_sq_eq_abs,
    Real.norm_eq_abs]

/-- Families with bounded Euclidean norms on finite chains form a submodule. -/
def bounded (I : Type*) [PartialOrder I] : Submodule ℝ (I → ℝ) where
  carrier := {x | BddAbove (lengths x)}
  zero_mem' := by
    refine ⟨0, ?_⟩
    rintro _ ⟨s, -, rfl⟩
    simp
  add_mem' := by
    rintro x y ⟨a, ha⟩ ⟨b, hb⟩
    refine ⟨a + b, ?_⟩
    rintro _ ⟨s, hs, rfl⟩
    exact (sqrt_sum_add s x y).trans (add_le_add (ha ⟨s, hs, rfl⟩) (hb ⟨s, hs, rfl⟩))
  smul_mem' := by
    rintro c x ⟨a, ha⟩
    refine ⟨‖c‖ * a, ?_⟩
    rintro _ ⟨s, hs, rfl⟩
    exact (sqrt_sum_smul s x c).trans_le
      (mul_le_mul_of_nonneg_left (ha ⟨s, hs, rfl⟩) (norm_nonneg _))

end ChainSpace

/-- The space of real families of finite chain norm. -/
def ChainSpace (I : Type*) [PartialOrder I] := ↥(ChainSpace.bounded I)

namespace ChainSpace

variable {I : Type*} [PartialOrder I]

instance : AddCommGroup (ChainSpace I) := inferInstanceAs (AddCommGroup (bounded I))

instance : Module ℝ (ChainSpace I) := inferInstanceAs (Module ℝ (bounded I))

instance : CoeFun (ChainSpace I) (fun _ ↦ I → ℝ) := ⟨fun x ↦ (show bounded I from x).val⟩

@[ext] theorem ext {x y : ChainSpace I} (h : ∀ i, x i = y i) : x = y :=
  Subtype.ext (funext h)

@[simp] theorem zero_apply (i : I) : (0 : ChainSpace I) i = 0 := rfl

@[simp] theorem add_apply (x y : ChainSpace I) (i : I) : (x + y) i = x i + y i := rfl

@[simp] theorem sub_apply (x y : ChainSpace I) (i : I) : (x - y) i = x i - y i := rfl

@[simp] theorem smul_apply (c : ℝ) (x : ChainSpace I) (i : I) : (c • x) i = c * x i := rfl

theorem length_le (x : ChainSpace I) {s : Finset I} (hs : IsChain (· ≤ ·) (s : Set I)) :
    √(∑ i ∈ s, x i ^ 2) ≤ sSup (lengths x) :=
  le_csSup (show bounded I from x).property ⟨s, hs, rfl⟩

theorem abs_apply_le (x : ChainSpace I) (i : I) : |x i| ≤ sSup (lengths x) := by
  simpa only [Finset.sum_singleton, Real.sqrt_sq_eq_abs] using
    length_le x (s := {i}) (by simp)

instance : NormedAddCommGroup (ChainSpace I) :=
  AddGroupNorm.toNormedAddCommGroup
    { toFun := fun x ↦ sSup (lengths x)
      map_zero' := by
        apply le_antisymm
        · apply csSup_le (lengths_nonempty _)
          rintro _ ⟨s, -, rfl⟩
          simp
        · simpa using length_le (0 : ChainSpace I) (s := ∅) (by simp)
      neg' := fun x ↦ by
        have h : lengths (-x) = lengths x := by
          simp only [lengths, show ∀ i, (-x) i = -x i from fun i ↦ rfl, neg_sq]
        rw [h]
      add_le' := fun x y ↦ by
        apply csSup_le (lengths_nonempty _)
        rintro _ ⟨s, hs, rfl⟩
        exact (sqrt_sum_add s x y).trans (add_le_add (length_le x hs) (length_le y hs))
      eq_zero_of_map_eq_zero' := fun x hx ↦ ext fun i ↦
        abs_nonpos_iff.mp ((abs_apply_le x i).trans_eq hx) }

instance : NormedSpace ℝ (ChainSpace I) where
  norm_smul_le c x := by
    apply csSup_le (lengths_nonempty _)
    rintro _ ⟨s, hs, rfl⟩
    exact (sqrt_sum_smul s x c).trans_le
      (mul_le_mul_of_nonneg_left (length_le x hs) (norm_nonneg _))

/-- Every coordinate functional is contractive. -/
theorem norm_apply_le (x : ChainSpace I) (i : I) : ‖x i‖ ≤ ‖x‖ := abs_apply_le x i

/-- The energy on each chain is bounded by the square of the norm. -/
theorem sum_sq_le (x : ChainSpace I) {s : Finset I} (hs : IsChain (· ≤ ·) (s : Set I)) :
    ∑ i ∈ s, x i ^ 2 ≤ ‖x‖ ^ 2 :=
  (Real.sqrt_le_iff.mp (length_le x hs)).2

/-- A uniform bound for chain energies controls the square of the norm. -/
theorem norm_sq_le (x : ChainSpace I) {C : ℝ}
    (h : ∀ s : Finset I, IsChain (· ≤ ·) (s : Set I) → ∑ i ∈ s, x i ^ 2 ≤ C) :
    ‖x‖ ^ 2 ≤ C := by
  have hC : 0 ≤ C := by simpa using h ∅ (by simp)
  rw [← Real.le_sqrt (norm_nonneg x) hC]
  apply csSup_le (lengths_nonempty _)
  rintro _ ⟨s, hs, rfl⟩
  exact Real.sqrt_le_sqrt (h s hs)

/-- Build a family from a bound on the energies of finite chains. -/
def ofBound (x : I → ℝ) (C : ℝ)
    (h : ∀ s : Finset I, IsChain (· ≤ ·) (s : Set I) → ∑ i ∈ s, x i ^ 2 ≤ C) :
    ChainSpace I := by
  refine ⟨x, √C, ?_⟩
  rintro _ ⟨s, hs, rfl⟩
  exact Real.sqrt_le_sqrt (h s hs)

end ChainSpace

end TopologyByExample.Banach
