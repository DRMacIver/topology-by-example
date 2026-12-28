/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Centers.Landing

@[expose] public section

/-! # Centers, Comparison

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

/-- `s₁ = 1/√3` -/
noncomputable def s1 : ℝ := 1 / Real.sqrt 3

lemma s1_sq : s1 ^ 2 = 1 / 3 := by rw [s1, div_pow, one_pow, Real.sq_sqrt (by norm_num)]
lemma s1_pos : 0 < s1 := by unfold s1; positivity
lemma s1_lt : s1 < 1 := by nlinarith [s1_sq, s1_pos]
lemma rs_s1 : rs s1 = 1 / 2 := by rw [rs, s1_sq]; norm_num

lemma bs_cont {ξ : ℂ} (hξ : ‖ξ‖ = 1) {q₁ : ℝ} (h1 : q₁ < 1) (j : ℕ) : ContinuousOn (fun q => bs ξ q j) (Ioc 0 q₁) := by
  induction j with
  | zero =>
    have : ContinuousOn b0 (Ioc 0 q₁) := (continuousOn_const.sub continuousOn_id).div (continuousOn_const.add continuousOn_id) fun q hq => by
      have := hq.1; show 1 + q ≠ 0; positivity
    exact continuous_ofReal.comp_continuousOn this
  | succ j ih =>
    have hr : ContinuousOn (fun q => (rs q : ℂ)) (Ioc 0 q₁) := (continuous_ofReal.comp continuous_rs).continuousOn
    refine continuousOn_const.mul ((ih.mul (hr.sub ih)).div (continuousOn_const.sub (hr.mul ih)) fun q hq h => ?_)
    have h2 := rs_mem hq.1 (hq.2.trans_lt h1)
    have h3 := bs_lt hξ hq.1 (hq.2.trans_lt h1) j
    have h4 : ‖(rs q : ℂ) * bs ξ q j‖ = 1 := by rw [← sub_eq_zero.1 h, norm_one]
    rw [norm_mul, norm_real, Real.norm_of_nonneg h2.1.le] at h4
    nlinarith [norm_nonneg (bs ξ q j)]

section
variable {Y : ℂ → ℂ → ℂ} {ψp ψ : ℂ → ℂ} {nm k : ℕ} {ξ : ℂ} {Bp B : ℂ → ℕ → ℂ → ℂ} {ϑ : ℝ} {x : ℝ → ℂ} {Φ₀ : ℂ → ℂ} {vs : ℝ} {ap a : ℂ → ℂ}

lemma cc_neg {q : ℝ} (h : 0 ≤ q) : cc ψp ψ ξ (-q) = ψp (rs q * ξ) := by rw [cc, ite_eq_left (by linarith), rs_neg]
lemma cc_pos (h1 : ψ 1 = ψp ξ) {q : ℝ} (h : 0 ≤ q) : cc ψp ψ ξ q = ψ (rs q) := by
  rcases h.eq_or_lt with rfl | h
  · rw [cc, ite_eq_left le_rfl, rs_zero, ofReal_one, one_mul, h1]
  · rw [cc, ite_eq_right (not_le.2 h)]

/-- `0` lies in the interior of the filled Julia set, over the open disk -/
lemma zero_intK (hB : Charts ψ nm a B) (hn : 0 < nm) {μ : ℂ} (h0 : 0 < ‖μ‖) (h1 : ‖μ‖ < 1) {q : ℝ} (hq0 : 0 < q) (hq1 : q < 1) (hq : ‖μ‖ = rs q) :
    (0 : ℂ) ∈ intK (ψ μ) := by
  have h := hB.crit μ q hq0 hq1 hq
  have h2 := b0_mem hq0 hq1
  have : B μ 0 (b0 q) ∈ basin (ψ μ) 0 := by
    rw [← hB.img μ h0 h1 0 hn]
    exact mem_image_of_mem _ (mem_ball_zero_iff.2 (by rw [norm_real, Real.norm_of_nonneg h2.1.le]; linarith))
  rw [h] at this
  exact connectedComponentIn_subset _ _ this

lemma root_intK (F : Follow Y ψp ψ nm k ξ Bp B ϑ x Φ₀ vs) : (0 : ℂ) ∈ intK (cc ψp ψ ξ 0) := by
  have : Φ₀ Complex.I ∈ basin (cc ψp ψ ξ 0) 0 := by rw [← F.Φ_img]; exact mem_image_of_mem _ (by simp)
  rw [F.Φ_I] at this
  exact connectedComponentIn_subset _ _ this

lemma root_avoid (F : Follow Y ψp ψ nm k ξ Bp B ϑ x Φ₀ vs) (v : ℂ) (hv : 0 < v.im) (hI : v ≠ Complex.I) : Φ₀ v ∉ Es (cc ψp ψ ξ 0) (k * nm) := by
  rintro ⟨j, hj⟩
  simp only at hj
  have h1 : Φ₀ v ∈ basin (cc ψp ψ ξ 0) 0 := by rw [← F.Φ_img]; exact mem_image_of_mem _ hv
  rcases Nat.eq_zero_or_pos (j : ℕ) with h | h
  · rw [h, Function.iterate_zero, id, ← F.Φ_I] at hj
    exact hI (F.Φ_inj (by simp : Complex.I ∈ {v : ℂ | 0 < v.im}) hv hj).symm
  · exact F.phases j h j.2 (hj ▸ h1)

lemma root_start (F : Follow Y ψp ψ nm k ξ Bp B ϑ x Φ₀ vs) : Φ₀ (cinv (1 / 3)) = (f (cc ψp ψ ξ 0))^[k * nm] 0 := by
  have h := F.Φ_conj Complex.I (by simp)
  rw [F.Φ_I] at h
  rw [h, cinv_third]; congr 1
  rw [one_div, inv_I]; ring

