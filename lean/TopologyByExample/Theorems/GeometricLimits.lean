/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Tactic.Positivity

/-!
# Uniform limits from estimates on geometric intervals

Given a family of curves, estimate the distance to the upper endpoint
on each of the intervals `[R / d ^ (n + 1), R / d ^ n]`. A summable geometric
bound independent of the curve gives uniform convergence at zero. The
bounds are stated on one fixed interval after rescaling.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Metric

namespace TopologyByExample

/-- Every sufficiently small positive number is a rescaling of a point in
a fixed interval by a sufficiently high power of the dilation. -/
theorem exists_rescaling_of_le_div_pow {R d t : ℝ} {N : ℕ} (hd : 1 < d) (ht : 0 < t)
    (h : t ≤ R / d ^ N) :
    ∃ n ≥ N, ∃ s ∈ Icc (R / d) R, s / d ^ n = t := by
  have hd₀ := zero_lt_one.trans hd
  have hN : d ^ N ≤ R / t := by
    rw [le_div_iff₀ ht, mul_comm]
    exact (le_div_iff₀ (by positivity)).mp h
  obtain ⟨n, hn, hn'⟩ := exists_nat_pow_near ((one_le_pow₀ hd.le).trans hN) hd
  refine ⟨n, Nat.le_of_lt_succ (lt_of_not_ge fun hm ↦
    (not_le.mpr (hN.trans_lt hn')) (pow_le_pow_right₀ hd.le hm)), t * d ^ n, ⟨?_, ?_⟩,
    mul_div_cancel_right₀ _ (by positivity)⟩
  · rw [div_le_iff₀ hd₀]
    rw [div_lt_iff₀ ht, pow_succ, mul_comm _ t, ← mul_assoc] at hn'
    exact hn'.le
  · rw [mul_comm]
    exact (le_div_iff₀ ht).mp hn

/-- Uniform geometric control on rescaled copies of a single interval
gives a limit at zero, uniformly in the parameter. -/
theorem exists_tendstoUniformlyOn_of_geometric_intervals {X Y : Type*}
    [PseudoMetricSpace Y] [CompleteSpace Y] (F : ℝ → X → Y) {S : Set X}
    {R d C q : ℝ} (hR : 0 < R) (hd : 1 < d) (hq : q ∈ Ico 0 1)
    (hdist : ∀ n : ℕ, ∀ t ∈ Icc (R / d) R, ∀ x ∈ S,
      dist (F (R / d ^ n) x) (F (t / d ^ n) x) ≤ C * q ^ n) :
    ∃ g : X → Y, TendstoUniformlyOn F g (𝓝[>] 0) S := by
  have hd₀ := zero_lt_one.trans hd
  let f (x : X) (n : ℕ) := F (R / d ^ n) x
  have hstep (x) (hx : x ∈ S) (n : ℕ) : dist (f x n) (f x (n + 1)) ≤ C * q ^ n := by
    have h := hdist n (R / d) ⟨le_rfl, div_le_self hR.le hd.le⟩ x hx
    simpa only [f, pow_succ', div_div] using h
  let g (x : X) :=
    letI : Nonempty Y := ⟨f x 0⟩
    limUnder atTop (f x)
  have hg (x) (hx : x ∈ S) : Tendsto (f x) atTop (𝓝 (g x)) := by
    let : Nonempty Y := ⟨f x 0⟩
    exact tendsto_nhds_limUnder
      (cauchySeq_tendsto_of_complete (cauchySeq_of_le_geometric q C hq.2 (hstep x hx)))
  refine ⟨g, Metric.tendstoUniformlyOn_iff.mpr fun ε hε ↦ ?_⟩
  have hq' : Tendsto (fun n : ℕ ↦ C * q ^ n) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one hq.1 hq.2).const_mul C
  have hl : Tendsto (fun n : ℕ ↦ C * q ^ n / (1 - q) + C * q ^ n) atTop (𝓝 0) := by
    simpa using (hq'.div_const (1 - q)).add hq'
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hl.eventually (gt_mem_nhds hε))
  filter_upwards [Ioc_mem_nhdsGT (show 0 < R / d ^ N by positivity)] with t ht
  obtain ⟨n, hn, s, hs, rfl⟩ := exists_rescaling_of_le_div_pow hd ht.1 ht.2
  intro x hx
  refine (dist_triangle _ (f x n) _).trans_lt (lt_of_le_of_lt ?_ (hN n hn))
  rw [dist_comm (g x)]
  exact add_le_add (dist_le_of_le_geometric_of_tendsto q C hq.2 (hstep x hx) (hg x hx) n)
    (hdist n s hs x hx)

end TopologyByExample
