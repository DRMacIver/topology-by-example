/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Centers.RootSteps

@[expose] public section

/-! # Centers, Root Data

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

/-- the family of paths of Lemma 10.4(b) on one side of the root -/
noncomputable def Ff (Y : ℂ → ℂ → ℂ) (c : ℝ → ℂ) (ϑ d δ : ℝ) (Ψ Φ : ℝ → ℂ → ℂ) (L₀ : ℝ → ℂ) (θ : ℝ → ℝ) (ϖ : ℝ → ℝ → ℂ) (x : ℝ → ℂ)
    (q : ℝ) (t : I) : ℂ :=
  if (t : ℝ) ≤ 1 / 2 then Jf δ Ψ Φ L₀ θ ϖ x q (2 * t) else rfun Y (c q) ϑ d (x q) (2 * t - 1)

/-- `|s|` as a function of the modulus `ρ = (1 - s²)/(1 + s²)` of the multiplier -/
noncomputable def qr (ρ : ℝ) : ℝ := Real.sqrt ((1 - ρ) / (1 + ρ))

lemma rs_qr {ρ : ℝ} (h0 : 0 < ρ) (h1 : ρ ≤ 1) : rs (qr ρ) = ρ := by
  have h2 : 0 ≤ (1 - ρ) / (1 + ρ) := div_nonneg (by linarith) (by linarith)
  have h3 : 1 + ρ ≠ 0 := by positivity
  rw [rs, qr, Real.sq_sqrt h2]; field_simp; ring

lemma qr_rs {q : ℝ} (h0 : 0 ≤ q) : qr (rs q) = q := by
  have h1 : (1 - rs q) / (1 + rs q) = q ^ 2 := by rw [rs]; field_simp; ring
  rw [qr, h1, Real.sqrt_sq h0]

lemma qr_mem {q₁ ρ : ℝ} (h0 : 0 ≤ q₁) (h1 : q₁ < 1) (hρ : ρ ∈ Icc (rs q₁) 1) : qr ρ ∈ Icc 0 q₁ := by
  have hr : 0 < rs q₁ := by unfold rs; apply div_pos <;> nlinarith
  refine ⟨Real.sqrt_nonneg _, ?_⟩
  rw [← qr_rs h0]
  unfold qr
  apply Real.sqrt_le_sqrt
  rw [div_le_div_iff₀ (by linarith [hρ.1]) (by linarith)]
  nlinarith [hρ.1]

lemma qr_cont : ContinuousOn qr (Ioi 0) :=
  ((continuousOn_const.sub continuousOn_id).div (continuousOn_const.add continuousOn_id) fun x hx => by
    have h : (0 : ℝ) < x := hx
    show 1 + x ≠ 0
    positivity).sqrt

/-- gluing two families of paths -/
lemma glue_cont {j g : ℝ → ℝ → ℂ} {A : ℝ} (hj : ContinuousOn (fun p : ℝ × ℝ => j p.1 p.2) (Icc 0 A ×ˢ Icc 0 1))
    (hg : ContinuousOn (fun p : ℝ × ℝ => g p.1 p.2) (Icc 0 A ×ˢ Icc 0 1)) (hjg : ∀ q ∈ Icc 0 A, j q 1 = g q 0) :
    ContinuousOn (fun p : ℝ × I => if (p.2 : ℝ) ≤ 1 / 2 then j p.1 (2 * p.2) else g p.1 (2 * p.2 - 1)) (Icc 0 A ×ˢ univ) := by
  have e1 : Continuous fun p : ℝ × I => (p.1, 2 * (p.2 : ℝ)) :=
    continuous_fst.prodMk (continuous_const.mul (continuous_subtypeVal.comp continuous_snd))
  have e2 : Continuous fun p : ℝ × I => (p.1, 2 * (p.2 : ℝ) - 1) :=
    continuous_fst.prodMk ((continuous_const.mul (continuous_subtypeVal.comp continuous_snd)).sub continuous_const)
  have h1 : ContinuousOn (fun p : ℝ × I => j p.1 (2 * (p.2 : ℝ))) (Icc 0 A ×ˢ {t : I | (t : ℝ) ≤ 1 / 2}) :=
    ContinuousOn.comp (g := fun p : ℝ × ℝ => j p.1 p.2) hj e1.continuousOn fun p hp => by
      have h3 : (p.2 : ℝ) ≤ 1 / 2 := hp.2
      have h4 := p.2.2.1
      exact ⟨hp.1, by show 0 ≤ 2 * (p.2 : ℝ); linarith, by show 2 * (p.2 : ℝ) ≤ 1; linarith⟩
  have h2 : ContinuousOn (fun p : ℝ × I => g p.1 (2 * (p.2 : ℝ) - 1)) (Icc 0 A ×ˢ {t : I | 1 / 2 ≤ (t : ℝ)}) :=
    ContinuousOn.comp (g := fun p : ℝ × ℝ => g p.1 p.2) hg e2.continuousOn fun p hp => by
      have h3 : 1 / 2 ≤ (p.2 : ℝ) := hp.2
      have h4 := p.2.2.2
      exact ⟨hp.1, by show 0 ≤ 2 * (p.2 : ℝ) - 1; linarith, by show 2 * (p.2 : ℝ) - 1 ≤ 1; linarith⟩
  have h1' := h1.congr (g := fun p : ℝ × I => if (p.2 : ℝ) ≤ 1 / 2 then j p.1 (2 * p.2) else g p.1 (2 * p.2 - 1)) fun p hp =>
    ite_eq_left (show (p.2 : ℝ) ≤ 1 / 2 from hp.2)
  have h2' := h2.congr (g := fun p : ℝ × I => if (p.2 : ℝ) ≤ 1 / 2 then j p.1 (2 * p.2) else g p.1 (2 * p.2 - 1)) fun p hp => by
    have h3 : 1 / 2 ≤ (p.2 : ℝ) := hp.2
    show (if (p.2 : ℝ) ≤ 1 / 2 then j p.1 (2 * p.2) else g p.1 (2 * p.2 - 1)) = g p.1 (2 * p.2 - 1)
    split_ifs with h
    · have h4 : (p.2 : ℝ) = 1 / 2 := le_antisymm h h3
      rw [h4, show 2 * (1 / 2 : ℝ) = 1 by norm_num, sub_self]; exact hjg _ hp.1
    · rfl
  have hc1 : IsClosed {t : I | (t : ℝ) ≤ 1 / 2} := isClosed_le continuous_subtypeVal continuous_const
  have hc2 : IsClosed {t : I | 1 / 2 ≤ (t : ℝ)} := isClosed_le continuous_const continuous_subtypeVal
  have := h1'.union_of_isClosed h2' (isClosed_Icc.prod hc1) (isClosed_Icc.prod hc2)
  refine this.mono fun p hp => ?_
  rcases le_total (p.2 : ℝ) (1 / 2) with h | h
  · exact Or.inl ⟨hp.1, h⟩
  · exact Or.inr ⟨hp.1, h⟩

