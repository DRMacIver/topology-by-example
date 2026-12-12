/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp5269.Scale
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.UnitInterval

/-!
# Uniformly Lipschitz thresholds on a ray

Disjoint transition bands within growing blocks let each coordinate be zero while
all later coordinates are one, except at the transition for one chosen index.
The coordinates are truncated distances to unions of central intervals.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set Filter Topology
open scoped NNReal

namespace TopologyByExample.RayCompactification

private def start (n : ℕ) : ℝ := (n : ℝ) * ((n : ℝ) + 1)

private theorem start_nonneg (n : ℕ) : 0 ≤ start n := by
  unfold start
  positivity

private theorem le_start (n : ℕ) : (n : ℝ) ≤ start n := by
  unfold start
  nlinarith [sq_nonneg (n : ℝ)]

private theorem start_succ (n : ℕ) : start (n + 1) = start n + 2 * ((n : ℝ) + 1) := by
  simp only [start, Nat.cast_add, Nat.cast_one]
  ring

private theorem start_mono : Monotone start :=
  (strictMono_nat_of_lt_succ fun n ↦ by
    rw [start_succ]
    have hn : (0 : ℝ) ≤ (n : ℝ) := Nat.cast_nonneg n
    linarith).monotone

private theorem exists_block {t : ℝ} (ht : 0 ≤ t) :
    ∃ n, start n ≤ t ∧ t < start (n + 1) := by
  have h : ∃ n, t < start (n + 1) := by
    obtain ⟨n, hn⟩ := exists_nat_gt t
    exact ⟨n, hn.trans_le ((le_start n).trans (start_mono (Nat.le_succ n)))⟩
  refine ⟨Nat.find h, ?_, Nat.find_spec h⟩
  by_cases hz : Nat.find h = 0
  · rw [hz]
    simpa [start] using ht
  · let n := Nat.find h - 1
    have hn : Nat.find h = n + 1 := by dsimp [n]; omega
    rw [hn]
    exact le_of_not_gt (Nat.find_min h (by omega : n < Nat.find h))

private def leftEnd (a : OmegaOne) (n : ℕ) : ℝ := start n + rampThreshold a n + 1

private def rightEnd (a : OmegaOne) (n : ℕ) : ℝ := start (n + 1) - (rampThreshold a n + 1)

private def core (a : OmegaOne) : Set ℝ := ⋃ n, Icc (leftEnd a n) (rightEnd a n)

private theorem core_nonempty (a : OmegaOne) : (core a).Nonempty := by
  obtain ⟨n, hn⟩ := (rampThreshold_add_le a 1).exists
  have hnr : (rampThreshold a n : ℝ) + 1 ≤ n := by exact_mod_cast hn
  refine ⟨leftEnd a n, mem_iUnion.2 ⟨n, le_rfl, ?_⟩⟩
  simp only [leftEnd, rightEnd, start_succ]
  linarith

/-- A uniformly 1-Lipschitz coordinate of the ray. -/
def ramp (a : OmegaOne) (t : ℝ≥0) : unitInterval :=
  ⟨min 1 (Metric.infDist t.val (core a)), le_min zero_le_one Metric.infDist_nonneg,
    min_le_left _ _⟩

/-- Every ramp coordinate has Lipschitz constant one. -/
theorem lipschitz_ramp (a : OmegaOne) : LipschitzWith 1 (ramp a) := by
  have h : LipschitzWith 1 (fun t : ℝ≥0 ↦ Metric.infDist (t : ℝ) (core a)) := by
    simpa only [mul_one, Function.comp_def] using (Metric.lipschitz_infDist_pt (core a)).comp
      NNReal.isometry_coe.lipschitzWith
  exact (h.const_min 1).subtype_mk
    (fun _ ↦ ⟨le_min zero_le_one Metric.infDist_nonneg, min_le_left _ _⟩)

