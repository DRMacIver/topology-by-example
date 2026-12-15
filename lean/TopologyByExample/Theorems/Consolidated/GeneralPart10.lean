/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov
-/
module

public import Mathlib.Algebra.Order.Group.End
public import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Data.Int.Interval
public import Mathlib.Data.List.Infix
public import Mathlib.Data.Set.Countable
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.Order.ConditionallyCompleteLattice.WithTop
public import Mathlib.Order.Zorn
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal
public import Mathlib.SetTheory.Cardinal.Regular
import Mathlib.Tactic
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Order.MonotoneContinuity
public import Mathlib.Topology.Order.MonotoneConvergence
public import Mathlib.Topology.Order.T5
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.Consolidated.GeneralPart03
public import TopologyByExample.Theorems.Consolidated.GeneralPart06
public import TopologyByExample.Theorems.Consolidated.GeneralPart07
public import TopologyByExample.Theorems.Consolidated.TbeOp4000
public import TopologyByExample.Theorems.Consolidated.TreeLike
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.MillerGlobalSeparator
public import TopologyByExample.Theorems.NovakRecursion
public import TopologyByExample.Theorems.OmegaBounded

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.GeneralPart10`

Consolidated from 20 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp3308/Coding.lean
section _Consolidated_001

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

end
end _Consolidated_001

-- Source: TbeOp3709/Corkscrew.lean
section _Consolidated_002

/-!
# The corkscrew step of the Bardyla–Osipov construction

Let `Y` be a space with two disjoint closed sets `H` and `K`, and let `X₀` be the double Jones
space `DoubleJones.Space d` built from them: integer-indexed copies of `Y`, glued alternately
along `H` and along `K`, with two ideal ends `neg` and `pos`. This file proves two facts about
it, used in the construction of S. Bardyla and A. Osipov, *On regular κ-bounded spaces admitting
only constant continuous mappings into T₁ spaces of pseudo-character ≤ κ* (arXiv:1912.10423,
preprint), in the case `κ = ω`, where their space `R/∼` plays the role of `X₀`:

* `omegaBounded_space`: if `Y` is `ω`-bounded, so is `X₀`;
* `apply_neg_eq_apply_pos`: suppose there are filters `FT ≤ 𝓟 H`, `FK ≤ 𝓟 K` such that every
  continuous map from `Y` to a `T₁` space `R` is eventually equal, along both filters, to one
  and the same value. Then every continuous map `X₀ → R` takes the same value at the two ends.

The second statement is the abstract form of the argument of the paper (where `Y` is a
Tychonoff-type plank and the filters are the tails of its two edges); phrasing it through
filters and through the library's double Jones construction is the agents' own arrangement of
the proof, which is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.DoubleJones

namespace TopologyByExample.BardylaOsipov

variable {Y : Type*} [TopologicalSpace Y] (d : Data Y)

/-- On the gluing set `H`, the levels `2k` and `2k+1` are identified. -/
theorem chart_two_mul_eq_of_mem_H (k : ℤ) {p : Y} (hp : p ∈ d.H) :
    d.chart (2 * k) p = d.chart (2 * k + 1) p := by
  simp only [Data.chart, Data.slot, hp, ↓reduceIte]
  congr 1
  omega

/-- On the gluing set `K`, the levels `2k-1` and `2k` are identified. -/
theorem chart_two_mul_sub_one_eq_of_mem_K (k : ℤ) {p : Y} (hp : p ∈ d.K) :
    d.chart (2 * k - 1) p = d.chart (2 * k) p := by
  have hH : p ∉ d.H := fun h ↦ disjoint_left.mp d.disjoint h hp
  simp only [Data.chart, Data.slot, hH, hp, ↓reduceIte]
  congr 1
  omega

/-- A point of a level is never one of the two ends. -/
theorem chart_ne_neg (n : ℤ) (p : Y) : d.chart n p ≠ Space.neg := by
  simp [Data.chart]

/-- A point of a level is never one of the two ends. -/
theorem chart_ne_pos (n : ℤ) (p : Y) : d.chart n p ≠ Space.pos := by
  simp [Data.chart]

/-- The set made of the two ends and, on each level `n`, of a compact set `C n`, is compact
in the two-ended sum. -/
theorem isCompact_ends_union (C : ℤ → Set Y) (hC : ∀ n, IsCompact (C n)) :
    IsCompact {p : Raw Y | match p with
      | .neg => True
      | .pos => True
      | .layer n y => y ∈ C n} := by
  apply isCompact_of_finite_subcover
  intro ι U hU hcov
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (show (Raw.neg : Raw Y) ∈ _ from trivial))
  obtain ⟨i₁, hi₁⟩ := mem_iUnion.mp (hcov (show (Raw.pos : Raw Y) ∈ _ from trivial))
  obtain ⟨N, hN⟩ := (Raw.isOpen_iff.mp (hU i₀)).2.1 hi₀
  obtain ⟨M, hM⟩ := (Raw.isOpen_iff.mp (hU i₁)).2.2 hi₁
  have hsub (n : ℤ) : Raw.layer n '' C n ⊆ ⋃ i, U i := by
    rintro _ ⟨y, hy, rfl⟩
    exact hcov (show Raw.layer n y ∈ _ from hy)
  choose t ht using fun n ↦ ((hC n).image (Raw.continuous_layer n)).elim_finite_subcover U hU
    (hsub n)
  classical
  refine ⟨{i₀, i₁} ∪ (Finset.Ioo N M).biUnion t, ?_⟩
  rintro (_ | _ | ⟨n, y⟩) hp
  · exact mem_iUnion₂.mpr ⟨i₀, by simp, hi₀⟩
  · exact mem_iUnion₂.mpr ⟨i₁, by simp, hi₁⟩
  · by_cases h1 : n ≤ N
    · exact mem_iUnion₂.mpr ⟨i₀, by simp, hN n h1 y⟩
    by_cases h2 : M ≤ n
    · exact mem_iUnion₂.mpr ⟨i₁, by simp, hM n h2 y⟩
    obtain ⟨i, hi, hiU⟩ := mem_iUnion₂.mp (ht n ⟨y, hp, rfl⟩)
    refine mem_iUnion₂.mpr ⟨i, ?_, hiU⟩
    exact Finset.mem_union_right _ (Finset.mem_biUnion.mpr
      ⟨n, Finset.mem_Ioo.mpr ⟨by omega, by omega⟩, hi⟩)

/-- The double Jones space over an `ω`-bounded space is `ω`-bounded. -/
theorem omegaBounded_space (hY : OmegaBounded Y) : OmegaBounded (Space d) := by
  intro S hS
  set S' : Set (Raw Y) := d.quotient ⁻¹' S with hS'
  have hS'c : S'.Countable := by
    rw [hS', ← biUnion_preimage_singleton]
    exact hS.biUnion fun x _ ↦ (d.finite_fibre x).countable
  have hinj (n : ℤ) : Function.Injective (Raw.layer (Y := Y) n) :=
    fun _ _ h ↦ (Raw.layer.inj h).2
  set C : ℤ → Set Y := fun n ↦ closure (Raw.layer n ⁻¹' S') with hC
  set Q : Set (Raw Y) := {p | match p with
    | .neg => True
    | .pos => True
    | .layer n y => y ∈ C n} with hQ
  have hQc : IsCompact Q :=
    isCompact_ends_union C fun n ↦ hY _ (hS'c.preimage (hinj n))
  have hQcl : IsClosed Q := by
    refine Raw.isClosed_iff.mpr ⟨fun n ↦ isClosed_closure, fun h ↦ (h trivial).elim,
      fun h ↦ (h trivial).elim⟩
  have hSQ : S ⊆ d.quotient '' Q := by
    intro x hx
    obtain ⟨z, rfl⟩ := d.surjective_quotient x
    refine ⟨z, ?_, rfl⟩
    rcases z with _ | _ | ⟨n, y⟩
    · trivial
    · trivial
    · exact subset_closure (show Raw.layer n y ∈ S' from hx)
  have hcl : closure S ⊆ d.quotient '' Q :=
    closure_minimal hSQ (d.isClosedMap Q hQcl)
  exact (hQc.image d.isQuotientMap.continuous).of_isClosed_subset isClosed_closure hcl

/-- **Both ends are identified by continuous maps.** If every continuous map from `Y` to a `T₁`
space `R` is eventually constant, with one common value, along a filter on `H` and along a
filter on `K`, then every continuous map from the double Jones space to `R` agrees at the two
ends. -/
theorem apply_neg_eq_apply_pos {R : Type*} [TopologicalSpace R] [T1Space R]
    (FT FK : Filter Y) [FT.NeBot] [FK.NeBot] (hT : FT ≤ 𝓟 d.H) (hK : FK ≤ 𝓟 d.K)
    (hedge : ∀ g : Y → R, Continuous g →
      ∃ y, (∀ᶠ p in FT, g p = y) ∧ (∀ᶠ p in FK, g p = y))
    (g : Space d → R) (hg : Continuous g) :
    g .neg = g .pos := by
  choose y hyT hyK using fun n ↦ hedge (g ∘ d.chart n) (hg.comp (d.continuous_chart n))
  have hTH : ∀ᶠ p in FT, p ∈ d.H := le_principal_iff.mp hT
  have hKK : ∀ᶠ p in FK, p ∈ d.K := le_principal_iff.mp hK
  have step (n : ℤ) : y n = y (n + 1) := by
    obtain ⟨k, rfl | rfl⟩ : ∃ k, n = 2 * k ∨ n = 2 * k + 1 := ⟨n / 2, by omega⟩
    · obtain ⟨p, hp, h1, h2⟩ := (hTH.and ((hyT (2 * k)).and (hyT (2 * k + 1)))).exists
      have h := congrArg g (chart_two_mul_eq_of_mem_H d k hp)
      exact h1.symm.trans (h.trans h2)
    · obtain ⟨p, hp, h1, h2⟩ := (hKK.and ((hyK (2 * k + 1)).and (hyK (2 * (k + 1))))).exists
      have h := congrArg g (chart_two_mul_sub_one_eq_of_mem_K d (k + 1) hp)
      rw [show 2 * (k + 1) - 1 = 2 * k + 1 by omega] at h
      rw [show 2 * k + 1 + 1 = 2 * (k + 1) by omega]
      exact h1.symm.trans (h.trans h2)
  have hall (n : ℤ) : y n = y 0 := by
    induction n using Int.induction_on with
    | zero => rfl
    | succ i ih => exact (step i).symm.trans ih
    | pred i ih => exact (step (-(i : ℤ) - 1)).trans (by simpa using ih)
  choose q hq using fun n ↦ (hyT n).exists
  have hval (n : ℤ) : g (d.chart n (q n)) = y 0 := (hq n).trans (hall n)
  have hclosed : IsClosed (g ⁻¹' {y 0}) := isClosed_singleton.preimage hg
  have hneg : g .neg = y 0 :=
    hclosed.mem_of_tendsto (d.tendsto_neg q) (Eventually.of_forall hval)
  have hpos : g .pos = y 0 :=
    hclosed.mem_of_tendsto (d.tendsto_pos q) (Eventually.of_forall hval)
  exact hneg.trans hpos.symm

end TopologyByExample.BardylaOsipov

end
end _Consolidated_002

-- Source: TbeOp3709/ListSpace.lean
section _Consolidated_003

/-!
# A space of finite lists in which every list is joined to the empty list

Let `X` be a `T₁` space with two distinguished points `a ≠ b`, and let `X°` be the set of the
other points. On the type `HSpace a b` of finite lists of points of `X°` we put the final
topology of the maps `phi a b w : X → HSpace a b` (one for each list `w`), which send `a` to `w`,
`b` to the empty list and any other point `x` to `x :: w`. So every list is joined to the empty
list by a continuous image of `X`, and:

* `apply_eq_apply_nil`: if every continuous map from `X` to a space `R` takes the same value at
  `a` and at `b`, then every continuous map from `HSpace a b` to `R` is constant;
* `T1Space (HSpace a b)` when `X` is `T₁`, and `nontrivial` when `X°` is nonempty;
* `totallyCountablyNormal` and `regularSpace`: if moreover `X` is regular and `ω`-bounded (the
  closure of every countable set is compact), then `HSpace a b` is totally countably normal, and
  in particular regular.

This plays the role, in the case `κ = ω`, of the iterated construction (after H. Herrlich) in
S. Bardyla and A. Osipov, *On regular κ-bounded spaces admitting only constant continuous
mappings into T₁ spaces of pseudo-character ≤ κ* (arXiv:1912.10423, preprint). The one-step list
construction and the proofs here (the closed set built from suffixes, which shows that every
closed set inside the closure of a countable set has compact preimages, and the recursive choice
of the separating open sets along lists) are the agents' own and are not claimed as new. A
different space of lists, with neighbourhoods making it a Moore space, is used for TBE-OP-4200
(`TopologyByExample.BrandenburgMysior`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.BardylaOsipov

variable {X : Type*} (a b : X)

/-- The points of `X` other than `a` and `b`. -/
abbrev Pt : Type _ := {x : X // x ≠ a ∧ x ≠ b}

/-- The carrier of the list space: finite lists of points of `X` other than `a`, `b`. It is a
type synonym, so as not to inherit the topology of `List`. -/
def HSpace : Type _ := List (Pt a b)

open Classical in
/-- The map joining the list `w` to the empty list: `a ↦ w`, `b ↦ []`, `x ↦ x :: w`. -/
noncomputable def phi (w : HSpace a b) (x : X) : HSpace a b :=
  if hxa : x = a then w
  else if hxb : x = b then ([] : List (Pt a b))
  else ((⟨x, hxa, hxb⟩ : Pt a b) :: (w : List (Pt a b)) : List (Pt a b))

/-- `phi a b w` sends `a` to `w`. -/
theorem phi_a (w : HSpace a b) : phi a b w a = w := by simp [phi]

/-- `phi a b w` sends `b` to the empty list. -/
theorem phi_b (hab : a ≠ b) (w : HSpace a b) : phi a b w b = ([] : List (Pt a b)) := by
  simp [phi, hab.symm]; rfl

/-- `phi a b w` sends a point `x ≠ a, b` to `x :: w`. -/
theorem phi_val (w : HSpace a b) (p : Pt a b) :
    phi a b w p.val = (p :: (w : List (Pt a b)) : List (Pt a b)) := by
  simp [phi, p.property.1, p.property.2]; rfl

/-- Membership of `phi a b w x` in a set of lists, by cases on `x`. -/
theorem phi_mem_iff (hab : a ≠ b) {s : Set (HSpace a b)} {w : HSpace a b} {x : X} :
    phi a b w x ∈ s ↔ (x = a ∧ w ∈ s) ∨ (x = b ∧ ([] : List (Pt a b)) ∈ s) ∨
      ∃ h : x ≠ a ∧ x ≠ b, ((⟨x, h⟩ : Pt a b) :: (w : List (Pt a b)) : HSpace a b) ∈ s := by
  rcases eq_or_ne x a with rfl | hxa
  · simp [phi_a, hab]
  rcases eq_or_ne x b with hxb | hxb
  · rw [hxb, phi_b a b hab]
    constructor
    · exact fun h => Or.inr (Or.inl ⟨rfl, h⟩)
    · rintro (⟨h, -⟩ | ⟨-, h⟩ | ⟨h, -⟩)
      exacts [absurd (hxb.trans h) hxa, h, absurd rfl h.2]
  rw [show x = (⟨x, hxa, hxb⟩ : Pt a b).val from rfl, phi_val]
  constructor
  · exact fun h => Or.inr (Or.inr ⟨⟨hxa, hxb⟩, h⟩)
  · rintro (⟨h, -⟩ | ⟨h, -⟩ | ⟨_, h⟩)
    exacts [absurd h hxa, absurd h hxb, h]

/-- The list space is nontrivial as soon as `X` has a point other than `a` and `b`. -/
theorem nontrivial (c : X) (hca : c ≠ a) (hcb : c ≠ b) : Nontrivial (HSpace a b) :=
  ⟨⟨([] : List (Pt a b)), ([⟨c, hca, hcb⟩] : List (Pt a b)), (List.cons_ne_nil _ _).symm⟩⟩

/-- A finite set of the form `{x | x = y ∧ P}`. -/
theorem finite_eq_and (y : X) (P : Prop) : {x : X | x = y ∧ P}.Finite :=
  (finite_singleton y).subset fun _ hx => hx.1

variable [TopologicalSpace X]

/-- The final topology of the maps `phi a b w`. -/
noncomputable instance : TopologicalSpace (HSpace a b) :=
  ⨆ w, TopologicalSpace.coinduced (phi a b w) ‹_›

/-- A set of lists is open iff its preimage under every `phi a b w` is open. -/
theorem isOpen_iff {s : Set (HSpace a b)} : IsOpen s ↔ ∀ w, IsOpen (phi a b w ⁻¹' s) :=
  isOpen_iSup_iff.trans (forall_congr' fun _ => isOpen_coinduced)

/-- A set of lists is closed iff its preimage under every `phi a b w` is closed. -/
theorem isClosed_iff {s : Set (HSpace a b)} : IsClosed s ↔ ∀ w, IsClosed (phi a b w ⁻¹' s) :=
  isClosed_iSup_iff.trans (forall_congr' fun _ => isClosed_coinduced)

/-- Each map `phi a b w` is continuous. -/
theorem continuous_phi (w : HSpace a b) : Continuous (phi a b w) :=
  continuous_iff_coinduced_le.2 (le_iSup (fun w => TopologicalSpace.coinduced (phi a b w) _) w)


omit [TopologicalSpace X] in
/-- Membership of `phi a b w p` for a point `p ≠ a, b`. -/
theorem phi_val_mem (w : HSpace a b) (p : Pt a b) {s : Set (HSpace a b)} :
    phi a b w p.val ∈ s ↔ ((p :: (w : List (Pt a b)) : List (Pt a b)) : HSpace a b) ∈ s := by
  rw [phi_val]
  exact Iff.rfl

/-- If every continuous map from `X` to `R` identifies `a` and `b`, then every continuous map
from the list space to `R` is constant: its value at `w` equals its value at `[]`. -/
theorem apply_eq_apply_nil {R : Type*} [TopologicalSpace R] (hab : a ≠ b)
    (hX : ∀ g : X → R, Continuous g → g a = g b) (f : HSpace a b → R) (hf : Continuous f)
    (w : HSpace a b) : f w = f ([] : List (Pt a b)) := by
  have h := hX (f ∘ phi a b w) (hf.comp (continuous_phi a b w))
  simp only [Function.comp_apply, phi_a, phi_b a b hab] at h
  exact h

/-- The list space of a `T₁` space is `T₁`. -/
instance [T1Space X] : T1Space (HSpace a b) := by
  refine ⟨fun v => (isClosed_iff a b).2 fun w => ?_⟩
  refine Set.Finite.isClosed (Set.Finite.subset
    (((({a, b} : Set X)).toFinite).union ((List.finite_toSet (v : List (Pt a b))).image
      Subtype.val)) ?_)
  intro x hx
  by_cases hxa : x = a
  · exact Or.inl (Or.inl hxa)
  by_cases hxb : x = b
  · exact Or.inl (Or.inr hxb)
  refine Or.inr ⟨⟨x, hxa, hxb⟩, ?_, rfl⟩
  have h : phi a b w (⟨x, hxa, hxb⟩ : Pt a b).val = _ := phi_val a b w ⟨x, hxa, hxb⟩
  simp only [mem_preimage, mem_singleton_iff] at hx
  rw [hx] at h
  rw [h]
  exact List.mem_cons_self


/-! ### Closed sets inside the closure of a countable set have compact preimages -/

namespace ListSpace

variable {a b}

/-- The suffixes of the members of a set of lists. -/
def suffixes (C : Set (HSpace a b)) : Set (HSpace a b) :=
  {v | ∃ c ∈ C, List.IsSuffix (v : List (Pt a b)) (c : List (Pt a b))}

omit [TopologicalSpace X] in
/-- The suffixes of a countable set of lists form a countable set. -/
theorem countable_suffixes {C : Set (HSpace a b)} (hC : C.Countable) :
    (suffixes C).Countable := by
  have : suffixes C = ⋃ c ∈ C, {v : HSpace a b | (v : List (Pt a b)) ∈ List.tails c} := by
    ext v
    simp only [suffixes, mem_iUnion, mem_ofPred_eq, exists_prop]
    exact exists_congr fun c => and_congr_right fun _ => (List.mem_tails _ _).symm
  rw [this]
  exact hC.biUnion fun c _ => (List.finite_toSet _).countable

omit [TopologicalSpace X] in
/-- A set of lists contains its own members' suffixes. -/
theorem subset_suffixes (C : Set (HSpace a b)) : C ⊆ suffixes C :=
  fun c hc => ⟨c, hc, List.suffix_refl _⟩

omit [TopologicalSpace X] in
/-- The tail of a member of `suffixes C` is again a member. -/
theorem suffixes_of_cons {C : Set (HSpace a b)} {p : Pt a b} {u : HSpace a b}
    (h : ((p :: (u : List (Pt a b)) : List (Pt a b)) : HSpace a b) ∈ suffixes C) :
    u ∈ suffixes C :=
  let ⟨c, hc, hs⟩ := h
  ⟨c, hc, (List.suffix_cons p _).trans hs⟩

/-- The points `x` of `X` such that `x :: w` lies in `T`. -/
def heads (T : Set (HSpace a b)) (w : HSpace a b) : Set X :=
  Subtype.val '' {p : Pt a b | ((p :: (w : List (Pt a b)) : List (Pt a b)) : HSpace a b) ∈ T}

omit [TopologicalSpace X] in
/-- `heads T w` is countable when `T` is. -/
theorem countable_heads {T : Set (HSpace a b)} (hT : T.Countable) (w : HSpace a b) :
    (heads T w).Countable := by
  refine (hT.preimage (f := fun p : Pt a b =>
    ((p :: (w : List (Pt a b)) : List (Pt a b)) : HSpace a b)) ?_).image _
  intro p q h
  exact List.head_eq_of_cons_eq h

/-- The membership predicate of the closed hull `hull T` (see there). -/
def HullMem (T : Set (HSpace a b)) : List (Pt a b) → Prop
  | [] => True
  | p :: u => ((p :: u : List (Pt a b)) : HSpace a b) ∈ T ∨
      ((u : HSpace a b) ∈ T ∧ p.val ∈ closure (heads T u))

/-- The set `{[]} ∪ T ∪ {x :: u | u ∈ T, x ∈ closure (heads T u)}`; closed when `T` is closed
under taking tails. -/
def hull (T : Set (HSpace a b)) : Set (HSpace a b) := {v | HullMem T v}

/-- `T` is contained in its hull. -/
theorem subset_hull (T : Set (HSpace a b)) : T ⊆ hull T := by
  intro v hv
  change HullMem T v
  match v, hv with
  | [], _ => trivial
  | _ :: _, hv => exact Or.inl hv

/-- The empty list lies in every hull. -/
theorem nil_mem_hull (T : Set (HSpace a b)) : (([] : List (Pt a b)) : HSpace a b) ∈ hull T :=
  trivial

/-- The preimage of the hull under `phi a b w` lies in the closure of a countable set. -/
theorem preimage_hull_subset (hab : a ≠ b) (T : Set (HSpace a b)) (w : HSpace a b) :
    phi a b w ⁻¹' hull T ⊆ closure (heads T w ∪ {a, b}) := by
  intro x hx
  rcases (phi_mem_iff a b hab).1 (mem_preimage.1 hx) with ⟨rfl, -⟩ | ⟨rfl, -⟩ | ⟨h, hm⟩
  · exact subset_closure (Or.inr (Or.inl rfl))
  · exact subset_closure (Or.inr (Or.inr rfl))
  · rcases hm with hm | ⟨-, hm⟩
    · exact subset_closure (Or.inl ⟨⟨x, h⟩, hm, rfl⟩)
    · exact closure_mono subset_union_left hm

/-- The hull of a set closed under taking tails is closed. -/
theorem isClosed_hull [T1Space X] (hab : a ≠ b) {T : Set (HSpace a b)}
    (hT : ∀ (p : Pt a b) (u : HSpace a b),
      ((p :: (u : List (Pt a b)) : List (Pt a b)) : HSpace a b) ∈ T → u ∈ T) :
    IsClosed (hull T) := by
  refine (isClosed_iff a b).2 fun w => ?_
  by_cases hw : w ∈ T
  · convert (isClosed_closure : IsClosed (closure (heads T w ∪ {a, b}))) using 1
    refine (preimage_hull_subset hab T w).antisymm ?_
    rw [closure_union, (Set.toFinite ({a, b} : Set X)).isClosed.closure_eq]
    intro x hx
    rw [mem_preimage, phi_mem_iff a b hab]
    by_cases hxa : x = a
    · exact Or.inl ⟨hxa, subset_hull T hw⟩
    by_cases hxb : x = b
    · exact Or.inr (Or.inl ⟨hxb, nil_mem_hull T⟩)
    refine Or.inr (Or.inr ⟨⟨hxa, hxb⟩, Or.inr ⟨hw, ?_⟩⟩)
    rcases hx with hx | hx | hx
    exacts [hx, absurd hx hxa, absurd hx hxb]
  · refine ((Set.toFinite ({a, b} : Set X)).subset ?_).isClosed
    intro x hx
    rcases (phi_mem_iff a b hab).1 (mem_preimage.1 hx) with ⟨hxa, -⟩ | ⟨hxb, -⟩ | ⟨h, hm⟩
    · exact Or.inl hxa
    · exact Or.inr hxb
    · rcases hm with hm | ⟨hm, -⟩
      exacts [absurd (hT _ _ hm) hw, absurd hm hw]

end ListSpace

open ListSpace in
/-- If `X` is `T₁` and `ω`-bounded, every closed set of lists lying in the closure of a countable
set has compact preimages under the maps `phi a b u`. -/
theorem isCompact_preimage_phi [T1Space X] (hX : OmegaBounded X)
    (hab : a ≠ b) {C : Set (HSpace a b)} (hC : C.Countable) {F : Set (HSpace a b)}
    (hF : IsClosed F) (hFC : F ⊆ closure C) (u : HSpace a b) :
    IsCompact (phi a b u ⁻¹' F) := by
  have hE : IsClosed (hull (suffixes C)) :=
    isClosed_hull hab fun p v hv => suffixes_of_cons hv
  have hCE : closure C ⊆ hull (suffixes C) :=
    closure_minimal ((subset_suffixes C).trans (subset_hull _)) hE
  have hK : IsCompact (closure (heads (suffixes C) u ∪ {a, b})) :=
    hX _ ((countable_heads (countable_suffixes hC) u).union (Set.toFinite _).countable)
  exact hK.of_isClosed_subset (hF.preimage (continuous_phi a b u))
    ((preimage_mono (hFC.trans hCE)).trans (preimage_hull_subset hab _ u))


/-! ### Total countable normality -/

namespace ListSpace

variable {a b} (F U : Set (HSpace a b))

/-- The compact set to be enclosed at the list `u` (with `pa` saying whether `a` must be). -/
noncomputable def Kset (pa : Prop) (u : HSpace a b) : Set X :=
  phi a b u ⁻¹' F ∪ {x | x = a ∧ pa} ∪ {x | x = b ∧ (([] : List (Pt a b)) : HSpace a b) ∈ F}

/-- The open set within which the closure must stay at the list `u` (with `pc` saying whether
`a` may lie in it). -/
noncomputable def Gset (pc : Prop) (u : HSpace a b) : Set X :=
  (phi a b u ⁻¹' U \ {x | x = a ∧ ¬pc}) \
    {x | x = b ∧ (([] : List (Pt a b)) : HSpace a b) ∉ F}

open Classical in
/-- An open set containing `Kset F pa u` whose closure lies in `Gset F U pc u`, if any. -/
noncomputable def pick (pa pc : Prop) (u : HSpace a b) : Set X :=
  if h : ∃ V : Set X, IsOpen V ∧ Kset F pa u ⊆ V ∧ closure V ⊆ Gset F U pc u then h.choose
  else ∅

/-- `pick` has the required properties whenever some set does. -/
theorem pick_spec {pa pc : Prop} {u : HSpace a b}
    (h : ∃ V : Set X, IsOpen V ∧ Kset F pa u ⊆ V ∧ closure V ⊆ Gset F U pc u) :
    IsOpen (pick F U pa pc u) ∧ Kset F pa u ⊆ pick F U pa pc u ∧
      closure (pick F U pa pc u) ⊆ Gset F U pc u := by
  unfold pick
  split_ifs
  exact h.choose_spec

/-- The open sets `O u ⊆ X`, chosen by recursion on the list `u`. -/
noncomputable def O : List (Pt a b) → Set X
  | [] => pick F U ((([] : List (Pt a b)) : HSpace a b) ∈ F)
      ((([] : List (Pt a b)) : HSpace a b) ∈ F) ([] : List (Pt a b))
  | p :: u => pick F U (p.val ∈ O u) (p.val ∈ closure (O u)) (p :: u : List (Pt a b))

/-- Membership in the open set `V` being built. -/
def InV : List (Pt a b) → Prop
  | [] => (([] : List (Pt a b)) : HSpace a b) ∈ F
  | p :: u => p.val ∈ O F U u

/-- Membership in the closed set `C'` being built. -/
def InC : List (Pt a b) → Prop
  | [] => (([] : List (Pt a b)) : HSpace a b) ∈ F
  | p :: u => p.val ∈ closure (O F U u)