section
variable {Y : ℂ → ℂ → ℂ} {c : ℝ → ℂ} {n : ℕ} {ϑ d q₁ δ : ℝ} {Ψ Φ : ℝ → ℂ → ℂ} {L₀ : ℝ → ℂ} {θ : ℝ → ℝ} {ϖ : ℝ → ℝ → ℂ} {u x : ℝ → ℂ}

lemma Side.F_cont (S : Side Y c n ϑ d q₁ δ Ψ Φ L₀ θ ϖ u x) :
    ContinuousOn (fun p : ℝ × I => Ff Y c ϑ d δ Ψ Φ L₀ θ ϖ x p.1 p.2) (Icc 0 q₁ ×ˢ univ) := by
  have h := glue_cont (g := fun q t => rfun Y (c q) ϑ d (x q) t) S.J_cont S.ray_cont fun q hq => by
    rw [S.J_one hq, rfun, ite_eq_left le_rfl]
  exact h

/-- the family as data for the half-disk steps -/
theorem Side.arm (S : Side Y c n ϑ d q₁ δ Ψ Φ L₀ θ ϖ u x) {φ : ℂ → ℂ} {ε : ℝ} (hφ : DifferentiableOn ℂ φ (ball 0 (1 + ε)))
    (hinj : ∀ μ : ℂ, μ ≠ 0 → ‖μ‖ < 1 + ε → InjOn (fun i : ℕ => (f (φ μ))^[i] 0) (Iic n))
    (hgr : ∀ μ : ℂ, μ ≠ 0 → ‖μ‖ < 1 + ε → 2 ^ n * Gr (φ μ) 0 < (2 : ℝ) ^ (-d)) (hc : ∀ q ∈ Icc 0 q₁, φ (rs q : ℂ) = c q) :
    Arm Y φ ε n ϑ d (rs q₁) fun ρ => Ff Y c ϑ d δ Ψ Φ L₀ θ ϖ x (qr ρ) := by
  have h0 : 0 < q₁ := S.δ_pos.trans_le S.δ_le
  have hr : 0 < rs q₁ := (rs_mem h0 S.q₁_lt).1
  have hq := fun ρ hρ => qr_mem (ρ := ρ) h0.le S.q₁_lt hρ
  have hcq : ∀ ρ ∈ Icc (rs q₁) 1, φ (ρ : ℂ) = c (qr ρ) := fun ρ hρ => by
    rw [← hc _ (hq ρ hρ), rs_qr (hr.trans_le hρ.1) hρ.2]
  refine ⟨hφ, hinj, hgr, ?_, fun ρ hρ => ?_, fun ρ hρ => ?_, fun ρ hρ t => ?_⟩
  · refine S.F_cont.comp (f := fun p : ℝ × I => (qr p.1, p.2)) ?_ fun p hp => ⟨hq _ hp.1, mem_univ _⟩
    exact (qr_cont.comp (f := fun p : ℝ × I => p.1) (s := Icc (rs q₁) 1 ×ˢ univ) continuousOn_fst
      fun p hp => hr.trans_le hp.1.1).prodMk continuousOn_snd
  · rw [hcq ρ hρ, Ff, ite_eq_left (by norm_num), Icc.coe_zero, mul_zero, S.J_zero (hq ρ hρ)]
  · rw [hcq ρ hρ, Ff, ite_eq_right (by norm_num), Icc.coe_one, show (2 : ℝ) * 1 - 1 = 1 by norm_num, rfun, ite_eq_right (by norm_num)]
    norm_num
  · rw [hcq ρ hρ, Ff]
    split_ifs with h
    · exact S.J_avoid (hq ρ hρ) ⟨by linarith [t.2.1], by linarith⟩
    · exact S.ray_avoid _ (hq ρ hρ) _ ⟨by linarith [not_le.1 h], by linarith [t.2.2]⟩

