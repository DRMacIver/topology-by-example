/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.ArmLoop.Dynamics

@[expose] public section

/-! # ArmLoop, Arguments

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section PartJ

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ComplexConjugate ENNReal

namespace MLC.ArmLoop
open MLC.Cusp MLC.Center

/-- the closed right half-plane -/
def Hr : Set ℂ := {y | 0 ≤ y.re}

lemma Hr_convex : Convex ℝ Hr := convex_halfSpace_re_ge 0
lemma zero_Hr : (0 : ℂ) ∈ Hr := by simp [Hr]
lemma exp_Hr {y : ℂ} (hy : y ∈ Hr) : ‖exp (-y)‖ ≤ 1 := by
  rw [norm_exp, Real.exp_le_one_iff, neg_re]; exact neg_nonpos.2 hy
lemma real_Hr {t : ℝ} (ht : 0 ≤ t) : (t : ℂ) ∈ Hr := by simpa [Hr] using ht

namespace Dyn
variable {C : ℝ} (G : Dyn C)

lemma X_open : IsOpen G.Wᶜ := G.W_finite.isClosed.isOpen_compl

lemma exists_A : ∃ A : ℂ → ℂ, ContinuousOn A Hr ∧ (∀ y ∈ Hr, ‖A y‖ < 1) ∧ (∀ y ∈ Hr, G.pr (A y) = G.β 1 (exp (-y))) ∧ A 0 = 0 :=
  G.pr_univ.lift_convex G.X_open Hr_convex (g := fun y => G.β 1 (exp (-y)))
    ((G.β_cont 1).comp (by fun_prop) fun y hy => mem_closedBall_zero_iff.2 (exp_Hr hy))
    (fun y hy => G.β_w 1 _ (exp_Hr hy) (exp_ne_zero _)) zero_Hr (by simp) (by rw [G.pr_zero]; simp)

/-- The lift to the based disk of the closed basin `D₁` without `w₁`, in the coordinate `y` with `b₁ = e^{-y}`. -/
noncomputable def A : ℂ → ℂ := G.exists_A.choose
lemma A_cont : ContinuousOn G.A Hr := G.exists_A.choose_spec.1
lemma A_lt {y : ℂ} (hy : y ∈ Hr) : ‖G.A y‖ < 1 := G.exists_A.choose_spec.2.1 y hy
lemma A_pr {y : ℂ} (hy : y ∈ Hr) : G.pr (G.A y) = G.β 1 (exp (-y)) := G.exists_A.choose_spec.2.2.1 y hy
lemma A_zero : G.A 0 = 0 := G.exists_A.choose_spec.2.2.2

/-- the lifted arm -/
lemma A_arm {s : ℝ} (hs : 0 < s) : G.A ((2 * π * s : ℝ) : ℂ) = G.D.arm 1 s := by
  classical
  have hpi := Real.pi_pos
  set a : ℝ → ℂ := fun t => if t ≤ 0 then 0 else G.D.arm 1 t with ha
  have ha0 : ∀ t, 0 < t → a t = G.D.arm 1 t := fun t ht => ite_eq_right (not_le.2 ht)
  have hac : ContinuousOn a (Ici 0) := fun t ht => by
    rcases eq_or_lt_of_le (show (0 : ℝ) ≤ t from ht) with h | h
    · rw [← h, ← insert_Ioi, continuousWithinAt_insert_self]
      have h1 : a 0 = 0 := ite_eq_left le_rfl
      rw [ContinuousWithinAt, h1]
      exact G.arm_zero.congr' (by filter_upwards [self_mem_nhdsWithin] with t ht using (ha0 t ht).symm)
    · have h1 : ContinuousAt (G.D.arm 1) t := (G.D.arm_deriv 1 h).continuousAt
      exact (h1.congr (by filter_upwards [lt_mem_nhds h] with x hx using (ha0 x hx).symm)).continuousWithinAt
  have hm : ∀ t : ℝ, 0 ≤ t → ((2 * π * t : ℝ) : ℂ) ∈ Hr := fun t ht => real_Hr (by positivity)
  have key := lift_eq (S := Ici (0 : ℝ)) isPreconnected_Ici (q := G.pr) (f := fun t => G.A ((2 * π * t : ℝ) : ℂ)) (g := a)
    (G.A_cont.comp (by fun_prop) hm) hac (fun t ht => G.pr_univ.inj_near (G.A_lt (hm t ht))) (fun t ht => by
      rw [G.A_pr (hm t ht)]
      rcases eq_or_lt_of_le (show (0 : ℝ) ≤ t from ht) with h | h
      · have h1 : a t = 0 := ite_eq_left h.ge
        rw [h1, G.pr_zero, ← h]; simp
      · rw [ha0 t h, G.pr_arm t h, ← ofReal_neg, ← ofReal_exp]) (mem_Ici.2 le_rfl)
    (by have h1 : a 0 = 0 := ite_eq_left le_rfl
        rw [h1]; simp only [mul_zero, ofReal_zero]; exact G.A_zero)
  rw [← ha0 s hs]; exact key s hs.le

