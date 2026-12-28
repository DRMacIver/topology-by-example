/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.ArmLoop.Lifts

@[expose] public section

/-! # ArmLoop, Growth

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section PartB

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ComplexConjugate ENNReal

namespace MLC.ArmLoop
open MLC.Cusp

section Growth

/-! ## 3. The injectivity radius and the growth of the argument -/

variable {X : Set ℂ} {P : ℂ → ℂ}

lemma univ_aut (h : Univ X P) {T S : ℂ → ℂ} (hT : DifferentiableOn ℂ T (ball 0 1)) (hTm : MapsTo T (ball 0 1) (ball 0 1))
    (hS : DifferentiableOn ℂ S (ball 0 1)) (hSm : MapsTo S (ball 0 1) (ball 0 1)) (hST : ∀ z : ℂ, ‖z‖ < 1 → S (T z) = z)
    (hTS : ∀ z : ℂ, ‖z‖ < 1 → T (S z) = z) : Univ X fun z => P (T z) := by
  have hdT : ∀ z ∈ ball (0 : ℂ) 1, deriv T z ≠ 0 := fun z hz h0 => by
    have h1 : HasDerivAt T (deriv T z) z := (hT.differentiableAt (isOpen_ball.mem_nhds hz)).hasDerivAt
    have h2 : HasDerivAt S (deriv S (T z)) (T z) := (hS.differentiableAt (isOpen_ball.mem_nhds (hTm hz))).hasDerivAt
    have h3 := h2.comp z h1
    have h4 : S ∘ T =ᶠ[𝓝 z] id := by
      filter_upwards [isOpen_ball.mem_nhds hz] with y hy using hST y (mem_ball1.1 hy)
    have h5 := (h3.congr_of_eventuallyEq h4.symm).unique (hasDerivAt_id z)
    rw [h0, mul_zero] at h5; exact zero_ne_one h5
  refine ⟨h.diff.comp hT hTm, h.maps.comp hTm, fun z hz => ?_, fun f hf hfm a ha b hb hab => ?_⟩
  · have h1 : HasDerivAt T (deriv T z) z := (hT.differentiableAt (isOpen_ball.mem_nhds hz)).hasDerivAt
    have h2 : HasDerivAt P (deriv P (T z)) (T z) := (h.diff.differentiableAt (isOpen_ball.mem_nhds (hTm hz))).hasDerivAt
    have h3 := h2.comp z h1
    rw [Function.comp_def] at h3
    rw [h3.deriv]; exact mul_ne_zero (h.deriv_ne _ (hTm hz)) (hdT z hz)
  · obtain ⟨F, h1, h2, h3, h4⟩ := h.lift f hf hfm a ha (T b) (hTm hb) hab
    exact ⟨fun z => S (F z), hS.comp h1 h2, hSm.comp h2, fun z hz => by rw [hTS _ (mem_ball1.1 (h2 hz)), h3 z hz], by
      simp only [h4, hST b (mem_ball1.1 hb)]⟩

lemma mob_mob_neg {a z : ℂ} (ha : ‖a‖ < 1) (hz : ‖z‖ < 1) : mob (-a) (mob a z) = z := by
  have := mob_neg_mob (a := -a) (z := z) (by simpa using ha) hz; rwa [neg_neg] at this

lemma univ_mob (h : Univ X P) {a : ℂ} (ha : ‖a‖ < 1) : Univ X fun z => P (mob a z) := by
  have hna : ‖-a‖ < 1 := by simpa using ha
  exact univ_aut h (differentiableOn_mob ha) (mapsTo_mob ha) (differentiableOn_mob hna) (mapsTo_mob hna)
    (fun z hz => mob_mob_neg ha hz) fun z hz => mob_neg_mob ha hz

lemma univ_rot (h : Univ X P) {ζ : ℂ} (hζ : ‖ζ‖ = 1) : Univ X fun z => P (ζ * z) := by
  have h0 : ζ ≠ 0 := norm_ne_zero_iff.1 (by rw [hζ]; exact one_ne_zero)
  have hm : ∀ x : ℂ, ‖x‖ = 1 → MapsTo (fun z => x * z) (ball (0 : ℂ) 1) (ball 0 1) := fun x hx z hz => by
    rw [mem_ball1] at hz ⊢; rwa [norm_mul, hx, one_mul]
  exact univ_aut h (by fun_prop) (hm ζ hζ) (S := fun z => ζ⁻¹ * z) (by fun_prop) (hm _ (by rw [norm_inv, hζ, inv_one]))
    (fun z _ => by field_simp) fun z _ => by field_simp

