/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Group.FunctionSeries
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Data.Rat.Denumerable
public import Mathlib.Topology.MetricSpace.Polish

/-!
# A uniformly convergent series of rational oscillations

The function studied here is the sum of positive summable multiples of
`sin (1 / (x - q))`, with each rational `q` appearing once. The inverse of
zero is zero, so the selected value of each oscillation at its pole is zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OscillatoryGraph

/-- A fixed enumeration without repetition of the rational numbers. -/
def rational (n : ℕ) : ℝ := ((Denumerable.eqv ℚ).symm n : ℚ)

/-- The weights of the oscillatory summands. -/
def weight (n : ℕ) : ℝ := (1 / 2 : ℝ) ^ n / 2

/-- The oscillatory summand with pole at the `n`th rational. -/
def term (n : ℕ) (x : ℝ) : ℝ := weight n * Real.sin (x - rational n)⁻¹

/-- The uniformly convergent sum of the rational oscillations. -/
def oscillation (x : ℝ) : ℝ := ∑' n, term n x

/-- The enumeration of the rational poles is injective. -/
theorem rational_injective : Function.Injective rational := by
  intro m n h
  exact (Denumerable.eqv ℚ).symm.injective (Rat.cast_injective h)

/-- Every rational number occurs among the poles. -/
theorem rational_surjective (q : ℚ) : ∃ n, rational n = q := by
  refine ⟨Denumerable.eqv ℚ q, ?_⟩
  simp [rational]

/-- All weights are strictly positive. -/
theorem weight_pos (n : ℕ) : 0 < weight n := by
  unfold weight
  positivity

/-- The weights are summable. -/
theorem summable_weight : Summable weight := by
  exact (summable_geometric_of_abs_lt_one (r := (1 / 2 : ℝ)) (by norm_num)).div_const 2

/-- The absolute value of a summand is bounded by its weight, uniformly in the argument. -/
theorem norm_term_le (n : ℕ) (x : ℝ) : ‖term n x‖ ≤ weight n := by
  rw [term, norm_mul, Real.norm_eq_abs, abs_of_pos (weight_pos n)]
  exact (mul_le_mul_of_nonneg_left (Real.abs_sin_le_one _) (weight_pos n).le).trans_eq
    (mul_one _)

/-- The oscillatory series converges absolutely at every real number. -/
theorem summable_term (x : ℝ) : Summable (fun n ↦ term n x) :=
  summable_weight.of_norm_bounded fun n ↦ norm_term_le n x

/-- Each individual summand is continuous away from its pole. -/
theorem continuousAt_term {n : ℕ} {x : ℝ} (hx : x ≠ rational n) :
    ContinuousAt (term n) x := by
  exact continuousAt_const.mul (Real.continuous_sin.continuousAt.comp
    ((continuousAt_id.sub continuousAt_const).inv₀ (sub_ne_zero.mpr hx)))

/-- The series is continuous at every point that is not a rational pole. -/
theorem continuousAt_oscillation {x : ℝ} (hx : ∀ n, x ≠ rational n) :
    ContinuousAt oscillation x := by
  have hu := tendstoUniformly_tsum summable_weight norm_term_le
  apply hu.tendsto_of_eventually_tendsto
    (L := fun s : Finset ℕ ↦ ∑ n ∈ s, term n x)
  · filter_upwards with s
    have ht : ∀ n, ContinuousAt (term n) x := fun n ↦ continuousAt_term (hx n)
    have hc : ContinuousAt (fun y ↦ ∑ n ∈ s, term n y) x := by fun_prop
    exact hc
  · exact (summable_term x).hasSum

/-- The series with one oscillatory summand omitted. -/
def remainder (n : ℕ) (x : ℝ) : ℝ := ∑' k, if k = n then 0 else term k x

/-- Splitting off one summand gives the continuous remainder at its pole. -/
theorem oscillation_eq_term_add_remainder (n : ℕ) (x : ℝ) :
    oscillation x = term n x + remainder n x := by
  exact (summable_term x).tsum_eq_add_tsum_ite n

/-- The remainder is continuous at the omitted pole. -/
theorem continuousAt_remainder (n : ℕ) : ContinuousAt (remainder n) (rational n) := by
  have hb (k : ℕ) (x : ℝ) : ‖if k = n then 0 else term k x‖ ≤ weight k := by
    split_ifs
    · simpa using (weight_pos k).le
    · exact norm_term_le k x
  have hu := tendstoUniformly_tsum summable_weight hb
  apply hu.tendsto_of_eventually_tendsto
    (L := fun s : Finset ℕ ↦ ∑ k ∈ s, if k = n then 0 else term k (rational n))
  · filter_upwards with s
    have ht (k : ℕ) : ContinuousAt (fun x ↦ if k = n then 0 else term k x)
        (rational n) := by
      by_cases hk : k = n
      · simp only [hk, ↓reduceIte]
        exact continuousAt_const
      · simp only [hk, ↓reduceIte]
        exact continuousAt_term (fun h ↦ hk (rational_injective h.symm))
    have hc : ContinuousAt (fun x ↦ ∑ k ∈ s, if k = n then 0 else term k x)
        (rational n) := by fun_prop
    exact hc
  · exact (summable_weight.of_norm_bounded (fun k ↦ hb k (rational n))).hasSum

/-- The value at a pole is the value of the continuous remainder there. -/
theorem oscillation_at_pole (n : ℕ) : oscillation (rational n) = remainder n (rational n) := by
  rw [oscillation_eq_term_add_remainder n]
  simp [term]

end TopologyByExample.OscillatoryGraph
