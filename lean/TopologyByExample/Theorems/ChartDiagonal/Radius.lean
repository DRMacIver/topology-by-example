/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Convex.PartitionOfUnity
public import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.EMetricSpace.Paracompact
import Mathlib.Tactic.Linarith

/-!
# Bounds on shrinking annuli

We choose continuous slopes depending on distance from a deleted point.
Each annulus has its own lower bound and the collection of constraints
is locally finite off that point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

/-- The radii used in both the exhaustion and the estimates. -/
def radius (n : ℕ) : ℝ := 1 / (n + 1)

theorem radius_pos (n : ℕ) : 0 < radius n := by
  exact one_div_pos.mpr (add_pos_of_nonneg_of_pos (Nat.cast_nonneg n) zero_lt_one)

theorem radius_anti : Antitone radius :=
  fun _ _ h ↦ one_div_le_one_div_of_le
    (add_pos_of_nonneg_of_pos (Nat.cast_nonneg _) zero_lt_one)
    (add_le_add_left (Nat.cast_le.mpr h) 1)

theorem radius_zero : Tendsto radius atTop (𝓝 0) :=
  tendsto_one_div_add_atTop_nhds_zero_nat

/-- Every sufficiently small distance lies in an annulus of arbitrarily
large index. -/
theorem annulus {d : ℝ} (hd : 0 < d) {m : ℕ} (hm : d < radius m) :
    ∃ n ≥ m, radius n ≤ d ∧ d ≤ 2 * radius n := by
  have h : ∃ n, radius n ≤ d := (radius_zero.eventually (gt_mem_nhds hd)).exists.imp
    fun _ he ↦ le_of_lt he
  let n := Nat.find h
  have he : radius n ≤ d := Nat.find_spec h
  have hl : m < n := lt_of_not_ge fun hnm ↦ (he.trans_lt hm).not_ge (radius_anti hnm)
  refine ⟨n, hl.le, he, ?_⟩
  obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero (ne_of_gt (Nat.zero_le m |>.trans_lt hl))
  have hk' := Nat.find_min h (m := k) (show k < n by rw [hk]; exact Nat.lt_succ_self _)
  apply (lt_of_not_ge hk').le.trans
  rw [hk, radius, radius, Nat.cast_succ, ← mul_div_assoc]
  exact (div_le_div_iff₀ (by positivity) (by positivity)).mpr (by
    linarith [Nat.cast_nonneg (α := ℝ) k])

/-- A continuous majorant satisfying the nth requirement up to twice
the nth radius. -/
theorem majorant (C : ℕ → ℝ) :
    ∃ f : C(Ioi (0 : ℝ), ℝ), ∀ d n, d.val ≤ 2 * radius n → C n ≤ f d := by
  let T (d : Ioi (0 : ℝ)) := ⋂ n, ⋂ (_ : d.val ≤ 2 * radius n), Ici (C n)
  have hT (d) : Convex ℝ (T d) := convex_iInter fun _ ↦ convex_iInter fun _ ↦ convex_Ici _
  have h (d : Ioi (0 : ℝ)) : ∃ c, ∀ᶠ e in 𝓝 d, c ∈ T e := by
    have ht : Tendsto (fun n ↦ 2 * radius n) atTop (𝓝 0) := by
      simpa only [mul_zero] using radius_zero.const_mul 2
    obtain ⟨N, hN⟩ := (ht.eventually (gt_mem_nhds d.property)).exists
    obtain ⟨c, hc⟩ := ((finite_Iic N).image C).bddAbove
    refine ⟨c, ?_⟩
    filter_upwards [continuous_subtypeVal.continuousAt.preimage_mem_nhds
      (lt_mem_nhds hN)] with e he
    change 2 * radius N < e.val at he
    refine mem_iInter.mpr fun n ↦ mem_iInter.mpr fun hn ↦ hc (mem_image_of_mem C ?_)
    exact le_of_not_gt fun hlt ↦ he.not_ge
      (hn.trans (mul_le_mul_of_nonneg_left (radius_anti hlt.le) zero_le_two))
  obtain ⟨f, hf⟩ := exists_continuous_forall_mem_convex_of_local_const hT h
  exact ⟨f, fun d n hn ↦ mem_iInter.mp (mem_iInter.mp (hf d) n) hn⟩

end TopologyByExample.ChartDiagonal
