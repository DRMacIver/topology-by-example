/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3308.RowsNotGDeltaSigma
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Analysis.Normed.Group.FunctionSeries
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Coding matrices with finite rows into a characterized subgroup of the circle

Put `t k = k (k + 3)` and `u k = 2 ^ t k`, so that `u 0 = 1`, `u` is strictly increasing and
`u k ∣ u (k + 1)`. A `0`–`1` matrix `x : ℕ → Bool` (entry `x k` in row `(Nat.unpair k).1`) is
sent to the real number `code x = ∑ k, [x k] 2 ^ (-(t k + i k + 2))`, where `i k` is the row of
`k`, and then to the point `toCircle x = exp (2 π i · code x)` of the circle. The map is
continuous.

For each `k`, the number `u k · code x` is an integer plus `frac x k`, where
`frac x k = [x k] 2 ^ (-(i k + 2)) + ε` with `0 ≤ ε ≤ 2 ^ (-(k + 3))`. Hence
`toCircle x ^ u k = exp (2 π i · frac x k)` with `frac x k ∈ [0, 3/8]`, and this tends to `1`
exactly when every row of `x` is finite: `toCircle` pulls the characterized subgroup
`{z | z ^ u k → 1}` back to the set of matrices with finite rows.

The argument (coding the set of `0`–`1` matrices with finite rows into the circle, plus a
Baire-category proof that this set is not `G_{δσ}`) was proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not
claimed as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Real

namespace TopologyByExample.FiniteRowsCoding

/-- The exponent `t k = k (k + 3)`. -/
def texp (k : ℕ) : ℕ := k * (k + 3)

/-- The arithmetic sequence `u k = 2 ^ (k (k + 3))`. -/
def useq (k : ℕ) : ℕ := 2 ^ texp k

/-- The exponent `t k = k (k + 3)` is strictly increasing. -/
theorem texp_strictMono : StrictMono texp := fun a b h => by
  unfold texp
  exact Nat.mul_lt_mul'' h (by omega)

/-- The sequence `u` is strictly increasing. -/
theorem useq_strictMono : StrictMono useq := fun _ _ h =>
  Nat.pow_lt_pow_right (by norm_num) (texp_strictMono h)

/-- Every term of `u` is positive. -/
theorem useq_pos (k : ℕ) : 0 < useq k := by
  unfold useq
  positivity

/-- Each term of `u` divides the next. -/
theorem useq_dvd_succ (k : ℕ) : useq k ∣ useq (k + 1) :=
  pow_dvd_pow 2 (texp_strictMono (Nat.lt_succ_self k)).le

/-- The `k`-th term of `code x`. -/
noncomputable def coef (x : ℕ → Bool) (m : ℕ) : ℝ :=
  if x m then (2⁻¹ : ℝ) ^ (texp m + (Nat.unpair m).1 + 2) else 0

/-- The real number coding the matrix `x`. -/
noncomputable def code (x : ℕ → Bool) : ℝ := ∑' m, coef x m

/-- The point of the circle coding the matrix `x`. -/
noncomputable def toCircle (x : ℕ → Bool) : Circle := Circle.exp (2 * π * code x)

/-- The error term: the part of `u k · code x` coming from the entries after `k`. -/
noncomputable def tailErr (x : ℕ → Bool) (k : ℕ) : ℝ :=
  ∑' j, (2 : ℝ) ^ texp k * coef x (j + (k + 1))

/-- The fractional part of `u k · code x`. -/
noncomputable def frac (x : ℕ → Bool) (k : ℕ) : ℝ :=
  (if x k then (2⁻¹ : ℝ) ^ ((Nat.unpair k).1 + 2) else 0) + tailErr x k

/-- `2 ^ a · 2⁻¹ ^ (a + b) = 2⁻¹ ^ b`. -/
lemma two_pow_mul_inv_pow (a b : ℕ) : (2 : ℝ) ^ a * 2⁻¹ ^ (a + b) = 2⁻¹ ^ b := by
  rw [pow_add, ← mul_assoc, ← mul_pow, mul_inv_cancel₀ two_ne_zero, one_pow, one_mul]

