/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.SiblingPassage.Components

@[expose] public section

/-! # SiblingPassage, Logarithm

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

/-! ### part E -/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.SibP
open MLC.Passage (Comp PassageHyp ell g kap hq cover X tpi_ne)
open MLC.Chains (UU ll JJ)

/-- the position of `z` in the chart at the turn `j` -/
noncomputable def pos (c : Comp) (j : ℕ) (v z : ℂ) : ℂ := (z - c.u j v) / c.e j v

lemma ch_pos {c : Comp} {j : ℕ} {v : ℂ} (he : c.e j v ≠ 0) (z : ℂ) : c.ch j v (pos c j v z) = z := by
  rw [Comp.ch, pos]; field_simp; ring

lemma pos_ch {c : Comp} {j : ℕ} {v : ℂ} (he : c.e j v ≠ 0) (x : ℂ) : pos c j v (c.ch j v x) = x := by
  rw [Comp.ch, pos]; field_simp; ring

lemma pos_change {c : Comp} {m J : ℕ} {v : ℂ} (he : c.e m v ≠ 0) (z : ℂ) :
    pos c J v z = (c.u m v - c.u J v) / c.e J v + c.e m v / c.e J v * pos c m v z := by
  rcases eq_or_ne (c.e J v) 0 with h | h
  · simp [pos, h]
  · unfold pos; field_simp; ring

lemma ev_all' {ι X : Type*} [Nonempty X] {L : Filter ι} {Q P : ι → X → Prop}
    (h : ∀ x : ι → X, ∀ M ≤ L, (∀ᶠ i in M, Q i (x i)) → ∀ᶠ i in M, P i (x i)) :
    ∀ᶠ i in L, ∀ x, Q i x → P i x := by
  refine ev_all fun x => ?_
  have := h x (L ⊓ 𝓟 {i | Q i (x i)}) inf_le_left (eventually_inf_principal.2 (Eventually.of_forall fun _ h => h))
  exact eventually_inf_principal.1 this

/-! ## The logarithm on the imaginary axis -/

