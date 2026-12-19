/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Group.Pointwise
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# A bounded weight for the escape of short words

If the first n powers of a symmetric generating set Q lie in B, count how many of
the nested sets Qʲ int(B), j < n, contain a given point. This weight is maximal on
the interior of B, vanishes off B² and changes by at most one under each generator.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set
open scoped Pointwise

namespace TopologyByExample.LocalGroup

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [MeasurableSpace G] [BorelSpace G]

/-- A word weight with a plateau and bounded first differences. -/
public theorem exists_word_weight (Q B : Set G) (h1 : 1 ∈ Q)
    (hs : ∀ q ∈ Q, q⁻¹ ∈ Q) {n : ℕ} (hn : Q ^ n ⊆ B) :
    ∃ ψ : G → ℝ, Measurable ψ ∧ (∀ y, ψ y ∈ Icc 0 (n : ℝ)) ∧
      (∀ y ∈ interior B, ψ y = n) ∧ (∀ y ∉ B * B, ψ y = 0) ∧
      ∀ q ∈ Q, ∀ y, |ψ (q * y) - ψ y| ≤ 1 := by
  classical
  let A (j : ℕ) := Q ^ j * interior B
  let u (j : ℕ) := (A j).indicator (fun _ ↦ (1 : ℝ))
  let ψ (y : G) := ∑ j ∈ Finset.range n, u j y
  have hu (j : ℕ) (y : G) : u j y ∈ Icc 0 1 := by
    by_cases hy : y ∈ A j
    · rw [show u j y = 1 from indicator_of_mem hy _]
      exact right_mem_Icc.mpr zero_le_one
    rw [show u j y = 0 from indicator_of_notMem hy _]
    exact left_mem_Icc.mpr zero_le_one
  have step (q : G) (hq : q ∈ Q) (y : G) : ψ (q * y) ≤ ψ y + 1 := by
    have hstep (j : ℕ) : u j (q * y) ≤ u (j + 1) y := by
      by_cases hy : q * y ∈ A j
      · have hm : y ∈ A (j + 1) := by
          unfold A
          rw [pow_succ', mul_assoc]
          exact inv_mul_cancel_left q y ▸ mul_mem_mul (hs q hq) hy
        rw [show u (j + 1) y = 1 from indicator_of_mem hm _]
        exact (hu j _).2
      rw [show u j (q * y) = 0 from indicator_of_notMem hy _]
      exact (hu _ _).1
    have hle : ψ (q * y) ≤ ∑ j ∈ Finset.range n, u (j + 1) y :=
      Finset.sum_le_sum fun j _ ↦ hstep j
    have he := (Finset.sum_range_succ' (fun j ↦ u j y) n).symm.trans
      (Finset.sum_range_succ (fun j ↦ u j y) n)
    unfold ψ at *
    linarith [(hu 0 y).1, (hu n y).2]
  refine ⟨ψ, ?_, ?_, ?_, ?_, ?_⟩
  · exact Finset.measurable_fun_sum _ fun j _ ↦
      measurable_const.indicator (IsOpen.mul_left isOpen_interior).measurableSet
  · intro y
    refine ⟨Finset.sum_nonneg fun j _ ↦ (hu j y).1, ?_⟩
    simpa only [Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one] using
      (Finset.sum_le_sum (s := Finset.range n) (fun j _ ↦ (hu j y).2))
  · intro y hy
    have he (j : ℕ) : u j y = 1 :=
      indicator_of_mem (subset_mul_right _ (one_mem_pow h1) hy) _
    simp only [ψ, he, Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one]
  · intro y hy
    refine Finset.sum_eq_zero fun j hj ↦ indicator_of_notMem (fun h ↦ hy ?_) _
    exact mul_subset_mul ((pow_subset_pow_right h1 (Finset.mem_range.mp hj).le).trans hn)
      interior_subset h
  · intro q hq y
    have hi := step q⁻¹ (hs q hq) (q * y)
    rw [inv_mul_cancel_left] at hi
    exact abs_sub_le_iff.mpr ⟨by linarith [step q hq y], by linarith⟩

end TopologyByExample.LocalGroup
