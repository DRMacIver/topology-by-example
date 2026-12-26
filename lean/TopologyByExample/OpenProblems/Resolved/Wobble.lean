/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

import Mathlib.Topology.Instances.Irrational
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Topology.Algebra.InfiniteSum.Real
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.Normed.Group.Tannery
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Topology.Algebra.Order.Archimedean
import Mathlib.Tactic

/-!
# A function continuous at the irrationals and oscillating over a square at each rational

For a bounded function `g` that is continuous away from `0` let
`wobble g t = ∑ q, c q * g (t - q)`, summed over the rationals with positive summable weights.
It is continuous at every irrational number, and near a rational `p` it is the sum of a function
continuous at `p` and of `c p * g (t - p)`. We use it for `g₁ s = sin (1 / s)` and
`g₂ s = sin ((1 / s) ^ 2)`: the pair `(g₁ s, g₂ s)` comes close to every point of `[-1, 1]²` as `s`
decreases to `0`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.WobblingLines

/-- Positive summable weights on the rationals. -/
noncomputable def weight (q : ℚ) : ℝ := (1 / 2) ^ Encodable.encode q

theorem weight_le_one (q : ℚ) : weight q ≤ 1 :=
  pow_le_one₀ (a := (1 / 2 : ℝ)) (by norm_num) (by norm_num)

theorem weight_pos (q : ℚ) : 0 < weight q := by
  unfold weight
  positivity

theorem summable_weight : Summable weight :=
  summable_geometric_two_encode

/-- The part of the wobble that is continuous at the rational `p`. -/
noncomputable def rest (g : ℝ → ℝ) (p : ℚ) (t : ℝ) : ℝ :=
  ∑' q : ℚ, if q = p then 0 else weight q * g (t - q)

/-- The weighted sum of the translates of `g` by all rationals. -/
noncomputable def wobble (g : ℝ → ℝ) (t : ℝ) : ℝ :=
  ∑' q : ℚ, weight q * g (t - q)

variable {g : ℝ → ℝ}

theorem wobble_eq (hb : ∀ s, |g s| ≤ 1) (p : ℚ) (t : ℝ) :
    wobble g t = weight p * g (t - p) + rest g p t := by
  have hs : Summable fun q : ℚ ↦ weight q * g (t - q) := by
    refine Summable.of_norm_bounded summable_weight fun q ↦ ?_
    rw [norm_mul, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_pos (weight_pos q)]
    exact mul_le_of_le_one_right (weight_pos q).le (hb _)
  exact hs.tsum_eq_add_tsum_ite p

theorem continuousAt_rest (hb : ∀ s, |g s| ≤ 1) (hc : ∀ s, s ≠ 0 → ContinuousAt g s) (p : ℚ)
    {t : ℝ} (ht : ∀ q : ℚ, q ≠ p → t ≠ q) : ContinuousAt (rest g p) t := by
  refine tendsto_tsum_of_dominated_convergence (bound := weight) summable_weight (fun q ↦ ?_)
    (Eventually.of_forall fun s q ↦ ?_)
  · by_cases hq : q = p
    · simp only [hq, ↓reduceIte]
      exact tendsto_const_nhds
    · simp only [hq, ↓reduceIte]
      have h1 : ContinuousAt (fun s : ℝ ↦ s - q) t := by fun_prop
      exact ((hc _ (sub_ne_zero.2 (ht q hq))).comp_of_eq h1 rfl).const_mul _
  · by_cases hq : q = p
    · simp only [hq, ↓reduceIte, norm_zero]
      exact (weight_pos p).le
    · simp only [hq, ↓reduceIte]
      rw [norm_mul, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_pos (weight_pos q)]
      exact mul_le_of_le_one_right (weight_pos q).le (hb _)

