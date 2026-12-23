/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Detecting small averages one coordinate at a time

In a row of length n + 1, multiply each bounded magnitude by the sum of its
predecessors plus one, divided by the row length. A uniformly small upper bound
on these products forces a small row average, since each pair of distinct
entries contributes its product exactly once. Conversely a small average bounds
each weight. The weights can be calculated in order during decoding.

This file was written by Codex (OpenAI GPT-6) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.FanAverage

/-- The bounded magnitude of a scalar. -/
def q (x : ℝ) : ℝ := |x| / (1 + |x|)

theorem q_nonneg (x : ℝ) : 0 ≤ q x :=
  div_nonneg (abs_nonneg _) (by positivity)

theorem q_le_one (x : ℝ) : q x ≤ 1 := by
  unfold q
  rw [div_le_iff₀ (by positivity)]
  linarith

theorem continuous_q : Continuous q :=
  continuous_id.abs.div (continuous_const.add continuous_id.abs) (fun _ ↦ by positivity)

/-- Mean bounded magnitude in the active part of a row. -/
def avg (t : ℕ → ℕ → ℝ) (n : ℕ) : ℝ :=
  (∑ m ∈ Finset.range (n + 1), q (t n m)) / ((n : ℝ) + 1)

/-- The multiplier for entry m depends only on the preceding m entries. -/
def weight (t : ℕ → ℕ → ℝ) (n m : ℕ) : ℝ :=
  (1 + ∑ k ∈ Finset.range m, q (t n k)) / ((n : ℝ) + 1)

theorem avg_nonneg (t : ℕ → ℕ → ℝ) (n : ℕ) : 0 ≤ avg t n :=
  div_nonneg (Finset.sum_nonneg fun _ _ ↦ q_nonneg _) (by positivity)

theorem weight_pos (t : ℕ → ℕ → ℝ) (n m : ℕ) : 0 < weight t n m :=
  div_pos (add_pos_of_pos_of_nonneg zero_lt_one
    (Finset.sum_nonneg fun _ _ ↦ q_nonneg _)) (by positivity)

theorem weight_le_one (t : ℕ → ℕ → ℝ) {n m : ℕ} (hm : m ≤ n) : weight t n m ≤ 1 := by
  have hs : (∑ k ∈ Finset.range m, q (t n k)) ≤ (m : ℝ) := by
    simpa using Finset.sum_le_sum (s := Finset.range m)
      (fun k _ ↦ q_le_one (t n k))
  have hmn : (m : ℝ) ≤ n := by exact_mod_cast hm
  unfold weight
  rw [div_le_iff₀ (by positivity)]
  linarith

/-- Continuity requires only the earlier coordinates in the same row. -/
theorem continuous_weight {Z : Type*} [TopologicalSpace Z] (t : Z → ℕ → ℕ → ℝ)
    (n m : ℕ) (h : ∀ k < m, Continuous (fun z ↦ t z n k)) :
    Continuous (fun z ↦ weight (t z) n m) := by
  unfold weight
  refine (continuous_const.add ?_).div_const _
  exact continuous_finsetSum _ fun k hk ↦ continuous_q.comp (h k (Finset.mem_range.mp hk))

private theorem pair_bound (a : ℕ → ℝ) (h₀ : ∀ i, 0 ≤ a i) (h₁ : ∀ i, a i ≤ 1)
    (n : ℕ) : (∑ i ∈ Finset.range n, a i) ^ 2 ≤
      2 * ∑ i ∈ Finset.range n, (1 + ∑ j ∈ Finset.range i, a j) * a i := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, Finset.sum_range_succ]
    nlinarith [h₀ n, mul_nonneg (h₀ n) (sub_nonneg.mpr (h₁ n))]

/-- A common bound ε on the weighted entries gives an average at most √(2ε). -/
theorem row_bound (t : ℕ → ℕ → ℝ) (n : ℕ) {ε : ℝ}
    (h : ∀ m, m ≤ n → weight t n m * q (t n m) ≤ ε) :
    (avg t n) ^ 2 ≤ 2 * ε := by
  let N := (n : ℝ) + 1
  have hN : 0 < N := by unfold N; positivity
  have hs : (∑ m ∈ Finset.range (n + 1),
      (1 + ∑ k ∈ Finset.range m, q (t n k)) * q (t n m)) ≤ N * (ε * N) := by
    calc
      _ ≤ ∑ _m ∈ Finset.range (n + 1), ε * N := by
        refine Finset.sum_le_sum fun m hm ↦ ?_
        have hp := h m (Nat.le_of_lt_succ (Finset.mem_range.mp hm))
        unfold weight at hp
        rw [div_mul_eq_mul_div] at hp
        exact (div_le_iff₀ hN).mp hp
      _ = N * (ε * N) := by simp [N, nsmul_eq_mul]
  unfold avg
  rw [div_pow]
  apply (div_le_iff₀ (pow_pos hN 2)).mpr
  calc
    _ ≤ _ := pair_bound (fun k ↦ q (t n k)) (fun _ ↦ q_nonneg _) (fun _ ↦ q_le_one _) (n + 1)
    _ ≤ 2 * (N * (ε * N)) := mul_le_mul_of_nonneg_left hs (by positivity)
    _ = _ := by unfold N; ring

theorem weight_le_avg (t : ℕ → ℕ → ℝ) {n m : ℕ} (hm : m ≤ n) :
    weight t n m ≤ 1 / ((n : ℝ) + 1) + avg t n := by
  unfold weight avg
  rw [add_div]
  exact add_le_add le_rfl (div_le_div_of_nonneg_right
    (Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono (Nat.le_succ_of_le hm))
      (fun _ _ _ ↦ q_nonneg _)) (by positivity))

/-- The row averages vanish exactly when all weighted entries of late rows are small. -/
theorem criterion (t : ℕ → ℕ → ℝ) :
    Tendsto (avg t) atTop (𝓝 0) ↔
      ∀ ε : ℝ, 0 < ε → ∀ᶠ n in atTop, ∀ m, m ≤ n → weight t n m * q (t n m) < ε := by
  constructor
  · intro h ε hε
    have ht := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).add h
    rw [zero_add] at ht
    filter_upwards [ht.eventually_lt_const hε] with n hn
    intro m hm
    exact lt_of_le_of_lt ((mul_le_of_le_one_right (weight_pos t n m).le
      (q_le_one _)).trans (weight_le_avg t hm)) hn
  · intro h
    refine tendsto_order.mpr ⟨fun a ha ↦ .of_forall fun n ↦ ha.trans_le (avg_nonneg t n), ?_⟩
    intro ε hε
    filter_upwards [h (ε ^ 2 / 4) (by positivity)] with n hn
    have hs := row_bound t n (fun m hm ↦ (hn m hm).le)
    nlinarith

end TopologyByExample.OpenProblems.Solutions.FanAverage
