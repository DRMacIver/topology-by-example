/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.LemmaA2.Overlaps

@[expose] public section

/-! # LemmaA2, Long Rays

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)

/-! ## 18. The second case, Step 8: rays that leave `Ω` are long -/

section seq
variable {T : CuspTheory} {𝒰 : Ultrafilter ℕ} {c : ℕ → ℂ} {p : ℕ → ℕ} [∀ n, NeZero (p n)] {B : ∀ n, Cycle (c n) (p n)}
  {j : ℕ → ℕ} {Y : ℕ → Finset ℂ} {c₃ : ℝ}

namespace Setting
variable (S : Setting T 𝒰 B j Y c₃)
include S

/-- What is needed of one member of the sequence for lifting paths. -/
structure _root_.MLC.Ident.LiftOK (T : CuspTheory) (B : ∀ n, Cycle (c n) (p n)) (j : ℕ → ℕ) (Y : ℕ → Finset ℂ) (n : ℕ) : Prop where
  zero : Qc T B j Y n 0 = 0
  mem : pt (B n) 0 ∈ Y n
  diff : DifferentiableOn ℂ (Qc T B j Y n) (ball 0 1)
  dens : ∀ t ∈ ball (0 : ℂ) 1, t ≠ 0 → dens T B j Y n (Qc T B j Y n t) * ‖deriv (Qc T B j Y n) t‖ = 1 / (‖t‖ * Real.log (1 / ‖t‖))
  lift : ∀ (x : ℂ) (r : ℝ), (∀ y ∈ Y n, r ≤ ‖PsiI (B n) (j n) 0 y - x‖) → ∀ t ∈ ball (0 : ℂ) 1, t ≠ 0 →
    Qc T B j Y n t ∈ ball x r → ∃ σ : ℂ → ℂ, DifferentiableOn ℂ σ (ball x r) ∧ MapsTo σ (ball x r) (ball 0 1) ∧
      σ (Qc T B j Y n t) = t ∧ ∀ y ∈ ball x r, Qc T B j Y n (σ y) = y

lemma liftOK : ∀ᶠ n in 𝒰, LiftOK T B j Y n := by
  filter_upwards [S.Qc_zero, S.ev, S.Qc_diff, S.lift] with n h1 h2 h3 h4
  refine ⟨h1, h2.1 0, h3, fun t ht ht0 => ?_, h4⟩
  have h5 : HasDerivAt (Qc T B j Y n) (deriv (T.χ (Y n) (pt (B n) 0)) t / lm (B n) (j n) 0) t :=
    ((((T.diff _ _ h2.2.1 (h2.1 0)).differentiableAt (isOpen_ball.mem_nhds ht)).hasDerivAt).sub_const _).div_const _
  have hl := S.ell_pos n
  rw [h5.deriv, dens, Qc, Psi_PsiI (B n) h2.2.2 (S.hj n), norm_div, lm_zero, ← T.isometry _ _ h2.2.1 (h2.1 0) t ht ht0]
  field_simp

end Setting

