/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Instances.Irrational
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic

/-!
# Rational-preserving interpolation on two irrational inputs

Trapezoidal functions with integral slopes and rational breakpoints approximate the indicator of
a singleton. Weighting them by successive rational approximations to the desired value gives a
uniformly convergent series. At every other point the sum is finite.

This file was written by Codex (OpenAI's AI model) under the direction of Evgenii Pavlov.
-/

open Filter Finset Topology

namespace TopologyByExample.OpenProblems.Solutions.RationalInterpolation

private noncomputable def bump (a : ℝ) (n : ℕ) (t : ℝ) : ℝ :=
  max 0 (min 1 (2 - |(n : ℝ) * t - ⌊(n : ℝ) * a⌋|))

private theorem bounds (a : ℝ) (n : ℕ) (t : ℝ) :
    0 ≤ bump a n t ∧ bump a n t ≤ 1 := by
  exact ⟨le_max_left _ _, max_le (by norm_num) (min_le_left _ _)⟩

private theorem bump_self (a : ℝ) (n : ℕ) : bump a n a = 1 := by
  have hl := Int.floor_le ((n : ℝ) * a)
  have hu := Int.lt_floor_add_one ((n : ℝ) * a)
  simp only [bump, abs_of_nonneg (sub_nonneg.mpr hl)]
  rw [min_eq_left (by linarith), max_eq_right (by norm_num)]

private theorem bump_rat (a : ℝ) (n : ℕ) (q : ℚ) :
    ∃ r : ℚ, bump a n q = r := by
  refine ⟨max 0 (min 1 (2 - |(n : ℚ) * q - ⌊(n : ℝ) * a⌋|)), ?_⟩
  simp [bump]

private theorem eventually_off {a t : ℝ} (ht : t ≠ a) :
    ∃ N : ℕ, ∀ n ≥ N, bump a n t = 0 := by
  have hd : 0 < |t-a| := abs_pos.mpr (sub_ne_zero.mpr ht)
  obtain ⟨N, hN⟩ := exists_nat_gt (3 / |t-a|)
  refine ⟨N, fun n hn ↦ ?_⟩
  have hprod : 3 < (n : ℝ) * |t-a| :=
    (div_lt_iff₀ hd).mp (hN.trans_le (by exact_mod_cast hn))
  have htri := abs_sub_le ((n : ℝ) * t) (⌊(n : ℝ) * a⌋ : ℝ) ((n : ℝ) * a)
  rw [← mul_sub, abs_mul, abs_of_nonneg (Nat.cast_nonneg n)] at htri
  have hl := Int.floor_le ((n : ℝ) * a)
  have hu := Int.lt_floor_add_one ((n : ℝ) * a)
  rw [abs_of_nonpos (sub_nonpos.mpr hl)] at htri
  unfold bump
  apply max_eq_left
  exact (min_le_right _ _).trans (by linarith)

private theorem one_point {a : ℝ} (ha : Irrational a) (u : ℝ) :
    ∃ f : ℝ → ℝ, Continuous f ∧ (∀ q : ℚ, ∃ r : ℚ, f q = r) ∧ f a = u := by
  let w (n : ℕ) : ℝ := (1/2 : ℝ)^n
  have pos (n : ℕ) : 0 < w n := by dsimp [w]; positivity
  choose r low high using fun n ↦ exists_rat_btwn (sub_lt_self u (pos n))
  let c (n : ℕ) : ℚ := r (n+1) - r n
  have hw : Summable w := summable_geometric_of_norm_lt_one (by norm_num)
  have hbound (n : ℕ) : |(c n : ℝ)| ≤ w (n+1) + w n := by
    simp only [c,Rat.cast_sub,abs_le]
    constructor <;> linarith [low n, high n, low (n+1), high (n+1), pos n, pos (n+1)]
  have weight : Summable (fun n ↦ w (n+1) + w n) :=
    (hw.comp_injective (show Function.Injective (fun n : ℕ ↦ n+1) from Nat.succ_injective)).add hw
  let term (n : ℕ) (t : ℝ) := (c n : ℝ) * bump a n t
  have est (n : ℕ) (t : ℝ) : ‖term n t‖ ≤ w (n+1) + w n := by
    change ‖(c n : ℝ) * bump a n t‖ ≤ _
    rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (bounds a n t).1]
    exact (mul_le_of_le_one_right (abs_nonneg _) (bounds a n t).2).trans (hbound n)
  have cont (n : ℕ) : Continuous (term n) := by dsimp [term,bump]; fun_prop
  refine ⟨fun t ↦ (r 0 : ℝ) + ∑' n, term n t,
    continuous_const.add (continuous_tsum cont weight est),
    fun q ↦ ?_, ?_⟩
  · obtain ⟨N, hN⟩ := eventually_off (ha.ne_rat q).symm
    choose v hv using fun n ↦ bump_rat a n q
    refine ⟨r 0 + ∑ n ∈ range N, c n * v n, ?_⟩
    dsimp only
    rw [tsum_eq_sum (f := fun n ↦ term n (q : ℝ)) (s := range N) (fun n hn ↦ by
      simp [term,hN n (by simpa using hn)])]
    simp [term,hv]
  · have hr : Tendsto (fun n ↦ (r n : ℝ)) atTop (𝓝 u) := by
      apply tendsto_of_tendsto_of_tendsto_of_le_of_le
        (g := fun n ↦ u - w n) (h := fun _ : ℕ ↦ u)
      · simpa using tendsto_const_nhds.sub hw.tendsto_atTop_zero
      · exact tendsto_const_nhds
      · exact fun n ↦ (low n).le
      · exact fun n ↦ (high n).le
    have hpartial (N : ℕ) : ∑ n ∈ range N, term n a = (r N : ℝ) - (r 0 : ℝ) := by
      simpa [term,bump_self,c] using Finset.sum_range_sub (fun n ↦ (r n : ℝ)) N
    have hs := (weight.of_norm_bounded (fun n ↦ est n a)).hasSum.tendsto_sum_nat
    simp_rw [hpartial] at hs
    have eqn := tendsto_nhds_unique hs (hr.sub_const (r 0 : ℝ))
    linarith

/-- Interpolate two prescribed values at distinct irrational points, preserving rationality
on every rational input. -/
public theorem exists_pair {a b : ℝ} (ha : Irrational a) (hb : Irrational b) (hne : a ≠ b)
    (u v : ℝ) : ∃ f : ℝ → ℝ, Continuous f ∧ (∀ q : ℚ, ∃ r : ℚ, f (q : ℝ) = (r : ℝ)) ∧
      f a = u ∧ f b = v := by
  obtain ⟨f, hf, rf, hfa⟩ := one_point ha u
  obtain ⟨g, hg, rg, hgb⟩ := one_point hb v
  obtain ⟨n, hn⟩ := eventually_off hne.symm
  obtain ⟨m, hm⟩ := eventually_off hne
  refine ⟨fun t ↦ bump a n t * f t + bump b m t * g t, ?_, fun q ↦ ?_, ?_, ?_⟩
  · unfold bump
    fun_prop
  · obtain ⟨i, hi⟩ := bump_rat a n q
    obtain ⟨j, hj⟩ := bump_rat b m q
    obtain ⟨k, hk⟩ := rf q
    obtain ⟨l, hl⟩ := rg q
    exact ⟨i*k+j*l, by simp [hi,hj,hk,hl]⟩
  · simp [bump_self,hm m le_rfl,hfa]
  · simp [bump_self,hn n le_rfl,hgb]

end TopologyByExample.OpenProblems.Solutions.RationalInterpolation
