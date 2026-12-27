/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.SiblingPassage.RayEstimate

@[expose] public section

/-! # SiblingPassage, Half Charts

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

/-! ### part M8 -/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.SibP
open MLC.Passage (Comp PassageHyp Est ell g kap hq cover X tpi_ne C0 cw)
open MLC.Chains (UU ll JJ)

/-- The point `z_{(mq+J)n} = ζ_{q-J}(s)` and the point `w(q - J + s)` of the portrait ray (proof of Lemma 20.6, first
range): both have the depth `n(j + s)`, `j = q - J`, and their angles differ by `(γ_j - ϑ₀)/2 < 2^{-n(j-1)}`
(Proposition 14.1(d)); Koebe's theorems, through `near_pt`, with an omitted point `P` of larger depth. -/
lemma Rec.ze_w {R : Rec} {v : ℂ} (T : Bot (R.c v) (R.Bo v) (R.G v)) (hn : 2 ≤ R.n) (hAB : R.A < R.B)
    (hB : R.B < 2 ^ R.n - 1) (hq : 2 ≤ R.q) {j : ℕ} (h1 : 1 ≤ j) (hj : j < R.q) {s : ℝ} (hs : s ≤ -4)
    (hd : 0 ≤ (j : ℝ) + s) {P : ℂ}
    (h0 : R.G v 0 ≤ (2 : ℝ) ^ (-(R.n * ((j : ℝ) + s) + 1)))
    (hP : R.G v P ≤ (2 : ℝ) ^ (-(R.n * ((j : ℝ) + s) + 1))) :
    ‖R.ze v j s - R.w v ((j : ℝ) + s)‖ ≤ 32 * ‖R.w v ((j : ℝ) + s) - P‖ * (4 * (2 : ℝ) ^ (R.n * (1 + s))) := by
  have hn1 : 1 ≤ R.n := by omega
  have hn' : (2 : ℝ) ≤ R.n := by exact_mod_cast hn
  set d := (R.n : ℝ) * ((j : ℝ) + s) with hd'
  have hd0 : 0 ≤ d := by positivity
  have hG : R.G v 0 < (2 : ℝ) ^ (-d) :=
    h0.trans_lt (Real.rpow_lt_rpow_of_exponent_lt (by norm_num) (by linarith))
  obtain ⟨m, hm⟩ := Sib.half_angle (A := R.A) (B := R.B) hn1 hj
  obtain ⟨g1, g2, -⟩ := Sib.gam_bounds hn1 hAB hB hq h1 hj.le
  set x := 2 ^ (R.n - 1) * R.th0 with hx
  set x' := x + (R.ga j - R.th0) / 2 with hx'
  have e1 : R.ze v j s = R.Bo v (dp x' d) := by
    rw [ze]
    refine Bo_congr T rfl (by simpa [hd'] using hG) ⟨m, ?_⟩
    rw [ga, hm, hx', hx, th0, ga]
  have hγ0 : 0 < R.ga j - R.th0 := by rw [ga, th0]; exact g1
  have hγ1 : R.ga j - R.th0 ≤ (2 : ℝ) ^ (-(R.n * ((j : ℝ) - 1))) := by
    rw [ga, th0]
    refine g2.le.trans (le_of_eq ?_)
    rw [one_div, ← Real.rpow_natCast, ← Real.rpow_neg two_pos.le, Nat.cast_mul, Nat.cast_sub (by omega)]; simp
  have hgap : 2 * π * |x' - x| * (2 : ℝ) ^ d ≤ 4 * (2 : ℝ) ^ (R.n * (1 + s)) := by
    have h1 : |x' - x| = (R.ga j - R.th0) / 2 := by
      rw [hx', add_sub_cancel_left, abs_of_pos (by linarith)]
    rw [h1]
    have h2 : (2 : ℝ) ^ (-(R.n * ((j : ℝ) - 1))) * (2 : ℝ) ^ d = (2 : ℝ) ^ (R.n * (1 + s)) := by
      rw [← Real.rpow_add two_pos]; congr 1; rw [hd']; ring
    have h3 : 0 < (2 : ℝ) ^ d := by positivity
    calc 2 * π * ((R.ga j - R.th0) / 2) * (2 : ℝ) ^ d = π * ((R.ga j - R.th0) * (2 : ℝ) ^ d) := by ring
      _ ≤ 4 * ((2 : ℝ) ^ (-(R.n * ((j : ℝ) - 1))) * (2 : ℝ) ^ d) := by
          refine mul_le_mul Real.pi_le_four (by gcongr) (by positivity) (by norm_num)
      _ = _ := by rw [h2]
  have h16 : 4 * (2 : ℝ) ^ (R.n * (1 + s)) ≤ 1 / 4 := by
    have : (2 : ℝ) ^ (R.n * (1 + s)) ≤ (2 : ℝ) ^ (-4 : ℝ) :=
      Real.rpow_le_rpow_of_exponent_le (by norm_num) (by nlinarith)
    have h4 : (2 : ℝ) ^ (-4 : ℝ) = 1 / 16 := by
      rw [Real.rpow_neg two_pos.le, show (4 : ℝ) = ((4 : ℕ) : ℝ) by norm_num, Real.rpow_natCast]; norm_num
    rw [h4] at this; linarith
  have := near_pt T (x := x) (x' := x') (d := d) (by linarith) h0 hP (hgap.trans h16)
  rw [e1]
  have ew : R.w v ((j : ℝ) + s) = R.Bo v (dp x d) := rfl
  rw [ew]
  refine this.trans ?_
  gcongr

/-- The step integrals (Section 20.1): in a pole-free neighborhood of the chart at `J`, the coordinates at `J` and at
`y ≥ J` of a point differ by the sum of the step integrals from `u_J` to `u_y`, which is `y - J + O((y - J)/J²)`
(Lemma 16.6). The primitive is taken in the chart at `K`. -/
lemma step_sum {c : Comp} {v : ℂ} {C δ δ' : ℝ} (h6 : StepInt C) (hC : 0 < C) {K J y : ℕ} (hJy : J ≤ y)
    (hEK : Est c K v δ) (hE : ∀ j, J ≤ j → j < y → Est c j v δ') (hJ : 64 * C0 ≤ J) (hJ0 : (0 : ℝ) < J)
    (hu : ∀ j, J ≤ j → j ≤ y → c.u j v ∈ c.ch K v '' Passage.Nn) {P : ℂ} (hP : P ∈ c.ch K v '' Passage.Nn) :
    ‖c.A J v P - c.A y v P - ((y : ℂ) - J)‖ ≤ ((y : ℝ) - J) * (64 * C * C0 ^ 2 / (J : ℝ) ^ 2) := by
  obtain ⟨Φ, -, hΦ⟩ := hEK.exists_prim
  have key : ∀ k, J ≤ k → k ≤ y →
      ‖Φ (c.u k v) - Φ (c.u J v) - ((k : ℂ) - J)‖ ≤ ((k : ℝ) - J) * (64 * C * C0 ^ 2 / (J : ℝ) ^ 2) := by
    intro k hk
    induction k, hk using Nat.le_induction with
    | base => intro _; simp
    | succ k hk ih =>
      intro hky
      have hk' : (J : ℝ) ≤ k := by exact_mod_cast hk
      have hs := (hE k hk (by omega)).step_int h6 (by linarith) (hJ.trans hk') (x := 0) Passage.zero_mem_Nn
      simp only [Comp.ch, mul_zero, add_zero] at hs
      have hF : c.F v (c.u k v) = c.u (k + 1) v := by
        rw [Comp.u, Comp.u, Function.iterate_succ_apply']
      rw [hF, hΦ _ (hu k hk (by omega)) _ (hu (k + 1) (by omega) hky)] at hs
      have h1 := ih (by omega)
      have h2 : 64 * C * C0 ^ 2 / (k : ℝ) ^ 2 ≤ 64 * C * C0 ^ 2 / (J : ℝ) ^ 2 := by
        have : 0 ≤ 64 * C * C0 ^ 2 := by have := Passage.C0_pos; positivity
        gcongr
      have e : Φ (c.u (k + 1) v) - Φ (c.u J v) - (((k + 1 : ℕ) : ℂ) - J)
          = (Φ (c.u k v) - Φ (c.u J v) - ((k : ℂ) - J)) + (Φ (c.u (k + 1) v) - Φ (c.u k v) - 1) := by
        push_cast; ring
      rw [e]
      refine (norm_add_le _ _).trans ?_
      push_cast
      nlinarith
  have hA : c.A J v P - c.A y v P = Φ (c.u y v) - Φ (c.u J v) := by
    rw [Comp.A, Comp.A, hΦ _ (hu J le_rfl hJy) _ hP, hΦ _ (hu y hJy le_rfl) _ hP]; ring
  rw [hA]
  exact key y hJy le_rfl

section
variable {ι : Type*} {S : ι → Rec} {r : ℝ} {L : Filter ι}

/-- (16.3) along sequences, for the origins: if `j/J → σ ∈ [1/2, 1]` and `Jv → 0`, then the unit at `j` is
`(1 + o(1)) e_J` and the origin `u_j` has the position `posU(σ, 0) + o(1)` in the chart at `J`. -/
lemma seq_posJ (H : Fam S r) (hL : Lg S L) {j J : ι → ℕ} {v : ι → ℂ} {σ : ℝ} (hσ : 1 / 2 ≤ σ) (hσ1 : σ ≤ 1)
    (hJ : Tendsto J L atTop) (hjJ : Tendsto (fun i => (j i : ℝ) / J i) L (𝓝 σ))
    (hv : Tendsto (fun i => (J i : ℂ) * v i) L (𝓝 0)) :
    Tendsto (fun i => (S i).comp.e (j i) (v i) / (S i).comp.e (J i) (v i)) L (𝓝 1) ∧
    Tendsto (fun i => pos (S i).comp (J i) (v i) ((S i).comp.u (j i) (v i))) L (𝓝 (posU σ 0)) := by
  have hπ := Real.pi_pos
  have hJr : Tendsto (fun i => ((J i : ℕ) : ℝ)) L atTop := tendsto_natCast_atTop_atTop.comp hJ
  have hr1 : ∀ᶠ i in L, (j i : ℝ) / J i ∈ Icc (1 / 4 : ℝ) 2 :=
    hjJ.eventually (Icc_mem_nhds (by linarith) (by linarith))
  have hJ1 := hJr.eventually_gt_atTop 0
  have hjr : Tendsto (fun i => ((j i : ℕ) : ℝ)) L atTop := by
    refine tendsto_atTop_mono' L ?_ (hJr.const_mul_atTop (show (0 : ℝ) < 1 / 4 by norm_num))
    filter_upwards [hr1, hJ1] with i a1 a2
    have := a1.1; rw [le_div_iff₀ a2] at this; linarith
  have hj : Tendsto j L atTop := tendsto_natCast_atTop_iff.1 hjr
  have hjv : Tendsto (fun i => (j i : ℂ) * v i) L (𝓝 0) := by
    have : Tendsto (fun i => (((j i : ℝ) / J i : ℝ) : ℂ) * ((J i : ℂ) * v i)) L (𝓝 ((σ : ℂ) * 0)) :=
      ((Complex.continuous_ofReal.tendsto σ).comp hjJ).mul hv
    rw [mul_zero] at this
    refine this.congr' ?_
    filter_upwards [hJ1] with i a1
    have : (J i : ℂ) ≠ 0 := by exact_mod_cast a1.ne'
    push_cast; field_simp
  have hs1 : ∀ᶠ i in L, ‖(j i : ℂ) * v i‖ ≤ 2 * π - π := by
    filter_upwards [Metric.tendsto_nhds.1 hjv π hπ] with i a1
    rw [dist_zero_right] at a1; linarith
  have hs2 : ∀ᶠ i in L, ‖(J i : ℂ) * v i‖ ≤ 2 * π - π := by
    filter_upwards [Metric.tendsto_nhds.1 hv π hπ] with i a1
    rw [dist_zero_right] at a1; linarith
  have h1 : ∀ᶠ i in L, 1 / 4 * (J i : ℝ) ≤ j i := by
    filter_upwards [hr1, hJ1] with i a1 a2
    have := a1.1; rw [le_div_iff₀ a2] at this; linarith
  have h2 : ∀ᶠ i in L, 1 / 4 * (j i : ℝ) ≤ J i := by
    filter_upwards [hr1, hJ1] with i a1 a2
    have := a1.2; rw [div_le_iff₀ a2] at this; linarith
  obtain ⟨c1, c2⟩ := seq_change H (hL.k_top H) (ε := π) hπ (by linarith) hj hJ (r' := 1 / 4) (by norm_num)
    (by norm_num) h1 h2 hs1 hs2
  refine ⟨c1, ?_⟩
  have hc := (posU_cont (t := (σ, 0)) (show (0 : ℝ) < σ by linarith) (show ‖(0 : ℂ)‖ < 2 * π by rw [norm_zero]; linarith)
      (show σ * ‖(0 : ℂ)‖ < 2 * π by rw [norm_zero, mul_zero]; linarith)).tendsto.comp (hjJ.prodMk_nhds hv)
  have := c2.add hc
  rw [zero_add] at this
  refine this.congr fun i => ?_
  show _ = ((S i).comp.u (j i) (v i) - (S i).comp.u (J i) (v i)) / (S i).comp.e (J i) (v i)
  exact sub_add_cancel _ _

lemma Lg.J_top (hL : Lg S L) : Tendsto (fun i => JJ (S i).q) L atTop :=
  tendsto_nat_floor_atTop.comp (hL.rpow_top (by norm_num))

lemma Lg.J_ge (hL : Lg S L) : ∀ᶠ i in L, ((S i).q : ℝ) ^ (2 / 5 : ℝ) / 2 ≤ JJ (S i).q := by
  filter_upwards [(hL.rpow_top (a := 2 / 5) (by norm_num)).eventually_ge_atTop 2] with i a1
  have := Nat.lt_floor_add_one (((S i).q : ℝ) ^ (2 / 5 : ℝ))
  rw [JJ]; linarith

lemma J_le (q : ℕ) : (JJ q : ℝ) ≤ (q : ℝ) ^ (2 / 5 : ℝ) := Nat.floor_le (by positivity)

/-- `J v → 0` in the setting -/
lemma On.Jv (H : Fam S r) (hL : Lg S L) {ρ : ι → ℝ} {v τ : ι → ℂ}
    (h : ∀ᶠ i in L, On (S i) 1 (ρ i) (v i) (τ i)) :
    Tendsto (fun i => (JJ (S i).q : ℂ) * v i) L (𝓝 0) := by
  rw [Metric.tendsto_nhds]
  intro δ hδ
  have hπ := Real.pi_pos
  filter_upwards [On.basic H hL, h, hL.rpow_small (show (2 / 5 : ℝ) < 1 by norm_num)
    (show 0 < δ / (8 * π) by positivity)] with i a1 a2 a3
  obtain ⟨-, -, -, -, b5, -⟩ := a1 _ _ _ _ le_rfl a2
  rw [Real.rpow_one] at a3
  rw [dist_zero_right, norm_mul, Complex.norm_natCast]
  calc (JJ (S i).q : ℝ) * ‖v i‖ ≤ δ / (8 * π) * (S i).q * ‖v i‖ :=
        mul_le_mul_of_nonneg_right ((J_le _).trans a3) (norm_nonneg _)
    _ = δ / (8 * π) * ((S i).q * ‖v i‖) := by ring
    _ ≤ δ / (8 * π) * (4 * π) := by gcongr
    _ = δ / 2 := by field_simp; ring
    _ < δ := by linarith

/-- The origins `u_j`, `J ≤ j ≤ J + ρ + 1`, in the chart at `J` (proof of Lemma 20.6: "as `y/J → 1` and `y|v| → 0`,
(16.3) puts all origins `u_j`, `J ≤ j ≤ y`, at `o(1)` in the chart at `J`, and the units have ratios `1 + o(1)`"). -/
lemma chart_J (H : Fam S r) (hL : Lg S L) : ∀ᶠ i in L, ∀ (ρ : ℝ) (v τ : ℂ) (j : ℕ), On (S i) 1 ρ v τ →
    JJ (S i).q ≤ j → (j : ℝ) ≤ JJ (S i).q + ρ + 1 →
    ‖pos (S i).comp (JJ (S i).q) v ((S i).comp.u j v)‖ ≤ 1 / 100 ∧
    ‖(S i).comp.e j v / (S i).comp.e (JJ (S i).q) v - 1‖ ≤ 1 / 100 := by
  have key : ∀ᶠ i in L, ∀ x : ℝ × ℂ × ℂ × ℕ, (On (S i) 1 x.1 x.2.1 x.2.2.1 ∧ JJ (S i).q ≤ x.2.2.2 ∧
      (x.2.2.2 : ℝ) ≤ JJ (S i).q + x.1 + 1) →
      ‖pos (S i).comp (JJ (S i).q) x.2.1 ((S i).comp.u x.2.2.2 x.2.1)‖ ≤ 1 / 100 ∧
      ‖(S i).comp.e x.2.2.2 x.2.1 / (S i).comp.e (JJ (S i).q) x.2.1 - 1‖ ≤ 1 / 100 := by
    refine by_ultra fun U hU x hx => ?_
    have hL' := hL.mono hU
    have hratio : Tendsto (fun i => ((x i).2.2.2 : ℝ) / JJ (S i).q) U (𝓝 1) := by
      rw [Metric.tendsto_nhds]
      intro δ hδ
      filter_upwards [hx, hL'.J_ge, hL'.rpow_small (show (1 / 4 : ℝ) < 2 / 5 by norm_num)
        (show 0 < δ / 8 by positivity), hL'.qr.eventually_ge_atTop 1] with i a1 a2 a3 a4
      have hJ0 : (0 : ℝ) < JJ (S i).q := by
        have : (1 : ℝ) ≤ ((S i).q : ℝ) ^ (2 / 5 : ℝ) := Real.one_le_rpow a4 (by norm_num)
        linarith
      have b1 : (JJ (S i).q : ℝ) ≤ (x i).2.2.2 := by exact_mod_cast a1.2.1
      have b2 := a1.2.2
      have b3 := a1.1.hi
      have b4 : (1 : ℝ) ≤ ((S i).q : ℝ) ^ (1 / 4 : ℝ) := Real.one_le_rpow a4 (by norm_num)
      rw [Real.dist_eq, abs_lt]
      constructor
      · have : 1 ≤ ((x i).2.2.2 : ℝ) / JJ (S i).q := by rw [le_div_iff₀ hJ0]; linarith
        linarith
      · rw [sub_lt_iff_lt_add, div_lt_iff₀ hJ0]
        nlinarith
    obtain ⟨c1, c2⟩ := seq_posJ H hL' (by norm_num) le_rfl hL'.J_top hratio
      (On.Jv H hL' (hx.mono fun i h => h.1))
    rw [posU_one] at c2
    filter_upwards [Metric.tendsto_nhds.1 c1 (1 / 100) (by norm_num),
      Metric.tendsto_nhds.1 c2 (1 / 100) (by norm_num)] with i a1 a2
    rw [dist_eq_norm] at a1
    rw [dist_zero_right] at a2
    exact ⟨a2.le, a1.le⟩
  filter_upwards [key] with i a1 ρ v τ j b1 b2 b3 using a1 (ρ, v, τ, j) ⟨b1, b2, b3⟩

/-- The origin `u_{⌊J/2⌋}` is at a bounded position in the chart at `J`, by (16.3). -/
lemma chart_half (H : Fam S r) (hL : Lg S L) : ∀ᶠ i in L, ∀ (ρ : ℝ) (v τ : ℂ), On (S i) 1 ρ v τ →
    ‖pos (S i).comp (JJ (S i).q) v ((S i).comp.u (JJ (S i).q / 2) v)‖ ≤ ‖posU (1 / 2) 0‖ + 1 := by
  have key : ∀ᶠ i in L, ∀ x : ℝ × ℂ × ℂ, On (S i) 1 x.1 x.2.1 x.2.2 →
      ‖pos (S i).comp (JJ (S i).q) x.2.1 ((S i).comp.u (JJ (S i).q / 2) x.2.1)‖ ≤ ‖posU (1 / 2) 0‖ + 1 := by
    refine by_ultra fun U hU x hx => ?_
    have hL' := hL.mono hU
    have hratio := div_ratio hL'.J_top (k := 2) (by norm_num)
    rw [show (1 : ℝ) / ((2 : ℕ) : ℝ) = 1 / 2 by norm_num] at hratio
    obtain ⟨-, c2⟩ := seq_posJ H hL' le_rfl (by norm_num) hL'.J_top hratio (On.Jv H hL' hx)
    filter_upwards [Metric.tendsto_nhds.1 c2 1 one_pos] with i a1
    rw [dist_eq_norm] at a1
    have := norm_le_norm_add_norm_sub' (pos (S i).comp (JJ (S i).q) (x i).2.1
      ((S i).comp.u (JJ (S i).q / 2) (x i).2.1)) (posU (1 / 2) 0)
    linarith
  filter_upwards [key] with i a1 ρ v τ b1 using a1 (ρ, v, τ) b1

end

end MLC.SibP
