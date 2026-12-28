/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Diagram.Multiple
import Mathlib.Tactic.Linarith

/-!
# Three neighbours force a small determinant

A four-vertex star supplies the determinant bound even if additional
edges are present. Use twice the centre coefficient for the test at
the centre, then distinguish one leaf for the other test.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Matrix

namespace TopologyByExample.MaltsevCompact.Diagram

variable {I : Type} [Fintype I] (D : Diagram I)

/-- A vertex with three distinct neighbours. -/
structure Fork (i j k l : I) : Prop where
  ij : D.Edge i j
  ik : D.Edge i k
  il : D.Edge i l
  jk : j ≠ k
  jl : j ≠ l
  kl : k ≠ l

variable {D} {i j k l : I} [DecidableEq I]

theorem Fork.center (h : D.Fork i j k l) : D.Bound {i, j, k, l} i 2 := by
  refine of_rows (point i 2 + point j 1 + point k 1 + point l 1)
    (add_nonneg (add_nonneg (add_nonneg (point_nonneg _ (by norm_num))
      (point_nonneg _ zero_le_one)) (point_nonneg _ zero_le_one)) (point_nonneg _ zero_le_one))
    ?_ ?_ ?_
  · intro m hm
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hm
    simp only [Pi.add_apply, point_zero hm.1, point_zero hm.2.1, point_zero hm.2.2.1,
      point_zero hm.2.2.2, add_zero]
  · simp only [Pi.add_apply, point_self, point_zero h.ij.ne, point_zero h.ik.ne,
      point_zero h.il.ne, add_zero, le_refl]
  · intro m hm
    simp only [mulVec_add, Pi.add_apply, mul_point, mul_one]
    simp only [Finset.mem_insert, Finset.mem_singleton] at hm
    rcases hm with hm | hm | hm | hm <;> subst m
    · rw [point_self, D.diag]
      linarith [h.ij.unit, h.ik.unit, h.il.unit]
    · rw [point_zero h.ij.ne.symm, D.diag]
      linarith [h.ij.symm.unit, D.off _ _ h.jk, D.off _ _ h.jl]
    · rw [point_zero h.ik.ne.symm, D.diag]
      linarith [h.ik.symm.unit, D.off _ _ h.jk.symm, D.off _ _ h.kl]
    · rw [point_zero h.il.ne.symm, D.diag]
      linarith [h.il.symm.unit, D.off _ _ h.jl.symm, D.off _ _ h.kl.symm]

theorem Fork.leaf (h : D.Fork i j k l) : D.Bound {i, j, k, l} j 1 := by
  refine of_rows (point i 1 + point j 1 + point k (1 / 2) + point l (1 / 2))
    (add_nonneg (add_nonneg (add_nonneg (point_nonneg _ zero_le_one)
      (point_nonneg _ zero_le_one)) (point_nonneg _ (by norm_num))) (point_nonneg _ (by norm_num)))
    ?_ ?_ ?_
  · intro m hm
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hm
    simp only [Pi.add_apply, point_zero hm.1, point_zero hm.2.1, point_zero hm.2.2.1,
      point_zero hm.2.2.2, add_zero]
  · simp only [Pi.add_apply, point_self, point_zero h.ij.ne.symm, point_zero h.jk,
      point_zero h.jl, add_zero, zero_add, le_refl]
  · intro m hm
    simp only [mulVec_add, Pi.add_apply, mul_point, mul_one]
    simp only [Finset.mem_insert, Finset.mem_singleton] at hm
    rcases hm with hm | hm | hm | hm <;> subst m
    · rw [point_zero h.ij.ne, D.diag]
      linarith [h.ij.unit, h.ik.unit, h.il.unit]
    · rw [point_self, D.diag]
      linarith [h.ij.symm.unit, D.off _ _ h.jk, D.off _ _ h.jl]
    · rw [point_zero h.jk.symm, D.diag]
      linarith [h.ik.symm.unit, D.off _ _ h.jk.symm, D.off _ _ h.kl]
    · rw [point_zero h.jl.symm, D.diag]
      linarith [h.il.symm.unit, D.off _ _ h.jl.symm, D.off _ _ h.kl.symm]

theorem Joined.fork (hc : D.Joined) (h : D.Fork i j k l) : |D.C.det| ≤ 4 := by
  apply hc.bound (s := {i, j, k, l})
  refine ⟨Finset.insert_nonempty _ _,?_, fun m hm ↦ ?_⟩
  · have h₁ := h.center.det (s := {j, k, l}) (by simp [h.ij.ne, h.ik.ne, h.il.ne])
    have h₂ := D.determinant_bound {j, k, l}
    rw [Finset.card_insert_of_notMem (by simp [h.jk, h.jl]),
      Finset.card_insert_of_notMem (by simp [h.kl]), Finset.card_singleton] at h₂
    norm_num at h₂
    linarith
  · simp only [Finset.mem_insert, Finset.mem_singleton] at hm
    rcases hm with hm | hm | hm | hm <;> subst m
    · obtain ⟨x, hx, hz, he, ht⟩ := h.center
      exact ⟨x, hx, hz, he, le_trans (by norm_num) ht⟩
    · exact h.leaf
    · rw [Finset.insert_comm j k]
      exact Fork.leaf ⟨h.ik, h.ij, h.il, h.jk.symm, h.kl, h.jl⟩
    · rw [Finset.pair_comm k l, Finset.insert_comm j l]
      exact Fork.leaf ⟨h.il, h.ij, h.ik, h.jl.symm, h.kl.symm, h.jk⟩

end TopologyByExample.MaltsevCompact.Diagram