/-- The terms of `code x` are nonnegative. -/
lemma coef_nonneg (x : ℕ → Bool) (m : ℕ) : 0 ≤ coef x m := by
  unfold coef
  split_ifs <;> positivity

/-- The `m`-th term of `code x` is at most `2⁻¹ ^ m`. -/
lemma coef_le (x : ℕ → Bool) (m : ℕ) : coef x m ≤ 2⁻¹ ^ m := by
  have : m ≤ texp m := by
    unfold texp
    nlinarith
  unfold coef
  split_ifs
  · exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
  · positivity

/-- The series defining `code x` is summable. -/
lemma summable_coef (x : ℕ → Bool) : Summable (coef x) :=
  Summable.of_nonneg_of_le (coef_nonneg x) (coef_le x)
    (summable_geometric_of_lt_one (by norm_num) (by norm_num))

/-- The coding map into `ℝ` is continuous. -/
theorem continuous_code : Continuous code := by
  refine continuous_tsum (u := fun m => (2⁻¹ : ℝ) ^ m) (fun m => ?_)
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)) (fun m x => ?_)
  · exact (continuous_of_discreteTopology (f := fun b : Bool =>
      if b then (2⁻¹ : ℝ) ^ (texp m + (Nat.unpair m).1 + 2) else 0)).comp (continuous_apply m)
  · rw [Real.norm_of_nonneg (coef_nonneg x m)]
    exact coef_le x m

/-- The coding map into the circle is continuous. -/
theorem continuous_toCircle : Continuous toCircle :=
  (map_continuous Circle.exp).comp (continuous_const.mul continuous_code)

/-- Bound on the terms of the error `tailErr x k`. -/
lemma tail_term_le (x : ℕ → Bool) (k j : ℕ) :
    (2 : ℝ) ^ texp k * coef x (j + (k + 1)) ≤ 2⁻¹ ^ (k + 4) * 2⁻¹ ^ j := by
  unfold coef
  split_ifs
  · have hle : texp k + (k + 4 + j) ≤ texp (j + (k + 1)) + (Nat.unpair (j + (k + 1))).1 + 2 := by
      unfold texp
      nlinarith
    obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le hle
    rw [hd, add_assoc, two_pow_mul_inv_pow, ← pow_add]
    exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
  · rw [mul_zero]
    positivity

/-- The error term is nonnegative. -/
lemma tailErr_nonneg (x : ℕ → Bool) (k : ℕ) : 0 ≤ tailErr x k :=
  tsum_nonneg fun j => mul_nonneg (by positivity) (coef_nonneg x _)

/-- The error term is at most `2⁻¹ ^ (k + 3)`. -/
lemma tailErr_le (x : ℕ → Bool) (k : ℕ) : tailErr x k ≤ 2⁻¹ ^ (k + 3) := by
  have hs : Summable fun j : ℕ => (2⁻¹ : ℝ) ^ (k + 4) * 2⁻¹ ^ j :=
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
  calc tailErr x k ≤ ∑' j : ℕ, (2⁻¹ : ℝ) ^ (k + 4) * 2⁻¹ ^ j :=
        Summable.tsum_le_tsum (tail_term_le x k)
          (hs.of_nonneg_of_le (fun j => mul_nonneg (by positivity) (coef_nonneg x _))
            (tail_term_le x k)) hs
    _ = 2⁻¹ ^ (k + 3) := by
        rw [tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num), pow_succ]
        norm_num
        ring

/-- The fractional part `frac x k` is nonnegative. -/
lemma frac_nonneg (x : ℕ → Bool) (k : ℕ) : 0 ≤ frac x k := by
  unfold frac
  have := tailErr_nonneg x k
  split_ifs <;> positivity

/-- Upper bound on `frac x k` by its main term plus `2⁻¹ ^ (k + 3)`. -/
lemma frac_le (x : ℕ → Bool) (k : ℕ) :
    frac x k ≤ (if x k then (2⁻¹ : ℝ) ^ ((Nat.unpair k).1 + 2) else 0) + 2⁻¹ ^ (k + 3) :=
  add_le_add_right (tailErr_le x k) _

