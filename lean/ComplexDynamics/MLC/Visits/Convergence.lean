/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Visits.HolomorphicLimits
public import MLC.Visits.InitialBounds

@[expose] public section

/-! # Visits, Convergence

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.Visits

open MLC.Near (Cyc Schottky)
open MLC.Near.Cyc (lim lim_k lim_s)
open MLC.Passage (V E X cover ell hq g)

lemma holo_slope {ι : Type*} (U : Ultrafilter ι) {g : ι → ℂ → ℂ} {G : ℂ → ℂ} {z : ℂ} {r S : ℝ} (hr : 0 < r)
    (hd : ∀ᶠ ν in U, DifferentiableOn ℂ (g ν) (ball z r)) (hb : ∀ᶠ ν in U, ∀ y ∈ ball z r, ‖g ν y‖ ≤ S)
    (hG : Tendsto (fun ν => deriv (g ν) z) U (𝓝 (deriv G z))) {x : ι → ℂ} (hx : Tendsto x U (𝓝 z)) :
    Tendsto (fun ν => dslope (g ν) z (x ν)) U (𝓝 (deriv G z)) := by
  have hz : z ∈ ball z r := mem_ball_self hr
  have h1 : ∀ᶠ ν in U, DifferentiableOn ℂ (dslope (g ν) z) (ball z r) := by
    filter_upwards [hd] with ν h
    exact (Complex.differentiableOn_dslope (isOpen_ball.mem_nhds hz)).2 h
  have h2 : ∀ᶠ ν in U, ∀ y ∈ ball z r, ‖dslope (g ν) z y‖ ≤ 2 * S / r := by
    filter_upwards [hd, hb] with ν h1 h2 y hy
    have hS : 0 ≤ 2 * S / r := by have := (norm_nonneg _).trans (h2 z hz); positivity
    rcases eq_or_ne y z with rfl | hne
    · rw [dslope_same]
      refine norm_deriv_le_of_lip' hS ?_
      filter_upwards [isOpen_ball.mem_nhds hz] with w hw using MLC.Near.osc h1 h2 hw
    · have h3 := MLC.Near.osc h1 h2 hy
      rw [dslope_of_ne _ hne, slope_def_field, norm_div, div_le_iff₀ (norm_pos_iff.2 (sub_ne_zero.2 hne))]
      exact h3
  obtain ⟨H, -, h3, h4⟩ := holo_limit U h1 h2
  have h5 := h3 z hz
  simp only [dslope_same] at h5
  rw [← tendsto_nhds_unique h5 hG]
  exact h4 x z hz hx

section
variable {C Λ : ℝ}

/-! ## Convergence along sequences -/

lemma tendsto_lim {ι : Type*} {𝓕 : Filter ι} {Z : ι → Cyc C Λ} {s : ι → ℂ} (i : ι → ℤ)
    (hk : Tendsto (fun ν => (Z ν).k) 𝓕 atTop) (hs : Tendsto (fun ν => (s ν).re) 𝓕 atBot) :
    Tendsto (fun ν => (Z ν, s ν, i ν)) 𝓕 (lim C Λ) :=
  tendsto_inf.2 ⟨tendsto_comap_iff.2 hk, tendsto_comap_iff.2 hs⟩

lemma ev_le {ι : Type*} {𝓕 : Filter ι} {y : ι → ℂ} {y₀ : ℂ} (hy : Tendsto y 𝓕 (𝓝 y₀)) :
    ∀ᶠ ν in 𝓕, ‖y ν‖ ≤ ‖y₀‖ + 1 := (hy.norm.eventually_lt_const (by linarith)).mono fun _ h => h.le

/-- Proposition 15.6(a) along a sequence -/
lemma V_lim (hC : 0 < C) (hS : Schottky) {ι : Type*} {𝓕 : Filter ι} {Z : ι → Cyc C Λ} {s : ι → ℂ} (i : ι → ℤ)
    (hk : Tendsto (fun ν => (Z ν).k) 𝓕 atTop) (hs : Tendsto (fun ν => (s ν).re) 𝓕 atBot) {y : ι → ℂ} {y₀ : ℂ}
    (hy : Tendsto y 𝓕 (𝓝 y₀)) : Tendsto (fun ν => (Z ν).V (i ν) (s ν) (y ν)) 𝓕 (𝓝 (V y₀)) := by
  have h1 : Tendsto (fun ν => (Z ν).V (i ν) (s ν) (y ν) - V (y ν)) 𝓕 (𝓝 0) := by
    rw [Metric.tendsto_nhds]
    intro ε hε
    filter_upwards [(tendsto_lim i hk hs).eventually (Cyc.prop_15_6_a hC hS (A := ‖y₀‖ + 1) (ε := ε / 2)
      (by linarith [norm_nonneg y₀]) (by positivity)), ev_le hy] with ν h1 h2
    rw [dist_zero_right]
    exact ((h1 _ h2).1).trans_lt (by linarith)
  simpa using h1.add ((Passage.V_cont.tendsto y₀).comp hy)

