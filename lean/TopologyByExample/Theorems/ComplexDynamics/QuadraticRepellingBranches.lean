/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticExpansion
import TopologyByExample.Theorems.ComplexDynamics.QuadraticFixedLanding
import TopologyByExample.Theorems.ComplexDynamics.QuadraticMovingPreimages
import TopologyByExample.Theorems.ComplexDynamics.RealJuliaFixedPoints
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Tactic.LinearCombination

/-!
# Holomorphic choices of repelling quadratic points

Near any parameter, either a repelling fixed point or a repelling
point of period two can be chosen holomorphically. The two fixed
points have product c, and the two points exchanged by the map
have product c + 1. These two products cannot both have modulus
at most a quarter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Function Set Topology

namespace TopologyByExample

variable {c z : ℂ}

/-- Outside the closed quarter disc we can choose a holomorphically
moving repelling fixed point. -/
theorem exists_moving_repelling_fixed (hc : 1 / 4 < ‖c‖) :
    ∃ U ∈ 𝓝 c, ∃ g : ℂ → ℂ, DifferentiableOn ℂ g U ∧
      ∀ b ∈ U, IsFixedPt (quadraticMap b) (g b) ∧ 1 / 2 < ‖g b‖ := by
  have hn : c ≠ 0 := norm_pos_iff.mp (by linarith)
  have hq : c ≠ 1 / 4 := by
    rintro rfl
    norm_num [norm_div] at hc
  obtain ⟨V, hv, a, ha, he⟩ := exists_quadratic_fixed_targets hn hq
  have hs (b) (hb : b ∈ V) : a b ^ 2 + b = a b := (he b hb).2.1
  have heq : a c * (1 - a c) = c := by linear_combination -hs c (mem_of_mem_nhds hv)
  have hlarge : 1 / 2 < ‖a c‖ ∨ 1 / 2 < ‖1 - a c‖ := by
    by_contra! h
    rw [← heq, norm_mul] at hc
    exact hc.not_ge (by nlinarith [mul_le_mul h.1 h.2 (norm_nonneg _) (by norm_num)])
  obtain ⟨g, hg, hfix, hgc⟩ : ∃ g : ℂ → ℂ, DifferentiableOn ℂ g V ∧
      (∀ b ∈ V, IsFixedPt (quadraticMap b) (g b)) ∧ 1 / 2 < ‖g c‖ := by
    rcases hlarge with h | h
    · exact ⟨a, ha, fun b hb ↦ (he b hb).2.1, h⟩
    · refine ⟨fun b ↦ 1 - a b, (differentiableOn_const _).sub ha, fun b hb ↦ ?_, h⟩
      change (1 - a b) ^ 2 + b = 1 - a b
      linear_combination hs b hb
  have hu : ∀ᶠ b in 𝓝 c, 1 / 2 < ‖g b‖ :=
    (hg.continuousOn.continuousAt hv).norm.eventually (lt_mem_nhds hgc)
  exact ⟨_, inter_mem hv hu, g, hg.mono inter_subset_left, fun b hb ↦ ⟨hfix b hb.1, hb.2⟩⟩

/-- The roots of the second dynatomic polynomial are exchanged by
the quadratic. Their return multiplier has modulus `4 * ‖c + 1‖`. -/
theorem period_two_of_quadratic_sum (h : z ^ 2 + z + (c + 1) = 0) :
    IsPeriodicPt (quadraticMap c) 2 z ∧
      ‖deriv ((quadraticMap c)^[2]) z‖ = 4 * ‖c + 1‖ := by
  have he : quadraticMap c z = -1 - z := by
    change z ^ 2 + c = _
    linear_combination h
  constructor
  · change quadraticMap c (quadraticMap c z) = z
    rw [he]
    change (-1 - z) ^ 2 + c = _
    linear_combination h
  · have hp : z * quadraticMap c z = c + 1 := by rw [he]; linear_combination -h
    rw [norm_deriv_quadraticMap_two, mul_assoc, ← norm_mul, hp]

