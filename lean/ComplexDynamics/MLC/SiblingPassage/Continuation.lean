/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.SiblingPassage.SecondRange

@[expose] public section

/-! # SiblingPassage, Continuation

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

/-! ### part M11 -/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.SibP
open MLC.Passage (Comp PassageHyp Est ell g kap hq cover X tpi_ne C0 cw)
open MLC.Chains (UU ll JJ)

section
variable {ι : Type*} {S : ι → Rec} {r : ℝ} {L : Filter ι}

/-- Along a continuous path of parameters, the position of `z_{(mq+J)n}` in the chart at `J` is continuous, and so is
its coordinate `A_J` where the position is in the pole-free neighborhood (holomorphic dependence, Section 16.5). -/
lemma path_cont (H : Fam S r) (i : ι) (m J : ℕ) {a b : ℝ} {v : ℝ → ℂ} (hv : ContinuousOn v (Icc a b))
    (hr : ∀ t ∈ Icc a b, ‖v t‖ < r) (hE : ∀ t ∈ Icc a b, Est (S i).comp J (v t) (1 / 400)) :
    ContinuousOn (fun t => pos (S i).comp J (v t) ((S i).z (v t) ((S i).n * (m * (S i).q + J)))) (Icc a b) ∧
    ∀ t ∈ Icc a b, ‖pos (S i).comp J (v t) ((S i).z (v t) ((S i).n * (m * (S i).q + J)))‖ < 1 / 8 →
      ContinuousWithinAt (fun t => (S i).comp.A J (v t) ((S i).z (v t) ((S i).n * (m * (S i).q + J))))
        (Icc a b) t := by
  have hmaps : MapsTo v (Icc a b) (ball (0 : ℂ) r) := fun t ht => mem_ball_zero_iff.2 (hr t ht)
  have hu : ∀ j, ContinuousOn (fun t => (S i).comp.u j (v t)) (Icc a b) := fun j =>
    (Passage.u_an H.pass i j).continuousOn.comp hv hmaps
  have he : ContinuousOn (fun t => (S i).comp.e J (v t)) (Icc a b) :=
    (Passage.e_an H.pass i J).continuousOn.comp hv hmaps
  have eP : ∀ t, (S i).z (v t) ((S i).n * (m * (S i).q + J)) = (S i).comp.u (m * (S i).q + J) (v t) :=
    fun t => ((S i).comp_u _ _).symm
  have hpos : ContinuousOn (fun t => pos (S i).comp J (v t) ((S i).z (v t) ((S i).n * (m * (S i).q + J))))
      (Icc a b) := by
    simp only [eP, pos]
    exact ((hu _).sub (hu J)).div he fun t ht => (hE t ht).he
  refine ⟨hpos, fun t ht hsm => ?_⟩
  have hmem : (S i).z (v t) ((S i).n * (m * (S i).q + J)) ∈ (S i).comp.ch J (v t) '' Passage.Nn :=
    ⟨_, Passage.ball_zero_sub (by rwa [mem_ball, dist_zero_right]), ch_pos (hE t ht).he _⟩
  have hd := Passage.A_joint H.pass i (hr t ht) (hE t ht) hmem
  have hP : ContinuousWithinAt (fun t => (S i).z (v t) ((S i).n * (m * (S i).q + J))) (Icc a b) t := by
    simp only [eP]; exact hu _ t ht
  have := hd.continuousAt.comp_continuousWithinAt
    (f := fun t => (v t, (S i).z (v t) ((S i).n * (m * (S i).q + J)))) ((hv t ht).prodMk hP)
  exact this