theorem continuousAt_wobble (hb : ∀ s, |g s| ≤ 1) (hc : ∀ s, s ≠ 0 → ContinuousAt g s) {t : ℝ}
    (ht : Irrational t) : ContinuousAt (wobble g) t := by
  have hne : ∀ q : ℚ, t ≠ q := fun q ↦ ht.ne_rat q
  have h : wobble g = fun s ↦ weight 0 * g (s - (0 : ℚ)) + rest g 0 s :=
    funext fun s ↦ wobble_eq hb 0 s
  rw [h]
  have h1 : ContinuousAt (fun s : ℝ ↦ s - (0 : ℚ)) t := by fun_prop
  exact (((hc _ (sub_ne_zero.2 (hne 0))).comp_of_eq h1 rfl).const_mul _).add
    (continuousAt_rest hb hc 0 fun q _ ↦ hne q)

/-- The first oscillating function. -/
noncomputable def osc₁ (s : ℝ) : ℝ := Real.sin (1 / s)

/-- The second oscillating function. -/
noncomputable def osc₂ (s : ℝ) : ℝ := Real.sin ((1 / s) ^ 2)

theorem abs_osc₁_le (s : ℝ) : |osc₁ s| ≤ 1 := Real.abs_sin_le_one _

theorem abs_osc₂_le (s : ℝ) : |osc₂ s| ≤ 1 := Real.abs_sin_le_one _

theorem continuousAt_osc₁ (s : ℝ) (hs : s ≠ 0) : ContinuousAt osc₁ s := by
  unfold osc₁
  exact Real.continuous_sin.continuousAt.comp (continuousAt_const.div continuousAt_id hs)

theorem continuousAt_osc₂ (s : ℝ) (hs : s ≠ 0) : ContinuousAt osc₂ s := by
  unfold osc₂
  exact Real.continuous_sin.continuousAt.comp
    ((continuousAt_const.div continuousAt_id hs).pow 2)

/-- Arbitrarily large `x` have `sin x` close to `a` and `sin (x ^ 2)` equal to `b`. -/
theorem exists_large {a b : ℝ} (ha : a ∈ Icc (-1 : ℝ) 1) (hb : b ∈ Icc (-1 : ℝ) 1) {ε : ℝ}
    (hε : 0 < ε) (N : ℝ) : ∃ x : ℝ, N < x ∧ |Real.sin x - a| < ε ∧ Real.sin (x ^ 2) = b := by
  have hπ := Real.pi_pos
  obtain ⟨n, hn⟩ := exists_nat_gt ((max N (max 1 (2 * Real.pi / ε)) - Real.arcsin a) /
    (2 * Real.pi))
  set X : ℝ := Real.arcsin a + n * (2 * Real.pi) with hX
  have hXM : max N (max 1 (2 * Real.pi / ε)) < X := by
    rw [div_lt_iff₀ (by positivity)] at hn
    linarith
  have hXN : N < X := (le_max_left _ _).trans_lt hXM
  have hX1 : 1 < X := ((le_max_left _ _).trans (le_max_right _ _)).trans_lt hXM
  have hXε : 2 * Real.pi / ε < X := ((le_max_right _ _).trans (le_max_right _ _)).trans_lt hXM
  obtain ⟨m, hm, -⟩ := existsUnique_add_zsmul_mem_Ico (show 0 < 2 * Real.pi by positivity)
    (Real.arcsin b) (X ^ 2)
  set y : ℝ := Real.arcsin b + m • (2 * Real.pi) with hy
  have hy0 : 0 ≤ y := (sq_nonneg X).trans hm.1
  have hxX : X ≤ √y := Real.le_sqrt_of_sq_le hm.1
  have hsq : √y ^ 2 = y := Real.sq_sqrt hy0
  have hdiff : √y - X < ε := by
    have h1 : (√y - X) * X ≤ 2 * Real.pi := by nlinarith [hm.2]
    have h2 : 2 * Real.pi < X * ε := by rwa [div_lt_iff₀ hε] at hXε
    by_contra hcon
    have : ε * X ≤ (√y - X) * X := mul_le_mul_of_nonneg_right (not_lt.1 hcon) (by linarith)
    linarith
  refine ⟨√y, hXN.trans_le hxX, ?_, ?_⟩
  · have hs : Real.sin X = a := by
      rw [hX, Real.sin_add_nat_mul_two_pi, Real.sin_arcsin ha.1 ha.2]
    rw [← hs]
    calc |Real.sin √y - Real.sin X| ≤ |√y - X| := Real.abs_sin_sub_sin_le _ _
      _ = √y - X := abs_of_nonneg (by linarith)
      _ < ε := hdiff
  · rw [hsq, hy, zsmul_eq_mul, Real.sin_add_int_mul_two_pi, Real.sin_arcsin hb.1 hb.2]

