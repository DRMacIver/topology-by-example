/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.PropositionA3.Squares

@[expose] public section

/-! # PropositionA3, Integral Case

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)
open Bornology

section intcase
open MeasureTheory

lemma im_ne_ZZ {x : ℂ} (h : x.im ≠ 0) : x ∉ ZZ := by rintro ⟨n, rfl⟩; simp at h

lemma tendsto_WW : Tendsto WW (comap Complex.im atTop) (𝓝 0) := by
  rw [tendsto_zero_iff_norm_tendsto_zero]
  simp only [norm_WW]
  have h1 : Tendsto (fun t : ℝ => Real.exp (-(2 * π * t))) atTop (𝓝 0) :=
    Real.tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_id.const_mul_atTop (by positivity))
  exact h1.comp tendsto_comap

/-- the order of `Q` at the upper end -/
lemma upper_order {Q : ℂ → ℂ} {A₀ A₁ A₂ : ℂ} (hA : A₀ + A₁ + A₂ ≠ 0)
    (hQ : ∀ x ∉ ZZ, Q x * (WW x - 1) ^ 2 = A₀ + A₁ * WW x + A₂ * WW x ^ 2) :
    ∃ (m : ℕ) (c : ℂ), c ≠ 0 ∧ Tendsto (fun x => Q x / WW x ^ m) (comap Complex.im atTop) (𝓝 c) ∧ (A₀ = 0 → 1 ≤ m) ∧ (A₀ ≠ 0 → m = 0) := by
  have hev : ∀ᶠ x in comap Complex.im atTop, x ∉ ZZ ∧ WW x - 1 ≠ 0 := by
    filter_upwards [tendsto_comap.eventually (eventually_gt_atTop (0 : ℝ))] with x hx
    have h1 := im_ne_ZZ hx.ne'
    exact ⟨h1, fun h => h1 (WW_eq_one'.1 (sub_eq_zero.1 h))⟩
  have key : ∀ (m : ℕ) (P : ℂ → ℂ), Continuous P → (∀ W, A₀ + A₁ * W + A₂ * W ^ 2 = W ^ m * P W) →
      Tendsto (fun x => Q x / WW x ^ m) (comap Complex.im atTop) (𝓝 (P 0)) := by
    intro m P hP h
    have h1 : Tendsto (fun x => P (WW x) / (WW x - 1) ^ 2) (comap Complex.im atTop) (𝓝 (P 0 / (0 - 1) ^ 2)) :=
      ((hP.tendsto 0).comp tendsto_WW).div ((tendsto_WW.sub_const 1).pow 2) (by norm_num)
    rw [show P 0 / (0 - 1) ^ 2 = P 0 by norm_num] at h1
    refine h1.congr' (hev.mono fun x hx => ?_)
    have h2 := hQ x hx.1
    rw [h] at h2
    have h3 := pow_ne_zero m (WW_ne x)
    have h4 := hx.2
    rw [div_eq_div_iff (pow_ne_zero 2 h4) h3, h2]; ring
  by_cases h0 : A₀ = 0
  · by_cases h1 : A₁ = 0
    · refine ⟨2, A₂, by rw [h0, h1] at hA; simpa using hA, key 2 (fun _ => A₂) continuous_const fun W => by rw [h0, h1]; ring, fun _ => by norm_num,
        fun h => absurd h0 h⟩
    · refine ⟨1, A₁, h1, ?_, fun _ => le_rfl, fun h => absurd h0 h⟩
      have := key 1 (fun W => A₁ + A₂ * W) (by fun_prop) fun W => by rw [h0]; ring
      simpa using this
  · refine ⟨0, A₀, h0, ?_, fun h => absurd h h0, fun _ => rfl⟩
    have := key 0 (fun W => A₀ + A₁ * W + A₂ * W ^ 2) (by fun_prop) fun W => by ring
    simpa using this

/-- conclusions at the upper end -/
lemma upper_concl {s Q : ℂ → ℂ} (hs : Differentiable ℂ s) (hsp : ∀ x, s (x + 1) = s x) (hQp : ∀ x ∉ ZZ, Q (x + 1) = Q x) {A₀ A₁ A₂ : ℂ}
    (hA : A₀ + A₁ + A₂ ≠ 0) (hQ : ∀ x ∉ ZZ, Q x * (WW x - 1) ^ 2 = A₀ + A₁ * WW x + A₂ * WW x ^ 2) {θ : ℂ} (hθ : ‖θ‖ = 1)
    (hint : ∀ r : ℝ, 0 ≤ r → IntegrableOn (fun x => Ed θ (s x) (Q x)) (ball 0 r) ∧
      ∫ x in ball 0 r, Ed θ (s x) (Q x) ≤ (4 * r + 7) * (2 * π)) :
    (∃ y₀ M : ℝ, ∀ z : ℂ, y₀ ≤ z.im → ‖s z‖ ≤ M) ∧ (A₀ = 0 → ∀ σ : ℂ, (∀ x, s x = σ) → σ = 0) ∧
      (A₀ ≠ 0 → ∃ y₀ a : ℝ, 0 < a ∧ ∀ z : ℂ, y₀ ≤ z.im → a ≤ ‖Q z‖) := by
  obtain ⟨m, c, hc, hlim, hm1, hm0⟩ := upper_order hA hQ
  have hE0 : ∀ x, 0 ≤ Ed θ (s x) (Q x) := fun x => Ed_nonneg hθ _ _
  have hEp : ∀ x ∉ ZZ, Ed θ (s (x + 1)) (Q (x + 1)) = Ed θ (s x) (Q x) := fun x hx => by rw [hsp, hQp x hx]
  have hsum := sq_sum (E := fun x => Ed θ (s x) (Q x)) hE0 hEp hint
  refine ⟨?_, ?_, ?_⟩
  · have hgd : Differentiable ℂ fun x => s x * (WW x ^ m)⁻¹ := hs.mul ((differentiable_WW.pow m).inv fun x => pow_ne_zero m (WW_ne x))
    obtain ⟨G, hG⟩ := hgd.isExactOn_univ
    have hG : ∀ x, HasDerivAt G (s x * (WW x ^ m)⁻¹) x := fun x => hG x (mem_univ x)
    have hd : ∀ x, HasDerivAt (fun x => G (x + 1) - G x) 0 x := fun x => by
      have h1 := (HasDerivAt.comp_add_const x 1 (hG (x + 1))).fun_sub (hG x)
      rwa [hsp, WW_add_one, sub_self] at h1
    have hγ : ∀ x, G (x + 1) - G x = G (0 + 1) - G 0 := fun x =>
      is_const_of_deriv_eq_zero (fun x => (hd x).differentiableAt) (fun x => (hd x).deriv) x 0
    obtain ⟨y₀, hy₀⟩ := upper_end hs hc hlim hθ (fun r hr => (hint r hr).1) hG hγ
    refine ⟨y₀, 4 * (8 * π) + 4 * ‖G (0 + 1) - G 0‖, fun z hz => (hy₀ z hz).trans ?_⟩
    have := hsum z (Or.inl rfl) 1
    simp only [Finset.range_one, Finset.sum_singleton, Nat.cast_zero, zero_mul, add_zero] at this
    linarith
  · intro h0 σ hσ
    have hm := hm1 h0
    have hmc : (m : ℂ) ≠ 0 := by exact_mod_cast (by omega : m ≠ 0)
    have hpi : (π : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 Real.pi_ne_zero
    have hG : ∀ x, HasDerivAt (fun x => -σ / (2 * π * I * m) * (WW x ^ m)⁻¹) (s x * (WW x ^ m)⁻¹) x := fun x => by
      have hW := WW_ne x
      have h1 := (((hasDerivAt_WW x).fun_pow m).fun_inv (pow_ne_zero m hW)).const_mul (-σ / (2 * π * I * m))
      refine h1.congr_deriv ?_
      rw [hσ]
      obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
      have := I_ne_zero
      rw [Nat.add_sub_cancel]
      field_simp
      ring
    obtain ⟨y₀, hy₀⟩ := upper_end hs hc hlim hθ (fun r hr => (hint r hr).1) hG (γ := 0) (fun x => by rw [WW_add_one, sub_self])
    by_contra hne
    have hσ0 := norm_pos_iff.2 hne
    obtain ⟨K, hK⟩ := exists_nat_gt (4 * (8 * π) / ‖σ‖)
    rw [div_lt_iff₀ hσ0] at hK
    have h1 := hsum ((y₀ : ℂ) * I) (Or.inl rfl) K
    have h2 : ∑ k ∈ Finset.range K, ‖σ‖ ≤ ∑ k ∈ Finset.range K, 4 * ∫ x in sq ((y₀ : ℂ) * I + k * I), Ed θ (s x) (Q x) :=
      Finset.sum_le_sum fun k _ => by
        have := hy₀ ((y₀ : ℂ) * I + k * I) (by simp)
        rwa [hσ, norm_zero, mul_zero, add_zero] at this
    rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, ← Finset.mul_sum] at h2
    linarith
  · intro h0
    have hm := hm0 h0
    subst hm
    have hc0 := norm_pos_iff.2 hc
    obtain ⟨y₀, hy₀⟩ := eventually_atTop.1 (eventually_comap.1 (hlim.norm.eventually (lt_mem_nhds (show ‖c‖ / 2 < ‖c‖ by linarith))))
    refine ⟨y₀, ‖c‖ / 2, half_pos hc0, fun z hz => ?_⟩
    have := hy₀ z.im hz z rfl
    simp only [pow_zero, div_one] at this
    exact this.le

/-- a continuous function of period `1` is bounded on horizontal strips; the maximum is attained -/
lemma strip_max {F : ℂ → ℝ} (hF : Continuous F) (hp : ∀ x, F (x + 1) = F x) {y : ℝ} (hy : 0 ≤ y) :
    ∃ x₀ : ℂ, |x₀.im| ≤ y ∧ ∀ x : ℂ, |x.im| ≤ y → F x ≤ F x₀ := by
  have hK : IsCompact (closedBall (0 : ℂ) (1 + y) ∩ {x | |x.im| ≤ y}) :=
    (isCompact_closedBall _ _).inter_right (isClosed_le Complex.continuous_im.abs continuous_const)
  obtain ⟨x₀, h1, h2⟩ := hK.exists_isMaxOn ⟨0, mem_closedBall_self (by positivity), by simpa using hy⟩ hF.continuousOn
  refine ⟨x₀, h1.2, fun x hx => ?_⟩
  have h3 : F (x + (-⌊x.re⌋ : ℤ)) = F x := periodic_int hp x _
  rw [← h3]
  have h4 : (x + ((-⌊x.re⌋ : ℤ) : ℂ)).re = Int.fract x.re := by
    rw [Complex.add_re, Complex.intCast_re, Int.cast_neg]; exact (sub_eq_add_neg _ _).symm
  have h5 : (x + ((-⌊x.re⌋ : ℤ) : ℂ)).im = x.im := by simp
  refine h2 ⟨mem_closedBall_zero_iff.2 ((Complex.norm_le_abs_re_add_abs_im _).trans ?_), by show |_| ≤ y; rw [h5]; exact hx⟩
  rw [h4, h5, abs_of_nonneg (Int.fract_nonneg _)]
  linarith [Int.fract_lt_one x.re]

/-- the growth of `v` if `Q` stays away from `0` at both ends -/
lemma vert_growth {v Q : ℂ → ℂ} {σ : ℂ} (hv : Differentiable ℂ v) (hvp : ∀ x, v (x + 1) = v x) (hQ : DifferentiableOn ℂ Q ZZᶜ)
    (hQp : ∀ x ∉ ZZ, Q (x + 1) = Q x) (hSS : ∀ x ∉ ZZ, σ = SS v Q x) {a Y : ℝ} (ha : 0 < a) (hY : 1 ≤ Y)
    (hlow : ∀ x : ℂ, Y ≤ |x.im| → a ≤ ‖Q x‖) : ∃ C, ∀ x, ‖v x‖ ≤ C * (1 + ‖x‖) := by
  have hY0 : 0 ≤ Y := by linarith
  have hZ : ∀ x : ℂ, Y ≤ |x.im| → x ∉ ZZ := fun x hx => im_ne_ZZ fun h => by rw [h, abs_zero] at hx; linarith
  have hd : ∀ x : ℂ, Y ≤ |x.im| → HasDerivAt (fun x => v x ^ 2 * Q x) (v x * σ) x := fun x hx =>
    hasDerivAt_sq (s := fun _ => σ) (hv x) (hQ.differentiableAt (isClosed_ZZ.isOpen_compl.mem_nhds (hZ x hx))) (hSS x (hZ x hx))
  obtain ⟨x₁, -, hV₀⟩ := strip_max hv.continuous.norm (fun x => by rw [hvp]) hY0
  -- the values on `|Im x| = Y`
  obtain ⟨C4, hC4⟩ : ∃ C4, ∀ x : ℂ, |x.im| = Y → ‖v x ^ 2 * Q x‖ ≤ C4 := by
    have hK : IsCompact (closedBall (0 : ℂ) (1 + Y) ∩ {x | |x.im| = Y}) :=
      (isCompact_closedBall _ _).inter_right (isClosed_eq Complex.continuous_im.abs continuous_const)
    have hc : ContinuousOn (fun x => v x ^ 2 * Q x) (closedBall (0 : ℂ) (1 + Y) ∩ {x | |x.im| = Y}) := fun x hx =>
      (hd x (le_of_eq hx.2.symm)).continuousAt.continuousWithinAt
    obtain ⟨C4, hC4⟩ := hK.exists_bound_of_continuousOn hc
    refine ⟨C4, fun x hx => ?_⟩
    classical
    have h3 := periodic_int (F := fun x => if x ∈ ZZ then (0 : ℂ) else v x ^ 2 * Q x) (fun y => by
      have h1 : y + 1 ∈ ZZ ↔ y ∈ ZZ := by simpa using add_int_mem (x := y) 1
      by_cases hy : y ∈ ZZ
      · simp [h1, hy]
      · simp only [h1, hy, ite_false]; rw [hvp, hQp y hy]) x (-⌊x.re⌋)
    have hxZ := hZ x hx.ge
    have hxZ' : x + ((-⌊x.re⌋ : ℤ) : ℂ) ∉ ZZ := fun h => hxZ ((add_int_mem _).1 h)
    simp only [hxZ, hxZ', ite_false] at h3
    rw [← h3]
    have h4 : (x + ((-⌊x.re⌋ : ℤ) : ℂ)).re = Int.fract x.re := by
      rw [Complex.add_re, Complex.intCast_re, Int.cast_neg]; exact (sub_eq_add_neg _ _).symm
    have h5 : (x + ((-⌊x.re⌋ : ℤ) : ℂ)).im = x.im := by simp
    refine hC4 _ ⟨mem_closedBall_zero_iff.2 ((Complex.norm_le_abs_re_add_abs_im _).trans ?_), by show |_| = Y; rw [h5]; exact hx⟩
    rw [h4, h5, hx, abs_of_nonneg (Int.fract_nonneg _)]
    linarith [Int.fract_lt_one x.re]
  have hC40 : 0 ≤ C4 := (norm_nonneg _).trans (hC4 ((Y : ℂ) * I) (by simp [abs_of_nonneg hY0]))
  refine ⟨‖v x₁‖ + 1 + (C4 + ‖σ‖) / a, fun x => ?_⟩
  obtain ⟨w, hw, hmax⟩ := strip_max hv.continuous.norm (fun x => by rw [hvp]) (abs_nonneg x.im)
  have h1 := hmax x le_rfl
  have hxi := Complex.abs_im_le_norm x
  have h0 := norm_nonneg x
  have hq : 0 ≤ (C4 + ‖σ‖) / a := by positivity
  have hv1 := norm_nonneg (v x₁)
  have hgoal : ‖v x₁‖ + 1 + (C4 + ‖σ‖) / a * (1 + ‖x‖) ≤ (‖v x₁‖ + 1 + (C4 + ‖σ‖) / a) * (1 + ‖x‖) := by nlinarith
  refine le_trans ?_ hgoal
  have hq2 : 0 ≤ (C4 + ‖σ‖) / a * (1 + ‖x‖) := by positivity
  rcases le_total |w.im| Y with hwY | hwY
  · have := hV₀ w hwY; linarith
  rcases le_total ‖v w‖ 1 with hV1 | hV1
  · linarith
  -- a vertical segment
  set u : ℂ := (w.re : ℂ) + (Y / |w.im| * w.im : ℝ) * I
  have hwp : 0 < |w.im| := by linarith
  have hsegm : ∀ z ∈ segment ℝ u w, Y ≤ |z.im| ∧ |z.im| ≤ |w.im| := by
    rintro z ⟨α, β, hα, hβ, hαβ, rfl⟩
    have h2 : (α • u + β • w).im = (α * (Y / |w.im|) + β) * w.im := by simp [u]; ring
    have h3 : 0 ≤ α * (Y / |w.im|) + β := by positivity
    rw [h2, abs_mul, abs_of_nonneg h3]
    have h4 : (α * (Y / |w.im|) + β) * |w.im| = α * Y + β * |w.im| := by field_simp
    rw [h4]
    constructor <;> nlinarith
  have hmv := (convex_segment u w).norm_image_sub_le_of_norm_hasDerivWithin_le (f := fun x => v x ^ 2 * Q x) (C := ‖v w‖ * ‖σ‖)
    (fun z hz => (hd z (hsegm z hz).1).hasDerivWithinAt) (fun z hz => by
      rw [norm_mul]; gcongr; exact hmax z ((hsegm z hz).2.trans hw)) (left_mem_segment ℝ u w) (right_mem_segment ℝ u w)
  have hu : |u.im| = Y := by
    simp only [u]
    simp [abs_mul, abs_div, abs_of_nonneg hY0]
    field_simp
  have hwu : ‖w - u‖ ≤ ‖x‖ := by
    have h2 : w - u = ((1 - Y / |w.im|) * w.im : ℝ) * I := Complex.ext (by simp [u]) (by simp [u]; ring)
    rw [h2, norm_mul, Complex.norm_I, mul_one, Complex.norm_real, Real.norm_eq_abs, abs_mul, abs_of_nonneg (by
      rw [sub_nonneg, div_le_one hwp]; exact hwY)]
    have h3 : (1 - Y / |w.im|) * |w.im| = |w.im| - Y := by field_simp
    rw [h3]; linarith
  have h2 : a * ‖v w‖ ^ 2 ≤ C4 * ‖v w‖ + ‖v w‖ * ‖σ‖ * ‖x‖ := by
    have h3 := hC4 u hu
    have h4 := norm_sub_norm_le (v w ^ 2 * Q w) (v u ^ 2 * Q u)
    have h5 : ‖v w‖ * ‖σ‖ * ‖w - u‖ ≤ ‖v w‖ * ‖σ‖ * ‖x‖ := by gcongr
    have h6 : a * ‖v w‖ ^ 2 ≤ ‖v w ^ 2 * Q w‖ := by
      rw [norm_mul, norm_pow, mul_comm]; gcongr; exact hlow w hwY
    have h7 : C4 ≤ C4 * ‖v w‖ := le_mul_of_one_le_right hC40 hV1
    linarith
  have h3 : a * ‖v w‖ ≤ C4 + ‖σ‖ * ‖x‖ := by
    have hp : 0 < ‖v w‖ := by linarith
    refine le_of_mul_le_mul_left ?_ hp
    linarith [show ‖v w‖ * (a * ‖v w‖) = a * ‖v w‖ ^ 2 by ring, show ‖v w‖ * (C4 + ‖σ‖ * ‖x‖) = C4 * ‖v w‖ + ‖v w‖ * ‖σ‖ * ‖x‖ by ring]
  have h4 : ‖v w‖ ≤ (C4 + ‖σ‖ * ‖x‖) / a := by rw [le_div_iff₀ ha]; linarith
  have h5 : (C4 + ‖σ‖ * ‖x‖) / a ≤ (C4 + ‖σ‖) / a * (1 + ‖x‖) := by
    rw [div_mul_eq_mul_div]; gcongr; nlinarith [norm_nonneg σ]
  linarith

end intcase

end MLC.Ident
