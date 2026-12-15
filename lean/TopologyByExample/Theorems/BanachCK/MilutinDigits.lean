/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Analysis.Normed.Group.FunctionSeries
public import Mathlib.Topology.Algebra.InfiniteSum.NatInt
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Redundant binary digits with a partition of unity (one coordinate of Miljutin's map)

This file is the one-coordinate part of the construction of Miljutin's surjection
`(ℕ → Fin 3) → (ℕ → [0, 1])` with a regular averaging operator
(`TopologyByExample.Theorems.BanachCK.MilutinAveraging`).

A point `t ∈ [0, 1]` is written as `t = ψ d = ∑ₖ dₖ 2^{-(k+2)}` with digits `dₖ ∈ {0, 1, 2}`: a
*redundant binary expansion* (so a point generally has many digit sequences). Three continuous
weights `p₀, p₁, p₂ : ℝ → [0, 1]` form a partition of unity with
`p_j(s) > 0 → 2 s - j/2 ∈ [0, 1]` for `s ∈ [0, 1]`. Along a digit sequence `d` the *state*
`sₖ(d, t) = 2^k (t - ψₖ d)` evolves by `s_{k+1} = 2 sₖ - dₖ/2`, and the *weight* of the first `m`
digits is `w_m(d, t) = ∏_{k < m} p_{dₖ}(sₖ(d, t))`.

## Main results

* `digitWeight_sum`: the weights sum to `1`.
* `digitState_mem_Icc_of_good`: if all factors of `w_m(d, t)` are positive, every state up to `m`
  lies in `[0, 1]`.
* `abs_digitValue_sub_le`: if `w_m(d, t) > 0`, `t ∈ [0, 1]` and `d'` agrees with `d` below `m`, then
  `|ψ d' - t| ≤ 2^{-m}`.
* `exists_digit_continuation`: if `w_m(d, t) > 0` there is `d'` agreeing with `d` below `m` with
  `ψ d' = t`. In particular `ψ` maps onto `[0, 1]`.
* `continuous_digitValue`: `ψ` is continuous for the product topology.

## References

The construction is an elementary write-up of the digit bookkeeping behind Miljutin's lemma; see
S. Z. Ditor, *On a lemma of Milutin concerning averaging operators in continuous function spaces*,
Trans. Amer. Math. Soc. 149 (1970), 443–452.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Finset Set Topology

namespace TopologyByExample

namespace BanachCK

namespace Milutin

noncomputable section

/-- Clamping to `[0, 1]`. -/
def clamp01 (y : ℝ) : ℝ := max 0 (min 1 y)

theorem continuous_clamp01 : Continuous clamp01 := by
  unfold clamp01; fun_prop

theorem clamp01_nonneg (y : ℝ) : 0 ≤ clamp01 y := le_max_left _ _

theorem clamp01_le_one (y : ℝ) : clamp01 y ≤ 1 :=
  max_le zero_le_one (min_le_left _ _)

theorem clamp01_pos_iff {y : ℝ} : 0 < clamp01 y ↔ 0 < y := by
  simp [clamp01]

/-- The three digit weights: a continuous partition of unity on `ℝ`. -/
def digitWeight : Fin 3 → ℝ → ℝ
  | 0 => fun s => clamp01 (3 - 8 * s)
  | 1 => fun s => clamp01 (min (8 * s - 2) (6 - 8 * s))
  | 2 => fun s => clamp01 (8 * s - 5)

theorem continuous_digitWeight (j : Fin 3) : Continuous (digitWeight j) := by
  fin_cases j <;> simp only [digitWeight] <;> exact continuous_clamp01.comp (by fun_prop)

theorem digitWeight_nonneg (j : Fin 3) (s : ℝ) : 0 ≤ digitWeight j s := by
  fin_cases j <;> exact clamp01_nonneg _

theorem digitWeight_le_one (j : Fin 3) (s : ℝ) : digitWeight j s ≤ 1 := by
  fin_cases j <;> exact clamp01_le_one _

/-- The three weights sum to `1` everywhere. -/
theorem digitWeight_sum (s : ℝ) : ∑ j, digitWeight j s = 1 := by
  simp only [Fin.sum_univ_succ, Finset.univ_eq_empty, Fin.succ_zero_eq_one, Finset.sum_empty,
    add_zero, Fin.succ_one_eq_two]
  simp only [digitWeight, clamp01, max_def, min_def]
  split_ifs <;> linarith

theorem digitWeight_zero_pos_iff {s : ℝ} : 0 < digitWeight 0 s ↔ s < 3 / 8 := by
  simp only [digitWeight, clamp01_pos_iff]
  constructor <;> intro h <;> linarith

theorem digitWeight_one_pos_iff {s : ℝ} : 0 < digitWeight 1 s ↔ 1 / 4 < s ∧ s < 3 / 4 := by
  simp only [digitWeight, clamp01_pos_iff, lt_min_iff]
  constructor <;> rintro ⟨h, h'⟩ <;> constructor <;> linarith

theorem digitWeight_two_pos_iff {s : ℝ} : 0 < digitWeight 2 s ↔ 5 / 8 < s := by
  simp only [digitWeight, clamp01_pos_iff]
  constructor <;> intro h <;> linarith

/-- The affine map `s ↦ 2 s - j / 2` sending the support of the `j`-th weight into `[0, 1]`. -/
def digitShift (j : Fin 3) (s : ℝ) : ℝ := 2 * s - ((j : ℕ) : ℝ) / 2

theorem continuous_digitShift (j : Fin 3) : Continuous (digitShift j) := by
  unfold digitShift; fun_prop

/-- On `[0, 1]`, where the `j`-th weight is positive the shifted state is again in `[0, 1]`. -/
theorem digitShift_mem_Icc {j : Fin 3} {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1)
    (h : 0 < digitWeight j s) : digitShift j s ∈ Icc (0 : ℝ) 1 := by
  obtain ⟨h0, h1⟩ := hs
  fin_cases j
  · have := digitWeight_zero_pos_iff.1 h
    simp only [digitShift, Set.mem_Icc]
    norm_num
    constructor <;> linarith
  · obtain ⟨ha, hb⟩ := digitWeight_one_pos_iff.1 h
    simp only [digitShift, Set.mem_Icc]
    norm_num
    constructor <;> linarith
  · have := digitWeight_two_pos_iff.1 h
    simp only [digitShift, Set.mem_Icc]
    norm_num
    constructor <;> linarith

/-- A digit whose weight is positive at `s`, chosen for every real `s`. -/
def digitChoice (s : ℝ) : Fin 3 := if s < 3 / 8 then 0 else if s ≤ 5 / 8 then 1 else 2

theorem digitWeight_digitChoice_pos (s : ℝ) : 0 < digitWeight (digitChoice s) s := by
  by_cases h1 : s < 3 / 8
  · have : digitChoice s = 0 := by simp [digitChoice, h1]
    rw [this]
    exact digitWeight_zero_pos_iff.2 h1
  · by_cases h2 : s ≤ 5 / 8
    · have : digitChoice s = 1 := by simp [digitChoice, h1, h2]
      rw [this]
      exact digitWeight_one_pos_iff.2 ⟨by linarith [not_lt.1 h1], by linarith⟩
    · have : digitChoice s = 2 := by simp [digitChoice, h1, h2]
      rw [this]
      exact digitWeight_two_pos_iff.2 (not_le.1 h2)

/-! ### States, partial sums and values -/

/-- The state `sₖ(d, t)`: `s₀ = t`, `s_{k+1} = 2 sₖ - dₖ/2`. -/
def digitState (d : ℕ → Fin 3) (t : ℝ) : ℕ → ℝ
  | 0 => t
  | k + 1 => digitShift (d k) (digitState d t k)

@[simp] theorem digitState_zero (d : ℕ → Fin 3) (t : ℝ) : digitState d t 0 = t := rfl

theorem digitState_succ (d : ℕ → Fin 3) (t : ℝ) (k : ℕ) :
    digitState d t (k + 1) = digitShift (d k) (digitState d t k) := rfl

theorem continuous_digitState (d : ℕ → Fin 3) (k : ℕ) : Continuous fun t => digitState d t k := by
  induction k with
  | zero => exact continuous_id
  | succ k ih => exact (continuous_digitShift (d k)).comp ih

/-- The state at `n` only depends on the digits below `n`. -/
theorem digitState_congr {d d' : ℕ → Fin 3} (t : ℝ) {n : ℕ} (h : ∀ k < n, d k = d' k) :
    digitState d t n = digitState d' t n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [digitState_succ, digitState_succ, h n (Nat.lt_succ_self n),
      ih fun k hk => h k (Nat.lt_succ_of_lt hk)]

