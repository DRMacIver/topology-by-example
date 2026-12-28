/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.SiblingPassage.Parameters

@[expose] public section

/-! # SiblingPassage, Passages

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

/-! ### part G -/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.SibP
open MLC.Passage (Comp PassageHyp Est ell g kap hq cover X tpi_ne C0 cw)
open MLC.Chains (UU ll JJ)

lemma Rec.w_cont {R : Rec} {v : ℂ} (T : Bot (R.c v) (R.Bo v) (R.G v)) :
    ContinuousOn (R.w v) {s | R.G v 0 < (2 : ℝ) ^ (-(R.n * s))} := by
  refine T.diff.continuousOn.comp (((dp_cont _).comp (continuous_const.mul continuous_id)).continuousOn) fun s hs => ?_
  simpa [dp_re] using hs

/-- depths below `n(q-4)` are defined -/
lemma On.dom {R : Rec} {η ρ : ℝ} {v τ : ℂ} (h : On R η ρ v τ) (hn : 1 ≤ R.n) {s : ℝ} (hs : s < (R.q : ℝ) - 4) :
    R.G v 0 < (2 : ℝ) ^ (-(R.n * s)) := by
  refine h.G.trans_lt (Real.rpow_lt_rpow_of_exponent_lt (by norm_num) ?_)
  have : (0 : ℝ) < R.n := by exact_mod_cast hn
  nlinarith

section
variable {ι : Type*} {S : ι → Rec} {r : ℝ} {L : Filter ι}

/-- what holds at every large record for every parameter of the setting -/
lemma On.basic (H : Fam S r) (hL : Lg S L) : ∀ᶠ i in L, ∀ (η ρ : ℝ) (v τ : ℂ), η ≤ 1 → On (S i) η ρ v τ →
    0 < ρ ∧ ‖τ‖ ≤ ρ ∧ ‖τ‖ ≤ ((S i).q : ℝ) ^ (1 / 4 : ℝ) ∧ v ≠ 0 ∧ ((S i).q : ℝ) * ‖v‖ ≤ 4 * π ∧ ‖v‖ < r ∧
      Bot ((S i).c v) ((S i).Bo v) ((S i).G v) := by
  filter_upwards [hL.rpow_small (show (1 / 4 : ℝ) < 1 by norm_num) (show (0 : ℝ) < 1 / 2 by norm_num),
    hL.q_top.eventually_gt_atTop 0, hL.qr.eventually_gt_atTop (4 * π / r)] with i a1 a2 a3 η ρ v τ hη h
  rw [Real.rpow_one] at a1
  have a4 : (0 : ℝ) < (S i).q := by exact_mod_cast a2
  have hρ : 0 < ρ := (Real.rpow_pos_of_pos a4 _).trans_le h.lo
  have h1 : ‖τ‖ ≤ ρ := h.tau.trans (by nlinarith)
  obtain ⟨b1, -, b3, -⟩ := h.T.bound (by linarith [h.hi]) a2
  have hv : ‖v‖ < r := by
    have := H.pass.r_pos
    rw [div_lt_iff₀ this] at a3
    by_contra h2; push Not at h2; nlinarith
  exact ⟨hρ, h1, h1.trans h.hi, b1, b3, hv, H.bot i v hv⟩