/-- the side `s < 0` -/
theorem Follow.pre_neg (F : Follow Y ψp ψ nm k ξ Bp B ϑ x Φ₀ vs) (hY : Ext Y) (hBp : Charts ψp nm ap Bp) (hnm : 0 < nm) (hk : 2 ≤ k)
    (hξ : IsPrimitiveRoot ξ k) : ∃ w u : ℝ → ℂ, w 0 = 1 / 3 ∧ (∀ q ∈ Ioc 0 (1 / (100 * (k : ℝ) ^ 2)), w q = chi q (bs ξ q k)) ∧ ∀ d,
      Pre Y (fun q => ψp (rs q * ξ)) (k * nm) ϑ d (1 / (100 * (k : ℝ) ^ 2)) (2 * k) (fun q => Bp (rs q * ξ) 0) Φ₀ w (fun q => chi q ξ⁻¹) u
        (fun q => x (-q)) := by
  have hk0 : (2 : ℝ) ≤ k := by exact_mod_cast hk
  set q₁ : ℝ := 1 / (100 * (k : ℝ) ^ 2) with hq₁
  have hq0 : 0 < q₁ := by positivity
  have hq1 : q₁ ≤ 1 / 400 := by
    rw [hq₁]; apply one_div_le_one_div_of_le (by norm_num); nlinarith
  have hq1' : q₁ < 1 := by linarith
  have hξ1 : ‖ξ‖ = 1 := hξ.norm'_eq_one (by omega)
  have hξ0 : ξ ≠ 0 := norm_pos_iff.1 (by rw [hξ1]; exact one_pos)
  have hξi : ‖ξ⁻¹‖ = 1 := by rw [norm_inv, hξ1, inv_one]
  have hlt : ∀ {q}, q ∈ Ioc 0 q₁ → q < 1 := fun hq => hq.2.trans_lt hq1'
  have hn : ∀ {q}, q ∈ Ioc 0 q₁ → ‖(rs q : ℂ) * ξ‖ = rs q := fun hq => by
    rw [norm_mul, hξ1, mul_one, norm_real, Real.norm_of_nonneg (rs_mem hq.1 (hlt hq)).1.le]
  have hμ0 : ∀ {q}, q ∈ Ioc 0 q₁ → 0 < ‖(rs q : ℂ) * ξ‖ := fun hq => by rw [hn hq]; exact (rs_mem hq.1 (hlt hq)).1
  have hμ1 : ∀ {q}, q ∈ Ioc 0 q₁ → ‖(rs q : ℂ) * ξ‖ < 1 := fun hq => by rw [hn hq]; exact (rs_mem hq.1 (hlt hq)).2
  have hmem : ∀ {q}, q ∈ Icc 0 q₁ → -q ∈ Icc (-1 : ℝ) 1 := fun hq => ⟨by linarith [hq.2], by linarith [hq.1]⟩
  have h0K : ∀ q ∈ Icc 0 q₁, (0 : ℂ) ∈ intK (ψp (rs q * ξ)) := fun q hq => by
    rcases hq.1.eq_or_lt with rfl | h
    · have := root_intK F; rw [← neg_zero, cc_neg le_rfl] at this; exact this
    · exact zero_intK hBp hnm (hμ0 ⟨h, hq.2⟩) (hμ1 ⟨h, hq.2⟩) h (hlt ⟨h, hq.2⟩) (hn ⟨h, hq.2⟩)
  have hcoord : ∀ q, ∃ u : ℂ, q ∈ Ioc 0 q₁ → ‖u‖ = 1 ∧ x (-q) = Bp (rs q * ξ) 0 u := fun q => by
    by_cases hq : q ∈ Ioc 0 q₁
    · have h1 := F.bdry (-q) (hmem ⟨hq.1.le, hq.2⟩)
      rw [cc_neg hq.1.le] at h1
      obtain ⟨u, h2⟩ := bdry_coord (hBp.chart _ (hμ0 hq) (hμ1 hq) 0 hnm) (hBp.img _ (hμ0 hq) (hμ1 hq) 0 hnm) h1
      exact ⟨u, fun _ => h2⟩
    · exact ⟨0, fun h => absurd h hq⟩
  choose u hu using hcoord
  have h104 := fun q (hq : q ∈ Ioc 0 q₁) => lemma_10_4_a_neg hk hξ hq.1 hq.2 (b := bs ξ q) rfl fun j => rfl
  refine ⟨fun q => if q ≤ 0 then 1 / 3 else chi q (bs ξ q k), u, by simp, fun q hq => ite_eq_right (not_le.2 hq.1), fun d => ?_⟩
  have hwq : ∀ q ∈ Ioc 0 q₁, (if q ≤ 0 then (1 / 3 : ℂ) else chi q (bs ξ q k)) = chi q (bs ξ q k) := fun q hq => ite_eq_right (not_le.2 hq.1)
  have hw3 : ∀ q ∈ Icc 0 q₁, ‖(if q ≤ 0 then (1 / 3 : ℂ) else chi q (bs ξ q k)) - 1 / 3‖ ≤ 1 / 50 := fun q hq => by
    split_ifs with h
    · rw [sub_self, norm_zero]; norm_num
    · exact (h104 q ⟨not_le.1 h, hq.2⟩).2.1
  refine
    { q₁_pos := hq0
      q₁_lt := hq1'
      M_pos := by positivity
      chart := fun q hq => hBp.chart _ (hμ0 hq) (hμ1 hq) 0 hnm
      Ψ_cont := ?_
      ray_cont := ?_
      u_norm := fun q hq => (hu q hq).1
      xu := fun q hq => (hu q hq).2
      w_cont := ?_
      w_re := fun q hq => ?_
      w_le := fun q hq => ?_
      start := fun q hq => ?_
      start0 := ?_
      e_cont := chi_contOn continuousOn_id continuousOn_const (fun q hq => hq.1) (fun q hq => (hlt hq).le) fun q hq => hξi.le
      e_norm := fun q hq => norm_chi_eq hq.1 (hlt hq).le hξi
      e_M := fun q hq => (h104 q hq).2.2.2.1
      e_le := fun q hq => (h104 q hq).2.2.2.1.trans (h104 q hq).2.2.2.2
      e_ne := fun q hq he => ?_
      marks := fun q hq b hb hE => ?_
      ray_avoid := fun q hq t _ hE => ?_
      avoid0 := ?_
      Φ₀_cont := F.Φ_diff.continuousOn
      lim := ?_ }
  · refine ContinuousOn.comp (g := fun p : ℂ × ℂ => Bp p.1 0 p.2) (f := fun p : ℝ × ℂ => ((rs p.1 : ℂ) * ξ, p.2)) hBp.cont ?_ fun p hp =>
      ⟨⟨hμ0 hp.1, hμ1 hp.1⟩, hp.2⟩
    exact ((((continuous_ofReal.comp continuous_rs).comp continuous_fst).mul continuous_const).prodMk continuous_snd).continuousOn
  · have h1 := (F.cont d).comp (f := fun p : ℝ × ℝ => (-p.1, p.2)) (s := Icc 0 q₁ ×ˢ Icc 0 1) (by fun_prop) fun p hp => ⟨hmem hp.1, hp.2⟩
    refine h1.congr fun p hp => ?_
    simp only [Function.comp]
    rw [cc_neg (show 0 ≤ p.1 from hp.1.1)]
  · -- continuity of `χ(z_n)`
    intro q hq
    rcases hq.1.eq_or_lt with rfl | h0
    · rw [ContinuousWithinAt]
      simp only [le_refl, ite_true]
      rw [tendsto_iff_norm_sub_tendsto_zero]
      refine squeeze_zero' (g := fun q => (2 * k ^ 2 + 1) * q) (Eventually.of_forall fun q => norm_nonneg _) ?_ ?_
      · filter_upwards [self_mem_nhdsWithin] with q hq
        split_ifs with h
        · rw [sub_self, norm_zero]; have := hq.1; positivity
        · have hq' : q ∈ Ioc 0 q₁ := ⟨not_le.1 h, hq.2⟩
          have h1 := (h104 q hq').1 k (by omega) le_rfl
          rw [hξ.pow_eq_one, inv_one, one_mul] at h1
          obtain ⟨hb0, hb1⟩ := b0_mem hq'.1 (hlt hq')
          have h2 : ‖((b0 q ^ 2 : ℝ) : ℂ)‖ ≤ 1 := by
            rw [norm_real, Real.norm_of_nonneg (by positivity)]; exact pow_le_one₀ hb0.le (by linarith [hq'.1])
          have h3 := chi_sub hq'.1 (hlt hq').le (bs_lt hξ1 hq'.1 (hlt hq') k).le h2
          have h4 := (lemma_10_4_a_pos hq'.1 (by
            change q ≤ s1
            have : (1 / 400 : ℝ) ≤ s1 := by nlinarith [s1_sq, s1_pos]
            linarith [hq'.2])).1
          rw [Qr_b0 hq'.1] at h4
          rw [h4] at h3
          have h5 : ‖(((1 - q ^ 2) / (3 + q ^ 2) : ℝ) : ℂ) - 1 / 3‖ ≤ q := by
            rw [show (((1 - q ^ 2) / (3 + q ^ 2) : ℝ) : ℂ) - 1 / 3 = (((1 - q ^ 2) / (3 + q ^ 2) - 1 / 3 : ℝ) : ℂ) by push_cast; ring, norm_real,
              Real.norm_eq_abs, show (1 - q ^ 2) / (3 + q ^ 2) - 1 / 3 = -(4 * q ^ 2 / (3 * (3 + q ^ 2))) by field_simp; ring, abs_neg,
              abs_of_nonneg (by positivity), div_le_iff₀ (by positivity)]
            nlinarith [hq'.1, hlt hq', sq_nonneg q, mul_pos hq'.1 (pow_pos hq'.1 2)]
          have h6 : ‖bs ξ q k - ((b0 q ^ 2 : ℝ) : ℂ)‖ / q ≤ 2 * k ^ 2 * q := by
            rw [div_le_iff₀ hq'.1]
            refine h1.trans ?_
            have := hq'.1
            nlinarith [mul_pos (show (0 : ℝ) < k by linarith) (pow_pos hq'.1 2)]
          have h7 := norm_add_le (chi q (bs ξ q k) - (((1 - q ^ 2) / (3 + q ^ 2) : ℝ) : ℂ)) ((((1 - q ^ 2) / (3 + q ^ 2) : ℝ) : ℂ) - 1 / 3)
          rw [sub_add_sub_cancel] at h7
          linarith
      · have : Tendsto (fun q : ℝ => (2 * (k : ℝ) ^ 2 + 1) * q) (𝓝 0) (𝓝 ((2 * (k : ℝ) ^ 2 + 1) * 0)) := (continuous_const.mul continuous_id).tendsto 0
        rw [mul_zero] at this
        exact this.mono_left nhdsWithin_le_nhds
    · have h1 : ContinuousOn (fun q : ℝ => chi q (bs ξ q k)) (Ioc 0 q₁) :=
        chi_contOn continuousOn_id (bs_cont hξ1 hq1' k) (fun q hq => hq.1) (fun q hq => (hlt hq).le) fun q hq => (bs_lt hξ1 hq.1 (hlt hq) k).le
      refine ((h1.congr hwq) q ⟨h0, hq.2⟩).mono_of_mem_nhdsWithin ?_
      filter_upwards [mem_nhdsWithin_of_mem_nhds (Ioi_mem_nhds h0), self_mem_nhdsWithin] with q h2 h3
      exact ⟨h2, h3.2⟩
  · have h1 := abs_re_le_norm ((if q ≤ 0 then (1 / 3 : ℂ) else chi q (bs ξ q k)) - 1 / 3)
    have h2 := (abs_le.1 (h1.trans (hw3 q hq))).1
    rw [sub_re, show (1 / 3 : ℂ) = ((1 / 3 : ℝ) : ℂ) by push_cast; ring, ofReal_re] at h2
    rw [show (1 / 3 : ℂ) = ((1 / 3 : ℝ) : ℂ) by push_cast; ring]; linarith
  · have h1 := norm_sub_norm_le (if q ≤ 0 then (1 / 3 : ℂ) else chi q (bs ξ q k)) (1 / 3)
    have h2 := hw3 q hq
    have h3 : ‖(1 / 3 : ℂ)‖ = 1 / 3 := by norm_num
    linarith
  · simp only [ite_eq_right (not_le.2 hq.1)]
    rw [chi_chi hq.1 (hlt hq).le (bs_lt hξ1 hq.1 (hlt hq) k).le]
    have := orbit_pos hBp hξ1 hq.1 (hlt hq) hnm k 0 hnm
    simp only [zero_add, ite_true] at this
    exact this.symm
  · simp only [le_refl, ite_true]
    have := root_start F
    rw [← neg_zero, cc_neg le_rfl] at this
    exact this
  · -- the cut
    obtain ⟨hu1, hux⟩ := hu q hq
    have h1 : u q = ξ⁻¹ := by rw [← chi_chi hq.1 (hlt hq).le hu1.le, he, chi_chi hq.1 (hlt hq).le hξi.le]
    obtain ⟨hr0, hr1⟩ := rs_mem hq.1 (hlt hq)
    have hunit : (rs q : ℂ) * ξ / ‖(rs q : ℂ) * ξ‖ = ξ := by
      have : (rs q : ℂ) ≠ 0 := by exact_mod_cast hr0.ne'
      rw [hn hq]; field_simp
    set b₁ : ℂ := ξ * Qr (rs q) ξ⁻¹ with hb₁
    have hb1 : ‖b₁‖ = 1 := by rw [hb₁, norm_mul, hξ1, one_mul, norm_Qr_one hr1 hr0.le hξi]
    have hfix : ξ * Qr (rs q) b₁ = b₁ := by
      have h2 : (1 : ℂ) - rs q * ξ⁻¹ ≠ 0 := fun h => by
        have h3 : ‖(rs q : ℂ) * ξ⁻¹‖ = 1 := by rw [← sub_eq_zero.1 h, norm_one]
        rw [norm_mul, hξi, mul_one, norm_real, Real.norm_of_nonneg hr0.le] at h3; linarith
      have h4 : (1 : ℂ) - rs q ^ 2 ≠ 0 := by
        have : (1 : ℝ) - rs q ^ 2 ≠ 0 := by nlinarith
        exact_mod_cast this
      have e1 : b₁ = (rs q - ξ⁻¹) / (1 - rs q * ξ⁻¹) := by rw [hb₁, Qr]; field_simp
      have e2 : (rs q : ℂ) - b₁ = ξ⁻¹ * (1 - rs q ^ 2) / (1 - rs q * ξ⁻¹) := by rw [e1, sub_div' h2]; congr 1; ring
      have e3 : 1 - rs q * b₁ = (1 - rs q ^ 2) / (1 - rs q * ξ⁻¹) := by
        rw [e1, eq_div_iff h2, sub_mul, mul_div_assoc', div_mul_cancel₀ _ h2]; ring
      have e4 : ((rs q : ℂ) - b₁) / (1 - rs q * b₁) = ξ⁻¹ := by
        rw [e2, e3, div_div_div_cancel_right₀ h2, mul_div_cancel_right₀ _ h4]
      rw [Qr, mul_div_assoc, e4]; field_simp
    have hr1' : (f (ψp (rs q * ξ)))^[nm] (Bp (rs q * ξ) 0 ξ⁻¹) = Bp (rs q * ξ) 0 b₁ := by
      have := ret hBp hnm (hμ0 hq) (hμ1 hq) hξi.le (by rw [hunit, hn hq]; exact hb1.le)
      rwa [hunit, hn hq] at this
    have hr2 : (f (ψp (rs q * ξ)))^[nm] (Bp (rs q * ξ) 0 b₁) = Bp (rs q * ξ) 0 b₁ := by
      have := ret hBp hnm (hμ0 hq) (hμ1 hq) hb1.le (by rw [hunit, hn hq, hfix]; exact hb1.le)
      rwa [hunit, hn hq, hfix] at this
    have hall : ∀ j : ℕ, (f (ψp (rs q * ξ)))^[(j + 1) * nm] (Bp (rs q * ξ) 0 ξ⁻¹) = Bp (rs q * ξ) 0 b₁ := fun j => by
      rw [add_mul, one_mul, Function.iterate_add_apply, hr1']
      have : Function.IsFixedPt (f (ψp (rs q * ξ)))^[nm] (Bp (rs q * ξ) 0 b₁) := hr2
      have h2 := this.iterate j
      rw [← Function.iterate_mul, mul_comm nm j] at h2
      exact h2
    obtain ⟨hp1, l, hl, hp2⟩ := F.per (-q) (hmem ⟨hq.1.le, hq.2⟩)
    rw [cc_neg hq.1.le, hux, h1] at hp1 hp2
    have hlk : 0 < l * k := by positivity
    have h3 := hall (l * k - 1)
    rw [Nat.sub_add_cancel hlk, mul_assoc, hp2] at h3
    have h4 := hall (k - 1)
    rw [Nat.sub_add_cancel (by omega : 1 ≤ k), ← h3] at h4
    exact hp1 h4
  · -- the marks
    have h1 := (marks_neg hBp hξ1 hq.1 (hlt hq) hnm (k := k)).2 b hb
    by_contra hcon
    refine h1 (fun hP => hcon ?_) hE
    obtain ⟨j, hj, rfl⟩ := hP
    refine ⟨bs_lt hξ1 hq.1 (hlt hq) j, ?_⟩
    rcases Nat.eq_zero_or_pos j with rfl | hj0
    · left; exact chi_b0 hq.1
    · right
      have := (h104 q hq).2.2.1 j hj0 hj
      exact ⟨this, this.trans (h104 q hq).2.2.2.2⟩
  · have h1 := F.bdry (-q) (hmem hq)
    rw [cc_neg hq.1] at h1
    exact ray_notMem_intK hY (interior_subset (h0K q hq)) h1 t (Es_intK (h0K q hq) _ hE)
  · intro v hv hI
    have := root_avoid F v hv hI
    rw [← neg_zero, cc_neg le_rfl] at this
    exact this
  · have ht : Tendsto (fun q : ℝ => -q) (𝓝[>] 0) (𝓝[≠] 0) := by
      refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
      · have := (continuous_neg (G := ℝ)).tendsto 0; rw [neg_zero] at this; exact this.mono_left nhdsWithin_le_nhds
      · filter_upwards [self_mem_nhdsWithin] with q hq
        exact (neg_neg_of_pos hq).ne
    rw [Metric.tendstoLocallyUniformlyOn_iff]
    intro ε hε v hv
    obtain ⟨t, h1, h2⟩ := Metric.tendstoLocallyUniformlyOn_iff.1 F.Φ_lim ε hε v hv
    refine ⟨t, h1, ?_⟩
    filter_upwards [ht.eventually h2, self_mem_nhdsWithin] with q h3 h4 y hy
    have h5 : (0 : ℝ) < q := h4
    have := h3 y hy
    rwa [Phs, Chs, ite_eq_left (neg_neg_of_pos h5), rs_neg, abs_neg, abs_of_pos h5] at this
end

end MLC.Centers
end

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

section
variable {Y : ℂ → ℂ → ℂ} {ψp ψ : ℂ → ℂ} {nm k : ℕ} {ξ : ℂ} {Bp B : ℂ → ℕ → ℂ → ℂ} {ϑ : ℝ} {x : ℝ → ℂ} {Φ₀ : ℂ → ℂ} {vs : ℝ} {ap a : ℂ → ℂ}

/-- the side `s > 0` -/
theorem Follow.pre_pos (F : Follow Y ψp ψ nm k ξ Bp B ϑ x Φ₀ vs) (hY : Ext Y) (h11 : ψ 1 = ψp ξ) (hB : Charts ψ (k * nm) a B) (hn0 : 0 < k * nm) :
    ∃ u : ℝ → ℂ, ∀ d, Pre Y (fun q => ψ (rs q)) (k * nm) ϑ d s1 1 (fun q => B (rs q) 0) Φ₀ (fun q => (((1 - q ^ 2) / (3 + q ^ 2) : ℝ) : ℂ))
      (fun _ => 1) u x := by
  have hq0 := s1_pos
  have hq1' := s1_lt
  have hlt : ∀ {q}, q ∈ Ioc 0 s1 → q < 1 := fun hq => hq.2.trans_lt hq1'
  have hn : ∀ {q}, q ∈ Ioc 0 s1 → ‖(rs q : ℂ)‖ = rs q := fun hq => by
    rw [norm_real, Real.norm_of_nonneg (rs_mem hq.1 (hlt hq)).1.le]
  have hμ0 : ∀ {q}, q ∈ Ioc 0 s1 → 0 < ‖(rs q : ℂ)‖ := fun hq => by rw [hn hq]; exact (rs_mem hq.1 (hlt hq)).1
  have hμ1 : ∀ {q}, q ∈ Ioc 0 s1 → ‖(rs q : ℂ)‖ < 1 := fun hq => by rw [hn hq]; exact (rs_mem hq.1 (hlt hq)).2
  have hmem : ∀ {q}, q ∈ Icc 0 s1 → q ∈ Icc (-1 : ℝ) 1 := fun hq => ⟨by linarith [hq.1], by linarith [hq.2]⟩
  have h0K : ∀ q ∈ Icc 0 s1, (0 : ℂ) ∈ intK (ψ (rs q)) := fun q hq => by
    rcases hq.1.eq_or_lt with rfl | h
    · have := root_intK F; rw [cc_pos h11 le_rfl] at this; exact this
    · exact zero_intK hB hn0 (hμ0 ⟨h, hq.2⟩) (hμ1 ⟨h, hq.2⟩) h (hlt ⟨h, hq.2⟩) (hn ⟨h, hq.2⟩)
  have hcoord : ∀ q, ∃ u : ℂ, q ∈ Ioc 0 s1 → ‖u‖ = 1 ∧ x q = B (rs q) 0 u := fun q => by
    by_cases hq : q ∈ Ioc 0 s1
    · have h1 := F.bdry q (hmem ⟨hq.1.le, hq.2⟩)
      rw [cc_pos h11 hq.1.le] at h1
      obtain ⟨u, h2⟩ := bdry_coord (hB.chart _ (hμ0 hq) (hμ1 hq) 0 hn0) (hB.img _ (hμ0 hq) (hμ1 hq) 0 hn0) h1
      exact ⟨u, fun _ => h2⟩
    · exact ⟨0, fun h => absurd h hq⟩
  choose u hu using hcoord
  have h104 := fun q (hq : q ∈ Ioc 0 s1) => lemma_10_4_a_pos hq.1 hq.2
  have hunit : ∀ {q}, q ∈ Ioc 0 s1 → (rs q : ℂ) / ‖(rs q : ℂ)‖ = 1 := fun hq => by
    rw [hn hq]; exact div_self (by exact_mod_cast (rs_mem hq.1 (hlt hq)).1.ne')
  have hb01 : ∀ {q}, q ∈ Ioc 0 s1 → ‖(b0 q : ℂ)‖ < 1 := fun hq => by
    have := b0_mem hq.1 (hlt hq)
    rw [norm_real, Real.norm_of_nonneg this.1.le]; linarith [hq.1]
  have hw : ∀ q ∈ Icc 0 s1, 1 / 5 ≤ (1 - q ^ 2) / (3 + q ^ 2) ∧ (1 - q ^ 2) / (3 + q ^ 2) ≤ 1 / 3 := fun q hq => by
    rcases hq.1.eq_or_lt with rfl | h
    · norm_num
    · exact (h104 q ⟨h, hq.2⟩).2
  refine ⟨u, fun d =>
    { q₁_pos := hq0
      q₁_lt := hq1'
      M_pos := one_pos
      chart := fun q hq => hB.chart _ (hμ0 hq) (hμ1 hq) 0 hn0
      Ψ_cont := ?_
      ray_cont := ?_
      u_norm := fun q hq => (hu q hq).1
      xu := fun q hq => (hu q hq).2
      w_cont := (continuous_ofReal.comp ((by fun_prop : Continuous fun q : ℝ => 1 - q ^ 2).div (by fun_prop) fun q => by positivity)).continuousOn
      w_re := fun q hq => by rw [ofReal_re]; linarith [(hw q hq).1]
      w_le := fun q hq => by rw [norm_real, Real.norm_of_nonneg (by linarith [(hw q hq).1])]; linarith [(hw q hq).2]
      start := fun q hq => ?_
      start0 := ?_
      e_cont := continuousOn_const
      e_norm := fun q hq => norm_one
      e_M := fun q hq => by rw [sub_self, norm_zero, one_mul]; exact hq.1.le
      e_le := fun q hq => by rw [sub_self, norm_zero]; norm_num
      e_ne := fun q hq he => ?_
      marks := fun q hq b hb hE => ?_
      ray_avoid := fun q hq t _ hE => ?_
      avoid0 := ?_
      Φ₀_cont := F.Φ_diff.continuousOn
      lim := ?_ }⟩
  · refine ContinuousOn.comp (g := fun p : ℂ × ℂ => B p.1 0 p.2) (f := fun p : ℝ × ℂ => ((rs p.1 : ℂ), p.2)) hB.cont ?_ fun p hp =>
      ⟨⟨hμ0 hp.1, hμ1 hp.1⟩, hp.2⟩
    exact (((continuous_ofReal.comp continuous_rs).comp continuous_fst).prodMk continuous_snd).continuousOn
  · have h1 := (F.cont d).mono (show Icc 0 s1 ×ˢ Icc (0 : ℝ) 1 ⊆ Icc (-1) 1 ×ˢ Icc 0 1 from fun p hp => ⟨hmem hp.1, hp.2⟩)
    refine h1.congr fun p hp => ?_
    simp only
    rw [cc_pos h11 (show 0 ≤ p.1 from hp.1.1)]
  · -- the point `z_n`
    rw [← (h104 q hq).1]
    have h1 : ‖Qr (rs q) (b0 q)‖ < 1 := norm_Qr_lt (rs_mem hq.1 (hlt hq)).1.le (rs_mem hq.1 (hlt hq)).2 (hb01 hq)
    rw [chi_chi hq.1 (hlt hq).le h1.le]
    have h2 := ret hB hn0 (hμ0 hq) (hμ1 hq) (hb01 hq).le (by rw [hunit hq, hn hq, one_mul]; exact h1.le)
    rw [hunit hq, hn hq, one_mul, hB.crit _ q hq.1 (hlt hq) (hn hq)] at h2
    exact h2.symm
  · have := root_start F
    rw [cc_pos h11 le_rfl] at this
    convert this using 2
    norm_num
  · -- the cut
    obtain ⟨hu1, hux⟩ := hu q hq
    have h1 : u q = -1 := by
      have h2 : (q : ℂ) ≠ 0 := by exact_mod_cast hq.1.ne'
      rw [← chi_chi hq.1 (hlt hq).le hu1.le, he, chi]; field_simp; ring
    have h2 : Qr (rs q) (-1) = -1 := by
      have : (1 : ℂ) + rs q ≠ 0 := by
        have := (rs_mem hq.1 (hlt hq)).1
        exact_mod_cast (show (1 : ℝ) + rs q ≠ 0 by positivity)
      rw [Qr, show (1 : ℂ) - rs q * -1 = 1 + rs q by ring, div_eq_iff this]; ring
    have h3 := ret hB hn0 (hμ0 hq) (hμ1 hq) (b := -1) (by simp) (by rw [hunit hq, hn hq, h2]; simp)
    rw [hunit hq, hn hq, h2, one_mul] at h3
    have h4 := (F.per q (hmem ⟨hq.1.le, hq.2⟩)).1
    rw [cc_pos h11 hq.1.le, hux, h1] at h4
    exact h4 h3
  · -- the marks
    have h1 := (marks_neg (ξ := 1) hB norm_one hq.1 (hlt hq) hn0 (k := 1)).2 b hb
    rw [mul_one, one_mul] at h1
    by_contra hcon
    refine h1 (fun hP => hcon ?_) hE
    obtain ⟨j, hj, rfl⟩ := hP
    obtain rfl : j = 0 := by omega
    exact ⟨bs_lt norm_one hq.1 (hlt hq) 0, Or.inl (chi_b0 hq.1)⟩
  · have h1 := F.bdry q (hmem hq)
    rw [cc_pos h11 hq.1] at h1
    exact ray_notMem_intK hY (interior_subset (h0K q hq)) h1 t (Es_intK (h0K q hq) _ hE)
  · intro v hv hI
    have := root_avoid F v hv hI
    rw [cc_pos h11 le_rfl] at this
    exact this
  · have ht : Tendsto (fun q : ℝ => q) (𝓝[>] 0) (𝓝[≠] 0) := by
      refine tendsto_nhdsWithin_iff.2 ⟨tendsto_id.mono_left nhdsWithin_le_nhds, ?_⟩
      filter_upwards [self_mem_nhdsWithin] with q hq
      exact (show (0 : ℝ) < q from hq).ne'
    rw [Metric.tendstoLocallyUniformlyOn_iff]
    intro ε hε v hv
    obtain ⟨t, h1, h2⟩ := Metric.tendstoLocallyUniformlyOn_iff.1 F.Φ_lim ε hε v hv
    refine ⟨t, h1, ?_⟩
    filter_upwards [ht.eventually h2, self_mem_nhdsWithin] with q h3 h4 y hy
    have h5 : (0 : ℝ) < q := h4
    have := h3 y hy
    rwa [Phs, Chs, ite_eq_right (not_lt.2 h5.le), abs_of_pos h5] at this

/-- **Lemma 10.4(b)**: the two sides, with the same path at the root -/
theorem Follow.sides (F : Follow Y ψp ψ nm k ξ Bp B ϑ x Φ₀ vs) {cm cp : ℝ → ℂ} {n : ℕ} {ϑ' d q₁ q₂ M M' : ℝ} {w w' e e' u u' : ℝ → ℂ}
    (P : Pre Y cm n ϑ' d q₁ M (fun q => Bp (rs q * ξ) 0) Φ₀ w e u (fun q => x (-q))) (P' : Pre Y cp n ϑ' d q₂ M' (fun q => B (rs q) 0) Φ₀ w' e' u' x) :
    ∃ (δ δ' : ℝ) (ϖ ϖ' : ℝ → ℝ → ℂ), ϖ 0 = ϖ' 0 ∧
      Side Y cm n ϑ' d q₁ δ (fun q => Bp (rs q * ξ) 0) (Phq (fun q => Bp (rs q * ξ) 0) Φ₀) (fun q => log (w q)) (thq e u) ϖ u (fun q => x (-q)) ∧
      Side Y cp n ϑ' d q₂ δ' (fun q => B (rs q) 0) (Phq (fun q => B (rs q) 0) Φ₀) (fun q => log (w' q)) (thq e' u') ϖ' u' x := by
  obtain ⟨ε, hε, h1⟩ := P.side vs
  obtain ⟨ε', hε', h1'⟩ := P'.side vs
  obtain ⟨δ, ϖ, hδ, g1, g2, -, g4, g5⟩ := F.paths (min ε ε') (lt_min hε hε')
  have hm : ∀ q ∈ Ico 0 δ, q ∈ Ioo (-δ) δ := fun q hq => ⟨by linarith [hq.1], hq.2⟩
  have hm' : ∀ q ∈ Ico 0 δ, -q ∈ Ioo (-δ) δ := fun q hq => ⟨by linarith [hq.2], by linarith [hq.1]⟩
  have T : Tail (fun q => Bp (rs q * ξ) 0) Φ₀ (fun q => x (-q)) vs ε δ (fun q => ϖ (-q)) := by
    refine ⟨?_, fun q hq t ht => ((g2 _ (hm' q hq)).1 t ht).trans_le (min_le_left _ _), fun q hq => (g2 _ (hm' q hq)).2.1,
      fun q hq => (g2 _ (hm' q hq)).2.2, fun q hq => ?_, ?_⟩
    · exact g1.comp (f := fun p : ℝ × ℝ => (-p.1, p.2)) (by fun_prop) fun p hp => ⟨hm' _ hp.1, hp.2⟩
    · have := g4 (-q) (hm' q ⟨hq.1.le, hq.2⟩) (neg_neg_of_pos hq.1).ne
      rwa [Phs, Chs, ite_eq_left (neg_neg_of_pos hq.1), rs_neg, abs_neg, abs_of_pos hq.1] at this
    · have h3 := g5.comp (f := fun p : ℝ × ℝ => (-p.1, p.2)) (s := Ico 0 δ ×ˢ Icc 0 1) (by fun_prop) fun p hp => ⟨hm' _ hp.1, hp.2⟩
      refine h3.congr fun p hp => ?_
      simp only [Function.comp]
      by_cases h4 : p.2 < 1
      · rw [ite_eq_left h4, ite_eq_left h4]
        have h6 : 0 ≤ p.1 := hp.1.1
        rcases h6.eq_or_lt with h5 | h5
        · rw [← h5, neg_zero, ite_eq_left rfl, Phq, ite_eq_left le_rfl]
        · rw [ite_eq_right (neg_neg_of_pos h5).ne, Phq, ite_eq_right (not_le.2 h5), Phs, Chs, ite_eq_left (neg_neg_of_pos h5), rs_neg, abs_neg,
            abs_of_pos h5]
      · rw [ite_eq_right h4, ite_eq_right h4]
  have T' : Tail (fun q => B (rs q) 0) Φ₀ x vs ε' δ ϖ := by
    refine ⟨g1.mono fun p hp => ⟨hm _ hp.1, hp.2⟩, fun q hq t ht => ((g2 _ (hm q hq)).1 t ht).trans_le (min_le_right _ _),
      fun q hq => (g2 _ (hm q hq)).2.1, fun q hq => (g2 _ (hm q hq)).2.2, fun q hq => ?_, ?_⟩
    · have := g4 q (hm q ⟨hq.1.le, hq.2⟩) hq.1.ne'
      rwa [Phs, Chs, ite_eq_right (not_lt.2 hq.1.le), abs_of_pos hq.1] at this
    · have h3 := g5.mono (show Ico 0 δ ×ˢ Icc (0 : ℝ) 1 ⊆ Ioo (-δ) δ ×ˢ Icc 0 1 from fun p hp => ⟨hm _ hp.1, hp.2⟩)
      refine h3.congr fun p hp => ?_
      simp only
      by_cases h4 : p.2 < 1
      · rw [ite_eq_left h4, ite_eq_left h4]
        have h6 : 0 ≤ p.1 := hp.1.1
        rcases h6.eq_or_lt with h5 | h5
        · rw [← h5, ite_eq_left rfl, Phq, ite_eq_left le_rfl]
        · rw [ite_eq_right h5.ne', Phq, ite_eq_right (not_le.2 h5), Phs, Chs, ite_eq_right (not_lt.2 h5.le), abs_of_pos h5]
      · rw [ite_eq_right h4, ite_eq_right h4]
  obtain ⟨δ₁, S⟩ := h1 δ _ hδ T
  obtain ⟨δ₂, S'⟩ := h1' δ _ hδ T'
  exact ⟨δ₁, δ₂, _, _, by simp only [neg_zero], S, S'⟩
end

end MLC.Centers
end

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

lemma b0_s1 : 1 / 4 ≤ b0 s1 ∧ b0 s1 ≤ 1 / 3 := by
  have h1 := s1_pos
  have h2 := s1_sq
  have h3 : 1 / 2 ≤ s1 := by nlinarith
  have h4 : s1 ≤ 3 / 5 := by nlinarith
  unfold b0
  constructor
  · rw [div_le_div_iff₀ (by norm_num) (by linarith)]; linarith
  · rw [div_le_div_iff₀ (by linarith) (by norm_num)]; linarith

/-- `log χ(z_n)` at `s₁` -/
lemma log_fifth : Complex.log (((1 - s1 ^ 2) / (3 + s1 ^ 2) : ℝ) : ℂ) = ((-Real.log 5 : ℝ) : ℂ) := by
  rw [← ofReal_log (by rw [s1_sq]; norm_num), s1_sq, ← Real.log_inv]; norm_num

lemma exists_q {ρ : ℝ} (h0 : 0 < ρ) (h1 : ρ < 1) : ∃ q : ℝ, 0 < q ∧ q < 1 ∧ ρ = rs q := by
  have h2 : 0 < (1 - ρ) / (1 + ρ) := div_pos (by linarith) (by linarith)
  refine ⟨qr ρ, Real.sqrt_pos.2 h2, ?_, (rs_qr h0 h1.le).symm⟩
  rw [qr, Real.sqrt_lt' one_pos, one_pow, div_lt_one (by linarith)]; linarith

/-- **To the center of `H`** (Section 10.5): from the path `Γ_{s₁}` to the path of the pair at the center. -/
theorem stage_E (hQ : QSmall) (hM : MotionExt) (hD : QcDisk) : ∃ C : ℝ, 1 ≤ C ∧ ∀ (Y : ℂ → ℂ → ℂ), Ext Y → ∀ (κ : ℝ) (ψ : ℂ → ℂ) (n : ℕ), 0 < κ →
    Comp κ ψ n → (∀ μ : ℂ, ‖μ‖ < 1 → Gr (ψ μ) 0 = 0) → (∀ μ : ℂ, ‖μ‖ < 1 → InjOn (fun i : ℕ => (f (ψ μ))^[i] 0) (Iio n)) → ∀ a B, Charts ψ n a B →
    ∀ B₁, Coord (ψ 0) n B₁ → ∀ (ϑ d θ : ℝ) (u u₁ : ℂ), ‖u‖ = 1 → ‖u₁‖ = 1 → Lands Y (ψ (rs s1)) ϑ (B (rs s1) 0 u) → Lands Y (ψ 0) ϑ (B₁ 0 u₁) →
    exp (θ * Complex.I) = chi s1 u → |θ| ≤ 10 → ∀ ℓ : ℝ, 0 ≤ ℓ →
      Cls (Es (ψ (rs s1)) n)ᶜ (ed (Es (ψ (rs s1)) n))
        (gf Y (ψ (rs s1)) ϑ d (B (rs s1) 0) s1 (Complex.log (((1 - s1 ^ 2) / (3 + s1 ^ 2) : ℝ) : ℂ)) θ u) ℓ →
      Cls (Es (ψ 0) n)ᶜ (ed (Es (ψ 0) n)) (bf Y (ψ 0) ϑ d (B₁ 0) u₁) (C * (1 + ℓ)) := by
  obtain ⟨C, hC, h106⟩ := lemma_10_6 hQ hM hD
  refine ⟨C * 4000000, by linarith, ?_⟩
  intro Y hY κ ψ n hκ hcomp hG hinj a B hB B₁ hB₁ ϑ d θ u u₁ hu hu₁ hl hl₁ hθ hθ' ℓ hℓ hS
  have hn : 0 < n := hcomp.n_pos
  have : NeZero n := ⟨hn.ne'⟩
  have h0 := s1_pos
  have h1 := s1_lt
  have hs2 : 1 / 2 ≤ s1 := by nlinarith [s1_sq]
  obtain ⟨hr0, hr1⟩ := rs_mem h0 h1
  have hnr : ‖(rs s1 : ℂ)‖ = rs s1 := by rw [norm_real, Real.norm_of_nonneg hr0.le]
  have hμ0 : 0 < ‖(rs s1 : ℂ)‖ := by rw [hnr]; exact hr0
  have hμ1 : ‖(rs s1 : ℂ)‖ < 1 := by rw [hnr]; exact hr1
  have hψd : DifferentiableOn ℂ ψ (ball 0 1) := fun μ hμ =>
    (hcomp.analytic (by rw [mem_ball_zero_iff] at hμ; linarith)).differentiableAt.differentiableWithinAt
  have hcr : B₁ 0 0 = 0 := hB₁.zero 0 hn
  -- the critical point lies in the interior of the filled Julia set
  have hK0 : ∀ μ : ℂ, ‖μ‖ < 1 → (0 : ℂ) ∈ intK (ψ μ) := fun μ hμ => by
    rcases eq_or_ne μ 0 with rfl | hne
    · have h2 : B₁ 0 0 ∈ basin (ψ 0) 0 := by rw [← hB₁.img 0 hn]; exact mem_image_of_mem _ (mem_ball_self one_pos)
      rw [hcr] at h2
      exact connectedComponentIn_subset _ _ h2
    · obtain ⟨q, hq0, hq1, hq⟩ := exists_q (norm_pos_iff.2 hne) hμ
      exact zero_intK hB hn (norm_pos_iff.2 hne) hμ hq0 hq1 hq
  set c := ψ (rs s1) with hc
  have hcK := hK0 _ hμ1
  have hΨ := hB.chart _ hμ0 hμ1 0 hn
  have himg := hB.img _ hμ0 hμ1 0 hn
  have hcrit : B (rs s1) 0 (b0 s1) = 0 := hB.crit _ s1 h0 h1 hnr
  obtain ⟨hb1, hb2⟩ := b0_s1
  have hbn : ‖(b0 s1 : ℂ)‖ = b0 s1 := by rw [norm_real, Real.norm_of_nonneg (by linarith)]
  have hmarks : ∀ b ∈ closedBall (0 : ℂ) 1, b ∉ ({(b0 s1 : ℂ)} : Set ℂ) → B (rs s1) 0 b ∉ Es c n := fun b hb hbP => by
    have h2 := (marks_neg (ξ := 1) hB norm_one h0 h1 hn (k := 1)).2 b hb
    rw [mul_one, one_mul] at h2
    refine h2 ?_
    rintro ⟨j, hj, rfl⟩
    obtain rfl : j = 0 := by omega
    exact hbP rfl
  have hEn : (Es c n).Nonempty := ⟨_, ⟨0, hn⟩, rfl⟩
  have hfr : B (rs s1) 0 u ∉ intK c := fun h => by
    have := mem_ball_of_intK hΨ himg (mem_closedBall_zero_iff.2 hu.le) h
    rw [mem_ball_zero_iff, hu] at this; exact lt_irrefl _ this
  have hG1 := hG _ hμ1
  have hrE : ∀ t, rpath hY hG1 hl d t ∉ Es c n := fun t he => by
    have h2 := Es_intK hcK n he
    rcases eq_or_ne t 0 with rfl | ht
    · rw [Path.source] at h2; exact hfr h2
    · have ht' : 0 < t := lt_of_le_of_ne unitInterval.nonneg' ht.symm
      have h3 : Gr c (rpath hY hG1 hl d t) = 0 := interior_subset h2
      have h4 := Real.log_pos (one_lt_wd ϑ (d + (1 / (t : ℝ) - 1)))
      rw [rpath_ray hY hG1 hl d t ht', wt, hY.gr _ _ (one_lt_wd _ _) (by rw [hG1]; exact h4)] at h3
      linarith
  -- the two initial parts
  rw [log_fifth] at hS
  set L₀ : ℂ := ((-Real.log 5 : ℝ) : ℂ) with hL₀
  have hl5 : 0 < Real.log 5 := Real.log_pos (by norm_num)
  have hl5' : Real.log 5 ≤ 2 := by
    rw [Real.log_le_iff_le_exp (by norm_num), show (2 : ℝ) = 1 + 1 by norm_num, Real.exp_add]
    nlinarith [Real.exp_one_gt_d9]
  have hLre : L₀.re ≤ 0 := by rw [hL₀, ofReal_re]; linarith
  have hLe : exp L₀ = ((1 / 5 : ℝ) : ℂ) := by rw [hL₀, ← ofReal_exp, Real.exp_neg, Real.exp_log (by norm_num), one_div]
  have hLn : ‖exp L₀‖ = 1 / 5 := by rw [hLe, norm_real, Real.norm_of_nonneg (by norm_num)]
  have hw : exp L₀ = chi s1 (chi s1 (exp L₀)) := (chi_chi h0 h1.le (by rw [hLn]; norm_num)).symm
  have hbq : chi s1 (exp L₀) = ((b0 s1 ^ 2 : ℝ) : ℂ) := by
    have h2 := (lemma_10_4_a_pos h0 le_rfl).1
    rw [Qr_b0 h0, s1_sq] at h2
    rw [hLe, show (1 / 5 : ℝ) = (1 - 1 / 3) / (3 + 1 / 3) by norm_num, ← h2]
    refine chi_chi h0 h1.le ?_
    rw [norm_real, Real.norm_of_nonneg (by positivity)]; exact pow_le_one₀ (by linarith) (by linarith)
  have hbqn : ‖chi s1 (exp L₀)‖ ≤ 1 / 9 := by
    rw [hbq, norm_real, Real.norm_of_nonneg (by positivity)]
    calc b0 s1 ^ 2 ≤ (1 / 3) ^ 2 := by gcongr
      _ = _ := by norm_num
  have hpi := Real.pi_lt_four
  have hpi0 := Real.pi_pos
  have hΛ : (2 * ‖π * Complex.I - L₀‖ + 2 * |θ - π|) / s1 ≤ 80 := by
    have h2 := abs_le.1 hθ'
    have h3 : |θ - π| ≤ 14 := by rw [abs_le]; constructor <;> linarith
    have h4 : ‖π * Complex.I - L₀‖ ≤ 6 := by
      refine (norm_sub_le _ _).trans ?_
      rw [norm_mul, norm_I, mul_one, norm_real, Real.norm_of_nonneg hpi0.le, hL₀, norm_real, norm_neg, Real.norm_of_nonneg hl5.le]; linarith
    rw [div_le_iff₀ h0]; linarith
  have hκn : ∀ t : I, ‖kap s1 L₀ θ t‖ ≤ 1 := fun t => kap_norm h0 h1.le hLre t.2.1
  let κ₁ : Path (rd (1 / 2) u 0) u := ⟨⟨fun t => rd (1 / 2) u t, by unfold rd; fun_prop⟩, by simp, by simp [rd]⟩
  have hκ₁ : ∀ t : I, ‖κ₁ t‖ = 1 / 2 + (t : ℝ) / 2 := fun t => by
    change ‖rd (1 / 2) u t‖ = _
    have := t.2.1
    rw [rd, norm_mul, hu, mul_one, norm_real, Real.norm_of_nonneg (by linarith)]; ring
  have key := swap hΨ hEn (P := {(b0 s1 : ℂ)}) hmarks κ₁ (kapP h0 h1.le hLre (by linarith : ‖chi s1 (exp L₀)‖ ≤ 1) hu.le hw hθ) (η := 1 / 10) (Λ := 80)
    (by norm_num) (by norm_num) (by norm_num) (fun t => mem_closedBall_zero_iff.2 (by rw [hκ₁]; linarith [t.2.2]))
    (fun t => mem_closedBall_zero_iff.2 (hκn t))
    (by
      rintro t _ rfl
      have h2 := norm_sub_norm_le (κ₁ t) (b0 s1 : ℂ)
      rw [hκ₁, hbn] at h2; linarith [t.2.1])
    (by
      rintro t _ rfl
      change 1 / 10 ≤ ‖kap s1 L₀ θ t - _‖
      have := kap_far_zero h0 h1 hLre (δ := 1 / 5) hLn.ge (θ := θ) t.2.1
      linarith)
    (by
      have := hκ₁ 0; rw [κ₁.source] at this; rw [this]; norm_num)
    (by linarith)
    (fun s t => by
      change ‖rd (1 / 2) u s - rd (1 / 2) u t‖ ≤ _
      rw [rd, rd, ← sub_mul, norm_mul, hu, mul_one, ← ofReal_sub, norm_real, Real.norm_eq_abs,
        show 1 / 2 + (1 - 1 / 2) * (s : ℝ) - (1 / 2 + (1 - 1 / 2) * t) = 1 / 2 * ((s : ℝ) - t) by ring, abs_mul, abs_of_pos (by norm_num)]
      have := abs_nonneg ((s : ℝ) - t); linarith)
    (fun s t => (kap_sub h0 h1.le hLre s.2.1 t.2.1).trans (by gcongr))
    (R := rpath hY hG1 hl d) hrE hℓ (by
      refine (cls_iff (g := gf Y c ϑ d (B (rs s1) 0) s1 L₀ θ u) _ fun t => ?_).1 hS
      rw [Path.trans_apply, gf]; split_ifs <;> rfl)
  have key2 : Cls (Es c n)ᶜ (ed (Es c n)) (bf Y c ϑ d (B (rs s1) 0) u) (4000000 - 1 + ℓ) := by
    refine (cls_iff _ fun t => ?_).2 (key.mono (by norm_num))
    rw [Path.trans_apply, bf]; split_ifs <;> rfl
  -- the half-disk step
  have hEs : ∀ μ, pts (fun (i : Fin n) μ => (f (ψ μ))^[i] 0) μ = Es (ψ μ) n := fun μ => rfl
  have L2 : Lay Y (ψ (rs s1)) (pts (fun (i : Fin n) μ => (f (ψ μ))^[i] 0) (rs s1)) (wt ϑ d) (B (rs s1) 0) (b0 s1) u (ray Y c ϑ d) (rpath hY hG1 hl d) := by
    refine ⟨hΨ, himg, by rw [hbn]; exact hb2, by rw [hcrit]; exact ⟨0, rfl⟩, finite_range _, Es_intK hcK n, fun e he heb => ?_, hu,
      fun t ht => rpath_ray hY _ _ d t ht⟩
    rw [← himg] at heb
    obtain ⟨b, hb, rfl⟩ := heb
    by_contra hne
    exact hmarks b (ball_subset_closedBall hb) (fun h => hne (by rw [mem_singleton_iff.1 h])) he
  have hG0 := hG 0 (by simp)
  have L1 : Lay Y (ψ 0) (pts (fun (i : Fin n) μ => (f (ψ μ))^[i] 0) 0) (wt ϑ d) (B₁ 0) 0 u₁ (ray Y (ψ 0) ϑ d) (rpath hY hG0 hl₁ d) := by
    refine ⟨hB₁.chart 0 hn, hB₁.img 0 hn, by norm_num, by rw [hcr]; exact ⟨0, rfl⟩, finite_range _, Es_intK (hK0 0 (by simp)) n, ?_, hu₁,
      fun t ht => rpath_ray hY _ _ d t ht⟩
    rintro _ ⟨i, rfl⟩ h
    by_cases hi : (i : ℕ) = 0
    · simp only [hi, Function.iterate_zero, id, hcr]
    · exfalso
      refine disjoint_left.1 (hB₁.disj i i.2 0 hn hi) ?_ (by rw [hB₁.img 0 hn]; exact h)
      exact ⟨0, mem_ball_self one_pos, hB₁.zero i i.2⟩
  have h7 := h106 Y hY ψ hψd (fun μ hμ => hG μ (mem_ball_zero_iff.1 hμ)) 0 (rs s1) (by simp) (by rw [sub_zero, hnr, rs_s1]; simp) (Fin n)
    (fun (i : Fin n) μ => (f (ψ μ))^[i] 0)
    (fun i μ hμ => (iter_diff (a := fun _ => 0) (hψd.differentiableAt (isOpen_ball.mem_nhds (by simpa using hμ))) (differentiableAt_const _)
      i).differentiableWithinAt)
    (fun μ hμ i j hij => Fin.ext (hinj μ (by simpa using hμ) i.2 j.2 hij))
    (fun μ hμ i => iter_intK (hK0 μ (by simpa using hμ)) i) (wt ϑ d) (fun t _ => one_lt_wd _ _) (B₁ 0) (B (rs s1) 0) 0 u₁ _ (b0 s1) u _ _ _
    L1 L2 0 hcr.symm hcrit.symm (4000000 - 1 + ℓ) (by linarith)
  have h8 := (L1.S_iff hY hG0 hl₁ _).1 (h7.2 ((L2.S_iff hY hG1 hl _).2 key2))
  rw [hEs] at h8
  refine (cls_iff (g := bf Y (ψ 0) ϑ d (B₁ 0) u₁) (((hB₁.chart 0 hn).rad (q := 1 / 2) (by norm_num) (by norm_num) hu₁).trans (rpath hY hG0 hl₁ d))
    fun t => ?_).2 (((cls_iff _ fun t => ?_).1 h8).mono ?_)
  · rw [Path.trans_apply, bf]; split_ifs <;> rfl
  · rw [Path.trans_apply, bf]; split_ifs <;> rfl
  · nlinarith [mul_nonneg (show 0 ≤ C by linarith) hℓ]

end MLC.Centers
end
