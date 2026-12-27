/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.SiblingPassage.Logarithm

@[expose] public section

/-! # SiblingPassage, Parameters

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

/-! ### part F -/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.SibP
open MLC.Passage (Comp PassageHyp Est ell g kap hq cover X tpi_ne C0 cw)
open MLC.Chains (UU ll JJ)

/-- The step integral bound of Lemma 16.6, with its constant `C`. -/
def StepInt (C : ℝ) : Prop := ∀ (F : ℂ → ℂ) (x₀ : ℂ) (ϱ η : ℝ), 0 < ϱ → η ≤ 1 / 8 →
    DifferentiableOn ℂ F (ball x₀ ϱ) → (∀ x ∈ ball x₀ ϱ, ‖F x - x‖ ≤ η * ϱ) → F x₀ ≠ x₀ →
    ‖Passage.segInt (Passage.om F) x₀ (F x₀) - 1‖ ≤ C * η ^ 2

/-! ## Following the coordinates at one parameter -/

section one
variable {c : Comp} {v : ℂ} {C : ℝ}

/-- The outgoing coordinates along an orbit whose positions near `-1/2` are known: they change by
`O(1/a)` in all. -/
lemma follow_out (h6 : StepInt C) (hC : 0 < C) {a N : ℕ} (ha : 2 ≤ a) (haC : 2000 * C0 ≤ a)
    (hE : ∀ j, a ≤ j → j ≤ N → Est c j v (1 / 400)) {W : ℕ → ℂ}
    (hW : ∀ j, a ≤ j → j ≤ N → pos c j v (W j) ∈ ball (-1 / 2 : ℂ) (1 / 200))
    (hF : ∀ j, a ≤ j → j < N → c.F v (W (j + 1)) = W j) :
    ∀ j, a ≤ j → j ≤ N → ‖c.b j v (W j) - c.b a v (W a)‖
      ≤ 128 * C * C0 ^ 2 * (1 / ((a : ℝ) - 1) - 1 / ((j : ℝ) - 1)) := by
  have hC0 := Passage.C0_pos
  have ha' : (2 : ℝ) ≤ a := by exact_mod_cast ha
  intro j haj
  induction j, haj using Nat.le_induction with
  | base => intro _; simp
  | succ j haj ih =>
    intro hjN
    have hj' : (a : ℝ) ≤ j := by exact_mod_cast haj
    have h1 := ((hE j haj (by omega)).step_out h6 (by linarith) (haC.trans hj') (hW (j + 1) (by omega) hjN)).2
    rw [Comp.bx, ch_pos (hE (j + 1) (by omega) hjN).he, hF j haj (by omega)] at h1
    have h2 := Passage.tele (C := 128 * C * C0 ^ 2) (by positivity) (x := (j : ℝ)) (by linarith)
    have h3 := ih (by omega)
    have h4 : c.b (j + 1) v (W (j + 1)) - c.b a v (W a)
        = (c.b j v (W j) - c.b a v (W a)) - (c.b j v (W j) - c.b (j + 1) v (W (j + 1))) := by ring
    rw [h4]
    refine (norm_sub_le _ _).trans ((add_le_add h3 (h1.trans h2)).trans (le_of_eq ?_))
    push_cast; ring

/-- From a bound for `A_j` to a position. -/
lemma pos_of_A {j : ℕ} (hE : Est c j v (1 / 400)) (hj : (0 : ℝ) < j) (hv : ‖j * v‖ ≤ 2 * cw) {P : ℂ} {K : ℝ}
    (hP : pos c j v P ∈ ball (0 : ℂ) (1 / 50)) (hA : ‖c.A j v P‖ ≤ K) : ‖pos c j v P‖ ≤ K / (π * j) := by
  have h1 := (hE.Ax_lips hj hv hP (y := 0) (mem_ball_self (by norm_num))).1
  rw [Passage.Est.Ax_zero, sub_zero, sub_zero, Comp.Ax, ch_pos hE.he] at h1
  rw [le_div_iff₀ (by positivity)]; linarith

/-- The descent in the proof of Lemma 20.3. `W y r` is the point `w(q - y + r)`. -/
lemma follow_in (h6 : StepInt C) (hC : 0 < C) {a N : ℕ} (ha : 2 ≤ a) (haC : 2000 * C0 ≤ a)
    (hE : ∀ j, a ≤ j → j ≤ N → Est c j v (1 / 400)) (hv : ∀ j, a ≤ j → j ≤ N → ‖(j : ℂ) * v‖ ≤ 2 * cw)
    {W : ℕ → ℝ → ℂ} (hWc : ∀ j, a ≤ j → j < N → ContinuousOn (W j) (Icc 0 1))
    (hW1 : ∀ j, a ≤ j → j < N → W j 0 = W (j + 1) 1)
    (hF : ∀ j, a ≤ j → j < N → ∀ r ∈ Icc (0 : ℝ) 1, c.F v (W j r) = W (j + 1) r) {τ : ℂ} {K : ℝ}
    (hN : a ≤ N) (h0 : ∀ r ∈ Icc (0 : ℝ) 1, pos c N v (W N r) ∈ ball (0 : ℂ) (1 / 200) ∧ ‖c.A N v (W N r) - τ‖ ≤ K)
    (hK : ‖τ‖ + K + 128 * C * C0 ^ 2 ≤ a / 200) :
    ∀ k, a + k ≤ N → ∀ r ∈ Icc (0 : ℝ) 1, ‖pos c (N - k) v (W (N - k) r)‖ ≤ 1 / 600 ∧
      ‖c.A (N - k) v (W (N - k) r) - τ‖
        ≤ K + 128 * C * C0 ^ 2 * (1 / (((N - k : ℕ) : ℝ) - 1) - 1 / ((N : ℝ) - 1)) := by
  have hC0 := Passage.C0_pos
  have ha' : (2 : ℝ) ≤ a := by exact_mod_cast ha
  set C' := 128 * C * C0 ^ 2 with hC'
  have hC'0 : 0 < C' := by positivity
  -- a coordinate within the bound gives the position
  have hp : ∀ j, a ≤ j → j ≤ N → ∀ P, pos c j v P ∈ ball (0 : ℂ) (1 / 200) → ‖c.A j v P - τ‖ ≤ K + C' →
      ‖pos c j v P‖ ≤ 1 / 600 := by
    intro j h1 h2 P h3 h4
    have h5 : (a : ℝ) ≤ j := by exact_mod_cast h1
    have h7 : ‖c.A j v P‖ ≤ a / 200 := by
      have := norm_le_norm_add_norm_sub' (c.A j v P) τ; linarith
    refine (pos_of_A (hE j h1 h2) (by linarith) (hv j h1 h2) (ball_subset_ball (by norm_num) h3) h7).trans ?_
    rw [div_le_iff₀ (by have := Real.pi_pos; nlinarith)]
    nlinarith [Real.pi_gt_three]
  intro k
  induction k with
  | zero =>
    intro _ r hr
    obtain ⟨h1, h2⟩ := h0 r hr
    simp only [Nat.sub_zero, sub_self, mul_zero, add_zero]
    exact ⟨hp N hN le_rfl _ h1 (by linarith), h2⟩
  | succ k ih =>
    intro hk
    obtain ⟨y, hy, hyk⟩ : ∃ y, N - (k + 1) = y ∧ N - k = y + 1 := ⟨_, rfl, by omega⟩
    have hay : a ≤ y := by omega
    have hyN : y < N := by omega
    have hy' : (a : ℝ) ≤ y := by exact_mod_cast hay
    have ih' := ih (by omega)
    rw [hyk] at ih'
    rw [hy]
    have E0 := hE y hay hyN.le
    have E1 := hE (y + 1) (by omega) (by omega)
    have hy1 : (0 : ℝ) < y := by linarith
    have hyC : 2000 * C0 ≤ y := haC.trans hy'
    have hNr : (y : ℝ) + 1 ≤ N := by exact_mod_cast hyN
    have ht := Passage.tele hC'0 (x := (y : ℝ)) (by linarith)
    have hpN : 0 < 1 / ((N : ℝ) - 1) := by have : (0 : ℝ) < (N : ℝ) - 1 := by linarith
                                           positivity
    have hpy : 1 / ((y : ℝ) - 1) ≤ 1 := by rw [div_le_one (by linarith)]; linarith
    have hyc : ((y + 1 : ℕ) : ℝ) - 1 = y := by push_cast; ring
    -- one step, at a point of known position
    have key : ∀ r ∈ Icc (0 : ℝ) 1, pos c y v (W y r) ∈ ball (0 : ℂ) (1 / 200) →
        ‖c.A y v (W y r) - τ‖ ≤ K + C' * (1 / ((y : ℝ) - 1) - 1 / ((N : ℝ) - 1)) := by
      intro r hr h1
      have h2 := (E0.step_in E1 h6 hy1 hyC h1).2
      rw [Comp.Ax, ch_pos E0.he, hF y hay hyN r hr] at h2
      have h3 := (ih' r hr).2
      rw [hyc] at h3
      have h4 : c.A y v (W y r) - τ
          = (c.A (y + 1) v (W (y + 1) r) - τ) - (c.A (y + 1) v (W (y + 1) r) - c.A y v (W y r)) := by ring
      rw [h4]
      refine (norm_sub_le _ _).trans ((add_le_add h3 (h2.trans ht)).trans (le_of_eq ?_))
      ring
    have key2 : ∀ r ∈ Icc (0 : ℝ) 1, pos c y v (W y r) ∈ ball (0 : ℂ) (1 / 200) →
        ‖pos c y v (W y r)‖ ≤ 1 / 600 := fun r hr h1 =>
      hp y hay hyN.le _ h1 ((key r hr h1).trans (by nlinarith))
    -- the position at `r = 0`
    have h00 : ‖pos c y v (W y 0)‖ < 1 / 200 := by
      have h1 := (ih' 1 ⟨zero_le_one, le_rfl⟩).1
      set x := pos c (y + 1) v (W (y + 1) 1) with hx
      have h2 : pos c y v (W y 0) = c.D y v 0 + (1 + c.D y v 1 - c.D y v 0) * x := by
        rw [hW1 y hay hyN, ← ch_pos E1.he (W (y + 1) 1), ← hx, E0.ch_succ, pos_ch E0.he]
      have d0 := E0.small_D hy1 hyC (x := 0) (by simp)
      have d1 := E0.small_D hy1 hyC (x := 1) (by simp)
      have h3 : ‖(1 + c.D y v 1 - c.D y v 0 : ℂ)‖ ≤ 1 + 1 / 1000 := by
        have := norm_sub_le (1 + c.D y v 1) (c.D y v 0)
        have h4 := norm_add_le (1 : ℂ) (c.D y v 1)
        rw [norm_one] at h4; linarith
      rw [h2]
      refine (norm_add_le _ _).trans_lt ?_
      rw [norm_mul]
      have := mul_le_mul h3 h1 (norm_nonneg _) (by norm_num)
      linarith
    have hcont : ContinuousOn (fun r => ‖pos c y v (W y r)‖) (Icc 0 1) :=
      (((hWc y hay hyN).sub continuousOn_const).div_const _).norm
    have hall : ∀ r ∈ Icc (0 : ℝ) 1, ‖pos c y v (W y r)‖ < 1 / 200 := by
      intro r hr
      by_contra h1
      push Not at h1
      have h2 : ‖pos c y v (W y 0)‖ ≤ 1 / 600 := key2 0 ⟨le_rfl, zero_le_one⟩ (by simpa using h00)
      obtain ⟨r', hr', h3⟩ := intermediate_value_Icc hr.1 (hcont.mono (Icc_subset_Icc le_rfl hr.2))
        (show (1 / 300 : ℝ) ∈ Icc _ _ from ⟨by linarith, by linarith⟩)
      have h4 := key2 r' ⟨hr'.1, hr'.2.trans hr.2⟩ (by simp only at h3; rw [mem_ball_zero_iff, h3]; norm_num)
      simp only at h3
      rw [h3] at h4; norm_num at h4
    intro r hr
    have h1 : pos c y v (W y r) ∈ ball (0 : ℂ) (1 / 200) := by simpa using hall r hr
    exact ⟨key2 r hr h1, key r hr h1⟩

end one

/-! ## Lemma 20.3 -/

/-- The setting of Section 20.1 at the parameter `v`, for Lemmas 20.3 to 20.5: `T = 2πi/v = q + τ` with `|τ| ≤ ηρ`,
`q^{3/20} ≤ ρ ≤ q^{1/4}`, and `G_c(0) = 2^{-nd}` with `d ≥ q - 4`. -/
structure On (R : Rec) (η ρ : ℝ) (v τ : ℂ) : Prop where
  T : Tq R.q v τ
  lo : (R.q : ℝ) ^ (3 / 20 : ℝ) ≤ ρ
  hi : ρ ≤ (R.q : ℝ) ^ (1 / 4 : ℝ)
  tau : ‖τ‖ ≤ η * ρ
  G : R.G v 0 ≤ (2 : ℝ) ^ (-(R.n * ((R.q : ℝ) - 4)))

section
variable {ι : Type*} {S : ι → Rec} {r : ℝ} {L : Filter ι}

lemma floor_ratio (hL : Lg S L) {ε : ℝ} (hε : 0 < ε) :
    Tendsto (fun i => ((⌊ε * (S i).q⌋₊ : ℕ) : ℝ) / (S i).q) L (𝓝 ε) :=
  (tendsto_nat_floor_mul_div_atTop hε.le).comp hL.qr

/-- the position `-1/2 + o(1)` of `w(j+r)` in the chart at `j`, `l_* ≤ j ≤ ε₁ q` -/
lemma outer (H : Fam S r) {κ : ℝ} (hκ : 0 < κ) : ∃ ε₁ > 0, ∀ L : Filter ι, Lg S L → ∀ᶠ i in L, ∀ x : ℂ × ℂ × ℕ × ℝ,
    (Tq (S i).q x.1 x.2.1 ∧ ‖x.2.1‖ ≤ ((S i).q : ℝ) ^ (1 / 4 : ℝ) ∧ ls (S i).q ≤ x.2.2.1 ∧
      (x.2.2.1 : ℝ) ≤ ε₁ * (S i).q ∧ x.2.2.2 ∈ Icc (0 : ℝ) 1) →
    (S i).G x.1 0 < (2 : ℝ) ^ (-((S i).n * (x.2.2.1 + x.2.2.2))) ∧
      ‖pos (S i).comp x.2.2.1 x.1 ((S i).w x.1 (x.2.2.1 + x.2.2.2)) - (-1 / 2)‖ ≤ κ := by
  have h1 := posW_cont (t := ((1 : ℝ), (0 : ℂ))) one_pos (by simp [Real.pi_pos]) (by simp [Real.pi_pos])
  have h2 : posW 1 0 = -1 / 2 := by rw [posW_zero]; simp; norm_num
  obtain ⟨ρ, hρ, h3⟩ := Metric.continuousAt_iff.1 h1 (κ / 2) (by positivity)
  simp only [h2] at h3
  refine ⟨min (1 / 100) (ρ / 20), by positivity, fun L hL => ev_all' fun x M hM hx => ?_⟩
  have hL' := hL.mono hM
  have hk := hL'.k_top H
  have hj : ∀ᶠ i in M, ls (S i).q ≤ (x i).2.2.1 := hx.mono fun i h => h.2.2.1
  have hjt : Tendsto (fun i => (x i).2.2.1) M atTop := tendsto_atTop_mono' M hj hL'.ls_top
  have hv : ∀ᶠ i in M, ((S i).q : ℝ) * ‖(x i).1‖ ≤ 4 * π := by
    filter_upwards [hx, hL'.rpow_small (show (1 / 4 : ℝ) < 1 by norm_num) (show (0 : ℝ) < 1 / 2 by norm_num),
      hL'.q_top.eventually_gt_atTop 0] with i a1 a2 a3
    rw [Real.rpow_one] at a2
    exact (a1.1.bound (by linarith [a1.2.1]) a3).2.2.1
  have hjv : ∀ᶠ i in M, ((x i).2.2.1 : ℝ) * ‖(x i).1‖ ≤ 1 / 2 ∧ ((x i).2.2.1 : ℝ) * ‖(x i).1‖ < ρ := by
    filter_upwards [hv, hx] with i a1 a2
    have a3 := norm_nonneg (x i).1
    have a4 : ((x i).2.2.1 : ℝ) * ‖(x i).1‖ ≤ min (1 / 100) (ρ / 20) * (4 * π) := by
      calc _ ≤ min (1 / 100) (ρ / 20) * (S i).q * ‖(x i).1‖ := mul_le_mul_of_nonneg_right a2.2.2.2.1 a3
        _ = min (1 / 100) (ρ / 20) * ((S i).q * ‖(x i).1‖) := by ring
        _ ≤ _ := mul_le_mul_of_nonneg_left a1 (by positivity)
    have a5 := min_le_left (1 / 100) (ρ / 20)
    have a6 := min_le_right (1 / 100) (ρ / 20)
    have a7 := Real.pi_lt_d2
    have a8 := Real.pi_pos
    constructor <;> nlinarith
  have hσ : ∀ᶠ i in M, (0 : ℝ) < (x i).2.2.1 ∧ 1 ≤ ((x i).2.2.1 + (x i).2.2.2) / (x i).2.2.1 ∧
      ((x i).2.2.1 + (x i).2.2.2) / (x i).2.2.1 ≤ 2 ∧
      |((x i).2.2.1 + (x i).2.2.2) / (x i).2.2.1 - 1| < ρ := by
    filter_upwards [hx, hjt.eventually_gt_atTop 0, (tendsto_natCast_atTop_atTop.comp hjt).eventually_gt_atTop (1 / ρ)]
      with i a1 a2 a3
    have a4 : (1 : ℝ) ≤ (x i).2.2.1 := by exact_mod_cast a2
    obtain ⟨-, -, -, -, a5, a6⟩ := a1
    have a7 : (0 : ℝ) < (x i).2.2.1 := by linarith
    have e : ((x i).2.2.1 + (x i).2.2.2) / (x i).2.2.1 - 1 = (x i).2.2.2 / (x i).2.2.1 := by field_simp; ring
    refine ⟨a7, by rw [le_div_iff₀ a7]; linarith, by rw [div_le_iff₀ a7]; linarith, ?_⟩
    rw [e, abs_of_nonneg (by positivity), div_lt_iff₀ a7]
    simp only [Function.comp] at a3
    rw [div_lt_iff₀ hρ] at a3; linarith
  obtain ⟨b1, b2⟩ := seq_172 H hk (σ₀ := 1) (σ₁ := 2) (M := 1) one_pos (by linarith [Real.pi_gt_three])
    (J := fun i => (x i).2.2.1) (s := fun i => (x i).2.2.1 + (x i).2.2.2) (v := fun i => (x i).1) (hL'.U_ls hj)
    (hjt.eventually_gt_atTop 0) (by
      filter_upwards [hjv, hσ] with i a1 a2
      simp only [Kc, mem_ofPred_eq, norm_mul, Complex.norm_natCast]
      exact ⟨⟨a2.2.1, a2.2.2.1⟩, by linarith, by
        have : 0 ≤ ((x i).2.2.1 : ℝ) * ‖(x i).1‖ := by positivity
        nlinarith [a2.2.2.1]⟩)
  filter_upwards [b1, Metric.tendsto_nhds.1 b2 (κ / 2) (by positivity), hjv, hσ] with i a1 a2 a3 a4
  refine ⟨a1, ?_⟩
  have a5 := h3 (x := (((x i).2.2.1 + (x i).2.2.2) / (x i).2.2.1, ((x i).2.2.1 : ℂ) * (x i).1)) (by
    rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, dist_zero_right, norm_mul, Complex.norm_natCast]
    exact ⟨a4.2.2.2, a3.2⟩)
  rw [dist_eq_norm] at a5
  rw [dist_zero_right] at a2
  have := norm_sub_le_norm_sub_add_norm_sub (pos (S i).comp (x i).2.2.1 (x i).1
    ((S i).w (x i).1 ((x i).2.2.1 + (x i).2.2.2))) (posW (((x i).2.2.1 + (x i).2.2.2) / (x i).2.2.1)
      (((x i).2.2.1 : ℂ) * (x i).1)) (-1 / 2)
  linarith

/-- the entering position `o(1)` of `w(q - y + r)` in the chart at `y = ⌊εq⌋` -/
lemma enter (H : Fam S r) (hL : Lg S L) {ε : ℝ} (h0 : 0 < ε) (h1 : ε < 1) {κ : ℝ} (hκ : 0 < κ) :
    ∀ᶠ i in L, ∀ x : ℂ × ℂ × ℝ,
      (Tq (S i).q x.1 x.2.1 ∧ ‖x.2.1‖ ≤ ((S i).q : ℝ) ^ (1 / 4 : ℝ) ∧ x.2.2 ∈ Icc (0 : ℝ) 1) →
      (S i).G x.1 0 < (2 : ℝ) ^ (-((S i).n * ((S i).q - ⌊ε * (S i).q⌋₊ + x.2.2))) ∧
        ‖pos (S i).comp ⌊ε * (S i).q⌋₊ x.1 ((S i).w x.1 ((S i).q - ⌊ε * (S i).q⌋₊ + x.2.2))‖ < κ := by
  refine ev_all' fun x M hM hx => ?_
  have hL' := hL.mono hM
  have hk := hL'.k_top H
  set J : ι → ℕ := fun i => ⌊ε * (S i).q⌋₊ with hJ
  have hfr := floor_ratio hL' h0
  have hJt : Tendsto J M atTop := tendsto_nat_floor_atTop.comp (hL'.qr.const_mul_atTop h0)
  have hqp := hL'.qr.eventually_gt_atTop 0
  have hJp : ∀ᶠ i in M, (0 : ℝ) < J i := (hJt.eventually_gt_atTop 0).mono fun i h => by exact_mod_cast h
  have hτ := hL'.tau_small (show (1 / 4 : ℝ) < 1 by norm_num) (hx.mono fun i h => h.2.1)
  have hqv := Tq.lim hL' (hx.mono fun i h => h.1) hτ
  have hεc : (ε : ℂ) ≠ 0 := by exact_mod_cast h0.ne'
  have ha : Tendsto (fun i => (J i : ℂ) * (x i).1) M (𝓝 (2 * π * I * ε)) := by
    have := ((Complex.continuous_ofReal.tendsto ε).comp hfr).mul hqv
    rw [mul_comm (ε : ℂ)] at this
    refine this.congr' ?_
    filter_upwards [hqp] with i a1
    have : ((S i).q : ℂ) ≠ 0 := by exact_mod_cast a1.ne'
    simp only [Function.comp, hJ]; push_cast; field_simp
  have hσ : Tendsto (fun i => ((S i).q - J i + (x i).2.2) / (J i : ℝ)) M (𝓝 ((1 - ε) / ε)) := by
    have e1 : Tendsto (fun i => (x i).2.2 / ((S i).q : ℝ)) M (𝓝 0) := by
      refine squeeze_zero' ?_ ?_ (tendsto_inv_atTop_zero.comp hL'.qr)
      · filter_upwards [hx, hqp] with i a1 a2; exact div_nonneg a1.2.2.1 a2.le
      · filter_upwards [hx, hqp] with i a1 a2
        rw [Function.comp, ← one_div]; exact div_le_div_of_nonneg_right a1.2.2.2 a2.le
    have := (((tendsto_const_nhds (x := (1 : ℝ))).sub hfr).add e1).div hfr h0.ne'
    rw [add_zero] at this
    refine this.congr' ?_
    filter_upwards [hqp, hJp] with i a1 a2
    have a2' : ((⌊ε * (S i).q⌋₊ : ℕ) : ℝ) ≠ 0 := a2.ne'
    simp only [hJ, Pi.div_apply]; field_simp
  have hpair : Tendsto (fun i => ((((S i).q - J i + (x i).2.2) / (J i : ℝ)), (J i : ℂ) * (x i).1)) M
      (𝓝 ((1 - ε) / ε, 2 * π * I * ε)) := hσ.prodMk_nhds ha
  have hn : ‖(2 * π * I * ε : ℂ)‖ = 2 * π * ε := by
    rw [norm_mul, Passage.norm_tpi, Complex.norm_real, Real.norm_of_nonneg h0.le]
  have hσ0 : 0 < (1 - ε) / ε := div_pos (by linarith) h0
  have hπ := Real.pi_pos
  set m := 2 * π - π * min ε (1 - ε) with hm
  have hmin : 0 < min ε (1 - ε) := lt_min h0 (by linarith)
  have hU : Tendsto (fun i => UU (S i).p / J i) M (𝓝 0) := by
    refine hL'.U_ls ?_
    filter_upwards [hL'.rpow_small (show (1 / 25 : ℝ) < 1 by norm_num) (show 0 < ε / 2 by positivity),
      hfr.eventually_const_lt (show ε / 2 < ε by linarith), hqp] with i a1 a2 a3
    rw [Real.rpow_one] at a1
    rw [lt_div_iff₀ a3] at a2
    have := ls_le (S i).q
    exact_mod_cast (this.trans a1).trans a2.le
  have hK : ∀ᶠ i in M, ((((S i).q - J i + (x i).2.2) / (J i : ℝ)), (J i : ℂ) * (x i).1)
      ∈ Kc ((1 - ε) / ε / 2) ((1 - ε) / ε + 1) m := by
    have a1 := hσ.eventually (lt_mem_nhds (show (1 - ε) / ε / 2 < (1 - ε) / ε by linarith))
    have a2 := hσ.eventually (gt_mem_nhds (show (1 - ε) / ε < (1 - ε) / ε + 1 by linarith))
    have a3 := ha.norm.eventually (gt_mem_nhds (show ‖(2 * π * I * ε : ℂ)‖ < m by
      rw [hn, hm]; nlinarith [min_le_right ε (1 - ε)]))
    have a4 := (hσ.mul ha.norm).eventually (gt_mem_nhds (show (1 - ε) / ε * ‖(2 * π * I * ε : ℂ)‖ < m by
      rw [hn, show (1 - ε) / ε * (2 * π * ε) = 2 * π * (1 - ε) by field_simp, hm]
      nlinarith [min_le_left ε (1 - ε)]))
    filter_upwards [a1, a2, a3, a4] with i a1 a2 a3 a4
    exact ⟨⟨a1.le, a2.le⟩, a3.le, a4.le⟩
  obtain ⟨b1, b2⟩ := seq_172 H hk (by positivity) (show m < 2 * π by rw [hm]; nlinarith) (J := J)
    (s := fun i => (S i).q - J i + (x i).2.2) (v := fun i => (x i).1) hU (hJt.eventually_gt_atTop 0) hK
  have b3 := (posW_cont (t := ((1 - ε) / ε, 2 * π * I * ε)) hσ0 (by simp only; rw [hn]; nlinarith) (by
    simp only; rw [hn, show (1 - ε) / ε * (2 * π * ε) = 2 * π * (1 - ε) by field_simp]; nlinarith)).tendsto.comp hpair
  rw [posW_ret h0 h1] at b3
  have b4 := b2.add b3
  rw [add_zero] at b4
  filter_upwards [b1, Metric.tendsto_nhds.1 b4 κ hκ] with i a1 a2
  refine ⟨a1, ?_⟩
  rw [dist_zero_right] at a2
  simpa [Function.comp] using a2

end

end MLC.SibP