/-- a quadratic polynomial without zeros in the disk -/
lemma quad_lower {A B D v : ℂ} (hA : A ≠ 0) (h : ∀ z : ℂ, ‖z‖ < 1 → A * z ^ 2 + B * z + D ≠ 0) (hv : ‖v‖ < 1) :
    ‖D‖ * (1 - ‖v‖) ^ 2 ≤ ‖A * v ^ 2 + B * v + D‖ := by
  obtain ⟨s, hs⟩ := IsAlgClosed.exists_pow_nat_eq (B ^ 2 - 4 * A * D) (n := 2) two_pos
  set r₁ := (-B + s) / (2 * A)
  set r₂ := (-B - s) / (2 * A)
  have hf : ∀ z : ℂ, A * z ^ 2 + B * z + D = A * ((z - r₁) * (z - r₂)) := fun z => by
    simp only [r₁, r₂]; field_simp; linear_combination hs
  have hr : ∀ r : ℂ, A * r ^ 2 + B * r + D = 0 → 1 ≤ ‖r‖ := fun r h0 => by
    by_contra! hc; exact h r hc h0
  have h1 := hr r₁ (by rw [hf]; ring)
  have h2 := hr r₂ (by rw [hf]; ring)
  have h3 : D = A * (r₁ * r₂) := by have := hf 0; simp at this; linear_combination this
  have key : ∀ r : ℂ, 1 ≤ ‖r‖ → ‖r‖ * (1 - ‖v‖) ≤ ‖v - r‖ := fun r hr => by
    have h4 := norm_sub_norm_le r v
    rw [norm_sub_rev] at h4
    nlinarith [norm_nonneg v]
  rw [hf, h3, norm_mul, norm_mul, norm_mul, norm_mul]
  have h5 := mul_le_mul (key r₁ h1) (key r₂ h2) (mul_nonneg (norm_nonneg _) (by linarith)) (norm_nonneg _)
  calc _ = ‖A‖ * (‖r₁‖ * (1 - ‖v‖) * (‖r₂‖ * (1 - ‖v‖))) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left h5 (norm_nonneg _)

