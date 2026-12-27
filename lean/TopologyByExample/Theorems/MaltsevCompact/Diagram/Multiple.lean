/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Diagram.Grow
import Mathlib.Tactic.Linarith

/-!
# Multiple edges force a small determinant

A pair joined by a multiple edge has a unit lower bound at each
endpoint, so it provides a starting set for the determinant argument.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Matrix

namespace TopologyByExample.MaltsevCompact.Diagram

variable {I : Type} [Fintype I] (D : Diagram I)

variable [DecidableEq I]

/-- Test vector concentrated at one vertex. -/
def point (i : I) (r : ℝ) : I → ℝ := Pi.single i r

section

omit [Fintype I]

theorem point_self (i : I) (r : ℝ) : point i r i = r := Pi.single_eq_same _ _

theorem point_zero {i j : I} (h : j ≠ i) (r : ℝ) : point i r j = 0 :=
  Pi.single_eq_of_ne h _

theorem point_nonneg (i : I) {r : ℝ} (hr : 0 ≤ r) : 0 ≤ point i r := by
  intro j
  by_cases h : j = i
  · subst j
    exact (point_self i r).symm ▸ hr
  · rw [point_zero h]
    exact le_rfl

end

theorem mul_point (j i : I) (r : ℝ) : (D.C *ᵥ point i r) j = D.C j i * r := by
  rw [point, mulVec_single]
  rfl

variable {D} {s : Finset I} {i j : I}

theorem of_rows {t : ℝ} (x : I → ℝ) (hx : 0 ≤ x) (hz : ∀ k ∉ s, x k = 0)
    (ht : t ≤ x i) (h : ∀ k ∈ s, (D.C *ᵥ x) k ≤ point i 1 k) : D.Bound s i t := by
  refine ⟨x, hx, hz, fun k ↦ ?_, ht⟩
  by_cases hk : k ∈ s
  · exact h k hk
  · have he := D.row_le x hx (hz k hk) k
    rw [hz k hk, mul_zero] at he
    exact he.trans (point_nonneg i zero_le_one k)

theorem Edge.pair (e : D.Edge i j) {r : ℝ} (hr : 0 ≤ r)
    (hi : D.C i j * r ≤ -1) (hj : D.C j i + 2 * r ≤ 0) : D.Bound {i, j} i 1 := by
  refine of_rows (point i 1 + point j r) (add_nonneg (point_nonneg _ zero_le_one)
    (point_nonneg _ hr)) ?_ ?_ ?_
  · intro k hk
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hk
    rw [Pi.add_apply, point_zero hk.1, point_zero hk.2, add_zero]
  · rw [Pi.add_apply, point_self, point_zero e.ne, add_zero]
  · intro k hk
    rw [mulVec_add, Pi.add_apply, mul_point, mul_point]
    simp only [Finset.mem_insert, Finset.mem_singleton] at hk
    rcases hk with rfl | rfl
    · rw [point_self, D.diag]
      linarith
    · rw [point_zero e.ne.symm, D.diag, mul_one]
      exact hj

theorem Joined.multiple (h : D.Joined) (e : D.Edge i j) (hm : D.C i j ≠ -1) :
    |D.C.det| ≤ 4 := by
  apply h.bound (s := {i, j})
  refine ⟨Finset.insert_nonempty _ _,?_, fun k hk ↦ ?_⟩
  · have hb := D.determinant_bound {i, j}
    rw [Finset.card_insert_of_notMem (by simpa using e.ne), Finset.card_singleton] at hb
    exact hb.trans (by norm_num)
  · simp only [Finset.mem_insert, Finset.mem_singleton] at hk
    rcases hk with rfl | rfl
    · exact e.pair (r := 1 / 2) (by norm_num) (by linarith [e.multiple hm])
        (by linarith [e.symm.unit])
    · rw [Finset.pair_comm]
      exact e.symm.pair (r := 1) zero_le_one (by linarith [e.symm.unit])
        (by linarith [e.multiple hm])

end TopologyByExample.MaltsevCompact.Diagram