/-- Outside the closed quarter disc centred at minus one, a point
fixed by the second iterate can be chosen holomorphically with
repelling return multiplier. -/
theorem exists_moving_repelling_two (hc : 1 / 4 < ‖c + 1‖) :
    ∃ U ∈ 𝓝 c, ∃ g : ℂ → ℂ, DifferentiableOn ℂ g U ∧
      ∀ b ∈ U, IsPeriodicPt (quadraticMap b) 2 (g b) ∧
        1 < ‖deriv ((quadraticMap b)^[2]) (g b)‖ := by
  obtain ⟨z, hz⟩ := IsAlgClosed.exists_pow_nat_eq (-3 / 4 - c) (n := 2) two_pos
  have hn : z ≠ 0 := by
    intro h
    rw [h, zero_pow two_ne_zero] at hz
    have he : c + 1 = 1 / 4 := by linear_combination hz
    rw [he] at hc
    norm_num [norm_div] at hc
  have ha : {b : ℂ | 1 / 4 < ‖b + 1‖} ∈ 𝓝 c :=
    (isOpen_lt continuous_const (continuous_id.add continuous_const).norm).mem_nhds hc
  obtain ⟨U, hu, hs, f, hf, -, he⟩ := exists_moving_quadratic_preimage
    (p := id) (g := fun _ ↦ -3 / 4) ha differentiableOn_id (differentiableOn_const _) hn
    (show z ^ 2 + c = -3 / 4 by rw [hz, sub_add_cancel])
  refine ⟨U, hu, fun b ↦ f b - 1 / 2, hf.sub_const _, fun b hb ↦ ?_⟩
  have hsq : f b ^ 2 + b = -3 / 4 := he b hb
  have hr := period_two_of_quadratic_sum (c := b) (z := f b - 1 / 2)
    (by linear_combination hsq)
  exact ⟨hr.1, hr.2.symm ▸ (by linarith [show 1 / 4 < ‖b + 1‖ from hs hb])⟩

/-- Locally over the entire parameter plane there are two
holomorphic moving targets on the Julia set. They are opposite,
and one is a repelling point of period one or two. -/
theorem exists_repelling_julia_targets (c : ℂ) :
    ∃ p : ℕ, (p = 1 ∨ p = 2) ∧ ∃ U ∈ 𝓝 c, ∃ g : ℂ → ℂ, DifferentiableOn ℂ g U ∧
      ∀ b ∈ U, IsPeriodicPt (quadraticMap b) p (g b) ∧
        1 < ‖deriv ((quadraticMap b)^[p]) (g b)‖ ∧
        g b ∈ juliaSet b ∧ -g b ∈ juliaSet b ∧ -g b ≠ g b := by
  obtain ⟨p, hp, U, hu, g, hg, h⟩ :
      ∃ p : ℕ, (p = 1 ∨ p = 2) ∧ ∃ U ∈ 𝓝 c, ∃ g : ℂ → ℂ, DifferentiableOn ℂ g U ∧
        ∀ b ∈ U, IsPeriodicPt (quadraticMap b) p (g b) ∧
          1 < ‖deriv ((quadraticMap b)^[p]) (g b)‖ := by
    by_cases hc : 1 / 4 < ‖c‖
    · obtain ⟨U, hu, g, hg, h⟩ := exists_moving_repelling_fixed hc
      refine ⟨1, Or.inl rfl, U, hu, g, hg, fun b hb ↦ ⟨(h b hb).1.isPeriodicPt 1, ?_⟩⟩
      rw [iterate_one, norm_deriv_quadraticMap]
      linarith [(h b hb).2]
    · refine ⟨2, Or.inr rfl, exists_moving_repelling_two ?_⟩
      have hle := norm_sub_le (c + 1) c
      rw [add_sub_cancel_left, norm_one] at hle
      linarith
  refine ⟨p, hp, U, hu, g, hg, fun b hb ↦ ?_⟩
  obtain ⟨hz, he⟩ := h b hb
  have hp' : 0 < p := by rcases hp with rfl | rfl <;> decide
  have hj := mem_juliaSet_of_repelling_periodic hp' hz he
  refine ⟨hz, he, hj, ?_, ?_⟩
  · have hneg : quadraticMap b (-g b) = quadraticMap b (g b) :=
      congrArg (· + b) (neg_sq _)
    rw [← quadraticMap_mem_juliaSet_iff, hneg, quadraticMap_mem_juliaSet_iff]
    exact hj
  · intro heq
    have h0 := CharZero.neg_eq_self_iff.mp heq
    rcases hp with rfl | rfl
    · rw [iterate_one, norm_deriv_quadraticMap, h0] at he
      norm_num at he
    · rw [norm_deriv_quadraticMap_two, h0] at he
      norm_num at he

end TopologyByExample