/-- The defining equation of `O` in terms of `InV` and `InC`. -/
theorem O_eq (u : List (Pt a b)) : O F U u = pick F U (InV F U u) (InC F U u) u := by
  cases u <;> rfl

variable {F U}

/-- The induction step: under the three invariants at `u`, a separating open set exists. -/
theorem exists_of_hyp [T1Space X] [RegularSpace X] (hX : OmegaBounded X) (hab : a ≠ b)
    {C : Set (HSpace a b)} (hC : C.Countable) (hF : IsClosed F) (hFC : F ⊆ closure C)
    (hU : IsOpen U) (hFU : F ⊆ U) (u : HSpace a b) (h1 : u ∈ F → InV F U u)
    (h2 : InV F U u → InC F U u) (h3 : InC F U u → u ∈ U) :
    ∃ V : Set X, IsOpen V ∧ Kset F (InV F U u) u ⊆ V ∧ closure V ⊆ Gset F U (InC F U u) u := by
  have hK : IsCompact (Kset F (InV F U u) u) :=
    ((isCompact_preimage_phi a b hX hab hC hF hFC u).union
      (finite_eq_and a _).isCompact).union (finite_eq_and b _).isCompact
  have hG : IsOpen (Gset F U (InC F U u) u) :=
    ((hU.preimage (continuous_phi a b u)).sdiff (finite_eq_and a _).isClosed).sdiff
      (finite_eq_and b _).isClosed
  refine hK.exists_isOpen_closure_subset (hG.mem_nhdsSet.2 ?_)
  rintro x ((hx | ⟨rfl, hv⟩) | ⟨rfl, he⟩)
  · refine ⟨⟨hFU hx, ?_⟩, ?_⟩
    · rintro ⟨rfl, hc⟩
      rw [mem_preimage, phi_a] at hx
      exact hc (h2 (h1 hx))
    · rintro ⟨rfl, hne⟩
      rw [mem_preimage, phi_b _ _ hab] at hx
      exact hne hx
  · refine ⟨⟨?_, fun h => h.2 (h2 hv)⟩, fun h => hab h.1⟩
    rw [mem_preimage, phi_a]
    exact h3 (h2 hv)
  · refine ⟨⟨?_, fun h => hab h.1.symm⟩, fun h => h.2 he⟩
    rw [mem_preimage, phi_b _ _ hab]
    exact hFU he

/-- The three invariants `u ∈ F → InV u`, `InV u → InC u`, `InC u → u ∈ U`, by induction on
`u`. -/
theorem hyp [T1Space X] [RegularSpace X] (hX : OmegaBounded X) (hab : a ≠ b)
    {C : Set (HSpace a b)} (hC : C.Countable) (hF : IsClosed F) (hFC : F ⊆ closure C)
    (hU : IsOpen U) (hFU : F ⊆ U) (u : List (Pt a b)) :
    ((u : HSpace a b) ∈ F → InV F U u) ∧ (InV F U u → InC F U u) ∧
      (InC F U u → (u : HSpace a b) ∈ U) := by
  induction u with
  | nil => exact ⟨id, id, fun h => hFU h⟩
  | cons p u ih =>
    have spec := pick_spec F U (exists_of_hyp hX hab hC hF hFC hU hFU u ih.1 ih.2.1 ih.2.2)
    rw [← O_eq] at spec
    refine ⟨fun h => spec.2.1 (Or.inl (Or.inl ?_)), fun h => subset_closure h, fun h => ?_⟩
    · exact (phi_val_mem a b u p).2 h
    · exact (phi_val_mem a b u p).1 (spec.2.2 h).1.1

/-- `O u` is open, contains `Kset`, and its closure lies in `Gset`. -/
theorem spec_O [T1Space X] [RegularSpace X] (hX : OmegaBounded X) (hab : a ≠ b)
    {C : Set (HSpace a b)} (hC : C.Countable) (hF : IsClosed F) (hFC : F ⊆ closure C)
    (hU : IsOpen U) (hFU : F ⊆ U) (u : List (Pt a b)) :
    IsOpen (O F U u) ∧ Kset F (InV F U u) u ⊆ O F U u ∧
      closure (O F U u) ⊆ Gset F U (InC F U u) u := by
  have h := hyp hX hab hC hF hFC hU hFU u
  rw [O_eq]
  exact pick_spec F U (exists_of_hyp hX hab hC hF hFC hU hFU u h.1 h.2.1 h.2.2)

end ListSpace