private theorem other_block_distance {a : OmegaOne} {n m : ℕ} (hnm : n ≠ m)
    {t y : ℝ} (ht : t ∈ Icc (start n) (start (n + 1)))
    (hy : y ∈ Icc (leftEnd a m) (rightEnd a m)) : 1 ≤ dist t y := by
  rw [Real.dist_eq]
  have hl := hy.1
  have hr := hy.2
  dsimp only [leftEnd] at hl
  dsimp only [rightEnd] at hr
  obtain hmn | hnm := lt_or_gt_of_ne hnm
  · have hstart := start_mono (Nat.succ_le_of_lt hmn)
    have h : (0 : ℝ) ≤ (rampThreshold a m : ℝ) := Nat.cast_nonneg _
    have hle : 1 ≤ y - t := by linarith [ht.2, h]
    linarith [neg_abs_le (t - y)]
  · have hstart := start_mono (Nat.succ_le_of_lt hnm)
    have h : (0 : ℝ) ≤ (rampThreshold a m : ℝ) := Nat.cast_nonneg _
    have hle : 1 ≤ t - y := by linarith [ht.1, h]
    linarith [le_abs_self (t - y)]

private theorem ramp_eq_zero_of_mem {a : OmegaOne} {t : ℝ≥0} (ht : (t : ℝ) ∈ core a) :
    ramp a t = 0 := by
  apply Subtype.ext
  change min 1 (Metric.infDist (t : ℝ) (core a)) = 0
  rw [Metric.infDist_zero_of_mem ht, min_eq_right zero_le_one]

private theorem ramp_eq_one {a : OmegaOne} {t : ℝ≥0} {n : ℕ}
    (ht : (t : ℝ) ∈ Icc (start n) (start (n + 1)))
    (h : ∀ y ∈ Icc (leftEnd a n) (rightEnd a n), 1 ≤ dist (t : ℝ) y) : ramp a t = 1 := by
  apply Subtype.ext
  change min 1 (Metric.infDist (t : ℝ) (core a)) = 1
  apply min_eq_left
  apply (Metric.le_infDist (core_nonempty a)).2
  intro y hy
  obtain ⟨m, hm⟩ := mem_iUnion.1 hy
  by_cases heq : n = m
  · exact h y (heq ▸ hm)
  · exact other_block_distance heq ht hm

/-- Far enough along the ray, the earlier of two ordered coordinates is zero
or the later is one. -/
theorem eventually_ramp_eq_zero_or_eq_one {a b : OmegaOne} (hab : a < b) :
    ∀ᶠ t : ℝ≥0 in atTop, ramp a t = 0 ∨ ramp b t = 1 := by
  obtain ⟨N, hN⟩ := eventually_atTop.1 (rampThreshold_separated hab)
  filter_upwards [eventually_ge_atTop (⟨start N, start_nonneg N⟩ : ℝ≥0)] with t ht
  obtain ⟨n, hnl, hnr⟩ := exists_block t.property
  have hNn : N ≤ n := by
    by_contra! hn
    exact (hnr.trans_le (start_mono (Nat.succ_le_of_lt hn))).not_ge ht
  have hramp : (rampThreshold a n : ℝ) + 2 ≤ rampThreshold b n :=
    by exact_mod_cast hN n hNn
  by_cases hm : (t : ℝ) ∈ Icc (leftEnd a n) (rightEnd a n)
  · exact Or.inl (ramp_eq_zero_of_mem (mem_iUnion.2 ⟨n, hm⟩))
  · refine Or.inr (ramp_eq_one ⟨hnl, hnr.le⟩ fun y hy ↦ ?_)
    simp only [mem_Icc, not_and_or, not_le] at hm
    obtain hlt | hgt := hm
    · have hle : 1 ≤ y - (t : ℝ) := by
        dsimp [leftEnd] at hlt
        have hyL := hy.1
        dsimp [leftEnd] at hyL
        linarith
      rw [dist_comm, Real.dist_eq, abs_of_nonneg (by linarith : 0 ≤ y - (t : ℝ))]
      exact hle
    · have hle : 1 ≤ (t : ℝ) - y := by
        dsimp [rightEnd] at hgt
        have hyR := hy.2
        dsimp [rightEnd] at hyR
        linarith
      rw [Real.dist_eq, abs_of_nonneg (by linarith : 0 ≤ (t : ℝ) - y)]
      exact hle

