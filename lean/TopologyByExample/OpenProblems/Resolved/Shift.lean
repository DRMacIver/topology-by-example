/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Gauges

/-!
# Continuous coordinates on topological vector spaces

For a nonzero vector `e` of a Hausdorff real topological vector space `V` there is a continuous
function `s : V → ℝ` with `s (x + t • e) = s x + t`. It is the mean of `t` with respect to the
weight `exp (- g (x - t • e) ^ 2)`, for a gauge `g` with `g e > 0`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology MeasureTheory

namespace TopologyByExample.OpenProblems.Resolved.BasicHomogeneity

section shift

variable {V : Type*} [AddCommGroup V] [Module ℝ V] [TopologicalSpace V]

/-- The function `s` is a coordinate in the direction `e`. -/
structure IsShift (e : V) (s : V → ℝ) : Prop where
  continuous : Continuous s
  add_smul : ∀ x (t : ℝ), s (x + t • e) = s x + t

variable [IsTopologicalAddGroup V] [ContinuousSMul ℝ V]

/-- Every nonzero vector of a Hausdorff topological vector space has a continuous coordinate. -/
theorem exists_isShift [T1Space V] {e : V} (he : e ≠ 0) : ∃ s, IsShift e s := by
  obtain ⟨g, hg, hge⟩ := exists_gauge (V := V) (O := {e}ᶜ) (isOpen_compl_singleton.mem_nhds he.symm)
  have hge : 1 ≤ g e := not_lt.1 fun h => hge h rfl
  have hj : Continuous fun p : V × ℝ => g (p.1 - p.2 • e) :=
    hg.continuous.comp (continuous_fst.sub (continuous_snd.smul continuous_const))
  let w : V → ℝ → ℝ := fun x t => Real.exp (-(g (x - t • e)) ^ 2)
  have hw : Continuous fun p : V × ℝ => w p.1 p.2 := Real.continuous_exp.comp (hj.pow 2).neg
  -- the weight is dominated locally uniformly
  have hbound : ∀ x₀, ∃ C : ℝ, ∀ᶠ x in 𝓝 x₀, ∀ t, w x t ≤ C * Real.exp (-(1 / 4) * t ^ 2) := by
    intro x₀
    have h1 : Continuous fun p : ℝ × V => g (p.1 • p.2 - e) :=
      hg.continuous.comp ((continuous_fst.smul continuous_snd).sub continuous_const)
    have h2 : ∀ᶠ p : ℝ × V in 𝓝 (0, x₀), 1 / 2 < g (p.1 • p.2 - e) := by
      refine h1.continuousAt.eventually_const_lt ?_
      have := hg.smul (-1) e
      rw [neg_one_smul, abs_neg, abs_one, one_mul] at this
      change 1 / 2 < g ((0 : ℝ) • x₀ - e)
      rw [zero_smul, zero_sub, this]
      linarith
    rw [nhds_prod_eq] at h2
    obtain ⟨P, hP, Q, hQ, hPQ⟩ := eventually_prod_iff.1 h2
    obtain ⟨δ, hδ, hPδ⟩ := Metric.eventually_nhds_iff.1 hP
    refine ⟨Real.exp ((2 / δ) ^ 2 / 4), hQ.mono fun x hx t => ?_⟩
    rw [← Real.exp_add]
    refine Real.exp_le_exp.2 ?_
    by_cases ht : |t| < 2 / δ
    · have h3 : t ^ 2 ≤ (2 / δ) ^ 2 := by
        rw [← sq_abs]
        exact pow_le_pow_left₀ (abs_nonneg t) ht.le 2
      nlinarith [sq_nonneg (g (x - t • e))]
    · have ht0 : 0 < |t| := (by positivity : 0 < 2 / δ).trans_le (not_lt.1 ht)
      have ht1 : t ≠ 0 := abs_pos.1 ht0
      have h3 : 1 / 2 < g (t⁻¹ • x - e) := by
        refine hPQ (x := t⁻¹) (hPδ ?_) hx
        rw [Real.dist_eq, sub_zero, abs_inv]
        have h4 := not_lt.1 ht
        rw [inv_lt_comm₀ ht0 hδ]
        refine lt_of_lt_of_le ?_ h4
        rw [inv_eq_one_div]
        exact div_lt_div_of_pos_right (by norm_num) hδ
      have h4 : g (x - t • e) = |t| * g (t⁻¹ • x - e) := by
        rw [← hg.smul, smul_sub, smul_inv_smul₀ ht1]
      have h5 : |t| * (1 / 2) ≤ g (x - t • e) := by
        rw [h4]
        exact mul_le_mul_of_nonneg_left h3.le ht0.le
      have h6 := pow_le_pow_left₀ (by positivity) h5 2
      rw [mul_pow, sq_abs] at h6
      nlinarith [sq_nonneg (2 / δ)]
  have hint : ∀ x, Integrable (w x) := fun x => by
    obtain ⟨C, hC⟩ := hbound x
    refine Integrable.mono'
      ((integrable_exp_neg_mul_sq (by norm_num : (0 : ℝ) < 1 / 4)).const_mul C)
      (hw.comp (Continuous.prodMk_right x)).aestronglyMeasurable (Eventually.of_forall fun t => ?_)
    rw [Real.norm_eq_abs, abs_of_pos (Real.exp_pos _)]
    exact hC.self_of_nhds t
  have hbdd : ∀ (C t : ℝ), 0 ≤ C → ∀ x, w x t ≤ C * Real.exp (-(1 / 4) * t ^ 2) →
      |t * w x t| ≤ C * |t * Real.exp (-(1 / 4) * t ^ 2)| := fun C t _ x h => by
    rw [abs_mul, abs_mul, abs_of_pos (Real.exp_pos _), abs_of_pos (Real.exp_pos _)]
    calc |t| * w x t ≤ |t| * (C * Real.exp (-(1 / 4) * t ^ 2)) :=
          mul_le_mul_of_nonneg_left h (abs_nonneg t)
      _ = _ := by ring
  have hC0 : ∀ (C : ℝ) x, (∀ t, w x t ≤ C * Real.exp (-(1 / 4) * t ^ 2)) → 0 ≤ C := fun C x h => by
    have := (Real.exp_pos _).trans_le (h 0)
    simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, mul_zero, Real.exp_zero,
      mul_one] at this
    exact this.le
  have hI : ∀ C : ℝ, Integrable fun t : ℝ => C * |t * Real.exp (-(1 / 4) * t ^ 2)| := fun C =>
    (integrable_mul_exp_neg_mul_sq (by norm_num : (0 : ℝ) < 1 / 4)).abs.const_mul C
  have hint' : ∀ x, Integrable fun t => t * w x t := fun x => by
    obtain ⟨C, hC⟩ := hbound x
    have hC := hC.self_of_nhds
    exact Integrable.mono' (hI C)
      (continuous_id.mul (hw.comp (Continuous.prodMk_right x))).aestronglyMeasurable
      (Eventually.of_forall fun t => hbdd C t (hC0 C x hC) x (hC t))
  let D : V → ℝ := fun x => ∫ t, w x t
  let M : V → ℝ := fun x => ∫ t, t * w x t
  have hDc : Continuous D := continuous_iff_continuousAt.2 fun x => by
    obtain ⟨C, hC⟩ := hbound x
    refine continuousAt_integral hw volume
      ((integrable_exp_neg_mul_sq (by norm_num : (0 : ℝ) < 1 / 4)).const_mul C)
      (hC.mono fun y hy t => ?_)
    rw [abs_of_pos (Real.exp_pos _)]
    exact hy t
  have hMc : Continuous M := continuous_iff_continuousAt.2 fun x => by
    obtain ⟨C, hC⟩ := hbound x
    exact continuousAt_integral (f := fun x t => t * w x t) (continuous_snd.mul hw) volume (hI C)
      (hC.mono fun y hy t => hbdd C t (hC0 C y hy) y (hy t))
  have hD : ∀ x, 0 < D x := fun x => integral_exp_pos (hint x)
  refine ⟨fun x => M x / D x, hMc.div hDc fun x => (hD x).ne', fun x u => ?_⟩
  have hwu : ∀ t, w (x + u • e) t = w x (t - u) := fun t => by
    simp only [w]
    rw [sub_smul, sub_sub_eq_add_sub]
  have h1 : D (x + u • e) = D x := by
    simp only [D, hwu]
    exact integral_sub_right_eq_self (w x) u
  have h2 : M (x + u • e) = M x + u * D x := by
    simp only [M, D, hwu]
    have h3 := integral_sub_right_eq_self (μ := volume) (fun t => (t + u) * w x t) u
    simp only [sub_add_cancel] at h3
    rw [h3, ← integral_const_mul, ← integral_add (hint' x) ((hint x).const_mul u)]
    exact integral_congr_ae (Eventually.of_forall fun t => by ring)
  change M (x + u • e) / D (x + u • e) = M x / D x + u
  rw [h1, h2, add_div, mul_div_cancel_right₀ _ (hD x).ne']

end shift

end TopologyByExample.OpenProblems.Resolved.BasicHomogeneity