/-- The weight of the first `m` digits: `w_m(d, t) = ∏_{k < m} p_{dₖ}(sₖ(d, t))`. -/
def digitProd (d : ℕ → Fin 3) (t : ℝ) (m : ℕ) : ℝ :=
  ∏ k ∈ range m, digitWeight (d k) (digitState d t k)

theorem digitProd_nonneg (d : ℕ → Fin 3) (t : ℝ) (m : ℕ) : 0 ≤ digitProd d t m :=
  prod_nonneg fun _ _ => digitWeight_nonneg _ _

/-- Every factor of `w_m(d, t)` is positive. -/
def DigitGood (d : ℕ → Fin 3) (t : ℝ) (m : ℕ) : Prop :=
  ∀ k < m, 0 < digitWeight (d k) (digitState d t k)

theorem digitProd_pos_iff {d : ℕ → Fin 3} {t : ℝ} {m : ℕ} :
    0 < digitProd d t m ↔ DigitGood d t m := by
  refine ⟨fun h k hk => ?_, fun h => prod_pos fun k hk => h k (mem_range.1 hk)⟩
  by_contra hcon
  have h0 : digitWeight (d k) (digitState d t k) = 0 :=
    le_antisymm (not_lt.1 hcon) (digitWeight_nonneg _ _)
  have h1 : digitProd d t m = 0 :=
    prod_eq_zero (f := fun k => digitWeight (d k) (digitState d t k)) (mem_range.2 hk) h0
  exact absurd h (by rw [h1]; exact lt_irrefl 0)

