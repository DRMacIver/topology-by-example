/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.MandelbrotReal
public import Mathlib.Dynamics.PeriodicPts.Defs
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Topology.Order.IntermediateValue

/-!
# A real critical orbit of every period

Choose a negative real parameter so that the second iterate of zero lies
on a prescribed finite chain obtained by iterating the nonnegative inverse
branch from zero. An intermediate value argument gives the meeting. The
resulting centres of increasing period approach minus two at least
exponentially fast.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample

namespace RealCentre

/-- Following the nonnegative inverse branch of the real quadratic starting at zero. -/
noncomputable def back (a : ℝ) : ℕ → ℝ
  | 0 => 0
  | n + 1 => Real.sqrt (a + back a n)

/-- Finite backward chains vary continuously with the parameter. -/
theorem continuous_back (n : ℕ) : Continuous (fun a ↦ back a n) := by
  induction n with
  | zero => exact continuous_const
  | succ n ih => exact (continuous_id.add ih).sqrt

/-- The chain lies on the nonnegative half-line. -/
theorem back_nonneg (a : ℝ) (n : ℕ) : 0 ≤ back a n := by
  cases n with
  | zero => exact le_rfl
  | succ => exact Real.sqrt_nonneg _

variable {a : ℝ}

/-- Only the starting point of the chain is zero when the parameter is positive. -/
theorem back_pos (ha : 0 < a) {n : ℕ} (hn : 0 < n) : 0 < back a n := by
  obtain ⟨n, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
  exact Real.sqrt_pos.mpr (add_pos_of_pos_of_nonneg ha (back_nonneg _ _))

/-- The inverse branch never reaches two, even at the endpoint. -/
theorem back_lt_two (ha : a ≤ 2) (n : ℕ) : back a n < 2 := by
  induction n with
  | zero => exact zero_lt_two
  | succ n ih =>
    rw [back, Real.sqrt_lt' (by norm_num : (0 : ℝ) < 2)]
    linarith

/-- Pulling back once at least halves the signed distance below the parameter. -/
theorem back_gap (ha : a ∈ Icc 1 2) (n : ℕ) :
    (2 : ℝ) ^ n * (a - back a n) ≤ a := by
  induction n with
  | zero => simp [back]
  | succ n ih =>
    have hs : back a (n + 1) ^ 2 = a + back a n := by
      rw [back, Real.sq_sqrt (add_nonneg (zero_le_one.trans ha.1) (back_nonneg _ _))]
    rw [pow_succ, mul_assoc]
    apply le_trans _ ih
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    nlinarith [back_nonneg a (n + 1), back_lt_two ha.2 (n + 1)]

/-- The second critical iterate meets the chosen inverse branch for
some negative real parameter between minus two and minus one. -/
theorem exists_meeting (k : ℕ) : ∃ a ∈ Icc (1 : ℝ) 2, a ^ 2 - a = back a k := by
  let g := fun a : ℝ ↦ a ^ 2 - a - back a k
  have hg : Continuous g := ((continuous_id.pow 2).sub continuous_id).sub (continuous_back k)
  have h : (0 : ℝ) ∈ Icc (g 1) (g 2) := by
    constructor <;> unfold g
    · linarith [back_nonneg 1 k]
    · linarith [back_lt_two (le_refl 2) k]
  obtain ⟨a, ha, he⟩ := intermediate_value_Icc one_le_two hg.continuousOn h
  exact ⟨a, ha, sub_eq_zero.mp he⟩

/-- After the meeting, forward iteration traverses the chain in reverse. -/
theorem iterate_eq_back (ha : 0 < a) {k : ℕ} (hk : a ^ 2 - a = back a k)
    {j : ℕ} (hj : j ≤ k) :
    (fun t : ℝ ↦ t ^ 2 + -a)^[j + 2] 0 = back a (k - j) := by
  induction j with
  | zero => simpa [iterate_succ_apply', sub_eq_add_neg] using hk
  | succ j ih =>
    rw [Nat.succ_add, iterate_succ_apply', ih (by omega), show k - j = k - j.succ + 1 by omega]
    rw [back, Real.sq_sqrt (add_nonneg ha.le (back_nonneg _ _))]
    ring

/-- The chain gives the exact critical period, since every earlier point
of the chain and the first iterate are nonzero. -/
theorem minimalPeriod (ha : 0 < a) {k : ℕ} (hk : a ^ 2 - a = back a k) :
    Function.minimalPeriod (quadraticMap ((-a : ℝ) : ℂ)) 0 = k + 2 := by
  let f := quadraticMap ((-a : ℝ) : ℂ)
  have he (j : ℕ) (hj : j ≤ k) : f^[j + 2] 0 = (back a (k - j) : ℂ) := by
    simpa only [Complex.ofReal_zero, iterate_eq_back ha hk hj] using
      iterate_quadraticMap_ofReal (-a) 0 (j + 2)
  have hper : IsPeriodicPt f (k + 2) 0 := by
    change f^[k + 2] 0 = 0
    simpa only [Nat.sub_self, back, Complex.ofReal_zero] using he k le_rfl
  have hp : 0 < k + 2 := by omega
  apply le_antisymm (hper.minimalPeriod_le hp)
  by_contra! h
  let n := Function.minimalPeriod f 0
  have hn : 0 < n := hper.minimalPeriod_pos hp
  have hn' : n < k + 2 := h
  have hz : f^[n] 0 = 0 := isPeriodicPt_minimalPeriod f 0
  by_cases h₁ : n = 1
  · rw [h₁, iterate_one] at hz
    exact ha.ne' (by simpa [f, quadraticMap, MLC.f] using hz)
  obtain ⟨j, hj⟩ : ∃ j, n = j + 2 := ⟨n - 2, by omega⟩
  rw [hj, he j (by omega), Complex.ofReal_eq_zero] at hz
  exact (back_pos ha (show 0 < k - j by omega)).ne' hz

end RealCentre

/-- Every integer at least two occurs as an exact critical period. One can take
a real parameter within an explicit exponentially small distance of minus two. -/
theorem exists_real_quadratic_centre (k : ℕ) :
    ∃ c ∈ Ioc (-2 : ℝ) (-1), minimalPeriod (quadraticMap c) 0 = k + 2 ∧
      c + 2 ≤ (1 / 2 : ℝ) ^ k := by
  obtain ⟨a, ha, he⟩ := RealCentre.exists_meeting k
  have ha₀ := zero_lt_one.trans_le ha.1
  have ha₂ : a < 2 := by
    apply lt_of_le_of_ne ha.2
    rintro rfl
    linarith [RealCentre.back_lt_two (le_refl 2) k]
  refine ⟨-a, ⟨neg_lt_neg ha₂, neg_le_neg ha.1⟩, RealCentre.minimalPeriod ha₀ he, ?_⟩
  have hg := RealCentre.back_gap ha k
  rw [← he] at hg
  rw [div_pow, one_pow, le_div_iff₀ (by positivity)]
  apply le_of_mul_le_mul_left _ ha₀
  linarith

end TopologyByExample