lemma Y_open (m : ℕ) : IsOpen (G.Wm m)ᶜ := (G.Wm_finite m).isClosed.isOpen_compl
lemma Y_surj (m : ℕ) {P : ℂ → ℂ} (hP : Univ (G.Wm m)ᶜ P) : ∀ y ∈ (G.Wm m)ᶜ, ∃ u : ℂ, ‖u‖ < 1 ∧ P u = y := fun y hy => by
  obtain ⟨u, hu, h⟩ := hP.surj (G.Y_open m) (isPathConnected_compl (G.Wm_finite m)).isConnected.isPreconnected y hy
  exact ⟨u, mem_ball1.1 hu, h⟩

lemma iter_inj_near (m : ℕ) {P : ℂ → ℂ} (hP : Univ (G.Wm m)ᶜ P) {z : ℂ} (hz : z ∈ (G.Wm m)ᶜ) :
    ∃ V, IsOpen V ∧ z ∈ V ∧ InjOn (f G.c)^[m] V := by
  obtain ⟨u, hu, rfl⟩ := G.Y_surj m hP z hz
  obtain ⟨V, h1, h2, h3⟩ := (G.univ_Q m hP).inj_near hu
  refine ⟨P '' (V ∩ ball 0 1), hP.open_image (G.Y_open m) (h1.inter isOpen_ball) inter_subset_right, ⟨u, ⟨h2, mem_ball1.2 hu⟩, rfl⟩, ?_⟩
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hxy
  rw [h3 hx.1 hy.1 (by simp only [G.Q_eval]; exact hxy)]

