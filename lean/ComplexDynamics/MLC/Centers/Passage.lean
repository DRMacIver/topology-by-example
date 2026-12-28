/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Centers.PassageBounds

@[expose] public section

/-! # Centers, Passage

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

set_option maxHeartbeats 1000000 in
/-- **Section 10.5 for a pair in the basin of `0`**: a bound `ℓ₀` for the `W⁻`-length at the center of `H⁻` gives a bound at the center of `H` that is
polynomial in `N_* = k + ⌈d/n₋⌉ + 3`. The constants `K`, `E` depend only on `κ` and `ε_F` of Lemma 4.1. -/
theorem pass (hQ : QSmall) (hM : MotionExt) (hD : QcDisk) {κ εF : ℝ} (hκ : 0 < κ) (hε0 : 0 < εF) (hεκ : εF ≤ κ) (hε1 : εF ≤ 1 / 2) (h41 : L41 κ εF) :
    ∃ (K : ℝ) (E : ℕ), 1 ≤ K ∧ ∀ (Y : ℂ → ℂ → ℂ), Ext Y → ∀ (ψp ψ : ℂ → ℂ) (nm k : ℕ) (ξ : ℂ), 2 ≤ k → Comp κ ψp nm → Comp κ ψ (k * nm) →
    IsPrimitiveRoot ξ k → ψ 1 = ψp ξ → ∀ ap Bp a B, Charts ψp nm ap Bp → Charts ψ (k * nm) a B → ∀ B₀, Coord (ψp 0) nm B₀ → ∀ B₁, Coord (ψ 0) (k * nm) B₁ →
    ∀ (ϑ : ℝ) (x : ℝ → ℂ) (Φ₀ : ℂ → ℂ) (vs : ℝ), Follow Y ψp ψ nm k ξ Bp B ϑ x Φ₀ vs → ∀ (d : ℝ) (u₀ u₁ : ℂ), 0 ≤ d → ‖u₀‖ = 1 → ‖u₁‖ = 1 →
    Lands Y (ψp 0) ϑ (B₀ 0 u₀) → Lands Y (ψ 0) ϑ (B₁ 0 u₁) → ∀ ℓ : ℝ, 0 ≤ ℓ →
      Cls (Sys.marks nm B₀)ᶜ (ed (Sys.marks nm B₀)) (bf Y (ψp 0) ϑ d (B₀ 0) u₀) ℓ →
      ∃ (y y' : ℂ) (β : Path y y'), (∀ t, β t = bf Y (ψ 0) ϑ d (B₁ 0) u₁ t) ∧
        ShortA (Sys.marks (k * nm) B₁)ᶜ (Adm (ψ 0) (k * nm) B₁) (Cusp.lam (Sys.marks (k * nm) B₁)ᶜ) β
          (K * ((k + ⌈d / nm⌉₊ + 3 : ℕ) : ℝ) ^ E * (1 + ℓ)) := by
  obtain ⟨CB, hCB, sB⟩ := stage_B hQ hM hD
  obtain ⟨CC, hCC, sC⟩ := stage_C
  obtain ⟨CD, hCD, sD⟩ := stage_D hQ hM
  obtain ⟨CE, hCE, sE⟩ := stage_E hQ hM hD
  obtain ⟨CF, hCF, sF⟩ := finish
  obtain ⟨KB, EB, hKB, cB⟩ := step_count (2 * CB) (by linarith)
  obtain ⟨KD, ED, hKD, cD⟩ := step_count CD hCD
  have hε1' : 1 ≤ (1 / εF) ^ ED := one_le_pow₀ (by rw [le_div_iff₀ hε0]; linarith)
  refine ⟨CF * (2 * (2 * (2 * (KB * 10000 ^ EB) * (1 * (CC * 100 ^ 4))) * (KD * (1 / εF) ^ ED)) * CE), 4 * EB + 8 + 2 * ED + 0, ?_, ?_⟩
  · have h1 : (1 : ℝ) ≤ 10000 ^ EB := one_le_pow₀ (by norm_num)
    have h2 : 1 ≤ KB * 10000 ^ EB := by nlinarith
    have h3 : 1 ≤ CC * 100 ^ 4 := by linarith only [hCC]
    have h4 : 1 ≤ KD * (1 / εF) ^ ED := by nlinarith only [hKD, hε1']
    have h5 : 1 ≤ 2 * (KB * 10000 ^ EB) * (1 * (CC * 100 ^ 4)) := by nlinarith only [h2, h3]
    have h6 : 1 ≤ 2 * (2 * (KB * 10000 ^ EB) * (1 * (CC * 100 ^ 4))) * (KD * (1 / εF) ^ ED) := by nlinarith only [h4,
        h5]
    have h7 : 1 ≤ 2 * (2 * (2 * (KB * 10000 ^ EB) * (1 * (CC * 100 ^ 4))) * (KD * (1 / εF) ^ ED)) * CE := by nlinarith only [hCE,
        h6]
    nlinarith only [hCF, h7]
  intro Y hY ψp ψ nm k ξ hk hcp hcs hξ h11 ap Bp a B hBp hB B₀ hB₀ B₁ hB₁ ϑ x Φ₀ vs F d u₀ u₁ hd hu₀ hu₁ hl₀ hl₁ ℓ hℓ hS
  have hnm : 0 < nm := hcp.n_pos
  have hn : 0 < k * nm := by positivity
  have hξ1 : ‖ξ‖ = 1 := hξ.norm'_eq_one (by omega)
  have hk0 : (2 : ℝ) ≤ k := by exact_mod_cast hk
  have hnm0 : (0 : ℝ) < nm := by exact_mod_cast hnm
  set N : ℕ := k + ⌈d / nm⌉₊ + 3 with hN
  have hkN : (k : ℝ) ≤ N := by exact_mod_cast (show k ≤ N by omega)
  have hN1 : (1 : ℝ) ≤ N := by linarith
  have hNp : (0 : ℝ) < N := by linarith
  have hGp : ∀ μ : ℂ, ‖μ‖ < 1 → Gr (ψp μ) 0 = 0 := fun μ hμ => G_zero hε0 h41 hcp hμ
  have hGs : ∀ μ : ℂ, ‖μ‖ < 1 → Gr (ψ μ) 0 = 0 := fun μ hμ => G_zero hε0 h41 hcs hμ
  set q : ℝ := 1 / (100 * (k : ℝ) ^ 2) with hq
  have hq0 : 0 < q := by positivity
  have hq1 : q ≤ 1 / 400 := by rw [hq]; apply one_div_le_one_div_of_le (by norm_num); nlinarith only [hk0]
  have hq1' : q < 1 := by linarith
  have hqI : q ∈ Ioc 0 q := ⟨hq0, le_rfl⟩
  have hs1I : s1 ∈ Ioc 0 s1 := ⟨s1_pos, le_rfl⟩
  obtain ⟨hr0, hr1⟩ := rs_mem hq0 hq1'
  obtain ⟨w, u, hw0, hwq, P⟩ := F.pre_neg hY hBp hnm hk hξ
  obtain ⟨u', P'⟩ := F.pre_pos hY h11 hB hn
  have P := P d
  have P' := P' d
  -- to the parameter `-s₀`
  have hcoord : ∀ ρ : ℝ, ∃ v : ℂ, 0 < ρ → ρ ≤ rs q → ‖v‖ = 1 ∧ x (-qr ρ) = Bp (ρ * ξ) 0 v := fun ρ => by
    by_cases h : 0 < ρ ∧ ρ ≤ rs q
    · obtain ⟨h1, h2⟩ := h
      have h3 : ρ < 1 := by linarith
      have hn' : ‖(ρ : ℂ) * ξ‖ = ρ := by rw [norm_mul, hξ1, mul_one, norm_real, Real.norm_of_nonneg h1.le]
      have h4 : qr ρ ≤ 1 := qr_le_one h1.le
      have h5 := F.bdry (-qr ρ) ⟨by linarith, by linarith [qr_nonneg ρ]⟩
      rw [cc_neg (qr_nonneg _), rs_qr h1 h3.le] at h5
      obtain ⟨v, h6⟩ := bdry_coord (hBp.chart _ (by rw [hn']; exact h1) (by rw [hn']; exact h3) 0 hnm)
        (hBp.img _ (by rw [hn']; exact h1) (by rw [hn']; exact h3) 0 hnm) h5
      exact ⟨v, fun _ _ => h6⟩
    · exact ⟨0, fun h1 h2 => absurd ⟨h1, h2⟩ h⟩
  choose uB huB using hcoord
  have hW0 : Sys.marks nm B₀ = pts (cy ψp ap nm) 0 := by
    ext z; constructor
    · rintro ⟨i, hi, rfl⟩; exact ⟨⟨i, hi⟩, by simp only [cy, hBp.a_zero]; exact (hB₀.zero i hi).symm⟩
    · rintro ⟨i, rfl⟩; exact ⟨i, i.2, by simp only [cy, hBp.a_zero]; exact (hB₀.zero i i.2).symm⟩
  rw [hW0] at hS
  obtain ⟨JB, hJB, hJB'⟩ := cB (10000 * (N : ℝ) ^ 4) (by have : (1 : ℝ) ≤ (N : ℝ) ^ 4 := one_le_pow₀ hN1; linarith)
  have hJ1 : 1 / 2 ^ JB ≤ 1 - rs q := by
    refine hJB.trans ?_
    have h1 : 1 / (10000 * (N : ℝ) ^ 4) ≤ q ^ 2 := by
      rw [hq, div_pow, one_pow]
      apply one_div_le_one_div_of_le (by positivity)
      have : (k : ℝ) ^ 4 ≤ (N : ℝ) ^ 4 := by gcongr
      linarith only [this]
    have h2 : q ^ 2 ≤ 1 - rs q := by
      have : 1 - rs q = 2 * q ^ 2 / (1 + q ^ 2) := by rw [rs]; field_simp; ring
      rw [this, le_div_iff₀ (by positivity)]
      have : q ^ 2 ≤ 1 := pow_le_one₀ hq0.le hq1'.le
      nlinarith only [this]
    linarith
  obtain ⟨ℓ₁, h10, h11', h12⟩ := sB Y hY κ ψp nm hκ hcp hGp ap Bp hBp B₀ hB₀ ξ hξ1 (rs q) ϑ d uB u₀ hr0 hr1 hu₀ hl₀ (fun ρ h1 h2 => by
    obtain ⟨h3, h4⟩ := huB ρ h1 h2
    refine ⟨h3, ?_⟩
    have h5 : qr ρ ≤ 1 := qr_le_one h1.le
    have h6 : 0 ≤ qr ρ := qr_nonneg _
    have h7 := F.land (-qr ρ) ⟨by linarith, by linarith⟩
    rwa [cc_neg h6, rs_qr h1 (by linarith), h4] at h7) JB hJ1 ℓ hℓ hS
  -- the coordinate of the landing point
  have huq : uB (rs q) = u q := by
    obtain ⟨h1, h2⟩ := huB (rs q) hr0 le_rfl
    rw [qr_rs hq0.le] at h2
    exact (P.chart q hqI).inj (mem_closedBall_zero_iff.2 h1.le) (mem_closedBall_zero_iff.2 (P.u_norm q hqI).le) (h2.symm.trans (P.xu q hqI))
  rw [huq] at h12
  have hlq : Lands Y (ψp (rs q * ξ)) ϑ (Bp (rs q * ξ) 0 (u q)) := by
    have h7 := F.land (-q) ⟨by linarith, by linarith⟩
    have h8 : x (-q) = Bp (rs q * ξ) 0 (u q) := P.xu q hqI
    rwa [cc_neg hq0.le, h8] at h7
  obtain ⟨hL1, hL2, hL3⟩ := P.log_w (q := q) ⟨hq0.le, le_rfl⟩
  have h13 := sC Y hY ψp nm ap Bp hnm hBp k ξ q hk hξ hq0 le_rfl (hGp _ (by rw [norm_mul, hξ1, mul_one, norm_real, Real.norm_of_nonneg hr0.le]; exact hr1))
    ϑ d (u q) (Complex.log (w q)) (thq (fun q => chi q ξ⁻¹) u q) (P.u_norm q hqI) hlq (by rw [hL1, hwq q hqI]) hL3 (P.exp_thq hqI) (P.thq_abs hqI) ℓ₁ h10 h12
  -- through the root
  obtain ⟨δ, δ', ϖ, ϖ', hϖ, S, S'⟩ := F.sides P P'
  have hNN : (1 : ℝ) ≤ (N : ℝ) ^ 2 := one_le_pow₀ hN1
  set ε : ℝ := εF / (N : ℝ) ^ 2 with hε
  have hεp : 0 < ε := by positivity
  have hεF : ε ≤ εF := div_le_self hε0.le hNN
  obtain ⟨JD, hJD, hJD'⟩ := cD ((N : ℝ) ^ 2 / εF) (by rw [le_div_iff₀ hε0]; linarith)
  have hJ2 : 1 / 2 ^ JD ≤ ε := by rw [one_div_div] at hJD; exact hJD
  have hNn : ((k * nm : ℕ) : ℝ) + d ≤ ((N * nm : ℕ) : ℝ) := by
    have h1 : d / nm ≤ ⌈d / nm⌉₊ := Nat.le_ceil _
    rw [div_le_iff₀ hnm0] at h1
    rw [hN]; push_cast; linarith only [h1]
  have hheight : ∀ g : ℝ, g < ((2 : ℝ) ^ (N * nm))⁻¹ → 2 ^ (k * nm) * g < (2 : ℝ) ^ (-d) := fun g hg => by
    have h1 : (2 : ℝ) ^ (k * nm) * ((2 : ℝ) ^ (N * nm))⁻¹ ≤ (2 : ℝ) ^ (-d) := by
      rw [← Real.rpow_natCast, ← Real.rpow_natCast, ← Real.rpow_neg two_pos.le, ← Real.rpow_add two_pos]
      exact Real.rpow_le_rpow_of_exponent_le one_le_two (by linarith)
    exact (mul_lt_mul_of_pos_left hg (by positivity)).trans_le h1
  have hN2 : 2 ≤ N := by omega
  have hkN' : k * nm ≤ N * nm := Nat.mul_le_mul_right _ (by omega)
  have hkN'' : N * nm ≤ N * (k * nm) := Nat.mul_le_mul_left _ (Nat.le_mul_of_pos_left _ (by omega))
  have hrsq : 1 / 2 ≤ rs q := by
    rw [rs, div_le_div_iff₀ two_pos (by positivity)]; nlinarith only [hq0, hq1]
  have hxi : ∀ μ : ℂ, ‖μ * ξ‖ = ‖μ‖ := fun μ => by rw [norm_mul, hξ1, mul_one]
  have hξ0 : ξ ≠ 0 := norm_pos_iff.1 (by rw [hξ1]; exact one_pos)
  have hΦ : Phq (fun q => Bp (rs q * ξ) 0) Φ₀ 0 = Phq (fun q => B (rs q) 0) Φ₀ 0 := by
    funext v; rw [Phq, Phq, ite_eq_left le_rfl, ite_eq_left le_rfl]
  have hL0 : (fun q => Complex.log (w q)) 0 = (fun q : ℝ => Complex.log (((1 - q ^ 2) / (3 + q ^ 2) : ℝ) : ℂ)) 0 := by
    show Complex.log (w 0) = Complex.log (((1 - (0 : ℝ) ^ 2) / (3 + (0 : ℝ) ^ 2) : ℝ) : ℂ)
    rw [hw0]; congr 1; push_cast; norm_num
  have hx0 : (fun q => x (-q)) 0 = x 0 := by show x (-0) = x 0; rw [neg_zero]
  obtain ⟨ℓ₃, h30, h31, h32⟩ := sD Y hY (fun μ => ψp (μ * ξ)) ψ ε (k * nm) ϑ d hn hεp (hεF.trans hε1) (by show ψp (1 * ξ) = ψ 1; rw [one_mul, h11])
    (fun μ hμ => ⟨DifferentiableAt.comp (g := ψp) (f := fun μ => μ * ξ) μ (hcp.analytic (by rw [hxi]; linarith)).differentiableAt (by fun_prop),
      (hcs.analytic (by linarith)).differentiableAt⟩)
    (fun μ h0 hμ => by
      have g1 := h41 ψp nm hcp N (μ * ξ) hN2 (by rw [hxi]; exact hμ)
      have g2 := h41 ψ (k * nm) hcs N μ hN2 hμ
      refine ⟨(g1.2 (mul_ne_zero h0 hξ0)).mono (Iic_subset_Iic.2 hkN'), (g2.2 h0).mono (Iic_subset_Iic.2 (hkN'.trans hkN'')), hheight _ g1.1,
        hheight _ (g2.1.trans_le (inv_anti₀ (by positivity) (pow_le_pow_right₀ one_le_two hkN'')))⟩)
    q s1 δ δ' (fun q => Bp (rs q * ξ) 0) (Phq (fun q => Bp (rs q * ξ) 0) Φ₀) (fun q => B (rs q) 0) (Phq (fun q => B (rs q) 0) Φ₀)
    (fun q => Complex.log (w q)) (fun q => Complex.log (((1 - q ^ 2) / (3 + q ^ 2) : ℝ) : ℂ)) (thq (fun q => chi q ξ⁻¹) u) (thq (fun _ => 1) u') ϖ ϖ' u
    (fun q => x (-q)) u' x hrsq (by rw [rs_s1]) S S' hΦ hL0 hϖ hx0 JD hJ2 _
    (by positivity) h13
  -- to the center of `H`
  have hls : Lands Y (ψ (rs s1)) ϑ (B (rs s1) 0 (u' s1)) := by
    have h7 := F.land s1 ⟨by linarith [s1_pos], s1_lt.le⟩
    have h8 : x s1 = B (rs s1) 0 (u' s1) := P'.xu s1 hs1I
    rwa [cc_pos h11 s1_pos.le, h8] at h7
  have h41' := sE Y hY κ ψ (k * nm) hκ hcs hGs (fun μ hμ => inj_disk hε0 h41 hcs hμ) a B hB B₁ hB₁ ϑ d (thq (fun _ => 1) u' s1) (u' s1) u₁
    (P'.u_norm s1 hs1I) hu₁ hls hl₁ (P'.exp_thq hs1I) (P'.thq_abs hs1I) ℓ₃ h30 h32
  rw [← marks_eq hB₁] at h41'
  obtain ⟨y, y', β, hβ, h5⟩ := sF Y hY (ψ 0) (k * nm) hn (hGs 0 (by simp)) B₁ hB₁ ϑ d u₁ hd hu₁ hl₁ _ (by positivity) h41'
  refine ⟨y, y', β, hβ, ?_⟩
  obtain ⟨γ, k1, k2, k3, k4⟩ := h5
  refine ⟨γ, k1, k2, k3, k4.trans (ENNReal.ofReal_le_ofReal ?_)⟩
  -- the constants
  exact consts hCB hCC hCE hCF hKB hKD hε1' hN1 hk0 hkN hℓ h10 h11' h31 hJB' hJD'

end MLC.Centers
end

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

/-! ## "Homotopies lift, admissibility pulls back" (Section 10.1): one backward step -/

/-- the density of `X` at `z` is at most the pulled back density, if `f⁻¹(X) ⊆ X` and the critical value is not in `X` -/
lemma lam_pull {X : Set ℂ} (hX : IsOpen X) {c : ℂ} (hc : c ∉ X) (hsub : ∀ w, f c w ∈ X → w ∈ X) {z : ℂ} (hz : f c z ∈ X) :
    Cusp.lam X z ≤ 2 * ‖z‖ * Cusp.lam X (f c z) := by
  have hz0 : z ≠ 0 := by rintro rfl; exact hc (by simpa [f] using hz)
  have hzp : 0 < 2 * ‖z‖ := by have := norm_pos_iff.2 hz0; positivity
  rw [← div_le_iff₀' hzp]
  refine le_csInf (Cusp.lam_nonempty hX hz) ?_
  rintro _ ⟨h, h1, h2, h3, h4, rfl⟩
  have h00 : (0 : ℂ) ∈ ball (0 : ℂ) 1 := mem_ball_self one_pos
  have hne : ∀ t ∈ ball (0 : ℂ) 1, h t - c ≠ 0 := fun t ht h5 => hc (by rw [← sub_eq_zero.1 h5]; exact h2 ht)
  obtain ⟨l, hl0, hl, hle⟩ := Koebe.exists_log (h1.sub_const c) hne
  -- the square root with the value `z` at `0`
  set k : ℂ → ℂ := fun t => z * exp (l t / 2) with hk
  have hld : DifferentiableOn ℂ l (ball 0 1) := fun t ht => (hl t ht).differentiableAt.differentiableWithinAt
  have hkd : DifferentiableOn ℂ k (ball 0 1) := (hld.div_const 2).cexp.const_mul z
  have hk00 : k 0 = z := by simp only [hk, hl0, zero_div, Complex.exp_zero, mul_one]
  have hz2 : h 0 - c = z ^ 2 := by rw [h3, f]; ring
  have hks : ∀ t ∈ ball (0 : ℂ) 1, f c (k t) = h t := fun t ht => by
    have e1 : exp (l t / 2) ^ 2 = exp (l t) := by rw [← exp_natCast_mul]; congr 1; push_cast; ring
    rw [f]; simp only [hk]
    rw [mul_pow, e1, hle t ht, hz2, mul_div_cancel₀ _ (pow_ne_zero 2 hz0)]; ring
  have hder : 2 * z * deriv k 0 = deriv h 0 := by
    have g1 : HasDerivAt k (deriv k 0) 0 := (hkd.differentiableAt (isOpen_ball.mem_nhds h00)).hasDerivAt
    have g2 := (g1.pow 2).add_const c
    have g3 : HasDerivAt h (((2 : ℕ) : ℂ) * (k 0) ^ (2 - 1) * deriv k 0) 0 := by
      refine g2.congr_of_eventuallyEq ?_
      filter_upwards [isOpen_ball.mem_nhds h00] with t ht
      exact (hks t ht).symm
    rw [g3.deriv, hk00]; norm_num
  have hk0 : deriv k 0 ≠ 0 := fun h5 => h4 (by rw [← hder, h5, mul_zero])
  have h5 : Cusp.lam X z ≤ 2 / ‖deriv k 0‖ :=
    csInf_le (Cusp.lam_bdd _ _) ⟨_, hkd, fun t ht => hsub _ (by rw [hks t ht]; exact h2 ht), hk00, hk0, rfl⟩
  rw [div_le_iff₀' hzp]
  refine h5.trans (le_of_eq ?_)
  rw [← hder, norm_mul, norm_mul, Complex.norm_two]
  have := norm_pos_iff.2 hk0; have := norm_pos_iff.2 hz0
  field_simp

/-- lifting of a homotopy under `f` -/
lemma lift_hom {X : Set ℂ} {c : ℂ} (hc : c ∉ X) (hsub : ∀ w, f c w ∈ X → w ∈ X) {x y x' y' : ℂ} {γ : Path x y} {γ' δ' : Path x' y'}
    (h : ∀ t, γ' t = f c (γ t)) (hH : HomIn X γ' δ') : ∃ δ : Path x y, (∀ t, f c (δ t) = δ' t) ∧ HomIn X γ δ := by
  obtain ⟨F, hF⟩ := hH
  have cov := isCoveringMap_npow (𝕜 := ℂ) 2 (by norm_num)
  have hne : ∀ p, F p - c ≠ 0 := fun p h5 => hc (by rw [← sub_eq_zero.1 h5]; exact hF p)
  have hγ0 : ∀ t, γ t ≠ 0 := fun t h5 => by
    have h6 := hne (0, t)
    rw [F.apply_zero] at h6
    refine h6 ?_
    change γ' t - c = 0
    rw [h, h5, f]; ring
  let H : C(I × I, {x : ℂ // x ≠ 0}) := ⟨fun p => ⟨F p - c, hne p⟩, by fun_prop⟩
  let g : C(I, {x : ℂ // x ≠ 0}) := ⟨fun t => ⟨γ t, hγ0 t⟩, by fun_prop⟩
  have H0 : ∀ a, H (0, a) = (fun x : {x : ℂ // x ≠ 0} => (⟨x ^ 2, pow_ne_zero 2 x.2⟩ : {x : ℂ // x ≠ 0})) (g a) := fun a => by
    ext; change F (0, a) - c = γ a ^ 2
    rw [F.apply_zero]; change γ' a - c = _; rw [h, f]; ring
  let G := cov.liftHomotopy H g H0
  have hG : ∀ p, ((G p : {x : ℂ // x ≠ 0}) : ℂ) ^ 2 = F p - c := fun p => by
    have := congrFun (cov.liftHomotopy_lifts H g H0) p
    exact congrArg Subtype.val this
  have hG0 : ∀ a, ((G (0, a) : {x : ℂ // x ≠ 0}) : ℂ) = γ a := fun a => congrArg Subtype.val (cov.liftHomotopy_zero H g H0 a)
  have hend : ∀ a : I, (∀ s, F (s, a) = F (0, a)) → ∀ s, ((G (s, a) : {x : ℂ // x ≠ 0}) : ℂ) = γ a := fun a ha s => by
    have h1 : Continuous fun s : I => G (s, a) := G.continuous.comp (by fun_prop)
    have h2 := cov.const_of_comp h1 (fun s s' => by
      ext; change ((G (s, a) : {x : ℂ // x ≠ 0}) : ℂ) ^ 2 = ((G (s', a) : {x : ℂ // x ≠ 0}) : ℂ) ^ 2
      rw [hG, hG, ha s, ha s']) s 0
    rw [h2]; exact hG0 a
  have e0 : ∀ s, ((G (s, 0) : {x : ℂ // x ≠ 0}) : ℂ) = x := fun s => by rw [hend 0 (fun s => by rw [F.source, F.source]) s, γ.source]
  have e1 : ∀ s, ((G (s, 1) : {x : ℂ // x ≠ 0}) : ℂ) = y := fun s => by rw [hend 1 (fun s => by rw [F.target, F.target]) s, γ.target]
  have hfG : ∀ p, f c (G p : {x : ℂ // x ≠ 0}) = F p := fun p => by rw [f, hG]; ring
  refine ⟨⟨⟨fun t => ((G (1, t) : {x : ℂ // x ≠ 0}) : ℂ), by fun_prop⟩, e0 1, e1 1⟩, fun t => ?_, ?_⟩
  · change f c (G (1, t) : {x : ℂ // x ≠ 0}) = _
    rw [hfG, F.apply_one]; rfl
  · exact HomIn.of_family (fun p => ((G p : {x : ℂ // x ≠ 0}) : ℂ)) (by fun_prop) hG0 (fun t => rfl) e0 e1 fun p => hsub _ (by rw [hfG]; exact hF p)

/-- **one backward step**: a short admissible representative lifts -/
lemma pull_step {X A A' : Set ℂ} (hX : IsOpen X) {c : ℂ} (hc : c ∉ X) (hsub : ∀ w, f c w ∈ X → w ∈ X) (hA : ∀ w, f c w ∈ A' → w ∈ A)
    {x y x' y' : ℂ} {γ : Path x y} {γ' : Path x' y'} (h : ∀ t, γ' t = f c (γ t)) {ℓ : ℝ} (hs : ShortA X A' (Cusp.lam X) γ' ℓ) :
    ShortA X A (Cusp.lam X) γ ℓ := by
  obtain ⟨δ', h1, h2, h3, h4⟩ := hs
  obtain ⟨δ, hδ, hH⟩ := lift_hom hc hsub h h2
  have hfd : ∀ w, HasStrictDerivAt (f c) (2 * w) w := fun w => by
    have h5 := ((hasStrictDerivAt_id w).pow 2).add_const c
    have h6 : ((2 : ℕ) : ℂ) * id w ^ (2 - 1) * 1 = 2 * w := by simp
    rw [h6] at h5; exact h5
  have he : ∀ t, f c (δ.extend t) = δ'.extend t := fun t => hδ _
  have hX' : ∀ t, δ'.extend t ∈ X := fun t => extend_mem (U := X) h2.right t
  have hd0 : ∀ t, δ.extend t ≠ 0 := fun t h5 => hc (by have := hX' t; rw [← he, h5] at this; simpa [f] using this)
  have hl : LocallyLipschitz δ.extend := fun t => by
    have h5 : (2 : ℂ) * δ.extend t ≠ 0 := mul_ne_zero two_ne_zero (hd0 t)
    have hst := hfd (δ.extend t)
    set g := hst.localInverse (f c) _ _ h5
    have hg := hst.to_localInverse h5
    obtain ⟨K, s, hs, hL⟩ := hg.hasStrictFDerivAt.exists_lipschitzOnWith
    obtain ⟨K', s', hs', hL'⟩ := h1 t
    have hinv : ∀ᶠ w in 𝓝 (δ.extend t), g (f c w) = w := (hst.hasStrictFDerivAt_equiv h5).eventually_left_inverse
    refine ⟨K * K', s' ∩ δ'.extend ⁻¹' s ∩ δ.extend ⁻¹' {w | g (f c w) = w}, inter_mem (inter_mem hs' (h1.continuous.continuousAt.preimage_mem_nhds
      (by rw [← he]; exact hs))) (δ.continuous_extend.continuousAt.preimage_mem_nhds hinv), ?_⟩
    have h6 : LipschitzOnWith (K * K') (g ∘ δ'.extend) (s' ∩ δ'.extend ⁻¹' s ∩ δ.extend ⁻¹' {w | g (f c w) = w}) :=
      hL.comp (hL'.mono fun r hr => hr.1.1) fun r hr => hr.1.2
    have h7 : ∀ r ∈ s' ∩ δ'.extend ⁻¹' s ∩ δ.extend ⁻¹' {w | g (f c w) = w}, δ.extend r = (g ∘ δ'.extend) r := fun r hr => by
      have : g (f c (δ.extend r)) = δ.extend r := hr.2
      rw [Function.comp, ← he, this]
    intro r hr r' hr'
    rw [h7 r hr, h7 r' hr']; exact h6 hr hr'
  refine ⟨δ, hl, hH, fun t => hA _ (by rw [hδ]; exact h3 t), le_trans ?_ h4⟩
  unfold len
  refine setLIntegral_mono_ae' measurableSet_Icc ?_
  filter_upwards [ae_diff hl] with t ht _
  have h5 : HasDerivAt δ'.extend (deriv δ.extend t • (2 * δ.extend t)) t := by
    have h6 := (hfd (δ.extend t)).hasDerivAt.scomp t ht.hasDerivAt
    have h7 : f c ∘ δ.extend = δ'.extend := funext he
    rwa [h7] at h6
  have h6 := lam_pull hX hc hsub (z := δ.extend t) (by rw [he]; exact hX' t)
  rw [he] at h6
  rw [h5.deriv, ← ofReal_norm, ← ofReal_norm, ← ENNReal.ofReal_mul (Cusp.lam_nonneg _ _), ← ENNReal.ofReal_mul (Cusp.lam_nonneg _ _), norm_smul, norm_mul,
    Complex.norm_two]
  refine ENNReal.ofReal_le_ofReal ?_
  calc _ ≤ 2 * ‖δ.extend t‖ * Cusp.lam X (δ'.extend t) * ‖deriv δ.extend t‖ := by gcongr
    _ = _ := by ring

end MLC.Centers
end