/-- **(2.7)**, in the form used here: a deck transformation that moves `0` by `b` moves `v` at least by about `|b| / E v`. -/
lemma disp (h : Univ X P) {b : ℂ} (hb : ‖b‖ < 1) (hb0 : b ≠ 0) (hPb : P b = P 0) {γ : ℂ → ℂ} (hγ : DifferentiableOn ℂ γ (ball 0 1))
    (hγm : MapsTo γ (ball 0 1) (ball 0 1)) (hPγ : ∀ z ∈ ball (0 : ℂ) 1, P (γ z) = P z) (hγ0 : γ 0 = b)
    (hiso : ∀ x ∈ ball (0 : ℂ) 1, ∀ y ∈ ball (0 : ℂ) 1, pd (γ x) (γ y) = pd x y) {v : ℂ} (hv : ‖v‖ < 1) :
    ‖b‖ ^ 2 * ((1 - ‖v‖ ^ 2) * (1 - ‖γ v‖ ^ 2)) ≤ Pick.E v ^ 2 * ‖v - γ v‖ ^ 2 := by
  have h00 : (0 : ℂ) ∈ ball (0 : ℂ) 1 := mem_ball_self one_pos
  -- the inverse
  obtain ⟨σ, k1, k2, k3, k4, -⟩ := h.deck (mem_ball1.2 hb) h00 hPb.symm
  have hγσ : EqOn (fun z => γ (σ z)) (fun z => z) (ball 0 1) :=
    h.lift_unique (F := fun z => γ (σ z)) (G := fun z => z) (hγ.comp k1 k2) differentiableOn_id (fun z hz => hγm (k2 hz))
      (fun z hz => by rw [hPγ _ (k2 hz), k3 z hz]) (mem_ball1.2 hb) (by simp only [k4, hγ0])
  set a := σ 0 with ha
  have ha1 : ‖a‖ < 1 := mem_ball1.1 (k2 h00)
  have hγa : γ a = 0 := hγσ h00
  -- `γ (mob a z) = ζ z`
  have hg : DifferentiableOn ℂ (fun z => γ (mob a z)) (ball 0 1) := hγ.comp (differentiableOn_mob ha1) (mapsTo_mob ha1)
  have hg0 : γ (mob a 0) = 0 := by rw [mob_zero, hγa]
  have hgn : ∀ z : ℂ, ‖z‖ < 1 → ‖γ (mob a z)‖ = ‖z‖ := fun z hz => by
    have := hiso a (mem_ball1.2 ha1) (mob a z) (mapsTo_mob ha1 (mem_ball1.2 hz))
    rwa [hγa, pd_zero, pd_eq, mob_mob_neg ha1 hz] at this
  obtain ⟨ζ, hζ1, hζ2⟩ := Complex.affine_of_mapsTo_ball_of_exists_norm_dslope_eq_div' (R₂ := 1) hg
    (by rw [hg0]; exact ((hγm.comp (mapsTo_mob ha1))).mono_right ball_subset_closedBall)
    ⟨1 / 2, by rw [mem_ball1]; norm_num, by
      rw [dslope_of_ne _ (by norm_num), slope_def_field, hg0, sub_zero, sub_zero, norm_div, hgn _ (by norm_num)]; norm_num⟩
  have hζ : ‖ζ‖ = 1 := by simpa using hζ1
  have hform : ∀ z : ℂ, ‖z‖ < 1 → γ (mob a z) = ζ * z := fun z hz => by
    have := hζ2 (mem_ball1.2 hz)
    simp only [hg0, sub_zero, smul_eq_mul, zero_add] at this
    rw [this, mul_comm]
  have hv' : ∀ z : ℂ, ‖z‖ < 1 → γ z = ζ * ((z - a) / (1 - conj a * z)) := fun z hz => by
    have := hform (mob (-a) z) (mob_neg_lt ha1 hz)
    rw [mob_neg_mob ha1 hz] at this
    rw [this, mob, map_neg, neg_mul, ← sub_eq_add_neg, ← sub_eq_add_neg]
  have hab : b = -(ζ * a) := by rw [← hγ0, hv' 0 (by simp)]; simp
  have ha0 : a ≠ 0 := fun h0 => hb0 (by rw [hab, h0]; simp)
  have hnab : ‖b‖ = ‖a‖ := by rw [hab, norm_neg, norm_mul, hζ, one_mul]
  -- no fixed points
  have hQ : ∀ z : ℂ, ‖z‖ < 1 → conj a * z ^ 2 + (ζ - 1) * z + -(ζ * a) ≠ 0 := fun z hz h0 => by
    have h1 := Pick.den_ne ha1 hz
    have h2 : γ z = z := by
      rw [hv' z hz, ← mul_div_assoc, div_eq_iff h1]; linear_combination h0
    have h3 := h.lift_unique (G := fun z => z) hγ differentiableOn_id hγm (fun z hz => hPγ z hz) (mem_ball1.2 hz) h2 h00
    exact hb0 (hγ0 ▸ h3)
  have hq : ‖-(ζ * a)‖ * (1 - ‖v‖) ^ 2 ≤ ‖conj a * v ^ 2 + (ζ - 1) * v + -(ζ * a)‖ :=
    quad_lower ((map_ne_zero _).2 ha0) hQ hv
  have hd := Pick.den_ne ha1 hv
  have hdiff : (v - γ v) * (1 - conj a * v) = -(conj a * v ^ 2 + (ζ - 1) * v + -(ζ * a)) := by
    have e : γ v * (1 - conj a * v) = ζ * (v - a) := by rw [hv' v hv, mul_assoc, div_mul_cancel₀ _ hd]
    linear_combination -e
  have h1 : ‖v - γ v‖ * ‖1 - conj a * v‖ = ‖conj a * v ^ 2 + (ζ - 1) * v + -(ζ * a)‖ := by rw [← norm_mul, hdiff, norm_neg]
  have h2 : (1 - ‖γ v‖ ^ 2) * ‖1 - conj a * v‖ ^ 2 = (1 - ‖v‖ ^ 2) * (1 - ‖a‖ ^ 2) := by
    have := Pick.φ_sq ha1 hv
    rw [hv' v hv, norm_mul, hζ, one_mul, ← Pick.φ, this, div_mul_cancel₀ _ (by positivity)]
  rw [norm_neg, norm_mul, hζ, one_mul] at hq
  have hn := norm_pos_iff.2 hd
  have hv0 := norm_nonneg v
  have h3 : 0 < 1 - ‖v‖ := by linarith
  refine le_of_mul_le_mul_right ?_ (by positivity : 0 < ‖1 - conj a * v‖ ^ 2)
  have h4 : (‖a‖ * (1 - ‖v‖) ^ 2) ^ 2 ≤ (‖v - γ v‖ * ‖1 - conj a * v‖) ^ 2 := by rw [h1]; gcongr
  have h5 : Pick.E v ^ 2 * (1 - ‖v‖) ^ 4 = (1 - ‖v‖ ^ 2) ^ 2 := by rw [Pick.E]; field_simp; ring
  have hE : 0 < Pick.E v := Pick.E_pos hv
  calc _ = ‖a‖ ^ 2 * (1 - ‖v‖ ^ 2) * ((1 - ‖γ v‖ ^ 2) * ‖1 - conj a * v‖ ^ 2) := by rw [hnab]; ring
    _ = ‖a‖ ^ 2 * (1 - ‖v‖ ^ 2) ^ 2 * (1 - ‖a‖ ^ 2) := by rw [h2]; ring
    _ ≤ ‖a‖ ^ 2 * (1 - ‖v‖ ^ 2) ^ 2 * 1 := by gcongr; nlinarith [norm_nonneg a]
    _ = Pick.E v ^ 2 * (‖a‖ * (1 - ‖v‖) ^ 2) ^ 2 := by rw [mul_one, ← h5]; ring
    _ ≤ Pick.E v ^ 2 * (‖v - γ v‖ * ‖1 - conj a * v‖) ^ 2 := by gcongr
    _ = _ := by ring

/-- The injectivity radius of `X` at `z` is at least `ρ`. -/
def Inj (X : Set ℂ) (z : ℂ) (ρ : ℝ) : Prop := ∀ P : ℂ → ℂ, Univ X P → P 0 = z → InjOn P {u | ‖u‖ < 1 ∧ dd 0 u < ρ}

lemma Inj.ball {ρ : ℝ} (h : Inj X (P 0) (ρ := ρ)) (hP : Univ X P) (hρ : ρ ≤ 1) : InjOn P (ball 0 (ρ / 4)) := by
  refine (h P hP rfl).mono fun u hu => ?_
  have hu' := mem_ball_zero_iff.1 hu
  have h0 := norm_nonneg u
  have h1 : ‖u‖ < 1 := by linarith
  refine ⟨h1, ?_⟩
  rw [← Real.exp_lt_exp, exp_dd_zero h1]
  refine lt_of_lt_of_le ?_ (Real.add_one_le_exp ρ)
  rw [Pick.E, div_lt_iff₀ (by linarith)]; nlinarith

/-- the embedded disk at a point at distance `log (E v)` from the base point -/
lemma inj_at (hP : Univ X P) {r : ℝ} (hr0 : 0 < r) (hr1 : r ≤ 1) (hi : InjOn P (ball 0 r)) {v : ℂ} (hv : ‖v‖ < 1) :
    InjOn (fun z => P (mob v z)) (ball 0 (r / (4 * Pick.E v))) := by
  have hE1 : 1 ≤ Pick.E v := by rw [Pick.E, le_div_iff₀ (by linarith)]; linarith [norm_nonneg v]
  set s := r / (4 * Pick.E v) with hs
  have hs0 : 0 < s := by positivity
  have hs1 : s ≤ 1 / 4 := by rw [hs, div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  intro x hx y hy hxy
  have hx' := mem_ball_zero_iff.1 hx
  have hy' := mem_ball_zero_iff.1 hy
  have hx1 : ‖x‖ < 1 := by linarith
  have hy1 : ‖y‖ < 1 := by linarith
  have mx := mapsTo_mob hv (mem_ball1.2 hx1)
  have my := mapsTo_mob hv (mem_ball1.2 hy1)
  obtain ⟨γ, h1, h2, h3, h4, -, h6⟩ := hP.deck mx my hxy.symm
  have h00 : (0 : ℂ) ∈ ball (0 : ℂ) 1 := mem_ball_self one_pos
  by_cases hb0 : γ 0 = 0
  · -- the identity
    have h5 := hP.lift_unique (G := fun z => z) h1 differentiableOn_id h2 (fun z hz => h3 z hz) h00 hb0 mx
    have h7 : mob v x = mob v y := by rw [← h4]; exact h5.symm
    rw [← mob_mob_neg hv hx1, h7, mob_mob_neg hv hy1]
  · exfalso
    have hb := mem_ball1.1 (h2 h00)
    have hbr : r ≤ ‖γ 0‖ := by
      by_contra! hc
      exact hb0 (hi (mem_ball_zero_iff.2 hc) (mem_ball_self hr0) (h3 0 h00))
    have hd := disp hP hb hb0 (h3 0 h00) h1 h2 h3 rfl h6 hv
    have hγv := mem_ball1.1 (h2 (mem_ball1.2 hv))
    -- `pd v (γ v)` is small
    have ht := dd_tri hv (mem_ball1.1 my) hγv
    have e1 : dd v (mob v y) = dd 0 y := by have := dd_mob_mob hv (x := 0) (y := y) (by simp) hy1; rwa [mob_zero] at this
    have e2 : dd (mob v y) (γ v) = dd 0 x := by
      rw [← h4, dd_comm, dd, h6 v (mem_ball1.2 hv) _ mx, ← dd]
      have := dd_mob_mob hv (x := 0) (y := x) (by simp) hx1; rwa [mob_zero] at this
    have es : ‖(s : ℂ)‖ = s := by rw [norm_real, Real.norm_of_nonneg hs0.le]
    have hs' : ‖(s : ℂ)‖ < 1 := by rw [es]; linarith
    have e3 : ∀ z : ℂ, ‖z‖ < s → dd 0 z ≤ dd 0 (s : ℂ) := fun z hz => dd_le_dd (by simp) hs' (by rw [pd_zero, pd_zero, es]; exact hz.le)
    have h5 : dd v (γ v) ≤ dd 0 (s : ℂ) + dd 0 (s : ℂ) := by
      rw [e1, e2] at ht; linarith [e3 x hx', e3 y hy']
    have h7 := Real.exp_le_exp.2 h5
    rw [Real.exp_add, exp_dd hv hγv, exp_dd (by simp) hs', pd_zero, es] at h7
    set q := pd v (γ v) with hq
    have hq0 : 0 ≤ q := pd_nonneg _ _
    have hq1 : q < 1 := pd_lt_one hv hγv
    have h8 : q * (1 + s ^ 2) ≤ 2 * s := by
      rw [div_mul_div_comm, div_le_div_iff₀ (by linarith) (mul_pos (by linarith) (by linarith))] at h7
      nlinarith
    have h9 : q ^ 2 * (1 - s ^ 2) ^ 2 ≤ (2 * s) ^ 2 * (1 - q ^ 2) := by
      have : (q * (1 + s ^ 2)) ^ 2 ≤ (2 * s) ^ 2 := by gcongr
      nlinarith
    -- in terms of `v - γ v`
    have hden := norm_pos_iff.2 (Pick.den_ne hv hγv)
    have h10 : q ^ 2 * ‖1 - conj v * γ v‖ ^ 2 = ‖v - γ v‖ ^ 2 := by
      rw [hq, pd, div_pow, div_mul_cancel₀ _ (by positivity)]
    have h11 := Pick.sq_one_sub v (γ v)
    rw [norm_sub_rev (γ v) v] at h11
    have h12 : ‖v - γ v‖ ^ 2 * (1 - s ^ 2) ^ 2 ≤ (2 * s) ^ 2 * ((1 - ‖v‖ ^ 2) * (1 - ‖γ v‖ ^ 2)) := by
      have h13 : (1 - q ^ 2) * ‖1 - conj v * γ v‖ ^ 2 = (1 - ‖v‖ ^ 2) * (1 - ‖γ v‖ ^ 2) := by
        rw [sub_mul, h10, h11]; ring
      rw [← h10, ← h13]
      have := mul_le_mul_of_nonneg_right h9 (sq_nonneg ‖1 - conj v * γ v‖)
      linarith
    have hpos : 0 < (1 - ‖v‖ ^ 2) * (1 - ‖γ v‖ ^ 2) := mul_pos (Pick.pos hv) (Pick.pos hγv)
    set Z := (1 - ‖v‖ ^ 2) * (1 - ‖γ v‖ ^ 2) with hZ
    have h14 : r ^ 2 * Z ≤ Pick.E v ^ 2 * ‖v - γ v‖ ^ 2 := le_trans (by gcongr) hd
    have h15 : Pick.E v * (4 * s) = r := by rw [hs]; field_simp
    have h16 : (4 * s) ^ 2 * Z ≤ ‖v - γ v‖ ^ 2 := by
      rw [← h15, mul_pow, mul_assoc] at h14
      exact le_of_mul_le_mul_left h14 (by positivity)
    have h17 : (15 / 16 : ℝ) ≤ 1 - s ^ 2 := by nlinarith
    have h18 : (4 * s) ^ 2 * Z * (15 / 16) ^ 2 ≤ (2 * s) ^ 2 * Z := by
      refine le_trans ?_ h12
      gcongr
    have e4 := mul_pos (pow_pos hs0 2) hpos
    have e5 : (4 * s) ^ 2 * Z * (15 / 16) ^ 2 = 225 / 16 * (s ^ 2 * Z) := by ring
    have e6 : (2 * s) ^ 2 * Z = 4 * (s ^ 2 * Z) := by ring
    linarith

/-- Koebe's quarter theorem at a point with an embedded disk; `w` is omitted. -/
lemma rate (hP : Univ X P) {w : ℂ} (hw : w ∉ X) {v : ℂ} (hv : ‖v‖ < 1) {s : ℝ} (hs0 : 0 < s) (hs1 : s ≤ 1)
    (hi : InjOn (fun z => P (mob v z)) (ball 0 s)) : s * (‖deriv P v‖ * (1 - ‖v‖ ^ 2)) / 4 ≤ ‖P v - w‖ := by
  have hd : HasDerivAt (fun z => P (mob v z)) (deriv P v * ((1 - ‖v‖ ^ 2 : ℝ) : ℂ)) 0 := by
    refine HasDerivAt.comp (h₂ := P) 0 ?_ (hasDerivAt_mob v)
    rw [mob_zero]; exact (hP.diff.differentiableAt (isOpen_ball.mem_nhds (mem_ball1.2 hv))).hasDerivAt
  have h1 := quarter' hs0 (((univ_mob hP hv).diff).mono (ball_subset_ball hs1)) hi
  simp only [mob_zero] at h1
  rw [hd.deriv, norm_mul, norm_real, Real.norm_of_nonneg (Pick.pos hv).le] at h1
  by_contra! hc
  obtain ⟨z, hz, hzw⟩ := h1 (show w ∈ ball (P v) _ by rw [mem_ball, dist_comm, dist_eq_norm]; exact hc)
  exact hw (hzw ▸ (univ_mob hP hv).maps (ball_subset_ball hs1 hz))

/-- A branch of `log (P - w)`. -/
lemma exists_logP (hP : Univ X P) {w : ℂ} (hw : w ∉ X) : ∃ Φ : ℂ → ℂ,
    (∀ z : ℂ, ‖z‖ < 1 → HasDerivAt Φ (deriv P z / (P z - w)) z) ∧ ∀ z : ℂ, ‖z‖ < 1 → exp (Φ z) = P z - w := by
  have hne : ∀ z ∈ ball (0 : ℂ) 1, P z - w ≠ 0 := fun z hz h => hw (sub_eq_zero.1 h ▸ hP.maps hz)
  obtain ⟨l, -, h1, h2⟩ := Koebe.exists_log (hP.diff.sub_const w) hne
  have h0 := hne 0 (mem_ball_self one_pos)
  refine ⟨fun z => l z + log (P 0 - w), fun z hz => ?_, fun z hz => ?_⟩
  · have := (h1 z (mem_ball1.2 hz)).add_const (log (P 0 - w))
    rwa [deriv_sub_const] at this
  · rw [exp_add, h2 z (mem_ball1.2 hz), exp_log h0, div_mul_cancel₀ _ h0]

/-- **The growth of the argument**, [Jas26b, p. 55]: a path of length `s` from a point at which the injectivity radius is
bounded below changes the logarithm of `P - w` at most by `C e^s`. -/
theorem log_growth (hP : Univ X P) {r : ℝ} (hr0 : 0 < r) (hr1 : r ≤ 1) (hi : InjOn P (ball 0 r)) {w : ℂ} (hw : w ∉ X)
    {Φ : ℂ → ℂ} (hΦ : ∀ z : ℂ, ‖z‖ < 1 → HasDerivAt Φ (deriv P z / (P z - w)) z) {u : ℂ} (hu : ‖u‖ < 1) :
    ‖Φ u - Φ 0‖ ≤ 16 / r * Pick.E u := by
  have hu0 := norm_nonneg u
  have hbound : ∀ v : ℂ, ‖v‖ < 1 → ‖deriv P v / (P v - w)‖ ≤ 16 / r / (1 - ‖v‖) ^ 2 := fun v hv => by
    have hE1 : 1 ≤ Pick.E v := by rw [Pick.E, le_div_iff₀ (by linarith)]; linarith [norm_nonneg v]
    have h1 := rate hP hw hv (s := r / (4 * Pick.E v)) (by positivity)
      (by rw [div_le_one (by positivity)]; linarith) (inj_at hP hr0 hr1 hi hv)
    have h2 : 0 < ‖P v - w‖ := norm_pos_iff.2 fun h => hw (sub_eq_zero.1 h ▸ hP.maps (mem_ball1.2 hv))
    have h3 : 0 < 1 - ‖v‖ := by linarith
    have h4 : r / (4 * Pick.E v) * (‖deriv P v‖ * (1 - ‖v‖ ^ 2)) / 4 = r * (1 - ‖v‖) ^ 2 / 16 * ‖deriv P v‖ := by
      rw [Pick.E]; have := norm_nonneg v; field_simp; ring
    rw [h4] at h1
    rw [norm_div, div_div, div_le_div_iff₀ h2 (by positivity)]
    linarith
  have hin : ∀ t ∈ Icc (0 : ℝ) 1, ‖(t : ℂ) * u‖ = t * ‖u‖ ∧ ‖(t : ℂ) * u‖ < 1 := fun t ht => by
    have : ‖(t : ℂ) * u‖ = t * ‖u‖ := by rw [norm_mul, norm_real, Real.norm_of_nonneg ht.1]
    exact ⟨this, by rw [this]; nlinarith [ht.1, ht.2]⟩
  have hd : ∀ t ∈ Icc (0 : ℝ) 1, HasDerivAt (fun t : ℝ => Φ (t * u) - Φ 0) (deriv P (t * u) / (P (t * u) - w) * u) t := fun t ht => by
    have h1 : HasDerivAt (fun t : ℝ => (t : ℂ) * u) u t := by simpa using (ofRealCLM.hasDerivAt (x := t)).mul_const u
    exact ((hΦ _ (hin t ht).2).comp t h1).sub_const _
  have hB : ∀ t ∈ Icc (0 : ℝ) 1, HasDerivAt (fun t : ℝ => 16 / r * (1 / (1 - t * ‖u‖))) (16 / r * (‖u‖ / (1 - t * ‖u‖) ^ 2)) t := fun t ht => by
    have hne : 1 - t * ‖u‖ ≠ 0 := by have := (hin t ht).2; rw [(hin t ht).1] at this; linarith
    have h1 := (((hasDerivAt_id' t).mul_const ‖u‖).const_sub 1).fun_inv hne
    simp only [one_mul, neg_neg] at h1
    simpa [one_div] using h1.const_mul (16 / r)
  have key := image_norm_le_of_norm_deriv_right_le_deriv_boundary' (f := fun t : ℝ => Φ (t * u) - Φ 0) (a := 0) (b := 1)
    (f' := fun t => deriv P (t * u) / (P (t * u) - w) * u) (B := fun t : ℝ => 16 / r * (1 / (1 - t * ‖u‖)))
    (B' := fun t => 16 / r * (‖u‖ / (1 - t * ‖u‖) ^ 2))
    (fun t ht => (hd t ht).continuousAt.continuousWithinAt) (fun t ht => (hd t (Ico_subset_Icc_self ht)).hasDerivWithinAt)
    (by simp; positivity) (fun t ht => (hB t ht).continuousAt.continuousWithinAt)
    (fun t ht => (hB t (Ico_subset_Icc_self ht)).hasDerivWithinAt) (fun t ht => by
      have h1 := hbound _ (hin t (Ico_subset_Icc_self ht)).2
      rw [(hin t (Ico_subset_Icc_self ht)).1] at h1
      rw [norm_mul]
      calc _ ≤ 16 / r / (1 - t * ‖u‖) ^ 2 * ‖u‖ := by gcongr
        _ = _ := by ring) (right_mem_Icc.2 zero_le_one)
  simp only [ofReal_one, one_mul] at key
  refine key.trans (mul_le_mul_of_nonneg_left ?_ (by positivity))
  rw [Pick.E]
  exact div_le_div_of_nonneg_right (by linarith) (by linarith)

end Growth
end MLC.ArmLoop

end PartB
