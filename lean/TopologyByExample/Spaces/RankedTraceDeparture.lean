/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceCoincidence
public import Mathlib.Analysis.Analytic.IsolatedZeros
public import Mathlib.Analysis.Analytic.Constructions

/-!
# Separation from the identity

An analytic function on the real line different from the
identity cannot agree with it to infinite order at a point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {f : ℝ → ℝ}

theorem lower (hf : AnalyticOnNhd ℝ f univ) (hne : f ≠ id) (x : ℝ) :
    ∃ k : ℕ, ∃ c > (0 : ℝ), ∀ᶠ t in 𝓝 x, c * |t - x| ^ k ≤ |f t - t| := by
  have hn : ¬∀ᶠ t in 𝓝 x, f t - t = 0 := by
    intro he
    apply hne
    exact hf.eq_of_eventuallyEq analyticOnNhd_id
      (he.mono fun _ h ↦ sub_eq_zero.mp h)
  obtain ⟨k, g, hg, hi, he⟩ := ((hf.sub analyticOnNhd_id) x (mem_univ x)
    |>.exists_eventuallyEq_pow_smul_ne_zero_iff).mpr hn
  have hp := abs_pos.mpr hi
  refine ⟨k, |g x| / 2, half_pos hp, ?_⟩
  filter_upwards [he, hg.continuousAt.tendsto.abs.eventually
    (lt_mem_nhds (half_lt_self hp))] with t h ht
  change f t - t = (t - x) ^ k • g t at h
  rw [h, smul_eq_mul, abs_mul, abs_pow, mul_comm]
  exact mul_le_mul_of_nonneg_left (le_of_lt ht) (by positivity)

theorem distinct (hf : AnalyticOnNhd ℝ f univ) (hne : f ≠ id) (a : Branch) :
    ∀ᶠ u in 𝓝 a, ∀ v n, First u a n → First v a n → f (code u) ≠ code v := by
  obtain ⟨k, c, hc, he⟩ := lower hf hne (code a)
  filter_upwards [code_continuous.continuousAt.tendsto.eventually he,
    late (scale_small k hc) a] with u hu hm
  intro v n hn hv h
  rw [h, abs_sub_comm (code v) (code u)] at hu
  have h' := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (half_pos (scale_pos n)).le hn.lower k)
    hc.le
  exact (hm n hn).not_ge (h'.trans (hu.trans (same_flip hn hv)))

end TopologyByExample.RankedTrace
