/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Centers.Return

@[expose] public section

/-! # Centers, Inverse

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

/-! ## The inverse branch near `v_*` and the paths `ϖ_s` (proof of Lemma 10.3) -/

/-- near `v` the maps `P_s` are close to one linear map -/
lemma Nice.linear {P : ℝ → ℂ → ℂ} {v M : ℂ} (hP : Nice P v) (hM : HasDerivAt (P 0) M v) {η : ℝ} (hη : 0 < η) : ∃ r > 0, ∃ δ > 0,
    ContinuousOn (fun q : ℝ × ℂ => P q.1 q.2) (Ioo (-δ) δ ×ˢ ball v r) ∧
    ∀ s ∈ Ioo (-δ) δ, ∀ w ∈ ball v r, ∀ w' ∈ ball v r, ‖P s w - P s w' - M * (w - w')‖ ≤ η * ‖w - w'‖ := by
  obtain ⟨ρ, hρ, δ, hδ, h1, h2⟩ := hP
  have h00 : (0 : ℝ) ∈ Ioo (-δ) δ := ⟨by linarith, hδ⟩
  have hd0 := h2 0 h00
  have h3 : ContinuousAt (deriv (P 0)) v := ((hd0.deriv isOpen_ball) v (mem_ball_self hρ)).continuousWithinAt.continuousAt (isOpen_ball.mem_nhds (mem_ball_self hρ))
  obtain ⟨r₁, hr₁, h4⟩ := Metric.continuousAt_iff.1 h3 (η / 2) (by positivity)
  rw [hM.deriv] at h4
  -- uniform closeness on a compact disk
  have h5 : ∀ᶠ s in 𝓝 (0 : ℝ), ∀ w ∈ closedBall v (3 * ρ / 4), dist (P s w) (P 0 w) < η * ρ / 8 := by
    refine (isCompact_closedBall _ _).eventually_forall_of_forall_eventually (P := fun s w => dist (P s w) (P 0 w) < η * ρ / 8) fun w hw => ?_
    have hw' : w ∈ ball v ρ := closedBall_subset_ball (by linarith) hw
    have h6 := (h1 (0, w) ⟨h00, hw'⟩).continuousAt ((isOpen_Ioo.prod isOpen_ball).mem_nhds ⟨h00, hw'⟩)
    have h7 : ContinuousAt (fun q : ℝ × ℂ => P 0 q.2) (0, w) :=
      ContinuousAt.comp (g := P 0) (f := Prod.snd) (hd0.continuousOn.continuousAt (isOpen_ball.mem_nhds hw')) continuousAt_snd
    exact (h6.dist h7).eventually (gt_mem_nhds (by simp only [dist_self]; positivity))
  obtain ⟨δ₁, hδ₁, h6⟩ := Metric.eventually_nhds_iff.1 h5
  refine ⟨min r₁ (ρ / 2), by positivity, min δ δ₁, by positivity, h1.mono (prod_mono (Ioo_subset_Ioo (neg_le_neg (min_le_left _ _)) (min_le_left _ _))
    (ball_subset_ball ((min_le_right _ _).trans (by linarith)))), fun s hs w hw w' hw' => ?_⟩
  have hsδ : s ∈ Ioo (-δ) δ := ⟨by linarith [hs.1, min_le_left δ δ₁], hs.2.trans_le (min_le_left _ _)⟩
  have hs1 : dist s 0 < δ₁ := by
    rw [Real.dist_eq, sub_zero, abs_lt]; exact ⟨by linarith [hs.1, min_le_right δ δ₁], hs.2.trans_le (min_le_right _ _)⟩
  have hsub : ball v (min r₁ (ρ / 2)) ⊆ ball v ρ := ball_subset_ball ((min_le_right _ _).trans (by linarith))
  have h7 : ∀ z ∈ ball v (min r₁ (ρ / 2)), ‖deriv (P s) z - M‖ ≤ η := fun z hz => by
    have hz2 : dist z v < ρ / 2 := (mem_ball.1 hz).trans_le (min_le_right _ _)
    have hcb : closedBall z (ρ / 4) ⊆ closedBall v (3 * ρ / 4) := closedBall_subset_closedBall' (by linarith)
    have hcb' : closedBall z (ρ / 4) ⊆ ball v ρ := hcb.trans (closedBall_subset_ball (by linarith))
    have hds := (h2 s hsδ).sub hd0
    have h8 : ‖deriv (P s - P 0) z‖ ≤ η * ρ / 8 / (ρ / 4) :=
      Complex.norm_deriv_le_of_forall_mem_sphere_norm_le (by positivity)
        ((hds.mono hcb').diffContOnCl_ball subset_rfl) fun w hw => by
          have := h6 hs1 w (hcb (sphere_subset_closedBall hw)); rw [dist_eq_norm] at this; exact this.le
    have e1 : deriv (P s - P 0) z = deriv (P s) z - deriv (P 0) z :=
      deriv_sub ((h2 s hsδ).differentiableAt (isOpen_ball.mem_nhds (hsub hz))) (hd0.differentiableAt (isOpen_ball.mem_nhds (hsub hz)))
    have e2 : η * ρ / 8 / (ρ / 4) = η / 2 := by field_simp; ring
    rw [e1, e2] at h8
    have h9 := h4 (show dist z v < r₁ from (mem_ball.1 hz).trans_le (min_le_left _ _))
    rw [dist_eq_norm] at h9
    have := norm_add_le (deriv (P s) z - deriv (P 0) z) (deriv (P 0) z - M)
    rw [sub_add_sub_cancel] at this; linarith
  have h8 : ∀ z ∈ ball v (min r₁ (ρ / 2)), HasDerivWithinAt (fun z => P s z - M * z) (deriv (P s) z - M) (ball v (min r₁ (ρ / 2))) z := fun z hz => by
    have h9 := ((h2 s hsδ).differentiableAt (isOpen_ball.mem_nhds (hsub hz))).hasDerivAt
    have h10 : HasDerivAt (fun z => M * z) M z := by simpa using (hasDerivAt_id z).const_mul M
    exact (h9.sub h10).hasDerivWithinAt
  have h9 := (convex_ball v (min r₁ (ρ / 2))).norm_image_sub_le_of_norm_hasDerivWithin_le h8 h7 hw' hw
  convert h9 using 2; ring

/-- the data of the inverse branch: `h_s : D → D`, `D` the closed disk of radius `r` about `v` -/
structure Inv (P : ℝ → ℂ → ℂ) (h : ℝ → ℂ → ℂ) (v : ℂ) (M r δ : ℝ) : Prop where
  r_pos : 0 < r
  δ_pos : 0 < δ
  M_gt : 1 < M
  P_cont : ContinuousOn (fun q : ℝ × ℂ => P q.1 q.2) (Ioo (-δ) δ ×ˢ closedBall v r)
  lin : ∀ s ∈ Ioo (-δ) δ, ∀ w ∈ closedBall v r, ∀ w' ∈ closedBall v r, ‖P s w - P s w' - M * (w - w')‖ ≤ (M - 1) / 2 * ‖w - w'‖
  maps : ∀ s ∈ Ioo (-δ) δ, MapsTo (h s) (closedBall v r) (closedBall v r)
  inv : ∀ s ∈ Ioo (-δ) δ, ∀ u ∈ closedBall v r, P s (h s u) = u

lemma exists_Inv {P : ℝ → ℂ → ℂ} {v : ℂ} {M : ℝ} (hP : Nice P v) (hM : HasDerivAt (P 0) (M : ℂ) v) (hM1 : 1 < M) (hfix : P 0 v = v) {ε : ℝ} (hε : 0 < ε) :
    ∃ h r δ, r ≤ ε ∧ δ ≤ ε ∧ Inv P h v M r δ := by
  have hη : 0 < (M - 1) / 2 := by linarith
  have hM0 : 0 < M := by linarith
  have hMc : (M : ℂ) ≠ 0 := by exact_mod_cast hM0.ne'
  have hMn : ‖(M : ℂ)‖ = M := by rw [norm_real, Real.norm_of_nonneg hM0.le]
  obtain ⟨r₁, hr₁, δ₁, hδ₁, h1, h2⟩ := hP.linear hM hη
  set r := min (r₁ / 2) ε with hr
  have hr0 : 0 < r := by positivity
  have hrr : closedBall v r ⊆ ball v r₁ := closedBall_subset_ball ((min_le_left _ _).trans_lt (by linarith))
  have h00 : ((0 : ℝ), v) ∈ Ioo (-δ₁) δ₁ ×ˢ ball v r₁ := ⟨⟨by linarith, hδ₁⟩, mem_ball_self hr₁⟩
  have h3 : ContinuousAt (fun s : ℝ => P s v) 0 := by
    have := (h1 _ h00).continuousAt ((isOpen_Ioo.prod isOpen_ball).mem_nhds h00)
    exact ContinuousAt.comp (g := fun q : ℝ × ℂ => P q.1 q.2) (f := fun s : ℝ => (s, v)) this (by fun_prop)
  obtain ⟨δ₂, hδ₂, h4⟩ := Metric.continuousAt_iff.1 h3 ((M - 1) / 2 * r) (by positivity)
  have hv : v ∈ closedBall v r := mem_closedBall_self hr0.le
  set δ := min δ₁ (min δ₂ ε) with hδ
  have hδd : 0 < δ := by positivity
  have hs1 : ∀ s ∈ Ioo (-δ) δ, s ∈ Ioo (-δ₁) δ₁ := fun s hs => ⟨by linarith [hs.1, min_le_left δ₁ (min δ₂ ε)], hs.2.trans_le (min_le_left _ _)⟩
  have hs2 : ∀ s ∈ Ioo (-δ) δ, ‖P s v - v‖ < (M - 1) / 2 * r := fun s hs => by
    have h5 : δ ≤ δ₂ := (min_le_right _ _).trans (min_le_left _ _)
    have := h4 (show dist s 0 < δ₂ by rw [Real.dist_eq, sub_zero, abs_lt]; exact ⟨by linarith [hs.1], by linarith [hs.2]⟩)
    rwa [hfix, dist_eq_norm] at this
  -- solve `P_s(w) = u` by contraction
  have hex : ∀ s u, ∃ w, s ∈ Ioo (-δ) δ → u ∈ closedBall v r → w ∈ closedBall v r ∧ P s w = u := fun s u => by
    by_cases hs : s ∈ Ioo (-δ) δ; swap; · exact ⟨0, fun h => absurd h hs⟩
    by_cases hu : u ∈ closedBall v r; swap; · exact ⟨0, fun _ h => absurd h hu⟩
    let N : ℂ → ℂ := fun w => w - (P s w - u) / M
    have hN : ∀ w ∈ closedBall v r, ∀ w' ∈ closedBall v r, ‖N w - N w'‖ ≤ (M - 1) / 2 / M * ‖w - w'‖ := fun w hw w' hw' => by
      have h5 := h2 s (hs1 s hs) w (hrr hw) w' (hrr hw')
      have e : N w - N w' = -((P s w - P s w' - M * (w - w')) / M) := by simp only [N]; field_simp; ring
      rw [e, norm_neg, norm_div, hMn, div_le_iff₀ hM0]
      calc _ ≤ _ := h5
        _ = _ := by field_simp
    have hNv : ‖N v - v‖ ≤ (M + 1) / 2 / M * r := by
      rw [show N v - v = -(((P s v - v) - (u - v)) / M) by simp only [N]; ring, norm_neg, norm_div, hMn, div_le_iff₀ hM0]
      have h5 := norm_sub_le (P s v - v) (u - v)
      have h6 := hs2 s hs
      have h7 := mem_closedBall_iff_norm.1 hu
      calc _ ≤ (M - 1) / 2 * r + r := by linarith
        _ = _ := by field_simp; ring
    have hmaps : MapsTo N (closedBall v r) (closedBall v r) := fun w hw => by
      have h5 := hN w hw v hv
      have h6 := norm_add_le (N w - N v) (N v - v)
      rw [sub_add_sub_cancel] at h6
      have h7 := mem_closedBall_iff_norm.1 hw
      rw [mem_closedBall_iff_norm]
      have h8 : (M - 1) / 2 / M * ‖w - v‖ ≤ (M - 1) / 2 / M * r := by gcongr
      calc _ ≤ (M - 1) / 2 / M * r + (M + 1) / 2 / M * r := by linarith
        _ = r := by field_simp; ring
    have hK : (M - 1) / 2 / M < 1 := by rw [div_lt_one hM0]; linarith
    have hcon : ContractingWith ((M - 1) / 2 / M).toNNReal (hmaps.restrict N _ _) :=
      ⟨by rw [← NNReal.coe_lt_coe, Real.coe_toNNReal _ (by positivity)]; exact hK, LipschitzWith.of_dist_le_mul fun w w' => by
        rw [Subtype.dist_eq, Subtype.dist_eq, dist_eq_norm, dist_eq_norm, Real.coe_toNNReal _ (by positivity)]; exact hN w w.2 w' w'.2⟩
    obtain ⟨w, hw, hwf, -⟩ := hcon.exists_fixedPoint' isClosed_closedBall.isComplete hmaps hv (edist_ne_top _ _)
    refine ⟨w, fun _ _ => ⟨hw, ?_⟩⟩
    have h5 : w - (P s w - u) / M = w := hwf
    have h6 : (P s w - u) / M = 0 := by linear_combination -h5
    exact sub_eq_zero.1 ((div_eq_zero_iff.1 h6).resolve_right hMc)
  choose h hh using hex
  exact ⟨h, r, δ, min_le_right _ _, (min_le_right _ _).trans (min_le_right _ _), hr0, hδd, hM1,
    h1.mono (prod_mono (fun s hs => hs1 s hs) hrr), fun s hs w hw w' hw' => h2 s (hs1 s hs) w (hrr hw) w' (hrr hw'), fun s hs u hu => (hh s u hs hu).1,
    fun s hs u hu => (hh s u hs hu).2⟩

namespace Inv
variable {P h : ℝ → ℂ → ℂ} {v : ℂ} {M r δ : ℝ}

lemma expand (W : Inv P h v M r δ) {s : ℝ} (hs : s ∈ Ioo (-δ) δ) {w w' : ℂ} (hw : w ∈ closedBall v r) (hw' : w' ∈ closedBall v r) :
    (M + 1) / 2 * ‖w - w'‖ ≤ ‖P s w - P s w'‖ := by
  have h1 := W.lin s hs w hw w' hw'
  have h2 := norm_sub_norm_le ((M : ℂ) * (w - w')) (M * (w - w') - (P s w - P s w'))
  rw [sub_sub_cancel, norm_mul, norm_real, Real.norm_of_nonneg (by linarith [W.M_gt]), norm_sub_rev ((M : ℂ) * (w - w'))] at h2
  linarith

/-- the inverse branch contracts by this factor -/
lemma lam_lt (W : Inv P h v M r δ) : 0 < 2 / (M + 1) ∧ 2 / (M + 1) < 1 := by
  have := W.M_gt; exact ⟨by positivity, by rw [div_lt_one (by linarith)]; linarith⟩

lemma contr (W : Inv P h v M r δ) {s : ℝ} (hs : s ∈ Ioo (-δ) δ) {u u' : ℂ} (hu : u ∈ closedBall v r) (hu' : u' ∈ closedBall v r) :
    ‖h s u - h s u'‖ ≤ 2 / (M + 1) * ‖u - u'‖ := by
  have h1 := W.expand hs (W.maps s hs hu) (W.maps s hs hu')
  rw [W.inv s hs u hu, W.inv s hs u' hu'] at h1
  have := W.M_gt
  rw [div_mul_eq_mul_div, le_div_iff₀ (by linarith)]; linarith

lemma cont (W : Inv P h v M r δ) : ContinuousOn (fun q : ℝ × ℂ => h q.1 q.2) (Ioo (-δ) δ ×ˢ closedBall v r) := by
  rintro ⟨s₀, u₀⟩ ⟨hs₀, hu₀⟩
  have hM := W.M_gt
  have hw₀ := W.maps s₀ hs₀ hu₀
  have h1 : Tendsto (fun q : ℝ × ℂ => ‖q.2 - u₀‖ + ‖P q.1 (h s₀ u₀) - P s₀ (h s₀ u₀)‖) (𝓝[Ioo (-δ) δ ×ˢ closedBall v r] (s₀, u₀)) (𝓝 0) := by
    have h2 : ContinuousWithinAt (fun q : ℝ × ℂ => P q.1 (h s₀ u₀)) (Ioo (-δ) δ ×ˢ closedBall v r) (s₀, u₀) :=
      ContinuousWithinAt.comp (g := fun q : ℝ × ℂ => P q.1 q.2) (f := fun q : ℝ × ℂ => (q.1, h s₀ u₀)) (W.P_cont _ ⟨hs₀, hw₀⟩) (by fun_prop)
        fun q hq => ⟨hq.1, hw₀⟩
    have h3 : ContinuousWithinAt (fun q : ℝ × ℂ => ‖q.2 - u₀‖ + ‖P q.1 (h s₀ u₀) - P s₀ (h s₀ u₀)‖) (Ioo (-δ) δ ×ˢ closedBall v r) (s₀, u₀) :=
      (continuousWithinAt_snd.sub continuousWithinAt_const).norm.add (h2.sub continuousWithinAt_const).norm
    have := h3.tendsto; simpa using this
  rw [ContinuousWithinAt, tendsto_iff_norm_sub_tendsto_zero]
  refine squeeze_zero' (Eventually.of_forall fun q => norm_nonneg _) ?_ h1
  filter_upwards [self_mem_nhdsWithin] with q hq
  have h4 := W.expand hq.1 (W.maps _ hq.1 hq.2) hw₀
  rw [W.inv _ hq.1 _ hq.2] at h4
  have h5 : q.2 - P q.1 (h s₀ u₀) = (q.2 - u₀) - (P q.1 (h s₀ u₀) - P s₀ (h s₀ u₀)) := by rw [W.inv s₀ hs₀ u₀ hu₀]; ring
  rw [h5] at h4
  have h6 := norm_sub_le (q.2 - u₀) (P q.1 (h s₀ u₀) - P s₀ (h s₀ u₀))
  have h7 := norm_nonneg (h q.1 q.2 - h s₀ u₀)
  nlinarith

/-- comparison with the real part, for maps that are real on the line -/
lemma re_mem (hv : v.im = 0) {w : ℂ} (hw : w ∈ closedBall v r) : ((w.re : ℝ) : ℂ) ∈ closedBall v r := by
  rw [mem_closedBall_iff_norm] at hw ⊢
  have e : ((w.re : ℝ) : ℂ) - v = (((w - v).re : ℝ) : ℂ) := by apply Complex.ext <;> simp [hv]
  rw [e, norm_real]; exact (abs_re_le_norm _).trans hw

lemma im_eq (W : Inv P h v M r δ) (hv : v.im = 0) (hreal : ∀ s ∈ Ioo (-δ) δ, ∀ x : ℂ, x.im = 0 → (P s x).im = 0) {s : ℝ} (hs : s ∈ Ioo (-δ) δ) {w : ℂ}
    (hw : w ∈ closedBall v r) : |(P s w).im - M * w.im| ≤ (M - 1) / 2 * |w.im| := by
  have h1 := W.lin s hs w hw _ (re_mem hv hw)
  have h2 : w - ((w.re : ℝ) : ℂ) = (w.im : ℂ) * Complex.I := by apply Complex.ext <;> simp
  have h3 := (abs_im_le_norm _).trans h1
  rw [h2, norm_mul, norm_I, mul_one, norm_real, Real.norm_eq_abs] at h3
  convert h3 using 2
  simp [hreal s hs _ (ofReal_im w.re)]

lemma im_pos (W : Inv P h v M r δ) (hv : v.im = 0) (hreal : ∀ s ∈ Ioo (-δ) δ, ∀ x : ℂ, x.im = 0 → (P s x).im = 0) {s : ℝ} (hs : s ∈ Ioo (-δ) δ) {u : ℂ}
    (hu : u ∈ closedBall v r) (h0 : 0 < u.im) : 0 < (h s u).im := by
  have h1 := W.im_eq hv hreal hs (W.maps s hs hu)
  rw [W.inv s hs u hu] at h1
  by_contra! h2
  have hM := W.M_gt
  rw [abs_of_nonpos h2, abs_le] at h1
  nlinarith [h1.2]

lemma exists_fix (W : Inv P h v M r δ) {s : ℝ} (hs : s ∈ Ioo (-δ) δ) : ∃ z ∈ closedBall v r, h s z = z := by
  have hcon : ContractingWith (2 / (M + 1)).toNNReal ((W.maps s hs).restrict (h s) _ _) :=
    ⟨by rw [← NNReal.coe_lt_coe, Real.coe_toNNReal _ W.lam_lt.1.le]; exact W.lam_lt.2, LipschitzWith.of_dist_le_mul fun w w' => by
      rw [Subtype.dist_eq, Subtype.dist_eq, dist_eq_norm, dist_eq_norm, Real.coe_toNNReal _ W.lam_lt.1.le]; exact W.contr hs w.2 w'.2⟩
  obtain ⟨w, hw, hwf, -⟩ := hcon.exists_fixedPoint' isClosed_closedBall.isComplete (W.maps s hs) (mem_closedBall_self W.r_pos.le) (edist_ne_top _ _)
  exact ⟨w, hw, hwf⟩

lemma fix_unique (W : Inv P h v M r δ) {s : ℝ} (hs : s ∈ Ioo (-δ) δ) {w w' : ℂ} (hw : w ∈ closedBall v r) (hw' : w' ∈ closedBall v r) (h1 : P s w = w)
    (h2 : P s w' = w') : w = w' := by
  have h3 := W.expand hs hw hw'
  rw [h1, h2] at h3
  by_contra h4
  have := norm_pos_iff.2 (sub_ne_zero.2 h4); have := W.M_gt
  nlinarith

lemma iter_mem (W : Inv P h v M r δ) {s : ℝ} (hs : s ∈ Ioo (-δ) δ) {u : ℂ} (hu : u ∈ closedBall v r) (j : ℕ) : (h s)^[j] u ∈ closedBall v r := by
  induction j with
  | zero => exact hu
  | succ j ih => rw [Function.iterate_succ_apply']; exact W.maps s hs ih

lemma iter_im (W : Inv P h v M r δ) (hv : v.im = 0) (hreal : ∀ s ∈ Ioo (-δ) δ, ∀ x : ℂ, x.im = 0 → (P s x).im = 0) {s : ℝ} (hs : s ∈ Ioo (-δ) δ) {u : ℂ}
    (hu : u ∈ closedBall v r) (h0 : 0 < u.im) (j : ℕ) : 0 < ((h s)^[j] u).im := by
  induction j with
  | zero => exact h0
  | succ j ih => rw [Function.iterate_succ_apply']; exact W.im_pos hv hreal hs (W.iter_mem hs hu j) ih

lemma iter_contr (W : Inv P h v M r δ) {s : ℝ} (hs : s ∈ Ioo (-δ) δ) {u z : ℂ} (hu : u ∈ closedBall v r) (hz : z ∈ closedBall v r) (hf : h s z = z) (j : ℕ) :
    ‖(h s)^[j] u - z‖ ≤ (2 / (M + 1)) ^ j * (2 * r) := by
  induction j with
  | zero =>
    rw [pow_zero, one_mul, Function.iterate_zero, id]
    have h1 := norm_sub_le (u - v) (z - v)
    rw [sub_sub_sub_cancel_right] at h1
    linarith [mem_closedBall_iff_norm.1 hu, mem_closedBall_iff_norm.1 hz]
  | succ j ih =>
    rw [Function.iterate_succ_apply']
    have h1 := W.contr hs (W.iter_mem hs hu j) hz
    rw [hf] at h1
    calc _ ≤ 2 / (M + 1) * ((2 / (M + 1)) ^ j * (2 * r)) := h1.trans (mul_le_mul_of_nonneg_left ih W.lam_lt.1.le)
      _ = _ := by ring

lemma iter_cont (W : Inv P h v M r δ) (j : ℕ) : ContinuousOn (fun q : ℝ × ℂ => (h q.1)^[j] q.2) (Ioo (-δ) δ ×ˢ closedBall v r) := by
  induction j with
  | zero => exact continuousOn_snd
  | succ j ih =>
    simp only [Function.iterate_succ_apply']
    exact ContinuousOn.comp (g := fun q : ℝ × ℂ => h q.1 q.2) (f := fun q : ℝ × ℂ => (q.1, (h q.1)^[j] q.2)) W.cont (continuousOn_fst.prodMk ih)
      fun q hq => ⟨hq.1, W.iter_mem hq.1 hq.2 j⟩

/-- the start of the path: the segment from `v + iη`, `η = r/2`, to its image -/
noncomputable def seg (h : ℝ → ℂ → ℂ) (v : ℂ) (r s t : ℝ) : ℂ := (1 - t) • (v + (r / 2 : ℝ) * Complex.I) + t • h s (v + (r / 2 : ℝ) * Complex.I)

/-- the path `ϖ_s`: "we … concatenate the successive images under this branch" -/
noncomputable def pw (h : ℝ → ℂ → ℂ) (v : ℂ) (r s τ : ℝ) : ℂ := (h s)^[⌊τ⌋₊] (seg h v r s (τ - ⌊τ⌋₊))

lemma start_mem (W : Inv P h v M r δ) : v + (r / 2 : ℝ) * Complex.I ∈ closedBall v r := by
  have := W.r_pos
  rw [mem_closedBall_iff_norm, add_sub_cancel_left, norm_mul, norm_I, mul_one, norm_real, Real.norm_of_nonneg (by linarith)]; linarith

lemma seg_mem (W : Inv P h v M r δ) {s : ℝ} (hs : s ∈ Ioo (-δ) δ) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : seg h v r s t ∈ closedBall v r :=
  (convex_closedBall v r) W.start_mem (W.maps s hs W.start_mem) (by linarith [ht.2]) ht.1 (by ring)

lemma seg_im (W : Inv P h v M r δ) (hv : v.im = 0) (hreal : ∀ s ∈ Ioo (-δ) δ, ∀ x : ℂ, x.im = 0 → (P s x).im = 0) {s : ℝ} (hs : s ∈ Ioo (-δ) δ) {t : ℝ}
    (ht : t ∈ Icc (0 : ℝ) 1) : 0 < (seg h v r s t).im := by
  have hr := W.r_pos
  have h1 : 0 < (v + (r / 2 : ℝ) * Complex.I).im := by simp [hv, hr]
  have h2 := W.im_pos hv hreal hs W.start_mem h1
  have h3 : 1 - t + t = 1 := by ring
  have h1' : v + (r / 2 : ℝ) * Complex.I ∈ {c : ℂ | 0 < c.im} := h1
  have h2' : h s (v + (r / 2 : ℝ) * Complex.I) ∈ {c : ℂ | 0 < c.im} := h2
  exact (convex_halfSpace_im_gt 0) h1' h2' (sub_nonneg.2 ht.2) ht.1 h3

/-- on each interval between integers the path is an iterate of the segment -/
lemma pw_eq (j : ℕ) {s τ : ℝ} (hτ : τ ∈ Icc (j : ℝ) (j + 1)) : pw h v r s τ = (h s)^[j] (seg h v r s (τ - j)) := by
  rcases hτ.2.eq_or_lt with h1 | h1
  · have h2 : ⌊τ⌋₊ = j + 1 := by rw [h1]; exact_mod_cast Nat.floor_natCast (j + 1)
    rw [pw, h2, h1, Function.iterate_succ_apply]
    congr 1
    simp [seg]
  · have h2 : ⌊τ⌋₊ = j := by rw [Nat.floor_eq_iff ((Nat.cast_nonneg j).trans hτ.1)]; exact ⟨hτ.1, h1⟩
    rw [pw, h2]

lemma floor_mem {τ : ℝ} (hτ : 0 ≤ τ) : τ ∈ Icc ((⌊τ⌋₊ : ℕ) : ℝ) (⌊τ⌋₊ + 1) := ⟨Nat.floor_le hτ, (Nat.lt_floor_add_one τ).le⟩

lemma sub_mem' {j : ℕ} {τ : ℝ} (hτ : τ ∈ Icc (j : ℝ) (j + 1)) : τ - j ∈ Icc (0 : ℝ) 1 := ⟨by linarith [hτ.1], by linarith [hτ.2]⟩

lemma pw_mem (W : Inv P h v M r δ) {s : ℝ} (hs : s ∈ Ioo (-δ) δ) {τ : ℝ} (hτ : 0 ≤ τ) : pw h v r s τ ∈ closedBall v r := by
  rw [pw_eq _ (floor_mem hτ)]; exact W.iter_mem hs (W.seg_mem hs (sub_mem' (floor_mem hτ))) _

lemma pw_im (W : Inv P h v M r δ) (hv : v.im = 0) (hreal : ∀ s ∈ Ioo (-δ) δ, ∀ x : ℂ, x.im = 0 → (P s x).im = 0) {s : ℝ} (hs : s ∈ Ioo (-δ) δ) {τ : ℝ}
    (hτ : 0 ≤ τ) : 0 < (pw h v r s τ).im := by
  rw [pw_eq _ (floor_mem hτ)]
  exact W.iter_im hv hreal hs (W.seg_mem hs (sub_mem' (floor_mem hτ))) (W.seg_im hv hreal hs (sub_mem' (floor_mem hτ))) _

lemma pw_step (W : Inv P h v M r δ) {s : ℝ} (hs : s ∈ Ioo (-δ) δ) {τ : ℝ} (hτ : 0 ≤ τ) : P s (pw h v r s (τ + 1)) = pw h v r s τ := by
  have h1 := floor_mem hτ
  have h2 : τ + 1 ∈ Icc (((⌊τ⌋₊ + 1 : ℕ)) : ℝ) ((⌊τ⌋₊ + 1 : ℕ) + 1) := by push_cast; exact ⟨by linarith [h1.1], by linarith [h1.2]⟩
  rw [pw_eq _ h1, pw_eq _ h2, Function.iterate_succ_apply', show τ + 1 - ((⌊τ⌋₊ + 1 : ℕ) : ℝ) = τ - ⌊τ⌋₊ by push_cast; ring]
  exact W.inv s hs _ (W.iter_mem hs (W.seg_mem hs (sub_mem' h1)) _)

lemma pw_lim (W : Inv P h v M r δ) {ε : ℝ} (hε : 0 < ε) : ∃ T : ℝ, 0 ≤ T ∧ ∀ s ∈ Ioo (-δ) δ, ∀ z ∈ closedBall v r, h s z = z → ∀ τ, T ≤ τ →
    ‖pw h v r s τ - z‖ < ε := by
  have h1 : Tendsto (fun j : ℕ => (2 / (M + 1)) ^ j * (2 * r)) atTop (𝓝 0) := by
    have := (tendsto_pow_atTop_nhds_zero_of_lt_one W.lam_lt.1.le W.lam_lt.2).mul_const (2 * r); rwa [zero_mul] at this
  obtain ⟨J, hJ⟩ := eventually_atTop.1 (h1.eventually (gt_mem_nhds hε))
  refine ⟨J, Nat.cast_nonneg J, fun s hs z hz hf τ hτ => ?_⟩
  have hτ0 : 0 ≤ τ := (Nat.cast_nonneg J).trans hτ
  rw [pw_eq _ (floor_mem hτ0)]
  exact (W.iter_contr hs (W.seg_mem hs (sub_mem' (floor_mem hτ0))) hz hf _).trans_lt (hJ _ (Nat.le_floor hτ))

lemma pw_cont (W : Inv P h v M r δ) : ContinuousOn (fun q : ℝ × ℝ => pw h v r q.1 q.2) (Ioo (-δ) δ ×ˢ Ici 0) := by
  have h1 : ContinuousOn (fun q : ℝ × ℝ => seg h v r q.1 q.2) (Ioo (-δ) δ ×ˢ univ) := by
    have h2 : ContinuousOn (fun q : ℝ × ℝ => h q.1 (v + (r / 2 : ℝ) * Complex.I)) (Ioo (-δ) δ ×ˢ univ) :=
      ContinuousOn.comp (g := fun q : ℝ × ℂ => h q.1 q.2) (f := fun q : ℝ × ℝ => (q.1, v + (r / 2 : ℝ) * Complex.I)) W.cont (by fun_prop)
        fun q hq => ⟨hq.1, W.start_mem⟩
    unfold seg
    exact ((continuous_const.sub continuous_snd).smul continuous_const).continuousOn.add (continuousOn_snd.smul h2)
  have h2 : ∀ j : ℕ, ContinuousOn (fun q : ℝ × ℝ => pw h v r q.1 q.2) (Ioo (-δ) δ ×ˢ Icc (j : ℝ) (j + 1)) := fun j => by
    have h3 : ContinuousOn (fun q : ℝ × ℝ => (h q.1)^[j] (seg h v r q.1 (q.2 - j))) (Ioo (-δ) δ ×ˢ Icc (j : ℝ) (j + 1)) := by
      refine ContinuousOn.comp (g := fun q : ℝ × ℂ => (h q.1)^[j] q.2) (f := fun q : ℝ × ℝ => (q.1, seg h v r q.1 (q.2 - j))) (W.iter_cont j) ?_
        fun q hq => ⟨hq.1, W.seg_mem hq.1 (sub_mem' hq.2)⟩
      refine continuousOn_fst.prodMk ?_
      exact ContinuousOn.comp (g := fun q : ℝ × ℝ => seg h v r q.1 q.2) (f := fun q : ℝ × ℝ => (q.1, q.2 - j)) h1 (by fun_prop) fun q hq => ⟨hq.1, mem_univ _⟩
    exact h3.congr fun q hq => pw_eq j hq.2
  -- finite unions of closed strips
  have h3 : ∀ j : ℕ, ContinuousOn (fun q : ℝ × ℝ => pw h v r q.1 q.2) (Ioo (-δ) δ ×ˢ Icc 0 (j + 1 : ℝ)) := fun j => by
    induction j with
    | zero => simpa using h2 0
    | succ j ih =>
      have e : Ioo (-δ) δ ×ˢ Icc 0 (((j + 1 : ℕ) : ℝ) + 1) = Ioo (-δ) δ ×ˢ Icc 0 (j + 1 : ℝ) ∪ Ioo (-δ) δ ×ˢ Icc ((j + 1 : ℕ) : ℝ) ((j + 1 : ℕ) + 1) := by
        rw [← prod_union]; congr 1; push_cast
        exact (Icc_union_Icc_eq_Icc (by positivity) (by linarith)).symm
      rw [e]
      intro q hq
      have hcl : ∀ (a b : ℝ) (q : ℝ × ℝ), q ∉ Ioo (-δ) δ ×ˢ Icc a b → q.1 ∈ Ioo (-δ) δ → ContinuousWithinAt (fun q : ℝ × ℝ => pw h v r q.1 q.2) (Ioo (-δ) δ ×ˢ Icc a b) q :=
        fun a b q h4 h5 => continuousWithinAt_of_notMem_closure fun h6 => h4 ⟨h5, by
          rw [closure_prod_eq, isClosed_Icc.closure_eq] at h6; exact h6.2⟩
      have hq1 : q.1 ∈ Ioo (-δ) δ := by rcases hq with h | h <;> exact h.1
      refine ContinuousWithinAt.union ?_ ?_
      · by_cases h4 : q ∈ Ioo (-δ) δ ×ˢ Icc 0 (j + 1 : ℝ)
        · exact ih q h4
        · exact hcl _ _ q h4 hq1
      · by_cases h4 : q ∈ Ioo (-δ) δ ×ˢ Icc ((j + 1 : ℕ) : ℝ) ((j + 1 : ℕ) + 1)
        · exact h2 (j + 1) q h4
        · exact hcl _ _ q h4 hq1
  intro q hq
  have hq2 : (0 : ℝ) ≤ q.2 := hq.2
  have h4 := (floor_mem hq2).2
  have h5 : q.2 < (⌊q.2⌋₊ : ℝ) + 1 := Nat.lt_floor_add_one _
  refine (h3 ⌊q.2⌋₊ q ⟨hq.1, hq2, h4⟩).mono_of_mem_nhdsWithin ?_
  have h6 : ∀ᶠ p : ℝ × ℝ in 𝓝 q, p.2 < (⌊q.2⌋₊ : ℝ) + 1 := continuousAt_snd.eventually (gt_mem_nhds h5)
  filter_upwards [mem_nhdsWithin_of_mem_nhds h6, self_mem_nhdsWithin] with p h7 h8
  exact ⟨h8.1, h8.2, le_of_lt h7⟩

end Inv
end MLC.Centers
end

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

/-! ## The conjugacy `f^n ∘ Φ_s = Φ_s ∘ g_s` -/

section
variable {ψp ψ ap a : ℂ → ℂ} {nm k : ℕ} {ξ : ℂ} {Bp B : ℂ → ℕ → ℂ → ℂ}

lemma Phs_pos {s : ℝ} (h0 : 0 < s) {v : ℂ} (hv : 0 ≤ v.im) : Phs Bp B ξ s v = B (rs s) 0 (bt s v) := by
  rw [Phs, Chs, ite_eq_right (not_lt.2 h0.le), abs_of_pos h0, chi_cay h0.le hv]

lemma Phs_neg {q : ℝ} (h0 : 0 < q) {v : ℂ} (hv : 0 ≤ v.im) : Phs Bp B ξ (-q) v = Bp (rs q * ξ) 0 (bt q v) := by
  rw [Phs, Chs, ite_eq_left (neg_neg_of_pos h0), abs_neg, abs_of_pos h0, chi_cay h0.le hv, rs_neg]

lemma bt_le {q : ℝ} (hq : 0 < q) {v : ℂ} (hv : 0 ≤ v.im) : ‖bt q v‖ ≤ 1 := by
  rcases hv.eq_or_lt with h | h
  · exact (bt_real hq h.symm).le
  · exact (bt_lt hq h).le

lemma gg_im (v : ℂ) : (gg v).im = v.im * (1 + 1 / ‖v‖ ^ 2) := by
  rcases eq_or_ne v 0 with rfl | hv
  · simp [gg]
  · have h1 : normSq v ≠ 0 := normSq_pos.2 hv |>.ne'
    rw [gg, one_div, sub_im, inv_im, ← normSq_eq_norm_sq]; field_simp; ring

lemma ofReal_inv_im (z : ℂ) (s : ℝ) : (z / (1 + (s : ℂ) ^ 2)).im = z.im / (1 + s ^ 2) := by
  rw [show (1 + (s : ℂ) ^ 2) = ((1 + s ^ 2 : ℝ) : ℂ) by push_cast; rfl, div_ofReal_im]

lemma rs_unit {s : ℝ} (h0 : 0 < s) (h1 : s < 1) : ((rs s : ℝ) : ℂ) / ‖((rs s : ℝ) : ℂ)‖ = 1 ∧ ‖((rs s : ℝ) : ℂ)‖ = rs s := by
  have h := rs_mem h0 h1
  have e : ‖((rs s : ℝ) : ℂ)‖ = rs s := by rw [norm_real, Real.norm_of_nonneg h.1.le]
  exact ⟨by rw [e, div_self (by exact_mod_cast h.1.ne')], e⟩

/-- the return for `s > 0` in the disk coordinate -/
lemma ret_pos (hB : Charts ψ (k * nm) a B) (hn : 0 < k * nm) {s : ℝ} (h0 : 0 < s) (h1 : s < 1) {b : ℂ} (hb : ‖b‖ ≤ 1) :
    (f (ψ (rs s)))^[k * nm] (B (rs s) 0 b) = B (rs s) 0 (Qr (rs s) b) := by
  have h := rs_mem h0 h1
  obtain ⟨e1, e2⟩ := rs_unit h0 h1
  have h2 := ret hB hn (μ := (rs s : ℂ)) (by rw [e2]; exact h.1) (by rw [e2]; exact h.2) hb (by
    rw [e1, e2, one_mul]; exact (norm_Qr_le h.1.le h.2.le hb).trans hb)
  rwa [e1, e2, one_mul] at h2

lemma conj_pos (hB : Charts ψ (k * nm) a B) (hn : 0 < k * nm) {s : ℝ} (h0 : 0 < s) (h1 : s < 1) {v : ℂ} (hv : 0 ≤ v.im) (hv0 : v ≠ 0) :
    (f (cc ψp ψ ξ s))^[k * nm] (Phs Bp B ξ s v) = Phs Bp B ξ s (Gs ξ k s v) ∧ 0 ≤ (Gs ξ k s v).im ∧ (0 < v.im → 0 < (Gs ξ k s v).im) := by
  have h2 : Gs ξ k s v = gg v / (1 + (s : ℂ) ^ 2) := by rw [Gs, ite_eq_right (not_lt.2 h0.le)]
  have h3 : (gg v / (1 + (s : ℂ) ^ 2)).im = v.im * (1 + 1 / ‖v‖ ^ 2) / (1 + s ^ 2) := by rw [ofReal_inv_im, gg_im]
  have h4 : 0 ≤ (Gs ξ k s v).im := by rw [h2, h3]; positivity
  refine ⟨?_, h4, fun h => by rw [h2, h3]; positivity⟩
  have h5 : v + Complex.I * s ≠ 0 := fun h => by
    have := congrArg im h; simp at this; linarith
  rw [Phs_pos h0 hv, Phs_pos h0 h4, cc, ite_eq_right (not_le.2 h0), ret_pos hB hn h0 h1 (bt_le h0 hv), Qr_bt h0 hv0 (den_ne h0.le hv) h5, h2]

lemma conj_neg (hB : Charts ψp nm ap Bp) (hn : 0 < nm) (hξ : ‖ξ‖ = 1) {q : ℝ} (h0 : 0 < q) (h1 : q < 1) {v : ℂ} (hv : 0 < v.im) :
    (f (cc ψp ψ ξ (-q)))^[k * nm] (Phs Bp B ξ (-q) v) = Phs Bp B ξ (-q) (Gs ξ k (-q) v) ∧ 0 < (Gs ξ k (-q) v).im := by
  have h := rs_mem h0 h1
  have e2 : ‖(rs q * ξ : ℂ)‖ = rs q := by rw [norm_mul, hξ, mul_one, norm_real, Real.norm_of_nonneg h.1.le]
  have e1 : (rs q * ξ : ℂ) / ((‖(rs q * ξ : ℂ)‖ : ℝ) : ℂ) = ξ := by rw [e2, mul_div_cancel_left₀]; exact_mod_cast h.1.ne'
  have key : ∀ j : ℕ, ‖(Rx ξ q)^[j] (bt q v)‖ < 1 ∧ (f (ψp (rs q * ξ)))^[j * nm] (Bp (rs q * ξ) 0 (bt q v)) = Bp (rs q * ξ) 0 ((Rx ξ q)^[j] (bt q v)) := fun j => by
    induction j with
    | zero => exact ⟨bt_lt h0 hv, by simp⟩
    | succ j ih =>
      have h3 : ‖Rx ξ q ((Rx ξ q)^[j] (bt q v))‖ < 1 := by rw [Rx, norm_mul, hξ, one_mul]; exact norm_Qr_lt h.1.le h.2 ih.1
      have h2 := ret hB hn (μ := (rs q * ξ : ℂ)) (by rw [e2]; exact h.1) (by rw [e2]; exact h.2) ih.1.le (by rw [e1, e2]; exact h3.le)
      rw [e1, e2] at h2
      refine ⟨by rw [Function.iterate_succ_apply']; exact h3, ?_⟩
      rw [Nat.succ_mul, Nat.add_comm, Function.iterate_add_apply, ih.2, h2, Function.iterate_succ_apply', Rx]
  obtain ⟨h4, h5⟩ := key k
  have h6 : 1 + (Rx ξ q)^[k] (bt q v) ≠ 0 := fun h => by
    rw [← norm_neg, ← eq_neg_of_add_eq_zero_left h, norm_one] at h4; exact lt_irrefl _ h4
  have h7 : Gs ξ k (-q) v = vt q ((Rx ξ q)^[k] (bt q v)) := by rw [Gs, ite_eq_left (neg_neg_of_pos h0), neg_neg]
  have h8 : 0 < (Gs ξ k (-q) v).im := by
    rw [h7, vt_im h0 h6]
    have := norm_pos_iff.2 h6
    exact div_pos (by nlinarith [norm_nonneg ((Rx ξ q)^[k] (bt q v))]) (by positivity)
  refine ⟨?_, h8⟩
  rw [Phs_neg h0 hv.le, Phs_neg h0 h8.le, cc, ite_eq_left (by linarith), rs_neg, h5, h7, bt_vt h0.ne' h6]

/-- **`f^n ∘ Φ_s = Φ_s ∘ g_s`** on `ℍ` for both signs of `s` -/
lemma conj_all (hBp : Charts ψp nm ap Bp) (hB : Charts ψ (k * nm) a B) (hnm : 0 < nm) (hk : 0 < k) (hξ : ‖ξ‖ = 1) {s : ℝ} (hs : s ≠ 0) (h1 : |s| < 1) {v : ℂ}
    (hv : 0 < v.im) : (f (cc ψp ψ ξ s))^[k * nm] (Phs Bp B ξ s v) = Phs Bp B ξ s (Gs ξ k s v) ∧ 0 < (Gs ξ k s v).im := by
  rcases hs.lt_or_gt with h | h
  · have := conj_neg (ψ := ψ) (B := B) (k := k) hBp hnm hξ (q := -s) (by linarith) (by rwa [abs_of_neg h] at h1) hv
    rwa [neg_neg] at this
  · have := conj_pos (ψp := ψp) (Bp := Bp) (ξ := ξ) hB (Nat.mul_pos hk hnm) h (by rwa [abs_of_pos h] at h1) hv.le (fun h => by simp [h] at hv)
    exact ⟨this.1, this.2.2 hv⟩

lemma conj_iter (hBp : Charts ψp nm ap Bp) (hB : Charts ψ (k * nm) a B) (hnm : 0 < nm) (hk : 0 < k) (hξ : ‖ξ‖ = 1) {s : ℝ} (hs : s ≠ 0) (h1 : |s| < 1) {v : ℂ}
    (hv : 0 < v.im) (l : ℕ) : (f (cc ψp ψ ξ s))^[l * (k * nm)] (Phs Bp B ξ s v) = Phs Bp B ξ s ((Gs ξ k s)^[l] v) ∧ 0 < ((Gs ξ k s)^[l] v).im := by
  induction l with
  | zero => simpa using hv
  | succ l ih =>
    have := conj_all hBp hB hnm hk hξ hs h1 ih.2
    rw [Nat.succ_mul, Nat.add_comm, Function.iterate_add_apply, ih.1, Function.iterate_succ_apply']; exact this

/-- `Φ_s` is injective and continuous on the closed half-plane, holomorphic inside, onto the basin -/
structure HP (Φ : ℂ → ℂ) (D : Set ℂ) : Prop where
  cont : ContinuousOn Φ {v | 0 ≤ v.im}
  inj : InjOn Φ {v | 0 ≤ v.im}
  diff : DifferentiableOn ℂ Φ {v | 0 < v.im}
  img : Φ '' {v | 0 < v.im} = D

lemma cont_bt' {q : ℝ} (hq : 0 ≤ q) : ContinuousOn (bt q) {v | 0 ≤ v.im} := by
  unfold bt
  have h1 : Continuous fun v : ℂ => 1 + Complex.I * (q : ℂ) * v := by fun_prop
  have h2 : Continuous fun v : ℂ => 1 - Complex.I * (q : ℂ) * v := by fun_prop
  exact h1.continuousOn.div h2.continuousOn fun v hv => den_ne hq hv

lemma hp_of_chart {Ψ Φ : ℂ → ℂ} {D : Set ℂ} (h : JordanChart Ψ) (himg : Ψ '' ball 0 1 = D) {q : ℝ} (hq : 0 < q) (hΦ : ∀ v : ℂ, 0 ≤ v.im → Φ v = Ψ (bt q v)) :
    HP Φ D := by
  have hm : MapsTo (bt q) {v | 0 ≤ v.im} (closedBall 0 1) := fun v hv => mem_closedBall_zero_iff.2 (bt_le hq hv)
  have hm' : MapsTo (bt q) {v | 0 < v.im} (ball 0 1) := fun v hv => mem_ball_zero_iff.2 (bt_lt hq hv)
  refine ⟨(h.cont.comp (cont_bt' hq.le) hm).congr fun v hv => hΦ v hv, fun v hv w hw e => ?_, ?_, ?_⟩
  · rw [hΦ v hv, hΦ w hw] at e
    have := h.inj (hm hv) (hm hw) e
    rw [← vt_bt hq.ne' (den_ne hq.le hv), this, vt_bt hq.ne' (den_ne hq.le hw)]
  · have h1 : DifferentiableOn ℂ (bt q) {v | 0 < v.im} := fun v hv => (diff_Rx (den_ne hq.le (le_of_lt hv)) 1 0 (by simp)).differentiableWithinAt
    exact (h.diff.comp h1 hm').congr fun v hv => hΦ v (le_of_lt hv)
  · rw [← himg]
    ext z; constructor
    · rintro ⟨v, hv, rfl⟩; exact ⟨bt q v, hm' hv, (hΦ v (le_of_lt hv)).symm⟩
    · rintro ⟨b, hb, rfl⟩
      have hb1 := mem_ball_zero_iff.1 hb
      have h6 : 1 + b ≠ 0 := fun h => by rw [← norm_neg, ← eq_neg_of_add_eq_zero_left h, norm_one] at hb1; exact lt_irrefl _ hb1
      have h8 : 0 < (vt q b).im := by
        rw [vt_im hq h6]
        have := norm_pos_iff.2 h6
        exact div_pos (by nlinarith [norm_nonneg b]) (by positivity)
      exact ⟨vt q b, h8, by rw [hΦ _ h8.le, bt_vt hq.ne' h6]⟩

lemma Phs_HP (hBp : Charts ψp nm ap Bp) (hB : Charts ψ (k * nm) a B) (hnm : 0 < nm) (hk : 0 < k) (hξ : ‖ξ‖ = 1) {s : ℝ} (hs : s ≠ 0) (h1 : |s| < 1) :
    HP (Phs Bp B ξ s) (basin (cc ψp ψ ξ s) 0) := by
  rcases hs.lt_or_gt with h | h
  · obtain ⟨q, rfl⟩ : ∃ q, s = -q := ⟨-s, by ring⟩
    have h0 : 0 < q := by linarith
    rw [abs_neg, abs_of_pos h0] at h1
    have h2 := rs_mem h0 h1
    have e2 : ‖(rs q * ξ : ℂ)‖ = rs q := by rw [norm_mul, hξ, mul_one, norm_real, Real.norm_of_nonneg h2.1.le]
    have e3 : cc ψp ψ ξ (-q) = ψp (rs q * ξ) := by rw [cc, ite_eq_left h.le, rs_neg]
    rw [e3]
    exact hp_of_chart (hBp.chart _ (by rw [e2]; exact h2.1) (by rw [e2]; exact h2.2) 0 hnm) (hBp.img _ (by rw [e2]; exact h2.1) (by rw [e2]; exact h2.2) 0 hnm) h0 fun v hv => Phs_neg h0 hv
  · rw [abs_of_pos h] at h1
    have h2 := rs_mem h h1
    have e2 := (rs_unit h h1).2
    have hn := Nat.mul_pos hk hnm
    have e3 : cc ψp ψ ξ s = ψ (rs s) := by rw [cc, ite_eq_right (not_le.2 h)]
    rw [e3]
    exact hp_of_chart (hB.chart _ (by rw [e2]; exact h2.1) (by rw [e2]; exact h2.2) 0 hn) (hB.img _ (by rw [e2]; exact h2.1) (by rw [e2]; exact h2.2) 0 hn) h fun v hv => Phs_pos h hv

lemma vt_b0 (q : ℝ) : bt q Complex.I = b0 q := by
  rw [bt, b0]; push_cast
  congr 1
  · linear_combination (q : ℂ) * I_sq
  · linear_combination (-q : ℂ) * I_sq

/-- `Φ_s(i) = 0` -/
lemma Phs_I (hBp : Charts ψp nm ap Bp) (hB : Charts ψ (k * nm) a B) (hξ : ‖ξ‖ = 1) {s : ℝ} (hs : s ≠ 0) (h1 : |s| < 1) : Phs Bp B ξ s Complex.I = 0 := by
  have hI : (0 : ℝ) ≤ Complex.I.im := by simp
  rcases hs.lt_or_gt with h | h
  · obtain ⟨q, rfl⟩ : ∃ q, s = -q := ⟨-s, by ring⟩
    have h0 : 0 < q := by linarith
    rw [abs_neg, abs_of_pos h0] at h1
    rw [Phs_neg h0 hI, vt_b0]
    exact hBp.crit _ q h0 h1 (by rw [norm_mul, hξ, mul_one, norm_real, Real.norm_of_nonneg (rs_mem h0 h1).1.le])
  · rw [abs_of_pos h] at h1
    rw [Phs_pos h hI, vt_b0]
    exact hB.crit _ s h h1 (rs_unit h h1).2

/-- joint continuity of `Φ_s(v)` for `s ≠ 0` on the closed half-plane -/
lemma Phs_joint (hBp : Charts ψp nm ap Bp) (hB : Charts ψ (k * nm) a B) (hξ : ‖ξ‖ = 1) :
    ContinuousOn (fun p : ℝ × ℂ => Phs Bp B ξ p.1 p.2) ({s | s ≠ 0 ∧ |s| < 1} ×ˢ {v | 0 ≤ v.im}) := by
  have hbt : ContinuousOn (fun p : ℝ × ℂ => bt p.1 p.2) (Ioo 0 1 ×ˢ {v | 0 ≤ v.im}) := continuous_bt fun q h0 _ v hv => den_ne h0.le hv
  have hrs : Continuous fun p : ℝ × ℂ => ((rs p.1 : ℝ) : ℂ) := continuous_ofReal.comp (continuous_rs.comp continuous_fst)
  have h1 : ContinuousOn (fun p : ℝ × ℂ => B (rs p.1) 0 (bt p.1 p.2)) (Ioo 0 1 ×ˢ {v | 0 ≤ v.im}) :=
    ContinuousOn.comp (g := fun q : ℂ × ℂ => B q.1 0 q.2) (f := fun p : ℝ × ℂ => ((rs p.1 : ℂ), bt p.1 p.2)) hB.cont (hrs.continuousOn.prodMk hbt) fun p hp => by
      have h2 := rs_mem hp.1.1 hp.1.2
      have e := (rs_unit hp.1.1 hp.1.2).2
      exact ⟨⟨by simp only [e]; exact h2.1, by simp only [e]; exact h2.2⟩, mem_closedBall_zero_iff.2 (bt_le hp.1.1 hp.2)⟩
  have h2 : ContinuousOn (fun p : ℝ × ℂ => Bp (rs p.1 * ξ) 0 (bt p.1 p.2)) (Ioo 0 1 ×ˢ {v | 0 ≤ v.im}) :=
    ContinuousOn.comp (g := fun q : ℂ × ℂ => Bp q.1 0 q.2) (f := fun p : ℝ × ℂ => ((rs p.1 : ℂ) * ξ, bt p.1 p.2)) hBp.cont ((hrs.mul continuous_const).continuousOn.prodMk hbt)
      fun p hp => by
        have h2 := rs_mem hp.1.1 hp.1.2
        have e : ‖((rs p.1 : ℝ) : ℂ) * ξ‖ = rs p.1 := by rw [norm_mul, hξ, mul_one]; exact (rs_unit hp.1.1 hp.1.2).2
        exact ⟨⟨by simp only [e]; exact h2.1, by simp only [e]; exact h2.2⟩, mem_closedBall_zero_iff.2 (bt_le hp.1.1 hp.2)⟩
  rintro ⟨s, v⟩ ⟨⟨hs, hs1⟩, hv⟩
  rcases hs.lt_or_gt with h | h
  · have h3 : ContinuousOn (fun p : ℝ × ℂ => Bp (rs (-p.1) * ξ) 0 (bt (-p.1) p.2)) (Ioo (-1) 0 ×ˢ {v | 0 ≤ v.im}) :=
      ContinuousOn.comp (g := fun p : ℝ × ℂ => Bp (rs p.1 * ξ) 0 (bt p.1 p.2)) (f := fun p : ℝ × ℂ => (-p.1, p.2)) h2 (by fun_prop)
        fun p hp => ⟨⟨by simpa using hp.1.2, by simp only; linarith [hp.1.1]⟩, hp.2⟩
    have hmem : (s, v) ∈ Ioo (-1 : ℝ) 0 ×ˢ {v : ℂ | 0 ≤ v.im} := ⟨⟨(abs_lt.1 hs1).1, h⟩, hv⟩
    refine ((h3 _ hmem).congr_of_mem (g := fun p : ℝ × ℂ => Phs Bp B ξ p.1 p.2) (fun p hp => ?_) hmem).mono_of_mem_nhdsWithin ?_
    · have := Phs_neg (Bp := Bp) (B := B) (ξ := ξ) (q := -p.1) (by linarith [hp.1.2]) hp.2
      rwa [neg_neg] at this
    · filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (continuousAt_fst.eventually (gt_mem_nhds h))] with p hp h4
      exact ⟨⟨(abs_lt.1 hp.1.2).1, h4⟩, hp.2⟩
  · have hmem : (s, v) ∈ Ioo (0 : ℝ) 1 ×ˢ {v : ℂ | 0 ≤ v.im} := ⟨⟨h, (abs_lt.1 hs1).2⟩, hv⟩
    refine ((h1 _ hmem).congr_of_mem (g := fun p : ℝ × ℂ => Phs Bp B ξ p.1 p.2) (fun p hp => Phs_pos hp.1.1 hp.2) hmem).mono_of_mem_nhdsWithin ?_
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (continuousAt_fst.eventually (lt_mem_nhds h))] with p hp h4
    exact ⟨⟨h4, (abs_lt.1 hp.1.2).2⟩, hp.2⟩
end

end MLC.Centers
end