lemma Side.F_end (S : Side Y c n ϑ d q₁ δ Ψ Φ L₀ θ ϖ u x) :
    Ff Y c ϑ d δ Ψ Φ L₀ θ ϖ x q₁ = gf Y (c q₁) ϑ d (Ψ q₁) q₁ (L₀ q₁) (θ q₁) (u q₁) := by
  have h0 : 0 < q₁ := S.δ_pos.trans_le S.δ_le
  funext t
  unfold Ff gf
  split_ifs
  · rw [Jf, ite_eq_right (not_le.2 h0), lam'_zero S.δ_pos S.δ_le, kap]; push_cast; congr 3; ring
  · rw [S.xu q₁ ⟨h0, le_rfl⟩]
end

/-- **Through the root** (Section 10.5). The class of `Γ_{-s₀}` is transported to `s₁` with `2 (J + 1)` steps, `2^{-J} ≤ ε`. -/
theorem stage_D (hQ : QSmall) (hM : MotionExt) : ∃ C : ℝ, 1 ≤ C ∧ ∀ (Y : ℂ → ℂ → ℂ), Ext Y → ∀ (φ φ' : ℂ → ℂ) (ε : ℝ) (n : ℕ) (ϑ d : ℝ), 0 < n →
    0 < ε → ε ≤ 1 / 2 → φ 1 = φ' 1 → (∀ μ : ℂ, ‖μ‖ < 1 + ε → DifferentiableAt ℂ φ μ ∧ DifferentiableAt ℂ φ' μ) →
    (∀ μ : ℂ, μ ≠ 0 → ‖μ‖ < 1 + ε → InjOn (fun i : ℕ => (f (φ μ))^[i] 0) (Iic n) ∧ InjOn (fun i : ℕ => (f (φ' μ))^[i] 0) (Iic n) ∧
      2 ^ n * Gr (φ μ) 0 < (2 : ℝ) ^ (-d) ∧ 2 ^ n * Gr (φ' μ) 0 < (2 : ℝ) ^ (-d)) →
    ∀ (q₁ q₁' δ δ' : ℝ) (Ψ Φ Ψ' Φ' : ℝ → ℂ → ℂ) (L₀ L₀' : ℝ → ℂ) (θ θ' : ℝ → ℝ) (ϖ ϖ' : ℝ → ℝ → ℂ) (u x u' x' : ℝ → ℂ),
    1 / 2 ≤ rs q₁ → 1 / 2 ≤ rs q₁' →
    Side Y (fun q => φ (rs q : ℂ)) n ϑ d q₁ δ Ψ Φ L₀ θ ϖ u x → Side Y (fun q => φ' (rs q : ℂ)) n ϑ d q₁' δ' Ψ' Φ' L₀' θ' ϖ' u' x' →
    Φ 0 = Φ' 0 → L₀ 0 = L₀' 0 → ϖ 0 = ϖ' 0 → x 0 = x' 0 → ∀ J : ℕ, 1 / 2 ^ J ≤ ε → ∀ ℓ : ℝ, 0 ≤ ℓ →
      Cls (Es (φ (rs q₁ : ℂ)) n)ᶜ (ed (Es (φ (rs q₁ : ℂ)) n)) (gf Y (φ (rs q₁ : ℂ)) ϑ d (Ψ q₁) q₁ (L₀ q₁) (θ q₁) (u q₁)) ℓ →
      ∃ ℓ' : ℝ, 0 ≤ ℓ' ∧ ℓ' ≤ C ^ (J + 1) * (1 + ℓ) ∧ Cls (Es (φ' (rs q₁' : ℂ)) n)ᶜ (ed (Es (φ' (rs q₁' : ℂ)) n))
        (gf Y (φ' (rs q₁' : ℂ)) ϑ d (Ψ' q₁') q₁' (L₀' q₁') (θ' q₁') (u' q₁')) ℓ' := by
  obtain ⟨C, hC, ap⟩ := approach hQ hM
  refine ⟨2 * C ^ 2, by nlinarith, ?_⟩
  intro Y hY φ φ' ε n ϑ d hn hε hε1 h11 hdiff hgen q₁ q₁' δ δ' Ψ Φ Ψ' Φ' L₀ L₀' θ θ' ϖ ϖ' u x u' x' hr hr' S S' e1 e2 e3 e4 J hJ ℓ hℓ hcl
  have h0 : 0 < q₁ := S.δ_pos.trans_le S.δ_le
  have h0' : 0 < q₁' := S'.δ_pos.trans_le S'.δ_le
  have A := S.arm (φ := φ) (ε := ε) (fun μ hμ => (hdiff μ (mem_ball_zero_iff.1 hμ)).1.differentiableWithinAt) (fun μ a b => (hgen μ a b).1)
    (fun μ a b => (hgen μ a b).2.2.1) fun q _ => rfl
  have A' := S'.arm (φ := φ') (ε := ε) (fun μ hμ => (hdiff μ (mem_ball_zero_iff.1 hμ)).2.differentiableWithinAt) (fun μ a b => (hgen μ a b).2.1)
    (fun μ a b => (hgen μ a b).2.2.2) fun q _ => rfl
  obtain ⟨ℓ₁, g1, g2, g3⟩ := (ap Y hY φ ε n ϑ d (rs q₁) _ hn hε hε1 hr (rs_mem h0 S.q₁_lt).2 A J hJ ℓ hℓ).1 (by
    simp only [Arm.P, qr_rs h0.le]; rw [S.F_end]; exact hcl)
  have hq1 : qr 1 = 0 := by simp [qr]
  have hrs0 : rs 0 = 1 := by simp [rs]
  have heq : Ff Y (fun q => φ (rs q : ℂ)) ϑ d δ Ψ Φ L₀ θ ϖ x 0 = Ff Y (fun q => φ' (rs q : ℂ)) ϑ d δ' Ψ' Φ' L₀' θ' ϖ' x' 0 := by
    funext t
    simp only [Ff, Jf, le_refl, ite_true, e1, e2, e3, e4, hrs0, ofReal_one, h11]
  obtain ⟨ℓ₂, k1, k2, k3⟩ := (ap Y hY φ' ε n ϑ d (rs q₁') _ hn hε hε1 hr' (rs_mem h0' S'.q₁_lt).2 A' J hJ ℓ₁ g1).2 (by
    simp only [Arm.P, hq1] at g3 ⊢; rw [← heq]; push_cast at g3 ⊢; rw [← h11]; exact g3)
  refine ⟨ℓ₂, k1, k2.trans ?_, ?_⟩
  · have hCJ : 1 ≤ C ^ (J + 1) := one_le_pow₀ hC
    calc C ^ (J + 1) * (1 + ℓ₁) ≤ C ^ (J + 1) * (1 + C ^ (J + 1) * (1 + ℓ)) := by gcongr
      _ ≤ C ^ (J + 1) * (2 * C ^ (J + 1) * (1 + ℓ)) := by gcongr; nlinarith
      _ = 2 * (C ^ 2) ^ (J + 1) * (1 + ℓ) := by rw [← pow_mul, mul_comm 2 (J + 1), pow_mul]; ring
      _ ≤ (2 * C ^ 2) ^ (J + 1) * (1 + ℓ) := by
        rw [mul_pow]
        have : (2 : ℝ) ≤ 2 ^ (J + 1) := by rw [pow_succ]; have := one_le_pow₀ (M₀ := ℝ) one_le_two (n := J); linarith
        gcongr
  · simp only [Arm.P, qr_rs h0'.le] at k3; rw [S'.F_end] at k3; exact k3

end MLC.Centers
end

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

/-! ## The data of one side from Lemma 10.4(a) and Lemma 10.3 -/

/-- the first leg stays away from `χ = 1` -/
lemma leg_far' {L₀ : ℂ} (h3 : L₀.re ≤ 0) (h5 : ‖exp L₀‖ ≤ 36 / 100) (h2 : |L₀.im| ≤ π / 2) {θ t : ℝ} (ht : t ≤ 1 / 2) :
    28 / 100 ≤ ‖exp (ell L₀ θ t) - 1‖ := by
  have hre : (ell L₀ θ t).re = L₀.re * (1 - 2 * t) := by rw [ell_first ht]; simp; ring
  have him : (ell L₀ θ t).im = (1 - 2 * t) * L₀.im + 2 * t * π := by rw [ell_first ht]; simp; ring
  have hpi := Real.pi_pos
  rcases le_total (2 * t) (2 / 3) with h | h
  · have h6 : ‖exp (ell L₀ θ t)‖ ^ 3 ≤ (72 / 100) ^ 3 := by
      rw [norm_exp, ← Real.exp_natCast_mul, hre]
      have : Real.exp (((3 : ℕ) : ℝ) * (L₀.re * (1 - 2 * t))) ≤ Real.exp L₀.re := Real.exp_le_exp.2 (by push_cast; nlinarith)
      rw [← norm_exp] at this
      refine this.trans (h5.trans (by norm_num))
    have h7 := le_of_pow_le_pow_left₀ three_ne_zero (by norm_num) h6
    have h8 := norm_sub_norm_le (1 : ℂ) (exp (ell L₀ θ t))
    rw [norm_one, norm_sub_rev] at h8; linarith
  · have h6 := abs_le.1 h2
    have h7 : Real.cos (ell L₀ θ t).im ≤ 0 := by
      refine Real.cos_nonpos_of_pi_div_two_le_of_le ?_ ?_ <;> rw [him] <;> nlinarith
    have h8 : (exp (ell L₀ θ t) - 1).re ≤ -1 := by
      rw [sub_re, exp_re, one_re]; nlinarith [Real.exp_pos (ell L₀ θ t).re]
    have h9 := abs_re_le_norm (exp (ell L₀ θ t) - 1)
    have h10 := neg_abs_le (exp (ell L₀ θ t) - 1).re
    linarith

/-- the region of the logarithms of `χ` that stay away from `χ = 1` -/
def Reg (ε : ℝ) : Set ℂ := {L | L.re ≤ 0 ∧ ε ≤ L.im - 10 * L.re ∧ ε ≤ 2 * π - L.im - 10 * L.re}

lemma convex_Reg (ε : ℝ) : Convex ℝ (Reg ε) := by
  intro a ha b hb s t hs ht hst
  obtain ⟨a1, a2, a3⟩ := ha
  obtain ⟨b1, b2, b3⟩ := hb
  have hs' : s = 1 - t := by linarith
  subst hs'
  refine ⟨?_, ?_, ?_⟩ <;> simp only [add_re, add_im, real_smul, mul_re, mul_im, ofReal_re, ofReal_im, zero_mul, sub_zero, add_zero] <;> nlinarith

lemma Reg_far {ε η : ℝ} (hε : 0 < ε) (hε1 : ε ≤ 1) (hη : η ≤ ε / 100) {L : ℂ} (hL : L ∈ Reg ε) (h : ‖exp L - 1‖ ≤ η) : False := by
  obtain ⟨h1, h2, h3⟩ := hL
  have hη0 : 0 ≤ η := (norm_nonneg _).trans h
  have h4 := norm_sub_norm_le (1 : ℂ) (exp L)
  rw [norm_one, norm_sub_rev, norm_exp] at h4
  have h5 : 1 - η ≤ Real.exp L.re := by linarith
  have h6 : -2 * η ≤ L.re := by
    by_contra! h7
    have h8 : Real.exp L.re < Real.exp (-2 * η) := Real.exp_lt_exp.2 h7
    have h9 : Real.exp (-2 * η) ≤ 1 / (1 + 2 * η) := by
      rw [show -2 * η = -(2 * η) by ring, Real.exp_neg, one_div]
      exact inv_anti₀ (by linarith) (by linarith [Real.add_one_le_exp (2 * η)])
    have h10 : 1 / (1 + 2 * η) ≤ 1 - η := by rw [div_le_iff₀ (by linarith)]; nlinarith
    linarith
  have h7 : ε / 2 ≤ L.im := by linarith
  have h8 : L.im ≤ 2 * π - ε / 2 := by linarith
  have hpi := Real.pi_gt_three
  -- the cosine
  have h9 : Real.cos L.im ≤ Real.cos (ε / 2) := by
    rcases le_total L.im π with h10 | h10
    · exact Real.cos_le_cos_of_nonneg_of_le_pi (by linarith) h10 h7
    · rw [← Real.cos_two_pi_sub]
      exact Real.cos_le_cos_of_nonneg_of_le_pi (by linarith) (by linarith) (by linarith)
  have h10 : Real.cos (ε / 2) ≤ 1 - 2 / π ^ 2 * (ε / 2) ^ 2 := Real.cos_le_one_sub_mul_cos_sq (by rw [abs_of_pos (by linarith)]; linarith)
  have h11 : ‖exp L - 1‖ ^ 2 = Real.exp L.re ^ 2 - 2 * Real.exp L.re * Real.cos L.im + 1 := by
    rw [← normSq_eq_norm_sq, normSq_apply]
    simp only [sub_re, sub_im, exp_re, exp_im, one_re, one_im]
    have := Real.sin_sq_add_cos_sq L.im
    linear_combination (Real.exp L.re) ^ 2 * this
  have h12 : ‖exp L - 1‖ ^ 2 ≤ η ^ 2 := by gcongr
  have h13 : 1 / 8 ≤ 2 / π ^ 2 := by
    rw [div_le_div_iff₀ (by norm_num) (by positivity)]; nlinarith [Real.pi_lt_four]
  have h14 : 99 / 100 ≤ Real.exp L.re := by linarith
  have h15 : Real.cos L.im ≤ 1 - 1 / 8 * (ε / 2) ^ 2 := by nlinarith [sq_nonneg (ε / 2)]
  rw [h11] at h12
  have h16 : η ^ 2 ≤ (ε / 100) ^ 2 := by gcongr
  nlinarith [sq_nonneg (Real.exp L.re - 1), sq_pos_of_pos hε]

lemma chi_contOn {α : Type*} [TopologicalSpace α] {g : α → ℝ} {b : α → ℂ} {s : Set α} (hg : ContinuousOn g s) (hb : ContinuousOn b s)
    (h0 : ∀ a ∈ s, 0 < g a) (h1 : ∀ a ∈ s, g a ≤ 1) (h2 : ∀ a ∈ s, ‖b a‖ ≤ 1) : ContinuousOn (fun a => chi (g a) (b a)) s := by
  have hg' : ContinuousOn (fun a => (g a : ℂ)) s := continuous_ofReal.comp_continuousOn hg
  exact ((continuousOn_const.sub hb).sub (hg'.mul (continuousOn_const.add hb))).div ((continuousOn_const.sub hb).add (hg'.mul (continuousOn_const.add hb)))
    fun a ha => chi_den_ne (h0 a ha) (h1 a ha) (h2 a ha)

lemma cay_contOn {α : Type*} [TopologicalSpace α] {b : α → ℂ} {s : Set α} (hb : ContinuousOn b s) (h : ∀ a ∈ s, 0 ≤ (b a).im) :
    ContinuousOn (fun a => cay (b a)) s :=
  (hb.sub continuousOn_const).div (hb.add continuousOn_const) fun a ha => add_I_ne (h a ha)

/-- the inverse of a family of injective maps of a compact set is continuous -/
lemma cont_inv {Ψ : ℝ → ℂ → ℂ} {S : Set ℝ} {K : Set ℂ} (hK : IsCompact K) (hc : ContinuousOn (fun p : ℝ × ℂ => Ψ p.1 p.2) (S ×ˢ K))
    (hi : ∀ q ∈ S, InjOn (Ψ q) K) {u x : ℝ → ℂ} (hu : ∀ q ∈ S, u q ∈ K) (hx : ContinuousOn x S) (h : ∀ q ∈ S, x q = Ψ q (u q)) : ContinuousOn u S := by
  intro q hq
  refine hK.tendsto_nhds_of_unique_mapClusterPt (by filter_upwards [self_mem_nhdsWithin] with q' hq' using hu q' hq') fun w hw hcl => ?_
  refine hi q hq hw (hu q hq) ?_
  rw [← h q hq]
  -- a subfilter along which `u` tends to `w`
  obtain ⟨F, hF, hFu⟩ := mapClusterPt_iff_ultrafilter.1 hcl
  have h1 : Tendsto (fun q' => (q', u q')) F (𝓝[S ×ˢ K] (q, w)) := by
    refine tendsto_nhdsWithin_iff.2 ⟨(tendsto_id'.2 (hF.trans nhdsWithin_le_nhds)).prodMk_nhds hFu, ?_⟩
    filter_upwards [hF self_mem_nhdsWithin] with q' hq'
    exact ⟨hq', hu q' hq'⟩
  have h2 : Tendsto (fun q' => Ψ q' (u q')) F (𝓝 (Ψ q w)) := (hc (q, w) ⟨hq, hw⟩).tendsto.comp h1
  have h3 : Tendsto x F (𝓝 (x q)) := (hx q hq).tendsto.mono_left hF
  refine tendsto_nhds_unique (h2.congr' ?_) h3
  filter_upwards [hF self_mem_nhdsWithin] with q' hq'
  exact (h q' hq').symm

/-- `Φ_s`, with `Φ_0` at `s = 0`, on one side of the root -/
noncomputable def Phq (Ψ : ℝ → ℂ → ℂ) (Φ₀ : ℂ → ℂ) (q : ℝ) (v : ℂ) : ℂ := if q ≤ 0 then Φ₀ v else Ψ q (chi q (cay v))

/-- the paths `ϖ_s` of Lemma 10.3 on one side of the root, `0 ≤ |s| < δ`, within `ε` of `v_*` -/
structure Tail (Ψ : ℝ → ℂ → ℂ) (Φ₀ : ℂ → ℂ) (x : ℝ → ℂ) (vs ε δ : ℝ) (ϖ : ℝ → ℝ → ℂ) : Prop where
  cont : ContinuousOn (fun p : ℝ × ℝ => ϖ p.1 p.2) (Ico 0 δ ×ˢ Icc 0 1)
  near : ∀ q ∈ Ico 0 δ, ∀ t ∈ Icc (0 : ℝ) 1, ‖ϖ q t - vs‖ < ε
  im : ∀ q ∈ Ico 0 δ, ∀ t ∈ Ico (0 : ℝ) 1, 0 < (ϖ q t).im
  im1 : ∀ q ∈ Ico 0 δ, (ϖ q 1).im = 0
  stop : ∀ q ∈ Ioo 0 δ, Ψ q (chi q (cay (ϖ q 1))) = x q
  img_cont : ContinuousOn (fun p : ℝ × ℝ => if p.2 < 1 then Phq Ψ Φ₀ p.1 (ϖ p.1 p.2) else x p.1) (Ico 0 δ ×ˢ Icc 0 1)

/-- the data of one side of the root, before the choice of the paths `ϖ_s`; `w q = χ(z_n)`, `e q` is the cut in the coordinate `χ` -/
structure Pre (Y : ℂ → ℂ → ℂ) (c : ℝ → ℂ) (n : ℕ) (ϑ d q₁ M : ℝ) (Ψ : ℝ → ℂ → ℂ) (Φ₀ : ℂ → ℂ) (w e u x : ℝ → ℂ) : Prop where
  q₁_pos : 0 < q₁
  q₁_lt : q₁ < 1
  M_pos : 0 < M
  chart : ∀ q ∈ Ioc 0 q₁, JordanChart (Ψ q)
  Ψ_cont : ContinuousOn (fun p : ℝ × ℂ => Ψ p.1 p.2) (Ioc 0 q₁ ×ˢ closedBall 0 1)
  ray_cont : ContinuousOn (fun p : ℝ × ℝ => rfun Y (c p.1) ϑ d (x p.1) p.2) (Icc 0 q₁ ×ˢ Icc 0 1)
  u_norm : ∀ q ∈ Ioc 0 q₁, ‖u q‖ = 1
  xu : ∀ q ∈ Ioc 0 q₁, x q = Ψ q (u q)
  w_cont : ContinuousOn w (Icc 0 q₁)
  w_re : ∀ q ∈ Icc 0 q₁, 0 < (w q).re
  w_le : ∀ q ∈ Icc 0 q₁, ‖w q‖ ≤ 36 / 100
  start : ∀ q ∈ Ioc 0 q₁, Ψ q (chi q (w q)) = (f (c q))^[n] 0
  start0 : Φ₀ (cinv (w 0)) = (f (c 0))^[n] 0
  e_cont : ContinuousOn e (Ioc 0 q₁)
  e_norm : ∀ q ∈ Ioc 0 q₁, ‖e q‖ = 1
  e_M : ∀ q ∈ Ioc 0 q₁, ‖e q - 1‖ ≤ M * q
  e_le : ∀ q ∈ Ioc 0 q₁, ‖e q - 1‖ ≤ 1 / 50
  e_ne : ∀ q ∈ Ioc 0 q₁, chi q (u q) ≠ e q
  marks : ∀ q ∈ Ioc 0 q₁, ∀ b ∈ closedBall (0 : ℂ) 1, Ψ q b ∈ Es (c q) n →
    ‖b‖ < 1 ∧ (chi q b = 0 ∨ (‖chi q b - 1‖ ≤ M * q ∧ ‖chi q b - 1‖ ≤ 1 / 50))
  ray_avoid : ∀ q ∈ Icc 0 q₁, ∀ t ∈ Icc (0 : ℝ) 1, rfun Y (c q) ϑ d (x q) t ∉ Es (c q) n
  avoid0 : ∀ v : ℂ, 0 < v.im → v ≠ Complex.I → Φ₀ v ∉ Es (c 0) n
  Φ₀_cont : ContinuousOn Φ₀ {v | 0 < v.im}
  lim : TendstoLocallyUniformlyOn (fun q v => Ψ q (chi q (cay v))) Φ₀ (𝓝[>] 0) {v | 0 < v.im}

/-- the lift of the argument of `χ(x_s)` that avoids the cut -/
noncomputable def thq (e u : ℝ → ℂ) (q : ℝ) : ℝ := arg (-(chi q (u q)) / e q) + π + arg (e q)

namespace Pre
variable {Y : ℂ → ℂ → ℂ} {c : ℝ → ℂ} {n : ℕ} {ϑ d q₁ M : ℝ} {Ψ : ℝ → ℂ → ℂ} {Φ₀ : ℂ → ℂ} {w e u x : ℝ → ℂ}

lemma le_one (P : Pre Y c n ϑ d q₁ M Ψ Φ₀ w e u x) {q : ℝ} (hq : q ∈ Ioc 0 q₁) : q ≤ 1 := hq.2.trans P.q₁_lt.le

lemma chi_u (P : Pre Y c n ϑ d q₁ M Ψ Φ₀ w e u x) {q : ℝ} (hq : q ∈ Ioc 0 q₁) : ‖chi q (u q)‖ = 1 :=
  norm_chi_eq hq.1 (P.le_one hq) (P.u_norm q hq)

lemma exp_thq (P : Pre Y c n ϑ d q₁ M Ψ Φ₀ w e u x) {q : ℝ} (hq : q ∈ Ioc 0 q₁) : exp (thq e u q * Complex.I) = chi q (u q) := by
  have he := P.e_norm q hq
  have he0 : e q ≠ 0 := norm_pos_iff.1 (by rw [he]; exact one_pos)
  have h1 : ‖-(chi q (u q)) / e q‖ = 1 := by rw [norm_div, norm_neg, P.chi_u hq, he, div_one]
  have h2 := norm_mul_exp_arg_mul_I (-(chi q (u q)) / e q)
  have h3 := norm_mul_exp_arg_mul_I (e q)
  rw [h1, ofReal_one, one_mul] at h2
  rw [he, ofReal_one, one_mul] at h3
  rw [thq]; push_cast
  rw [add_mul, add_mul, exp_add, exp_add, h2, h3, exp_pi_mul_I]; field_simp

lemma thq_abs (P : Pre Y c n ϑ d q₁ M Ψ Φ₀ w e u x) {q : ℝ} (hq : q ∈ Ioc 0 q₁) : |thq e u q| ≤ 10 := by
  have h1 := abs_le.1 (abs_arg_le_pi (-(chi q (u q)) / e q))
  have hre : 0 < (e q).re := by
    have := P.e_le q hq
    have h2 := abs_re_le_norm (e q - 1)
    rw [sub_re, one_re] at h2
    have := (abs_le.1 (h2.trans this)).1; linarith
  have h2 := abs_le.1 (abs_arg_le_pi_div_two_iff.2 hre.le)
  have := Real.pi_lt_d2
  rw [thq, abs_le]; constructor <;> linarith

lemma u_cont (P : Pre Y c n ϑ d q₁ M Ψ Φ₀ w e u x) : ContinuousOn u (Ioc 0 q₁) := by
  have hx : ContinuousOn x (Icc 0 q₁) := by
    have h1 := P.ray_cont.comp (f := fun q : ℝ => (q, (0 : ℝ))) (s := Icc 0 q₁) (by fun_prop) fun q hq => ⟨hq, le_rfl, zero_le_one⟩
    refine h1.congr fun q hq => ?_
    simp [rfun]
  exact cont_inv (isCompact_closedBall _ _) P.Ψ_cont (fun q hq => (P.chart q hq).inj) (fun q hq => mem_closedBall_zero_iff.2 (P.u_norm q hq).le)
    (hx.mono Ioc_subset_Icc_self) P.xu

lemma chi_u_cont (P : Pre Y c n ϑ d q₁ M Ψ Φ₀ w e u x) : ContinuousOn (fun q => chi q (u q)) (Ioc 0 q₁) := by
  exact chi_contOn continuousOn_id P.u_cont (fun q hq => hq.1) (fun q hq => P.le_one hq) fun q hq => (P.u_norm q hq).le

lemma slit (P : Pre Y c n ϑ d q₁ M Ψ Φ₀ w e u x) {q : ℝ} (hq : q ∈ Ioc 0 q₁) : -(chi q (u q)) / e q ∈ slitPlane := by
  have he := P.e_norm q hq
  have he0 : e q ≠ 0 := norm_pos_iff.1 (by rw [he]; exact one_pos)
  have h1 : ‖-(chi q (u q)) / e q‖ = 1 := by rw [norm_div, norm_neg, P.chi_u hq, he, div_one]
  rw [mem_slitPlane_iff_arg]
  refine ⟨fun h => P.e_ne q hq ?_, norm_pos_iff.1 (by rw [h1]; exact one_pos)⟩
  have h2 := norm_mul_exp_arg_mul_I (-(chi q (u q)) / e q)
  rw [h1, h, ofReal_one, one_mul, exp_pi_mul_I, eq_div_iff he0] at h2
  linear_combination h2

lemma thq_cont (P : Pre Y c n ϑ d q₁ M Ψ Φ₀ w e u x) : ContinuousOn (thq e u) (Ioc 0 q₁) := by
  have h1 : ContinuousOn (fun q => -(chi q (u q)) / e q) (Ioc 0 q₁) := P.chi_u_cont.neg.div P.e_cont fun q hq =>
    norm_pos_iff.1 (by rw [P.e_norm q hq]; exact one_pos)
  intro q hq
  have h2 : ContinuousWithinAt (fun q => arg (-(chi q (u q)) / e q)) (Ioc 0 q₁) q := ContinuousAt.comp_continuousWithinAt (g := arg) (f := fun q => -(chi q (u q)) / e q)
    (continuousAt_arg (P.slit hq)) (h1 q hq)
  have h3 : ContinuousWithinAt (fun q => arg (e q)) (Ioc 0 q₁) q := by
    refine ContinuousAt.comp_continuousWithinAt (g := arg) (f := e) (continuousAt_arg (Or.inl ?_)) (P.e_cont q hq)
    have := P.e_le q hq
    have h2 := abs_re_le_norm (e q - 1)
    rw [sub_re, one_re] at h2
    have := (abs_le.1 (h2.trans this)).1; linarith
  exact (h2.add continuousWithinAt_const).add h3

lemma log_w (P : Pre Y c n ϑ d q₁ M Ψ Φ₀ w e u x) {q : ℝ} (hq : q ∈ Icc 0 q₁) :
    exp (log (w q)) = w q ∧ (log (w q)).re ≤ -1 ∧ |(log (w q)).im| ≤ π / 2 := by
  have h0 : w q ≠ 0 := fun h => by have := P.w_re q hq; rw [h, zero_re] at this; exact lt_irrefl _ this
  refine ⟨exp_log h0, ?_, ?_⟩
  · rw [log_re, Real.log_le_iff_le_exp (norm_pos_iff.2 h0)]
    refine (P.w_le q hq).trans ?_
    rw [Real.exp_neg, ← one_div, le_div_iff₀ (Real.exp_pos _)]
    have := Real.exp_one_lt_d9; linarith
  · rw [log_im]; exact abs_arg_le_pi_div_two_iff.2 (P.w_re q hq).le

lemma Phq_cont (P : Pre Y c n ϑ d q₁ M Ψ Φ₀ w e u x) : ContinuousOn (fun p : ℝ × ℂ => Phq Ψ Φ₀ p.1 p.2) (Icc 0 q₁ ×ˢ {v | 0 < v.im}) := by
  have hop : IsOpen {v : ℂ | 0 < v.im} := isOpen_lt continuous_const continuous_im
  rintro ⟨q, v⟩ ⟨hq, hv⟩
  simp only at hq hv
  rcases hq.1.eq_or_lt with rfl | h0
  · -- the limit
    rw [ContinuousWithinAt]
    have e0 : Phq Ψ Φ₀ 0 v = Φ₀ v := ite_eq_left le_rfl
    simp only [e0]
    rw [Metric.tendsto_nhds]
    intro ε hε
    obtain ⟨t, ht, h1⟩ := Metric.tendstoLocallyUniformlyOn_iff.1 P.lim (ε / 2) (by linarith) v hv
    rw [hop.nhdsWithin_eq hv] at ht
    have h2 : ∀ᶠ v' in 𝓝 v, dist (Φ₀ v') (Φ₀ v) < ε / 2 := (P.Φ₀_cont.continuousAt (hop.mem_nhds hv)).eventually (ball_mem_nhds _ (by linarith))
    obtain ⟨s, hs, h3⟩ := (mem_nhdsWithin_iff_exists_mem_nhds_inter.1 h1)
    have h4 : ∀ᶠ p : ℝ × ℂ in 𝓝 ((0 : ℝ), v), p.1 ∈ s ∧ p.2 ∈ t ∧ dist (Φ₀ p.2) (Φ₀ v) < ε / 2 := by
      rw [nhds_prod_eq]
      exact (Filter.eventually_mem_set.2 hs).prod_mk (Filter.Eventually.and (Filter.eventually_mem_set.2 ht) h2)
    filter_upwards [mem_nhdsWithin_of_mem_nhds h4] with p hp
    obtain ⟨h5, h6, h7⟩ := hp
    by_cases h8 : p.1 ≤ 0
    · rw [Phq, ite_eq_left h8]; linarith
    · rw [Phq, ite_eq_right h8]
      have h9 := h3 ⟨h5, not_le.1 h8⟩ p.2 h6
      rw [dist_comm] at h9
      exact (dist_triangle _ _ _).trans_lt (by linarith)
  · have h1 : ContinuousOn (fun p : ℝ × ℂ => cay p.2) (Ioc 0 q₁ ×ˢ {v | 0 < v.im}) := cay_contOn continuousOn_snd fun p hp => le_of_lt hp.2
    have h3 : ContinuousOn (fun p : ℝ × ℂ => chi p.1 (cay p.2)) (Ioc 0 q₁ ×ˢ {v | 0 < v.im}) :=
      chi_contOn continuousOn_fst h1 (fun p hp => hp.1.1) (fun p hp => P.le_one hp.1) fun p hp => norm_cay_le (le_of_lt hp.2)
    have h4 : ContinuousOn (fun p : ℝ × ℂ => Ψ p.1 (chi p.1 (cay p.2))) (Ioc 0 q₁ ×ˢ {v | 0 < v.im}) :=
      ContinuousOn.comp (g := fun p : ℝ × ℂ => Ψ p.1 p.2) P.Ψ_cont (continuousOn_fst.prodMk h3) fun p hp =>
        ⟨hp.1, mem_closedBall_zero_iff.2 (norm_chi_le hp.1.1 (P.le_one hp.1) (norm_cay_le (le_of_lt hp.2)))⟩
    have h5 : ContinuousOn (fun p : ℝ × ℂ => Phq Ψ Φ₀ p.1 p.2) (Ioc 0 q₁ ×ˢ {v | 0 < v.im}) :=
      h4.congr fun p hp => ite_eq_right (not_le.2 hp.1.1)
    refine (h5 (q, v) ⟨⟨h0, hq.2⟩, hv⟩).mono_of_mem_nhdsWithin ?_
    have h1 : (Ioi 0 ×ˢ (univ : Set ℂ)) ∈ 𝓝 (q, v) := (isOpen_Ioi.prod isOpen_univ).mem_nhds ⟨h0, mem_univ _⟩
    filter_upwards [mem_nhdsWithin_of_mem_nhds h1, self_mem_nhdsWithin] with p h2 h3
    exact ⟨⟨h2.1, h3.1.2⟩, h3.2⟩

end Pre

end MLC.Centers
end