/-- The fractional part `frac x k` is at most `3 / 8`. -/
lemma frac_le_three_eighths (x : ℕ → Bool) (k : ℕ) : frac x k ≤ 3 / 8 := by
  refine (frac_le x k).trans ?_
  have h1 : (2⁻¹ : ℝ) ^ (k + 3) ≤ 2⁻¹ ^ 3 :=
    pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
  have h2 : (2⁻¹ : ℝ) ^ ((Nat.unpair k).1 + 2) ≤ 2⁻¹ ^ 2 :=
    pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
  split_ifs <;> norm_num at h1 h2 ⊢ <;> linarith

/-- If `x k = true`, then `frac x k ≥ 2⁻¹ ^ (i + 2)` where `i` is the row of `k`. -/
lemma le_frac (x : ℕ → Bool) (k : ℕ) (hk : x k = true) :
    (2⁻¹ : ℝ) ^ ((Nat.unpair k).1 + 2) ≤ frac x k := by
  unfold frac
  simp only [hk, ↓reduceIte, le_add_iff_nonneg_right]
  exact tailErr_nonneg x k

/-- `u k · code x` is a natural number plus `frac x k`. -/
theorem exists_useq_mul_code (x : ℕ → Bool) (k : ℕ) :
    ∃ N : ℕ, (useq k : ℝ) * code x = N + frac x k := by
  have hhead : ∀ m ∈ Finset.range k, ∃ N : ℕ, (2 : ℝ) ^ texp k * coef x m = N := by
    intro m hm
    rw [Finset.mem_range] at hm
    unfold coef
    split_ifs
    · have hle : texp m + (Nat.unpair m).1 + 2 ≤ texp k := by
        have h1 : texp (m + 1) ≤ texp k := texp_strictMono.monotone hm
        have h2 := Nat.unpair_left_le m
        unfold texp at h1 ⊢
        nlinarith
      obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le hle
      refine ⟨2 ^ d, ?_⟩
      rw [hd, pow_add, mul_assoc, mul_comm, mul_assoc, ← mul_pow, inv_mul_cancel₀ two_ne_zero,
        one_pow, mul_one]
      push_cast
      ring
    · exact ⟨0, by simp⟩
  choose! Nf hNf using hhead
  refine ⟨∑ m ∈ Finset.range k, Nf m, ?_⟩
  have hsplit := (summable_coef x).sum_add_tsum_nat_add (k + 1)
  rw [Finset.sum_range_succ] at hsplit
  rw [useq, code, ← hsplit, Nat.cast_pow, Nat.cast_ofNat, mul_add, mul_add, Finset.mul_sum,
    Finset.sum_congr rfl hNf, frac, tailErr, tsum_mul_left]
  push_cast
  have hk : (2 : ℝ) ^ texp k * coef x k =
      if x k then (2⁻¹ : ℝ) ^ ((Nat.unpair k).1 + 2) else 0 := by
    unfold coef
    split_ifs
    · rw [add_assoc, two_pow_mul_inv_pow]
    · rw [mul_zero]
  rw [hk]
  ring

/-- `toCircle x ^ u k = exp (2 π i · frac x k)`. -/
theorem toCircle_pow_useq (x : ℕ → Bool) (k : ℕ) :
    toCircle x ^ useq k = Circle.exp (2 * π * frac x k) := by
  obtain ⟨N, hN⟩ := exists_useq_mul_code x k
  rw [toCircle, ← Circle.exp_natCast_mul]
  have : (useq k : ℝ) * (2 * π * code x) = ((N : ℤ) : ℝ) * (2 * π) + 2 * π * frac x k := by
    push_cast
    linear_combination (2 * π) * hN
  rw [this, Circle.exp_add, Circle.exp_int_mul_two_pi, one_mul]