lemma ell_I {t : ℝ} (ht : |t| < 1) : ell (2 * π * I * t) = π * I * t + (Real.log (Real.sinc (π * t)) : ℝ) := by
  have hn : ∀ s : ℝ, |s| < 1 → ‖(2 * π * I * s : ℂ)‖ < 2 * π := fun s hs => by
    rw [norm_mul, Passage.norm_tpi, Complex.norm_real, Real.norm_eq_abs]; nlinarith [Real.pi_pos]
  have hs0 : ∀ s : ℝ, |s| < 1 → 0 < Real.sinc (π * s) := by
    have h1 : ∀ s : ℝ, 0 < s → s < 1 → 0 < Real.sinc (π * s) := fun s h0 h1 => by
      rw [Real.sinc_of_ne_zero (by positivity)]
      exact div_pos (Real.sin_pos_of_pos_of_lt_pi (by positivity) (by nlinarith [Real.pi_pos])) (by positivity)
    intro s hs
    rw [abs_lt] at hs
    rcases lt_trichotomy s 0 with h | rfl | h
    · have := h1 (-s) (by linarith) (by linarith)
      rwa [mul_neg, Real.sinc_neg] at this
    · simp
    · exact h1 s h hs.2
  have key := Passage.const_of_exp (U := Ioo (-1 : ℝ) 1)
    (f := fun s : ℝ => ell (2 * π * I * s) - π * I * s - (Real.log (Real.sinc (π * s)) : ℝ)) isPreconnected_Ioo
    ?_ ?_ (s := t) (t := 0) (abs_lt.1 ht) (by simp)
  · simp only [Complex.ofReal_zero, mul_zero, Passage.ell_zero, Real.sinc_zero, Real.log_one, sub_zero] at key
    linear_combination key
  · refine ContinuousOn.sub (ContinuousOn.sub ?_ (by fun_prop)) ?_
    · refine Passage.ell_diff.continuousOn.comp (by fun_prop) fun s hs => ?_
      rw [mem_ball_zero_iff]; exact hn s (abs_lt.2 hs)
    · refine Complex.continuous_ofReal.comp_continuousOn (ContinuousOn.log ?_ fun s hs => (hs0 s (abs_lt.2 hs)).ne')
      exact (Real.continuous_sinc.comp (continuous_const.mul continuous_id)).continuousOn
  · intro s hs
    have hs' := abs_lt.2 hs
    rw [Complex.exp_sub, Complex.exp_sub, Passage.exp_ell (hn s hs'), ← Complex.ofReal_exp,
      Real.exp_log (hs0 s hs')]
    have h1 : (Real.sinc (π * s) : ℂ) ≠ 0 := by exact_mod_cast (hs0 s hs').ne'
    have h2 := Complex.exp_ne_zero (π * I * s)
    rw [div_div, div_eq_one_iff_eq (mul_ne_zero h2 h1)]
    rcases eq_or_ne s 0 with rfl | h0
    · simp [Passage.hq_zero]
    · have h3 : (2 * π * I * s : ℂ) ≠ 0 := mul_ne_zero tpi_ne (by exact_mod_cast h0)
      apply mul_left_cancel₀ h3
      rw [Passage.hq_mul, Real.sinc_of_ne_zero (mul_ne_zero Real.pi_ne_zero h0)]
      have h4 : exp (2 * π * I * s) = exp (π * I * s) * exp (π * I * s) := by rw [← Complex.exp_add]; ring_nf
      have h5 : exp (π * I * s) * exp (-(π * I * s)) = 1 := by rw [← Complex.exp_add]; simp
      have h6 : 2 * I * Complex.sin (π * s) = exp (π * I * s) - exp (-(π * I * s)) := by
        rw [Complex.sin, show -(π * s : ℂ) * I = -(π * I * s) by ring, show (π * s : ℂ) * I = π * I * s by ring]
        linear_combination (exp (-(π * I * s)) - exp (π * I * s)) * Complex.I_mul_I
      push_cast
      have h7 : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
      have h8 : (s : ℂ) ≠ 0 := by exact_mod_cast h0
      rw [h4]
      field_simp
      linear_combination h5 - exp (π * I * s) * h6

/-- The entering position in the proof of Lemma 20.3: at the time ratio `(1-ε)/ε` and `a = 2πiε` the logarithm in (17.2)
is `-πi`, so the position is `0`. -/
lemma posW_ret {ε : ℝ} (h0 : 0 < ε) (h1 : ε < 1) : posW ((1 - ε) / ε) (2 * π * I * ε) = 0 := by
  have h2 : 0 < 1 - ε := by linarith
  have hεc : (ε : ℂ) ≠ 0 := by exact_mod_cast h0.ne'
  have e1 : (-(((1 - ε) / ε : ℝ) : ℂ)) * (2 * π * I * ε) = 2 * π * I * ((-(1 - ε) : ℝ) : ℂ) := by
    push_cast; field_simp
  rw [posW, e1, ell_I (by rw [abs_neg, abs_of_pos h2]; linarith), ell_I (by rwa [abs_of_pos h0]),
    mul_neg π, Real.sinc_neg]
  have hs : 0 < Real.sin (π * ε) := Real.sin_pos_of_pos_of_lt_pi (by positivity) (by nlinarith [Real.pi_pos])
  have h3 : Real.log ((1 - ε) / ε) + Real.log (Real.sinc (π * (1 - ε))) = Real.log (Real.sinc (π * ε)) := by
    rw [Real.sinc_of_ne_zero (by positivity), Real.sinc_of_ne_zero (by positivity),
      show π * (1 - ε) = π - π * ε by ring, Real.sin_pi_sub, ← Real.log_mul (by positivity)
        (div_pos hs (by nlinarith [Real.pi_pos])).ne']
    congr 1
    have : π - π * ε ≠ 0 := by nlinarith [Real.pi_pos]
    rw [show π - π * ε = π * (1 - ε) by ring]
    field_simp
  have h4 : (Real.log ((1 - ε) / ε) : ℂ) + (Real.log (Real.sinc (π * (1 - ε))) : ℂ)
      = (Real.log (Real.sinc (π * ε)) : ℂ) := by exact_mod_cast h3
  have h5 := tpi_ne
  have h6 : (Real.log ((1 - ε) / ε) : ℂ) + (π * I * ((-(1 - ε) : ℝ) : ℂ) + (Real.log (Real.sinc (π * (1 - ε))) : ℂ))
      - (π * I * ε + (Real.log (Real.sinc (π * ε)) : ℂ)) = -(π * I) := by
    push_cast; linear_combination h4
  rw [h6]; field_simp; ring

section
variable {ι : Type*} {S : ι → Rec} {r : ℝ} {L : Filter ι}

/-- (16.3) along a sequence, with the ratio of the units -/
lemma seq_change (H : Fam S r) (hk : Tendsto (fun i => (S i).k) L atTop) {ε : ℝ} (hε : 0 < ε) (hε' : ε < 2 * π)
    {m J : ι → ℕ} {v : ι → ℂ} (hm : Tendsto m L atTop) (hJ : Tendsto J L atTop) {r' : ℝ} (hr' : 0 < r')
    (hr1 : r' ≤ 1) (h1 : ∀ᶠ i in L, r' * J i ≤ m i) (h2 : ∀ᶠ i in L, r' * m i ≤ J i)
    (hv : ∀ᶠ i in L, ‖(m i : ℂ) * v i‖ ≤ 2 * π - ε) (hv' : ∀ᶠ i in L, ‖(J i : ℂ) * v i‖ ≤ 2 * π - ε) :
    Tendsto (fun i => (S i).comp.e (m i) (v i) / (S i).comp.e (J i) (v i)) L (𝓝 1) ∧
    Tendsto (fun i => ((S i).comp.u (m i) (v i) - (S i).comp.u (J i) (v i)) / (S i).comp.e (J i) (v i)
      - posU (m i / J i) (J i * v i)) L (𝓝 0) := by
  constructor <;> rw [Metric.tendsto_nhds] <;> intro δ hδ <;>
    obtain ⟨k₀, J₀, h⟩ := prop_16_5d H.pass hε hε' hr' hr1 (half_pos hδ) <;>
    filter_upwards [hk.eventually_ge_atTop k₀, hm.eventually_ge_atTop J₀, hJ.eventually_ge_atTop J₀, h1, h2, hv,
      hv'] with i a1 a2 a3 a4 a5 a6 a7 <;>
    have := h i a1 _ _ a2 a3 a4 a5 _ a6 a7
  · rw [dist_eq_norm]; exact this.1.trans_lt (by linarith)
  · rw [dist_zero_right]; exact this.2.trans_lt (by linarith)

lemma UU_nonneg (p : ℕ) : 1 ≤ UU p := by rw [UU]; nlinarith [sq_nonneg (Real.log (2 * p))]

/-- (17.2) along a sequence -/
lemma seq_172 (H : Fam S r) (hk : Tendsto (fun i => (S i).k) L atTop) {σ₀ σ₁ M : ℝ} (h0 : 0 < σ₀) (hM : M < 2 * π)
    {J : ι → ℕ} {s : ι → ℝ} {v : ι → ℂ} (hJ : Tendsto (fun i => UU (S i).p / J i) L (𝓝 0))
    (hJ0 : ∀ᶠ i in L, 0 < J i) (hK : ∀ᶠ i in L, (s i / J i, (J i : ℂ) * v i) ∈ Kc σ₀ σ₁ M) :
    (∀ᶠ i in L, (S i).G (v i) 0 < (2 : ℝ) ^ (-((S i).n * s i))) ∧
    Tendsto (fun i => pos (S i).comp (J i) (v i) ((S i).w (v i) (s i)) - posW (s i / J i) (J i * v i)) L (𝓝 0) := by
  have key : ∀ δ : ℝ, 0 < δ → ∀ᶠ i in L, (S i).G (v i) 0 < (2 : ℝ) ^ (-((S i).n * s i)) ∧
      ‖pos (S i).comp (J i) (v i) ((S i).w (v i) (s i)) - posW (s i / J i) (J i * v i)‖ ≤ δ := by
    intro δ hδ
    obtain ⟨k₀, C, h⟩ := H.h1710 _ (Kc_compact σ₀ σ₁ M) (Kc_sub h0 hM) δ hδ
    have h1 : ∀ᶠ i in L, UU (S i).p / J i < 1 / (|C| + 1) := hJ.eventually_lt_const (by positivity)
    filter_upwards [hk.eventually_ge_atTop k₀, h1, hJ0, hK] with i a1 a2 a3 a4
    refine h i a1 _ ?_ _ _ a4
    have a5 : (0 : ℝ) < J i := by exact_mod_cast a3
    rw [div_lt_div_iff₀ a5 (by positivity)] at a2
    have := UU_nonneg (S i).p
    nlinarith [le_abs_self C]
  refine ⟨(key 1 one_pos).mono fun i h => h.1, ?_⟩
  rw [Metric.tendsto_nhds]
  intro δ hδ
  refine (key _ (half_pos hδ)).mono fun i h => ?_
  rw [dist_zero_right]; exact h.2.trans_lt (by linarith)

/-! ## Powers of `q` -/

lemma Lg.qr (hL : Lg S L) : Tendsto (fun i => ((S i).q : ℝ)) L atTop := tendsto_natCast_atTop_atTop.comp hL.q_top

lemma Lg.rpow_top (hL : Lg S L) {a : ℝ} (ha : 0 < a) : Tendsto (fun i => ((S i).q : ℝ) ^ a) L atTop :=
  (tendsto_rpow_atTop ha).comp hL.qr

lemma Lg.rpow_small (hL : Lg S L) {a b : ℝ} (hab : a < b) {δ : ℝ} (hδ : 0 < δ) :
    ∀ᶠ i in L, ((S i).q : ℝ) ^ a ≤ δ * ((S i).q : ℝ) ^ b := by
  filter_upwards [(hL.rpow_top (sub_pos.2 hab)).eventually_ge_atTop (1 / δ), hL.qr.eventually_gt_atTop 0] with i h1 h2
  have h3 : ((S i).q : ℝ) ^ b = ((S i).q : ℝ) ^ a * ((S i).q : ℝ) ^ (b - a) := by
    rw [← Real.rpow_add h2]; congr 1; ring
  rw [div_le_iff₀ hδ] at h1
  have h4 : 0 < ((S i).q : ℝ) ^ a := Real.rpow_pos_of_pos h2 _
  rw [h3]; nlinarith

lemma ls_le (q : ℕ) : (ls q : ℝ) ≤ (q : ℝ) ^ (1 / 25 : ℝ) := Nat.floor_le (by positivity)

lemma Lg.ls_ge (hL : Lg S L) : ∀ᶠ i in L, ((S i).q : ℝ) ^ (1 / 25 : ℝ) / 2 ≤ ls (S i).q := by
  filter_upwards [(hL.rpow_top (a := 1 / 25) (by norm_num)).eventually_ge_atTop 2] with i h
  have := Nat.lt_floor_add_one (((S i).q : ℝ) ^ (1 / 25 : ℝ))
  rw [ls]; linarith

lemma Lg.ls_top (hL : Lg S L) : Tendsto (fun i => ls (S i).q) L atTop :=
  tendsto_nat_floor_atTop.comp (hL.rpow_top (by norm_num))

/-- `U = o(j)` if `j ≥ l_*` -/
lemma Lg.U_ls (hL : Lg S L) {j : ι → ℕ} (hj : ∀ᶠ i in L, ls (S i).q ≤ j i) :
    Tendsto (fun i => UU (S i).p / j i) L (𝓝 0) := by
  have h1 := (hL.U_small (1 / 25) (by norm_num)).const_mul 2
  rw [mul_zero] at h1
  refine squeeze_zero' (Eventually.of_forall fun i => ?_) ?_ h1
  · have := UU_nonneg (S i).p; positivity
  · filter_upwards [hL.ls_ge, hj, (hL.rpow_top (a := 1 / 25) (by norm_num)).eventually_gt_atTop 0] with i a1 a2 a3
    have a4 : (ls (S i).q : ℝ) ≤ j i := by exact_mod_cast a2
    have := UU_nonneg (S i).p
    have a5 : (0 : ℝ) < j i := by linarith
    rw [← mul_div_assoc, div_le_div_iff₀ a5 a3]
    nlinarith

/-! ## The parameter `T = 2πi/v = q + τ` -/

/-- `T = q + τ` at the parameter `v` -/
def Tq (q : ℕ) (v τ : ℂ) : Prop := 2 * π * I / v = q + τ

lemma Tq.bound {q : ℕ} {v τ : ℂ} (h : Tq q v τ) (hτ : ‖τ‖ ≤ q / 2) (hq : 0 < q) :
    v ≠ 0 ∧ (q - ‖τ‖) * ‖v‖ ≤ 2 * π ∧ (q : ℝ) * ‖v‖ ≤ 4 * π ∧ ‖(q : ℂ) * v - 2 * π * I‖ ≤ 4 * π * (‖τ‖ / q) := by
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  have h1 : (q : ℝ) - ‖τ‖ ≤ ‖(q : ℂ) + τ‖ := by
    have := norm_sub_le ((q : ℂ) + τ) τ
    rw [add_sub_cancel_right, Complex.norm_natCast] at this; linarith
  have hv : v ≠ 0 := by
    rintro rfl
    rw [Tq, div_zero] at h; rw [← h, norm_zero] at h1; linarith
  have h2 : (2 * π * I : ℂ) = (q + τ) * v := by rw [← h]; field_simp
  have h3 : 2 * π = ‖(q : ℂ) + τ‖ * ‖v‖ := by rw [← norm_mul, ← h2, Passage.norm_tpi]
  have hv' := norm_nonneg v
  have h4 : (q - ‖τ‖) * ‖v‖ ≤ 2 * π := by rw [h3]; gcongr
  have h5 : (q : ℝ) * ‖v‖ ≤ 4 * π := by nlinarith
  refine ⟨hv, h4, h5, ?_⟩
  rw [h2, show (q : ℂ) * v - (q + τ) * v = -(τ * v) by ring, norm_neg, norm_mul, ← mul_div_assoc, le_div_iff₀ hq']
  nlinarith [norm_nonneg τ]

/-- along a sequence with `|τ| = o(q)`: `qv → 2πi` -/
lemma Tq.lim {v τ : ι → ℂ} (hL : Lg S L) (h : ∀ᶠ i in L, Tq (S i).q (v i) (τ i))
    (hτ : Tendsto (fun i => ‖τ i‖ / (S i).q) L (𝓝 0)) :
    Tendsto (fun i => ((S i).q : ℂ) * v i) L (𝓝 (2 * π * I)) := by
  rw [tendsto_iff_norm_sub_tendsto_zero]
  have h1 := hτ.const_mul (4 * π)
  rw [mul_zero] at h1
  refine squeeze_zero' (Eventually.of_forall fun i => norm_nonneg _) ?_ h1
  filter_upwards [h, hτ.eventually_lt_const (show (0:ℝ) < 1 / 2 by norm_num), hL.q_top.eventually_gt_atTop 0]
    with i a1 a2 a3
  have a4 : (0 : ℝ) < (S i).q := by exact_mod_cast a3
  rw [div_lt_iff₀ a4] at a2
  exact (a1.bound (by linarith) a3).2.2.2

lemma Lg.tau_small (hL : Lg S L) {τ : ι → ℂ} {a : ℝ} (ha : a < 1)
    (h : ∀ᶠ i in L, ‖τ i‖ ≤ ((S i).q : ℝ) ^ a) : Tendsto (fun i => ‖τ i‖ / (S i).q) L (𝓝 0) := by
  rw [Metric.tendsto_nhds]
  intro δ hδ
  filter_upwards [hL.rpow_small ha (half_pos hδ), h, hL.qr.eventually_gt_atTop 0] with i a1 a2 a3
  rw [Real.rpow_one] at a1
  rw [dist_zero_right, Real.norm_of_nonneg (by positivity), div_lt_iff₀ a3]
  nlinarith

end

end MLC.SibP