set_option maxHeartbeats 1000000 in
/-- **Lemma 20.3** of [Jas26b]: `A_y(w(q-y+r)) = τ + O(l_*)` for all integers `ρ/2 ≤ y ≤ εq` and all `r ∈ [0,1]`,
(20.3). The constants `ε` and `C` depend on the family `S` only, not on the filter `L` ("`p → ∞`"), `η` or `ρ`. The
statement also records that the point is defined and lies within `1/600` of `u_y` in the chart at `y`, where `A_y` is
injective. -/
theorem lemma_20_3 (H : Fam S r) : ∃ ε C : ℝ, 0 < ε ∧ ε ≤ 1 / 1000 ∧ 0 < C ∧ ∀ L : Filter ι, Lg S L →
    ∀ η : ℝ, η ≤ 1 / 1000 → ∀ᶠ i in L, ∀ (ρ : ℝ) (v τ : ℂ), On (S i) η ρ v τ →
      ∀ y : ℕ, ρ / 2 ≤ y → (y : ℝ) ≤ ε * (S i).q →
        (Est (S i).comp y v (1 / 400) ∧ ‖(y : ℂ) * v‖ ≤ cw) ∧ ∀ r ∈ Icc (0 : ℝ) 1,
          (S i).G v 0 < (2 : ℝ) ^ (-((S i).n * ((S i).q - y + r))) ∧
          ‖pos (S i).comp y v ((S i).w v ((S i).q - y + r))‖ ≤ 1 / 600 ∧
          ‖(S i).comp.A y v ((S i).w v ((S i).q - y + r)) - τ‖ ≤ C * ls (S i).q := by
  obtain ⟨C6, hC6, h6⟩ := Passage.lemma_16_6
  obtain ⟨c₂, Cp, l₀, k₀, hc0, hc1, hCp, h169⟩ := Passage.prop_16_9 H.pass
  obtain ⟨ε₁, hε₁, hout⟩ := outer H (κ := 1 / 400) (by norm_num)
  obtain ⟨k₁, J₁, hJ₁, hest⟩ := Passage.exists_est H.pass (δ := 1 / 400) (by norm_num)
  have hC0 := Passage.C0_pos
  have hcw := Passage.cw_pos
  set Ks := 128 * C6 * C0 ^ 2 with hKs
  have hKs0 : 0 < Ks := by positivity
  set ε := min ε₁ (min c₂ (min (1 / 1000) (cw / 20))) with hε
  have hε0 : 0 < ε := by positivity
  have e1 : ε ≤ ε₁ := min_le_left _ _
  have e2 : ε ≤ c₂ := (min_le_right _ _).trans (min_le_left _ _)
  have e3 : ε ≤ 1 / 1000 := (min_le_right _ _).trans ((min_le_right _ _).trans (min_le_left _ _))
  have e4 : ε ≤ cw / 20 := (min_le_right _ _).trans ((min_le_right _ _).trans (min_le_right _ _))
  refine ⟨ε, 1 + 2 * Ks + Cp, hε0, e3, by positivity, fun L hL η hη => ?_⟩
  have hNt : Tendsto (fun i => ⌊ε * (S i).q⌋₊) L atTop := tendsto_nat_floor_atTop.comp (hL.qr.const_mul_atTop hε0)
  have hNr : Tendsto (fun i => ((⌊ε * (S i).q⌋₊ : ℕ) : ℝ)) L atTop := tendsto_natCast_atTop_atTop.comp hNt
  have hlsr : Tendsto (fun i => ((ls (S i).q : ℕ) : ℝ)) L atTop := tendsto_natCast_atTop_atTop.comp hL.ls_top
  have hlo := hL.rpow_top (a := 3 / 20) (by norm_num)
  have hNq : ∀ᶠ i in L, ((S i).q : ℝ) ^ (1 / 4 : ℝ) ≤ c₂ / 2 * (⌊ε * (S i).q⌋₊ : ℕ) := by
    filter_upwards [hL.rpow_small (show (1 / 4 : ℝ) < 1 by norm_num) (show 0 < c₂ / 2 * (ε / 2) by positivity),
      (hL.qr.const_mul_atTop hε0).eventually_ge_atTop 2] with i a1 a2
    rw [Real.rpow_one] at a1
    have := Nat.lt_floor_add_one (ε * (S i).q)
    have h2 : ε / 2 * (S i).q ≤ (⌊ε * (S i).q⌋₊ : ℕ) := by linarith
    calc _ ≤ _ := a1
      _ = c₂ / 2 * (ε / 2 * (S i).q) := by ring
      _ ≤ _ := by gcongr
  filter_upwards [On.basic H hL, hout L hL, enter H hL hε0 (by linarith) (κ := c₂ / 20) (by positivity),
    (hL.k_top H).eventually_ge_atTop (max k₀ k₁), hNt.eventually_ge_atTop (max l₀ (max J₁ 2)),
    hL.ls_top.eventually_ge_atTop (max J₁ 2), hlsr.eventually_ge_atTop (2000 * C0),
    hlo.eventually_ge_atTop (2 * max (max (J₁ : ℝ) 6) (max (2000 * C0) (2000 * (2 * Ks + Cp)))),
    hL.rpow_small (show (1 / 25 : ℝ) < 3 / 20 by norm_num) (show (0 : ℝ) < 1 / 1000 by norm_num), hNq,
    hL.qr.eventually_gt_atTop 0]
    with i b1 b2 b3 b4 b5 b6 b7 b8 b9 b10 b11 ρ v τ hOn y hy1 hy2
  obtain ⟨d1, d2, d3, d4, d5, d6, d7⟩ := b1 η ρ v τ (by linarith) hOn
  simp only [max_le_iff] at b4 b5 b6
  have hn := H.hn i
  set c := (S i).comp with hc
  set q := (S i).q with hq
  set N := ⌊ε * (q : ℝ)⌋₊ with hN
  set a := ⌈ρ / 2⌉₊ with ha
  have hNε : (N : ℝ) ≤ ε * q := Nat.floor_le (by positivity)
  have haρ : ρ / 2 ≤ a := Nat.le_ceil _
  have hM : max (max (J₁ : ℝ) 6) (max (2000 * C0) (2000 * (2 * Ks + Cp))) ≤ a := by linarith [hOn.lo]
  simp only [max_le_iff] at hM
  obtain ⟨⟨m1, m2⟩, m3, m4⟩ := hM
  have m1' : J₁ ≤ a := by exact_mod_cast m1
  have m2' : 6 ≤ a := by exact_mod_cast m2
  have hay : a ≤ y := Nat.ceil_le.2 hy1
  have hyN : y ≤ N := Nat.le_floor hy2
  have hjv : ∀ j : ℕ, j ≤ N → ‖(j : ℂ) * v‖ ≤ cw := by
    intro j hj
    have h1 : (j : ℝ) ≤ ε * q := (by exact_mod_cast hj : (j : ℝ) ≤ N).trans hNε
    rw [norm_mul, Complex.norm_natCast]
    have h2 := norm_nonneg v
    calc (j : ℝ) * ‖v‖ ≤ ε * q * ‖v‖ := by gcongr
      _ = ε * (q * ‖v‖) := by ring
      _ ≤ cw / 20 * (4 * π) := mul_le_mul e4 d5 (by positivity) (by positivity)
      _ ≤ cw := by nlinarith only [hcw, Real.pi_lt_d2]
  have hjv2 : ∀ j : ℕ, j ≤ N → ‖(j : ℂ) * v‖ ≤ 2 * cw := fun j hj => (hjv j hj).trans (by linarith)
  have hE : ∀ j : ℕ, J₁ ≤ j → j ≤ N → Est c j v (1 / 400) := fun j h1 h2 => (hest i b4.2 j h1 v (hjv2 j h2)).2
  refine ⟨⟨hE y (by omega) hyN, hjv y hyN⟩, ?_⟩
  have hq0 : (0 : ℝ) < q := b11
  have hN2 : 2 * N ≤ q := by
    have : 2 * (N : ℝ) ≤ q := by nlinarith only [e3, hNε]
    exact_mod_cast this
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hdom : ∀ j, a ≤ j → ∀ t ∈ Icc (0 : ℝ) 1, (S i).G v 0 < (2 : ℝ) ^ (-((S i).n * ((q : ℝ) - j + t))) := by
    intro j hj t ht
    refine hOn.dom hn ?_
    have : (a : ℝ) ≤ j := by exact_mod_cast hj
    linarith [ht.2]
  -- the entering side at `N`
  have hent : ∀ t ∈ Icc (0 : ℝ) 1, pos c N v ((S i).w v (q - N + t)) ∈ ball (0 : ℂ) (1 / 200) ∧
      ‖c.A N v ((S i).w v (q - N + t)) - τ‖ ≤ ls q + Ks + Cp := by
    intro t ht
    obtain ⟨g1, g2⟩ := b3 (v, τ, t) ⟨hOn.T, d3, ht⟩
    have EN := hE N b5.2.1 le_rfl
    set P := (S i).w v (q - N + t) with hP
    have g3 : pos c N v P ∈ ball (0 : ℂ) (1 / 200) := by
      rw [mem_ball_zero_iff]; exact g2.trans (by linarith)
    refine ⟨g3, ?_⟩
    have g4 : pos c N v P ∈ ball (0 : ℂ) (1 / 50) := ball_subset_ball (by norm_num) g3
    set β := c.A N v P with hβ
    have g5 : ‖β‖ ≤ c₂ * N / 2 := by
      have := (EN.Ax_lips hNpos (hjv2 N le_rfl) g4 (y := 0) (mem_ball_self (by norm_num))).2
      rw [Passage.Est.Ax_zero, sub_zero, sub_zero, Comp.Ax, ch_pos EN.he] at this
      refine this.trans ?_
      have h1 : 3 * π * N * ‖pos c N v P‖ ≤ 3 * π * N * (c₂ / 20) := by gcongr
      have h2 : 0 < N * c₂ := by positivity
      nlinarith only [h1, h2, Real.pi_lt_d2]
    have g6 : ‖τ‖ ≤ c₂ * N / 2 := by linarith
    obtain ⟨x, ⟨⟨x1, x2⟩, -, x3⟩, -⟩ := (h169 i b4.1 q N N b5.1 le_rfl (hNε.trans (by gcongr)) v τ hOn.T
      (by nlinarith only [hε0, e2, g6])).1 β (by nlinarith only [hε0, e2, g5]) ((norm_sub_le _ _).trans (by linarith))
    have x4 : c.ch N v x = P := by
      have : x = pos c N v P := EN.Ax_inj hNpos (hjv2 N le_rfl) (ball_subset_ball (by norm_num) x1) g4 (by
        rw [Comp.Ax, Comp.Ax, ch_pos EN.he]; exact x2)
      rw [this, ch_pos EN.he]
    have x5 : ((S i).F v)^[q - N - N] P = (S i).w v (N + t) := by
      rw [hP, Rec.F_iter_w d7 hn g1]; congr 1
      rw [Nat.cast_sub (by omega), Nat.cast_sub (by omega)]; ring
    change ‖c.b N v (((S i).F v)^[q - N - N] (c.ch N v x)) - (τ - β)‖ ≤ Cp / N at x3
    rw [x4, x5] at x3
    -- the outgoing side
    have hoj : ∀ j, ls q ≤ j → j ≤ N → (S i).G v 0 < (2 : ℝ) ^ (-((S i).n * (j + t))) ∧
        ‖pos c j v ((S i).w v (j + t)) - (-1 / 2)‖ ≤ 1 / 400 := fun j h1 h2 =>
      b2 (v, τ, j, t) ⟨hOn.T, d3, h1, ((by exact_mod_cast h2 : (j : ℝ) ≤ N).trans hNε).trans (by gcongr), ht⟩
    have hlsN : ls q ≤ N := by
      have h1 := ls_le q
      have h2 : (3 : ℝ) / 20 < 1 / 4 := by norm_num
      have h3 : (q : ℝ) ^ (1 / 25 : ℝ) ≤ (q : ℝ) ^ (1 / 4 : ℝ) := by
        refine Real.rpow_le_rpow_of_exponent_le ?_ (by norm_num)
        exact_mod_cast (by have := H.q2 i; omega : 1 ≤ q)
      have h4 : (ls q : ℝ) ≤ N := by nlinarith only [hc1, b10, h1, h3]
      exact_mod_cast h4
    have hfo := follow_out h6 hC6 (a := ls q) (N := N) b6.2 b7 (fun j h1 h2 => hE j (b6.1.trans h1) h2)
      (W := fun j => (S i).w v (j + t)) (fun j h1 h2 => by
        rw [mem_ball_iff_norm]; exact (hoj j h1 h2).2.trans_lt (by norm_num))
      (fun j h1 h2 => by
        have := Rec.F_w d7 hn (hoj (j + 1) (by omega) (by omega)).1
        rw [show ((j + 1 : ℕ) : ℝ) + t - 1 = j + t by push_cast; ring] at this
        exact this) N hlsN le_rfl
    have hls2 : (2 : ℝ) ≤ ls q := by exact_mod_cast b6.2
    have hNls : (ls q : ℝ) ≤ N := by exact_mod_cast hlsN
    have hfo' : ‖c.b N v ((S i).w v (N + t)) - c.b (ls q) v ((S i).w v (ls q + t))‖ ≤ Ks := by
      refine hfo.trans ?_
      have h1 : 1 / ((ls q : ℝ) - 1) ≤ 1 := by rw [div_le_one (by linarith)]; linarith
      have h2 : 0 < 1 / ((N : ℝ) - 1) := by
        have : (0 : ℝ) < (N : ℝ) - 1 := by linarith
        positivity
      rw [← hKs]; nlinarith only [hKs0, h1, h2]
    have hb0 : ‖c.b (ls q) v ((S i).w v (ls q + t))‖ ≤ ls q := by
      have El := hE (ls q) b6.1 hlsN
      have h1 := (hoj (ls q) le_rfl hlsN).2
      have h2 := El.bx_half (by linarith) (hjv2 _ hlsN)
      have h3 := (El.bx_lips (by linarith) (hjv2 _ hlsN) (x := pos c (ls q) v ((S i).w v (ls q + t))) (y := -1 / 2)
        (by rw [mem_ball_iff_norm]; exact h1.trans_lt (by norm_num)) (mem_ball_self (by norm_num))).2
      rw [Comp.bx, ch_pos El.he] at h3
      have h4 := norm_le_norm_add_norm_sub' (c.b (ls q) v ((S i).w v (ls q + t))) (c.bx (ls q) v (-1 / 2))
      have h5 : 3 * π * (ls q) * ‖pos c (ls q) v ((S i).w v (ls q + t)) - -1 / 2‖ ≤ 3 * π * (ls q) * (1 / 400) := by
        gcongr
      nlinarith only [h2, h3, h4, h5, Real.pi_lt_d2]
    have hCN : Cp / N ≤ Cp := div_le_self hCp.le (by linarith)
    have e5 : β - τ = (c.b N v ((S i).w v (N + t)) - (τ - β))
        - (c.b N v ((S i).w v (N + t)) - c.b (ls q) v ((S i).w v (ls q + t))) - c.b (ls q) v ((S i).w v (ls q + t)) := by
      ring
    rw [e5]
    have h1 := norm_sub_le ((c.b N v ((S i).w v (N + t)) - (τ - β))
        - (c.b N v ((S i).w v (N + t)) - c.b (ls q) v ((S i).w v (ls q + t)))) (c.b (ls q) v ((S i).w v (ls q + t)))
    have h2 := norm_sub_le (c.b N v ((S i).w v (N + t)) - (τ - β))
        (c.b N v ((S i).w v (N + t)) - c.b (ls q) v ((S i).w v (ls q + t)))
    linarith
  -- the descent
  have hls1 : (2 : ℝ) ≤ ls q := by exact_mod_cast b6.2
  have hdes := follow_in h6 hC6 (a := a) (N := N) (by omega) m3 (fun j h1 h2 => hE j (m1'.trans h1) h2)
    (fun j _ h2 => hjv2 j h2) (W := fun j t => (S i).w v (q - j + t)) (fun j h1 _ => by
      refine (Rec.w_cont d7).comp (by fun_prop) fun t ht => hdom j h1 t ht)
    (fun j _ _ => by congr 1; push_cast; ring) (fun j h1 h2 t ht => by
      have := Rec.F_w d7 hn (hdom j h1 t ht)
      rw [show (q : ℝ) - j + t - 1 = q - (j + 1 : ℕ) + t by push_cast; ring] at this
      exact this) (τ := τ) (K := ls q + Ks + Cp) (hay.trans hyN) hent (by
      have h1 := hOn.tau
      have h2 := ls_le q
      have h3 := hOn.lo
      have h4 : η * ρ ≤ 1 / 1000 * ρ := by gcongr
      rw [← hKs]
      linarith) (N - y) (by omega)
  rw [show N - (N - y) = y by omega] at hdes
  intro t ht
  obtain ⟨g1, g2⟩ := hdes t ht
  refine ⟨hdom y hay t ht, g1, g2.trans ?_⟩
  have hy6 : (6 : ℝ) ≤ y := by exact_mod_cast m2'.trans hay
  have h1 : 1 / ((y : ℝ) - 1) ≤ 1 := by rw [div_le_one (by linarith)]; linarith
  have h2 : 0 < 1 / ((N : ℝ) - 1) := by
    have : (y : ℝ) ≤ N := by exact_mod_cast hyN
    have : (0 : ℝ) < (N : ℝ) - 1 := by linarith
    positivity
  have h3 : Ks * (1 / ((y : ℝ) - 1) - 1 / ((N : ℝ) - 1)) ≤ Ks := by nlinarith only [hKs0, h1, h2]
  have h4 : 2 * Ks + Cp ≤ (2 * Ks + Cp) * ls q := by nlinarith only [hCp, hKs0, hls1]
  rw [← hKs]; linarith

end

end MLC.SibP