/-- If every row of `x` is finite, then `frac x k → 0`. -/
lemma tendsto_frac (x : ℕ → Bool) (hx : x ∈ finiteRows) :
    Tendsto (frac x) atTop (𝓝 0) := by
  have hg : Tendsto (fun k => if x k then (2⁻¹ : ℝ) ^ ((Nat.unpair k).1 + 2) else 0) atTop
      (𝓝 0) := by
    refine tendsto_order.2 ⟨fun a ha => Eventually.of_forall fun k => ?_, fun ε hε => ?_⟩
    · exact lt_of_lt_of_le ha (by split_ifs <;> positivity)
    obtain ⟨I, hI⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (2⁻¹ : ℝ) < 1)
    have hF : {k | x k = true ∧ (Nat.unpair k).1 < I}.Finite := by
      refine ((finite_lt_nat I).biUnion fun i _ => hx i).subset ?_
      rintro k ⟨hk, hkI⟩
      exact mem_biUnion hkI ⟨rfl, hk⟩
    filter_upwards [Nat.cofinite_eq_atTop ▸ hF.eventually_cofinite_notMem] with k hk
    split_ifs with hxk
    · have hle : I ≤ (Nat.unpair k).1 + 2 := by
        by_contra h
        exact hk ⟨hxk, by omega⟩
      exact lt_of_le_of_lt (pow_le_pow_of_le_one (by norm_num) (by norm_num) hle) hI
    · exact hε
  have hh : Tendsto (fun k : ℕ => (2⁻¹ : ℝ) ^ (k + 3)) atTop (𝓝 0) :=
    (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)).comp
      (tendsto_add_atTop_nat 3)
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds (by simpa using hg.add hh)
    (frac_nonneg x) (frac_le x)

/-- **Lemma B.** The point `toCircle x` lies in the characterized subgroup of `u` exactly when
every row of `x` is finite. -/
theorem tendsto_toCircle_pow_iff (x : ℕ → Bool) :
    Tendsto (fun k => toCircle x ^ useq k) atTop (𝓝 1) ↔ x ∈ finiteRows := by
  simp_rw [toCircle_pow_useq]
  constructor
  · intro h i
    by_contra hi
    have hre : Tendsto (fun k => Real.cos (2 * π * frac x k)) atTop (𝓝 1) := by
      have hcont : Continuous fun z : Circle => (z : ℂ).re :=
        Complex.continuous_re.comp continuous_subtypeVal
      have := (hcont.tendsto 1).comp h
      simp only [Function.comp_def, Circle.coe_exp, Complex.exp_ofReal_mul_I_re, Circle.coe_one,
        Complex.one_re] at this
      exact this
    set c : ℝ := (2⁻¹ : ℝ) ^ (i + 2)
    have hc0 : 0 < c := by positivity
    have hc : c ≤ 1 / 4 := by
      have : c ≤ 2⁻¹ ^ 2 := pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
      norm_num at this
      exact this
    have hcos : Real.cos (2 * π * c) < 1 := by
      have := Real.cos_lt_cos_of_nonneg_of_le_pi le_rfl (by nlinarith [Real.pi_pos])
        (by positivity : (0 : ℝ) < 2 * π * c)
      rwa [Real.cos_zero] at this
    have hfreq : ∃ᶠ k in atTop, (Nat.unpair k).1 = i ∧ x k = true :=
      Nat.frequently_atTop_iff_infinite.2 hi
    obtain ⟨k, ⟨hki, hxk⟩, hk⟩ :=
      (hfreq.and_eventually (hre.eventually (lt_mem_nhds hcos))).exists
    have hle : c ≤ frac x k := by
      have := le_frac x k hxk
      rwa [hki] at this
    have hf := frac_le_three_eighths x k
    have := Real.cos_le_cos_of_nonneg_of_le_pi (by positivity) (by nlinarith [Real.pi_pos])
      (by nlinarith [Real.pi_pos] : 2 * π * c ≤ 2 * π * frac x k)
    linarith
  · intro hx
    have h0 := (tendsto_frac x hx).const_mul (2 * π)
    rw [mul_zero] at h0
    have := ((map_continuous Circle.exp).tendsto 0).comp h0
    rwa [Circle.exp_zero] at this

end TopologyByExample.FiniteRowsCoding