/-- **Pulling back by `F^h`**: the lifts from `Y` over the closed basin, along the internal ray of an angle `j / 2^h` (`ζ = e(j / 2^h)`). -/
lemma spoke (h : ℕ) {P : ℂ → ℂ} (hP : Univ (G.Wm (h * G.n))ᶜ P) {ζ : ℂ} (hζ : ζ ^ 2 ^ h = 1) : ∃ T : ℂ → ℂ,
    (∀ z : ℂ, ‖z‖ < 1 → ‖T z‖ < 1) ∧ ContinuousOn T (ball 0 1) ∧ (∀ z : ℂ, ‖z‖ < 1 → (f G.c)^[h * G.n] (P (T z)) = G.pr z) ∧
      (∀ x y : ℂ, ‖x‖ < 1 → ‖y‖ < 1 → dd (T x) (T y) = dd x y) ∧ ∀ y ∈ Hr, P (T (G.A y)) = G.β 1 (ζ * exp (-y / 2 ^ h)) := by
  have hM : 0 < 2 ^ h := by positivity
  have hζn : ‖ζ‖ = 1 := by
    have := congrArg norm hζ; rw [norm_pow, norm_one] at this
    exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) hM.ne').1 this
  have hζY : ζ ∈ Sh (2 ^ h) := by right; exact ⟨1, by norm_num, by rw [hζ]; simp⟩
  obtain ⟨a, ha, hPa⟩ := G.Y_surj _ hP _ (G.Sh_mem hζY)
  obtain ⟨T, k1, k2, k3, k4, k5⟩ := transfer G.pr_univ (G.univ_Q _ hP) (a := 0) (by simp) ha (by
    rw [G.Q_eval, hPa, G.F_iter h 1 hζn.le, hζ, G.pr_zero])
  have hQT : ∀ z : ℂ, ‖z‖ < 1 → (f G.c)^[h * G.n] (P (T z)) = G.pr z := fun z hz => by rw [← G.Q_eval]; exact k3 z hz
  have hpow : ∀ y : ℂ, (ζ * exp (-y / 2 ^ h)) ^ 2 ^ h = exp (-y) := fun y => by
    rw [mul_pow, hζ, one_mul, ← exp_natCast_mul]; congr 1; push_cast; field_simp
  have hle : ∀ y ∈ Hr, ‖ζ * exp (-y / 2 ^ h)‖ ≤ 1 := fun y hy => by
    refine (pow_le_one_iff_of_nonneg (norm_nonneg _) hM.ne').1 ?_
    rw [← norm_pow, hpow]; exact exp_Hr hy
  refine ⟨T, fun z hz => mem_ball1.1 (k2 (mem_ball1.2 hz)), k1.continuousOn, hQT, k5, ?_⟩
  refine lift_eq Hr_convex.isPreconnected (q := (f G.c)^[h * G.n]) (f := fun y => P (T (G.A y))) (g := fun y => G.β 1 (ζ * exp (-y / 2 ^ h)))
    (hP.diff.continuousOn.comp (k1.continuousOn.comp G.A_cont fun y hy => mem_ball1.2 (G.A_lt hy)) fun y hy => k2 (mem_ball1.2 (G.A_lt hy)))
    ((G.β_cont 1).comp (by fun_prop) fun y hy => mem_closedBall_zero_iff.2 (hle y hy))
    (fun y hy => G.iter_inj_near _ hP (hP.maps (k2 (mem_ball1.2 (G.A_lt hy))))) (fun y hy => ?_) zero_Hr ?_
  · rw [hQT _ (G.A_lt hy), G.A_pr hy, G.F_iter h 1 (hle y hy), hpow]
  · simp only [G.A_zero, k4, hPa]; simp

/-! ### The change of the argument along `Σ₀` -/

lemma inj_at_arm (hC : 1 ≤ C) {b : ℂ} (hb : b ∈ S₀) {P : ℂ → ℂ} (hP : Univ G.Wᶜ P) (h0 : P 0 = G.β 1 b) : InjOn P (ball 0 (1 / (4 * C))) := by
  have h1 := G.inj_arm b hb
  rw [← h0] at h1
  have := Inj.ball h1 hP (by rw [div_le_one (by linarith)]; exact hC)
  rwa [div_div, mul_comm C 4] at this

lemma exp_S₀ {t : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ Real.log 2) : exp (-(t : ℂ)) ∈ S₀ := by
  right
  refine ⟨Real.exp (-t), ⟨?_, by rw [Real.exp_le_one_iff]; linarith⟩, by push_cast; rfl⟩
  have : Real.exp (-Real.log 2) ≤ Real.exp (-t) := Real.exp_le_exp.2 (by linarith)
  rwa [Real.exp_neg, Real.exp_log two_pos, ← one_div] at this

lemma two_pi_s₀ : 2 * π * s₀ = Real.log 2 := by rw [s₀]; field_simp

/-- the arm part -/
lemma var_arm (hC : 1 ≤ C) {i : ℤ} {ℓ : ℂ → ℂ} (hℓ : ContinuousOn ℓ (closedBall 0 1))
    (hℓe : ∀ b : ℂ, ‖b‖ ≤ 1 → exp (ℓ b) = G.β 1 b - G.w i) {s : ℝ} (hs : 0 < s) (hs' : s ≤ s₀) :
    ‖ℓ (exp (-((2 * π * s : ℝ) : ℂ))) - ℓ (1 / 2)‖ ≤ 8 * C * ∫ t in s..s₀, G.D.vel 1 t := by
  have hpi := Real.pi_pos
  have hC0 : 0 < C := by linarith
  have hwX : G.w i ∉ G.Wᶜ := fun h => h ⟨i, rfl⟩
  obtain ⟨Φ, hΦ, hΦe⟩ := exists_logP G.pr_univ hwX
  have hmem : ∀ t ∈ Icc s s₀, (0 ≤ 2 * π * t ∧ 2 * π * t ≤ Real.log 2) := fun t ht => by
    rw [← two_pi_s₀]; exact ⟨by have := hs.trans_le ht.1; positivity, by have := ht.2; gcongr⟩
  have h1 := along_arm G.D (Φ := Φ) (Φ' := fun z => deriv G.pr z / (G.pr z - G.w i)) (c := 8 * C) hs hs'
    (fun t ht => hΦ _ (G.D.arm_lt 1 (hs.trans_le ht.1))) (fun t ht => by
      have ht0 := hs.trans_le ht.1
      set v := G.D.arm 1 t with hv
      have hv1 : ‖v‖ < 1 := G.D.arm_lt 1 ht0
      have hb := exp_S₀ (hmem t ht).1 (hmem t ht).2
      have hprv : G.pr v = G.β 1 (exp (-((2 * π * t : ℝ) : ℂ))) := by rw [hv, ← G.A_arm ht0, G.A_pr (real_Hr (hmem t ht).1)]
      have h2 := rate G.pr_univ hwX hv1 (s := 1 / (4 * C)) (by positivity) (by rw [div_le_one (by positivity)]; linarith)
        (G.inj_at_arm hC hb (univ_mob G.pr_univ hv1) (by simp only [mob_zero]; exact hprv))
      have h3 : 0 < ‖G.pr v - G.w i‖ := norm_pos_iff.2 fun h => hwX (sub_eq_zero.1 h ▸ G.pr_univ.maps (mem_ball1.2 hv1))
      have h4 := Pick.pos hv1
      rw [norm_div, div_le_iff₀ h3]
      have h5 : 8 * C * (2 / (1 - ‖v‖ ^ 2)) * (1 / (4 * C) * (‖deriv G.pr v‖ * (1 - ‖v‖ ^ 2)) / 4) = ‖deriv G.pr v‖ := by field_simp; norm_num
      calc _ = 8 * C * (2 / (1 - ‖v‖ ^ 2)) * (1 / (4 * C) * (‖deriv G.pr v‖ * (1 - ‖v‖ ^ 2)) / 4) := h5.symm
        _ ≤ _ := by gcongr)
  have hmH : ∀ t ∈ Icc s s₀, ((2 * π * t : ℝ) : ℂ) ∈ Hr := fun t ht => real_Hr (hmem t ht).1
  have h2 := log_unique (S := Icc s s₀) isPreconnected_Icc (L₁ := fun t => ℓ (exp (-((2 * π * t : ℝ) : ℂ)))) (L₂ := fun t => Φ (G.D.arm 1 t))
    (hℓ.comp (by fun_prop) fun t ht => mem_closedBall_zero_iff.2 (exp_Hr (hmH t ht)))
    (fun t ht => ((hΦ _ (G.D.arm_lt 1 (hs.trans_le ht.1))).continuousAt.comp
      (G.D.arm_deriv 1 (hs.trans_le ht.1)).continuousAt).continuousWithinAt)
    (fun t ht => by
      rw [hℓe _ (exp_Hr (hmH t ht)), hΦe _ (G.D.arm_lt 1 (hs.trans_le ht.1)), ← G.A_arm (hs.trans_le ht.1), G.A_pr (hmH t ht)])
    (left_mem_Icc.2 hs') (right_mem_Icc.2 hs')
  have e : exp (-((2 * π * s₀ : ℝ) : ℂ)) = 1 / 2 := by
    rw [two_pi_s₀, ← ofReal_neg, ← ofReal_exp, Real.exp_neg, Real.exp_log two_pos]; push_cast; norm_num
  simp only [e] at h2
  rw [norm_sub_rev, h2]; exact h1

/-- the circle -/
lemma var_circle {i : ℤ} (hi : ¬ ((G.D.k * G.D.nm : ℕ) : ℤ) ∣ i - 1) {ℓ : ℂ → ℂ} (hℓ : ContinuousOn ℓ (closedBall 0 1))
    (hℓe : ∀ b : ℂ, ‖b‖ ≤ 1 → exp (ℓ b) = G.β 1 b - G.w i) {b : ℂ} (hb : ‖b‖ = 1 / 2) : ‖ℓ b - ℓ (1 / 2)‖ ≤ 8 := by
  have hgw := (G.windData 0 hi).gw
  have hne : ∀ z ∈ ball (0 : ℂ) 1, G.β 1 z - G.w i ≠ 0 := fun z hz => sub_ne_zero.2 (hgw z (mem_ball1.1 hz).le)
  obtain ⟨Λ, -, h1, h2⟩ := Koebe.exists_log ((G.β_diff 1).sub_const (G.w i)) hne
  have hsub : closedBall (0 : ℂ) (1 / 2) ⊆ ball 0 1 := closedBall_subset_ball (by norm_num)
  have hder : ∀ z ∈ closedBall (0 : ℂ) (1 / 2), ‖deriv (fun z => G.β 1 z - G.w i) z / (G.β 1 z - G.w i)‖ ≤ 8 := fun z hz => by
    have hz' := mem_closedBall_zero_iff.1 hz
    have hbs : ball z (1 / 2) ⊆ ball 0 1 := fun y hy => by
      rw [mem_ball, dist_eq_norm] at hy
      rw [mem_ball1]; calc ‖y‖ = ‖(y - z) + z‖ := by ring_nf
        _ ≤ _ := norm_add_le _ _
        _ < 1 := by linarith
    have h3 := quarter' (a := z) (r := 1 / 2) (by norm_num) ((G.β_diff 1).mono hbs) ((G.β_inj 1).mono (hbs.trans ball_subset_closedBall))
    have h4 : 1 / 2 * ‖deriv (G.β 1) z‖ / 4 ≤ ‖G.β 1 z - G.w i‖ := by
      by_contra! hc
      obtain ⟨y, hy, hyw⟩ := h3 (show G.w i ∈ ball (G.β 1 z) _ by rw [mem_ball, dist_comm, dist_eq_norm]; exact hc)
      exact hgw y (mem_ball1.1 (hbs hy)).le hyw
    rw [norm_div, deriv_sub_const, div_le_iff₀ (norm_pos_iff.2 (hne z (hsub hz)))]; linarith
  have hhalf : (1 / 2 : ℂ) ∈ closedBall (0 : ℂ) (1 / 2) := by rw [mem_closedBall_zero_iff]; norm_num
  have hb' : b ∈ closedBall (0 : ℂ) (1 / 2) := mem_closedBall_zero_iff.2 hb.le
  have h3 := (convex_closedBall (0 : ℂ) (1 / 2)).norm_image_sub_le_of_norm_hasDerivWithin_le (f := Λ)
    (f' := fun z => deriv (fun z => G.β 1 z - G.w i) z / (G.β 1 z - G.w i)) (fun z hz => (h1 z (hsub hz)).hasDerivWithinAt) hder hhalf hb'
  have h4 := log_unique (S := ball (0 : ℂ) 1) (convex_ball _ _).isPreconnected (L₁ := ℓ)
    (L₂ := fun z => Λ z + log (G.β 1 0 - G.w i)) (hℓ.mono ball_subset_closedBall)
    (ContinuousOn.add (fun z hz => (h1 z hz).continuousAt.continuousWithinAt) continuousOn_const)
    (fun z hz => by
      rw [hℓe z (mem_ball1.1 hz).le, exp_add, h2 z hz, exp_log (hne 0 (mem_ball_self one_pos)), div_mul_cancel₀ _ (hne 0 (mem_ball_self one_pos))])
    (hsub hhalf) (hsub hb')
  rw [h4, add_sub_add_right_eq_sub]
  refine h3.trans ?_
  have h5 : ‖b - 1 / 2‖ ≤ 1 := (norm_sub_le _ _).trans (by rw [hb]; norm_num)
  linarith

/-- **the change of `log (z - w_i)` between points of `Σ₀` is at most `C log (10 k)`** -/
theorem var_S₀ (hC : 1 ≤ C) : ∃ A₀ : ℝ, 1 ≤ A₀ ∧ ∀ (G : Dyn C) (i : ℤ), ¬ ((G.D.k * G.D.nm : ℕ) : ℤ) ∣ i - 1 → ∀ ℓ : ℂ → ℂ,
    ContinuousOn ℓ (closedBall 0 1) → (∀ b : ℂ, ‖b‖ ≤ 1 → exp (ℓ b) = G.β 1 b - G.w i) → ∀ b ∈ S₀, ∀ b' ∈ S₀,
      ‖ℓ b' - ℓ b‖ ≤ A₀ * Real.log (10 * G.D.k) := by
  obtain ⟨K, hK, hI⟩ := arm_int hC
  refine ⟨2 * (8 * C * K + 8), by nlinarith, fun G i hi ℓ hℓ hℓe => ?_⟩
  have hk2 : (2 : ℝ) ≤ G.D.k := by exact_mod_cast G.D.two_le
  have hlog : 1 ≤ Real.log (10 * G.D.k) := by
    rw [Real.le_log_iff_exp_le (by positivity)]; linarith [Real.exp_one_lt_d9]
  have hpi := Real.pi_pos
  have key : ∀ b ∈ S₀, ‖ℓ b - ℓ (1 / 2)‖ ≤ (8 * C * K + 8) * Real.log (10 * G.D.k) := by
    have harm : ∀ s : ℝ, 0 < s → s ≤ s₀ → ‖ℓ (exp (-((2 * π * s : ℝ) : ℂ))) - ℓ (1 / 2)‖ ≤ (8 * C * K + 8) * Real.log (10 * G.D.k) :=
      fun s hs hs' => by
        refine (G.var_arm hC hℓ hℓe hs hs').trans ?_
        have := hI G.D s s₀ hs hs' le_rfl
        calc _ ≤ 8 * C * (K * Real.log (10 * G.D.k)) := by gcongr
          _ ≤ _ := by nlinarith
    rintro b (hb | ⟨t, ht, rfl⟩)
    · refine (G.var_circle hi hℓ hℓe hb).trans ?_
      have : 0 ≤ 8 * C * K := by positivity
      nlinarith
    · rcases eq_or_lt_of_le ht.2 with h | h
      · -- the vertex, by continuity
        have h1 : Tendsto (fun s : ℝ => ℓ (exp (-((2 * π * s : ℝ) : ℂ)))) (𝓝[>] 0) (𝓝 (ℓ (exp (-((2 * π * (0 : ℝ) : ℝ) : ℂ))))) := by
          have h2 : ContinuousOn (fun s : ℝ => ℓ (exp (-((2 * π * s : ℝ) : ℂ)))) (Ici 0) :=
            hℓ.comp (by fun_prop) fun s hs => mem_closedBall_zero_iff.2 (exp_Hr (real_Hr (by have : (0 : ℝ) ≤ s := hs; positivity)))
          exact (h2 0 (mem_Ici.2 le_rfl)).mono_left (nhdsWithin_mono _ Ioi_subset_Ici_self)
        have h3 := le_of_tendsto ((h1.sub_const (ℓ (1 / 2))).norm) (by
          filter_upwards [Ioc_mem_nhdsGT s₀_pos] with s hs using harm s hs.1 hs.2)
        rw [h]; simpa using h3
      · have ht0 : 0 < t := by linarith [ht.1]
        set s := -Real.log t / (2 * π) with hs
        have hl : 0 < -Real.log t := neg_pos.2 (Real.log_neg ht0 h)
        have hs0 : 0 < s := by positivity
        have e : 2 * π * s = -Real.log t := by rw [hs]; field_simp
        have hs1 : s ≤ s₀ := by
          have h1 : 2 * π * s ≤ 2 * π * s₀ := by
            rw [e, two_pi_s₀]
            have := Real.log_le_log (by norm_num) ht.1
            rw [one_div, Real.log_inv] at this; linarith
          exact le_of_mul_le_mul_left h1 (by positivity)
        have h2 := harm s hs0 hs1
        rw [e, ← ofReal_neg, neg_neg, ← ofReal_exp, Real.exp_log ht0] at h2
        exact h2
  intro b hb b' hb'
  have h1 : ℓ b' - ℓ b = (ℓ b' - ℓ (1 / 2)) - (ℓ b - ℓ (1 / 2)) := by ring
  rw [h1]
  refine (norm_sub_le _ _).trans ?_
  linarith [key b hb, key b' hb']

end Dyn
end MLC.ArmLoop

end PartJ