/-- One step of the lifting of a path: over a disk that avoids `Ψ⁻¹(Y)`. -/
lemma lift_step {n : ℕ} (h : LiftOK T B j Y n) {γ γ' : ℝ → ℂ} {a b κ : ℝ} (hab : a ≤ b)
    (hγ : ∀ s ∈ Icc a b, HasDerivAt γ (γ' s) s) (hfree : ∀ y ∈ Y n, κ ≤ ‖PsiI (B n) (j n) 0 y - γ a‖)
    (hκ : ∀ s ∈ Icc a b, γ s ∈ ball (γ a) κ)
    (hint : MeasureTheory.IntegrableOn (fun s => dens T B j Y n (γ s) * ‖γ' s‖) (Icc a b)) {t : ℂ} (ht : t ∈ ball (0 : ℂ) 1)
    (ht0 : t ≠ 0) (hta : Qc T B j Y n t = γ a) : ∃ t' ∈ ball (0 : ℂ) 1, t' ≠ 0 ∧ Qc T B j Y n t' = γ b ∧
      Real.log (1 / ‖t‖) * Real.exp (-∫ s in a..b, dens T B j Y n (γ s) * ‖γ' s‖) ≤ Real.log (1 / ‖t'‖) := by
  have ha : a ∈ Icc a b := left_mem_Icc.2 hab
  have hb : b ∈ Icc a b := right_mem_Icc.2 hab
  obtain ⟨σ, h1, h2, h3, h4⟩ := h.lift (γ a) κ hfree t ht ht0 (by rw [hta]; exact hκ a ha)
  rw [hta] at h3
  set w : ℝ → ℂ := fun s => σ (γ s)
  have hw1 : ∀ s ∈ Icc a b, w s ∈ ball (0 : ℂ) 1 := fun s hs => h2 (hκ s hs)
  have hQw : ∀ s ∈ Icc a b, Qc T B j Y n (w s) = γ s := fun s hs => h4 _ (hκ s hs)
  have hw0 : ∀ s ∈ Icc a b, w s ≠ 0 := fun s hs h0 => by
    have h5 := hQw s hs
    rw [h0, h.zero] at h5
    have h6 := hfree _ h.mem
    have h7 := hκ s hs
    rw [PsiI_pt] at h6
    rw [← h5, mem_ball_iff_norm] at h7
    exact absurd h7 (not_lt.2 h6)
  have hwd : ∀ s ∈ Icc a b, HasDerivAt w (deriv σ (γ s) * γ' s) s := fun s hs =>
    HasDerivAt.comp_of_eq (h₂ := σ) s (h1.differentiableAt (isOpen_ball.mem_nhds (hκ s hs))).hasDerivAt (hγ s hs) rfl
  have hspeed : ∀ s ∈ Icc a b, ‖deriv σ (γ s) * γ' s‖ / (‖w s‖ * Real.log (1 / ‖w s‖)) = dens T B j Y n (γ s) * ‖γ' s‖ :=
    fun s hs => by
      have h5 : HasDerivAt (fun y => Qc T B j Y n (σ y)) (deriv (Qc T B j Y n) (w s) * deriv σ (γ s)) (γ s) :=
        HasDerivAt.comp (h₂ := Qc T B j Y n) (γ s) (h.diff.differentiableAt (isOpen_ball.mem_nhds (hw1 s hs))).hasDerivAt
          (h1.differentiableAt (isOpen_ball.mem_nhds (hκ s hs))).hasDerivAt
      have h6 : HasDerivAt (fun y => Qc T B j Y n (σ y)) 1 (γ s) :=
        (hasDerivAt_id' (γ s)).congr_of_eventuallyEq (by filter_upwards [isOpen_ball.mem_nhds (hκ s hs)] with y hy using h4 y hy)
      have h7 := congrArg norm (h5.unique h6)
      rw [norm_mul, norm_one] at h7
      have h8 := h.dens (w s) (hw1 s hs) (hw0 s hs)
      rw [hQw s hs] at h8
      rw [div_eq_mul_one_div, ← h8, norm_mul]
      calc _ = (‖deriv (Qc T B j Y n) (w s)‖ * ‖deriv σ (γ s)‖) * (dens T B j Y n (γ s) * ‖γ' s‖) := by ring
        _ = _ := by rw [h7, one_mul]
  -- the function `log log (1/|w|)`
  set N : ℝ → ℝ := fun s => ‖w s‖ ^ 2
  have hN0 : ∀ s ∈ Icc a b, 0 < N s := fun s hs => by have := norm_pos_iff.2 (hw0 s hs); positivity
  have hN1 : ∀ s ∈ Icc a b, N s < 1 := fun s hs => by
    have h5 := mem_ball_zero_iff.1 (hw1 s hs)
    have := norm_nonneg (w s)
    simp only [N]; nlinarith
  have hlogN : ∀ s ∈ Icc a b, Real.log (N s) < 0 := fun s hs => Real.log_neg (hN0 s hs) (hN1 s hs)
  have hlN : ∀ s, Real.log (N s) = -(2 * Real.log (1 / ‖w s‖)) := fun s => by
    simp only [N, Real.log_pow, one_div, Real.log_inv]; push_cast; ring
  have hNd : ∀ s ∈ Icc a b, HasDerivAt N (2 * inner ℝ (w s) (deriv σ (γ s) * γ' s)) s := fun s hs => (hwd s hs).norm_sq
  have hUd : ∀ s ∈ Icc a b, HasDerivAt (fun s => -Real.log (-Real.log (N s)))
      (-(2 * inner ℝ (w s) (deriv σ (γ s) * γ' s) / N s / Real.log (N s))) s := fun s hs => by
    have h5 := (((hNd s hs).log (hN0 s hs).ne').fun_neg.log (neg_pos.2 (hlogN s hs)).ne').fun_neg
    convert h5 using 1
    rw [neg_div_neg_eq]
  have h5 := intervalIntegral.sub_le_integral_of_hasDeriv_right_of_le hab
    (fun s hs => (hUd s hs).continuousAt.continuousWithinAt) (fun s hs => (hUd s (Ioo_subset_Icc_self hs)).hasDerivWithinAt)
    hint (fun s hs => by
      have hs := Ioo_subset_Icc_self hs
      rw [← hspeed s hs]
      have h6 := abs_real_inner_le_norm (w s) (deriv σ (γ s) * γ' s)
      have h7 := norm_pos_iff.2 (hw0 s hs)
      have h8 : 0 < Real.log (1 / ‖w s‖) := by have := hlogN s hs; rw [hlN] at this; linarith
      rw [hlN]
      set I₀ := inner ℝ (w s) (deriv σ (γ s) * γ' s)
      set d := ‖deriv σ (γ s) * γ' s‖
      have h9 : -(2 * I₀ / N s / -(2 * Real.log (1 / ‖w s‖))) = I₀ / (‖w s‖ ^ 2 * Real.log (1 / ‖w s‖)) := by
        simp only [N]; field_simp
      rw [h9, div_le_div_iff₀ (by positivity) (by positivity)]
      have h10 : I₀ ≤ ‖w s‖ * d := (le_abs_self _).trans h6
      calc I₀ * (‖w s‖ * Real.log (1 / ‖w s‖)) ≤ ‖w s‖ * d * (‖w s‖ * Real.log (1 / ‖w s‖)) := by gcongr
        _ = _ := by ring)
  have hwa : w a = t := h3
  refine ⟨w b, hw1 b hb, hw0 b hb, hQw b hb, ?_⟩
  have e1 : 0 < -Real.log (N a) := neg_pos.2 (hlogN a ha)
  have e2 : 0 < -Real.log (N b) := neg_pos.2 (hlogN b hb)
  have h6 : Real.log (-Real.log (N a)) + -(∫ s in a..b, dens T B j Y n (γ s) * ‖γ' s‖) ≤ Real.log (-Real.log (N b)) := by
    linarith
  have h7 := Real.exp_le_exp.2 h6
  rw [Real.exp_add, Real.exp_log e1, Real.exp_log e2, hlN, hlN, hwa] at h7
  linarith

/-- **Lifting of a path, with control of the end point** (Step 3 of the paper, "Lifting"). -/
theorem ray_lift {n : ℕ} (h : LiftOK T B j Y n) {γ γ' : ℝ → ℂ} {a b κ : ℝ} (hab : a ≤ b) (hκ : 0 < κ)
    (hγ : ∀ s ∈ Icc a b, HasDerivAt γ (γ' s) s) (hfree : ∀ s ∈ Icc a b, ∀ y ∈ Y n, κ ≤ ‖PsiI (B n) (j n) 0 y - γ s‖)
    (hcont : ContinuousOn (fun s => dens T B j Y n (γ s) * ‖γ' s‖) (Icc a b)) {t : ℂ} (ht : t ∈ ball (0 : ℂ) 1)
    (ht0 : t ≠ 0) (hta : Qc T B j Y n t = γ a) : ∃ t' ∈ ball (0 : ℂ) 1, t' ≠ 0 ∧ Qc T B j Y n t' = γ b ∧
      Real.log (1 / ‖t‖) * Real.exp (-∫ s in a..b, dens T B j Y n (γ s) * ‖γ' s‖) ≤ Real.log (1 / ‖t'‖) := by
  have huc := isCompact_Icc.uniformContinuousOn_of_continuous (s := Icc a b) (f := γ)
    fun s hs => (hγ s hs).continuousAt.continuousWithinAt
  rw [Metric.uniformContinuousOn_iff] at huc
  obtain ⟨η, hη, huc⟩ := huc κ hκ
  suffices H : ∀ k : ℕ, ∀ s ∈ Icc a b, s ≤ a + k * (η / 2) → ∃ t' ∈ ball (0 : ℂ) 1, t' ≠ 0 ∧ Qc T B j Y n t' = γ s ∧
      Real.log (1 / ‖t‖) * Real.exp (-∫ s in a..s, dens T B j Y n (γ s) * ‖γ' s‖) ≤ Real.log (1 / ‖t'‖) by
    obtain ⟨k, hk⟩ := exists_nat_ge ((b - a) / (η / 2))
    exact H k b (right_mem_Icc.2 hab) (by rw [div_le_iff₀ (by positivity)] at hk; linarith)
  intro k
  induction k with
  | zero =>
    intro s hs hsa
    have : s = a := le_antisymm (by simpa using hsa) hs.1
    rw [this]
    exact ⟨t, ht, ht0, hta, by simp⟩
  | succ k ih =>
    intro s hs hsk
    set s' := max a (s - η / 2)
    have h1 : s' ≤ s := max_le hs.1 (by linarith)
    have hs' : s' ∈ Icc a b := ⟨le_max_left _ _, h1.trans hs.2⟩
    obtain ⟨t₁, g1, g2, g3, g4⟩ := ih s' hs' (max_le (le_add_of_nonneg_right (by positivity)) (by push_cast at hsk; linarith))
    have hsub : Icc s' s ⊆ Icc a b := Icc_subset_Icc hs'.1 hs.2
    have hic : ContinuousOn (fun s => dens T B j Y n (γ s) * ‖γ' s‖) (Icc s' s) := hcont.mono hsub
    obtain ⟨t₂, e1, e2, e3, e4⟩ := lift_step h h1 (fun v hv => hγ v (hsub hv)) (hfree s' hs') (fun v hv => by
      refine huc v (hsub hv) s' hs' ?_
      rw [Real.dist_eq, abs_of_nonneg (by linarith [hv.1])]
      have := le_max_right a (s - η / 2)
      have := hv.2
      simp only [s'] at *; linarith) (hic.integrableOn_compact isCompact_Icc) g1 g2 g3
    refine ⟨t₂, e1, e2, e3, le_trans ?_ e4⟩
    have i1 : IntervalIntegrable (fun s => dens T B j Y n (γ s) * ‖γ' s‖) MeasureTheory.volume a s' :=
      (hcont.mono (by rw [uIcc_of_le hs'.1]; exact Icc_subset_Icc le_rfl hs'.2)).intervalIntegrable
    have i2 : IntervalIntegrable (fun s => dens T B j Y n (γ s) * ‖γ' s‖) MeasureTheory.volume s' s :=
      (by rw [uIcc_of_le h1]; exact hic : ContinuousOn _ (uIcc s' s)).intervalIntegrable
    rw [← intervalIntegral.integral_add_adjacent_intervals i1 i2, neg_add, Real.exp_add, ← mul_assoc]
    gcongr

/-- Eventually the sets `Ψ⁻¹(Y)` have points near all points of `Y_∞` in a given disk. -/
lemma Yinf_approx (R : ℝ) {ε : ℝ} (hε : 0 < ε) : ∀ᶠ n in 𝒰, ∀ x ∈ Yinf 𝒰 B j Y, ‖x‖ ≤ R →
    ∃ y ∈ Y n, ‖PsiI (B n) (j n) 0 y - x‖ < ε := by
  have hK : IsCompact (Yinf 𝒰 B j Y ∩ closedBall 0 R) := (isCompact_closedBall _ _).inter_left isClosed_Yinf
  obtain ⟨t, ht, htK⟩ := hK.elim_nhds_subcover (fun x => ball x (ε / 2)) fun x _ => ball_mem_nhds _ (half_pos hε)
  filter_upwards [(Filter.eventually_all_finset t).2 fun x hx => (ht x hx).1 (ε / 2) (half_pos hε)] with n hn x hx hxR
  obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.1 (htK ⟨hx, by simpa using hxR⟩)
  obtain ⟨y, hy, hyz⟩ := hn z hz
  refine ⟨y, hy, ?_⟩
  have := norm_sub_le_norm_sub_add_norm_sub (PsiI (B n) (j n) 0 y) z x
  rw [mem_ball, dist_comm, dist_eq_norm] at hxz
  linarith

end seq

/-! ## 19. The second case: conclusion -/

/-- The closed rectangle `[u₀, u₂] × [θ₁, θ₂]`. -/
def rect (u₀ u₂ θ₁ θ₂ : ℝ) : Set ℂ := {ζ | ζ.re ∈ Icc u₀ u₂ ∧ ζ.im ∈ Icc θ₁ θ₂}

lemma isCompact_rect (u₀ u₂ θ₁ θ₂ : ℝ) : IsCompact (rect u₀ u₂ θ₁ θ₂) := by
  have : rect u₀ u₂ θ₁ θ₂ = Icc u₀ u₂ ×ℂ Icc θ₁ θ₂ := rfl
  rw [this]; exact isCompact_Icc.reProdIm isCompact_Icc

open MeasureTheory ENNReal in
/-- **Length and area**: if all horizontal segments have a part in `A` of length at least `D` for the density `h`, the
integral of `h²` over `A` is large. -/
lemma length_area {A : Set ℂ} (hA : IsCompact A) {h : ℂ → ℝ} (hh : ContinuousOn h A) (_h0 : ∀ ζ, 0 ≤ h ζ)
    {u₀ θ₁ θ₂ D : ℝ} (hu₀ : u₀ < 0) (_h12 : θ₁ ≤ θ₂) (hD : 0 ≤ D)
    (hl : ∀ θ ∈ Icc θ₁ θ₂, ∃ u₁, u₀ ≤ u₁ ∧ u₁ < 0 ∧ (∀ u ∈ Icc u₀ u₁, (u : ℂ) + θ * I ∈ A) ∧
      D ≤ ∫ u in u₀..u₁, h ((u : ℂ) + θ * I)) :
    ENNReal.ofReal (D ^ 2 / -u₀ * (θ₂ - θ₁)) ≤ ∫⁻ ζ in A, ENNReal.ofReal (h ζ ^ 2) := by
  classical
  have hAm := hA.measurableSet
  set F : ℂ → ℝ≥0∞ := A.indicator fun ζ => ENNReal.ofReal (h ζ ^ 2)
  have hFm : Measurable F := by
    have h1 : Measurable (A.piecewise h 0) := hh.measurable_piecewise continuousOn_const hAm
    have h2 : F = fun ζ => ENNReal.ofReal ((A.piecewise h 0) ζ ^ 2) := by
      funext ζ
      by_cases hζ : ζ ∈ A
      · simp [F, hζ]
      · simp [F, hζ]
    rw [h2]; exact (h1.pow_const 2).ennreal_ofReal
  rw [← lintegral_indicator hAm]
  change _ ≤ ∫⁻ ζ, F ζ
  have hmp := (Complex.volume_preserving_equiv_real_prod).symm
  rw [← hmp.lintegral_comp hFm]
  have hFm' : Measurable fun x : ℝ × ℝ => F (Complex.measurableEquivRealProd.symm x) := hFm.comp hmp.measurable
  rw [Measure.volume_eq_prod, lintegral_prod_symm' _ hFm']
  have hpos : 0 < -u₀ := by linarith
  have key : ∀ θ ∈ Icc θ₁ θ₂, ENNReal.ofReal (D ^ 2 / -u₀) ≤ ∫⁻ u : ℝ, F (Complex.measurableEquivRealProd.symm (u, θ)) :=
    fun θ hθ => by
      obtain ⟨u₁, h1, h2, h3, h4⟩ := hl θ hθ
      have he : ∀ u : ℝ, Complex.measurableEquivRealProd.symm (u, θ) = (u : ℂ) + θ * I := fun u => by
        apply Complex.ext <;> simp
      simp only [he]
      set q : ℝ → ℝ := fun u => h ((u : ℂ) + θ * I)
      have hq : ContinuousOn q (Icc u₀ u₁) := hh.comp (by fun_prop) h3
      have hqi : IntervalIntegrable q volume u₀ u₁ := (by rw [uIcc_of_le h1]; exact hq : ContinuousOn q (uIcc u₀ u₁)).intervalIntegrable
      have hq2 : IntervalIntegrable (fun u => q u ^ 2) volume u₀ u₁ :=
        (by rw [uIcc_of_le h1]; exact hq.pow 2 : ContinuousOn (fun u => q u ^ 2) (uIcc u₀ u₁)).intervalIntegrable
      set m := D / -u₀
      have hm : 0 ≤ m := by positivity
      have h5 : ∫ u in u₀..u₁, (2 * m * q u - m ^ 2) ≤ ∫ u in u₀..u₁, q u ^ 2 :=
        intervalIntegral.integral_mono_on h1 ((hqi.const_mul _).sub intervalIntegrable_const) hq2 fun u _ => by
          nlinarith [sq_nonneg (q u - m)]
      rw [intervalIntegral.integral_sub (hqi.const_mul _) intervalIntegrable_const, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_const, smul_eq_mul] at h5
      have h6 : D ^ 2 / -u₀ ≤ ∫ u in u₀..u₁, q u ^ 2 := by
        refine le_trans ?_ h5
        have e1 : D ^ 2 / -u₀ = 2 * m * D - -u₀ * m ^ 2 := by simp only [m]; field_simp; ring
        rw [e1]
        have e2 : 2 * m * D ≤ 2 * m * ∫ u in u₀..u₁, q u := by gcongr
        have e3 : (u₁ - u₀) * m ^ 2 ≤ -u₀ * m ^ 2 := by gcongr; linarith
        linarith
      refine (ENNReal.ofReal_le_ofReal h6).trans ?_
      rw [intervalIntegral.integral_of_le h1, ofReal_integral_eq_lintegral_ofReal ((intervalIntegrable_iff_integrableOn_Ioc_of_le h1).1 hq2)
        (Eventually.of_forall fun u => sq_nonneg _), ← lintegral_indicator measurableSet_Ioc]
      refine lintegral_mono fun u => ?_
      by_cases hu : u ∈ Ioc u₀ u₁
      · rw [indicator_of_mem hu]
        simp only [F]
        rw [indicator_of_mem (h3 u (Ioc_subset_Icc_self hu))]
      · rw [indicator_of_notMem hu]; exact zero_le
  calc ENNReal.ofReal (D ^ 2 / -u₀ * (θ₂ - θ₁)) = ∫⁻ _ in Icc θ₁ θ₂, ENNReal.ofReal (D ^ 2 / -u₀) := by
        rw [setLIntegral_const, Real.volume_Icc, ENNReal.ofReal_mul (by positivity)]
    _ ≤ ∫⁻ θ in Icc θ₁ θ₂, ∫⁻ u : ℝ, F (Complex.measurableEquivRealProd.symm (u, θ)) :=
        setLIntegral_mono' measurableSet_Icc key
    _ ≤ _ := setLIntegral_le_lintegral _ _

section seq
variable {T : CuspTheory} {𝒰 : Ultrafilter ℕ} {c : ℕ → ℂ} {p : ℕ → ℕ} [∀ n, NeZero (p n)] {B : ∀ n, Cycle (c n) (p n)}
  {j : ℕ → ℕ} {Y : ℕ → Finset ℂ} {c₃ : ℝ}

/-- `Ω` is closed in `ℂ \ Y_∞`. -/
lemma Om_closed {x : ℂ} (hx : x ∈ closure (Om 𝒰 B j Y c₃)) (hxY : x ∉ Yinf 𝒰 B j Y) : x ∈ Om 𝒰 B j Y c₃ := by
  obtain ⟨y, hy1, hy2⟩ := mem_closure_iff.1 hx _ (isClosed_Yinf.isOpen_compl.connectedComponentIn (x := x))
    (mem_connectedComponentIn hxY)
  have h1 : Om 𝒰 B j Y c₃ = connectedComponentIn (Yinf 𝒰 B j Y)ᶜ x :=
    (connectedComponentIn_eq hy2).trans (connectedComponentIn_eq hy1).symm
  rw [h1]; exact mem_connectedComponentIn hxY

/-- The part of `Ω` in a disk and away from `Y_∞`. -/
def Kc (𝒰 : Ultrafilter ℕ) (B : ∀ n, Cycle (c n) (p n)) (j : ℕ → ℕ) (Y : ℕ → Finset ℂ) (c₃ R κ : ℝ) : Set ℂ :=
  {x | x ∈ Om 𝒰 B j Y c₃ ∧ ‖x‖ ≤ R ∧ κ ≤ infDist x (Yinf 𝒰 B j Y)}

lemma isCompact_Kc {R κ : ℝ} (hκ : 0 < κ) : IsCompact (Kc 𝒰 B j Y c₃ R κ) := by
  refine (isCompact_closedBall (0 : ℂ) R).of_isClosed_subset ?_ fun x hx => by
    obtain ⟨-, h, -⟩ := hx; simpa using h
  refine isClosed_of_closure_subset fun x hx => ?_
  have h1 : x ∈ {x : ℂ | ‖x‖ ≤ R ∧ κ ≤ infDist x (Yinf 𝒰 B j Y)} := by
    refine closure_minimal (t := {x : ℂ | ‖x‖ ≤ R ∧ κ ≤ infDist x (Yinf 𝒰 B j Y)}) (fun x hx => by obtain ⟨-, h⟩ := hx; exact h) ?_ hx
    exact (isClosed_le continuous_norm continuous_const).inter (isClosed_le continuous_const (continuous_infDist_pt _))
  refine ⟨Om_closed (closure_mono (fun x hx => by obtain ⟨h, -⟩ := hx; exact h) hx) fun h => ?_, h1.1, h1.2⟩
  have := h1.2
  rw [infDist_zero_of_mem h] at this; linarith

namespace Setting
variable (S : Setting T 𝒰 B j Y c₃)
include S

lemma sym_unique {m k : ℕ → ℕ} {a : ℂ} {g h : ℂ → ℂ} (hg : IsSym 𝒰 B j m a g) (hh : IsSym 𝒰 B j k a h) :
    ∀ x ∈ W0 𝒰 B j, g x = h x := fun x hx => by
  have h1 : ∀ᶠ n in 𝒰, pt (B n) (m n) = pt (B n) (k n) := by
    filter_upwards [hg.lim.eventually (ball_mem_nhds a (show (0 : ℝ) < 1 / 2 by norm_num)),
      hh.lim.eventually (ball_mem_nhds a (show (0 : ℝ) < 1 / 2 by norm_num))] with n h1 h2
    by_contra hne
    have h3 := (S.hcl n).marks (S.hj n) (pt_mem _ _) (pt_mem _ _) hne
    rw [← dist_eq_norm] at h3
    linarith [dist_triangle_right (PsiI (B n) (j n) 0 (pt (B n) (m n))) (PsiI (B n) (j n) 0 (pt (B n) (k n))) a]
  have t1 := hg.tendsto hx tendsto_const_nhds
  have t2 := hh.tendsto hx tendsto_const_nhds
  have t0 := idAt_tendsto (W0_sub hx) tendsto_const_nhds
  have h2 : ∀ᶠ n in 𝒰, m n = k n ∨ (m n = 0 ∧ k n = p n) ∨ (m n = p n ∧ k n = 0) := by
    filter_upwards [h1, hg.le, hh.le] with n g1 g2 g3
    rw [pt_eq_iff] at g1
    rcases g2.lt_or_eq with g4 | g4 <;> rcases g3.lt_or_eq with g5 | g5
    · rw [Nat.mod_eq_of_lt g4, Nat.mod_eq_of_lt g5] at g1; exact Or.inl g1
    · rw [Nat.mod_eq_of_lt g4, g5, Nat.mod_self] at g1; exact Or.inr (Or.inl ⟨g1, g5⟩)
    · rw [g4, Nat.mod_self, Nat.mod_eq_of_lt g5] at g1; exact Or.inr (Or.inr ⟨g4, g1.symm⟩)
    · exact Or.inl (g4.trans g5.symm)
  have hF0 : ∀ᶠ n in 𝒰, ∀ x, FF (B n) (j n) 0 x = x := S.ev.mono fun n h x => PsiI_Psi (B n) h.2.2 (S.hj n) 0 x
  rcases Ultrafilter.eventually_or.1 h2 with h3 | h3
  · exact tendsto_nhds_unique t1 (t2.congr' (h3.mono fun n h => by simp only [h]))
  rcases Ultrafilter.eventually_or.1 h3 with h4 | h4
  · have e1 : g x = x := tendsto_nhds_unique t1 (tendsto_const_nhds.congr' (by filter_upwards [h4, hF0] with n h5 h6; rw [h5.1, h6]))
    have e2 : h x = x := tendsto_nhds_unique t2 (t0.congr' (by filter_upwards [h4] with n h5; rw [h5.2]; rfl))
    rw [e1, e2]
  · have e1 : g x = x := tendsto_nhds_unique t1 (t0.congr' (by filter_upwards [h4] with n h5; rw [h5.1]; rfl))
    have e2 : h x = x := tendsto_nhds_unique t2 (tendsto_const_nhds.congr' (by filter_upwards [h4, hF0] with n h5 h6; rw [h5.2, h6]))
    rw [e1, e2]

/-- In the Riemann map of `W` there is a sector that meets its images under only finitely many symmetries. -/
lemma exists_sector {ψ χ : ℂ → ℂ} (hψ : DifferentiableOn ℂ ψ (ball 0 1)) (hψm : MapsTo ψ (ball 0 1) (W0 𝒰 B j))
    (hχ : DifferentiableOn ℂ χ (W0 𝒰 B j)) (hχm : MapsTo χ (W0 𝒰 B j) (ball 0 1)) (h1 : ∀ z ∈ ball (0 : ℂ) 1, χ (ψ z) = z)
    (h2 : ∀ x ∈ W0 𝒰 B j, ψ (χ x) = x) (h0 : ψ 0 = 0) : ∃ (θ₁ θ₂ : ℝ) (N : ℕ), θ₁ < θ₂ ∧ θ₂ < θ₁ + 1 ∧
    ∀ K ⊆ ψ '' (ball 0 1 ∩ sector θ₁ θ₂), ∃ hfin : (Over 𝒰 B j K).Finite, hfin.toFinset.card ≤ N := by
  classical
  let ι := {a : ℂ // ∃ m g, IsSym 𝒰 B j m a g}
  choose m g hg using fun i : ι => i.2
  choose k b h hh hl hr using fun i : ι => S.sym_inv (hg i)
  have h00 : (0 : ℂ) ∈ ball (0 : ℂ) 1 := mem_ball_self one_pos
  have haut : ∀ i : ι, Aut (fun z => χ (g i (ψ z))) (fun z => χ (h i (ψ z))) := fun i =>
    ⟨hχ.comp ((hg i).diff.comp hψ hψm) ((hg i).maps.comp hψm), fun z hz => hχm ((hg i).maps (hψm hz)),
      hχ.comp ((hh i).diff.comp hψ hψm) ((hh i).maps.comp hψm), fun z hz => hχm ((hh i).maps (hψm hz)),
      fun z hz => by rw [h2 _ ((hg i).maps (hψm hz)), hl i _ (hψm hz), h1 z hz],
      fun z hz => by rw [h2 _ ((hh i).maps (hψm hz)), hr i _ (hψm hz), h1 z hz]⟩
  obtain ⟨θ₁, θ₂, h12, h12', hfin⟩ := finite_overlap haut (fun i i' z hz => by
      rw [h2 _ ((hg i').maps (hψm hz)), h2 _ ((hg i).maps (hψm hz)), S.sym_comm (hg i) (hg i') _ (hψm hz)]) fun r hr => by
    have hK : IsCompact (ψ '' closedBall 0 r) := (isCompact_closedBall _ _).image_of_continuousOn
      (hψ.continuousOn.mono (closedBall_subset_ball hr))
    obtain ⟨R, hR⟩ := hK.isBounded.exists_norm_le
    refine Set.Finite.of_finite_image (f := Subtype.val) (finite_of_sep (R := R) ?_ ?_) Subtype.val_injective.injOn
    · rintro _ ⟨i, -, rfl⟩ _ ⟨i', -, rfl⟩ hne
      exact S.sym_sep (hg i) (hg i') hne
    · rintro _ ⟨i, hi, rfl⟩
      have hi : ‖χ (g i (ψ 0))‖ ≤ r := hi
      rw [h0, (hg i).zero] at hi
      refine hR _ ⟨χ i.1, by simpa using hi, h2 _ ((hg i).mem S.zero_mem_W0)⟩
  refine ⟨θ₁, θ₂, (hfin.image Subtype.val).toFinset.card, h12, h12', fun K hK => ?_⟩
  have hsub : Over 𝒰 B j K ⊆ Subtype.val '' {i : ι | ∃ z ∈ ball (0 : ℂ) 1 ∩ sector θ₁ θ₂, χ (g i (ψ z)) ∈ sector θ₁ θ₂} := by
    rintro a ⟨m', g', hg', y, hy, hy'⟩
    refine ⟨⟨a, m', g', hg'⟩, ?_, rfl⟩
    obtain ⟨z, hz, rfl⟩ := hK hy
    refine ⟨z, hz, ?_⟩
    rw [S.sym_unique (hg ⟨a, m', g', hg'⟩) hg' _ (hψm hz.1)]
    obtain ⟨z', hz', hz''⟩ := hK hy'
    rw [← hz'', h1 z' hz'.1]; exact hz'.2
  exact ⟨(hfin.image Subtype.val).subset hsub, Finset.card_le_card (Set.Finite.toFinset_subset_toFinset.2 hsub)⟩

end Setting

end seq

section seq
variable {T : CuspTheory} {𝒰 : Ultrafilter ℕ} {c : ℕ → ℂ} {p : ℕ → ℕ} [∀ n, NeZero (p n)] {B : ∀ n, Cycle (c n) (p n)}
  {j : ℕ → ℕ} {Y : ℕ → Finset ℂ} {c₃ : ℝ}

/-- A path in `Ω` that starts in `K` and ends outside the interior of `K` is long, if `K` contains what the charts
reach within the length `D`. One member of the sequence, one path. -/
lemma long_exit {n : ℕ} (hOK : LiftOK T B j Y n) {K U : Set ℂ} (hKc : IsClosed K) (hU : IsOpen U) (hUK : U ⊆ K)
    {γ γ' : ℝ → ℂ} {a b κ D : ℝ} (hab : a ≤ b) (hκ : 0 < κ) (hγ : ∀ s ∈ Icc a b, HasDerivAt γ (γ' s) s)
    (hγ' : ContinuousOn γ' (Icc a b)) (hfree : ∀ x ∈ K, ∀ y ∈ Y n, κ ≤ ‖PsiI (B n) (j n) 0 y - x‖)
    (hdc : ContinuousOn (dens T B j Y n) K) (ha : γ a ∈ K) (hb : γ b ∉ U) {t : ℂ} (ht : t ∈ ball (0 : ℂ) 1)
    (ht0 : t ≠ 0) (hta : Qc T B j Y n t = γ a)
    (hreach : ∀ t' ∈ ball (0 : ℂ) 1, t' ≠ 0 → Real.log (1 / ‖t‖) * Real.exp (-D) ≤ Real.log (1 / ‖t'‖) →
      Qc T B j Y n t' ∈ K → Qc T B j Y n t' ∈ γ '' Icc a b → Qc T B j Y n t' ∈ U) :
    ∃ u₁ ∈ Icc a b, (∀ u ∈ Icc a u₁, γ u ∈ K) ∧ D ≤ ∫ u in a..u₁, dens T B j Y n (γ u) * ‖γ' u‖ := by
  have hγc : ContinuousOn γ (Icc a b) := fun s hs => (hγ s hs).continuousAt.continuousWithinAt
  set A := Icc a b ∩ γ ⁻¹' Uᶜ
  have hAc : IsClosed A := hγc.preimage_isClosed_of_isClosed isClosed_Icc hU.isClosed_compl
  have hAne : A.Nonempty := ⟨b, right_mem_Icc.2 hab, hb⟩
  have hAb : BddBelow A := ⟨a, fun x hx => hx.1.1⟩
  have hm := hAc.csInf_mem hAne hAb
  set u₁ := sInf A
  have hlt : ∀ u ∈ Ico a u₁, γ u ∈ U := fun u hu => by
    by_contra h
    exact absurd (csInf_le hAb ⟨⟨hu.1, hu.2.le.trans hm.1.2⟩, h⟩) (not_le.2 hu.2)
  have hu₁K : γ u₁ ∈ K := by
    rcases hm.1.1.eq_or_lt with h | h
    · rw [← h]; exact ha
    · have h1 : u₁ ∈ closure (Ico a u₁) := by rw [closure_Ico h.ne]; exact right_mem_Icc.2 h.le
      have h2 : MapsTo γ (Ico a u₁) K := fun u hu => hUK (hlt u hu)
      have h3 := (hγc u₁ hm.1).mono (Ico_subset_Icc_self.trans (Icc_subset_Icc_right hm.1.2)) |>.mem_closure h1 h2
      rwa [hKc.closure_eq] at h3
  have hK : ∀ u ∈ Icc a u₁, γ u ∈ K := fun u hu => by
    rcases hu.2.lt_or_eq with h | h
    · exact hUK (hlt u ⟨hu.1, h⟩)
    · rw [h]; exact hu₁K
  refine ⟨u₁, hm.1, hK, ?_⟩
  by_contra hcon
  push Not at hcon
  have hsub : Icc a u₁ ⊆ Icc a b := Icc_subset_Icc_right hm.1.2
  obtain ⟨t', h1, h2, h3, h4⟩ := ray_lift hOK hm.1.1 hκ (fun s hs => hγ s (hsub hs)) (fun s hs => hfree _ (hK s hs))
    ((hdc.comp (hγc.mono hsub) hK).mul (hγ'.mono hsub).norm) ht ht0 hta
  have h5 : 0 ≤ Real.log (1 / ‖t‖) := Real.log_nonneg (by
    rw [le_div_iff₀ (norm_pos_iff.2 ht0), one_mul]; exact (mem_ball_zero_iff.1 ht).le)
  have h6 := hreach t' h1 h2 (le_trans (by gcongr) h4) (by rw [h3]; exact hu₁K) (by rw [h3]; exact mem_image_of_mem γ hm.1)
  rw [h3] at h6
  exact hm.2 h6

namespace Setting
variable (S : Setting T 𝒰 B j Y c₃)
include S

set_option maxHeartbeats 1000000 in
/-- **Lemma A.2(a) in the second case**: the domain `W` is the whole plane. -/
theorem W0_univ (RM : RiemannMapping) : W0 𝒰 B j = univ := by
  by_contra hne
  obtain ⟨ψ, χ, hψ, hψm, hχ, hχm, h1, h2, h0⟩ := RM (W0 𝒰 B j) isOpen_W0 W0_pre hne
    (fun K hK hKc x hx hb => W0_hull hKc hK hx hb) 0 S.zero_mem_W0
  obtain ⟨θ₁, θ₂, N, h12, h12', hsec⟩ := S.exists_sector hψ hψm hχ hχm h1 h2 h0
  have hc₃ := S.sec.pos
  have h00 : (0 : ℂ) ∈ ball (0 : ℂ) 1 := mem_ball_self one_pos
  have hχ0 : χ 0 = 0 := by have := h1 0 h00; rwa [h0] at this
  have hWo := isOpen_W0 (𝒰 := 𝒰) (B := B) (j := j)
  -- the starting circle
  obtain ⟨ρ, hρ, hρ1, hρΩ⟩ : ∃ ρ > 0, ρ < 1 ∧ ∀ z : ℂ, ‖z‖ ≤ ρ → ‖ψ z‖ < c₃ := by
    have h3 : ContinuousAt ψ 0 := hψ.continuousOn.continuousAt (isOpen_ball.mem_nhds h00)
    have h4 := h3.eventually (ball_mem_nhds (ψ 0) hc₃)
    obtain ⟨r, hr, h5⟩ := Metric.eventually_nhds_iff_ball.1 h4
    refine ⟨min (r / 2) (1 / 2), by positivity, (min_le_right _ _).trans_lt (by norm_num), fun z hz => ?_⟩
    have := h5 z (by rw [mem_ball_zero_iff]; have := hz.trans (min_le_left _ _); linarith)
    rwa [h0, dist_zero_right] at this
  set u₀ := Real.log ρ
  have hu₀ : u₀ < 0 := Real.log_neg hρ hρ1
  have heu₀ : Real.exp u₀ = ρ := Real.exp_log hρ
  -- points `ψ(z)` with `|z| ≥ ρ` keep away from `0`
  obtain ⟨d, hd, hd'⟩ : ∃ d > 0, ∀ z ∈ ball (0 : ℂ) 1, ρ ≤ ‖z‖ → d ≤ ‖ψ z‖ := by
    have h3 : ContinuousAt χ 0 := hχ.continuousOn.continuousAt (hWo.mem_nhds S.zero_mem_W0)
    obtain ⟨r, hr, h5⟩ := Metric.eventually_nhds_iff_ball.1 (h3.eventually (ball_mem_nhds (χ 0) hρ))
    refine ⟨r, hr, fun z hz hzρ => ?_⟩
    by_contra hcon
    have := h5 (ψ z) (by simpa using hcon)
    rw [h1 z hz, hχ0, dist_zero_right] at this; linarith
  set K₀ := ψ '' sphere 0 ρ
  have hsb : sphere (0 : ℂ) ρ ⊆ ball 0 1 := sphere_subset_closedBall.trans (closedBall_subset_ball hρ1)
  have hK₀ : IsCompact K₀ := (isCompact_sphere _ _).image_of_continuousOn (hψ.continuousOn.mono hsb)
  have hK₀Ω : K₀ ⊆ Om 𝒰 B j Y c₃ := by
    rintro _ ⟨z, hz, rfl⟩
    refine S.punct_sub ⟨by rw [mem_ball_zero_iff]; exact hρΩ z (by simpa using (mem_sphere_zero_iff_norm.1 hz).le), fun h => ?_⟩
    have := hd' z (hsb hz) (mem_sphere_zero_iff_norm.1 hz).ge
    rw [mem_singleton_iff.1 h, norm_zero] at this; linarith
  obtain ⟨a₀, ha₀, ha₀1, hlift₀⟩ := LiftAt.compact hK₀ fun x hx => S.Om_lift x (hK₀Ω hx)
  -- the length
  set D := 1 + 16 * π * N * -u₀ / (θ₂ - θ₁)
  have hπ := Real.pi_pos
  have hθ : 0 < θ₂ - θ₁ := by linarith
  have hu₀' : 0 < -u₀ := by linarith
  have hD1 : 1 ≤ D := le_add_of_nonneg_right (by positivity)
  have hDbig : 16 * π * N < D ^ 2 / -u₀ * (θ₂ - θ₁) := by
    have h3 : 16 * π * N * -u₀ / (θ₂ - θ₁) < D ^ 2 := by
      calc _ < D := by simp only [D]; linarith
        _ ≤ D ^ 2 := by nlinarith
    rw [div_lt_iff₀ hθ] at h3
    rw [div_mul_eq_mul_div, lt_div_iff₀ hu₀']; exact h3
  -- what the charts reach within this length
  set L₀ := Real.log (1 / a₀) * Real.exp (-D)
  have hL₀ : 0 < L₀ := mul_pos (Real.log_pos (by rw [lt_div_iff₀ ha₀]; linarith)) (Real.exp_pos _)
  obtain ⟨C, k, hC, hk, hbdd⟩ := S.bdd (Real.exp_pos (-L₀)) (by rw [Real.exp_lt_one_iff]; linarith)
  obtain ⟨e₀, he₀, he₀'⟩ : ∃ e > 0, ∀ x ∈ K₀, e ≤ infDist x (Yinf 𝒰 B j Y) := by
    obtain ⟨x, hx, hmin⟩ := hK₀.exists_isMinOn ((NormedSpace.sphere_nonempty.2 hρ.le).image _)
      (continuous_infDist_pt (Yinf 𝒰 B j Y)).continuousOn
    exact ⟨_, (isClosed_Yinf.notMem_iff_infDist_pos ⟨0, S.zero_mem⟩).1 (Om_sub (hK₀Ω hx)), fun y hy => hmin hy⟩
  set κ := min (min (k / 4) (d / 4)) (min (min (c₃ / 2) 1) e₀)
  have hκ : 0 < κ := by positivity
  have hκ1 : κ ≤ k / 4 := (min_le_left _ _).trans (min_le_left _ _)
  have hκ2 : κ ≤ d / 4 := (min_le_left _ _).trans (min_le_right _ _)
  have hκ3 : κ ≤ c₃ / 2 := (min_le_right _ _).trans ((min_le_left _ _).trans (min_le_left _ _))
  have hκ4 : κ ≤ 1 := (min_le_right _ _).trans ((min_le_left _ _).trans (min_le_right _ _))
  have hκ5 : κ ≤ e₀ := (min_le_right _ _).trans (min_le_right _ _)
  set R := max C c₃ + 1
  have hRC : C < R := by have := le_max_left C c₃; simp only [R]; linarith
  have hRc : c₃ < R := by have := le_max_right C c₃; simp only [R]; linarith
  set K := Kc 𝒰 B j Y c₃ R κ
  have hKc : IsCompact K := isCompact_Kc hκ
  have hKΩ : K ⊆ Om 𝒰 B j Y c₃ := fun x hx => hx.1
  have hKW : K ⊆ W0 𝒰 B j := hKΩ.trans S.Om_sub_W0
  set U := {x | x ∈ Om 𝒰 B j Y c₃ ∧ ‖x‖ < R ∧ κ < infDist x (Yinf 𝒰 B j Y)}
  have hUo : IsOpen U := isOpen_Om.inter ((isOpen_lt continuous_norm continuous_const).inter
    (isOpen_lt continuous_const (continuous_infDist_pt _)))
  have hUK : U ⊆ K := fun x hx => ⟨hx.1, hx.2.1.le, hx.2.2.le⟩
  -- the radius that the compact set does not reach
  obtain ⟨u₂, hu₂, hu₂0, hu₂K⟩ : ∃ u₂, u₀ ≤ u₂ ∧ u₂ < 0 ∧ ∀ x ∈ K, ‖χ x‖ < Real.exp u₂ := by
    have h3 : IsCompact (χ '' K) := hKc.image_of_continuousOn (hχ.continuousOn.mono hKW)
    have h4 : χ '' K ⊆ ball 0 1 := by rintro _ ⟨x, hx, rfl⟩; exact hχm (hKW hx)
    obtain ⟨r, hr, hr'⟩ : ∃ r < 1, ∀ x ∈ K, ‖χ x‖ ≤ r := by
      rcases (χ '' K).eq_empty_or_nonempty with h5 | h5
      · exact ⟨0, one_pos, fun x hx => absurd (mem_image_of_mem χ hx) (by rw [h5]; simp)⟩
      · obtain ⟨y, hy, hmax⟩ := h3.exists_isMaxOn h5 continuous_norm.continuousOn
        exact ⟨‖y‖, by simpa using h4 hy, fun x hx => hmax (mem_image_of_mem χ hx)⟩
    set s := (1 + max r ρ) / 2
    have hs : max r ρ < 1 := max_lt hr hρ1
    have hs0 : 0 < s := by have := le_max_right r ρ; simp only [s]; linarith
    refine ⟨Real.log s, Real.log_le_log hρ (by have := le_max_right r ρ; simp only [s]; linarith),
      Real.log_neg hs0 (by simp only [s]; linarith), fun x hx => ?_⟩
    rw [Real.exp_log hs0]
    have := le_max_left r ρ
    refine (hr' x hx).trans_lt ?_
    simp only [s]; linarith
  -- the domain in the coordinate `ζ = log z`
  set E : ℂ → ℂ := fun ζ => ψ (Complex.exp ζ)
  have hexp : ∀ ζ : ℂ, ζ.re < 0 → Complex.exp ζ ∈ ball (0 : ℂ) 1 := fun ζ hζ => by
    rw [mem_ball_zero_iff, Complex.norm_exp, Real.exp_lt_one_iff]; exact hζ
  have hHo : IsOpen {ζ : ℂ | ζ.re < 0} := isOpen_lt Complex.continuous_re continuous_const
  have hEd : DifferentiableOn ℂ E {ζ | ζ.re < 0} := hψ.comp Complex.differentiable_exp.differentiableOn hexp
  have hE'c : ContinuousOn (deriv E) {ζ | ζ.re < 0} := (hEd.deriv hHo).continuousOn
  have hrect : rect u₀ u₂ θ₁ θ₂ ⊆ {ζ | ζ.re < 0} := fun ζ hζ => lt_of_le_of_lt hζ.1.2 hu₂0
  set A := rect u₀ u₂ θ₁ θ₂ ∩ E ⁻¹' K
  have hAc : IsCompact A := (isCompact_rect u₀ u₂ θ₁ θ₂).of_isClosed_subset
    ((hEd.continuousOn.mono hrect).preimage_isClosed_of_isClosed (isCompact_rect _ _ _ _).isClosed hKc.isClosed)
    inter_subset_left
  have hEAc : IsCompact (E '' A) := hAc.image_of_continuousOn (hEd.continuousOn.mono (inter_subset_left.trans hrect))
  have hEAK : E '' A ⊆ K := by rintro _ ⟨ζ, hζ, rfl⟩; exact hζ.2
  have hEinj : InjOn E A := fun ζ hζ ξ hξ h => by
    have h3 : Complex.exp ζ = Complex.exp ξ := by
      rw [← h1 _ (hexp ζ (hrect hζ.1)), ← h1 _ (hexp ξ (hrect hξ.1))]; exact congrArg χ h
    obtain ⟨m, hm⟩ := Complex.exp_eq_exp_iff_exists_int.1 h3
    have h4 := congrArg Complex.im hm
    have h5 : ζ.im = ξ.im + m * (2 * π) := by simpa using h4
    have h6 := hζ.1.2
    have h7 := hξ.1.2
    have h8 : m = 0 := by
      have hpi3 := Real.pi_gt_three
      by_contra hm0
      rcases lt_or_gt_of_ne hm0 with h9 | h9
      · have : (m : ℝ) ≤ -1 := by exact_mod_cast (by omega : m ≤ -1)
        nlinarith [h6.1, h6.2, h7.1, h7.2]
      · have : (1 : ℝ) ≤ m := by exact_mod_cast (by omega : 1 ≤ m)
        nlinarith [h6.1, h6.2, h7.1, h7.2]
    rw [hm, h8]; simp
  obtain ⟨hfin, hcard⟩ := hsec (E '' A) (by
    rintro _ ⟨ζ, hζ, rfl⟩
    refine ⟨Complex.exp ζ, ⟨hexp ζ (hrect hζ.1), ⟨(Real.exp ζ.re, ζ.im), ⟨⟨(Real.exp_pos _).le, ?_⟩, hζ.1.2⟩, ?_⟩⟩, rfl⟩
    · exact (Real.exp_lt_one_iff.2 (hrect hζ.1)).le
    · simp only; rw [ofReal_exp, ← Complex.exp_add, Complex.re_add_im])
  obtain ⟨κ', hκ', hfree⟩ := compact_free hKc (hKΩ.trans Om_sub)
  obtain ⟨n, g1, g2, g3, g4, g5, g6, g7, g8⟩ := (S.liftOK.and (hlift₀.and (hbdd.and ((Yinf_approx (𝒰 := 𝒰) (p := p) (B := B) (j := j) (Y := Y) (R + 1) hκ).and (hfree.and
    ((S.area_bound hEAc (hEAK.trans hKΩ) hfin).and (S.isolated.and S.ev))))))).exists
  have hdc : ContinuousOn (dens T B j Y n) K := by
    refine continuousOn_const.mul ((T.lam_cont (Y n) g8.2.1).comp (differentiable_Psi (B n) 0).continuous.continuousOn fun x hx hY => ?_)
    have := g5 x hx _ hY
    rw [PsiI_Psi (B n) g8.2.2 (S.hj n), sub_self, norm_zero] at this; linarith
  have hdens0 : ∀ x, 0 ≤ dens T B j Y n x := fun x => mul_nonneg (norm_nonneg _) (T.lam_nonneg _ _)
  -- all rays in the sector are long before they leave `K`
  have hrays : ∀ θ ∈ Icc θ₁ θ₂, ∃ u₁, u₀ ≤ u₁ ∧ u₁ < 0 ∧ (∀ u ∈ Icc u₀ u₁, (u : ℂ) + θ * I ∈ A) ∧
      D ≤ ∫ u in u₀..u₁, dens T B j Y n (E ((u : ℂ) + θ * I)) * ‖deriv E ((u : ℂ) + θ * I)‖ := fun θ hθ => by
    have hre : ∀ u : ℝ, ((u : ℂ) + θ * I).re = u := fun u => by simp
    have him : ∀ u : ℝ, ((u : ℂ) + θ * I).im = θ := fun u => by simp
    have hneg : ∀ u ∈ Icc u₀ u₂, ((u : ℂ) + θ * I).re < 0 := fun u hu => by rw [hre]; exact lt_of_le_of_lt hu.2 hu₂0
    have hnexp : ∀ u : ℝ, ‖Complex.exp ((u : ℂ) + θ * I)‖ = Real.exp u := fun u => by rw [Complex.norm_exp, hre]
    have hstart : E ((u₀ : ℂ) + θ * I) ∈ K₀ := ⟨_, by rw [mem_sphere_zero_iff_norm, hnexp, heu₀], rfl⟩
    obtain ⟨t, ht, htE⟩ := g2 _ hstart
    have hfar : ∀ u ∈ Icc u₀ u₂, d ≤ ‖E ((u : ℂ) + θ * I)‖ := fun u hu =>
      hd' _ (hexp _ (hneg u hu)) (by rw [hnexp, ← heu₀]; exact Real.exp_le_exp.2 hu.1)
    have ht0 : t ≠ 0 := fun h => by
      have := hfar u₀ (left_mem_Icc.2 hu₂)
      rw [← htE, h, g1.zero, norm_zero] at this; linarith
    have hstartK : E ((u₀ : ℂ) + θ * I) ∈ K := by
      refine ⟨hK₀Ω hstart, ?_, hκ5.trans (he₀' _ hstart)⟩
      obtain ⟨z, hz, hz'⟩ := hstart
      rw [← hz']
      exact ((hρΩ z (mem_sphere_zero_iff_norm.1 hz).le).trans hRc).le
    have hline : ∀ u ∈ Icc u₀ u₂, HasDerivAt (fun u : ℝ => E ((u : ℂ) + θ * I)) (deriv E ((u : ℂ) + θ * I)) u := fun u hu => by
      have e1 : HasDerivAt (fun u : ℝ => (u : ℂ) + θ * I) 1 u := (hasDerivAt_id' u).ofReal_comp.add_const _
      have e2 := (hEd.differentiableAt (hHo.mem_nhds (show (u : ℂ) + θ * I ∈ {ζ : ℂ | ζ.re < 0} from hneg u hu))).hasDerivAt
      have e3 := HasDerivAt.comp_of_eq (h₂ := E) u e2 e1 rfl
      rwa [mul_one] at e3
    have hlinec : ContinuousOn (fun u : ℝ => deriv E ((u : ℂ) + θ * I)) (Icc u₀ u₂) := hE'c.comp (by fun_prop) hneg
    have hend : E ((u₂ : ℂ) + θ * I) ∉ U := fun h => by
      have e1 := hu₂K _ (hUK h)
      have e2 : χ (E ((u₂ : ℂ) + θ * I)) = Complex.exp ((u₂ : ℂ) + θ * I) := h1 _ (hexp _ (hneg u₂ (right_mem_Icc.2 hu₂)))
      rw [e2, hnexp] at e1; exact lt_irrefl _ e1
    have hreach : ∀ t' ∈ ball (0 : ℂ) 1, t' ≠ 0 → Real.log (1 / ‖t‖) * Real.exp (-D) ≤ Real.log (1 / ‖t'‖) →
        Qc T B j Y n t' ∈ K → Qc T B j Y n t' ∈ (fun u : ℝ => E ((u : ℂ) + θ * I)) '' Icc u₀ u₂ → Qc T B j Y n t' ∈ U := by
      intro t' ht' ht'0 hle hxK hxγ
      have p1 := norm_pos_iff.2 ht0
      have p2 := norm_pos_iff.2 ht'0
      have e1 : L₀ ≤ Real.log (1 / ‖t'‖) := by
        refine le_trans ?_ hle
        have : Real.log (1 / a₀) ≤ Real.log (1 / ‖t‖) := Real.log_le_log (by positivity) (by gcongr)
        exact mul_le_mul_of_nonneg_right this (Real.exp_pos _).le
      have e2 : ‖t'‖ ≤ Real.exp (-L₀) := by
        rw [← Real.log_le_iff_le_exp p2]
        rw [one_div, Real.log_inv] at e1; linarith
      obtain ⟨e3, e4⟩ := g3 t' e2
      have e5 : d ≤ ‖Qc T B j Y n t'‖ := by
        obtain ⟨u, hu, h⟩ := hxγ
        rw [← h]; exact hfar u hu
      refine ⟨hKΩ hxK, e3.trans_lt hRC, lt_of_lt_of_le (show κ < 2 * κ by linarith) ?_⟩
      refine (le_infDist ⟨0, S.zero_mem⟩).2 fun y hy => ?_
      rw [dist_eq_norm]
      have e6 : ‖y‖ ≤ ‖Qc T B j Y n t'‖ + ‖Qc T B j Y n t' - y‖ := norm_le_insert _ _
      by_cases hyR : ‖y‖ ≤ R + 1
      · obtain ⟨y', hy', h7⟩ := g4 y hy hyR
        have e8 := norm_sub_le_norm_sub_add_norm_sub (Qc T B j Y n t') y (PsiI (B n) (j n) 0 y')
        rw [norm_sub_rev y] at e8
        by_cases hy0 : y' = pt (B n) 0
        · rw [hy0, PsiI_pt] at e8 h7
          rw [sub_zero] at e8
          linarith
        · have := e4 y' hy' hy0
          linarith
      · push Not at hyR
        have : C + 1 ≤ R := by have := le_max_left C c₃; simp only [R]; linarith
        linarith
    obtain ⟨u₁, hu₁, h3, h4⟩ := long_exit g1 hKc.isClosed hUo hUK hu₂ hκ' hline hlinec g5 hdc hstartK hend
      (by rw [mem_ball_zero_iff]; exact ht.trans_lt ha₀1) ht0 htE hreach
    refine ⟨u₁, hu₁.1, hu₁.2.trans_lt hu₂0, fun u hu => ⟨⟨?_, ?_⟩, h3 u hu⟩, h4⟩
    · rw [hre]; exact ⟨hu.1, hu.2.trans hu₁.2⟩
    · rw [him]; exact hθ
  have h3 := length_area hAc (h := fun ζ => dens T B j Y n (E ζ) * ‖deriv E ζ‖)
    ((hdc.comp (hEd.continuousOn.mono (inter_subset_left.trans hrect)) fun ζ hζ => hζ.2).mul
      (hE'c.mono (inter_subset_left.trans hrect)).norm) (fun ζ => mul_nonneg (hdens0 _) (norm_nonneg _)) hu₀ h12.le
    (by linarith) hrays
  have h4 : ∫⁻ ζ in A, ENNReal.ofReal ((dens T B j Y n (E ζ) * ‖deriv E ζ‖) ^ 2) =
      ∫⁻ x in E '' A, ENNReal.ofReal (dens T B j Y n x ^ 2) := by
    rw [lintegral_image hAc.measurableSet (fun ζ hζ => hEd.differentiableAt (hHo.mem_nhds (hrect hζ.1))) hEinj]
    refine MeasureTheory.lintegral_congr fun ζ => ?_
    rw [← ENNReal.ofReal_mul (sq_nonneg _)]; congr 1; ring
  rw [h4] at h3
  have h5 := h3.trans g6
  rw [ENNReal.ofReal_le_ofReal_iff (by positivity)] at h5
  have h6 : 16 * π * (hfin.toFinset.card : ℝ) ≤ 16 * π * N := by gcongr
  linarith

end Setting

end seq

end MLC.Ident
