/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith

/-!
# Finite diagrams satisfying the maximum principle

We consider matrices with diagonal two, nonpositive integral
off-diagonal entries and symmetric support. The maximum principle
replaces a choice of positive definite symmetrization.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Matrix

namespace TopologyByExample.MaltsevCompact

/-- An integral matrix of finite type with the inverse positivity
condition given as a maximum principle. -/
structure Diagram (I : Type) [Fintype I] where
  /-- The real matrix. -/
  C : Matrix I I ℝ
  diag : ∀ i, C i i = 2
  off : ∀ i j, i ≠ j → C i j ≤ 0
  symm : ∀ i j, C i j = 0 ↔ C j i = 0
  int : ∀ i j, ∃ n : ℤ, C i j = n
  maximum : ∀ x : I → ℝ, C *ᵥ x ≤ 0 → x ≤ 0

namespace Diagram

variable {I : Type} [Fintype I] (D : Diagram I)

/-- Undirected adjacency in the diagram. -/
def Edge (i j : I) : Prop := D.C i j < 0

variable {D} {i j : I}

theorem Edge.ne (h : D.Edge i j) : i ≠ j := by
  rintro rfl
  unfold Edge at h
  rw [D.diag] at h
  exact (by norm_num : (0 : ℝ) ≤ 2).not_gt h

theorem Edge.symm (h : D.Edge i j) : D.Edge j i :=
  lt_of_le_of_ne (D.off _ _ h.ne.symm) (mt (D.symm j i).mp (ne_of_lt h))

theorem Edge.unit (h : D.Edge i j) : D.C i j ≤ -1 := by
  obtain ⟨n, hn⟩ := D.int i j
  have e : n < 0 := by exact_mod_cast (hn.symm.trans_lt h)
  rw [hn]
  exact_mod_cast (show n ≤ -1 by omega)

theorem Edge.multiple (h : D.Edge i j) (hm : D.C i j ≠ -1) : D.C i j ≤ -2 := by
  obtain ⟨n, hn⟩ := D.int i j
  have e : n ≤ -1 := by exact_mod_cast (hn.symm.trans_le h.unit)
  have e' : n ≠ -1 := by rw [hn] at hm; exact_mod_cast hm
  rw [hn]
  exact_mod_cast (show n ≤ -2 by omega)

theorem zero_of_not_edge (hn : i ≠ j) (h : ¬ D.Edge i j) : D.C i j = 0 :=
  le_antisymm (D.off _ _ hn) (not_lt.mp h)

variable (D)

/-- Connectedness expressed using nontrivial cuts. -/
def Joined : Prop := ∀ s : Set I, s.Nonempty → sᶜ.Nonempty →
  ∃ i ∈ s, ∃ j ∉ s, D.Edge i j

theorem maximum_support (x : I → ℝ) (h : ∀ i, 0 < x i → (D.C *ᵥ x) i ≤ 0) :
    x ≤ 0 := by
  let b (i : I) := max (x i) 0
  have hs : D.C *ᵥ b ≤ 0 := by
    intro i
    by_cases hp : 0 < x i
    · apply le_trans _ (h i hp)
      refine Finset.sum_le_sum fun j _ ↦ ?_
      by_cases he : i = j
      · subst j
        rw [show b i = x i from max_eq_left hp.le]
      · exact mul_le_mul_of_nonpos_left (le_max_left _ _) (D.off i j he)
    · refine Finset.sum_nonpos fun j _ ↦ ?_
      by_cases he : i = j
      · subst j
        rw [show b i = 0 from max_eq_right (le_of_not_gt hp), mul_zero]
      · exact mul_nonpos_of_nonpos_of_nonneg (D.off i j he) (le_max_right _ _)
  exact fun i ↦ (le_max_left _ _).trans (D.maximum b hs i)

end Diagram

end TopologyByExample.MaltsevCompact