/-- To the right of a rational `p` there are irrational numbers arbitrarily close to `p` at which
the two oscillating functions are close to prescribed values in `[-1, 1]`. -/
theorem exists_irrational_near (p : ℚ) {a b : ℝ} (ha : a ∈ Icc (-1 : ℝ) 1)
    (hb : b ∈ Icc (-1 : ℝ) 1) {ε δ : ℝ} (hε : 0 < ε) (hδ : 0 < δ) :
    ∃ t : ℝ, Irrational t ∧ |t - p| < δ ∧ |osc₁ (t - p) - a| < ε ∧ |osc₂ (t - p) - b| < ε := by
  obtain ⟨x, hx, hxa, hxb⟩ := exists_large ha hb hε (max 1 (1 / δ))
  have hx0 : 0 < x := one_pos.trans ((le_max_left _ _).trans_lt hx)
  have hs0 : 0 < 1 / x := by positivity
  have hsδ : 1 / x < δ := by
    rw [one_div_lt hx0 hδ]
    exact (le_max_right _ _).trans_lt hx
  have hsub : ContinuousAt (fun t : ℝ ↦ t - p) ((p : ℝ) + 1 / x) := by fun_prop
  have hval : (p : ℝ) + 1 / x - p = 1 / x := by ring
  have h1 : ContinuousAt (fun t : ℝ ↦ osc₁ (t - p)) ((p : ℝ) + 1 / x) :=
    (continuousAt_osc₁ _ hs0.ne').comp_of_eq hsub hval
  have h2 : ContinuousAt (fun t : ℝ ↦ osc₂ (t - p)) ((p : ℝ) + 1 / x) :=
    (continuousAt_osc₂ _ hs0.ne').comp_of_eq hsub hval
  have e0 : ∀ᶠ t : ℝ in 𝓝 ((p : ℝ) + 1 / x), |t - p| < δ :=
    hsub.abs.eventually_lt_const (
      show |(p : ℝ) + 1 / x - p| < δ by
      rw [hval, abs_of_pos hs0]; exact hsδ)
  have e1 : ∀ᶠ t : ℝ in 𝓝 ((p : ℝ) + 1 / x), |osc₁ (t - p) - a| < ε :=
    (h1.sub continuousAt_const).abs.eventually_lt_const (
      show |osc₁ ((p : ℝ) + 1 / x - p) - a| < ε by
      rw [hval, osc₁, one_div_one_div]; exact hxa)
  have e2 : ∀ᶠ t : ℝ in 𝓝 ((p : ℝ) + 1 / x), |osc₂ (t - p) - b| < ε :=
    (h2.sub continuousAt_const).abs.eventually_lt_const (
      show |osc₂ ((p : ℝ) + 1 / x - p) - b| < ε by
      rw [hval, osc₂, one_div_one_div, hxb, sub_self, abs_zero]; exact hε)
  obtain ⟨t, ht, hti⟩ := mem_closure_iff_nhds.1 (dense_irrational ((p : ℝ) + 1 / x)) _
    (e0.and (e1.and e2))
  exact ⟨t, hti, ht.1, ht.2.1, ht.2.2⟩

end TopologyByExample.OpenProblems.Resolved.WobblingLines
