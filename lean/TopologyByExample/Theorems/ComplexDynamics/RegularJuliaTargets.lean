/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticRepellingBranches
import TopologyByExample.Theorems.ComplexDynamics.RealJuliaFixedPoints
import Mathlib.Tactic.LinearCombination

/-!
# Choosing a periodic Julia point whose negative is a regular value

A point on a repelling cycle of length at most two can be moved
holomorphically, with its negative different from the critical
value. For a fixed point the only difficulty is the endpoint
minus two, where we can choose the other fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Function Set Topology

namespace TopologyByExample

variable {c : ℂ}

/-- Outside the closed quarter disc choose a repelling fixed point
whose negative differs from the critical value at the given parameter. -/
theorem exists_regular_repelling_fixed (hc : 1 / 4 < ‖c‖) :
    ∃ U ∈ 𝓝 c, ∃ g : ℂ → ℂ, DifferentiableOn ℂ g U ∧ -g c ≠ c ∧
      ∀ b ∈ U, IsFixedPt (quadraticMap b) (g b) ∧ 1 / 2 < ‖g b‖ := by
  obtain ⟨U, hu, g, hg, he⟩ := exists_moving_repelling_fixed hc
  by_cases ht : -g c = c
  · have hc' : c ≠ 0 := norm_pos_iff.mp (by linarith)
    have hs (b) (hb : b ∈ U) : g b ^ 2 + b = g b := (he b hb).1
    have hq := hs c (mem_of_mem_nhds hu)
    rw [show g c = -c by linear_combination -ht] at hq
    have h₂ : c + 2 = 0 := (mul_eq_zero.mp (show c * (c + 2) = 0 by
      linear_combination hq)).resolve_left hc'
    have hgc : g c = 2 := by linear_combination -ht - h₂
    have hcont := ((continuousAt_const (y := (1 : ℂ))).sub
      (hg.continuousOn.continuousAt hu)).norm
    have hlarge : ∀ᶠ b in 𝓝 c, 1 / 2 < ‖1 - g b‖ :=
      hcont.eventually (lt_mem_nhds (by
        change (1 : ℝ) / 2 < ‖1 - g c‖
        rw [hgc, show (1 : ℂ) - 2 = -1 by norm_num, norm_neg, norm_one]
        norm_num))
    refine ⟨_, inter_mem hu hlarge, fun b ↦ 1 - g b,
      ((differentiableOn_const _).sub hg).mono inter_subset_left, ?_,
      fun b hb ↦ ⟨?_, hb.2⟩⟩
    · change -(1 - g c) ≠ c
      rw [hgc, show c = -2 by linear_combination h₂]
      norm_num
    · change (1 - g b) ^ 2 + b = 1 - g b
      linear_combination hs b hb.1
  · exact ⟨U, hu, g, hg, ht, he⟩

/-- Near any quadratic parameter there is a holomorphic choice of
periodic Julia point of period one or two, nonzero and with its
negative a regular value on the central fibre. -/
theorem exists_regular_periodic_julia_target (c : ℂ) :
    ∃ p : ℕ, (p = 1 ∨ p = 2) ∧ ∃ U ∈ 𝓝 c, ∃ g : ℂ → ℂ, DifferentiableOn ℂ g U ∧
      -g c ≠ c ∧ -g c ≠ g c ∧ ∀ b ∈ U,
        IsPeriodicPt (quadraticMap b) p (g b) ∧ g b ∈ juliaSet b := by
  by_cases hc : 1 / 4 < ‖c‖
  · obtain ⟨U, hu, g, hg, ht, he⟩ := exists_regular_repelling_fixed hc
    refine ⟨1, Or.inl rfl, U, hu, g, hg, ht, fun hn ↦ ?_, fun b hb ↦ ?_⟩
    · have h := (he c (mem_of_mem_nhds hu)).2
      rw [CharZero.neg_eq_self_iff.mp hn, norm_zero] at h
      linarith
    · have h := (he b hb).1.isPeriodicPt 1
      refine ⟨h, mem_juliaSet_of_repelling_periodic one_pos h ?_⟩
      rw [iterate_one, norm_deriv_quadraticMap]
      linarith [(he b hb).2]
  · have hle := norm_sub_le (c + 1) c
    rw [add_sub_cancel_left, norm_one] at hle
    obtain ⟨U, hu, g, hg, he⟩ := exists_moving_repelling_two
      (show 1 / 4 < ‖c + 1‖ by linarith)
    have hm := (he c (mem_of_mem_nhds hu)).2
    rw [norm_deriv_quadraticMap_two] at hm
    refine ⟨2, Or.inr rfl, U, hu, g, hg, fun ht ↦ ?_, fun hn ↦ ?_,
      fun b hb ↦ ⟨(he b hb).1, mem_juliaSet_of_repelling_periodic two_pos
        (he b hb).1 (he b hb).2⟩⟩
    · rw [show g c = -c by linear_combination -ht, norm_neg] at hm
      have hf : ‖quadraticMap c (-c)‖ ≤ 1 := by
        refine (norm_add_le ((-c) ^ 2) c).trans ?_
        rw [norm_pow, norm_neg]
        nlinarith [norm_nonneg c]
      exact hm.not_ge ((mul_le_mul (show 4 * ‖c‖ ≤ 1 by linarith) hf
        (norm_nonneg _) zero_le_one).trans (by norm_num))
    · rw [CharZero.neg_eq_self_iff.mp hn] at hm
      norm_num at hm

end TopologyByExample