theorem DigitGood.mono {d : ℕ → Fin 3} {t : ℝ} {m n : ℕ} (h : DigitGood d t m) (hnm : n ≤ m) :
    DigitGood d t n := fun k hk => h k (lt_of_lt_of_le hk hnm)

theorem DigitGood.congr {d d' : ℕ → Fin 3} {t : ℝ} {m : ℕ} (h : DigitGood d t m)
    (hd : ∀ k < m, d k = d' k) : DigitGood d' t m := fun k hk => by
  rw [← hd k hk, ← digitState_congr t fun j hj => hd j (lt_trans hj hk)]
  exact h k hk

theorem digitProd_congr {d d' : ℕ → Fin 3} (t : ℝ) {m : ℕ} (hd : ∀ k < m, d k = d' k) :
    digitProd d t m = digitProd d' t m :=
  prod_congr rfl fun k hk => by
    have hk' := mem_range.1 hk
    rw [← hd k hk', digitState_congr t fun j hj => hd j (lt_trans hj hk')]

/-- (V1.) If all factors of `w_m(d, t)` are positive and `t ∈ [0, 1]`, then every state up to `m`
is in `[0, 1]`. -/
theorem digitState_mem_Icc_of_good {d : ℕ → Fin 3} {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) {m : ℕ}
    (h : DigitGood d t m) : ∀ k ≤ m, digitState d t k ∈ Icc (0 : ℝ) 1 := by
  intro k
  induction k with
  | zero => intro _; exact ht
  | succ k ih =>
    intro hk
    exact digitShift_mem_Icc (ih (Nat.le_of_succ_le hk)) (h k (Nat.lt_of_succ_le hk))

/-- The partial value `ψₖ d = ∑_{l<k} dₗ 2^{-(l+2)}`. -/
def digitPartial (d : ℕ → Fin 3) (k : ℕ) : ℝ :=
  ∑ l ∈ range k, ((d l : ℕ) : ℝ) * ((1 : ℝ) / 2) ^ (l + 2)

/-- The value `ψ d = ∑ₗ dₗ 2^{-(l+2)}` of a digit sequence. -/
def digitValue (d : ℕ → Fin 3) : ℝ :=
  ∑' l, ((d l : ℕ) : ℝ) * ((1 : ℝ) / 2) ^ (l + 2)

theorem digitTerm_nonneg (d : ℕ → Fin 3) (l : ℕ) :
    0 ≤ ((d l : ℕ) : ℝ) * ((1 : ℝ) / 2) ^ (l + 2) := by positivity

theorem digitTerm_le (d : ℕ → Fin 3) (l : ℕ) :
    ((d l : ℕ) : ℝ) * ((1 : ℝ) / 2) ^ (l + 2) ≤ ((1 : ℝ) / 2) ^ (l + 1) := by
  have h : ((d l : ℕ) : ℝ) ≤ 2 := by
    have := (d l).isLt
    exact_mod_cast Nat.lt_succ_iff.1 this
  calc ((d l : ℕ) : ℝ) * ((1 : ℝ) / 2) ^ (l + 2) ≤ 2 * ((1 : ℝ) / 2) ^ (l + 2) :=
        mul_le_mul_of_nonneg_right h (by positivity)
    _ = ((1 : ℝ) / 2) ^ (l + 1) := by ring

theorem summable_digitTerm (d : ℕ → Fin 3) :
    Summable fun l => ((d l : ℕ) : ℝ) * ((1 : ℝ) / 2) ^ (l + 2) := by
  refine Summable.of_nonneg_of_le (digitTerm_nonneg d) (digitTerm_le d) ?_
  simpa [pow_succ] using summable_geometric_two.mul_right ((1 : ℝ) / 2)

/-- The tail `∑_{l ≥ m} dₗ 2^{-(l+2)}`. -/
def digitTail (d : ℕ → Fin 3) (m : ℕ) : ℝ :=
  ∑' l, ((d (l + m) : ℕ) : ℝ) * ((1 : ℝ) / 2) ^ (l + m + 2)

theorem digitPartial_add_digitTail (d : ℕ → Fin 3) (m : ℕ) :
    digitPartial d m + digitTail d m = digitValue d :=
  (summable_digitTerm d).sum_add_tsum_nat_add m

theorem digitTail_nonneg (d : ℕ → Fin 3) (m : ℕ) : 0 ≤ digitTail d m :=
  tsum_nonneg fun l => digitTerm_nonneg d (l + m)

theorem digitTail_le (d : ℕ → Fin 3) (m : ℕ) : digitTail d m ≤ ((1 : ℝ) / 2) ^ m := by
  have hs : Summable fun l : ℕ => ((1 : ℝ) / 2) ^ l * ((1 : ℝ) / 2) ^ (m + 1) :=
    summable_geometric_two.mul_right _
  calc digitTail d m ≤ ∑' l : ℕ, ((1 : ℝ) / 2) ^ l * ((1 : ℝ) / 2) ^ (m + 1) := by
        refine Summable.tsum_le_tsum (fun l => ?_) ((summable_nat_add_iff m).2
          (summable_digitTerm d)) hs
        calc ((d (l + m) : ℕ) : ℝ) * ((1 : ℝ) / 2) ^ (l + m + 2)
            ≤ ((1 : ℝ) / 2) ^ (l + m + 1) := digitTerm_le d (l + m)
          _ = ((1 : ℝ) / 2) ^ l * ((1 : ℝ) / 2) ^ (m + 1) := by ring
    _ = ((1 : ℝ) / 2) ^ m := by
        rw [tsum_mul_right, tsum_geometric_two]; ring

theorem digitValue_nonneg (d : ℕ → Fin 3) : 0 ≤ digitValue d :=
  tsum_nonneg (digitTerm_nonneg d)

theorem digitValue_le_one (d : ℕ → Fin 3) : digitValue d ≤ 1 := by
  have := digitTail_le d 0
  have h0 : digitPartial d 0 = 0 := by simp [digitPartial]
  have := digitPartial_add_digitTail d 0
  simp only [pow_zero] at *
  linarith

theorem digitValue_mem_Icc (d : ℕ → Fin 3) : digitValue d ∈ Icc (0 : ℝ) 1 :=
  ⟨digitValue_nonneg d, digitValue_le_one d⟩

theorem digitPartial_congr {d d' : ℕ → Fin 3} {m : ℕ} (h : ∀ k < m, d k = d' k) :
    digitPartial d m = digitPartial d' m :=
  sum_congr rfl fun l hl => by rw [h l (mem_range.1 hl)]

/-- The closed form of the state: `sₖ(d, t) = 2^k (t - ψₖ d)`. -/
theorem digitState_eq (d : ℕ → Fin 3) (t : ℝ) (k : ℕ) :
    digitState d t k = 2 ^ k * (t - digitPartial d k) := by
  induction k with
  | zero => simp [digitPartial]
  | succ k ih =>
    have e : (2 : ℝ) ^ k * ((1 : ℝ) / 2) ^ k = 1 := by rw [← mul_pow]; norm_num
    rw [digitState_succ, ih, digitShift]
    simp only [digitPartial, sum_range_succ]
    linear_combination (((d k : ℕ) : ℝ) / 2) * e

/-- The value is continuous in the digits (for the product topology on `ℕ → Fin 3`). -/
theorem continuous_digitValue : Continuous digitValue := by
  refine continuous_tsum (u := fun l => ((1 : ℝ) / 2) ^ (l + 1)) (fun l => ?_) ?_ ?_
  · have : Continuous fun d : ℕ → Fin 3 => d l := continuous_apply l
    exact (continuous_of_discreteTopology (f := fun j : Fin 3 => ((j : ℕ) : ℝ))).comp this
      |>.mul continuous_const
  · simpa [pow_succ] using summable_geometric_two.mul_right ((1 : ℝ) / 2)
  · intro l d
    rw [Real.norm_eq_abs, abs_of_nonneg (digitTerm_nonneg d l)]
    exact digitTerm_le d l

/-- (V2.) If `w_m(d, t) > 0`, `t ∈ [0, 1]` and `d'` agrees with `d` below `m`, then
`|ψ d' - t| ≤ 2^{-m}`. -/
theorem abs_digitValue_sub_le {d d' : ℕ → Fin 3} {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) {m : ℕ}
    (h : DigitGood d t m) (hd : ∀ k < m, d k = d' k) :
    |digitValue d' - t| ≤ ((1 : ℝ) / 2) ^ m := by
  have hs := digitState_mem_Icc_of_good ht h m le_rfl
  have hs' : digitState d t m = 2 ^ m * (t - digitPartial d m) := digitState_eq d t m
  have hm : (0 : ℝ) < 2 ^ m := by positivity
  have hhalf : ((1 : ℝ) / 2) ^ m * 2 ^ m = 1 := by rw [← mul_pow]; norm_num
  have h1 : 0 ≤ t - digitPartial d m := by
    by_contra hneg
    have : 2 ^ m * (t - digitPartial d m) < 0 := mul_neg_of_pos_of_neg hm (not_le.1 hneg)
    linarith [hs.1]
  have h2 : t - digitPartial d m ≤ ((1 : ℝ) / 2) ^ m := by
    have : 2 ^ m * (t - digitPartial d m) ≤ 1 := hs' ▸ hs.2
    have h3 : (t - digitPartial d m) = ((1 : ℝ) / 2) ^ m * (2 ^ m * (t - digitPartial d m)) := by
      rw [← mul_assoc, hhalf, one_mul]
    rw [h3]
    calc _ ≤ ((1 : ℝ) / 2) ^ m * 1 :=
          mul_le_mul_of_nonneg_left this (by positivity)
      _ = _ := mul_one _
  have h4 := digitPartial_add_digitTail d' m
  rw [digitPartial_congr (fun k hk => (hd k hk).symm)] at h4
  have h5 := digitTail_nonneg d' m
  have h6 := digitTail_le d' m
  rw [abs_le]
  constructor <;> linarith

/-! ### Greedy continuation -/

/-- The states of the greedy continuation, indexed from `m`: `S₀ = s_m(d, t)` and
`S_{j+1} = 2 S_j - c_j/2` where `c_j = digitChoice S_j`. -/
def greedyState (d : ℕ → Fin 3) (t : ℝ) (m : ℕ) : ℕ → ℝ
  | 0 => digitState d t m
  | j + 1 => digitShift (digitChoice (greedyState d t m j)) (greedyState d t m j)

/-- The greedy continuation of the digits of `d` below `m`. -/
def greedyDigits (d : ℕ → Fin 3) (t : ℝ) (m : ℕ) (k : ℕ) : Fin 3 :=
  if k < m then d k else digitChoice (greedyState d t m (k - m))

theorem greedyDigits_of_lt (d : ℕ → Fin 3) (t : ℝ) {m k : ℕ} (hk : k < m) :
    greedyDigits d t m k = d k := by simp [greedyDigits, hk]

/-- The states of the continuation, from index `m` on, are the `greedyState`s. -/
theorem digitState_greedyDigits (d : ℕ → Fin 3) (t : ℝ) (m j : ℕ) :
    digitState (greedyDigits d t m) t (m + j) = greedyState d t m j := by
  induction j with
  | zero =>
    exact digitState_congr t fun k hk => greedyDigits_of_lt d t hk
  | succ j ih =>
    rw [← add_assoc, digitState_succ, ih]
    have : greedyDigits d t m (m + j) = digitChoice (greedyState d t m j) := by
      unfold greedyDigits
      simp
    rw [this]
    rfl

theorem digitGood_greedyDigits {d : ℕ → Fin 3} {t : ℝ} {m : ℕ} (h : DigitGood d t m) (n : ℕ) :
    DigitGood (greedyDigits d t m) t n := by
  intro k hk
  by_cases hkm : k < m
  · rw [greedyDigits_of_lt d t hkm, digitState_congr t (d' := d) fun j hj =>
      greedyDigits_of_lt d t (lt_trans hj hkm)]
    exact h k hkm
  · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le (not_lt.1 hkm)
    rw [digitState_greedyDigits]
    have : greedyDigits d t m (m + j) = digitChoice (greedyState d t m j) := by
      unfold greedyDigits
      simp
    rw [this]
    exact digitWeight_digitChoice_pos _

/-- (V3.) Greedy continuation: if `w_m(d, t) > 0` and `t ∈ [0, 1]`, some `d'` agreeing with `d`
below `m` has `ψ d' = t`. -/
theorem exists_digit_continuation {d : ℕ → Fin 3} {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) {m : ℕ}
    (h : DigitGood d t m) : ∃ d' : ℕ → Fin 3, (∀ k < m, d' k = d k) ∧ digitValue d' = t := by
  refine ⟨greedyDigits d t m, fun k hk => greedyDigits_of_lt d t hk, ?_⟩
  have key : ∀ n : ℕ, |digitValue (greedyDigits d t m) - t| ≤ ((1 : ℝ) / 2) ^ n := fun n =>
    abs_digitValue_sub_le ht (digitGood_greedyDigits h n) fun _ _ => rfl
  have h0 : |digitValue (greedyDigits d t m) - t| ≤ 0 :=
    le_of_forall_pos_le_add fun ε hε => by
      obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 : ℝ) / 2 < 1)
      linarith [key n]
  have := abs_nonpos_iff.1 h0
  linarith

/-- `ψ` maps onto `[0, 1]`. -/
theorem digitValue_surjOn : Set.SurjOn digitValue Set.univ (Icc (0 : ℝ) 1) := by
  intro t ht
  obtain ⟨d', -, hd'⟩ := exists_digit_continuation (d := fun _ => 0) ht (m := 0)
    (fun k hk => absurd hk (Nat.not_lt_zero _))
  exact ⟨d', trivial, hd'⟩

end

end Milutin

end BanachCK

end TopologyByExample
