/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.FanDensity
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-!
# Pointwise function coordinates for the density space

Subtract the value at the tip. Small mean bounded magnitude forces the proportion
of entries beyond any fixed threshold to be small. Conversely, the mean is bounded
by any positive threshold plus the proportion of entries beyond the threshold.

This file was written by Codex (OpenAI GPT-6) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.FanDensity

open Space FanAverage

/-- Extend each finite row by zeros. -/
def pad (a : Index → ℝ) (n m : ℕ) : ℝ :=
  if h : m ≤ n then a ⟨n, m, Nat.lt_succ_of_le h⟩ else 0

theorem avg_pad (a : Index → ℝ) (n : ℕ) :
    avg (pad a) n = mean (fun i ↦ q (a i)) n := by
  rw [avg, mean, ← Fin.sum_univ_eq_sum_range]
  congr 1
  apply Finset.sum_congr rfl
  intro m _
  simp only [pad, dite_eq_left (Nat.le_of_lt_succ m.isLt)]

private theorem mean_mul (c : ℝ) (a : Index → ℝ) (n : ℕ) :
    mean (fun i ↦ c * a i) n = c * mean a n := by
  rw [mean, ← Finset.mul_sum, mean, mul_div_assoc]

private theorem q_le_abs (t : ℝ) : q t ≤ |t| := by
  unfold q
  rw [div_le_iff₀ (by positivity)]
  nlinarith [sq_nonneg |t|]

private theorem q_lower {t ε : ℝ} (he : 0 < ε) (h : ε ≤ |t|) :
    1 ≤ (ε / (1 + ε))⁻¹ * q t := by
  rw [← div_eq_inv_mul, le_div_iff₀ (by positivity), one_mul, q,
    div_le_div_iff₀ (by positivity) (by positivity)]
  linarith

/-- Continuity at the only nonisolated point is equivalent to a row average condition. -/
theorem continuous_iff (f : Space → ℝ) :
    Continuous f ↔ Tendsto (avg (pad (fun i ↦ f (cell i) - f tip))) atTop (𝓝 0) := by
  let a (i : Index) := f (cell i) - f tip
  constructor
  · intro hf
    refine tendsto_order.mpr ⟨fun t ht ↦ .of_forall fun n ↦ ht.trans_le (avg_nonneg _ _), ?_⟩
    intro ε he
    let s := (f ⁻¹' Metric.ball (f tip) (ε / 2))ᶜ
    have hs : Small s := (isOpen_iff _).mp (Metric.isOpen_ball.preimage hf)
      (Metric.mem_ball_self (half_pos he))
    unfold Small at hs
    filter_upwards [hs.eventually_lt_const (half_pos he)] with n hn
    rw [avg_pad]
    change mean (fun i ↦ q (a i)) n < ε
    have h : ∀ i : Index, q (a i) ≤ ε / 2 + bit s i := by
      intro i
      by_cases hi : cell i ∈ s
      · rw [bit, ite_eq_left hi]
        exact (q_le_one _).trans (by linarith)
      have hh : f (cell i) ∈ Metric.ball (f tip) (ε / 2) :=
        not_not.mp (show ¬ ¬ f (cell i) ∈ Metric.ball (f tip) (ε / 2) from hi)
      rw [bit, ite_eq_right hi, add_zero]
      apply (q_le_abs _).trans
      simpa only [Real.dist_eq] using (Metric.mem_ball.mp hh).le
    refine lt_of_le_of_lt (mean_mono h n) ?_
    rw [mean_add (fun _ ↦ ε / 2) (bit s), mean_const]
    linarith
  · intro h
    apply continuous_def.mpr
    intro U hU
    apply (isOpen_iff _).mpr
    intro ht
    obtain ⟨ε, he, hball⟩ := Metric.mem_nhds_iff.mp (hU.mem_nhds ht)
    let s := (f ⁻¹' U)ᶜ
    let c := (ε / (1 + ε))⁻¹
    have hc : 0 < c := by unfold c; positivity
    have hlim : Tendsto (fun n ↦ c * avg (pad a) n) atTop (𝓝 0) := by
      simpa only [mul_zero] using h.const_mul c
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hlim (bit_nonneg s) ?_
    intro n
    change mean (bit s) n ≤ c * avg (pad a) n
    rw [avg_pad, ← mean_mul]
    apply mean_mono
    intro i
    by_cases hi : cell i ∈ s
    · rw [bit, ite_eq_left hi]
      apply q_lower he
      apply le_of_not_gt
      intro hlt
      exact hi (hball (Metric.mem_ball.mpr (by rwa [Real.dist_eq])))
    · rw [bit, ite_eq_right hi]
      exact mul_nonneg hc.le (q_nonneg _)

/-- Arrays whose bounded absolute values have vanishing row means. -/
abbrev Rows := {a : Index → ℝ // Tendsto (avg (pad a)) atTop (𝓝 0)}

/-- Read the value at the tip and the array of differences independently. -/
def homeo : CpSpace Space ≃ₜ ℝ × Rows := by
  let F (f : CpSpace Space) : ℝ × Rows :=
    (f.val tip, ⟨fun i ↦ f.val (cell i) - f.val tip, (continuous_iff _).mp f.property⟩)
  let read (p : ℝ × Rows) : Space → ℝ
    | tip => p.1
    | cell i => p.2.val i + p.1
  let G (p : ℝ × Rows) : CpSpace Space := ⟨read p, by
    apply (continuous_iff _).mpr
    simp only [read, add_sub_cancel_right]
    exact p.2.property⟩
  refine { toFun := F
           invFun := G
           left_inv := ?_
           right_inv := ?_
           continuous_toFun := ?_
           continuous_invFun := ?_ }
  · intro f
    apply Subtype.ext
    funext z
    cases z with
    | tip => rfl
    | cell i => exact sub_add_cancel (f.val (cell i)) (f.val tip)
  · intro p
    refine Prod.ext rfl (Subtype.ext ?_)
    funext i
    exact add_sub_cancel_right (p.2.val i) p.1
  · have ev (z : Space) : Continuous (fun f : CpSpace Space ↦ f.val z) :=
      (continuous_apply z).comp continuous_subtypeVal
    exact (ev tip).prodMk ((continuous_pi fun i ↦ ((ev (cell i)).sub (ev tip))).subtype_mk _)
  · apply Continuous.subtype_mk
    apply continuous_pi
    intro z
    cases z with
    | tip => exact continuous_fst
    | cell i =>
      change Continuous (fun p : ℝ × Rows ↦ p.2.val i + p.1)
      have hv : Continuous (fun p : ℝ × Rows ↦ p.2.val) :=
        continuous_subtypeVal.comp continuous_snd
      exact ((continuous_apply i).comp hv).add continuous_fst

end TopologyByExample.OpenProblems.Solutions.FanDensity