/-! ## The limit of the maps `Φ` -/

/-- The differential equation `y(1+y)Φ_∞' = (1-y) V(Φ_∞)` of the limit. -/
lemma limit_ode (hC : 0 < C) (hS : Schottky) (U : Ultrafilter ℕ) {Z : ℕ → Sat C Λ} {t : ℕ → ℝ} {Φ : ℕ → ℂ → ℂ}
    (hk : Tendsto (fun ν => (Z ν).k) U atTop) (ht : Tendsto t U atBot) (hΦ : ∀ᶠ ν in U, PhiData (Z ν) (t ν) (Φ ν)) :
    ∃ G : ℂ → ℂ, DifferentiableOn ℂ G (ball 0 1) ∧ G 0 = 0 ∧
      (∀ (x : ℕ → ℂ) (z : ℂ), z ∈ ball 0 1 → Tendsto x U (𝓝 z) → Tendsto (fun ν => Φ ν (x ν)) U (𝓝 (G z))) ∧
      ∀ y ∈ ball (0 : ℂ) 1, V (G y) = deriv G y * (y * (1 + y) / (1 - y)) := by
  have hlb : ∀ z ∈ ball (0 : ℂ) 1, ∃ r > 0, ball z r ⊆ ball 0 1 ∧ ∃ S : ℝ, ∀ᶠ ν in U, ∀ y ∈ ball z r, ‖Φ ν y‖ ≤ S := by
    intro z hz
    rw [mem_ball_zero_iff] at hz
    have hsub : ∀ y ∈ ball z ((1 - ‖z‖) / 2), ‖y‖ ≤ (1 + ‖z‖) / 2 := fun y hy => by
      rw [mem_ball_iff_norm] at hy
      have := norm_add_le (y - z) z; rw [sub_add_cancel] at this; linarith
    refine ⟨(1 - ‖z‖) / 2, by linarith, fun y hy => by rw [mem_ball_zero_iff]; linarith [hsub y hy], _,
      hΦ.mono fun ν h y hy => h.bound (b := (1 + ‖z‖) / 2) (by linarith) (hsub y hy)⟩
  obtain ⟨G, h1, h2, h3, h4⟩ := holo_limit' U (hΦ.mono fun ν h => h.diff) hlb
  have h00 : (0 : ℂ) ∈ ball (0 : ℂ) 1 := mem_ball_self one_pos
  refine ⟨G, h1, ?_, h3, fun y hy => ?_⟩
  · exact tendsto_nhds_unique (h2 0 h00) (tendsto_const_nhds.congr' (hΦ.mono fun ν h => h.zero.symm))
  -- `ρ → 1`
  have he : Tendsto (fun ν => ((Real.exp (t ν) : ℝ) : ℂ)) U (𝓝 0) := by
    have := (Complex.continuous_ofReal.tendsto 0).comp (Real.tendsto_exp_atBot.comp ht)
    simpa [Function.comp_def] using this
  have hρ : Tendsto (fun ν => ((1 - Real.exp (t ν) : ℝ) : ℂ)) U (𝓝 1) := by
    have := he.const_sub 1
    simpa using this
  have hy1 : 1 - y ≠ 0 := fun h => by
    rw [← sub_eq_zero.1 h] at hy; simp at hy
  set β : ℕ → ℂ := fun ν => y * (1 + y) / (1 - (1 - Real.exp (t ν) : ℝ) * y) with hβ
  have hβl : Tendsto β U (𝓝 (y * (1 + y) / (1 - y))) := by
    have h5 : Tendsto (fun ν => 1 - ((1 - Real.exp (t ν) : ℝ) : ℂ) * y) U (𝓝 (1 - 1 * y)) :=
      (hρ.mul_const y).const_sub 1
    rw [one_mul] at h5
    have h6 := (tendsto_const_nhds (x := y * (1 + y)) (f := (U : Filter ℕ))).div h5 hy1
    exact h6
  have ht0 : ∀ᶠ ν in U, t ν < 0 := ht.eventually_lt_atBot 0
  have hBl : ∀ᶠ ν in U, Bl (1 - Real.exp (t ν) : ℝ) y - y = -(Real.exp (t ν) : ℝ) * β ν := by
    filter_upwards [ht0] with ν hν
    have h6 := (Bl_mem (ρ := 1 - Real.exp (t ν)) (by linarith [Real.exp_pos (t ν)])
      (by linarith [Real.exp_lt_one_iff.2 hν]) hy).2
    simp only [hβ, Bl]
    rw [div_sub' h6, ← mul_div_assoc]; congr 1; push_cast; ring
  have hBll : Tendsto (fun ν => Bl (1 - Real.exp (t ν) : ℝ) y) U (𝓝 y) := by
    have h5 := (he.neg.mul hβl).add_const y
    rw [neg_zero, zero_mul, zero_add] at h5
    refine h5.congr' (hBl.mono fun ν h => ?_)
    rw [← h]; ring
  obtain ⟨r, hr, hsub, S, hb⟩ := hlb y hy
  have h5 := holo_slope U hr (hΦ.mono fun ν h => h.diff.mono hsub) hb (h4 y hy) hBll
  have h6 := V_lim (𝓕 := U) hC hS (Z := fun ν => (Z ν).toCyc) (s := fun ν => (t ν : ℂ) + π * I) (fun _ => 0) hk
    (by simpa only [re_line] using ht) (h2 y hy)
  refine tendsto_nhds_unique h6 ((h5.mul hβl).congr' ?_)
  filter_upwards [hΦ, hBl] with ν h7 h8
  have h9 := sub_smul_dslope (Φ ν) y (Bl (1 - Real.exp (t ν) : ℝ) y)
  have he0 : ((Real.exp (t ν) : ℝ) : ℂ) ≠ 0 := by exact_mod_cast (Real.exp_pos _).ne'
  rw [smul_eq_mul, h8] at h9
  rw [Cyc.V, h7.conj y hy, ← h9, exp_line]; field_simp

/-- `E(Φ_∞(y)) = C Q(y)` on `[0,1)` -/
lemma limit_E {G : ℂ → ℂ} (hG : DifferentiableOn ℂ G (ball 0 1)) (h0 : G 0 = 0)
    (hode : ∀ y ∈ ball (0 : ℂ) 1, V (G y) = deriv G y * (y * (1 + y) / (1 - y))) :
    ∃ c : ℂ, ∀ y ∈ Ico (0 : ℝ) 1, E (G y) = c * Qf y := by
  have hmem : ∀ y ∈ Ico (0 : ℝ) 1, (y : ℂ) ∈ ball (0 : ℂ) 1 := fun y hy => by
    rw [mem_ball_zero_iff, norm_real, Real.norm_of_nonneg hy.1]; exact hy.2
  let g : ℝ → ℂ := fun y => E (G y) * ((1 + (y : ℂ)) ^ 2 / (4 * y))
  have hg : ∀ y ∈ Ioo (0 : ℝ) 1, HasDerivWithinAt g 0 (Ioo 0 1) y := by
    intro y hy
    have hy' := hmem y ⟨hy.1.le, hy.2⟩
    have h1 : HasDerivAt G (deriv G y) y := (hG.differentiableAt (isOpen_ball.mem_nhds hy')).hasDerivAt
    have hyc : (y : ℂ) ≠ 0 := by exact_mod_cast hy.1.ne'
    have hy1 : (1 - y : ℂ) ≠ 0 := by
      have : 1 - y ≠ 0 := by linarith [hy.2]
      exact_mod_cast this
    have h2 := (Passage.E_deriv (G y)).comp (y : ℂ) h1
    have h3 : HasDerivAt (fun y : ℂ => (1 + y) ^ 2 / (4 * y))
        (((2 * (1 + (y : ℂ)) * 1) * (4 * (y : ℂ)) - (1 + (y : ℂ)) ^ 2 * 4) / (4 * (y : ℂ)) ^ 2) (y : ℂ) := by
      have a1 : HasDerivAt (fun y : ℂ => (1 + y) ^ 2) (2 * (1 + (y : ℂ)) * 1) (y : ℂ) := by
        simpa using ((hasDerivAt_id' (y : ℂ)).const_add 1).fun_pow 2
      have a2 : HasDerivAt (fun y : ℂ => 4 * y) 4 (y : ℂ) := by simpa using (hasDerivAt_id' (y : ℂ)).const_mul 4
      exact a1.div a2 (mul_ne_zero (by norm_num) hyc)
    have h4 := (h2.mul h3).comp_ofReal
    refine (h4.congr_deriv ?_).hasDerivWithinAt
    have h5 : E (G y) = 2 * π * I * exp (-(2 * π * I * G y)) * V (G y) := by
      have h6 : exp (2 * π * I * G y) * exp (-(2 * π * I * G y)) = 1 := by rw [← exp_add]; simp
      have h7 := Passage.tpi_ne
      unfold E V; field_simp; linear_combination -h6
    simp only [Function.comp_apply]
    rw [h5, hode y hy']
    field_simp; ring
  refine ⟨g (1 / 2), fun y hy => ?_⟩
  rcases eq_or_lt_of_le hy.1 with h | h
  · rw [← h]; simp [h0, Qf, E]
  · have h1 := (convex_Ioo (0 : ℝ) 1).norm_image_sub_le_of_norm_hasDerivWithin_le hg (C := 0)
      (fun _ _ => by simp) (x := 1 / 2) (y := y) (by norm_num) ⟨h, hy.2⟩
    rw [zero_mul, norm_le_zero_iff, sub_eq_zero] at h1
    rw [← h1]; simp only [g, Qf]; push_cast
    have hyc : (y : ℂ) ≠ 0 := by exact_mod_cast h.ne'
    have hy1 : (1 + y : ℂ) ≠ 0 := by
      have : 1 + y ≠ 0 := by linarith
      exact_mod_cast this
    field_simp

lemma lift_eq {G : ℂ → ℂ} (hG : DifferentiableOn ℂ G (ball 0 1)) (h0 : G 0 = 0) {ℓ : ℝ → ℂ}
    (hl : ContinuousOn ℓ (Ico 0 1)) (hl0 : ℓ 0 = 0) (he : ∀ y ∈ Ico (0 : ℝ) 1, exp (ℓ y) = 1 - E (G y)) :
    ∀ y ∈ Ico (0 : ℝ) 1, G y = -(1 / (2 * π * I)) * ℓ y := by
  have hmem : ∀ y ∈ Ico (0 : ℝ) 1, (y : ℂ) ∈ ball (0 : ℂ) 1 := fun y hy => by
    rw [mem_ball_zero_iff, norm_real, Real.norm_of_nonneg hy.1]; exact hy.2
  intro y hy
  have h1 := Passage.const_of_exp (U := Ico (0 : ℝ) 1) (f := fun y : ℝ => 2 * π * I * G y + ℓ y) isPreconnected_Ico
    ((continuousOn_const.mul (hG.continuousOn.comp continuous_ofReal.continuousOn hmem)).add hl)
    (fun y hy => by
      rw [exp_add, he y hy, E, sub_sub_cancel, ← exp_add]; simp) hy (t := 0) ⟨le_rfl, one_pos⟩
  simp only [ofReal_zero, h0, hl0, mul_zero, add_zero] at h1
  have := Passage.tpi_ne
  field_simp; linear_combination h1

/-- The limit in the proof of Lemma 16.2 is `L ∘ Q`. That the constant is `1` is proved here from
Proposition 15.5(c), in place of the comparison of inverse branches in the paper. -/
lemma limit_Phi (hC : 0 < C) (hS : Schottky) (U : Ultrafilter ℕ) {Z : ℕ → Sat C Λ} {t : ℕ → ℝ} {Φ : ℕ → ℂ → ℂ}
    (hk : Tendsto (fun ν => (Z ν).k) U atTop) (ht : Tendsto t U atBot) (hΦ : ∀ᶠ ν in U, PhiData (Z ν) (t ν) (Φ ν)) :
    ∀ (x : ℕ → ℝ) (y : ℝ), y ∈ Ico (0 : ℝ) 1 → Tendsto x U (𝓝 y) →
      Tendsto (fun ν => Φ ν (x ν)) U (𝓝 (L (Qf y))) := by
  obtain ⟨G, hG, h0, hGc, hode⟩ := limit_ode hC hS U hk ht hΦ
  obtain ⟨c, hc⟩ := limit_E hG h0 hode
  have hmem : ∀ y ∈ Ico (0 : ℝ) 1, (y : ℂ) ∈ ball (0 : ℂ) 1 := fun y hy => by
    rw [mem_ball_zero_iff, norm_real, Real.norm_of_nonneg hy.1]; exact hy.2
  have hGc' : ∀ (x : ℕ → ℝ) (y : ℝ), y ∈ Ico (0 : ℝ) 1 → Tendsto x U (𝓝 y) →
      Tendsto (fun ν => Φ ν (x ν)) U (𝓝 (G y)) := fun x y hy hx =>
    hGc _ _ (hmem y hy) ((continuous_ofReal.tendsto y).comp hx)
  have hQc : ContinuousOn Qf (Ico 0 1) := by
    have a1 : ContinuousOn (fun y : ℝ => 4 * y) (Ico 0 1) := by fun_prop
    have a2 : ContinuousOn (fun y : ℝ => (1 + y) ^ 2) (Ico 0 1) := by fun_prop
    exact a1.div a2 fun y hy => by have := hy.1; positivity
  -- the limit is unbounded, by Proposition 15.5(c)
  have hunb : ∀ K : ℝ, 0 ≤ K → ∃ y ∈ Ico (0 : ℝ) 1, K ≤ ‖G y‖ := by
    intro K hK
    obtain ⟨η, hη, h1⟩ := Cyc.prop_15_5_c (C := C) (Λ := Λ) hC hS hK
    have h2 := (tendsto_lim (𝓕 := (U : Filter ℕ)) (Z := fun ν => (Z ν).toCyc) (s := fun ν => (t ν : ℂ) + π * I)
      (fun _ => 0) hk (by simpa only [re_line] using ht)).eventually h1
    have hexp : Tendsto (fun ν => Real.exp (t ν)) U (𝓝 0) := Real.tendsto_exp_atBot.comp ht
    let m : ℕ → ℕ := fun ν => ⌊η / (2 * Real.exp (t ν))⌋₊
    have h3 : ∀ᶠ ν in U, Qf (orb (1 - Real.exp (t ν)) (m ν)) ∈ Icc (0 : ℝ) (Real.exp (-(η / 4))) ∧
        orb (1 - Real.exp (t ν)) (m ν) = Yf (Qf (orb (1 - Real.exp (t ν)) (m ν))) ∧
        K ≤ ‖Φ ν (orb (1 - Real.exp (t ν)) (m ν))‖ := by
      filter_upwards [h2, hΦ, ht.eventually_lt_atBot 0, ht.eventually_lt_atBot Λ,
        hexp.eventually_lt_const (show (0 : ℝ) < η / 6 by positivity)] with ν h2 h3 h4 h5 h6
      have he := Real.exp_pos (t ν)
      have he1 := Real.exp_lt_one_iff.2 h4
      have hρ : 1 - Real.exp (t ν) < 1 := by linarith
      have hρ0 : 0 < 1 - Real.exp (t ν) := by linarith
      have a1 : (m ν : ℝ) * Real.exp (t ν) ≤ η / 2 := by
        have := Nat.floor_le (show 0 ≤ η / (2 * Real.exp (t ν)) by positivity)
        calc _ ≤ η / (2 * Real.exp (t ν)) * Real.exp (t ν) := by gcongr
          _ = _ := by field_simp
      have a2 : η / 2 - Real.exp (t ν) ≤ (m ν : ℝ) * Real.exp (t ν) := by
        have := Nat.lt_floor_add_one (η / (2 * Real.exp (t ν)))
        have a3 : η / 2 = η / (2 * Real.exp (t ν)) * Real.exp (t ν) := by field_simp
        rw [a3]; change _ ≤ (⌊η / (2 * Real.exp (t ν))⌋₊ : ℝ) * _
        nlinarith
      have hom := orb_mem hρ hρ0 (m ν)
      refine ⟨⟨Qf_nonneg hom.1, (Qorb_le hρ hρ0 _).trans ?_⟩, (Yf_Qf hom.1 (orb_lt hρ hρ0 _)).symm, ?_⟩
      · calc (1 - Real.exp (t ν)) ^ m ν ≤ (Real.exp (-Real.exp (t ν))) ^ m ν := by
              gcongr; linarith [Real.add_one_le_exp (-Real.exp (t ν))]
          _ = Real.exp (-(m ν * Real.exp (t ν))) := by rw [← Real.exp_natCast_mul]; ring_nf
          _ ≤ _ := Real.exp_le_exp.2 (by linarith)
      · rw [h3.orbit h5 h4]
        exact (h2 (m ν) (by
          rw [exp_line, norm_neg, norm_real, Real.norm_of_nonneg he.le]; linarith) (m ν * (Z ν).n + 0)
          (by nlinarith [(Z ν).n_pos])).le
    obtain ⟨q, hq, hql⟩ := exists_ulim_mem U isCompact_Icc (h3.mono fun ν h => h.1)
    have hq1 : q < 1 := hq.2.trans_lt (Real.exp_lt_one_iff.2 (by linarith))
    have h4 : Tendsto (fun ν => orb (1 - Real.exp (t ν)) (m ν)) U (𝓝 (Yf q)) :=
      ((Yf_cont.tendsto q).comp hql).congr' (h3.mono fun ν h => h.2.1.symm)
    have hY := Yf_mem hq.1 hq1
    exact ⟨Yf q, hY, ge_of_tendsto (hGc' _ _ hY h4).norm (h3.mono fun ν h => h.2.2)⟩
  -- the constant is `1`
  have hc1 : c = 1 := by
    by_contra hne
    have hslit : ∀ q ∈ Icc (0 : ℝ) 1, 1 - c * q ∈ slitPlane := by
      intro q hq
      by_contra hns
      rw [mem_slitPlane_iff, not_or, not_lt, not_not] at hns
      obtain ⟨h1, h2⟩ := hns
      set r := (c * q).re with hr
      have h3 : c * q = (r : ℂ) := by
        apply Complex.ext
        · simp [hr]
        · rw [ofReal_im]; rw [sub_im, one_im] at h2; linarith
      have h4 : 1 ≤ r := by rw [sub_re, one_re] at h1; linarith
      have hqr : q / r ∈ Icc (0 : ℝ) 1 := ⟨div_nonneg hq.1 (by linarith), div_le_one_of_le₀ (by linarith [hq.2]) (by linarith)⟩
      have h5 : c * (q / r : ℝ) = 1 := by
        have : (r : ℂ) ≠ 0 := by exact_mod_cast (by linarith : r ≠ 0)
        push_cast; rw [← mul_div_assoc, h3, div_self this]
      rcases eq_or_lt_of_le hqr.2 with h6 | h6
      · rw [h6] at h5; exact hne (by simpa using h5)
      · have h7 := hc _ (Yf_mem hqr.1 h6)
        rw [Qf_Yf hqr.2, h5, E] at h7
        exact exp_ne_zero _ (sub_eq_self.1 h7)
    have hlc : ContinuousOn (fun q : ℝ => Complex.log (1 - c * q)) (Icc 0 1) :=
      ContinuousOn.clog (by fun_prop) hslit
    obtain ⟨B, hB⟩ := (isCompact_Icc.image_of_continuousOn hlc).isBounded.exists_norm_le
    have hQm : ∀ y ∈ Ico (0 : ℝ) 1, Qf y ∈ Icc (0 : ℝ) 1 := fun y hy => ⟨Qf_nonneg hy.1, (Qf_lt hy.1 hy.2).le⟩
    have h1 := lift_eq hG h0 (ℓ := fun y => Complex.log (1 - c * Qf y)) (hlc.comp hQc hQm) (by simp [Qf])
      (fun y hy => by rw [exp_log (slitPlane_ne_zero (hslit _ (hQm y hy))), hc y hy])
    obtain ⟨y, hy, h2⟩ := hunb (‖(-(1 / (2 * π * I)) : ℂ)‖ * |B| + 1) (by positivity)
    rw [h1 y hy, norm_mul] at h2
    have h3 := (hB _ (mem_image_of_mem _ (hQm y hy))).trans (le_abs_self B)
    have := mul_le_mul_of_nonneg_left h3 (norm_nonneg (-(1 / (2 * π * I)) : ℂ))
    linarith
  have hGL : ∀ y ∈ Ico (0 : ℝ) 1, G y = L (Qf y) := by
    have hpos : ∀ y ∈ Ico (0 : ℝ) 1, 0 < 1 - Qf y := fun y hy => by linarith [Qf_lt hy.1 hy.2]
    refine lift_eq hG h0 (ℓ := fun y => (Real.log (1 - Qf y) : ℝ)) ?_ (by simp [Qf]) (fun y hy => ?_)
    · exact continuous_ofReal.comp_continuousOn ((continuousOn_const.sub hQc).log fun y hy => (hpos y hy).ne')
    · rw [← ofReal_exp, Real.exp_log (hpos y hy), hc y hy, hc1]; push_cast; ring
  intro x y hy hx
  rw [← hGL y hy]; exact hGc' x y hy hx

end

end MLC.Visits