open ListSpace in
/-- If `X` is `T₁`, regular and `ω`-bounded, and `a ≠ b`, the list space is totally countably
normal. -/
theorem totallyCountablyNormal [T1Space X] [RegularSpace X] (hX : OmegaBounded X)
    (hab : a ≠ b) : TotallyCountablyNormal (HSpace a b) := by
  intro C hC F hF hFC U hU hFU
  have spec := spec_O hX hab hC hF hFC hU hFU
  have hyp' := hyp hX hab hC hF hFC hU hFU
  have hV : IsOpen {u : HSpace a b | InV F U u} := by
    refine (isOpen_iff a b).2 fun w => ?_
    have : phi a b w ⁻¹' {u : HSpace a b | InV F U u} =
        O F U w \ ({x | x = a ∧ ¬InV F U w} ∪
          {x | x = b ∧ ¬(([] : List (Pt a b)) : HSpace a b) ∈ F}) := by
      ext x
      rw [mem_preimage, phi_mem_iff a b hab]
      constructor
      · rintro (⟨rfl, hv⟩ | ⟨rfl, he⟩ | ⟨h, hv⟩)
        · refine ⟨(spec w).2.1 (Or.inl (Or.inr ⟨rfl, hv⟩)), ?_⟩
          rintro (⟨-, hn⟩ | ⟨h, -⟩)
          exacts [hn hv, hab h]
        · refine ⟨(spec w).2.1 (Or.inr ⟨rfl, he⟩), ?_⟩
          rintro (⟨h, -⟩ | ⟨-, hn⟩)
          exacts [hab h.symm, hn he]
        · refine ⟨hv, ?_⟩
          rintro (⟨hxa, -⟩ | ⟨hxb, -⟩)
          exacts [h.1 hxa, h.2 hxb]
      · rintro ⟨hx, hn⟩
        by_cases hxa : x = a
        · exact Or.inl ⟨hxa, by_contra fun h => hn (Or.inl ⟨hxa, h⟩)⟩
        by_cases hxb : x = b
        · exact Or.inr (Or.inl ⟨hxb, by_contra fun h => hn (Or.inr ⟨hxb, h⟩)⟩)
        exact Or.inr (Or.inr ⟨⟨hxa, hxb⟩, hx⟩)
    rw [this]
    exact (spec w).1.sdiff ((finite_eq_and a _).union (finite_eq_and b _)).isClosed
  have hC' : IsClosed {u : HSpace a b | InC F U u} := by
    refine (isClosed_iff a b).2 fun w => ?_
    have : phi a b w ⁻¹' {u : HSpace a b | InC F U u} =
        closure (O F U w) ∪ {x | x = a ∧ InC F U w} ∪
          {x | x = b ∧ (([] : List (Pt a b)) : HSpace a b) ∈ F} := by
      ext x
      rw [mem_preimage, phi_mem_iff a b hab]
      constructor
      · rintro (⟨rfl, hc⟩ | ⟨rfl, he⟩ | ⟨_, hc⟩)
        exacts [Or.inl (Or.inr ⟨rfl, hc⟩), Or.inr ⟨rfl, he⟩, Or.inl (Or.inl hc)]
      · rintro ((hx | ⟨rfl, hc⟩) | ⟨rfl, he⟩)
        · have hG := (spec w).2.2 hx
          by_cases hxa : x = a
          · exact Or.inl ⟨hxa, by_contra fun h => hG.1.2 ⟨hxa, h⟩⟩
          by_cases hxb : x = b
          · exact Or.inr (Or.inl ⟨hxb, by_contra fun h => hG.2 ⟨hxb, h⟩⟩)
          exact Or.inr (Or.inr ⟨⟨hxa, hxb⟩, hx⟩)
        · exact Or.inl ⟨rfl, hc⟩
        · exact Or.inr (Or.inl ⟨rfl, he⟩)
    rw [this]
    exact (isClosed_closure.union (finite_eq_and a _).isClosed).union
      (finite_eq_and b _).isClosed
  refine ⟨{u : HSpace a b | InV F U u}, hV, fun (u : HSpace a b) hu => (hyp' u).1 hu, ?_⟩
  exact (closure_minimal (fun (u : HSpace a b) hu => (hyp' u).2.1 hu) hC').trans
    fun (u : HSpace a b) hu => (hyp' u).2.2 hu

/-- If `X` is `T₁`, regular and `ω`-bounded, and `a ≠ b`, the list space is regular. -/
theorem regularSpace [T1Space X] [RegularSpace X] (hX : OmegaBounded X) (hab : a ≠ b) :
    RegularSpace (HSpace a b) := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x s hs => ?_
  obtain ⟨U, hUs, hU, hxU⟩ := mem_nhds_iff.1 hs
  obtain ⟨V, hV, hxV, hVU⟩ := totallyCountablyNormal a b hX hab {x} (countable_singleton x)
    {x} isClosed_singleton subset_closure U hU (singleton_subset_iff.2 hxU)
  exact ⟨closure V, Filter.mem_of_superset (hV.mem_nhds (hxV rfl)) subset_closure, isClosed_closure,
    hVU.trans hUs⟩

end TopologyByExample.BardylaOsipov

end
end _Consolidated_003

-- Source: TbeOp3709/Plank.lean
section _Consolidated_004

/-!
# A deleted plank on which maps into a `T₁` space agree at the two edges

For a `T₁` space `R` we build a regular `T₁` `ω`-bounded space `Y` with two disjoint closed sets
`T`, `K` carrying non-trivial filters `FT ≤ 𝓟 T`, `FK ≤ 𝓟 K`, such that every continuous map
`Y → R` is eventually constant, with the same value, along `FT` and along `FK`
(`exists_plank`). This is the plank step of S. Bardyla and A. Osipov, *On regular κ-bounded
spaces admitting only constant continuous mappings into T₁ spaces of pseudo-character ≤ κ*
(arXiv:1912.10423, preprint), Lemmas 2–4, specialised to what the construction needs.

`Y` is the deleted plank `(M × N) \ {(⊤, ⊤)}` where `M`, `N` are complete linear orders with the
order topology whose top is not reached by small suprema (`SupLtTop`). Concretely `M`, `N` are
`λ + 1` and `ξ + 1` for the successor cardinals `λ = (|R| + ℵ₀)⁺` and `ξ = λ⁺`.

Departures from the paper (the agents' own simplifications, not claimed as new): the lemma that a
continuous map from `λ` to a `T₁` space of size `< λ` is eventually constant
(`eventually_const_of_continuous`) is proved without Fodor's lemma, by showing that at most one
fibre is unbounded (two disjoint closed unbounded sets would meet at the supremum of an
interleaved sequence) and then bounding all bounded fibres at once; and only `ω`-boundedness is
proved for the plank.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology Cardinal Order

namespace TopologyByExample.BardylaOsipov

section Generic

/-- In a complete lattice `M`, suprema of `ι`-indexed families below `⊤` stay below `⊤`. -/
def SupLtTop (M : Type*) [CompleteLattice M] (ι : Type*) : Prop :=
  ∀ b : ι → M, (∀ i, b i < ⊤) → ⨆ i, b i < ⊤

/-- In an order with a top, `⊤` is not the successor of any smaller element. -/
def TopIsLimit (M : Type*) [Preorder M] [OrderTop M] : Prop :=
  ∀ a : M, a < ⊤ → ∃ b, a < b ∧ b < ⊤

variable {M : Type*} [CompleteLinearOrder M]

/-- In a nontrivial complete linear order, `⊥` lies below `⊤`. -/
instance instNonemptyIioTop [Nontrivial M] : Nonempty (Iio (⊤ : M)) :=
  ⟨⟨⊥, bot_lt_top⟩⟩

/-- Countable sets below `⊤` have supremum below `⊤`. -/
theorem sSup_lt_top_of_countable [Nontrivial M] (hℕ : SupLtTop M ℕ) {S : Set M}
    (hS : S.Countable) (hS' : ∀ s ∈ S, s < ⊤) : sSup S < ⊤ := by
  rcases S.eq_empty_or_nonempty with rfl | hne
  · simp
  obtain ⟨f, rfl⟩ := hS.exists_eq_range hne
  rw [sSup_range]
  exact hℕ f fun n ↦ hS' _ ⟨n, rfl⟩

variable [TopologicalSpace M]

section OrderTop

variable [OrderTopology M]

/-- The points below `⊤` converge to `⊤`. -/
theorem tendsto_val_atTop (hlim : TopIsLimit M) :
    Tendsto (Subtype.val : Iio (⊤ : M) → M) atTop (𝓝 ⊤) := by
  rw [tendsto_order]
  refine ⟨fun a ha ↦ ?_, fun a ha ↦ (not_top_lt ha).elim⟩
  obtain ⟨b, hab, hb⟩ := hlim a ha
  exact (eventually_ge_atTop (⟨b, hb⟩ : Iio (⊤ : M))).mono fun x hx ↦ hab.trans_le hx

variable {R : Type*} [TopologicalSpace R] [T1Space R]

/-- Two values of a continuous map from `M \ {⊤}` into a `T₁` space whose fibres are both
cofinal in `M \ {⊤}` coincide: they are both the value at the supremum of an interleaved
sequence. -/
theorem eq_of_cofinal_fibres [Nontrivial M] (hℕ : SupLtTop M ℕ) {f : Iio (⊤ : M) → R}
    (hf : Continuous f) {r r' : R}
    (hr : ∀ a : M, a < ⊤ → ∃ x : Iio (⊤ : M), a < x ∧ f x = r)
    (hr' : ∀ a : M, a < ⊤ → ∃ x : Iio (⊤ : M), a < x ∧ f x = r') : r = r' := by
  choose u hu hfu using hr
  choose u' hu' hfu' using hr'
  let nxt : Iio (⊤ : M) → Iio (⊤ : M) × Iio (⊤ : M) := fun z ↦
    (u z z.property, u' (u z z.property) (u z z.property).property)
  let v : ℕ → Iio (⊤ : M) × Iio (⊤ : M) := fun n ↦
    Nat.rec (nxt ⟨⊥, bot_lt_top⟩) (fun _ p ↦ nxt p.2) n
  have h1 : ∀ n, ((v n).1 : M) < (v n).2 := fun n ↦ by
    cases n <;> exact hu' _ _
  have h2 : ∀ n, ((v n).2 : M) < (v (n + 1)).1 := fun n ↦ hu _ _
  have hr1 : ∀ n, f (v n).1 = r := fun n ↦ by cases n <;> exact hfu _ _
  have hr2 : ∀ n, f (v n).2 = r' := fun n ↦ by cases n <;> exact hfu' _ _
  let a : ℕ → M := fun n ↦ (v n).1
  let b : ℕ → M := fun n ↦ (v n).2
  have ha : Monotone a := (strictMono_nat_of_lt_succ fun n ↦ (h1 n).trans (h2 n)).monotone
  have hb : Monotone b :=
    (strictMono_nat_of_lt_succ fun n ↦ (h2 n).trans (h1 (n + 1))).monotone
  have hab : ⨆ n, a n = ⨆ n, b n :=
    le_antisymm (iSup_le fun n ↦ (h1 n).le.trans (le_iSup b n))
      (iSup_le fun n ↦ (h2 n).le.trans (le_iSup a (n + 1)))
  have hs : ⨆ n, a n < ⊤ := hℕ a fun n ↦ (v n).1.property
  have hs' : ⨆ n, b n < ⊤ := hab ▸ hs
  have ta : Tendsto (fun n ↦ (v n).1) atTop (𝓝 (⟨⨆ n, a n, hs⟩ : Iio (⊤ : M))) := by
    rw [tendsto_subtype_rng]
    exact tendsto_atTop_iSup ha
  have tb : Tendsto (fun n ↦ (v n).2) atTop (𝓝 (⟨⨆ n, b n, hs'⟩ : Iio (⊤ : M))) := by
    rw [tendsto_subtype_rng]
    exact tendsto_atTop_iSup hb
  have ea : r = f ⟨⨆ n, a n, hs⟩ := by
    refine tendsto_const_nhds_iff (l := (atTop : Filter ℕ)).mp ?_
    exact ((hf.tendsto _).comp ta).congr fun n ↦ hr1 n
  have eb : r' = f ⟨⨆ n, b n, hs'⟩ := by
    refine tendsto_const_nhds_iff (l := (atTop : Filter ℕ)).mp ?_
    exact ((hf.tendsto _).comp tb).congr fun n ↦ hr2 n
  rw [ea, eb]
  congr 2

/-- **Eventual constancy** (Bardyla–Osipov, Lemma 2, with the agents' simpler proof): a
continuous map from `M \ {⊤}` into a `T₁` space `R` is constant on a tail, provided countable and
`R`-indexed families below `⊤` have suprema below `⊤`. -/
theorem eventually_const_of_continuous [Nontrivial M] (hlim : TopIsLimit M)
    (hℕ : SupLtTop M ℕ) (hR : SupLtTop M R) {f : Iio (⊤ : M) → R} (hf : Continuous f) :
    ∃ y, ∀ᶠ x in atTop, f x = y := by
  have hβ : ∀ r : R, ∃ a : M, a < ⊤ ∧
      ((¬ ∀ a : M, a < ⊤ → ∃ x : Iio (⊤ : M), a < x ∧ f x = r) →
        ∀ x : Iio (⊤ : M), a < x → f x ≠ r) := by
    intro r
    by_cases h : ∀ a : M, a < ⊤ → ∃ x : Iio (⊤ : M), a < x ∧ f x = r
    · exact ⟨⊥, bot_lt_top, fun h' ↦ (h' h).elim⟩
    · push Not at h
      obtain ⟨a, ha, h⟩ := h
      exact ⟨a, ha, fun _ ↦ h⟩
  choose β hβ hβ' using hβ
  have hα : ⨆ r, β r < ⊤ := hR β hβ
  obtain ⟨c, hαc, hc⟩ := hlim _ hα
  have hcof : ∀ x : Iio (⊤ : M), ⨆ r, β r < x →
      ∀ a : M, a < ⊤ → ∃ z : Iio (⊤ : M), a < z ∧ f z = f x := by
    intro x hx
    by_contra h
    exact hβ' (f x) h x ((le_iSup β (f x)).trans_lt hx) rfl
  refine ⟨f ⟨c, hc⟩, eventually_atTop.2 ⟨⟨c, hc⟩, fun x hx ↦ ?_⟩⟩
  exact eq_of_cofinal_fibres hℕ hf (hcof x (hαc.trans_le hx)) (hcof _ hαc)

end OrderTop

/-! ### The deleted plank -/

variable (M) (N : Type*) [CompleteLinearOrder N] [TopologicalSpace N]

/-- The deleted plank `(M × N) \ {(⊤, ⊤)}`. -/
abbrev Plank : Type _ := {p : M × N // p ≠ (⊤, ⊤)}

/-- The top edge `{(x, ⊤) : x < ⊤}` of the plank. -/
def topEdge : Set (Plank M N) := {p | p.val.2 = ⊤}

/-- The right edge `{(⊤, η) : η < ⊤}` of the plank. -/
def rightEdge : Set (Plank M N) := {p | p.val.1 = ⊤}

variable {M N}

/-- The point `(x, η)` of the plank, for `x < ⊤`. -/
def colPt (x : Iio (⊤ : M)) (η : N) : Plank M N :=
  ⟨(x.val, η), fun h ↦ x.property.ne (congrArg Prod.fst h)⟩

/-- The point `(x, η)` of the plank, for `η < ⊤`. -/
def rowPt (η : Iio (⊤ : N)) (x : M) : Plank M N :=
  ⟨(x, η.val), fun h ↦ η.property.ne (congrArg Prod.snd h)⟩

/-- Vertical lines `η ↦ (x, η)` are continuous. -/
theorem continuous_colPt (x : Iio (⊤ : M)) : Continuous (colPt (N := N) x) :=
  (continuous_const.prodMk continuous_id).subtype_mk _

/-- Horizontal lines `x ↦ (x, η)` are continuous. -/
theorem continuous_rowPt (η : Iio (⊤ : N)) : Continuous (rowPt (M := M) η) :=
  (continuous_id.prodMk continuous_const).subtype_mk _

variable (M N)

/-- The filter on the top edge: `(x, ⊤)` as `x → ⊤`. -/
def topFilter : Filter (Plank M N) := map (fun x ↦ colPt x ⊤) atTop

/-- The filter on the right edge: `(⊤, η)` as `η → ⊤`. -/
def rightFilter : Filter (Plank M N) := map (fun η ↦ rowPt η ⊤) atTop

/-- The top edge is closed. -/
theorem isClosed_topEdge [OrderTopology N] : IsClosed (topEdge M N) :=
  isClosed_eq (continuous_snd.comp continuous_subtypeVal) continuous_const

/-- The right edge is closed. -/
theorem isClosed_rightEdge [OrderTopology M] : IsClosed (rightEdge M N) :=
  isClosed_eq (continuous_fst.comp continuous_subtypeVal) continuous_const

omit [TopologicalSpace M] [TopologicalSpace N] in
/-- The two edges are disjoint, since the corner is deleted. -/
theorem disjoint_topEdge_rightEdge : Disjoint (topEdge M N) (rightEdge M N) :=
  Set.disjoint_left.2 fun p h1 h2 ↦ p.property (Prod.ext h2 h1)

omit [TopologicalSpace M] [TopologicalSpace N] in
/-- The top filter lives on the top edge. -/
theorem topFilter_le : topFilter M N ≤ 𝓟 (topEdge M N) :=
  le_principal_iff.2 (mem_map.2 (univ_mem' fun _ ↦ rfl))

omit [TopologicalSpace M] [TopologicalSpace N] in
/-- The right filter lives on the right edge. -/
theorem rightFilter_le : rightFilter M N ≤ 𝓟 (rightEdge M N) :=
  le_principal_iff.2 (mem_map.2 (univ_mem' fun _ ↦ rfl))

/-- The top filter is non-trivial. -/
instance instNeBotTopFilter [Nontrivial M] : (topFilter M N).NeBot := map_neBot

/-- The right filter is non-trivial. -/
instance instNeBotRightFilter [Nontrivial N] : (rightFilter M N).NeBot := map_neBot

variable {M N} {R : Type*} [TopologicalSpace R] [T1Space R]

/-- **Maps on the plank** (Bardyla–Osipov, Lemma 3): a continuous map from the plank to a `T₁`
space `R` is eventually constant along the top edge and along the right edge, with the same
value. -/
theorem plank_eventually_eq [OrderTopology M] [OrderTopology N] [Nontrivial M] [Nontrivial N]
    (hlimM : TopIsLimit M) (hlimN : TopIsLimit N) (hMℕ : SupLtTop M ℕ) (hMR : SupLtTop M R)
    (hNR : SupLtTop N (Iio (⊤ : M) × R)) {g : Plank M N → R} (hg : Continuous g) :
    ∃ y, (∀ᶠ p in topFilter M N, g p = y) ∧ (∀ᶠ p in rightFilter M N, g p = y) := by
  obtain ⟨y, hy⟩ := eventually_const_of_continuous hlimM hMℕ hMR
    (hg.comp ((continuous_subtypeVal.prodMk continuous_const).subtype_mk _ :
      Continuous fun x : Iio (⊤ : M) ↦ colPt (N := N) x ⊤))
  obtain ⟨a0, ha0⟩ := eventually_atTop.1 hy
  have hμ : ∀ i : Iio (⊤ : M) × R, ∃ m : N, m < ⊤ ∧
      (g (colPt i.1 ⊤) ≠ i.2 → ∀ η, m < η → g (colPt i.1 η) ≠ i.2) := by
    intro i
    by_cases h : g (colPt i.1 ⊤) = i.2
    · exact ⟨⊥, bot_lt_top, fun h' ↦ (h' h).elim⟩
    have hmem : {η : N | g (colPt i.1 η) ≠ i.2} ∈ 𝓝 ⊤ :=
      (hg.comp (continuous_colPt i.1)).continuousAt.preimage_mem_nhds
        (isOpen_compl_singleton.mem_nhds h)
    obtain ⟨m, hm, hmU⟩ := (nhds_top_basis).mem_iff.1 hmem
    exact ⟨m, hm, fun _ η hη ↦ hmU hη⟩
  choose μ hμ hμ' using hμ
  have hμs : ⨆ i, μ i < ⊤ := hNR μ hμ
  have key : ∀ x : Iio (⊤ : M), a0 ≤ x → ∀ η, ⨆ i, μ i < η → g (colPt x η) = y := by
    intro x hx η hη
    by_contra hne
    have h0 : g (colPt x ⊤) = y := ha0 x hx
    exact hμ' (x, g (colPt x η)) (by rw [h0]; exact Ne.symm hne) η
      ((le_iSup μ _).trans_lt hη) rfl
  obtain ⟨η0, hμη0, hη0⟩ := hlimN _ hμs
  refine ⟨y, hy, eventually_map.2 (eventually_atTop.2 ⟨⟨η0, hη0⟩, fun η hη ↦ ?_⟩)⟩
  have hη' : ⨆ i, μ i < η := hμη0.trans_le hη
  have t : Tendsto (fun x : Iio (⊤ : M) ↦ g (rowPt η x.val)) atTop (𝓝 (g (rowPt η ⊤))) :=
    ((hg.comp (continuous_rowPt η)).tendsto ⊤).comp (tendsto_val_atTop hlimM)
  refine (tendsto_const_nhds_iff.mp (t.congr' ?_)).symm
  exact eventually_atTop.2 ⟨a0, fun x hx ↦ key x hx η hη'⟩

/-- **The plank is `ω`-bounded** (cf. Bardyla–Osipov, Corollary 1): a countable set has first
coordinates (below `⊤`) bounded by some `α < ⊤` and second coordinates bounded by some `β < ⊤`,
so it lies in the compact set `{x ≤ α} ∪ {η ≤ β}`, which misses the corner. -/
theorem omegaBounded_plank [OrderTopology M] [OrderTopology N] [Nontrivial M] [Nontrivial N]
    (hMℕ : SupLtTop M ℕ) (hNℕ : SupLtTop N ℕ) : OmegaBounded (Plank M N) := by
  intro S hS
  set α := sSup ((fun p : Plank M N ↦ p.val.1) '' S ∩ Iio ⊤)
  set β := sSup ((fun p : Plank M N ↦ p.val.2) '' S ∩ Iio ⊤)
  have hα : α < ⊤ := sSup_lt_top_of_countable hMℕ ((hS.image _).mono inter_subset_left)
    fun _ h ↦ h.2
  have hβ : β < ⊤ := sSup_lt_top_of_countable hNℕ ((hS.image _).mono inter_subset_left)
    fun _ h ↦ h.2
  let Q : Set (M × N) := {q | q.1 ≤ α} ∪ {q | q.2 ≤ β}
  have hQc : IsClosed Q :=
    (isClosed_le continuous_fst continuous_const).union
      (isClosed_le continuous_snd continuous_const)
  have hQ : IsCompact (Subtype.val ⁻¹' Q : Set (Plank M N)) := by
    refine Topology.IsEmbedding.subtypeVal.isInducing.isCompact_preimage' hQc.isCompact ?_
    rintro q hq
    refine ⟨⟨q, fun h ↦ ?_⟩, rfl⟩
    rcases hq with hq | hq
    · rw [h] at hq
      exact hα.not_ge hq
    · rw [h] at hq
      exact hβ.not_ge hq
  refine hQ.of_isClosed_subset isClosed_closure
    (closure_minimal (fun p hp ↦ ?_) (hQc.preimage continuous_subtypeVal))
  by_cases h1 : p.val.1 = ⊤
  · have h2 : p.val.2 ≠ ⊤ := fun h2 ↦ p.property (Prod.ext h1 h2)
    exact Or.inr (le_sSup ⟨⟨p, hp, rfl⟩, lt_top_iff_ne_top.2 h2⟩)
  · exact Or.inl (le_sSup ⟨⟨p, hp, rfl⟩, lt_top_iff_ne_top.2 h1⟩)

example [OrderTopology M] [OrderTopology N] : T1Space (Plank M N) := inferInstance
example [OrderTopology M] [OrderTopology N] : RegularSpace (Plank M N) := inferInstance

end Generic

/-! ### The concrete cardinals -/

section Concrete

attribute [local instance]
  WellFoundedLT.toOrderBot WellFoundedLT.conditionallyCompleteLinearOrderBot

/-- In the well-ordered type of a regular cardinal `κ`, families of fewer than `κ` points are
bounded above. -/
theorem bddAbove_range_toType {κ : Cardinal.{0}} (hκ : κ.IsRegular) {ι : Type} (hι : #ι < κ)
    (c : ι → κ.ord.ToType) : BddAbove (range c) := by
  by_contra h
  have hcof : IsCofinal (range c) := by
    intro x
    by_contra hx
    push Not at hx
    exact h ⟨x, fun y hy ↦ (hx y hy).le⟩
  have h1 := Order.cof_le hcof
  rw [Ordinal.cof_toType, hκ.cof_ord] at h1
  exact (h1.trans mk_range_le).not_gt hι

/-- The well-ordered type of a regular cardinal has no maximum. -/
theorem noMaxOrder_toType {κ : Cardinal.{0}} (hκ : κ.IsRegular) : NoMaxOrder κ.ord.ToType where
  exists_gt a := by
    by_contra! h
    have hc : Order.cof κ.ord.ToType = 1 := Order.cof_eq_one_iff.mpr ⟨a, h⟩
    rw [Ordinal.cof_toType, hκ.cof_ord] at hc
    exact (one_lt_aleph0.trans_le hκ.aleph0_le).ne' hc

variable {L : Type} [LinearOrder L] [WellFoundedLT L] [Nonempty L]

/-- Bounded families in `L` give `SupLtTop` in `WithTop L`. -/
theorem supLtTop_withTop {ι : Type} (h : ∀ c : ι → L, BddAbove (range c)) :
    SupLtTop (WithTop L) ι := by
  intro b hb
  choose c hc using fun i ↦ WithTop.ne_top_iff_exists.1 (hb i).ne
  obtain ⟨B, hB⟩ := h c
  refine (iSup_le fun i ↦ ?_).trans_lt (WithTop.coe_lt_top B)
  rw [← hc i]
  exact WithTop.coe_le_coe.2 (hB ⟨i, rfl⟩)

/-- If `L` has no maximum, `⊤` is a limit in `WithTop L`. -/
theorem topIsLimit_withTop [NoMaxOrder L] : TopIsLimit (WithTop L) := by
  intro a ha
  obtain ⟨x, rfl⟩ := WithTop.ne_top_iff_exists.1 ha.ne
  obtain ⟨y, hy⟩ := exists_gt x
  exact ⟨y, WithTop.coe_lt_coe.2 hy, WithTop.coe_lt_top y⟩

/-- `Iio ⊤` in `WithTop L` is no larger than `L`. -/
theorem mk_Iio_top_withTop_le : #(Iio (⊤ : WithTop L)) ≤ #L := by
  refine mk_le_of_surjective (f := fun x : L ↦ (⟨x, WithTop.coe_lt_top x⟩ : Iio (⊤ : WithTop L)))
    ?_
  rintro ⟨a, ha⟩
  obtain ⟨x, rfl⟩ := WithTop.ne_top_iff_exists.1 (ne_of_lt (show a < ⊤ from ha))
  exact ⟨x, rfl⟩

end Concrete

/-- **The plank** (Bardyla–Osipov, Lemmas 2–4, as needed here): for every `T₁` space `R` there is
a regular `T₁` `ω`-bounded space `Y` with disjoint closed sets `T`, `K` and non-trivial filters
`FT ≤ 𝓟 T`, `FK ≤ 𝓟 K` along which every continuous map `Y → R` is eventually equal to one and
the same value. `Y` is the deleted plank `(λ + 1) × (ξ + 1) \ {(λ, ξ)}` with
`λ = (|R| + ℵ₀)⁺` and `ξ = λ⁺`. -/
theorem exists_plank (R : Type) [TopologicalSpace R] [T1Space R] :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (T K : Set Y) (FT FK : Filter Y),
      T1Space Y ∧ RegularSpace Y ∧ OmegaBounded Y ∧ IsClosed T ∧ IsClosed K ∧ Disjoint T K ∧
      FT.NeBot ∧ FK.NeBot ∧ FT ≤ 𝓟 T ∧ FK ≤ 𝓟 K ∧
      ∀ g : Y → R, Continuous g → ∃ y, (∀ᶠ p in FT, g p = y) ∧ (∀ᶠ p in FK, g p = y) := by
  set κ₁ : Cardinal.{0} := succ (max #R ℵ₀)
  set κ₂ : Cardinal.{0} := succ κ₁
  have h₁ : κ₁.IsRegular := isRegular_succ (le_max_right _ _)
  have h₂ : κ₂.IsRegular := isRegular_succ h₁.aleph0_le
  have hR : #R < κ₁ := (le_max_left _ _).trans_lt (lt_succ _)
  have hℕ : #ℕ < κ₁ := by rw [mk_nat]; exact (le_max_right _ _).trans_lt (lt_succ _)
  have hℕ₂ : #ℕ < κ₂ := hℕ.trans (lt_succ _)
  have : Nonempty κ₁.ord.ToType := nonempty_ord_toType h₁.ne_zero
  have : Nonempty κ₂.ord.ToType := nonempty_ord_toType h₂.ne_zero
  have := noMaxOrder_toType h₁
  have := noMaxOrder_toType h₂
  let : OrderBot κ₁.ord.ToType := WellFoundedLT.toOrderBot _
  let : OrderBot κ₂.ord.ToType := WellFoundedLT.toOrderBot _
  let := WellFoundedLT.conditionallyCompleteLinearOrderBot κ₁.ord.ToType
  let := WellFoundedLT.conditionallyCompleteLinearOrderBot κ₂.ord.ToType
  let : TopologicalSpace (WithTop κ₁.ord.ToType) := Preorder.topology _
  let : TopologicalSpace (WithTop κ₂.ord.ToType) := Preorder.topology _
  have : OrderTopology (WithTop κ₁.ord.ToType) := ⟨rfl⟩
  have : OrderTopology (WithTop κ₂.ord.ToType) := ⟨rfl⟩
  have hNR : #(Iio (⊤ : WithTop κ₁.ord.ToType) × R) < κ₂ := by
    rw [mk_prod, lift_id, lift_id]
    refine lt_of_le_of_lt ?_ (lt_succ κ₁)
    calc #(Iio (⊤ : WithTop κ₁.ord.ToType)) * #R ≤ κ₁ * κ₁ :=
          mul_le_mul' (mk_Iio_top_withTop_le.trans (mk_ord_toType κ₁).le) hR.le
      _ = κ₁ := mul_eq_self h₁.aleph0_le
  refine ⟨Plank (WithTop κ₁.ord.ToType) (WithTop κ₂.ord.ToType), inferInstance, topEdge _ _,
    rightEdge _ _, topFilter _ _, rightFilter _ _, inferInstance, inferInstance,
    omegaBounded_plank (supLtTop_withTop (bddAbove_range_toType h₁ hℕ))
      (supLtTop_withTop (bddAbove_range_toType h₂ hℕ₂)),
    isClosed_topEdge _ _, isClosed_rightEdge _ _, disjoint_topEdge_rightEdge _ _, inferInstance,
    inferInstance, topFilter_le _ _, rightFilter_le _ _, fun g hg ↦ ?_⟩
  exact plank_eventually_eq topIsLimit_withTop topIsLimit_withTop
    (supLtTop_withTop (bddAbove_range_toType h₁ hℕ))
    (supLtTop_withTop (bddAbove_range_toType h₁ hR))
    (supLtTop_withTop (bddAbove_range_toType h₂ hNR)) hg

end TopologyByExample.BardylaOsipov

end
end
end _Consolidated_004

-- Source: TbeOp3709/Wallman.lean
section _Consolidated_005

/-!
# The Wallman `ω`-bounded extension

For a topological space `H`, `Wallman H` is the space of families `p` of subsets of `H` such that

* (W1) every member of `p` is closed;
* (W2) `∅ ∉ p`;
* (W3) `p` is closed under binary intersections;
* (W4) a closed set meeting every member of `p` belongs to `p`;
* (W5) `p` contains the closure of some countable set,

topologised by the sets `⟨U⟩ = {p | ∃ F ∈ p, F ⊆ U}` with `U` open, which form a basis.

Main results:

* `Wallman.instT1Space`: `Wallman H` is `T₁` (for every `H`);
* `Wallman.regularSpace`: `Wallman H` is regular when `H` is totally countably normal;
* `Wallman.instCountablyCompactSpace`: `Wallman H` is countably compact (more precisely,
  `Wallman.isCompact_setOf_closure_mem`: for countable `C ⊆ H` the points containing `closure C`
  form a compact set);
* `Wallman.embed`: for `T₁` spaces `H`, the map `x ↦ {F closed | x ∈ F}` is a continuous
  injection `H → Wallman H` with dense range.

This is the case `κ = ω` of the construction in §1 of S. Bardyla and A. Osipov, *On regular
κ-bounded spaces admitting only constant continuous mappings into T₁ spaces of pseudo-character
≤ κ* (arXiv:1912.10423, preprint), where the corresponding facts are their Propositions 1 and 3
(the direction used here). The space and the statements follow the paper; the proofs written
here are the agents' own reconstruction (the cover argument for compactness goes through
Alexander's subbasis theorem and Zorn's lemma). Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

universe u

namespace TopologyByExample.BardylaOsipov

variable (H : Type u) [TopologicalSpace H]

/-- A point of the Wallman `ω`-bounded extension: a family of closed sets (W1) not containing the
empty set (W2), closed under binary intersections (W3), maximal in the sense that a closed set
meeting every member is a member (W4), and containing the closure of a countable set (W5). -/
structure IsWallmanPoint (p : Set (Set H)) : Prop where
  /-- (W1) every member is closed. -/
  isClosed_of_mem : ∀ F ∈ p, IsClosed F
  /-- (W2) the empty set is not a member. -/
  empty_notMem : ∅ ∉ p
  /-- (W3) closure under binary intersections. -/
  inter_mem : ∀ F ∈ p, ∀ G ∈ p, F ∩ G ∈ p
  /-- (W4) a closed set meeting every member is a member. -/
  mem_of_forall_nonempty : ∀ G, IsClosed G → (∀ F ∈ p, (G ∩ F).Nonempty) → G ∈ p
  /-- (W5) some member is the closure of a countable set. -/
  exists_countable : ∃ C : Set H, C.Countable ∧ closure C ∈ p

/-- The underlying set of the Wallman `ω`-bounded extension of `H`. -/
def Wallman : Type u := {p : Set (Set H) // IsWallmanPoint H p}

variable {H}

namespace IsWallmanPoint

variable {p : Set (Set H)} (hp : IsWallmanPoint H p)
include hp

/-- Members of a Wallman point are nonempty. -/
theorem nonempty_of_mem {F : Set H} (hF : F ∈ p) : F.Nonempty :=
  ne_empty_iff_nonempty.1 fun h => hp.empty_notMem (h ▸ hF)

/-- A closed set outside a Wallman point misses some member. -/
theorem exists_disjoint_of_notMem {G : Set H} (hG : IsClosed G) (hGp : G ∉ p) :
    ∃ F ∈ p, G ∩ F = ∅ := by
  by_contra h
  push Not at h
  exact hGp (hp.mem_of_forall_nonempty G hG h)

/-- A Wallman point is upward closed among closed sets. -/
theorem mem_of_subset {F G : Set H} (hF : F ∈ p) (hG : IsClosed G) (hFG : F ⊆ G) : G ∈ p :=
  hp.mem_of_forall_nonempty G hG fun M hM =>
    (hp.nonempty_of_mem (hp.inter_mem F hF M hM)).mono (inter_subset_inter_left M hFG)

/-- The whole space belongs to every Wallman point. -/
theorem univ_mem : univ ∈ p := by
  obtain ⟨C, -, hC⟩ := hp.exists_countable
  exact hp.mem_of_subset hC isClosed_univ (subset_univ _)

/-- A Wallman point is closed under finite intersections. -/
theorem biInter_mem {ι : Type*} {s : Set ι} (hs : s.Finite) {f : ι → Set H}
    (hf : ∀ i ∈ s, f i ∈ p) : (⋂ i ∈ s, f i) ∈ p := by
  induction s, hs using Set.Finite.induction_on with
  | empty => simpa using hp.univ_mem
  | insert _ _ ih =>
    rw [biInter_insert]
    exact hp.inter_mem _ (hf _ (mem_insert _ _)) _
      (ih fun i hi => hf i (mem_insert_of_mem _ hi))

/-- Wallman points are pairwise incomparable: one contained in another is equal to it. -/
theorem eq_of_subset {q : Set (Set H)} (hq : IsWallmanPoint H q) (hpq : p ⊆ q) : p = q := by
  refine hpq.antisymm fun G hGq => ?_
  by_contra hGp
  obtain ⟨F, hFp, hGF⟩ := hp.exists_disjoint_of_notMem (hq.isClosed_of_mem G hGq) hGp
  exact hq.empty_notMem (hGF ▸ hq.inter_mem G hGq F (hpq hFp))

end IsWallmanPoint

namespace Wallman

/-- The basic set `⟨U⟩` of the points having a member inside `U`. -/
def basicOpen (U : Set H) : Set (Wallman H) := {p | ∃ F ∈ p.val, F ⊆ U}

variable (H) in
/-- The basis of the Wallman topology: the sets `⟨U⟩` for `U` open. -/
def basis : Set (Set (Wallman H)) := {s | ∃ U, IsOpen U ∧ s = basicOpen U}

/-- The Wallman topology, generated by the sets `⟨U⟩`, `U` open. -/
instance : TopologicalSpace (Wallman H) := generateFrom (basis H)

/-- `⟨·⟩` is monotone. -/
theorem basicOpen_mono {U V : Set H} (h : U ⊆ V) : basicOpen U ⊆ basicOpen V :=
  fun _ ⟨F, hF, hFU⟩ => ⟨F, hF, hFU.trans h⟩

/-- `⟨U ∩ V⟩ = ⟨U⟩ ∩ ⟨V⟩`. -/
theorem basicOpen_inter (U V : Set H) : basicOpen (U ∩ V) = basicOpen U ∩ basicOpen V := by
  refine Subset.antisymm (fun p ⟨F, hF, hFUV⟩ => ⟨⟨F, hF, hFUV.trans inter_subset_left⟩,
    ⟨F, hF, hFUV.trans inter_subset_right⟩⟩) ?_
  rintro p ⟨⟨F, hF, hFU⟩, ⟨G, hG, hGV⟩⟩
  exact ⟨F ∩ G, p.property.inter_mem F hF G hG, inter_subset_inter hFU hGV⟩

/-- `⟨univ⟩` is the whole space. -/
theorem basicOpen_univ : basicOpen (univ : Set H) = univ :=
  eq_univ_of_forall fun p => ⟨univ, p.property.univ_mem, subset_rfl⟩

/-- For `U` open, a point lies outside `⟨U⟩` exactly when it contains `Uᶜ`. -/
theorem notMem_basicOpen_iff {U : Set H} (hU : IsOpen U) {p : Wallman H} :
    p ∉ basicOpen U ↔ Uᶜ ∈ p.val := by
  constructor
  · intro h
    refine p.property.mem_of_forall_nonempty _ hU.isClosed_compl fun F hF => ?_
    by_contra hne
    exact h ⟨F, hF, fun x hx => by_contra fun hxU => hne ⟨x, hxU, hx⟩⟩
  · rintro h ⟨F, hF, hFU⟩
    refine p.property.empty_notMem ?_
    have := p.property.inter_mem _ h F hF
    have hUF : Uᶜ ∩ F = ∅ := eq_empty_iff_forall_notMem.2 fun x hx => hx.1 (hFU hx.2)
    rwa [hUF] at this

/-- The sets `⟨U⟩`, `U` open, form a basis of the Wallman topology. -/
theorem isTopologicalBasis : IsTopologicalBasis (basis H) where
  exists_subset_inter := by
    rintro _ ⟨U, hU, rfl⟩ _ ⟨V, hV, rfl⟩ p hp
    exact ⟨basicOpen (U ∩ V), ⟨U ∩ V, hU.inter hV, rfl⟩, by rwa [basicOpen_inter],
      (basicOpen_inter U V).subset⟩
  sUnion_eq := sUnion_eq_univ_iff.2 fun p =>
    ⟨basicOpen (univ : Set H), ⟨univ, isOpen_univ, rfl⟩, by rw [basicOpen_univ]; exact mem_univ p⟩
  eq_generateFrom := rfl

/-- `⟨U⟩` is open for `U` open. -/
theorem isOpen_basicOpen {U : Set H} (hU : IsOpen U) : IsOpen (basicOpen U) :=
  isTopologicalBasis.isOpen ⟨U, hU, rfl⟩

/-- For `G` closed, the points containing `G` form a closed set (its complement is `⟨Gᶜ⟩`). -/
theorem isClosed_setOf_mem {G : Set H} (hG : IsClosed G) :
    IsClosed {p : Wallman H | G ∈ p.val} := by
  have : {p : Wallman H | G ∈ p.val}ᶜ = basicOpen Gᶜ := by
    ext p
    rw [mem_compl_iff, mem_ofPred_eq, ← compl_compl G,
      ← notMem_basicOpen_iff hG.isOpen_compl, compl_compl, not_not]
  exact isOpen_compl_iff.1 (this ▸ isOpen_basicOpen hG.isOpen_compl)

/-- The Wallman extension is `T₁`. -/
instance instT1Space : T1Space (Wallman H) := by
  rw [t1Space_iff_exists_open]
  intro p q hpq
  have : ¬ p.val ⊆ q.val := fun h => hpq (Subtype.ext (p.property.eq_of_subset q.property h))
  obtain ⟨F, hFp, hFq⟩ := not_subset.1 this
  obtain ⟨G, hGq, hFG⟩ :=
    q.property.exists_disjoint_of_notMem (p.property.isClosed_of_mem F hFp) hFq
  have hG := q.property.isClosed_of_mem G hGq
  refine ⟨basicOpen Gᶜ, isOpen_basicOpen hG.isOpen_compl,
    ⟨F, hFp, subset_compl_iff_disjoint_right.2 (disjoint_iff_inter_eq_empty.2 hFG)⟩, ?_⟩
  rwa [notMem_basicOpen_iff hG.isOpen_compl, compl_compl]

/-- The Wallman extension of a totally countably normal space is regular. -/
theorem regularSpace (h : TotallyCountablyNormal H) : RegularSpace (Wallman H) := by
  refine .of_exists_mem_nhds_isClosed_subset fun p s hs => ?_
  obtain ⟨_, ⟨U, hU, rfl⟩, ⟨F, hFp, hFU⟩, hUs⟩ := isTopologicalBasis.mem_nhds_iff.1 hs
  obtain ⟨C, hC, hCp⟩ := p.property.exists_countable
  have hF' : F ∩ closure C ∈ p.val := p.property.inter_mem _ hFp _ hCp
  obtain ⟨V, hV, hFV, hVU⟩ := h C hC (F ∩ closure C)
    ((p.property.isClosed_of_mem F hFp).inter isClosed_closure) inter_subset_right U hU
    (inter_subset_left.trans hFU)
  refine ⟨{q | closure V ∈ q.val}, ?_, isClosed_setOf_mem isClosed_closure,
    fun q hq => hUs ⟨_, hq, hVU⟩⟩
  refine mem_of_superset ((isOpen_basicOpen hV).mem_nhds ⟨_, hF', hFV⟩) ?_
  rintro q ⟨G, hGq, hGV⟩
  exact q.property.mem_of_subset hGq isClosed_closure (hGV.trans subset_closure)

/-- For a countable set `C ⊆ H`, the points of the Wallman extension containing `closure C` form
a compact set. -/
theorem isCompact_setOf_closure_mem {C : Set H} (hC : C.Countable) :
    IsCompact {q : Wallman H | closure C ∈ q.val} := by
  refine isCompact_generateFrom rfl fun P hPB hcov => ?_
  by_contra hfin
  push Not at hfin
  set 𝒰 : Set (Set H) := {U | IsOpen U ∧ basicOpen U ∈ P} with h𝒰
  -- the closed sets `closure C` and `Uᶜ`, `U ∈ 𝒰`, have the finite intersection property
  have key : ∀ s ⊆ 𝒰, s.Finite → (closure C ∩ ⋂ U ∈ s, Uᶜ).Nonempty := by
    intro s hs hsf
    by_contra hne
    rw [not_nonempty_iff_eq_empty] at hne
    refine hfin (basicOpen '' s) (image_subset_iff.2 fun U hU => (hs hU).2) (hsf.image _) ?_
    intro q hq
    by_contra hq'
    have hc : ∀ U ∈ s, Uᶜ ∈ q.val := fun U hU =>
      (notMem_basicOpen_iff (hs hU).1).1 fun h => hq' ⟨_, mem_image_of_mem _ hU, h⟩
    have := q.property.inter_mem _ hq _ (q.property.biInter_mem hsf hc)
    rw [hne] at this
    exact q.property.empty_notMem this
  -- Zorn: extend to a maximal family of nonempty closed sets closed under intersections
  set S : Set (Set (Set H)) :=
    {m | (∀ M ∈ m, IsClosed M ∧ M.Nonempty) ∧ ∀ M ∈ m, ∀ N ∈ m, M ∩ N ∈ m} with hS
  set x0 : Set (Set H) := {A | ∃ s ⊆ 𝒰, s.Finite ∧ A = closure C ∩ ⋂ U ∈ s, Uᶜ} with hx0
  have hx0S : x0 ∈ S := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨s, hs, hsf, rfl⟩
      exact ⟨isClosed_closure.inter (isClosed_biInter fun U hU => (hs hU).1.isClosed_compl),
        key s hs hsf⟩
    · rintro _ ⟨s, hs, hsf, rfl⟩ _ ⟨t, ht, htf, rfl⟩
      refine ⟨s ∪ t, union_subset hs ht, hsf.union htf, ?_⟩
      rw [biInter_union]
      ext x
      simp only [mem_inter_iff]
      tauto
  obtain ⟨m, hxm, hmax⟩ := zorn_subset_nonempty S (fun c hcS hc _ =>
    ⟨⋃₀ c, ⟨fun M ⟨_, hm, hM⟩ => (hcS hm).1 M hM,
      fun M ⟨m₁, hm₁, hM⟩ N ⟨m₂, hm₂, hN⟩ => by
        rcases hc.total hm₁ hm₂ with h | h
        · exact ⟨m₂, hm₂, (hcS hm₂).2 _ (h hM) _ hN⟩
        · exact ⟨m₁, hm₁, (hcS hm₁).2 _ hM _ (h hN)⟩⟩,
      fun _ hs => subset_sUnion_of_mem hs⟩) x0 hx0S
  have hm := hmax.prop
  have hCm : closure C ∈ m := hxm ⟨∅, empty_subset _, finite_empty, by simp⟩
  have hW : IsWallmanPoint H m :=
    { isClosed_of_mem := fun M hM => (hm.1 M hM).1
      empty_notMem := fun h => not_nonempty_empty (hm.1 ∅ h).2
      inter_mem := hm.2
      mem_of_forall_nonempty := by
        intro G hG hGm
        have hm' : {N | IsClosed N ∧ ∃ M ∈ m, G ∩ M ⊆ N} ∈ S :=
          ⟨fun N ⟨hN, M, hM, hGMN⟩ => ⟨hN, (hGm M hM).mono hGMN⟩,
            fun N₁ ⟨h₁, M₁, hM₁, s₁⟩ N₂ ⟨h₂, M₂, hM₂, s₂⟩ =>
              ⟨h₁.inter h₂, M₁ ∩ M₂, hm.2 _ hM₁ _ hM₂,
                fun y hy => ⟨s₁ ⟨hy.1, hy.2.1⟩, s₂ ⟨hy.1, hy.2.2⟩⟩⟩⟩
        exact hmax.2 hm' (fun M hM => ⟨(hm.1 M hM).1, M, hM, inter_subset_right⟩)
          ⟨hG, _, hCm, inter_subset_left⟩
      exists_countable := ⟨C, hC, hCm⟩ }
  obtain ⟨t, htP, hqt⟩ := hcov (show (⟨m, hW⟩ : Wallman H) ∈ _ from hCm)
  obtain ⟨U, hU, rfl⟩ := hPB htP
  have hUm : Uᶜ ∈ m := hW.mem_of_subset
    (hxm ⟨{U}, singleton_subset_iff.2 ⟨hU, htP⟩, finite_singleton _, rfl⟩)
    hU.isClosed_compl (inter_subset_right.trans (biInter_subset_of_mem rfl))
  exact (notMem_basicOpen_iff hU).2 hUm hqt

/-- The Wallman extension is countably compact. -/
instance instCountablyCompactSpace : CountablyCompactSpace (Wallman H) := by
  rw [← isCountablyCompact_univ_iff, isCountablyCompact_iff_seq_clusterPt]
  intro x _
  choose C hC hCx using fun n => (x n).property.exists_countable
  have hK := isCompact_setOf_closure_mem (countable_iUnion hC)
  have hxK : ∀ n, x n ∈ {q : Wallman H | closure (⋃ n, C n) ∈ q.val} := fun n =>
    (x n).property.mem_of_subset (hCx n) isClosed_closure (closure_mono (subset_iUnion C n))
  obtain ⟨a, -, ha⟩ := hK.exists_clusterPt (f := map x atTop)
    (tendsto_principal.2 (Eventually.of_forall hxK))
  exact ⟨a, mem_univ a, ha⟩

/-- For `H` a `T₁` space and `x ∈ H`, the closed sets containing `x` form a Wallman point. -/
theorem isWallmanPoint_setOf_mem [T1Space H] (x : H) :
    IsWallmanPoint H {F | IsClosed F ∧ x ∈ F} where
  isClosed_of_mem _ hF := hF.1
  empty_notMem h := notMem_empty x h.2
  inter_mem _ hF _ hG := ⟨hF.1.inter hG.1, hF.2, hG.2⟩
  mem_of_forall_nonempty G hG h := by
    refine ⟨hG, ?_⟩
    obtain ⟨y, hyG, rfl⟩ := h {x} ⟨isClosed_singleton, rfl⟩
    exact hyG
  exists_countable := ⟨{x}, countable_singleton x, isClosed_closure, subset_closure rfl⟩

variable (H) in
/-- The canonical map `H → Wallman H`, `x ↦ {F closed | x ∈ F}`, for `H` a `T₁` space. -/
def embed [T1Space H] (x : H) : Wallman H := ⟨_, isWallmanPoint_setOf_mem x⟩

/-- The preimage of `⟨U⟩` under `embed` is `U`, for `U` open. -/
theorem embed_preimage_basicOpen [T1Space H] {U : Set H} :
    embed H ⁻¹' basicOpen U = U := by
  ext x
  exact ⟨fun ⟨_, ⟨_, hxF⟩, hFU⟩ => hFU hxF,
    fun hx => ⟨{x}, ⟨isClosed_singleton, rfl⟩, singleton_subset_iff.2 hx⟩⟩

/-- The canonical map `H → Wallman H` is continuous. -/
theorem continuous_embed [T1Space H] : Continuous (embed H) := by
  refine isTopologicalBasis.continuous_iff.2 ?_
  rintro _ ⟨U, hU, rfl⟩
  rwa [embed_preimage_basicOpen]

/-- The canonical map `H → Wallman H` is injective. -/
theorem embed_injective [T1Space H] : Function.Injective (embed H) := by
  intro x y hxy
  have : {x} ∈ (embed H y).val := hxy ▸ ⟨isClosed_singleton, rfl⟩
  exact this.2.symm

/-- The canonical map `H → Wallman H` has dense range. -/
theorem denseRange_embed [T1Space H] : DenseRange (embed H) := by
  refine isTopologicalBasis.dense_iff.2 ?_
  rintro _ ⟨U, hU, rfl⟩ ⟨p, F, hFp, hFU⟩
  obtain ⟨x, hx⟩ := p.property.nonempty_of_mem hFp
  exact ⟨embed H x, ⟨{x}, ⟨isClosed_singleton, rfl⟩, singleton_subset_iff.2 (hFU hx)⟩, x, rfl⟩

end Wallman

end TopologyByExample.BardylaOsipov

end
end _Consolidated_005

-- Source: TbeOp3948/Strong.lean
section _Consolidated_006

/-!
# Neither division jointly continuous

van Douwen's question (Pearl (ed.), *Problems from Topology Proceedings*, Topology Atlas 2003,
Contributed Problems L5(2)) may also be read as asking that *neither* division be jointly
continuous. The quasigroup `G` of the construction file has a jointly continuous right division,
so we pass to the product of `G` with its opposite quasigroup (where `x ∘ y = y * x`). On the
product all operations act componentwise; in the opposite quasigroup the two divisions trade
places, so each division of the product has a component that restricts to the left division of
`G` along an embedded slice, and neither is jointly continuous.

The construction was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on
this problem, and checked by the agents and by Lean. Not claimed as new. Not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3948

/-- The multiplication of `G` times its opposite quasigroup. -/
noncomputable def mul₂ (p q : G × G) : G × G := (mul p.1 q.1, mul q.2 p.2)

/-- The left division of `G` times its opposite quasigroup. -/
noncomputable def ldiv₂ (p q : G × G) : G × G := (ldiv p.1 q.1, rdiv q.2 p.2)

/-- The right division of `G` times its opposite quasigroup. -/
noncomputable def rdiv₂ (p q : G × G) : G × G := (rdiv p.1 q.1, ldiv q.2 p.2)

/-- There is a Hausdorff quasigroup with jointly continuous multiplication and separately
continuous divisions, neither of which is jointly continuous. -/
theorem neither_div_jointly_continuous :
    ∃ (G : Type) (_ : TopologicalSpace G) (mul ldiv rdiv : G → G → G),
      T2Space G ∧
      Continuous (fun p : G × G => mul p.1 p.2) ∧
      (∀ a, Continuous (fun b => ldiv a b) ∧ Continuous (fun b => ldiv b a)) ∧
      (∀ a, Continuous (fun b => rdiv a b) ∧ Continuous (fun b => rdiv b a)) ∧
      (∀ a b, mul (rdiv a b) b = a ∧ ∀ x, mul x b = a → x = rdiv a b) ∧
      (∀ a b, mul b (ldiv b a) = a ∧ ∀ x, mul b x = a → x = ldiv b a) ∧
      ¬ Continuous (fun p : G × G => ldiv p.1 p.2) ∧
      ¬ Continuous (fun p : G × G => rdiv p.1 p.2) := by
  have hr : ∀ a : G, Continuous (fun b => rdiv a b) :=
    fun a => continuous_rdiv.comp (Continuous.prodMk_right a)
  have hl : ∀ a : G, Continuous (fun b => rdiv b a) :=
    fun a => continuous_rdiv.comp (Continuous.prodMk_left a)
  refine ⟨G × G, inferInstance, mul₂, ldiv₂, rdiv₂, inferInstance, ?_, fun a => ⟨?_, ?_⟩,
    fun a => ⟨?_, ?_⟩, fun a b => ⟨?_, fun x h => ?_⟩, fun a b => ⟨?_, fun x h => ?_⟩, ?_, ?_⟩
  · exact (continuous_mul'.comp (by fun_prop :
        Continuous fun p : (G × G) × (G × G) => (p.1.1, p.2.1))).prodMk
      (continuous_mul'.comp (by fun_prop :
        Continuous fun p : (G × G) × (G × G) => (p.2.2, p.1.2)))
  · exact ((continuous_ldiv_right a.1).comp continuous_fst).prodMk
      ((hl a.2).comp continuous_snd)
  · exact ((continuous_ldiv_left a.1).comp continuous_fst).prodMk
      ((hr a.2).comp continuous_snd)
  · exact ((hr a.1).comp continuous_fst).prodMk ((continuous_ldiv_left a.2).comp continuous_snd)
  · exact ((hl a.1).comp continuous_fst).prodMk ((continuous_ldiv_right a.2).comp continuous_snd)
  · simp only [mul₂, rdiv₂, mul_rdiv, mul_ldiv]
  · subst h
    exact Prod.ext (eq_rdiv_of_mul_eq rfl) (eq_ldiv_of_mul_eq rfl)
  · simp only [mul₂, ldiv₂, mul_rdiv, mul_ldiv]
  · subst h
    exact Prod.ext (eq_ldiv_of_mul_eq rfl) (eq_rdiv_of_mul_eq rfl)
  · intro hc
    obtain ⟨z⟩ : Nonempty G := inferInstance
    exact not_continuous_ldiv (continuous_fst.comp (hc.comp
      (by fun_prop : Continuous fun p : G × G => (((p.1, z) : G × G), ((p.2, z) : G × G)))))
  · intro hc
    obtain ⟨z⟩ : Nonempty G := inferInstance
    exact not_continuous_ldiv (continuous_snd.comp (hc.comp
      (by fun_prop : Continuous fun p : G × G => (((z, p.2) : G × G), ((z, p.1) : G × G)))))

end TopologyByExample.OpenProblems.Solutions.TbeOp3948

end
end _Consolidated_006

-- Source: TbeOp3190/Stage.lean
section _Consolidated_007

/-!
# One stage of the construction

Given a code `c` and a dense set `A ⊆ ℝ` (the part of the space built so far), `stage` produces a
`G_δ` set `G ⊇ A` and a countable set `T` disjoint from `A` such that `c` is not good for any
`X ⊋ A` with `X ⊆ G`, `X` disjoint from `T` and `ℚ ⊆ range c.d ⊆ X`. There are four cases:
a point of `range c.d` outside `A` is put into `T`; a trace of `A` encoded outside the target set,
or two traces of `A` with the same code, survive in `X` after extending the functions to a
`G_δ` set; and if the encoding is injective on the traces of `A`, the trace of
`t ↦ 1 / (t - x)` for a point `x ∈ X \ A` is a trace of `A` but not of `X`.

In the last case Krupski's proof cites a proposition of Marciszewski for the existence of such a
trace; here it is obtained directly from the pole of `t ↦ 1 / (t - x)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3190

/-- A function continuous on a dense subset of `ℝ` agrees there with a function continuous on a
`G_δ` superset. -/
theorem exists_gdelta_extension {A : Set ℝ} (hA : Dense A) {h : ℝ → ℝ}
    (hh : ContinuousOn h A) :
    ∃ G : Set ℝ, IsGδ G ∧ A ⊆ G ∧ ∃ g : ℝ → ℝ, ContinuousOn g G ∧ EqOn g h A := by
  classical
  obtain ⟨G, hG, hAG, g, hg, hgh⟩ := TbeOp4000.extend_dense_to_gdelta hA (A.domRestrict h)
    (continuousOn_iff_continuous_domRestrict.mp hh)
  refine ⟨G, hG, hAG, fun t ↦ if ht : t ∈ G then g ⟨t, ht⟩ else 0, ?_, ?_⟩
  · rw [continuousOn_iff_continuous_domRestrict]
    convert hg using 1
    funext t
    simp [t.property]
  · intro t ht
    simp only [hAG ht, dite_true]
    exact hgh ⟨t, ht⟩

/-- No function continuous on a set containing `x` and the rationals equals `1 / (q - x)` at
every rational `q`. -/
theorem not_continuousOn_pole {X : Set ℝ} {x : ℝ} (hx : x ∈ X)
    (hQ : range ((↑) : ℚ → ℝ) ⊆ X) {h : ℝ → ℝ} (hh : ContinuousOn h X)
    (hq : ∀ q : ℚ, h q = 1 / ((q : ℝ) - x)) : False := by
  obtain ⟨δ, hδ, H⟩ := Metric.continuousWithinAt_iff.mp (hh x hx) 1 one_pos
  set r : ℝ := min δ (1 / (|h x| + 1)) with hr
  have hr0 : 0 < r := lt_min hδ (by positivity)
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (lt_add_of_pos_right x hr0)
  have hpos : 0 < (q : ℝ) - x := sub_pos.mpr hq1
  have hlt : (q : ℝ) - x < r := by linarith
  have hdist : dist (q : ℝ) x < δ := by
    rw [Real.dist_eq, abs_of_pos hpos]; exact hlt.trans_le (min_le_left _ _)
  have h1 := H (hQ ⟨q, rfl⟩) hdist
  rw [Real.dist_eq, hq q] at h1
  have hsmall : (q : ℝ) - x < 1 / (|h x| + 1) := hlt.trans_le (min_le_right _ _)
  have hbig : |h x| + 1 < 1 / ((q : ℝ) - x) := by
    rw [lt_div_iff₀ hpos]
    rw [lt_div_iff₀ (by positivity)] at hsmall
    linarith
  have := (abs_lt.mp h1).2
  linarith [le_abs_self (h x)]

/-- A function continuous on `X` gives a trace of `X`. -/
theorem mem_traces {X : Set ℝ} {h : ℝ → ℝ} (hh : ContinuousOn h X) (d : ℕ → ℝ) :
    h ∘ d ∈ traces X d := ⟨h, hh, rfl⟩

/-- A trace of a dense set `A` with all its points in `A` remains a trace of every `X` inside a
suitable `G_δ` superset of `A`. -/
theorem exists_gdelta_trace {A : Set ℝ} (hA : Dense A) {d : ℕ → ℝ} (hd : range d ⊆ A)
    {z : ℕ → ℝ} (hz : z ∈ traces A d) :
    ∃ G : Set ℝ, IsGδ G ∧ A ⊆ G ∧ ∀ X, X ⊆ G → z ∈ traces X d := by
  obtain ⟨h, hh, rfl⟩ := hz
  obtain ⟨G, hG, hAG, g, hg, hgh⟩ := exists_gdelta_extension hA hh
  refine ⟨G, hG, hAG, fun X hX ↦ ⟨g, hg.mono hX, ?_⟩⟩
  funext n
  exact hgh (hd ⟨n, rfl⟩)

/-- One stage of the construction: a `G_δ` set and a countable forbidden set defeating a code
for every proper enlargement of a dense set. -/
theorem stage (c : Code) {A : Set ℝ} (hA : Dense A) :
    ∃ G T : Set ℝ, IsGδ G ∧ A ⊆ G ∧ T.Countable ∧ Disjoint A T ∧
      ∀ X : Set ℝ, A ⊆ X → X ⊆ G → Disjoint X T → (∃ x ∈ X, x ∉ A) →
        range c.d ⊆ X → range ((↑) : ℚ → ℝ) ⊆ range c.d → ¬ Good c X := by
  by_cases hd : range c.d ⊆ A
  swap
  · -- A point of `range c.d` outside `A` is forbidden.
    obtain ⟨y, hy, hyA⟩ := not_subset.mp hd
    refine ⟨univ, {y}, IsGδ.univ, subset_univ _, countable_singleton y,
      disjoint_singleton_right.mpr hyA, fun X _ _ hXT _ hdX _ _ ↦ ?_⟩
    exact disjoint_singleton_right.mp hXT (hdX hy)
  by_cases hB : ∃ z ∈ traces A c.d, c.enc z ∉ c.S
  · -- A trace encoded outside the target set survives.
    obtain ⟨z, hz, hzS⟩ := hB
    obtain ⟨G, hG, hAG, hzG⟩ := exists_gdelta_trace hA hd hz
    refine ⟨G, ∅, hG, hAG, countable_empty, disjoint_empty _,
      fun X _ hXG _ _ _ _ hgood ↦ hzS ?_⟩
    rw [← hgood.2]
    exact ⟨z, hzG X hXG, rfl⟩
  push Not at hB
  by_cases hC : InjOn c.enc (traces A c.d)
  · -- The encoding is injective: use a function with a pole at a new point.
    refine ⟨univ, ∅, IsGδ.univ, subset_univ _, countable_empty, disjoint_empty _,
      fun X hAX _ _ hnew hdX hQ hgood ↦ ?_⟩
    obtain ⟨x, hxX, hxA⟩ := hnew
    let p : ℝ → ℝ := fun t ↦ 1 / (t - x)
    have hp : ContinuousOn p A := by
      refine continuousOn_const.div (continuousOn_id.sub continuousOn_const) ?_
      intro t ht
      exact sub_ne_zero.mpr fun he ↦ hxA (he ▸ ht)
    have hg : p ∘ c.d ∈ traces A c.d := mem_traces hp c.d
    have hgS := hB _ hg
    rw [← hgood.2] at hgS
    obtain ⟨z, hz, hze⟩ := hgS
    have hzA : z ∈ traces A c.d := traces_anti hAX c.d hz
    have hzg : z = p ∘ c.d := hC hzA hg hze
    obtain ⟨h, hh, hhz⟩ := hz
    refine not_continuousOn_pole hxX (hQ.trans hdX) hh fun q ↦ ?_
    obtain ⟨n, hn⟩ := hQ ⟨q, rfl⟩
    have := congrFun (hhz.trans hzg) n
    simp only [Function.comp_apply, hn] at this
    exact this
  · -- Two traces with the same code survive.
    simp only [InjOn, not_forall] at hC
    obtain ⟨z₁, hz₁, z₂, hz₂, he, hne⟩ := hC
    obtain ⟨G₁, hG₁, hAG₁, hz₁G⟩ := exists_gdelta_trace hA hd hz₁
    obtain ⟨G₂, hG₂, hAG₂, hz₂G⟩ := exists_gdelta_trace hA hd hz₂
    refine ⟨G₁ ∩ G₂, ∅, hG₁.inter hG₂, subset_inter hAG₁ hAG₂, countable_empty,
      disjoint_empty _, fun X _ hXG _ _ _ _ hgood ↦ hne ?_⟩
    exact hgood.1 (hz₁G X (hXG.trans inter_subset_left))
      (hz₂G X (hXG.trans inter_subset_right)) he

end TopologyByExample.OpenProblems.Solutions.TbeOp3190

end
end _Consolidated_007

-- Source: TbeOp4041/WedgeSpace.lean
section _Consolidated_008

/-!
# Topology on a finite wedge

The three copies embed as coordinate axes in a finite power. Compactness shows
that a set is open precisely when all three inverse images are open.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section
noncomputable section
open Set Function Topology TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.TbeOp4041.Wedge

variable {X : Type} (p : X)

/-- The space of three copies of a pointed space joined at their base points. -/
def Space := Nodes p

/-- The embedding coordinates on the finite wedge. -/
def coords : Space p → Fin 3 → X
  | none, _ => p
  | some (j, a), i => if i = j then a.val else p

theorem coords_put (i j : Fin 3) (x : X) :
    coords p (put p i x) j = if j = i then x else p := by
  classical
  by_cases h : x = p <;> simp [put, coords, h]

theorem coords_injective : Injective (coords p) := by
  intro u v h
  obtain ⟨i, a, rfl⟩ := exists_put (p := p) u
  obtain ⟨j, b, rfl⟩ := exists_put (p := p) v
  apply put_eq.mpr
  have hi := congrFun h i
  have hj := congrFun h j
  by_cases hij : i = j
  · subst j
    exact ⟨by simpa [coords_put] using hi, Or.inl rfl⟩
  · have ha : a = p := by simpa [coords_put, hij] using hi
    have hb : p = b := by simpa [coords_put, Ne.symm hij] using hj
    exact ⟨ha.trans hb, Or.inr ha⟩

variable [TopologicalSpace X]

instance : TopologicalSpace (Space p) := TopologicalSpace.induced (coords p) inferInstance

theorem coords_embedding : IsEmbedding (coords p) := (coords_injective p).isEmbedding_induced

instance [T2Space X] : T2Space (Space p) := (coords_embedding p).t2Space

instance [MetrizableSpace X] : MetrizableSpace (Space p) := (coords_embedding p).metrizableSpace

/-- Inclusion of one branch in the finite wedge. -/
def branch (i : Fin 3) (x : X) : Space p := put p i x

theorem continuous_put (i : Fin 3) : Continuous (branch p i) := by
  apply (coords_embedding p).continuous_iff.mpr
  apply continuous_pi
  intro j
  change Continuous (fun x => coords p (put p i x) j)
  by_cases h : j = i
  · simp only [coords_put, ite_eq_left h]
    fun_prop
  · simp only [coords_put, ite_eq_right h]
    fun_prop

/-- Parameterization of the wedge by its three branches. -/
def branchMap (q : Fin 3 × X) : Space p := put p q.1 q.2

theorem continuous_branchMap : Continuous (branchMap p) :=
  continuous_prod_of_discrete_left.mpr (continuous_put p)

omit [TopologicalSpace X] in
theorem surjective_branchMap : Surjective (branchMap p) := by
  intro z
  obtain ⟨i, a, ha⟩ := exists_put (p := p) z
  exact ⟨(i, a), ha⟩

instance [CompactSpace X] : CompactSpace (Space p) :=
  (surjective_branchMap p).compactSpace (continuous_branchMap p)

instance [Nontrivial X] : Nontrivial (Space p) :=
  Function.Injective.nontrivial (f := fun x : X => (put p 0 x : Space p))
    (fun _ _ h => (put_eq.mp h).1)

theorem quotient_branchMap [CompactSpace X] [T2Space X] : IsQuotientMap (branchMap p) :=
  IsQuotientMap.of_surjective_continuous (surjective_branchMap p) (continuous_branchMap p)

theorem isOpen_wedge_iff [CompactSpace X] [T2Space X] (S : Set (Space p)) :
    IsOpen S ↔ ∀ i, IsOpen ((fun x => (put p i x : Space p)) ⁻¹' S) := by
  constructor
  · exact fun h i => h.preimage (continuous_put p i)
  · intro h
    rw [← (quotient_branchMap p).isOpen_preimage]
    have heq : branchMap p ⁻¹' S =
        ⋃ i : Fin 3, ({i} : Set (Fin 3)) ×ˢ ((fun x => (put p i x : Space p)) ⁻¹' S) := by
      ext q
      simp [branchMap]; rfl
    rw [heq]
    exact isOpen_iUnion fun i => (isOpen_discrete _).prod (h i)

end TopologyByExample.OpenProblems.Solutions.TbeOp4041.Wedge

end
end
end _Consolidated_008

-- Source: TbeOp4200/Cardinals.lean
section _Consolidated_009

/-!
# Cardinal arithmetic for TBE-OP-4200

For `κ = #(K R)`, the cardinal of the disjoint union of the iterated power-set tower above
`R ⊕ ℕ`, we prove `ℵ₀ ≤ κ`, `#R < κ` and `κ ^ ℵ₀ = 2 ^ κ` (`mk_seq_eq`); by König's theorem
`#R` is below the cofinality of `κ ^ ℵ₀` (`mk_lt_cof`), and the family indexing `fam` has at
most `κ ^ ℵ₀` members (`mk_index_le`).

We also prove a Bernstein-type partition (`exists_partition`): given at most `#X` subsets of an
infinite type `X`, there is a map `Z : X → ℤ` each of whose fibres meets every one of the given
sets of full cardinality in a set of full cardinality. This follows Lemma 1 of H. Brandenburg and
A. Mysior, *For every Hausdorff space Y there exists a non-trivial Moore space on which all
continuous functions into Y are constant*, Pacific J. Math. 111 (1984) 1–8, and is proved here
through an injective choice of representatives. The choice of `κ` as the cardinal of the union of
an iterated power-set tower is the agents' own and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.BrandenburgMysior

variable (R : Type)

/-- The cardinal of `K R` is infinite. -/
theorem aleph0_le_mk_K : ℵ₀ ≤ #(K R) := by
  have h : Function.Injective fun n : ℕ => (⟨0, Sum.inr n⟩ : K R) := by
    intro a b hab
    exact Sum.inr_injective (eq_of_heq (Sigma.mk.inj (hab : (⟨0, Sum.inr a⟩ : Σ n, Tower R n) =
      ⟨0, Sum.inr b⟩)).2)
  calc ℵ₀ = #ℕ := mk_nat.symm
    _ ≤ #(K R) := mk_le_of_injective h

/-- The cardinal of `R` is below that of `K R`. -/
theorem mk_lt_mk_K : #R < #(K R) := by
  have h1 : #R ≤ #(Tower R 0) := mk_le_of_injective (f := fun r : R => (Sum.inl r : R ⊕ ℕ))
    Sum.inl_injective
  have h2 : #(Set (Tower R 0)) ≤ #(K R) :=
    mk_le_of_injective (f := fun s : Set (Tower R 0) => (⟨1, s⟩ : K R)) (by
      intro a b hab
      exact eq_of_heq (Sigma.mk.inj (hab : (⟨1, a⟩ : Σ n, Tower R n) = ⟨1, b⟩)).2)
  calc #R ≤ #(Tower R 0) := h1
    _ < 2 ^ #(Tower R 0) := cantor _
    _ = #(Set (Tower R 0)) := mk_set.symm
    _ ≤ #(K R) := h2

/-- The slices of a set of `K R`, one at each level, read as a sequence in `K R`. -/
def slices (A : Set (K R)) : ℕ → K R := fun j => ⟨j + 1, {t : Tower R j | ⟨j, t⟩ ∈ A}⟩

/-- A set of `K R` is determined by its slices. -/
theorem slices_injective : Function.Injective (slices R) := by
  intro A B hAB
  ext ⟨j, t⟩
  have h0 : (⟨j + 1, {t : Tower R j | ⟨j, t⟩ ∈ A}⟩ : Σ n, Tower R n) =
      ⟨j + 1, {t : Tower R j | ⟨j, t⟩ ∈ B}⟩ := congrFun hAB j
  have h : ({t : Tower R j | ⟨j, t⟩ ∈ A} : Set (Tower R j)) = {t | ⟨j, t⟩ ∈ B} :=
    eq_of_heq (Sigma.mk.inj h0).2
  exact Set.ext_iff.mp h t

/-- κ^ℵ₀ = 2^κ for κ = #(K R). -/
theorem mk_seq_eq : #(ℕ → K R) = 2 ^ #(K R) := by
  apply le_antisymm
  · rw [← power_def]
    calc #(K R) ^ #ℕ ≤ (2 ^ #(K R)) ^ ℵ₀ := by
          rw [mk_nat]; exact power_le_power_right (cantor _).le
      _ = 2 ^ #(K R) := by rw [← power_mul, mul_aleph0_eq (aleph0_le_mk_K R)]
  · rw [← mk_set]
    exact mk_le_of_injective (slices_injective R)

/-- The type of sequences in `K R` is infinite. -/
theorem aleph0_le_mk_seq : ℵ₀ ≤ #(ℕ → K R) := by
  rw [mk_seq_eq]
  exact (aleph0_le_mk_K R).trans (cantor _).le

/-- König: the target is below the cofinality. -/
theorem mk_lt_cof : #R < (#(ℕ → K R)).ord.cof := by
  rw [mk_seq_eq]
  exact (mk_lt_mk_K R).trans (lt_cof_ord_power (aleph0_le_mk_K R) one_lt_two)

/-- The index family of `fam` is not too large. -/
theorem mk_index_le : #(R → ℕ → Set (List (K R))) ≤ #(ℕ → K R) := by
  have hK := aleph0_le_mk_K R
  have : Infinite (K R) := infinite_iff.mpr hK
  rw [mk_seq_eq, ← power_def, ← power_def, mk_set, mk_list_eq_mk, mk_nat, ← power_mul,
    ← power_mul]
  apply power_le_power_left two_ne_zero
  calc #(K R) * (ℵ₀ * #R) ≤ #(K R) * #(K R) := by
        rw [← mul_assoc, mul_aleph0_eq hK]; exact mul_le_mul' le_rfl (mk_lt_mk_K R).le
    _ = #(K R) := mul_eq_self hK

/-- Lemma 1 (Bernstein-type partition). -/
theorem exists_partition {X I : Type} (hX : ℵ₀ ≤ #X) (G : I → Set X) (hI : #I ≤ #X) :
    ∃ Z : X → ℤ, ∀ i, #(G i) = #X → ∀ l : ℤ, #(↥(G i ∩ Z ⁻¹' {l})) = #X := by
  classical
  let J := {i // #(G i) = #X} × X × ℤ
  have hJ : #J ≤ #(NovakRecursion.Index #X) := by
    rw [mk_ord_toType]
    simp only [J, mk_prod, lift_id, mk_int]
    calc #{i // #(G i) = #X} * (#X * ℵ₀) ≤ #X * (#X * #X) :=
          mul_le_mul' (mk_subtype_le _ |>.trans hI) (mul_le_mul' le_rfl hX)
      _ = #X := by rw [mul_eq_self hX, mul_eq_self hX]
  obtain ⟨e⟩ := (le_def _ _).1 hJ
  let C : NovakRecursion.Index #X → Set X := fun a =>
    if hh : ∃ j, e j = a then G hh.choose.1.val else univ
  have hCe : ∀ j, C (e j) = G j.1.val := by
    intro j
    have hh : ∃ j', e j' = e j := ⟨j, rfl⟩
    simp only [C]
    rw [dite_eq_left_of_eq_true (eq_true hh)]
    exact congrArg (fun j' : J => G j'.1.val) (e.injective hh.choose_spec)
  have hC : ∀ a, #X ≤ #(C a) := by
    intro a
    by_cases hh : ∃ j, e j = a
    · obtain ⟨j, rfl⟩ := hh
      rw [hCe]
      exact j.1.property.ge
    · simp only [C]
      split_ifs
      rw [mk_univ]
  let h : J → X := fun j => NovakRecursion.points #X hX id C hC (e j)
  have hinj : Function.Injective h :=
    (NovakRecursion.points_injective #X hX id C hC).comp e.injective
  have hmem : ∀ j, h j ∈ G j.1.val := by
    intro j
    rw [← hCe]
    exact (NovakRecursion.points_spec #X hX id C hC (e j)).1
  let Z : X → ℤ := fun x => if hx : ∃ j, h j = x then hx.choose.2.2 else 0
  have hZ : ∀ j, Z (h j) = j.2.2 := by
    intro j
    have hx : ∃ j', h j' = h j := ⟨j, rfl⟩
    simp only [Z]
    rw [dite_eq_left_of_eq_true (eq_true hx)]
    exact congrArg (fun j' : J => j'.2.2) (hinj hx.choose_spec)
  refine ⟨Z, fun i hi l => le_antisymm (mk_set_le _) ?_⟩
  let φ : X → ↥(G i ∩ Z ⁻¹' {l}) := fun x =>
    ⟨h (⟨i, hi⟩, x, l), hmem (⟨i, hi⟩, x, l), by simp only [mem_preimage, hZ, mem_singleton_iff]⟩
  refine mk_le_of_injective (f := φ) ?_
  intro x y hxy
  have := hinj (a₁ := (⟨i, hi⟩, x, l)) (a₂ := (⟨i, hi⟩, y, l)) (congrArg Subtype.val hxy)
  exact congrArg (fun p : J => p.2.1) this

end TopologyByExample.BrandenburgMysior

end
end _Consolidated_009

-- Source: TbeOp4268/Basic.lean
section _Consolidated_010

/-!
# A non-normal space of scattered height two separating countable closed sets

The points are row vertices `row α` and column vertices `col β` (`α, β < ω₁`) and cells
`cell α β`. Cells are isolated. A neighbourhood of `row α` must contain the cells `cell α β` for
all `β` in a left neighbourhood `(t, α)` of `α`, and a neighbourhood of `col β` must contain the
cells `cell α β` for all large enough `α`. (A row with `α` zero or a successor is isolated.)

The space is Hausdorff and has a basis of clopen sets. Its nonisolated points are vertices, so
they form a discrete set of cardinality at most `ℵ₁`, and the column vertices are not isolated.
The closed sets of rows and of columns cannot be separated: closing off a choice of column
neighbourhoods gives a limit ordinal `α` at which the row neighbourhood meets them. A countable
closed set lies in a clopen set containing only countably many vertices, and there the countable
separation lemma
`TopologyByExample.OpenProblems.Solutions.TbeOp4268.exists_open_separation_of_countable`
applies.

This answers Question 3 of L. Ludwig in E. Pearl (ed.), *Problems from Topology Proceedings*,
Topology Atlas, 2003, Oxford 2000 problems, p. 157, with `λ = ℵ₁`. The construction was proposed
by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and checked by
the agents and by Lean. Not claimed as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Order
open scoped Ordinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4268

/-- The points of the space: row vertices, column vertices and cells. -/
inductive Pt : Type
  /-- The row vertex with index `α`. -/
  | row (α : OmegaOne)
  /-- The column vertex with index `β`. -/
  | col (β : OmegaOne)
  /-- The isolated cell in row `α` and column `β`. -/
  | cell (α β : OmegaOne)

namespace Pt

/-- `U` is a neighbourhood of the point `x`, in the sense defining the topology. -/
def Good : Pt → Set Pt → Prop
  | row α, U => ∀ᶠ β in 𝓝[<] α, cell α β ∈ U
  | col β, U => ∀ᶠ α in atTop, cell α β ∈ U
  | cell _ _, _ => True

/-- A superset of a neighbourhood is a neighbourhood. -/
theorem Good.mono {x : Pt} {U V : Set Pt} (h : Good x U) (hUV : U ⊆ V) : Good x V := by
  cases x with
  | row α => exact Eventually.mono (p := fun β ↦ cell α β ∈ U) h fun _ hb ↦ hUV hb
  | col β => exact Eventually.mono (p := fun α ↦ cell α β ∈ U) h fun _ ha ↦ hUV ha
  | cell _ _ => trivial

/-- The intersection of two neighbourhoods is a neighbourhood. -/
theorem Good.inter {x : Pt} {U V : Set Pt} (hU : Good x U) (hV : Good x V) : Good x (U ∩ V) := by
  cases x with
  | row α => exact Eventually.and (p := fun β ↦ cell α β ∈ U) hU hV
  | col β => exact Eventually.and (p := fun α ↦ cell α β ∈ U) hU hV
  | cell _ _ => trivial

/-- The topology: a set is open when it is a neighbourhood of each of its points. -/
instance : TopologicalSpace Pt where
  IsOpen U := ∀ x ∈ U, Good x U
  isOpen_univ x _ := by
    cases x with
    | row α => exact Eventually.of_forall fun _ ↦ mem_univ _
    | col β => exact Eventually.of_forall fun _ ↦ mem_univ _
    | cell _ _ => trivial
  isOpen_inter U V hU hV x hx := (hU x hx.1).inter (hV x hx.2)
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hUS, hxU⟩ := mem_sUnion.1 hx
    exact (hS U hUS x hxU).mono (subset_sUnion_of_mem hUS)

/-- A set is open when it is a neighbourhood of each of its points. -/
theorem isOpen_iff {U : Set Pt} : IsOpen U ↔ ∀ x ∈ U, Good x U := Iff.rfl

/-! ### Filters on the indices -/

/-- The complement of a point is a left neighbourhood of `α` in the filter `𝓝[<] α`. -/
theorem compl_singleton_mem_nhdsLT (α β : OmegaOne) : ({β}ᶜ : Set OmegaOne) ∈ 𝓝[<] α := by
  by_cases h : β < α
  · exact mem_of_superset (Ioo_mem_nhdsLT h) fun _ hx ↦ ne_of_gt hx.1
  · exact mem_of_superset self_mem_nhdsWithin fun _ hx ↦ ne_of_lt (lt_of_lt_of_le hx (not_lt.1 h))

/-- The complement of a point is eventually large. -/
theorem compl_singleton_mem_atTop (α : OmegaOne) : ({α}ᶜ : Set OmegaOne) ∈ atTop :=
  mem_of_superset (Ioi_mem_atTop α) fun _ hx ↦ ne_of_gt hx

/-! ### Clopen sets -/

/-- Cells are isolated. -/
theorem isOpen_singleton_cell (α β : OmegaOne) : IsOpen ({cell α β} : Set Pt) := by
  intro x hx
  rw [mem_singleton_iff] at hx
  subst hx
  trivial

/-- Points are closed. -/
theorem isOpen_compl_singleton (y : Pt) : IsOpen ({y}ᶜ : Set Pt) := by
  intro x hx
  cases x with
  | row α =>
    cases y with
    | cell a b =>
      exact Eventually.mono (p := fun β ↦ β ∈ ({b}ᶜ : Set OmegaOne))
        (compl_singleton_mem_nhdsLT α b) fun β hβ h ↦ hβ (cell.inj h).2
    | _ => exact Eventually.of_forall fun β h ↦ Pt.noConfusion h
  | col β =>
    cases y with
    | cell a b =>
      exact Eventually.mono (p := fun α ↦ α ∈ ({a}ᶜ : Set OmegaOne))
        (compl_singleton_mem_atTop a) fun α hα h ↦ hα (cell.inj h).1
    | _ => exact Eventually.of_forall fun α h ↦ Pt.noConfusion h
  | cell _ _ => trivial

/-- The space is `T₁`. -/
instance : T1Space Pt :=
  ⟨fun y ↦ isOpen_compl_iff.1 (isOpen_compl_singleton y)⟩

/-- The row set over `T`: the row vertex `row α` and the cells `cell α β` with `β ∈ T`. -/
def rowSet (α : OmegaOne) (T : Set OmegaOne) : Set Pt :=
  {x | x = row α ∨ ∃ β ∈ T, x = cell α β}

/-- The column set over `T`: the column vertex `col β` and the cells `cell α β` with `α ∈ T`. -/
def colSet (β : OmegaOne) (T : Set OmegaOne) : Set Pt :=
  {x | x = col β ∨ ∃ α ∈ T, x = cell α β}

/-- Membership of a cell in a row set. -/
theorem cell_mem_rowSet {α a b : OmegaOne} {T : Set OmegaOne} :
    cell a b ∈ rowSet α T ↔ a = α ∧ b ∈ T := by
  simp [rowSet, and_comm]

/-- Membership of a cell in a column set. -/
theorem cell_mem_colSet {β a b : OmegaOne} {T : Set OmegaOne} :
    cell a b ∈ colSet β T ↔ b = β ∧ a ∈ T := by
  simp only [colSet, mem_ofPred_eq, reduceCtorEq, false_or, cell.injEq]
  constructor
  · rintro ⟨_, h, rfl, rfl⟩
    exact ⟨rfl, h⟩
  · rintro ⟨rfl, h⟩
    exact ⟨a, h, rfl, rfl⟩

/-- A row set over a left neighbourhood of `α` is clopen. -/
theorem isClopen_rowSet {α : OmegaOne} {T : Set OmegaOne} (hT : T ∈ 𝓝[<] α) :
    IsClopen (rowSet α T) := by
  refine ⟨isOpen_compl_iff.1 ?_, ?_⟩
  · intro x hx
    cases x with
    | row a =>
      have ha : a ≠ α := fun h ↦ hx (Or.inl (by rw [h]))
      exact Eventually.of_forall fun β h ↦ ha (cell_mem_rowSet.1 h).1
    | col b =>
      exact Eventually.mono (p := fun a ↦ a ∈ ({α}ᶜ : Set OmegaOne))
        (compl_singleton_mem_atTop α) fun a ha h ↦ ha (cell_mem_rowSet.1 h).1
    | cell _ _ => trivial
  · intro x hx
    cases x with
    | row a =>
      have ha : a = α := by simpa [rowSet] using hx
      subst ha
      exact Eventually.mono (p := fun β ↦ β ∈ T) hT fun β hβ ↦ cell_mem_rowSet.2 ⟨rfl, hβ⟩
    | col b => simp [rowSet] at hx
    | cell _ _ => trivial

/-- A column set over a final segment is clopen. -/
theorem isClopen_colSet {β : OmegaOne} {T : Set OmegaOne} (hT : T ∈ atTop) :
    IsClopen (colSet β T) := by
  refine ⟨isOpen_compl_iff.1 ?_, ?_⟩
  · intro x hx
    cases x with
    | row a =>
      exact Eventually.mono (p := fun b ↦ b ∈ ({β}ᶜ : Set OmegaOne))
        (compl_singleton_mem_nhdsLT a β) fun b hb h ↦ hb (cell_mem_colSet.1 h).1
    | col b =>
      have hb : b ≠ β := fun h ↦ hx (Or.inl (by rw [h]))
      exact Eventually.of_forall fun a h ↦ hb (cell_mem_colSet.1 h).1
    | cell _ _ => trivial
  · intro x hx
    cases x with
    | row a => simp [colSet] at hx
    | col b =>
      have hb : b = β := by simpa [colSet] using hx
      subst hb
      exact Eventually.mono (p := fun a ↦ a ∈ T) hT fun a ha ↦ cell_mem_colSet.2 ⟨rfl, ha⟩
    | cell _ _ => trivial

/-- Every point has arbitrarily small clopen neighbourhoods. -/
theorem exists_isClopen_subset (x : Pt) (U : Set Pt) (hU : IsOpen U) (hx : x ∈ U) :
    ∃ W, IsClopen W ∧ x ∈ W ∧ W ⊆ U := by
  have hg := hU x hx
  cases x with
  | row α =>
    refine ⟨rowSet α {β | cell α β ∈ U}, isClopen_rowSet hg, Or.inl rfl, ?_⟩
    rintro y (rfl | ⟨β, hβ, rfl⟩)
    · exact hx
    · exact hβ
  | col β =>
    refine ⟨colSet β {α | cell α β ∈ U}, isClopen_colSet hg, Or.inl rfl, ?_⟩
    rintro y (rfl | ⟨α, hα, rfl⟩)
    · exact hx
    · exact hα
  | cell α β =>
    exact ⟨{cell α β}, ⟨isClosed_singleton, isOpen_singleton_cell α β⟩, rfl,
      singleton_subset_iff.2 hx⟩

/-- The space is Hausdorff. -/
instance : T2Space Pt := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨W, hW, hxW, hWy⟩ := exists_isClopen_subset x {y}ᶜ (isOpen_compl_singleton y) hxy
  exact ⟨W, Wᶜ, hW.isOpen, hW.compl.isOpen, hxW, fun h ↦ hWy h rfl, disjoint_compl_right⟩

/-! ### The nonisolated points -/

/-- The column vertices are not isolated. -/
theorem not_isOpen_singleton_col (β : OmegaOne) : ¬ IsOpen ({col β} : Set Pt) := by
  intro h
  obtain ⟨α, hα⟩ := (h (col β) rfl : ∀ᶠ α in atTop, cell α β ∈ ({col β} : Set Pt)).exists
  exact Pt.noConfusion (mem_singleton_iff.1 hα)

/-- The nonisolated points are vertices. -/
theorem mem_range_of_not_isOpen {x : Pt} (hx : ¬ IsOpen ({x} : Set Pt)) :
    x ∈ range (Sum.elim row col) := by
  cases x with
  | row α => exact ⟨Sum.inl α, rfl⟩
  | col β => exact ⟨Sum.inr β, rfl⟩
  | cell α β => exact absurd (isOpen_singleton_cell α β) hx

/-- The nonisolated points form a discrete set. -/
theorem isDiscrete_nonIso : IsDiscrete {x : Pt | ¬ IsOpen ({x} : Set Pt)} := by
  refine ⟨discreteTopology_iff_isOpen_singleton.2 fun ⟨x, hx⟩ ↦ ?_⟩
  rw [isOpen_induced_iff]
  obtain ⟨v, rfl⟩ := mem_range_of_not_isOpen hx
  cases v with
  | inl α =>
    refine ⟨rowSet α univ, (isClopen_rowSet univ_mem).isOpen, ?_⟩
    ext ⟨y, hy⟩
    simp only [mem_preimage, mem_singleton_iff, Subtype.mk.injEq, Sum.elim_inl]
    refine ⟨?_, fun h ↦ Or.inl h⟩
    rintro (h | ⟨β, -, rfl⟩)
    · exact h
    · exact absurd (isOpen_singleton_cell α β) hy
  | inr β =>
    refine ⟨colSet β univ, (isClopen_colSet univ_mem).isOpen, ?_⟩
    ext ⟨y, hy⟩
    simp only [mem_preimage, mem_singleton_iff, Subtype.mk.injEq, Sum.elim_inr]
    refine ⟨?_, fun h ↦ Or.inl h⟩
    rintro (h | ⟨α, -, rfl⟩)
    · exact h
    · exact absurd (isOpen_singleton_cell α β) hy

/-- There are `ℵ₁` countable ordinals. -/
theorem mk_omegaOne : Cardinal.mk OmegaOne = Cardinal.aleph 1 := by
  change Cardinal.mk (ω₁ : Ordinal.{0}).ToType = _
  rw [Cardinal.mk_toType, Ordinal.card_omega]

/-- There are at most `ℵ₁` nonisolated points. -/
theorem mk_nonIso_le : Cardinal.mk {x : Pt | ¬ IsOpen ({x} : Set Pt)} ≤ Cardinal.aleph 1 := by
  calc Cardinal.mk {x : Pt | ¬ IsOpen ({x} : Set Pt)}
      ≤ Cardinal.mk (range (Sum.elim row col)) :=
        Cardinal.mk_le_mk_of_subset fun _ hx ↦ mem_range_of_not_isOpen hx
    _ ≤ Cardinal.mk (OmegaOne ⊕ OmegaOne) := Cardinal.mk_range_le
    _ = Cardinal.aleph 1 := by
        rw [Cardinal.mk_sum, Cardinal.lift_id, mk_omegaOne]
        exact Cardinal.add_eq_self (Cardinal.aleph0_le_aleph 1)

/-! ### Non-normality -/

/-- The row vertices form a closed set. -/
theorem isClosed_rows : IsClosed {x : Pt | ∃ α, x = row α} := by
  refine isOpen_compl_iff.1 fun x hx ↦ ?_
  cases x with
  | row α => exact absurd ⟨α, rfl⟩ hx
  | col β => exact Eventually.of_forall fun α ⟨_, h⟩ ↦ Pt.noConfusion h
  | cell _ _ => trivial

/-- The column vertices form a closed set. -/
theorem isClosed_cols : IsClosed {x : Pt | ∃ β, x = col β} := by
  refine isOpen_compl_iff.1 fun x hx ↦ ?_
  cases x with
  | row α => exact Eventually.of_forall fun β ⟨_, h⟩ ↦ Pt.noConfusion h
  | col β => exact absurd ⟨β, rfl⟩ hx
  | cell _ _ => trivial

/-- Closing off: given `s : ω₁ → ω₁`, a countable ordinal above `g` and above `s β` for every
`β ≤ g`. -/
theorem exists_next (s : OmegaOne → OmegaOne) (g : OmegaOne) :
    ∃ b, g < b ∧ ∀ β ≤ g, s β < b := by
  obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable (((OmegaOne.countable_Iic g).image s).insert g)
  exact ⟨succ c, (hc (mem_insert _ _)).trans_lt (lt_succ c),
    fun β hβ ↦ (hc (mem_insert_of_mem _ (mem_image_of_mem s hβ))).trans_lt (lt_succ c)⟩

/-- The space is not normal: the closed sets of rows and of columns cannot be separated. -/
theorem not_normalSpace : ¬ NormalSpace Pt := by
  intro hN
  obtain ⟨U, V, hU, hV, hCU, hRV, hUV⟩ :=
    normal_separation isClosed_cols isClosed_rows (by
      rw [disjoint_left]
      rintro x ⟨β, rfl⟩ ⟨α, h⟩
      exact Pt.noConfusion h)
  have hs : ∀ β, ∃ s, ∀ α, s ≤ α → cell α β ∈ U := fun β ↦
    eventually_atTop.1 (hU (col β) (hCU ⟨β, rfl⟩))
  choose s hs using hs
  choose next hnext using exists_next s
  let γ : ℕ → OmegaOne := fun n ↦ next^[n] ⊥
  have hγ : ∀ n, γ (n + 1) = next (γ n) := fun n ↦ Function.iterate_succ_apply' next n ⊥
  have hbdd : BddAbove (range γ) := OmegaOne.bddAbove_of_countable (countable_range γ)
  let α := ⨆ n, γ n
  have hlt : ∀ n, γ n < α := fun n ↦
    ((hγ n).symm ▸ (hnext (γ n)).1 : γ n < γ (n + 1)).trans_le (le_ciSup hbdd (n + 1))
  have hrow : ∀ᶠ β in 𝓝[<] α, cell α β ∈ V := hV (row α) (hRV ⟨α, rfl⟩)
  obtain ⟨t, ht, htV⟩ := (mem_nhdsLT_iff_exists_Ioo_subset' (hlt 0)).1 hrow
  obtain ⟨n, hn⟩ := (lt_ciSup_iff hbdd).1 ht
  have hcV : cell α (γ n) ∈ V := htV ⟨hn, hlt n⟩
  have hsα : s (γ n) ≤ α :=
    ((hγ n).symm ▸ (hnext (γ n)).2 (γ n) le_rfl : s (γ n) < γ (n + 1)).le.trans
      (le_ciSup hbdd (n + 1))
  exact disjoint_left.1 hUV (hs (γ n) α hsα) hcV

/-! ### Separating countable closed sets -/

/-- The index of a point: its row or column, and for a cell the smaller of the two. -/
noncomputable def rank : Pt → OmegaOne
  | row α => α
  | col β => β
  | cell α β => min α β

/-- The points of index at most `γ` form a clopen set. -/
theorem isClopen_rank_le (γ : OmegaOne) : IsClopen {x : Pt | rank x ≤ γ} := by
  refine ⟨isOpen_compl_iff.1 fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · cases x with
    | row α =>
      have hα : γ < α := not_le.1 hx
      exact Eventually.mono (p := fun β ↦ β ∈ Ioo γ α) (Ioo_mem_nhdsLT hα)
        fun β hβ h ↦ (not_le.2 (lt_min hα hβ.1)) h
    | col β =>
      have hβ : γ < β := not_le.1 hx
      exact Eventually.mono (p := fun α ↦ α ∈ Ioi γ) (Ioi_mem_atTop γ)
        fun α hα h ↦ (not_le.2 (lt_min hα hβ)) h
    | cell _ _ => trivial
  · cases x with
    | row α => exact Eventually.of_forall fun β ↦ (min_le_left α β).trans hx
    | col β => exact Eventually.of_forall fun α ↦ (min_le_right α β).trans hx
    | cell _ _ => trivial

/-- Only countably many nonisolated points have index at most `γ`. -/
theorem countable_rank_le_nonIso (γ : OmegaOne) :
    ({x : Pt | rank x ≤ γ} ∩ {x | ¬ IsOpen ({x} : Set Pt)}).Countable := by
  refine (((OmegaOne.countable_Iic γ).image row).union
    ((OmegaOne.countable_Iic γ).image col)).mono ?_
  rintro x ⟨hr, hx⟩
  obtain ⟨v, rfl⟩ := mem_range_of_not_isOpen hx
  cases v with
  | inl α => exact Or.inl ⟨α, hr, rfl⟩
  | inr β => exact Or.inr ⟨β, hr, rfl⟩

/-- A countable closed set and a disjoint closed set have disjoint open neighbourhoods. -/
theorem exists_separation_of_countable {A B : Set Pt} (hAc : A.Countable) (hA : IsClosed A)
    (hB : IsClosed B) (hAB : Disjoint A B) :
    ∃ U V : Set Pt, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ Disjoint U V := by
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (hAc.image rank)
  set S := {x : Pt | rank x ≤ γ}
  have hS := isClopen_rank_le γ
  have hAS : A ⊆ S := fun x hx ↦ hγ (mem_image_of_mem rank hx)
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
    exists_open_separation_of_countable exists_isClopen_subset hA (hB.inter hS.isClosed)
      (hAB.mono_right inter_subset_left)
      ((countable_rank_le_nonIso γ).mono (inter_subset_inter_left _
        (union_subset hAS inter_subset_right)))
  refine ⟨U ∩ S, V ∪ Sᶜ, hU.inter hS.isOpen, hV.union hS.compl.isOpen,
    subset_inter hAU hAS, fun x hx ↦ ?_, ?_⟩
  · by_cases hxS : x ∈ S
    · exact Or.inl (hBV ⟨hx, hxS⟩)
    · exact Or.inr hxS
  · rw [disjoint_union_right]
    exact ⟨hUV.mono_left inter_subset_left, disjoint_compl_right.mono_left inter_subset_right⟩

end Pt

end TopologyByExample.OpenProblems.Solutions.TbeOp4268

end
end _Consolidated_010

-- Source: TbeOp4576/IntervalGroup.lean
section _Consolidated_011

/-!
# The group of increasing self-homeomorphisms of the unit interval

`IntervalGroup` is the group of order automorphisms of the unit interval `I = [0, 1]` (that is,
of increasing self-homeomorphisms of `I`) under composition, with the topology induced by the
compact-open topology of `C(I, I)`, through the injective group homomorphism into the
homeomorphism group `HomeoGroup I`. It is a Hausdorff topological group.

Since `I` is compact, the compact-open topology on `C(I, I)` is the topology of the supremum
metric; we record that every neighbourhood of the identity contains a ball for the supremum
distance to the identity map, and that these balls are open. We also give a constructor from a
continuous strictly increasing map fixing `0` and `1`. These are standard facts.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function unitInterval
open TopologyByExample.OpenProblems.Solutions.TbeOp4583

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4576

/-- The group of increasing self-homeomorphisms (order automorphisms) of the unit interval. -/
def IntervalGroup : Type := I ≃o I

namespace IntervalGroup

instance : Group IntervalGroup := inferInstanceAs (Group (I ≃o I))

instance : EquivLike IntervalGroup I I := inferInstanceAs (EquivLike (I ≃o I) I I)

/-- The underlying order isomorphism of an element of `IntervalGroup`. -/
def toOrderIso (g : IntervalGroup) : I ≃o I := g

/-- The underlying order isomorphism has the same underlying function. -/
@[simp]
theorem coe_toOrderIso (g : IntervalGroup) : ⇑g.toOrderIso = ⇑g := rfl

/-- Two elements with the same values are equal. -/
@[ext]
theorem ext {f g : IntervalGroup} (h : ∀ x, f x = g x) : f = g := DFunLike.ext f g h

/-- Multiplication is composition. -/
@[simp]
theorem mul_apply (f g : IntervalGroup) (x : I) : (f * g) x = f (g x) := rfl

/-- The identity element is the identity map. -/
@[simp]
theorem one_apply (x : I) : (1 : IntervalGroup) x = x := rfl

/-- The inverse undoes the map. -/
@[simp]
theorem inv_apply_self (g : IntervalGroup) (x : I) : g⁻¹ (g x) = x :=
  OrderIso.symm_apply_apply g.toOrderIso x

/-- The map undoes its inverse. -/
@[simp]
theorem apply_inv_self (g : IntervalGroup) (x : I) : g (g⁻¹ x) = x :=
  OrderIso.apply_symm_apply g.toOrderIso x

/-- Every element is strictly increasing. -/
theorem strictMono (g : IntervalGroup) : StrictMono g := g.toOrderIso.strictMono

/-- The inclusion into the homeomorphism group of `I`, as a group homomorphism. -/
def toHomeoGroup : IntervalGroup →* HomeoGroup I where
  toFun g := g.toOrderIso.toHomeomorph
  map_one' := Homeomorph.ext fun _ => rfl
  map_mul' _ _ := Homeomorph.ext fun _ => rfl

/-- The inclusion into the homeomorphism group does not change the underlying function. -/
@[simp]
theorem toHomeoGroup_apply (g : IntervalGroup) (x : I) : toHomeoGroup g x = g x := rfl

/-- The topology induced from the homeomorphism group (that is, the compact-open topology). -/
instance : TopologicalSpace IntervalGroup :=
  TopologicalSpace.induced toHomeoGroup inferInstance

/-- `IntervalGroup` is a topological group. -/
instance : IsTopologicalGroup IntervalGroup := isTopologicalGroup_induced toHomeoGroup

/-- The underlying continuous map of an element of `IntervalGroup`. -/
def toCM (g : IntervalGroup) : C(I, I) := (toHomeoGroup g).toContinuousMap

/-- The underlying continuous map has the same underlying function. -/
@[simp]
theorem coe_toCM (g : IntervalGroup) : ⇑g.toCM = ⇑g := rfl

/-- The identity element has the identity map as underlying continuous map. -/
@[simp]
theorem toCM_one : toCM 1 = ContinuousMap.id I := rfl

/-- The map to `C(I, I)` is continuous. -/
theorem continuous_toCM : Continuous toCM :=
  HomeoGroup.continuous_toContinuousMap.comp continuous_induced_dom

/-- The map to `C(I, I)` is injective. -/
theorem toCM_injective : Injective toCM := fun f g h =>
  ext fun x => by simpa using DFunLike.congr_fun h x

/-- The topology of `IntervalGroup` is induced by the map to `C(I, I)`. -/
theorem isEmbedding_toCM : Topology.IsEmbedding toCM :=
  ⟨⟨by
    change TopologicalSpace.induced toHomeoGroup
        (TopologicalSpace.induced HomeoGroup.toContinuousMap inferInstance) = _
    rw [induced_compose]
    rfl⟩, toCM_injective⟩

/-- `IntervalGroup` is Hausdorff. -/
instance : T2Space IntervalGroup := isEmbedding_toCM.t2Space

/-- The supremum distance to the identity controls each pointwise displacement. -/
theorem abs_sub_le_dist (g : IntervalGroup) (x : I) :
    |(g x : ℝ) - x| ≤ dist g.toCM (ContinuousMap.id I) := by
  have := ContinuousMap.dist_apply_le_dist (f := g.toCM) (g := ContinuousMap.id I) x
  rwa [Subtype.dist_eq, Real.dist_eq] at this

/-- A uniform bound on the pointwise displacement bounds the distance to the identity. -/
theorem dist_le_of_forall {g : IntervalGroup} {C : ℝ} (hC : 0 ≤ C)
    (h : ∀ x : I, |(g x : ℝ) - x| ≤ C) : dist g.toCM (ContinuousMap.id I) ≤ C := by
  refine (ContinuousMap.dist_le hC).2 fun x => ?_
  rw [Subtype.dist_eq, Real.dist_eq]
  exact h x

/-- The balls for the supremum distance to the identity are open. -/
theorem isOpen_ball (ε : ℝ) : IsOpen {g : IntervalGroup | dist g.toCM (ContinuousMap.id I) < ε} :=
  isOpen_lt (continuous_toCM.dist continuous_const) continuous_const

/-- The identity lies in every ball of positive radius around itself. -/
theorem one_mem_ball {ε : ℝ} (hε : 0 < ε) :
    (1 : IntervalGroup) ∈ {g : IntervalGroup | dist g.toCM (ContinuousMap.id I) < ε} := by
  simpa using hε

/-- Every open neighbourhood of the identity contains a ball for the supremum distance. -/
theorem exists_ball_subset {U : Set IntervalGroup} (hU : IsOpen U) (h1 : (1 : IntervalGroup) ∈ U) :
    ∃ δ > 0, ∀ g : IntervalGroup, dist g.toCM (ContinuousMap.id I) < δ → g ∈ U := by
  obtain ⟨s, hs, rfl⟩ := isEmbedding_toCM.isInducing.isOpen_iff.1 hU
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hs _ h1
  exact ⟨δ, hδ, fun g hg => hball hg⟩

/-- An element of `IntervalGroup` from a continuous strictly increasing map fixing `0`
and `1`. -/
noncomputable def mk (φ : I → I) (hc : Continuous φ) (hm : StrictMono φ) (h0 : φ 0 = 0)
    (h1 : φ 1 = 1) : IntervalGroup :=
  hm.orderIsoOfSurjective φ fun y => by
    have : y ∈ Icc (φ 0) (φ 1) := by
      rw [h0, h1]
      exact ⟨unitInterval.nonneg', unitInterval.le_one'⟩
    exact intermediate_value_univ 0 1 hc this

/-- `mk` does not change the underlying function. -/
@[simp]
theorem mk_apply (φ : I → I) (hc : Continuous φ) (hm : StrictMono φ) (h0 : φ 0 = 0)
    (h1 : φ 1 = 1) (x : I) : mk φ hc hm h0 h1 x = φ x := rfl

/-- An element of `IntervalGroup` from a continuous strictly increasing real function with
`F 0 = 0` and `F 1 = 1`, restricted to the unit interval. -/
noncomputable def ofReal (F : ℝ → ℝ) (hc : Continuous F) (hm : StrictMono F) (h0 : F 0 = 0)
    (h1 : F 1 = 1) : IntervalGroup :=
  mk (fun s => ⟨F s, h0 ▸ hm.monotone s.property.1, h1 ▸ hm.monotone s.property.2⟩)
    ((hc.comp continuous_subtypeVal).subtype_mk _)
    (fun _ _ h => hm h) (Subtype.ext h0) (Subtype.ext h1)

/-- `ofReal` does not change the underlying function. -/
@[simp]
theorem coe_ofReal_apply (F : ℝ → ℝ) (hc : Continuous F) (hm : StrictMono F) (h0 : F 0 = 0)
    (h1 : F 1 = 1) (x : I) : (ofReal F hc hm h0 h1 x : ℝ) = F x := rfl

end IntervalGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp4576

end
end _Consolidated_011

-- Source: TbeOp4583/Model.lean
section _Consolidated_012

/-!
# A model of the Möbius band and its edge

We realise the Möbius band as the image `Mob` of the unit square `I × I` under an explicit
polynomial map `mobiusMap : I × I → ℝ⁵`, whose fibres are exactly the Möbius identifications
`(0, t) ∼ (1, 1 - t)` (`mobiusMap_eq_iff`). The corestriction `mobQ : I × I → Mob` is then a
quotient map (`isQuotientMap_mobQ`), and `Mob` is compact and Hausdorff.

The open part `{(s, t) | 0 < s < 1, t < 1}` of the square embeds openly both in `Mob` and in the
closed half-plane `ℝ × [0, 1)`. Transporting the punctured-loop invariant (`PuncturedLoops`) along
these two open embeddings shows that the points `mobQ (s, 0)`, `0 < s < 1`, of the edge have the
invariant and the points `mobQ (s, t)`, `0 < s, t < 1`, do not. Hence the closure `edgeSet` of the
set of points with the invariant is a closed set, mapped onto itself by every homeomorphism of
`Mob`, containing every point `mobQ (s, 0)` and missing every point `mobQ (s, t)` with
`0 < s, t < 1`; in particular its complement is dense.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4583

/-- The Möbius identification on the unit square, exactly as in the catalogue statement. -/
def MobRel (p r : I × I) : Prop :=
  p = r ∨
    (p.1 = 0 ∧ r.1 = 1 ∧ (p.2 : ℝ) + (r.2 : ℝ) = 1) ∨
    (p.1 = 1 ∧ r.1 = 0 ∧ (p.2 : ℝ) + (r.2 : ℝ) = 1)

/-- A polynomial map `I × I → ℝ⁵` whose fibres are the Möbius identifications. -/
def mobiusMap (p : I × I) : ℝ × ℝ × ℝ × ℝ × ℝ :=
  ((p.1 : ℝ) * (1 - p.1), (2 * (p.1 : ℝ) - 1) * ((p.1 : ℝ) * (1 - p.1)),
    (1 - 2 * (p.1 : ℝ)) * ((p.2 : ℝ) - 1 / 2), ((p.2 : ℝ) - 1 / 2) ^ 2,
    (p.1 : ℝ) * (1 - p.1) * ((p.2 : ℝ) - 1 / 2))

/-- `mobiusMap` is continuous. -/
theorem continuous_mobiusMap : Continuous mobiusMap := by
  unfold mobiusMap
  fun_prop

/-- The fibres of `mobiusMap` are the Möbius identifications. -/
theorem mobiusMap_eq_iff (p r : I × I) : mobiusMap p = mobiusMap r ↔ MobRel p r := by
  obtain ⟨⟨s, hs0, hs1⟩, ⟨t, ht0, ht1⟩⟩ := p
  obtain ⟨⟨s', hs0', hs1'⟩, ⟨t', ht0', ht1'⟩⟩ := r
  simp only [mobiusMap, MobRel, Prod.mk.injEq, Subtype.mk.injEq, ← Set.Icc.coe_eq_zero,
    ← Set.Icc.coe_eq_one]
  constructor
  · rintro ⟨hA, hB, hC, hD, hE⟩
    have hA' : (s - s') * (1 - s - s') = 0 := by linear_combination hA
    by_cases hpos : 0 < s * (1 - s)
    · -- interior column: `s' = s` and then `t' = t`
      have hss : s = s' := by
        rw [← hA] at hB
        have := mul_right_cancel₀ hpos.ne' hB
        linarith
      subst hss
      have : t = t' := by
        have := mul_left_cancel₀ hpos.ne' hE
        linarith
      exact Or.inl ⟨rfl, this⟩
    · have h0 : s * (1 - s) = 0 := le_antisymm (not_lt.1 hpos) (by nlinarith)
      have h0' : s' * (1 - s') = 0 := hA ▸ h0
      rcases mul_eq_zero.1 h0 with h | h <;> rcases mul_eq_zero.1 h0' with h' | h'
      · subst h; subst h'
        exact Or.inl ⟨rfl, by linarith⟩
      · subst h
        have : s' = 1 := by linarith
        subst this
        exact Or.inr (Or.inl ⟨rfl, rfl, by linarith⟩)
      · have : s = 1 := by linarith
        subst this; subst h'
        exact Or.inr (Or.inr ⟨rfl, rfl, by linarith⟩)
      · have e1 : s = 1 := by linarith
        have e2 : s' = 1 := by linarith
        subst e1; subst e2
        exact Or.inl ⟨rfl, by linarith⟩
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl, h⟩ | ⟨rfl, rfl, h⟩)
    · exact ⟨rfl, rfl, rfl, rfl, rfl⟩
    · have : t' = 1 - t := by linarith
      subst this
      refine ⟨by ring, by ring, by ring, by ring, by ring⟩
    · have : t' = 1 - t := by linarith
      subst this
      refine ⟨by ring, by ring, by ring, by ring, by ring⟩

/-- The Möbius band, as the image of `mobiusMap`. -/
abbrev Mob : Type := Set.range mobiusMap

/-- The quotient map from the square onto the Möbius band. -/
def mobQ : I × I → Mob := Set.rangeFactorization mobiusMap

/-- `mobQ` is continuous. -/
theorem continuous_mobQ : Continuous mobQ :=
  continuous_mobiusMap.subtype_mk _

/-- `mobQ` is surjective. -/
theorem surjective_mobQ : Surjective mobQ := Set.rangeFactorization_surjective

/-- The Möbius band is compact. -/
instance : CompactSpace Mob :=
  isCompact_iff_compactSpace.1 (isCompact_range continuous_mobiusMap)

/-- `mobQ` is a quotient map. -/
theorem isQuotientMap_mobQ : IsQuotientMap mobQ :=
  Topology.IsQuotientMap.of_surjective_continuous (X := I × I) (Y := Mob) surjective_mobQ
    continuous_mobQ

/-- The fibres of `mobQ` are the Möbius identifications. -/
theorem mobQ_eq_iff (p r : I × I) : mobQ p = mobQ r ↔ MobRel p r := by
  rw [← mobiusMap_eq_iff]
  exact Subtype.ext_iff

/-- The open part of the square used as a chart: `0 < s < 1` and `t < 1`. -/
def chartSet : Set (I × I) := {p | 0 < (p.1 : ℝ) ∧ (p.1 : ℝ) < 1 ∧ (p.2 : ℝ) < 1}

/-- The chart set is open. -/
theorem isOpen_chartSet : IsOpen chartSet := by
  have h1 : Continuous fun p : I × I ↦ (p.1 : ℝ) := by fun_prop
  have h2 : Continuous fun p : I × I ↦ (p.2 : ℝ) := by fun_prop
  exact (isOpen_lt (continuous_const (y := (0 : ℝ))) h1).inter
    ((isOpen_lt h1 (continuous_const (y := (1 : ℝ)))).inter
      (isOpen_lt h2 (continuous_const (y := (1 : ℝ)))))

/-- The chart domain, as a type. -/
abbrev Chart : Type := chartSet

/-- Points of the chart set are identified only with themselves. -/
theorem mobQ_eq_iff_of_mem_chartSet {p r : I × I} (hp : p ∈ chartSet) :
    mobQ p = mobQ r ↔ p = r := by
  rw [mobQ_eq_iff]
  refine ⟨fun h ↦ ?_, fun h ↦ Or.inl h⟩
  rcases h with h | ⟨h, -⟩ | ⟨h, -⟩
  · exact h
  · exact absurd (congrArg Subtype.val h) (ne_of_gt hp.1)
  · exact absurd (congrArg Subtype.val h) (ne_of_lt hp.2.1)

/-- The chart into the Möbius band. -/
def chartMob (a : Chart) : Mob := mobQ a.val

/-- The chart into the Möbius band is an open embedding. -/
theorem isOpenEmbedding_chartMob : IsOpenEmbedding chartMob := by
  have hinj : Injective chartMob := fun a b h ↦
    Subtype.ext ((mobQ_eq_iff_of_mem_chartSet a.property).1 h)
  refine .of_continuous_injective_isOpenMap (continuous_mobQ.comp continuous_subtypeVal) hinj ?_
  intro V hV
  have hW : IsOpen (Subtype.val '' V : Set (I × I)) :=
    isOpen_chartSet.isOpenEmbedding_subtypeVal.isOpenMap V hV
  have hsat : mobQ ⁻¹' (chartMob '' V) = Subtype.val '' V := by
    ext r
    constructor
    · rintro ⟨a, ha, har⟩
      have := (mobQ_eq_iff_of_mem_chartSet a.property).1 har
      exact ⟨a, ha, this⟩
    · rintro ⟨a, ha, rfl⟩
      exact ⟨a, ha, rfl⟩
  rw [← isQuotientMap_mobQ.isOpen_preimage, hsat]
  exact hW

/-- The chart into the closed half-plane `ℝ × [0, 1)`. -/
def chartHalf (a : Chart) : ℝ × Set.Ico (0 : ℝ) 1 :=
  ((a.val.1 : ℝ), ⟨(a.val.2 : ℝ), a.val.2.property.1, a.property.2.2⟩)

/-- The chart into the closed half-plane is an open embedding. -/
theorem isOpenEmbedding_chartHalf : IsOpenEmbedding chartHalf := by
  let g : ℝ × Set.Ico (0 : ℝ) 1 → ℝ × ℝ := fun z ↦ (z.1, (z.2 : ℝ))
  have hg : IsEmbedding g := IsEmbedding.id.prodMap IsEmbedding.subtypeVal
  let k : I × I → ℝ × ℝ := fun p ↦ ((p.1 : ℝ), (p.2 : ℝ))
  have hk : IsEmbedding k := IsEmbedding.subtypeVal.prodMap IsEmbedding.subtypeVal
  have hcomp : g ∘ chartHalf = k ∘ Subtype.val := rfl
  have hemb : IsEmbedding chartHalf := by
    rw [← hg.of_comp_iff, hcomp]
    exact hk.comp IsEmbedding.subtypeVal
  refine ⟨hemb, ?_⟩
  have hrange : range chartHalf = {z | 0 < z.1 ∧ z.1 < 1} := by
    ext ⟨x, y⟩
    constructor
    · rintro ⟨a, ha⟩
      rw [← ha]
      exact ⟨a.property.1, a.property.2.1⟩
    · rintro ⟨h0, h1⟩
      refine ⟨⟨(⟨x, h0.le, h1.le⟩, ⟨y, y.property.1, y.property.2.le⟩),
        h0, h1, y.property.2⟩, rfl⟩
  rw [hrange]
  exact (isOpen_lt continuous_const continuous_fst).inter
    (isOpen_lt continuous_fst continuous_const)

/-- The point `(s, t)` of the square as a point of the chart. -/
def chartPt (s t : ℝ) (hs : 0 < s ∧ s < 1) (ht : 0 ≤ t ∧ t < 1) : Chart :=
  ⟨(⟨s, hs.1.le, hs.2.le⟩, ⟨t, ht.1, ht.2.le⟩), hs.1, hs.2, ht.2⟩

/-- Points of the edge `t = 0` (with `0 < s < 1`) have the punctured-loop invariant. -/
theorem edge_loops (s : ℝ) (hs : 0 < s ∧ s < 1) :
    HasNullHomotopicPuncturedLoops Mob
      (mobQ (⟨s, hs.1.le, hs.2.le⟩, ⟨0, le_rfl, zero_le_one⟩)) := by
  have h := (hasNullHomotopicPuncturedLoops_iff_of_isOpenEmbedding isOpenEmbedding_chartHalf
    (chartPt s 0 hs ⟨le_rfl, zero_lt_one⟩)).2 (closedHalfPlane_boundary_loops s)
  exact (hasNullHomotopicPuncturedLoops_iff_of_isOpenEmbedding isOpenEmbedding_chartMob _).1 h

/-- Points `(s, t)` with `0 < s, t < 1` do not have the punctured-loop invariant. -/
theorem interior_not_loops (a : Chart) (ht : 0 < (a.val.2 : ℝ)) :
    ¬HasNullHomotopicPuncturedLoops Mob (chartMob a) := by
  intro h
  have h' := (hasNullHomotopicPuncturedLoops_iff_of_isOpenEmbedding isOpenEmbedding_chartMob
    a).2 h
  exact closedHalfPlane_interior_not_loops (a.val.1 : ℝ) (chartHalf a).2 ht
    ((hasNullHomotopicPuncturedLoops_iff_of_isOpenEmbedding isOpenEmbedding_chartHalf a).1 h')

/-- The (topologically defined) edge of the Möbius band: the closure of the set of points with
the punctured-loop invariant. -/
def edgeSet : Set Mob := closure {x | HasNullHomotopicPuncturedLoops Mob x}

/-- The edge set is closed. -/
theorem isClosed_edgeSet : IsClosed edgeSet := isClosed_closure

/-- Every homeomorphism of the Möbius band maps the edge set into itself. -/
theorem mapsTo_edgeSet (h : Mob ≃ₜ Mob) : MapsTo h edgeSet edgeSet := by
  have hmaps : MapsTo h {x | HasNullHomotopicPuncturedLoops Mob x}
      {x | HasNullHomotopicPuncturedLoops Mob x} :=
    fun x hx ↦ hasNullHomotopicPuncturedLoops_of_homeomorph h hx
  exact hmaps.closure h.continuous

/-- A homeomorphism of the Möbius band maps a point into the edge set iff the point is in it. -/
theorem apply_mem_edgeSet_iff (h : Mob ≃ₜ Mob) (x : Mob) : h x ∈ edgeSet ↔ x ∈ edgeSet :=
  ⟨fun hx ↦ by simpa using mapsTo_edgeSet h.symm hx, fun hx ↦ mapsTo_edgeSet h hx⟩

/-- Pushing a point of `I` towards `1/2`: `(1 - a) s + a / 2`. -/
def pushIn (a : ℝ) (ha : 0 ≤ a ∧ a ≤ 1) (s : I) : I :=
  ⟨(1 - a) * s + a / 2, by nlinarith [s.property.1, s.property.2],
    by nlinarith [s.property.1, s.property.2]⟩

/-- For `0 < a ≤ 1`, `pushIn a s` lies strictly between `0` and `1`. -/
theorem pushIn_mem (a : ℝ) (ha : 0 < a ∧ a ≤ 1) (s : I) :
    0 < ((pushIn a ⟨ha.1.le, ha.2⟩ s : I) : ℝ) ∧ ((pushIn a ⟨ha.1.le, ha.2⟩ s : I) : ℝ) < 1 := by
  simp only [pushIn]
  constructor <;> nlinarith [s.property.1, s.property.2]

/-- The sequence `1 / (n + 2)`. -/
def seqA (n : ℕ) : ℝ := 1 / ((n : ℝ) + 2)

/-- Bounds on `seqA`. -/
theorem seqA_mem (n : ℕ) : 0 < seqA n ∧ seqA n ≤ 1 := by
  unfold seqA
  constructor
  · positivity
  · rw [div_le_one (by positivity)]; linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)]

/-- `seqA` tends to `0`. -/
theorem tendsto_seqA : Tendsto seqA atTop (𝓝 0) := by
  exact tendsto_const_nhds.div_atTop
    (tendsto_atTop_add_const_right _ 2 tendsto_natCast_atTop_atTop)

/-- `pushIn (seqA n) s` tends to `s`. -/
theorem tendsto_pushIn (s : I) :
    Tendsto (fun n ↦ pushIn (seqA n) ⟨(seqA_mem n).1.le, (seqA_mem n).2⟩ s) atTop (𝓝 s) := by
  rw [tendsto_subtype_rng]
  simp only [pushIn]
  have : Tendsto (fun n ↦ (1 - seqA n) * (s : ℝ) + seqA n / 2) atTop
      (𝓝 ((1 - 0) * (s : ℝ) + 0 / 2)) :=
    ((tendsto_const_nhds.sub tendsto_seqA).mul tendsto_const_nhds).add
      (tendsto_seqA.div_const 2)
  simpa using this

/-- Every point `mobQ (s, 0)` of the bottom edge lies in the edge set. -/
theorem mobQ_bottom_mem_edgeSet (s : I) : mobQ (s, 0) ∈ edgeSet := by
  have hlim : Tendsto (fun n ↦ mobQ (pushIn (seqA n) ⟨(seqA_mem n).1.le, (seqA_mem n).2⟩ s, 0))
      atTop (𝓝 (mobQ (s, 0))) :=
    (continuous_mobQ.tendsto _).comp ((tendsto_pushIn s).prodMk_nhds tendsto_const_nhds)
  refine isClosed_edgeSet.mem_of_tendsto hlim (Eventually.of_forall fun n ↦ subset_closure ?_)
  have hm := pushIn_mem (seqA n) (seqA_mem n) s
  have := edge_loops _ hm
  exact this

/-- The interior points `mobQ (s, t)`, `0 < s, t < 1`, form an open set. -/
theorem isOpen_interiorImage :
    IsOpen (chartMob '' {a : Chart | 0 < (a.val.2 : ℝ)}) :=
  isOpenEmbedding_chartMob.isOpenMap _ (isOpen_lt continuous_const (by fun_prop))

/-- No interior point `mobQ (s, t)`, `0 < s, t < 1`, lies in the edge set. -/
theorem interiorImage_disjoint_edgeSet :
    Disjoint (chartMob '' {a : Chart | 0 < (a.val.2 : ℝ)}) edgeSet := by
  refine Disjoint.closure_right ?_ isOpen_interiorImage
  rw [Set.disjoint_left]
  rintro _ ⟨a, ha, rfl⟩ hloops
  exact interior_not_loops a ha hloops

/-- The complement of the edge set is dense. -/
theorem dense_compl_edgeSet : Dense edgeSetᶜ := by
  refine Dense.mono (fun x hx ↦ (interiorImage_disjoint_edgeSet).subset_compl_right hx) ?_
  intro x
  obtain ⟨⟨s, t⟩, rfl⟩ := surjective_mobQ x
  let u : ℕ → I × I := fun n ↦ (pushIn (seqA n) ⟨(seqA_mem n).1.le, (seqA_mem n).2⟩ s,
    pushIn (seqA n) ⟨(seqA_mem n).1.le, (seqA_mem n).2⟩ t)
  have hlim : Tendsto (fun n ↦ mobQ (u n)) atTop (𝓝 (mobQ (s, t))) :=
    (continuous_mobQ.tendsto _).comp ((tendsto_pushIn s).prodMk_nhds (tendsto_pushIn t))
  refine mem_closure_of_tendsto hlim (Eventually.of_forall fun n ↦ ?_)
  have hs := pushIn_mem (seqA n) (seqA_mem n) s
  have ht := pushIn_mem (seqA n) (seqA_mem n) t
  exact ⟨⟨u n, hs.1, hs.2, ht.2⟩, ht.1, rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4583

end
end _Consolidated_012

-- Source: TbeOp4648/FiniteProjections.lean
section _Consolidated_013

/-!
# Uniformly separated partitions of the pole graph

After any finite set of coordinates has been fixed, the coordinate functions extend over
a connected domain obtained by removing finitely many points of the plane. Its dense
subset cannot split into two sets uniformly separated in those coordinates.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4648

private theorem finite_coordinates {S : Set ℂ} {E : Set (PoleSpace S × PoleSpace S)}
    (hE : E ∈ uniformity (PoleSpace S)) :
    ∃ I : Set (Index S), I.Finite ∧ ∃ r : I → ℝ, (∀ i, 0 < r i) ∧
      ∀ x y : PoleSpace S, (∀ i : I, dist (x.val i.val) (y.val i.val) < r i) → (x, y) ∈ E := by
  rw [uniformity_setCoe, Filter.mem_comap] at hE
  obtain ⟨U, hU, hUE⟩ := hE
  rw [Pi.uniformity, Filter.mem_iInf] at hU
  obtain ⟨I, hI, V, hV, rfl⟩ := hU
  have h (i : I) := (Metric.uniformity_basis_dist.comap
    (fun p : (Index S → ℂ) × (Index S → ℂ) ↦ (p.1 i.val, p.2 i.val))).mem_iff.mp (hV i)
  choose r hr hrV using h
  exact ⟨I, hI, r, hr, fun x y hxy ↦ hUE (mem_iInter.mpr fun i ↦ hrV i (hxy i))⟩

private theorem partition_of_dense {A D I : Type*} [TopologicalSpace D] [PreconnectedSpace D]
    [Finite I] (u : A → D) (hu : DenseRange u) (g : I → D → ℂ) (hg : ∀ i, Continuous (g i))
    (r : I → ℝ) (hr : ∀ i, 0 < r i) (P : Set A)
    (hcrit : ∀ x y, (∀ i, dist (g i (u x)) (g i (u y)) < r i) → (x ∈ P ↔ y ∈ P)) :
    ∀ x y, x ∈ P → y ∈ P := by
  classical
  let L := closure (u '' P)
  let R := closure (u '' Pᶜ)
  have hcov : L ∪ R = univ := by
    rw [show L ∪ R = closure (u '' (P ∪ Pᶜ)) by rw [image_union, closure_union]]
    rw [union_compl_self, image_univ, hu.closure_range]
  have hdis : Disjoint L R := by
    apply disjoint_left.mpr
    intro z hzL hzR
    let W := ⋂ i : I, {v : D | dist (g i v) (g i z) < r i / 2}
    have hW : IsOpen W := isOpen_iInter_of_finite fun i ↦
      isOpen_lt ((hg i).dist continuous_const) continuous_const
    have hzW : z ∈ W := mem_iInter.mpr fun i ↦ by simpa using half_pos (hr i)
    obtain ⟨_, hxW, x, hxP, rfl⟩ := mem_closure_iff.mp hzL W hW hzW
    obtain ⟨_, hyW, y, hyP, rfl⟩ := mem_closure_iff.mp hzR W hW hzW
    apply hyP ((hcrit x y ?_).mp hxP)
    intro i
    have hx : dist (g i (u x)) (g i z) < r i / 2 := mem_iInter.mp hxW i
    have hy : dist (g i (u y)) (g i z) < r i / 2 := mem_iInter.mp hyW i
    rw [dist_comm] at hy
    linarith [dist_triangle (g i (u x)) (g i z) (g i (u y))]
  have hside := (isPreconnected_iff_subset_of_fully_disjoint_closed isClosed_univ).mp
    (isPreconnected_univ (α := D)) L R isClosed_closure isClosed_closure hcov.ge hdis
  intro x y hx
  by_contra hy
  have hxL : u x ∈ L := subset_closure (mem_image_of_mem u hx)
  have hyR : u y ∈ R := subset_closure (mem_image_of_mem u hy)
  rcases hside with h | h
  · exact hdis.notMem_of_mem_left (h (mem_univ (u y))) hyR
  · exact hdis.notMem_of_mem_left hxL (h (mem_univ (u x)))

/-- Every partition into two uniformly separated sets in the pole graph is trivial. -/
theorem pole_uniform_partition {S : Set ℂ} (hS : Dense S) (P : Set (PoleSpace S))
    (hE : {p : PoleSpace S × PoleSpace S | p.1 ∈ P ↔ p.2 ∈ P} ∈ uniformity (PoleSpace S)) :
    ∀ x y, x ∈ P → y ∈ P := by
  classical
  obtain ⟨I, hI, r, hr, hcrit⟩ := finite_coordinates hE
  let U : Set ℂ := Subtype.val '' ((some : ↥(Sᶜ) → Index S) ⁻¹' I)
  have hfin : U.Finite := (hI.preimage (fun _ _ _ _ he ↦ Option.some.inj he)).image Subtype.val
  have hconn : IsConnected Uᶜ := hfin.countable.isConnected_compl_of_one_lt_rank
    (by rw [Complex.rank_real_complex]; norm_num)
  let D := ↥(Uᶜ)
  let : ConnectedSpace D := isConnected_iff_connectedSpace.mp hconn
  let : Fintype I := hI.fintype
  have hSU : S ⊆ Uᶜ := by
    rintro z hz ⟨a, _, rfl⟩
    exact a.property hz
  let u : S → D := fun x ↦ ⟨x.val, hSU x.property⟩
  have hu : DenseRange u := by
    intro z
    rw [Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image]
    apply hS z.val |> fun hz ↦ closure_mono ?_ hz
    rintro x hx
    exact ⟨u ⟨x, hx⟩, mem_range_self _, rfl⟩
  let g (i : I) (z : D) := coord S z.val i.val
  have hg (i : I) : Continuous (g i) := by
    obtain ⟨i, hi⟩ := i
    cases i with
    | none => exact continuous_subtypeVal
    | some a =>
      apply (continuous_subtypeVal.sub continuous_const).inv₀
      intro z
      apply sub_ne_zero.mpr
      rintro he
      exact z.property ⟨a, hi, he.symm⟩
  rintro ⟨_, x, rfl⟩ ⟨_, y, rfl⟩
  exact partition_of_dense u hu g hg r hr (polePoint ⁻¹' P)
    (fun a b hab ↦ hcrit (polePoint a) (polePoint b) hab) x y

end TopologyByExample.OpenProblems.Solutions.TbeOp4648

end
end _Consolidated_013

-- Source: TbeOp4715/DenseWitness.lean
section _Consolidated_014

/-!
# Dense sets of large density from non-small sequences

Let `X` be a compact Hausdorff space and let `(κ i, p i)`, for `i` in a linearly ordered index
type, be regular uncountable cardinals with `κ i`-sequences of nonempty open sets whose index sets
are not small, such that fewer than `κ i` pairs `(j, α)` have `j < i`. Then the set `Y` of points
`x` for which every set `{α | x ∈ p i α}` is small is dense, and no subset of `Y` of size less than
some `κ i` is dense (`exists_dense_forall_not_dense`).

Density uses compactness: for a nonempty open `b` with closure inside a given open set, the sets
`b \ closure (p i α)` with `α` outside the generators of the finite combinations of `b` with earlier
terms form a centred family, and a point in the intersection of their closures lies in `Y`. This
follows the construction in Juhász–Shelah, *`π(X) = δ(X)` for compact `X`*, Topology Appl. 32
(1989).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4715

open Set Cardinal

universe u v

variable {X : Type u} [TopologicalSpace X]

/-- If `c` is nonempty and no member of the finite set `F` lies in the generator of `c`, then
`c \ closure (⋃ α ∈ F, q α)` is nonempty. -/
theorem nonempty_sdiff_closure_of_forall_notMem_genSet {W : Type v} [LinearOrder W]
    (q : W → Set X) {c : Set X} (hc : c.Nonempty) (F : Finset W)
    (hF : ∀ α ∈ F, α ∉ genSet q c) : (c \ closure (⋃ α ∈ F, q α)).Nonempty := by
  classical
  induction F using Finset.induction_on_max with
  | empty => simpa using hc
  | insert a F hlt ih =>
    have ih := ih fun α hα ↦ hF α (Finset.mem_insert_of_mem hα)
    have ha := hF a (Finset.mem_insert_self a F)
    simp only [genSet, mem_ofPred_eq, not_exists, not_and] at ha
    obtain ⟨y, hy, hya⟩ := not_subset.1 (ha F hlt ih)
    refine ⟨y, hy.1, ?_⟩
    rw [Finset.set_biUnion_insert, closure_union]
    exact fun h ↦ h.elim hya hy.2

/-- **Dense witness** (Juhász–Shelah). In a compact Hausdorff space, a family of non-small
sequences at regular uncountable cardinals `κ i`, with fewer than `κ i` terms at smaller indices,
yields a dense set no subset of which of size less than some `κ i` is dense. -/
theorem exists_dense_forall_not_dense [CompactSpace X] [T2Space X] {ι : Type u} [LinearOrder ι]
    (κ : ι → Cardinal.{u}) (hunc : ∀ i, ℵ₀ < κ i) (hreg : ∀ i, (κ i).IsRegular)
    (p : ∀ i, (κ i).ord.ToType → Set X) (hp : ∀ i α, p i α ∈ openNonempty X)
    (hprop : ∀ i, ¬ IsSmall (κ i) (p i) univ)
    (hsum : ∀ i, #{x : Σ j, (κ j).ord.ToType // x.fst < i} < κ i) :
    ∃ Y : Set X, Dense Y ∧ ∀ Z ⊆ Y, ∀ i, #Z < κ i → ¬ Dense Z := by
  classical
  refine ⟨{x | ∀ i, IsSmall (κ i) (p i) {α | x ∈ p i α}}, ?_, ?_⟩
  · rw [dense_iff_inter_open]
    rintro U hU ⟨x, hx⟩
    obtain ⟨t, ht, htc, htU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hx)
    have hb : (interior t).Nonempty := ⟨x, mem_interior_iff_mem_nhds.2 ht⟩
    have hbU : closure (interior t) ⊆ U := (closure_minimal interior_subset htc).trans htU
    let P : Finset (Σ j, (κ j).ord.ToType) → Set X := fun G ↦ ⋃ x ∈ G, p x.fst x.snd
    let S : ι → Set (Set X) := fun i ↦
      range fun G : Finset {x : Σ j, (κ j).ord.ToType // x.fst < i} ↦
        interior t \ closure (⋃ x ∈ G, p x.val.fst x.val.snd)
    have hSopen : ∀ i, ∀ s ∈ S i, IsOpen s := by
      rintro i _ ⟨G, rfl⟩
      exact isOpen_interior.sdiff isClosed_closure
    have hScard : ∀ i, #(S i) < κ i := fun i ↦
      mk_range_le.trans_lt (mk_finset_lt (hunc i) (hsum i))
    let A : ∀ i, Set (κ i).ord.ToType := fun i ↦ ⋃ s ∈ S i, genSet (p i) s
    let K : Set (Σ j, (κ j).ord.ToType) := {x | x.snd ∉ A x.fst}
    have hcent : ∀ G : Finset (Σ j, (κ j).ord.ToType), (∀ x ∈ G, x ∈ K) →
        (interior t \ closure (P G)).Nonempty := by
      intro G
      induction G using Finset.strongInduction with
      | H G IHG =>
        intro hGK
        rcases G.eq_empty_or_nonempty with rfl | hGne
        · simpa [P] using hb
        obtain ⟨i, hiG, himax⟩ : ∃ i ∈ G.image Sigma.fst, ∀ j ∈ G.image Sigma.fst, j ≤ i :=
          ⟨_, Finset.max'_mem _ (hGne.image _), fun j hj ↦ Finset.le_max' _ j hj⟩
        have hi : ∀ x ∈ G, x.fst ≤ i := fun x hx ↦ himax _ (Finset.mem_image_of_mem _ hx)
        obtain ⟨x₀, hx₀, hx₀i⟩ := Finset.mem_image.1 hiG
        let Glow := G.filter fun x ↦ x.fst < i
        have hlow : Glow ⊂ G := Finset.filter_ssubset.2 ⟨x₀, hx₀, by simp [hx₀i]⟩
        have hc := IHG Glow hlow fun x hx ↦ hGK x (Finset.mem_of_mem_filter x hx)
        have hcS : interior t \ closure (P Glow) ∈ S i := by
          refine ⟨Glow.subtype fun x ↦ x.fst < i, ?_⟩
          simp only [P]
          congr 2
          ext y
          simp only [mem_iUnion, Finset.mem_subtype, exists_prop]
          constructor
          · rintro ⟨x, hx, hy⟩
            exact ⟨x.val, hx, hy⟩
          · rintro ⟨x, hx, hy⟩
            exact ⟨⟨x, (Finset.mem_filter.1 hx).2⟩, hx, hy⟩
        let F : Finset (κ i).ord.ToType :=
          G.preimage (Sigma.mk (β := fun j ↦ (κ j).ord.ToType) i) sigma_mk_injective.injOn
        have hF : ∀ α ∈ F, α ∉ genSet (p i) (interior t \ closure (P Glow)) :=
          fun α hα h ↦ hGK _ (Finset.mem_preimage.1 hα) (mem_biUnion hcS h)
        have key := nonempty_sdiff_closure_of_forall_notMem_genSet (p i) hc F hF
        have hPG : P G = P Glow ∪ ⋃ α ∈ F, p i α := by
          ext y
          simp only [P, Glow, F, mem_union, mem_iUnion, Finset.mem_filter, Finset.mem_preimage,
            exists_prop]
          constructor
          · rintro ⟨⟨j, α⟩, hx, hy⟩
            rcases (hi _ hx).lt_or_eq with h | h
            · exact Or.inl ⟨⟨j, α⟩, ⟨hx, h⟩, hy⟩
            · simp only at h
              subst h
              exact Or.inr ⟨α, hx, hy⟩
          · rintro (⟨x, ⟨hx, -⟩, hy⟩ | ⟨α, hα, hy⟩)
            · exact ⟨x, hx, hy⟩
            · exact ⟨⟨i, α⟩, hα, hy⟩
        rw [hPG, closure_union, ← sdiff_sdiff]
        exact key
    let T : {G : Finset (Σ j, (κ j).ord.ToType) // ∀ x ∈ G, x ∈ K} → Set X :=
      fun G ↦ closure (interior t \ closure (P G.val))
    have hTmono : ∀ G₁ G₂ : Finset (Σ j, (κ j).ord.ToType), G₁ ⊆ G₂ →
        closure (interior t \ closure (P G₂)) ⊆ closure (interior t \ closure (P G₁)) := by
      intro G₁ G₂ h
      refine closure_mono (sdiff_subset_sdiff_right (closure_mono fun y hy ↦ ?_))
      simp only [P, mem_iUnion, exists_prop] at hy ⊢
      obtain ⟨x, hx, hy⟩ := hy
      exact ⟨x, h hx, hy⟩
    have : Nonempty {G : Finset (Σ j, (κ j).ord.ToType) // ∀ x ∈ G, x ∈ K} :=
      ⟨⟨∅, by simp⟩⟩
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed T
      (fun G₁ G₂ ↦ ⟨⟨G₁.val ∪ G₂.val, fun x hx ↦ (Finset.mem_union.1 hx).elim
          (G₁.property x) (G₂.property x)⟩,
        hTmono _ _ Finset.subset_union_left, hTmono _ _ Finset.subset_union_right⟩)
      (fun G ↦ (hcent G.val G.property).closure) (fun _ ↦ isClosed_closure.isCompact)
      (fun _ ↦ isClosed_closure)
    refine ⟨y, hbU (closure_mono sdiff_subset (mem_iInter.1 hy ⟨∅, by simp⟩)), fun i ↦ ?_⟩
    refine ⟨S i, hSopen i, hScard i, fun α hα ↦ ?_⟩
    by_contra hαA
    have hK : (⟨i, α⟩ : Σ j, (κ j).ord.ToType) ∈ K := hαA
    have hyT := mem_iInter.1 hy ⟨{⟨i, α⟩}, by simpa using hK⟩
    have hsub : closure (interior t \ closure (p i α)) ⊆ (p i α)ᶜ :=
      closure_minimal (fun z hz hz' ↦ hz.2 (subset_closure hz')) (hp i α).1.isClosed_compl
    exact hsub (by simpa [T, P] using hyT) hα
  · intro Z hZ i hZi hZd
    choose S hSopen hScard hScover using fun z : Z ↦ hZ z.property i
    have hcard : #(⋃ z, S z) < κ i :=
      (card_iUnion_lt_iff_forall_of_isRegular (hreg i) hZi).2 hScard
    have hnot : ¬ Set.univ ⊆ ⋃ s ∈ ⋃ z, S z, genSet (p i) s := fun h ↦
      hprop i ⟨⋃ z, S z, fun s hs ↦ (mem_iUnion.1 hs).elim fun z hz ↦ hSopen z s hz, hcard, h⟩
    obtain ⟨α, -, hα⟩ := not_subset.1 hnot
    obtain ⟨z, hzp, hzZ⟩ := hZd.inter_open_nonempty _ (hp i α).1 (hp i α).2
    obtain ⟨s, hs, hαs⟩ := mem_iUnion₂.1 (hScover ⟨z, hzZ⟩ hzp)
    exact hα (mem_biUnion (mem_iUnion.2 ⟨_, hs⟩) hαs)

end TopologyByExample.OpenProblems.Solutions.TbeOp4715

end
end _Consolidated_014

-- Source: TbeOp5064/Limit.lean
section _Consolidated_015

/-!
# Stabilization of successive supported homeomorphisms

A sequence of successive modifications on shrinking source and target neighborhoods has a
homeomorphic limit if the modifications agree outside those neighborhoods. Away from the
two distinguished points the limit is locally one of the finite-stage homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5064

variable {X : Type*} [TopologicalSpace X]

private structure MotionSequence (a b : X) where
  e : ℕ → X ≃ₜ X
  source : ℕ → Set X
  target : ℕ → Set X
  source_open : ∀ n, IsOpen (source n)
  target_open : ∀ n, IsOpen (target n)
  source_mem : ∀ n, a ∈ source n
  target_mem : ∀ n, b ∈ target n
  source_anti : Antitone source
  target_anti : Antitone target
  source_small : ∀ V ∈ 𝓝 a, ∃ n, source n ⊆ V
  target_small : ∀ V ∈ 𝓝 b, ∃ n, target n ⊆ V
  image_source : ∀ n, e n '' source n = target n
  image_source_next : ∀ n, e (n + 1) '' source n = target n
  eqOn_source_compl : ∀ n, EqOn (e (n + 1)) (e n) (source n)ᶜ

private theorem MotionSequence.notMem_source [T1Space X] {a b : X} (s : MotionSequence a b)
    {z : X} (hza : z ≠ a) : ∃ n, z ∉ s.source n := by
  obtain ⟨n, h⟩ := s.source_small ({z}ᶜ) (isClosed_singleton.isOpen_compl.mem_nhds
    (by simpa using hza.symm))
  exact ⟨n, fun hz ↦ h hz rfl⟩

private theorem MotionSequence.stage_eq {a b : X} (s : MotionSequence a b)
    {n m : ℕ} (hnm : n ≤ m) {z : X} (hz : z ∉ s.source n) : s.e m z = s.e n z := by
  induction m, hnm using Nat.le_induction with
  | base => rfl
  | succ k hnk ih =>
    exact (s.eqOn_source_compl k (fun h ↦ hz (s.source_anti hnk h))).trans ih

private theorem MotionSequence.stage_mapsTo {a b : X} (s : MotionSequence a b)
    {n m : ℕ} (hnm : n ≤ m) : MapsTo (s.e m) (s.source n) (s.target n) := by
  induction m, hnm using Nat.le_induction with
  | base => exact fun z hz ↦ s.image_source n ▸ mem_image_of_mem (s.e n) hz
  | succ k hnk ih =>
    intro z hz
    by_cases hzk : z ∈ s.source k
    · exact s.target_anti hnk (s.image_source_next k ▸ mem_image_of_mem (s.e (k + 1)) hzk)
    · rw [s.eqOn_source_compl k (show z ∈ (s.source k)ᶜ from hzk)]
      exact ih hz

private noncomputable def MotionSequence.limit [T1Space X] {a b : X}
    (s : MotionSequence a b) (z : X) : X := by
  classical
  exact if h : z = a then b else s.e ((s.notMem_source h).choose) z

private theorem MotionSequence.limit_at_source [T1Space X] {a b : X} (s : MotionSequence a b) :
    s.limit a = b := by
  classical
  simp [MotionSequence.limit]

private theorem MotionSequence.limit_eq_stage [T1Space X] {a b : X} (s : MotionSequence a b)
    {n : ℕ} {z : X} (hz : z ∉ s.source n) : s.limit z = s.e n z := by
  classical
  have hza : z ≠ a := fun he ↦ hz (he ▸ s.source_mem n)
  rw [MotionSequence.limit, dite_eq_right hza]
  let k := (s.notMem_source hza).choose
  have hzk : z ∉ s.source k := (s.notMem_source hza).choose_spec
  exact (s.stage_eq (le_max_right n k) hzk).symm.trans (s.stage_eq (le_max_left n k) hz)

private theorem MotionSequence.limit_mapsTo [T1Space X] {a b : X} (s : MotionSequence a b)
    (n : ℕ) : MapsTo s.limit (s.source n) (s.target n) := by
  intro z hz
  by_cases hza : z = a
  · rw [hza, s.limit_at_source]
    exact s.target_mem n
  · obtain ⟨m, hm⟩ := s.notMem_source hza
    have hm' : z ∉ s.source (max n m) := fun h ↦ hm (s.source_anti (le_max_right n m) h)
    rw [s.limit_eq_stage hm']
    exact s.stage_mapsTo (le_max_left n m) hz

private theorem MotionSequence.continuous_limit [T1Space X] [RegularSpace X] {a b : X}
    (s : MotionSequence a b) : Continuous s.limit := by
  refine continuous_iff_continuousAt.mpr fun z ↦ ?_
  by_cases hza : z = a
  · subst z
    change Tendsto s.limit (𝓝 a) (𝓝 (s.limit a))
    rw [s.limit_at_source]
    intro V hV
    obtain ⟨n, hn⟩ := s.target_small V hV
    change s.limit ⁻¹' V ∈ 𝓝 a
    exact mem_of_superset ((s.source_open n).mem_nhds (s.source_mem n))
      ((s.limit_mapsTo n).mono_right hn)
  · obtain ⟨U, ⟨haU, hU⟩, hcU⟩ :=
      (hasBasis_opens_closure a).mem_iff.mp (isClosed_singleton.isOpen_compl.mem_nhds
        (show a ∈ ({z} : Set X)ᶜ by simpa using fun he : a = z ↦ hza he.symm))
    obtain ⟨n, hn⟩ := s.source_small U (hU.mem_nhds haU)
    have hz : z ∈ (closure U)ᶜ := fun h ↦ hcU h rfl
    apply (s.e n).continuous.continuousAt.congr
    filter_upwards [isClosed_closure.isOpen_compl.mem_nhds hz] with w hw
    exact (s.limit_eq_stage (fun h ↦ hw (subset_closure (hn h)))).symm

private def MotionSequence.symm {a b : X} (s : MotionSequence a b) : MotionSequence b a where
  e n := (s.e n).symm
  source := s.target
  target := s.source
  source_open := s.target_open
  target_open := s.source_open
  source_mem := s.target_mem
  target_mem := s.source_mem
  source_anti := s.target_anti
  target_anti := s.source_anti
  source_small := s.target_small
  target_small := s.source_small
  image_source n := by
    rw [← s.image_source n, image_image]
    simp
  image_source_next n := by
    rw [← s.image_source_next n, image_image]
    simp
  eqOn_source_compl n z hz := by
    have hpre : (s.e n).symm z ∉ s.source n := fun h ↦
      hz (s.image_source n ▸ ⟨_, h, (s.e n).apply_symm_apply z⟩)
    apply (s.e (n + 1)).injective
    rw [(s.e (n + 1)).apply_symm_apply,
      s.eqOn_source_compl n (show (s.e n).symm z ∈ (s.source n)ᶜ from hpre),
      (s.e n).apply_symm_apply]

private theorem MotionSequence.limit_left_inv [T1Space X] {a b : X} (s : MotionSequence a b) :
    Function.LeftInverse s.symm.limit s.limit := by
  intro z
  by_cases hza : z = a
  · rw [hza, s.limit_at_source, s.symm.limit_at_source]
  · obtain ⟨n, hn⟩ := s.notMem_source hza
    have hne : s.e n z ∉ s.symm.source n := by
      change s.e n z ∉ s.target n
      rw [← s.image_source n]
      rintro ⟨w, hw, he⟩
      exact hn ((s.e n).injective he ▸ hw)
    rw [s.limit_eq_stage hn, s.symm.limit_eq_stage hne]
    exact (s.e n).symm_apply_apply z

private noncomputable def MotionSequence.limitHomeomorph [T1Space X] [RegularSpace X]
    {a b : X} (s : MotionSequence a b) : X ≃ₜ X where
  toFun := s.limit
  invFun := s.symm.limit
  left_inv := s.limit_left_inv
  right_inv := s.symm.limit_left_inv
  continuous_toFun := s.continuous_limit
  continuous_invFun := s.symm.continuous_limit


private structure MotionStage (B : Set (Set X)) (P : Set X) (a b : X) where
  e : X ≃ₜ X
  V : Set X
  V_mem : V ∈ B
  a_mem : e a ∈ V
  b_mem : b ∈ V
  invariant : ∀ x, x ∈ P ↔ e x ∈ P

private theorem image_eq_of_supported (e : X ≃ₜ X) {V : Set X}
    (h : ∀ z ∉ V, e z = z) : e '' V = V := by
  ext z
  constructor
  · rintro ⟨x, hx, rfl⟩
    by_contra hn
    exact hn (e.injective (h _ hn).symm ▸ hx)
  · intro hz
    refine ⟨e.symm z, ?_, e.apply_symm_apply _⟩
    by_contra hn
    exact hn ((h _ hn).symm ▸ (e.apply_symm_apply z).symm ▸ hz)

private theorem exists_motion_step {B : Set (Set X)} {S : Set (X ≃ₜ X)} {P : Set X}
    (hB : IsTopologicalBasis B)
    (hS : ∀ U ∈ B, ∀ L ∈ B, ∀ M ∈ B, L ⊆ U → M ⊆ U →
      ∀ a ∈ L, ∀ b ∈ M, ∃ f ∈ S, ∃ V ∈ B, f a ∈ V ∧ b ∈ V ∧
        V ⊆ M ∧ f ⁻¹' V ⊆ L ∧ ∀ z ∉ U, f z = z)
    (hinv : ∀ f ∈ S, ∀ z, z ∈ P ↔ f z ∈ P)
    {a b : X} (d : MotionStage B P a b) {A T : Set X}
    (hA : IsOpen A) (hT : IsOpen T) (ha : a ∈ A) (hb : b ∈ T) :
    ∃ d' : MotionStage B P a b, d'.V ⊆ d.V ∧ d'.e ⁻¹' d'.V ⊆ d.e ⁻¹' d.V ∧
      d'.e ⁻¹' d'.V ⊆ A ∧ d'.V ⊆ T ∧
      d'.e '' (d.e ⁻¹' d.V) = d.V ∧ EqOn d'.e d.e (d.e ⁻¹' d.V)ᶜ := by
  have hV := hB.isOpen d.V_mem
  obtain ⟨L, hLB, haL, hL⟩ := hB.exists_subset_of_mem_open
    (show d.e a ∈ d.V ∩ d.e '' A from ⟨d.a_mem, mem_image_of_mem _ ha⟩)
    (hV.inter (d.e.isOpenMap _ hA))
  obtain ⟨M, hMB, hbM, hM⟩ := hB.exists_subset_of_mem_open
    (show b ∈ d.V ∩ T from ⟨d.b_mem, hb⟩) (hV.inter hT)
  obtain ⟨f, hf, V, hVB, haV, hbV, hVM, hfL, hfix⟩ :=
    hS d.V d.V_mem L hLB M hMB (fun _ hx ↦ (hL hx).1) (fun _ hx ↦ (hM hx).1)
      (d.e a) haL b hbM
  let d' : MotionStage B P a b :=
    ⟨d.e.trans f, V, hVB, haV, hbV, fun z ↦ (d.invariant z).trans (hinv f hf (d.e z))⟩
  refine ⟨d', fun _ hz ↦ (hM (hVM hz)).1, fun _ hz ↦ (hL (hfL hz)).1, ?_,
    fun _ hz ↦ (hM (hVM hz)).2, ?_, fun z hz ↦ hfix (d.e z) hz⟩
  · intro z hz
    obtain ⟨w, hw, he⟩ := (hL (hfL hz)).2
    exact d.e.injective he ▸ hw
  · change (f ∘ d.e) '' (d.e ⁻¹' d.V) = _
    rw [Set.image_comp, d.e.image_preimage]
    exact image_eq_of_supported f hfix

/-- A subspace invariant under the countable supported motions is strongly locally homogeneous.
Successive motions stabilize at all points except the designated source and target. -/
theorem stronglyLocallyHomogeneousSpace_of_invariant_motions {Y : Type*} [MetricSpace Y]
    {B : Set (Set Y)} {S : Set (Y ≃ₜ Y)} {P : Set Y} (hB : IsTopologicalBasis B)
    (hS : ∀ U ∈ B, ∀ L ∈ B, ∀ M ∈ B, L ⊆ U → M ⊆ U →
      ∀ a ∈ L, ∀ b ∈ M, ∃ f ∈ S, ∃ V ∈ B, f a ∈ V ∧ b ∈ V ∧
        V ⊆ M ∧ f ⁻¹' V ⊆ L ∧ ∀ z ∉ U, f z = z)
    (hinv : ∀ f ∈ S, ∀ z, z ∈ P ↔ f z ∈ P) : StronglyLocallyHomogeneousSpace P := by
  classical
  refine ⟨fun x W hW hx ↦ ?_⟩
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.mp hW
  obtain ⟨U, hUB, hxU, hUO⟩ := hB.exists_subset_of_mem_open hx hO
  refine ⟨Subtype.val ⁻¹' U, (hB.isOpen hUB).preimage continuous_subtypeVal, hxU,
    preimage_mono hUO, fun a ha b hb ↦ ?_⟩
  let d₀ : MotionStage B P a.val b.val := ⟨Homeomorph.refl Y, U, hUB, ha, hb, fun _ ↦ Iff.rfl⟩
  let r (n : ℕ) : ℝ := 1 / (↑n + 1)
  have hr (n : ℕ) : 0 < r n := by positivity
  have hstep (n : ℕ) (d : MotionStage B P a.val b.val) :=
    exists_motion_step hB hS hinv d
      (A := Metric.ball a.val (r n)) (T := Metric.ball b.val (r n))
      Metric.isOpen_ball Metric.isOpen_ball (Metric.mem_ball_self (hr n))
      (Metric.mem_ball_self (hr n))
  let d : ℕ → MotionStage B P a.val b.val :=
    Nat.rec d₀ (fun n dn ↦ (hstep n dn).choose)
  have hsucc (n : ℕ) := (hstep n (d n)).choose_spec
  let s : MotionSequence a.val b.val :=
    { e := fun n ↦ (d n).e
      source := fun n ↦ (d n).e ⁻¹' (d n).V
      target := fun n ↦ (d n).V
      source_open := fun n ↦ (hB.isOpen (d n).V_mem).preimage (d n).e.continuous
      target_open := fun n ↦ hB.isOpen (d n).V_mem
      source_mem := fun n ↦ (d n).a_mem
      target_mem := fun n ↦ (d n).b_mem
      source_anti := antitone_nat_of_succ_le fun n ↦ (hsucc n).2.1
      target_anti := antitone_nat_of_succ_le fun n ↦ (hsucc n).1
      source_small := fun V hV ↦ by
        obtain ⟨n, _, hn⟩ := Metric.nhds_basis_ball_inv_nat_succ.mem_iff.mp hV
        exact ⟨n + 1, (hsucc n).2.2.1.trans hn⟩
      target_small := fun V hV ↦ by
        obtain ⟨n, _, hn⟩ := Metric.nhds_basis_ball_inv_nat_succ.mem_iff.mp hV
        exact ⟨n + 1, (hsucc n).2.2.2.1.trans hn⟩
      image_source := fun n ↦ (d n).e.image_preimage _
      image_source_next := fun n ↦ (hsucc n).2.2.2.2.1
      eqOn_source_compl := fun n ↦ (hsucc n).2.2.2.2.2 }
  have hpres : ∀ z, z ∈ P ↔ s.limitHomeomorph z ∈ P := by
    intro z
    by_cases hz : z = a.val
    · subst z
      change a.val ∈ P ↔ s.limit a.val ∈ P
      rw [s.limit_at_source]
      exact iff_of_true a.property b.property
    · obtain ⟨n, hn⟩ := s.notMem_source hz
      change z ∈ P ↔ s.limit z ∈ P
      rw [s.limit_eq_stage hn]
      exact (d n).invariant z
  refine ⟨s.limitHomeomorph.subtype hpres, ?_, fun z hz ↦ ?_⟩
  · apply Subtype.ext
    exact s.limit_at_source
  · apply Subtype.ext
    exact s.limit_eq_stage (n := 0) hz

end TopologyByExample.OpenProblems.Solutions.TbeOp5064

end
end _Consolidated_015

-- Source: TbeOp5269/Ramps.lean
section _Consolidated_016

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

end
end _Consolidated_016

-- Source: PlaneFixedPoint/TreeLog.lean
section _Consolidated_017

/-!
# Continuous logarithms on tree-like compact spaces

Use small local logarithms on a finite open cover whose nerve is a tree. On every overlap
the discrepancy is constant even when the overlap is disconnected. To adjust all branches
simultaneously, solve for a potential on the vertices with prescribed edge differences.
The edge count gives surjectivity by dimension, once the value at one vertex is fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.PlaneFixedPoint

open scoped Real
open TreeLike

variable {X : Type*} {m : ℕ}

/-- Propagate a vertex label along the chains of a connected cover. -/
private theorem constant_of_meeting (U : Fin m → Set X)
    (walk : ∀ a b : Fin m, ∃ (l : ℕ) (p : Fin (l + 1) → Fin m),
      p ⟨0, Nat.zero_lt_succ l⟩ = a ∧ p ⟨l, Nat.lt_succ_self l⟩ = b ∧
      ∀ r : Fin l, (U (p r.castSucc) ∩ U (p r.succ)).Nonempty)
    (v : Fin m → ℂ)
    (h : ∀ i j, (U i ∩ U j).Nonempty → v i = v j) (a b : Fin m) : v a = v b := by
  obtain ⟨l, p, rfl, rfl, hp⟩ := walk a b
  suffices ∀ i : Fin (l + 1), v (p 0) = v (p i) from this (Fin.last l)
  intro i
  induction i using Fin.induction with
  | zero => rfl
  | succ i ih => exact ih.trans (h _ _ (hp i))

/-- Prescribed edge differences on a finite tree can be integrated from any root. -/
private theorem potential (U : Fin m → Set X)
    (walk : ∀ a b : Fin m, ∃ (l : ℕ) (p : Fin (l + 1) → Fin m),
      p ⟨0, Nat.zero_lt_succ l⟩ = a ∧ p ⟨l, Nat.lt_succ_self l⟩ = b ∧
      ∀ r : Fin l, (U (p r.castSucc) ∩ U (p r.succ)).Nonempty)
    (size : {e : Fin m × Fin m | e.1 < e.2 ∧ (U e.1 ∩ U e.2).Nonempty}.ncard = m - 1)
    (o : Fin m) (d : Fin m → Fin m → ℂ) :
    ∃ v : Fin m → ℂ, v o = 0 ∧
      ∀ i j, i < j → (U i ∩ U j).Nonempty → v j - v i = d i j := by
  classical
  let E := {e : Fin m × Fin m | e.1 < e.2 ∧ (U e.1 ∩ U e.2).Nonempty}
  let L : (Fin m → ℂ) →ₗ[ℂ] ℂ × (E → ℂ) :=
    { toFun := fun v ↦ (v o, fun e ↦ v e.val.2 - v e.val.1)
      map_add' := by
        intro f g
        ext e
        all_goals simp [add_sub_add_comm]
      map_smul' := by
        intro c f
        ext e
        all_goals simp [mul_sub] }
  have hd : Module.finrank ℂ (Fin m → ℂ) = Module.finrank ℂ (ℂ × (E → ℂ)) := by
    rw [Module.finrank_prod, Module.finrank_self, Module.finrank_pi, Module.finrank_pi,
      Fintype.card_fin, ← Nat.card_eq_fintype_card]
    change m = 1 + E.ncard
    rw [show E.ncard = m - 1 from size]
    have := o.isLt
    omega
  have hi : Function.Injective L := by
    rw [injective_iff_map_eq_zero]
    intro x hx
    have hroot : x o = 0 := congrArg Prod.fst hx
    have he (i j : Fin m) (hij : i < j) (h : (U i ∩ U j).Nonempty) : x i = x j :=
      (sub_eq_zero.mp (show x j - x i = 0 from
        congrFun (congrArg Prod.snd hx) (⟨(i, j), hij, h⟩ : E))).symm
    have h (i j : Fin m) (ha : (U i ∩ U j).Nonempty) : x i = x j := by
      rcases lt_trichotomy i j with h | rfl | h
      · exact he i j h ha
      · rfl
      · exact (he j i h (inter_comm _ _ ▸ ha)).symm
    exact funext fun i ↦ (constant_of_meeting U walk x h i o).trans hroot
  have hs := (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hd).mp hi
  obtain ⟨v, hv⟩ := hs (0, fun e ↦ d e.val.1 e.val.2)
  exact ⟨v, congrArg Prod.fst hv, fun i j hij h ↦
    congrFun (congrArg Prod.snd hv) (⟨(i, j), hij, h⟩ : E)⟩

variable [TopologicalSpace X]

/-- A logarithm taking values in a vertical strip of width less than π near a given point. -/
private theorem local_log (f : C(X, ℂ)) (hf : ∀ x, f x ≠ 0) (x : X) :
    ∃ (U : Set X) (g : X → ℂ), IsOpen U ∧ x ∈ U ∧ ContinuousOn g U ∧
      (∀ y ∈ U, Complex.exp (g y) = f y) ∧
      ∀ y ∈ U, ∀ z ∈ U, Complex.log (f y / f z) = g y - g z := by
  let r : X → ℂ := fun y ↦ f y / f x
  have hr : Continuous r := f.continuous.div_const _
  have hx : r x = 1 := div_self (hf x)
  let W := r ⁻¹' Complex.slitPlane
  have ho : IsOpen W := Complex.isOpen_slitPlane.preimage hr
  let b := fun y ↦ Complex.log (r y)
  have hb : ContinuousOn b W := hr.continuousOn.clog fun _ hy ↦ hy
  let U := W ∩ b ⁻¹' Metric.ball 0 (π / 2)
  have hu : IsOpen U := (continuousOn_open_iff ho).mp hb _ Metric.isOpen_ball
  let g := fun y ↦ b y + Complex.log (f x)
  have he (y : X) : Complex.exp (g y) = f y := by
    dsimp [g, b, r]
    rw [Complex.exp_add, Complex.exp_log (div_ne_zero (hf y) (hf x)), Complex.exp_log (hf x),
      div_mul_cancel₀ _ (hf x)]
  refine ⟨U, g, hu, ⟨show r x ∈ Complex.slitPlane by rw [hx]; exact Complex.one_mem_slitPlane,
    ?_⟩, (hb.mono inter_subset_left).add continuousOn_const, fun y _ ↦ he y, ?_⟩
  · change b x ∈ Metric.ball 0 (π / 2)
    simp [b, hx, Real.pi_pos]
  · intro y hy z hz
    have bound (a : X) (ha : a ∈ U) : |(b a).im| < π / 2 := by
      apply lt_of_le_of_lt (Complex.abs_im_le_norm _)
      simpa using (show b a ∈ Metric.ball 0 (π / 2) from ha.2)
    have hy' := abs_lt.mp (bound y hy)
    have hz' := abs_lt.mp (bound z hz)
    rw [← he y, ← he z, ← Complex.exp_sub]
    apply Complex.log_exp
    · simp only [g, Complex.sub_im, Complex.add_im]
      linarith
    · simp only [g, Complex.sub_im, Complex.add_im]
      linarith

/-- Small local logarithms on a finite open cover. -/
private theorem log_cover [CompactSpace X] (f : C(X, ℂ)) (hf : ∀ x, f x ≠ 0) :
    ∃ (n : ℕ) (W : Fin n → Set X) (g : Fin n → X → ℂ),
      (∀ i, IsOpen (W i)) ∧ (⋃ i, W i) = univ ∧
      ∀ i, ContinuousOn (g i) (W i) ∧ (∀ x ∈ W i, Complex.exp (g i x) = f x) ∧
        ∀ x ∈ W i, ∀ y ∈ W i, Complex.log (f x / f y) = g i x - g i y := by
  choose W g ho hx h using local_log f hf
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover W ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  let e := (Fintype.equivFin s).symm
  refine ⟨_, fun i ↦ W (e i), fun i ↦ g (e i), fun i ↦ ho _, ?_, fun i ↦ h _⟩
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hs (mem_univ x))
  obtain ⟨i, hi⟩ := e.surjective ⟨y, hy⟩
  exact mem_iUnion.mpr ⟨i, by rw [hi]; exact hxy⟩

/-- On a compact space admitting tree refinements, each nowhere-zero continuous complex
function admits a continuous logarithm. -/
theorem exists_log [CompactSpace X] (ht : HasTreeRefinements X) (f : C(X, ℂ))
    (hf : ∀ x, f x ≠ 0) : ∃ g : C(X, ℂ), ∀ x, Complex.exp (g x) = f x := by
  classical
  obtain ⟨n, W, c, ho, hcov, hw⟩ := log_cover f hf
  obtain ⟨m, U, hm, hU, hu, _, walk, size⟩ := ht n W ho hcov
  choose k hk using fun i ↦ (hU i).2.2
  let g := fun i ↦ c (k i)
  have hc (i) : ContinuousOn (g i) (U i) := (hw _).1.mono (hk i)
  have he (i x) (hx : x ∈ U i) : Complex.exp (g i x) = f x := (hw _).2.1 _ (hk i hx)
  have diff (i j) : ∃ d : ℂ, ∀ x ∈ U i ∩ U j, g i x - g j x = d := by
    by_cases h : (U i ∩ U j).Nonempty
    · obtain ⟨y, hi, hj⟩ := h
      refine ⟨g i y - g j y, fun x hx ↦ ?_⟩
      have ha : Complex.log (f x / f y) = g i x - g i y :=
        (hw _).2.2 _ (hk i hx.1) _ (hk i hi)
      have hb : Complex.log (f x / f y) = g j x - g j y :=
        (hw _).2.2 _ (hk j hx.2) _ (hk j hj)
      linear_combination hb - ha
    · exact ⟨0, fun x hx ↦ (h ⟨x, hx⟩).elim⟩
  choose d hd using diff
  let o : Fin m := ⟨0, hm⟩
  obtain ⟨v, hv, hdiff⟩ := potential U walk size o d
  let b := fun i x ↦ g i x + v i
  have agree (i j x) (hi : x ∈ U i) (hj : x ∈ U j) : b i x = b j x := by
    have aux (r s) (hrs : r < s) (hr : x ∈ U r) (hs : x ∈ U s) : b r x = b s x := by
      dsimp [b]
      linear_combination hd r s x ⟨hr, hs⟩ - hdiff r s hrs ⟨x, hr, hs⟩
    rcases lt_trichotomy i j with h | rfl | h
    · exact aux i j h hi hj
    · rfl
    · exact (aux j i h hj hi).symm
  have ev (i j) (h : (U i ∩ U j).Nonempty) : Complex.exp (v i) = Complex.exp (v j) := by
    obtain ⟨x, hi, hj⟩ := h
    have h' := congrArg Complex.exp (agree i j x hi hj)
    simp only [b, Complex.exp_add, he i x hi, he j x hj] at h'
    exact mul_left_cancel₀ (hf x) h'
  have hmem (x : X) : ∃ i, x ∈ U i := mem_iUnion.mp (hu.symm ▸ mem_univ x)
  choose p hp using hmem
  let F := fun x ↦ b (p x) x
  have cont : Continuous F := by
    refine continuous_iff_continuousAt.mpr fun x ↦ ?_
    have hr : ContinuousOn F (U (p x)) := ((hc (p x)).add continuousOn_const).congr
      (fun y hy ↦ agree (p y) (p x) y (hp y) hy)
    exact hr.continuousAt ((hU _).1.mem_nhds (hp x))
  refine ⟨⟨F, cont⟩, fun x ↦ ?_⟩
  change Complex.exp (g (p x) x + v (p x)) = f x
  rw [Complex.exp_add, he _ _ (hp x), constant_of_meeting U walk _ ev (p x) o, hv,
    Complex.exp_zero, mul_one]

end TopologyByExample.PlaneFixedPoint

end
end _Consolidated_017

-- Source: VaughanCharges/Compact.lean
section _Consolidated_018

/-!
# First countability and ω-boundedness of the Vaughan charges

At a charge supported by a cut, convergence on the countably many clopens
inside that cut controls convergence on every clopen. For any countable
family of supported charges, the supporting ranks are bounded by one
countable ordinal, so the entire family has compact closure.

This file was written by Codex (OpenAI's AI model) working under the direction
of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.VaughanCharges

/-- Ambient clopen sets contained in the specified cut. -/
abbrev CutClopens (α : OmegaOne) := {A : Clopens VaughanSpace // A ≤ cut α}

private theorem countable_cutClopens (α : OmegaOne) : Countable (CutClopens α) := by
  let C : Set VaughanSpace := cut α
  let : Countable C := (VaughanSpace.countable_setOf_rank_le α).to_subtype
  let : CompactSpace C := isCompact_iff_compactSpace.mp (isCompact_cut α)
  let : Countable (Clopens C) := Clopens.countable_iff_secondCountable.mpr inferInstance
  let t (A : CutClopens α) : Clopens C :=
    ⟨Subtype.val ⁻¹' (A.val : Set VaughanSpace), A.val.isClopen.preimage continuous_subtypeVal⟩
  refine (show Function.Injective t from ?_).countable
  intro A B h
  apply Subtype.ext
  apply SetLike.ext
  intro x
  constructor
  · intro hx
    have hxt : (⟨x, A.property hx⟩ : C) ∈ t A := hx
    exact (h ▸ hxt : (⟨x, A.property hx⟩ : C) ∈ t B)
  · intro hx
    have hxt : (⟨x, B.property hx⟩ : C) ∈ t B := hx
    exact (h.symm ▸ hxt : (⟨x, B.property hx⟩ : C) ∈ t A)

/-- The evaluation coordinates from clopens contained in a given cut. -/
def restrictCut (α : OmegaOne) (f : Space) (A : CutClopens α) : ℝ := f.val A.val

/-- The evaluations on a fixed collection of clopen sets are continuous. -/
theorem continuous_restrictCut (α : OmegaOne) : Continuous (restrictCut α) :=
  continuous_pi fun A ↦ (continuous_apply A.val).comp continuous_subtypeVal

private theorem nhds_eq_comap_restrictCut (f : Space) {α : OmegaOne}
    (hf : f.val (cut α) = 1) : 𝓝 f = comap (restrictCut α) (𝓝 (restrictCut α f)) := by
  apply le_antisymm ((continuous_restrictCut α).continuousAt.tendsto.le_comap)
  apply tendsto_id'.mp
  apply IsInducing.subtypeVal.tendsto_nhds_iff.mpr
  apply tendsto_pi_nhds.mpr
  intro A
  let l := comap (restrictCut α) (𝓝 (restrictCut α f))
  let A' : CutClopens α := ⟨A ⊓ cut α, inf_le_right⟩
  let C : CutClopens α := ⟨cut α, le_rfl⟩
  have hR : Tendsto (restrictCut α) l (𝓝 (restrictCut α f)) := tendsto_comap
  have hcoord (B : CutClopens α) :
      Tendsto (fun g : Space ↦ g.val B.val) l (𝓝 (f.val B.val)) := by
    change Tendsto ((fun r : CutClopens α → ℝ ↦ r B) ∘ restrictCut α) l
      (𝓝 (restrictCut α f B))
    exact (continuous_apply B).continuousAt.tendsto.comp hR
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  have he₁ := Metric.tendsto_nhds.mp (hcoord A') (ε / 2) (half_pos hε)
  have he₂ := Metric.tendsto_nhds.mp (hcoord C) (ε / 2) (half_pos hε)
  filter_upwards [he₁, he₂] with g hg₁ hg₂
  have hgL := (probability g).mono (show A ⊓ cut α ≤ A from inf_le_left)
  have hgU := (probability g).sub_inf_le A (cut α)
  have hfA := (probability f).eq_inf_of_mass_one A (cut α) hf
  change dist (g.val (A ⊓ cut α)) (f.val (A ⊓ cut α)) < ε / 2 at hg₁
  change dist (g.val (cut α)) (f.val (cut α)) < ε / 2 at hg₂
  change dist (g.val A) (f.val A) < ε
  rw [Real.dist_eq, abs_lt] at hg₁ hg₂ ⊢
  rw [hf] at hg₂
  exact ⟨by linarith [hg₁.1], by linarith [hg₁.2, hg₂.1]⟩

instance : FirstCountableTopology Space := by
  constructor
  intro f
  obtain ⟨α, hf⟩ := exists_cut_mass_one f
  let : Countable (CutClopens α) := countable_cutClopens α
  rw [nhds_eq_comap_restrictCut f hf]
  infer_instance

/-- Every countable family of charges lies in the face of one cut. -/
theorem exists_face_of_countable (S : Set Space) (hS : S.Countable) :
    ∃ α, ∀ f ∈ S, f.val ∈ Face α := by
  choose β hβ using exists_cut_mass_one
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable (hS.image β)
  exact ⟨α, fun f hf ↦ face_mono (hα (mem_image_of_mem β hf)) ⟨probability f, hβ f⟩⟩

/-- The closure of any countable set of charges is compact. -/
theorem omegaBounded (S : Set Space) (hS : S.Countable) : IsCompact (closure S) := by
  obtain ⟨α, hα⟩ := exists_face_of_countable S hS
  have hface : Face α ⊆ carrier := subset_iUnion Face α
  have hc : IsCompact ((Subtype.val : Space → Cube) ⁻¹' Face α) :=
    IsInducing.subtypeVal.isCompact_iff.mpr (by
      rw [image_preimage_eq_of_subset]
      · exact isCompact_face α
      · rw [Subtype.range_coe]
        exact hface)
  exact hc.of_isClosed_subset isClosed_closure <| closure_minimal hα <|
    (hc.isClosed : IsClosed ((Subtype.val : Space → Cube) ⁻¹' Face α))

instance : CountablyCompactSpace Space := countablyCompactSpace_of_omegaBounded omegaBounded

end TopologyByExample.VaughanCharges

end
end _Consolidated_018

-- Source: VaughanCharges/Dirac.lean
section _Consolidated_019

/-!
# The closed copy of Vaughan's space in its space of charges

A charge has full mass on a compact open initial segment. The neighbourhood defined
by positive mass on that segment meets the point masses only at points of that
segment. Compactness then makes the point-mass embedding a closed map.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.VaughanCharges

private def value (x : VaughanSpace) (A : Clopens VaughanSpace) : ℝ := by
  classical
  exact if x ∈ A then 1 else 0

private theorem value_mem (x : VaughanSpace) (A : Clopens VaughanSpace) (h : x ∈ A) :
    value x A = 1 := by classical simp [value, h]

private theorem value_notMem (x : VaughanSpace) (A : Clopens VaughanSpace) (h : x ∉ A) :
    value x A = 0 := by classical simp [value, h]

private theorem isProbability_value (x : VaughanSpace) : IsProbability (value x) := by
  classical
  refine ⟨fun A ↦ ?_, ?_, fun {A B} hAB ↦ ?_⟩
  · by_cases h : x ∈ A <;> simp [value, h]
  · exact value_mem _ _ (mem_univ _)
  · have h : ¬(x ∈ A ∧ x ∈ B) := by
      rintro ⟨ha, hb⟩
      have hi : x ∈ A ⊓ B := ⟨ha, hb⟩
      rw [hAB.eq_bot] at hi
      exact hi
    have hu : x ∈ A ⊔ B ↔ x ∈ A ∨ x ∈ B := Iff.rfl
    by_cases ha : x ∈ A <;> by_cases hb : x ∈ B <;> simp_all [value]

/-- The point mass records the clopen neighbourhoods of a Vaughan-space point. -/
def dirac (x : VaughanSpace) : Space :=
  ⟨value x, mem_iUnion.mpr ⟨VaughanSpace.rank x, isProbability_value x,
    value_mem _ _ (by simp [mem_cut])⟩⟩

private theorem continuous_dirac : Continuous dirac := by
  classical
  apply Continuous.subtype_mk
  apply continuous_pi
  intro A
  change Continuous (fun x : VaughanSpace ↦ if x ∈ A then (1 : ℝ) else 0)
  exact A.isClopen.continuous_indicator (continuous_const (y := (1 : ℝ)))

private theorem dirac_injective : Function.Injective dirac := by
  classical
  intro x y h
  by_contra hn
  obtain ⟨U, hU, hx, hsub⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open
    (show x ∈ ({y} : Set VaughanSpace)ᶜ from hn) isClosed_singleton.isOpen_compl
  let A : Clopens VaughanSpace := ⟨U, hU⟩
  have hy : y ∉ A := fun hy ↦ (hsub hy) rfl
  have he := congrArg (fun f : Space ↦ f.val A) h
  change value x A = value y A at he
  rw [value_mem _ _ hx, value_notMem _ _ hy] at he
  norm_num at he

private theorem isClosedMap_dirac : IsClosedMap dirac := by
  intro S hS
  apply closure_subset_iff_isClosed.mp
  intro f hf
  obtain ⟨a, ha⟩ := mem_iUnion.mp f.property
  have hmass : f.val (cut a) = 1 := ha.2
  let U : Set Space := {g | 0 < g.val (cut a)}
  have hU : IsOpen U := isOpen_lt continuous_const ((continuous_apply _).comp continuous_subtypeVal)
  have hfu : f ∈ U := by change 0 < f.val (cut a); rw [hmass]; norm_num
  let K : Set VaughanSpace := S ∩ cut a
  have hK : IsCompact K :=
    (VaughanSpace.isCompact_setOf_rank_le a).inter_left hS
  have hi : (dirac '' S) ∩ U ⊆ dirac '' K := by
    rintro g ⟨⟨x, hx, rfl⟩, hg⟩
    refine ⟨x, ⟨hx, ?_⟩, rfl⟩
    by_contra hn
    change 0 < value x (cut a) at hg
    rw [value_notMem _ _ hn] at hg
    exact lt_irrefl _ hg
  obtain ⟨x, hx, rfl⟩ := (closure_minimal hi (hK.image continuous_dirac).isClosed)
    (hU.closure_inter ⟨hf, hfu⟩)
  exact ⟨x, hx.1, rfl⟩

/-- The point masses form a closed copy of Vaughan's nonnormal space. -/
theorem isClosedEmbedding_dirac : IsClosedEmbedding dirac :=
  .of_continuous_injective_isClosedMap continuous_dirac dirac_injective isClosedMap_dirac

/-- The space of bounded-support charges on Vaughan's space is nonnormal. -/
theorem not_normal : ¬NormalSpace Space :=
  fun _ ↦ VaughanSpace.not_normalSpace isClosedEmbedding_dirac.normalSpace

end TopologyByExample.VaughanCharges

end
end _Consolidated_019

-- Source: ProperFsigma/Parameters.lean
section _Consolidated_020

/-!
# A Baire parametrization of the valid Fσ codes

The two sequences witnessing failure to be Gδ are included as part of the parameter.
All their required properties can then be tested by countably many Borel conditions.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace MeasureTheory
namespace TopologyByExample.OpenProblems.Solutions.ProperFsigma

local instance : PolishSpace (Basic → Bool) := PolishSpace.mk
local instance : PolishSpace Bits := PolishSpace.mk
local instance : PolishSpace Witness := by
  have : IsCompletelyMetrizableSpace (ℕ → Baire) := inferInstance
  have : IsCompletelyMetrizableSpace ((ℕ → Baire) × (ℕ → Baire)) :=
    IsCompletelyMetrizableSpace.prod
  have : IsCompletelyMetrizableSpace Witness := IsCompletelyMetrizableSpace.prod
  exact PolishSpace.mk
/-- Use the Borel σ-algebra of the topology of witnesses. -/
local instance : MeasurableSpace Witness := borel _
local instance : BorelSpace Witness := ⟨rfl⟩

/-- Codes containing a certificate of failure to be Gδ. -/
def valid : Set Witness := {w | Cert (eval w.1) w.2.1 w.2.2}

private theorem measurable_eval (f : Witness → Baire) (hf : Continuous f) :
    MeasurableSet {w : Witness | f w ∈ eval w.1} := by
  change MeasurableSet {w : Witness | ∃ n, Row w.1 n (f w)}
  rw [ofPred_exists]
  exact MeasurableSet.iUnion fun n ↦
    ((closed_row n).preimage (continuous_fst.prodMk hf)).measurableSet

private theorem measurable_hits (f : Witness → ℕ → Baire) (hf : Continuous f) (U : Basic) :
    MeasurableSet {w : Witness | Hits (f w) U} := by
  change MeasurableSet {w : Witness | ∃ n, f w n ∈ U.val}
  rw [ofPred_exists]
  exact MeasurableSet.iUnion fun n ↦ ((isOpen_of_mem_countableBasis U.property).preimage
    ((continuous_apply n).comp hf)).measurableSet

/-- The witness conditions on the code form a Borel set. -/
theorem measurable_valid : MeasurableSet valid := by
  have he : valid = (⋂ n, {w : Witness | w.2.1 n ∈ eval w.1}) ∩
      (⋂ n, {w : Witness | w.2.2 n ∉ eval w.1}) ∩
      ⋂ U : Basic, {w : Witness | Hits w.2.1 U ↔ Hits w.2.2 U} := by
    ext w
    simp only [valid, Cert, mem_ofPred_eq, mem_inter_iff, mem_iInter, range_subset_iff,
      ← hits_iff_closures, mem_compl_iff, and_assoc]
  rw [he]
  exact ((MeasurableSet.iInter fun n ↦ measurable_eval _ ((continuous_apply n).comp
    (continuous_fst.comp continuous_snd))).inter (MeasurableSet.iInter fun n ↦
    (measurable_eval _ ((continuous_apply n).comp
      (continuous_snd.comp continuous_snd))).compl)).inter
    (MeasurableSet.iInter fun U ↦ (measurable_hits _ (continuous_fst.comp continuous_snd) U).iff
      (measurable_hits _ (continuous_snd.comp continuous_snd) U))

private theorem dense_compl_range (s : ℕ → Baire) : Dense (range s)ᶜ := by
  intro x
  let f (n k : ℕ) := if k < n then x k else s (k - n) k + 1
  have h : Tendsto f atTop (𝓝 x) := by
    apply tendsto_pi_nhds.mpr
    intro k
    apply tendsto_nhds_of_eventually_eq
    filter_upwards [eventually_gt_atTop k] with n hn
    simp [f,hn]
  apply mem_closure_of_tendsto h
  filter_upwards with n
  rintro ⟨j,hj⟩
  have := congrFun hj (j+n)
  simp [f, Nat.not_lt.mpr (show n ≤ j+n by omega)] at this

/-- There is a proper Fσ set in Baire space, namely the range of a dense sequence. -/
theorem valid_nonempty : valid.Nonempty := by
  obtain ⟨s,hs⟩ := exists_dense_seq Baire
  have hc := (countable_range s).isGδ_compl
  have hn : ¬ IsGδ (range s) := by
    intro h
    have a : range s ∈ residual Baire := mem_residual.mpr ⟨_, Subset.rfl,h,hs⟩
    have b : (range s)ᶜ ∈ residual Baire :=
      mem_residual.mpr ⟨_, Subset.rfl,hc,dense_compl_range s⟩
    obtain ⟨_,hx,hnx⟩ := (dense_of_mem_residual (inter_mem a b)).nonempty
    exact hnx hx
  obtain ⟨p,q,hpq⟩ := exists_cert hn
  obtain ⟨b,hb⟩ := code_for (fun n ↦ {s n}) (fun _ ↦ isClosed_singleton)
  have hr : eval b = range s := by
    ext x
    simp only [eval, mem_ofPred_eq, hb, mem_singleton_iff, mem_range]
    exact exists_congr fun _ ↦ eq_comm
  exact ⟨(b,p,q), show Cert (eval b) p q from hr ▸ hpq⟩

/-- Continuous parametrization of all valid codes with their certificates. -/
theorem parameterization : ∃ f : Baire → Witness, Continuous f ∧ range f = valid := by
  obtain ⟨Y,tY,hY,g,hg,hr⟩ :=
    analyticSet_iff_exists_polishSpace_range.mp measurable_valid.analyticSet
  obtain ⟨_,y,hy⟩ := hr.symm ▸ valid_nonempty
  have : Nonempty Y := ⟨y⟩
  obtain ⟨f,hf,hs⟩ := PolishSpace.exists_nat_nat_continuous_surjective Y
  exact ⟨g ∘ f, hg.comp hf, (hs.range_comp g).trans hr⟩

end TopologyByExample.OpenProblems.Solutions.ProperFsigma

end
end _Consolidated_020