set_option maxHeartbeats 1000000 in
/-- **[Jas26b, Lemma 20.6]** "Let `m ≥ 1` and `q^{3/20} ≤ ρ' ≤ ρ ≤ q^{1/4}`, and let `c` run through the points of the
ray of depth `nd`, `d = (m+1)q + s`, for `s` in an interval `[-ρ', s₁]` with `s₁ ≤ q - ρ`, on which `|τ| ≤ ηρ`. Then
`β_m` is defined and `β_m - τ = ⌈-s⌉ + O(l_* + 1)` for `-ρ' ≤ s ≤ min(s₁, -4)`, `= o(l)` for `-4 ≤ s ≤ s₁` (20.10). In
particular `|β_m - τ| ≤ C₇ ρ'` and `|Im(β_m - τ)| ≤ l`."

The parameter runs along the ray as a continuous path `v(s)` (`c = ψ_H(e^{v})`, `T = 2πi/v = q + τ`). `β_m` is defined
means the position of `z_{(mq+J)n}` in the chart at `J` is less than `1/50`. Here `C₇ = 2`, the constant of
`O(l_* + 1)` is `C`, and `o(l)` is `≤ κ l` for every `κ > 0`, eventually along `L`. Hypotheses `h194`, `hcrit`: as in
`lemma_20_5`. -/
theorem lemma_20_6 (H : Fam S r) (hL : Lg S L)
    (h194 : ∀ κ > 0, ∀ᶠ i in L, ∀ v τ : ℂ, Tq (S i).q v τ → ‖τ‖ ≤ ((S i).q : ℝ) ^ (1 / 4 : ℝ) →
      ∀ s ∈ Icc (-4 : ℝ) (ls (S i).q), (S i).G v 0 < (2 : ℝ) ^ (-((S i).n * ((ll (S i).q : ℝ) + s))) ∧
        pos (S i).comp (ll (S i).q) v ((S i).ze v (ll (S i).q) s) ∈ ball (-1 / 2 : ℂ) (1 / 50) ∧
        ‖(S i).comp.b (ll (S i).q) v ((S i).ze v (ll (S i).q) s)‖ ≤ κ * l1 (S i).q)
    (hcrit : ∃ c' > 0, ∃ Cκ : ℝ, ∀ᶠ i in L, ∀ (ρ : ℝ) (v τ : ℂ), On (S i) (1 / 1000) ρ v τ →
      ∀ j : ℕ, 1 ≤ j → (j : ℝ) ≤ c' * ll (S i).q → ∃ κ : ℂ, deriv ((S i).F v)^[ll (S i).q] κ = 0 ∧
        pos (S i).comp (ll (S i).q) v κ ∈ ball (-1 / 2 : ℂ) (1 / 50) ∧
        ‖(S i).comp.b (ll (S i).q) v κ + j‖ ≤ Cκ) :
    ∃ η > 0, η ≤ 1 / 1000 ∧ ∃ C > 0, ∀ κ > 0, ∀ᶠ i in L, ∀ (m : ℕ) (ρ' ρ s₁ : ℝ) (v τ : ℝ → ℂ), 1 ≤ m →
      ((S i).q : ℝ) ^ (3 / 20 : ℝ) ≤ ρ' → ρ' ≤ ρ → ρ ≤ ((S i).q : ℝ) ^ (1 / 4 : ℝ) → s₁ ≤ (S i).q - ρ →
      ContinuousOn v (Icc (-ρ') s₁) →
      (∀ t ∈ Icc (-ρ') s₁, (S i).OnRay (v t) ((m + 1) * (S i).q + t) ∧ Tq (S i).q (v t) (τ t) ∧
        ‖τ t‖ ≤ η * ρ) →
      ∀ t ∈ Icc (-ρ') s₁,
        ‖pos (S i).comp (JJ (S i).q) (v t) ((S i).z (v t) ((S i).n * (m * (S i).q + JJ (S i).q)))‖ < 1 / 50 ∧
        (t ≤ -4 → ‖(S i).comp.A (JJ (S i).q) (v t) ((S i).z (v t) ((S i).n * (m * (S i).q + JJ (S i).q)))
          - τ t - ⌈-t⌉₊‖ ≤ C * ls (S i).q + 2) ∧
        (-4 ≤ t → ‖(S i).comp.A (JJ (S i).q) (v t) ((S i).z (v t) ((S i).n * (m * (S i).q + JJ (S i).q)))
          - τ t‖ ≤ κ * ll (S i).q) ∧
        ‖(S i).comp.A (JJ (S i).q) (v t) ((S i).z (v t) ((S i).n * (m * (S i).q + JJ (S i).q))) - τ t‖
          ≤ 2 * ρ' ∧
        |((S i).comp.A (JJ (S i).q) (v t) ((S i).z (v t) ((S i).n * (m * (S i).q + JJ (S i).q))) - τ t).im|
          ≤ ll (S i).q := by
  obtain ⟨η, hη0, hη1, c₂, hc₂, hc₂1, hkey⟩ := range2_key H hL h194 hcrit
  obtain ⟨C, hC, hfirst⟩ := lemma_20_6_first H hL
  obtain ⟨k₁, J₁, hJ₁, hest⟩ := Passage.exists_est H.pass (δ := 1 / 400) (by norm_num)
  refine ⟨η, hη0, hη1, C, hC, fun κ hκ => ?_⟩
  have hπ := Real.pi_gt_three
  have hcw := Passage.cw_pos
  set κ'' := min κ (c₂ / 4) with hκ''
  have hκ''0 : 0 < κ'' := by positivity
  have hlr : Tendsto (fun i => ((ll (S i).q : ℕ) : ℝ)) L atTop := tendsto_natCast_atTop_atTop.comp hL.l_top
  filter_upwards [hkey κ'' hκ''0, hfirst η hη1, On.basic H hL, (hL.k_top H).eventually_ge_atTop k₁,
    hL.J_top.eventually_ge_atTop J₁, hL.l_small, hL.J_ge,
    hL.rpow_small (show (1 / 10 : ℝ) < 2 / 5 by norm_num) (show (0 : ℝ) < 1 / 2000 by norm_num),
    hL.rpow_small (show (1 / 4 : ℝ) < 2 / 5 by norm_num) (show (0 : ℝ) < 1 / 3200 by norm_num),
    hL.rpow_small (show (2 / 5 : ℝ) < 1 by norm_num) (show (0 : ℝ) < cw / (4 * π) by positivity),
    hL.rpow_small (show (1 / 25 : ℝ) < 1 / 10 by norm_num) (show 0 < c₂ / (16 * (C + 1)) by positivity),
    hlr.eventually_ge_atTop (6 * 16 / c₂), (hL.rpow_top (a := 1 / 10) (by norm_num)).eventually_ge_atTop 2,
    hL.qr.eventually_ge_atTop 1]
    with i a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 a14 m ρ' ρ s₁ v τ hm hρ1 hρ2 hρ3 hs₁ hv hpath t ht
  rw [Real.rpow_one] at a10
  set q := (S i).q with hqdef
  set J := JJ q with hJdef
  set l := ll q with hldef
  have hq4 : (1 : ℝ) ≤ (q : ℝ) ^ (1 / 4 : ℝ) := Real.one_le_rpow a14 (by norm_num)
  have hρ'5 : 5 ≤ ρ' := by have := a6.1; have : (0 : ℝ) ≤ l := Nat.cast_nonneg _; linarith
  have hl2 : ((q : ℝ) ^ (1 / 10 : ℝ)) / 2 ≤ l := by
    have := Nat.lt_floor_add_one ((q : ℝ) ^ (1 / 10 : ℝ))
    rw [hldef, ll]; linarith
  have hlρ : (l : ℝ) ≤ ρ' := by linarith [a6.1]
  have hJ0 : (0 : ℝ) < J := by
    have : (1 : ℝ) ≤ (q : ℝ) ^ (2 / 5 : ℝ) := Real.one_le_rpow a14 (by norm_num)
    linarith
  have hlJ : (l : ℝ) ≤ J / 1000 := by have := ll_le q; linarith
  have hτJ0 : (q : ℝ) ^ (1 / 4 : ℝ) ≤ J / 1600 := by linarith
  -- the bounds `C l_* + 6 ≤ c₂ l/4`
  have hls : C * ls q + 6 ≤ c₂ * l / 4 := by
    have b1 : C * (ls q : ℝ) ≤ c₂ * l / 8 := by
      calc C * (ls q : ℝ) ≤ (C + 1) * (c₂ / (16 * (C + 1)) * (q : ℝ) ^ (1 / 10 : ℝ)) := by
            gcongr
            · linarith
            · exact (ls_le q).trans a11
        _ = c₂ * ((q : ℝ) ^ (1 / 10 : ℝ) / 2) / 8 := by field_simp; ring
        _ ≤ c₂ * l / 8 := by gcongr
    have b2 : 6 ≤ c₂ * l / 8 := by
      have := a12; rw [div_le_iff₀ hc₂] at this; linarith
    linarith
  -- the setting at each depth of the interval
  have hOn : ∀ t ∈ Icc (-ρ') s₁, On (S i) η ρ (v t) (τ t) := by
    intro t ht
    obtain ⟨p1, p2, p3⟩ := hpath t ht
    have hdepth : (q : ℝ) - 4 ≤ (m + 1) * q + t := by
      have : (1 : ℝ) ≤ m := by exact_mod_cast hm
      have b1 : (2 : ℝ) * q ≤ (m + 1) * q := by gcongr; linarith
      have : (q : ℝ) ^ (1 / 4 : ℝ) ≤ q := by
        have := Real.rpow_le_rpow_of_exponent_le a14 (show (1 / 4 : ℝ) ≤ 1 by norm_num)
        rwa [Real.rpow_one] at this
      linarith [ht.1]
    refine ⟨p2, hρ1.trans hρ2, hρ3, p3, ?_⟩
    rw [p1.1]
    exact Real.rpow_le_rpow_of_exponent_le (by norm_num) (by
      have : (0 : ℝ) ≤ (S i).n := Nat.cast_nonneg _
      have := mul_le_mul_of_nonneg_left hdepth this
      linarith)
  have hbas : ∀ t ∈ Icc (-ρ') s₁, ‖v t‖ < r ∧ Est (S i).comp J (v t) (1 / 400) ∧ ‖(J : ℂ) * v t‖ ≤ 2 * cw ∧
      ‖τ t‖ ≤ (q : ℝ) ^ (1 / 4 : ℝ) := by
    intro t ht
    obtain ⟨-, -, b3, -, b5, b6, -⟩ := a3 _ _ _ _ (hη1.trans (by norm_num)) (hOn t ht)
    have hJv : ‖(J : ℂ) * v t‖ ≤ 2 * cw := by
      rw [norm_mul, Complex.norm_natCast]
      have : (J : ℝ) ≤ cw / (4 * π) * q := (J_le q).trans a10
      have : (J : ℝ) * ‖v t‖ ≤ cw / (4 * π) * q * ‖v t‖ := by gcongr
      have : cw / (4 * π) * q * ‖v t‖ ≤ cw := by
        calc cw / (4 * π) * q * ‖v t‖ = cw / (4 * π) * (q * ‖v t‖) := by ring
          _ ≤ cw / (4 * π) * (4 * π) := by gcongr
          _ = cw := by field_simp
      linarith
    exact ⟨b6, (hest i a4 J a5 (v t) hJv).2, hJv, b3⟩
  have hfirst' : ∀ t ∈ Icc (-ρ') s₁, t ≤ -4 → _ := fun t ht h4 =>
    a2 m ρ' ρ t (v t) (τ t) hm hρ1 hρ2 hρ3 (hpath t ht).1 (hpath t ht).2.1 (hpath t ht).2.2 ht.1 h4
  set f₁ := fun t => pos (S i).comp J (v t) ((S i).z (v t) ((S i).n * (m * q + J))) with hf₁
  set f₂ := fun t => (S i).comp.A J (v t) ((S i).z (v t) ((S i).n * (m * q + J))) - τ t with hf₂
  -- the strict conditions give the bounds (Proposition 16.9(b) and Lemma 20.5)
  have hstrict : ∀ t ∈ Icc (-ρ') s₁, -4 ≤ t → ‖f₁ t‖ < 1 / 200 → ‖f₂ t‖ < c₂ * l / 2 →
      ‖f₁ t‖ ≤ 1 / 400 ∧ ‖f₂ t‖ ≤ κ'' * l := fun t ht h4 h1 h2 =>
    a1 m ρ t (v t) (τ t) hm (hρ1.trans hρ2) hρ3 (hpath t ht).1 (hpath t ht).2.1 (hpath t ht).2.2 h4
      (ht.2.trans hs₁) h1 h2
  have hκc : κ'' * l ≤ c₂ * l / 4 := by
    have hκ4 : κ'' ≤ c₂ / 4 := min_le_right _ _
    have hl0 : 0 ≤ (l : ℝ) := Nat.cast_nonneg _
    nlinarith only [hκ4, hl0]
  -- the conclusion at a depth where the strict conditions hold
  have hconc : ∀ t ∈ Icc (-ρ') s₁, -4 ≤ t → ‖f₁ t‖ < 1 / 200 → ‖f₂ t‖ < c₂ * l / 2 →
      ‖f₁ t‖ < 1 / 50 ∧ ‖f₂ t‖ ≤ κ * l ∧ ‖f₂ t‖ ≤ 2 * ρ' ∧ |(f₂ t).im| ≤ l := by
    intro t ht h4 h1 h2
    obtain ⟨c1, c2⟩ := hstrict t ht h4 h1 h2
    have c3 : κ'' * l ≤ κ * l := by
      have hκ1 : κ'' ≤ κ := min_le_left _ _
      have hl0 : 0 ≤ (l : ℝ) := Nat.cast_nonneg _
      nlinarith only [hκ1, hl0]
    have c4 : c₂ * (l : ℝ) / 4 ≤ l := by
      have : 0 ≤ (l : ℝ) := Nat.cast_nonneg _
      nlinarith only [hc₂1]
    refine ⟨by linarith, c2.trans c3, by linarith, (Complex.abs_im_le_norm _).trans (by linarith)⟩
  rcases lt_or_ge t (-4) with h4 | h4
  · obtain ⟨c1, c2, c3, c4⟩ := hfirst' t ht h4.le
    exact ⟨c1, fun _ => c2, fun h => absurd h (not_le.2 h4), c3, c4⟩
  -- the second range: the set `Σ` is closed and open in `[-4, s₁]`
  have hsub : Icc (-4 : ℝ) s₁ ⊆ Icc (-ρ') s₁ := Icc_subset_Icc (by linarith) le_rfl
  obtain ⟨hc1, hc2⟩ := path_cont H i m J (hv.mono hsub) (fun t ht => (hbas t (hsub ht)).1)
    (fun t ht => (hbas t (hsub ht)).2.1)
  set Sg := (Icc (-4 : ℝ) s₁ ∩ f₁ ⁻¹' closedBall 0 (1 / 400)) ∩ f₂ ⁻¹' closedBall 0 (c₂ * l / 4) with hSg
  have hZ1 : IsClosed (Icc (-4 : ℝ) s₁ ∩ f₁ ⁻¹' closedBall 0 (1 / 400)) :=
    hc1.preimage_isClosed_of_isClosed isClosed_Icc isClosed_closedBall
  have hτc : ∀ t ∈ Icc (-4 : ℝ) s₁, ContinuousWithinAt τ (Icc (-4 : ℝ) s₁) t := by
    intro t ht
    have e : ∀ u ∈ Icc (-4 : ℝ) s₁, τ u = 2 * π * I / v u - q := fun u hu => by
      rw [(hpath u (hsub hu)).2.1]; ring
    have hvn : v t ≠ 0 := by
      intro h0
      have := (hpath t (hsub ht)).2.1
      rw [Tq, h0, div_zero] at this
      have h1 : ‖(q : ℂ) + τ t‖ = 0 := by rw [← this, norm_zero]
      have h2 := norm_le_norm_add_norm_sub' (q : ℂ) (-τ t)
      rw [sub_neg_eq_add, h1, norm_neg, Complex.norm_natCast] at h2
      have := (hbas t (hsub ht)).2.2.2
      have : (q : ℝ) ^ (1 / 4 : ℝ) ≤ q / 2 := by
        have h5 := Real.rpow_le_rpow_of_exponent_le a14 (show (2 / 5 : ℝ) ≤ 1 by norm_num)
        rw [Real.rpow_one] at h5
        have := J_le q
        linarith
      linarith
    have hcv : ContinuousWithinAt (fun u => 2 * π * I / v u - q) (Icc (-4 : ℝ) s₁) t :=
      (continuousWithinAt_const.div (hv.mono hsub t ht) hvn).sub continuousWithinAt_const
    exact hcv.congr (fun u hu => e u hu) (e t ht)
  have hf2c : ∀ t ∈ Icc (-4 : ℝ) s₁, ‖f₁ t‖ < 1 / 8 → ContinuousWithinAt f₂ (Icc (-4 : ℝ) s₁) t :=
    fun t ht hm1 => (hc2 t ht hm1).sub (hτc t ht)
  have hc2' : ContinuousOn f₂ (Icc (-4 : ℝ) s₁ ∩ f₁ ⁻¹' closedBall 0 (1 / 400)) := by
    intro t ht
    have hm1 : ‖f₁ t‖ < 1 / 8 := by
      have := ht.2; rw [mem_preimage, mem_closedBall, dist_zero_right] at this; linarith
    exact (hf2c t ht.1 hm1).mono inter_subset_left
  have hSgc : IsClosed (Sg ∩ Icc (-4 : ℝ) s₁) := by
    rw [inter_eq_left.2 (fun t (ht : t ∈ Sg) => ht.1.1)]
    exact hc2'.preimage_isClosed_of_isClosed hZ1 isClosed_closedBall
  -- `-4 ∈ Σ` by the first range
  have hm4 : (-4 : ℝ) ∈ Icc (-ρ') s₁ := ⟨by linarith, h4.trans ht.2⟩
  have h4Sg : (-4 : ℝ) ∈ Sg := by
    obtain ⟨c1, c2, -, -⟩ := hfirst' (-4) hm4 le_rfl
    have hN : (⌈-(-4 : ℝ)⌉₊ : ℝ) ≤ 4 := by
      have : ⌈-(-4 : ℝ)⌉₊ ≤ 4 := Nat.ceil_le.2 (by norm_num)
      exact_mod_cast this
    have hf2 : ‖f₂ (-4)‖ ≤ c₂ * l / 4 := by
      have e : f₂ (-4) = (f₂ (-4) - ⌈-(-4 : ℝ)⌉₊) + ⌈-(-4 : ℝ)⌉₊ := by ring
      rw [e]
      refine (norm_add_le _ _).trans ?_
      rw [Complex.norm_natCast]
      have : ‖f₂ (-4) - ⌈-(-4 : ℝ)⌉₊‖ ≤ C * ls q + 2 := c2
      exact (add_le_add this hN).trans (by linarith)
    refine ⟨⟨⟨le_rfl, h4.trans ht.2⟩, ?_⟩, by rw [mem_preimage, mem_closedBall, dist_zero_right]; exact hf2⟩
    rw [mem_preimage, mem_closedBall, dist_zero_right]
    obtain ⟨-, E, hJv, hτ4⟩ := hbas (-4) hm4
    have hA : ‖(S i).comp.A J (v (-4)) ((S i).z (v (-4)) ((S i).n * (m * q + J)))‖ ≤ J / 1600 + J / 1600 := by
      have := norm_le_norm_add_norm_sub' ((S i).comp.A J (v (-4)) ((S i).z (v (-4)) ((S i).n * (m * q + J))))
        (τ (-4))
      have h5 : c₂ * (l : ℝ) / 4 ≤ J / 1600 := by
        have : 0 ≤ (l : ℝ) := Nat.cast_nonneg _
        nlinarith only [hc₂1, hlJ]
      have : ‖f₂ (-4)‖ = ‖(S i).comp.A J (v (-4)) ((S i).z (v (-4)) ((S i).n * (m * q + J))) - τ (-4)‖ := rfl
      linarith
    have := pos_of_A E hJ0 hJv (by rw [mem_ball, dist_zero_right]; exact c1) hA
    refine this.trans ?_
    rw [div_le_iff₀ (by positivity)]
    nlinarith only [hπ]
  -- openness to the right
  have hgt : ∀ x ∈ Sg ∩ Ico (-4 : ℝ) s₁, Sg ∈ 𝓝[>] x := by
    intro x ⟨hxSg, hx⟩
    have hxI : x ∈ Icc (-4 : ℝ) s₁ := Ico_subset_Icc_self hx
    have b1 : ‖f₁ x‖ ≤ 1 / 400 := by
      have := hxSg.1.2; rwa [mem_preimage, mem_closedBall, dist_zero_right] at this
    have b2 : ‖f₂ x‖ ≤ c₂ * l / 4 := by
      have := hxSg.2; rwa [mem_preimage, mem_closedBall, dist_zero_right] at this
    have hl0 : 0 < c₂ * (l : ℝ) := by
      have : (0 : ℝ) < l := by linarith
      positivity
    have e1 : ∀ᶠ u in 𝓝[Icc (-4 : ℝ) s₁] x, ‖f₁ u‖ < 1 / 200 :=
      (hc1 x hxI).norm.eventually (gt_mem_nhds (by linarith))
    have e2 : ∀ᶠ u in 𝓝[Icc (-4 : ℝ) s₁] x, ‖f₂ u‖ < c₂ * l / 2 :=
      (hf2c x hxI (by linarith)).norm.eventually (gt_mem_nhds (by linarith))
    have e3 : ∀ᶠ u in 𝓝[Icc (-4 : ℝ) s₁] x, u ∈ Sg := by
      filter_upwards [e1, e2, self_mem_nhdsWithin] with u u1 u2 u3
      obtain ⟨c1, c2⟩ := hstrict u (hsub u3) u3.1 u1 u2
      exact ⟨⟨u3, by rw [mem_preimage, mem_closedBall, dist_zero_right]; exact c1⟩,
        by rw [mem_preimage, mem_closedBall, dist_zero_right]; exact c2.trans hκc⟩
    have e4 : Sg ∈ 𝓝[Ioo x s₁] x := nhdsWithin_mono _ (Ioo_subset_Icc_self.trans
      (Icc_subset_Icc hx.1 le_rfl)) e3
    rwa [nhdsWithin_Ioo_eq_nhdsGT hx.2] at e4
  have hall := hSgc.Icc_subset_of_forall_mem_nhdsWithin h4Sg hgt
  have htSg := hall ⟨h4, ht.2⟩
  have b1 : ‖f₁ t‖ ≤ 1 / 400 := by
    have := htSg.1.2; rwa [mem_preimage, mem_closedBall, dist_zero_right] at this
  have b2 : ‖f₂ t‖ ≤ c₂ * l / 4 := by
    have := htSg.2; rwa [mem_preimage, mem_closedBall, dist_zero_right] at this
  have hl0 : 0 < c₂ * (l : ℝ) := by
    have : (0 : ℝ) < l := by linarith
    positivity
  obtain ⟨c1, c2, c3, c4⟩ := hconc t ht h4 (by linarith) (by linarith)
  exact ⟨c1, fun h => (hfirst' t ht h).2.1, fun _ => c2, c3, c4⟩

end

end MLC.SibP
