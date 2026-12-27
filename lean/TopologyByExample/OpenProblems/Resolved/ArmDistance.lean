/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Analysis.Normed.Group.Real
import Mathlib.Tactic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Algebra.InfiniteSum.UniformOn
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Topology.MetricSpace.HausdorffDistance

/-!
# A distance function that detects a `G_δ`-set

For a `G_δ`-set `G` in a metric space `W` there is a continuous nonnegative function `o` on
`W × ℝ`, antitone in the second variable and zero when that variable is `1`, such that `o w` is
positive on the whole interval `(-∞, 1)` exactly when `w ∈ G`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.LegArms

/-- A closed subset of a metric space is the zero set of a continuous function with values in the
unit interval. -/
theorem exists_zeroSet {W : Type} [MetricSpace W] {F : Set W} (hF : IsClosed F) :
    ∃ f : W → ℝ, Continuous f ∧ (∀ w, f w ∈ Icc (0 : ℝ) 1) ∧ ∀ w, f w = 0 ↔ w ∈ F := by
  have hne (w : W) : min 1 (Metric.infEDist w F) ≠ ⊤ :=
    ((min_le_left _ _).trans_lt ENNReal.one_lt_top).ne
  refine ⟨fun w ↦ (min 1 (Metric.infEDist w F)).toReal, ?_, fun w ↦ ⟨ENNReal.toReal_nonneg, ?_⟩,
    fun w ↦ ?_⟩
  · exact ENNReal.continuousOn_toReal.comp_continuous
      (continuous_const.min Metric.continuous_infEDist) hne
  · exact ENNReal.toReal_le_of_le_ofReal zero_le_one (by simp)
  · rw [ENNReal.toReal_eq_zero_iff, or_iff_left (hne w)]
    refine Iff.trans ?_ (Metric.mem_closure_iff_infEDist_zero.symm.trans (by rw [hF.closure_eq]))
    constructor
    · intro h
      rcases min_choice 1 (Metric.infEDist w F) with h' | h'
      · exact absurd (h'.symm.trans h) one_ne_zero
      · exact h'.symm.trans h
    · intro h
      rw [h, min_eq_right zero_le_one]

/-- A continuous family of antitone functions which are positive before `1` exactly for the
parameters in a given `G_δ`-set. -/
theorem exists_distance {W : Type} [MetricSpace W] {G : Set W} (hG : IsGδ G) :
    ∃ o : W → ℝ → ℝ, (Continuous fun q : W × ℝ ↦ o q.1 q.2) ∧ (∀ w, Antitone (o w)) ∧
      (∀ w, o w 1 = 0) ∧ (∀ w h, 0 ≤ o w h) ∧ (∀ w ∈ G, ∀ h < 1, 0 < o w h) ∧
      ∀ w ∉ G, ∃ η < 1, o w η = 0 := by
  obtain ⟨U, hU, rfl⟩ := isGδ_iff_eq_iInter_nat.mp hG
  choose f hfc hf hf0 using fun n ↦ exists_zeroSet (hU n).isClosed_compl
  let m (n : ℕ) (w : W) : ℝ := ∏ i ∈ Finset.range (n + 1), f i w
  have hm (n w) : m n w ∈ Icc (0 : ℝ) 1 := ⟨Finset.prod_nonneg fun i _ ↦ (hf i w).1,
    Finset.prod_le_one₀ (fun i _ ↦ (hf i w).1) fun i _ ↦ (hf i w).2⟩
  have hmc (n) : Continuous (m n) := continuous_finsetProd _ fun i _ ↦ hfc i
  let y (n : ℕ) : ℝ := 1 - (1 / 2) ^ n
  have hy (n) : y n < 1 := by
    have : (0 : ℝ) < (1 / 2) ^ n := by positivity
    simp only [y]; linarith
  let t (n : ℕ) (q : W × ℝ) : ℝ := (1 / 2) ^ n * (min 1 (max 0 (y n - q.2)) * m n q.1)
  have hc (n h) : min 1 (max 0 (y n - h)) ∈ Icc (0 : ℝ) 1 :=
    ⟨le_min zero_le_one (le_max_left _ _), min_le_left _ _⟩
  have ht0 (n q) : 0 ≤ t n q := mul_nonneg (by positivity) (mul_nonneg (hc n _).1 (hm n _).1)
  have ht1 (n q) : t n q ≤ (1 / 2) ^ n :=
    mul_le_of_le_one_right (by positivity) 
      ((mul_le_of_le_one_right (hc n _).1 (hm n _).2).trans (hc n _).2)
  have hg : Summable fun n : ℕ ↦ (1 / 2 : ℝ) ^ n := summable_geometric_two
  have hts (q) : Summable fun n ↦ t n q := Summable.of_nonneg_of_le (ht0 · q) (ht1 · q) hg
  refine ⟨fun w h ↦ ∑' n, t n (w, h), ?_, fun w h h' hle ↦ ?_, fun w ↦ ?_, fun w h ↦ ?_,
    fun w hw h hh ↦ ?_, fun w hw ↦ ?_⟩
  · refine continuous_tsum (fun n ↦ ?_) hg fun n q ↦ ?_
    · have := (hmc n).comp (continuous_fst (X := W) (Y := ℝ))
      exact continuous_const.mul (Continuous.mul (by fun_prop) this)
    · rw [Real.norm_of_nonneg (ht0 n q)]
      exact ht1 n q
  · refine (hts (w, h')).tsum_le_tsum (fun n ↦ ?_) (hts (w, h))
    refine mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right ?_ (hm n w).1) (by positivity)
    exact min_le_min_left _ (max_le_max_left _ (by linarith))
  · refine (tsum_congr fun n ↦ ?_).trans tsum_zero
    have : max 0 (y n - 1) = 0 := max_eq_left (by linarith [hy n])
    simp only [t, this, min_eq_right zero_le_one, zero_mul, mul_zero]
  · exact tsum_nonneg fun n ↦ ht0 n _
  · obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (sub_pos.mpr hh) (y := (1 / 2 : ℝ)) (by norm_num)
    refine (hts (w, h)).tsum_pos (ht0 · _) n (mul_pos (by positivity) (mul_pos ?_ ?_))
    · exact lt_min zero_lt_one (lt_max_of_lt_right (by simp only [y]; linarith))
    · refine Finset.prod_pos fun i _ ↦ (hf i w).1.lt_of_ne fun h' ↦ ?_
      exact (hf0 i w).mp h'.symm (mem_iInter.mp hw i)
  · obtain ⟨i, hi⟩ := not_forall.mp fun h ↦ hw (mem_iInter.mpr h)
    refine ⟨y i, hy i, (tsum_congr fun n ↦ ?_).trans tsum_zero⟩
    rcases le_total i n with hin | hni
    · have : m n w = 0 := Finset.prod_eq_zero (i := i) (Finset.mem_range.mpr (by omega))
        ((hf0 i w).mpr hi)
      simp only [t, this, mul_zero]
    · have h₁ : y n ≤ y i := by
        have := pow_le_pow_of_le_one (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num) hni
        simp only [y]; linarith
      have : max 0 (y n - y i) = 0 := max_eq_left (by linarith)
      simp only [t, this, min_eq_right zero_le_one, zero_mul, mul_zero]

end TopologyByExample.LegArms