/-- A point before an individual ramp threshold in a given block. -/
def rampSample (a : OmegaOne) (n : ℕ) : ℝ≥0 :=
  ⟨start n + rampThreshold a n, add_nonneg (start_nonneg n) (Nat.cast_nonneg _)⟩

/-- The samples escape to infinity along the ray. -/
theorem tendsto_rampSample_atTop (a : OmegaOne) : Tendsto (rampSample a) atTop atTop := by
  refine tendsto_atTop.2 fun r ↦ ?_
  obtain ⟨N, hN⟩ := exists_nat_ge (r : ℝ)
  filter_upwards [eventually_ge_atTop N] with n hn
  change (r : ℝ) ≤ start n + rampThreshold a n
  have hn' : (N : ℝ) ≤ n := Nat.cast_le.2 hn
  exact ((hN.trans hn').trans (le_start n)).trans (le_add_of_nonneg_right (Nat.cast_nonneg _))

private theorem sample_mem_block (a : OmegaOne) {n : ℕ} (h : rampThreshold a n + 1 ≤ n) :
    ((rampSample a n : ℝ≥0) : ℝ) ∈ Icc (start n) (start (n + 1)) := by
  change start n ≤ start n + rampThreshold a n ∧ start n + rampThreshold a n ≤ start (n + 1)
  have h' : (rampThreshold a n : ℝ) + 1 ≤ n := by exact_mod_cast h
  have hn : (0 : ℝ) ≤ (n : ℝ) := Nat.cast_nonneg _
  exact ⟨le_add_of_nonneg_right (Nat.cast_nonneg _), by rw [start_succ]; linarith⟩

/-- At its own threshold the sample coordinate is eventually one. -/
theorem eventually_ramp_rampSample_self (a : OmegaOne) :
    ∀ᶠ n in atTop, ramp a (rampSample a n) = 1 := by
  filter_upwards [rampThreshold_add_le a 1] with n hn
  refine ramp_eq_one (sample_mem_block a hn) fun y hy ↦ ?_
  have hle := hy.1
  change start n + rampThreshold a n + 1 ≤ y at hle
  rw [dist_comm, Real.dist_eq, abs_of_nonneg]
  · change 1 ≤ y - (start n + rampThreshold a n)
    linarith
  · change 0 ≤ y - (start n + rampThreshold a n)
    linarith

/-- Each earlier coordinate at the sample is eventually zero. -/
theorem eventually_ramp_rampSample_before {a b : OmegaOne} (hba : b < a) :
    ∀ᶠ n in atTop, ramp b (rampSample a n) = 0 := by
  filter_upwards [rampThreshold_add_le a 1, rampThreshold_separated hba] with n hn hba'
  apply ramp_eq_zero_of_mem
  refine mem_iUnion.2 ⟨n, ?_⟩
  change start n + rampThreshold b n + 1 ≤ start n + rampThreshold a n ∧
    start n + rampThreshold a n ≤ start (n + 1) - (rampThreshold b n + 1)
  have ha : (rampThreshold a n : ℝ) + 1 ≤ n := by exact_mod_cast hn
  have hab : (rampThreshold b n : ℝ) + 2 ≤ rampThreshold a n := by exact_mod_cast hba'
  rw [start_succ]
  exact ⟨by linarith, by linarith⟩

/-- Each later coordinate at the sample is eventually one. -/
theorem eventually_ramp_rampSample_after {a b : OmegaOne} (hab : a < b) :
    ∀ᶠ n in atTop, ramp b (rampSample a n) = 1 := by
  filter_upwards [eventually_ramp_rampSample_self a, (tendsto_rampSample_atTop a).eventually
    (eventually_ramp_eq_zero_or_eq_one hab)] with n hself h
  exact h.resolve_left (by rw [hself]; exact one_ne_zero)

end TopologyByExample.RayCompactification
