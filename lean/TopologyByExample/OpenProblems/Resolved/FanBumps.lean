/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.FanContract
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Topology.UniformSpace.UniformApproximation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Extending a null sequence to the real line

Choose a bump of height one around each 1/(n+1), separating consecutive
centres by the reciprocal of the intervening half-integer. At each real
argument at most one bump contributes. This gives pointwise continuity in
the coefficients and a uniform bound on the error from truncating the sum.

This file was written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.FanBumps

open Carry

private def cut (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1 / 2)

private def band (n : ℕ) : Set ℝ := Ioo (cut (n + 1)) (cut n)

private theorem centre (n : ℕ) : 1 / ((n : ℝ) + 1) ∈ band n := by
  unfold band cut
  rw [Nat.cast_add, Nat.cast_one]
  exact ⟨one_div_lt_one_div_of_lt (by positivity) (by linarith),
    one_div_lt_one_div_of_lt (by positivity) (by linarith)⟩

private theorem separate {x : ℝ} {m n : ℕ} (hm : x ∈ band m) (hn : x ∈ band n)
    (h : m < n) : False := by
  have hcut : cut n ≤ cut (m + 1) :=
    one_div_le_one_div_of_le (by positivity)
      (add_le_add (Nat.cast_le.mpr (Nat.succ_le_of_lt h)) le_rfl)
  exact (not_lt_of_ge hcut) (hm.1.trans hn.2)

private theorem unique_band {x : ℝ} {m n : ℕ} (hm : x ∈ band m) (hn : x ∈ band n) : m = n :=
  le_antisymm (le_of_not_gt (separate hn hm)) (le_of_not_gt (separate hm hn))

private theorem bump_exists (n : ℕ) :
    ∃ g : ContinuousMap ℝ ℝ, (∀ x, x ∉ band n → g x = 0) ∧
      g (1 / ((n : ℝ) + 1)) = 1 ∧ ∀ x, g x ∈ Icc (0 : ℝ) 1 := by
  have hc : IsClosed (band n)ᶜ := isOpen_Ioo.isClosed_compl
  have hd : Disjoint (band n)ᶜ {1 / ((n : ℝ) + 1)} := by
    rw [disjoint_singleton_right]
    exact not_not.mpr (centre n)
  obtain ⟨g, hg, hg', hb⟩ := exists_continuous_zero_one_of_isClosed hc isClosed_singleton hd
  exact ⟨g, fun _ hx ↦ hg hx, hg' (mem_singleton _), hb⟩

private def bump (n : ℕ) : ContinuousMap ℝ ℝ := (bump_exists n).choose

private theorem outside {n : ℕ} {x : ℝ} (hx : x ∉ band n) : bump n x = 0 :=
  (bump_exists n).choose_spec.1 x hx

private def value (a : Null) (x : ℝ) : ℝ := by
  classical
  exact if h : ∃ n, x ∈ band n then a.val h.choose * bump h.choose x else 0

private theorem value_at (a : Null) {x : ℝ} {n : ℕ} (hx : x ∈ band n) :
    value a x = a.val n * bump n x := by
  have h : ∃ k, x ∈ band k := ⟨n, hx⟩
  rw [value, dite_eq_left h, unique_band h.choose_spec hx]

private theorem value_outside (a : Null) {x : ℝ} (hx : ¬∃ n, x ∈ band n) : value a x = 0 := by
  rw [value, dite_eq_right hx]

private theorem continuous_value (a : Null) : Continuous (value a) := by
  let F (m : ℕ) (x : ℝ) := ∑ k ∈ Finset.range m, a.val k * bump k x
  have vanish (m : ℕ) (x : ℝ) (h : ∀ k < m, x ∉ band k) : F m x = 0 := by
    exact Finset.sum_eq_zero fun k hk ↦ by rw [outside (h k (Finset.mem_range.mp hk)), mul_zero]
  have hu : TendstoUniformly F (value a) atTop := by
    refine Metric.tendstoUniformly_iff.mpr fun ε hε ↦ ?_
    obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp a.property ε hε
    filter_upwards [eventually_ge_atTop N] with m hm x
    by_cases hx : ∃ n, x ∈ band n
    · obtain ⟨n, hn⟩ := hx
      rw [value_at a hn]
      by_cases h : n < m
      · unfold F
        rw [Finset.sum_eq_single_of_mem n (Finset.mem_range.mpr h)]
        · rwa [dist_self]
        · intro k _ hk
          rw [outside (fun hx ↦ hk (unique_band hx hn)), mul_zero]
      · have hv := vanish m x fun k hk h' ↦ h ((unique_band h' hn) ▸ hk)
        have hb : bump n x ∈ Icc (0 : ℝ) 1 := (bump_exists n).choose_spec.2.2 x
        have ha := hN n (hm.trans (le_of_not_gt h))
        rw [Real.dist_eq, sub_zero] at ha
        rw [hv, Real.dist_eq, sub_zero, abs_mul, abs_of_nonneg hb.1]
        exact (mul_le_of_le_one_right (abs_nonneg _) hb.2).trans_lt ha
    · rw [value_outside a hx, vanish m x (fun k _ hk ↦ hx ⟨k, hk⟩), dist_self]
      exact hε
  exact hu.continuous (Eventually.of_forall fun m ↦
    continuous_finsetSum _ fun k _ ↦ continuous_const.mul (bump k).continuous).frequently

/-- Extend the prescribed values at 1/(n+1), with limit zero. -/
def extend (a : Null) : CpSpace ℝ := ⟨value a, continuous_value a⟩

theorem extend_zero (a : Null) : (extend a).val 0 = 0 := by
  apply value_outside
  rintro ⟨n, hn⟩
  exact (not_lt_of_ge (show 0 ≤ cut (n + 1) by unfold cut; positivity)) hn.1

theorem extend_pt (a : Null) (n : ℕ) : (extend a).val (1 / ((n : ℝ) + 1)) = a.val n := by
  have hb : bump n (1 / ((n : ℝ) + 1)) = 1 := (bump_exists n).choose_spec.2.1
  exact (value_at a (centre n)).trans (by rw [hb, mul_one])

theorem continuous_extend : Continuous extend := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro x
  by_cases hx : ∃ n, x ∈ band n
  · obtain ⟨n, hn⟩ := hx
    simp only [value_at _ hn]
    exact ((continuous_apply n).comp continuous_subtypeVal).mul continuous_const
  · simp only [value_outside _ hx]
    exact continuous_const

end TopologyByExample.OpenProblems.Solutions.FanBumps
