/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.SiblingPassage.HalfCharts

@[expose] public section

/-! # SiblingPassage, First Range

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

/-! ### part M9 -/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.SibP
open MLC.Passage (Comp PassageHyp Est ell g kap hq cover X tpi_ne C0 cw)
open MLC.Chains (UU ll JJ)

lemma two_rpow_neg_le {n : ℕ} {q : ℝ} (hq : 1 ≤ q) (hn : q ^ 2 ≤ n) : (2 : ℝ) ^ (-(n : ℝ)) ≤ 1 / q ^ 2 := by
  rw [Real.rpow_neg two_pos.le, Real.rpow_natCast, ← one_div]
  have h1 : (n : ℝ) < 2 ^ n := by exact_mod_cast Nat.lt_two_pow_self
  have h2 : 0 < q ^ 2 := by positivity
  rw [div_le_div_iff₀ (by positivity) h2]; linarith

lemma kappa_bound {q J R π' : ℝ} (hR : 0 < R) (hJ : 1 ≤ J) (hJq : J ≤ q) (hπ : 3 < π')
    (hq : 1000 * (128 * (1 + R) * 3 * π') ≤ q) :
    128 * (1 / 80 + R) / q ^ 2 * (3 * π' * J) ≤ 1 ∧ 128 * (1 / 80 + R) / q ^ 2 ≤ 1 / 1000 := by
  set K := 128 * (1 + R) * 3 * π' with hK
  have hK0 : 0 < K := by positivity
  have hq0 : 0 < q := by nlinarith
  have hq1 : 1 ≤ q := by nlinarith
  have e1 : 128 * (1 / 80 + R) ≤ 128 * (1 + R) := by linarith
  have e2 : 128 * (1 / 80 + R) * (3 * π' * J) ≤ K * q := by
    rw [hK]
    have : 0 ≤ 128 * (1 / 80 + R) := by positivity
    calc 128 * (1 / 80 + R) * (3 * π' * J) ≤ 128 * (1 + R) * (3 * π' * q) := by gcongr
      _ = _ := by ring
  have e3 : K * q ≤ q ^ 2 / 1000 := by nlinarith
  constructor
  · rw [div_mul_eq_mul_div, div_le_one (by positivity)]; nlinarith
  · rw [div_le_iff₀ (by positivity)]
    have : 128 * (1 + R) ≤ K := by rw [hK]; nlinarith only [hR, hπ]
    nlinarith

section
variable {ι : Type*} {S : ι → Rec} {r : ℝ} {L : Filter ι}

set_option maxHeartbeats 1000000 in
/-- **[Jas26b, Lemma 20.6], the first range** `-ρ' ≤ s ≤ -4`: "`β_m - τ = ⌈-s⌉ + O(l_* + 1)`; in particular
`|β_m - τ| ≤ C₇ ρ'` and `|Im(β_m - τ)| ≤ l`". Here `β_m = A_J(z_{(mq+J)n})`, the parameter is on the ray at the depth
`nd`, `d = (m+1)q + s`, with `T = q + τ`, `|τ| ≤ ηρ`; the statement is at one parameter, as in the paper's proof of
this range. The constant in `O(l_* + 1)` is `C` (from Lemma 20.3), and `C₇ = 2` here. -/
theorem lemma_20_6_first (H : Fam S r) (hL : Lg S L) : ∃ C : ℝ, 0 < C ∧ ∀ η : ℝ, η ≤ 1 / 1000 → ∀ᶠ i in L,
    ∀ (m : ℕ) (ρ' ρ s : ℝ) (v τ : ℂ), 1 ≤ m → ((S i).q : ℝ) ^ (3 / 20 : ℝ) ≤ ρ' → ρ' ≤ ρ →
      ρ ≤ ((S i).q : ℝ) ^ (1 / 4 : ℝ) → (S i).OnRay v ((m + 1) * (S i).q + s) → Tq (S i).q v τ → ‖τ‖ ≤ η * ρ →
      -ρ' ≤ s → s ≤ -4 →
      ‖pos (S i).comp (JJ (S i).q) v ((S i).z v ((S i).n * (m * (S i).q + JJ (S i).q)))‖ < 1 / 50 ∧
      ‖(S i).comp.A (JJ (S i).q) v ((S i).z v ((S i).n * (m * (S i).q + JJ (S i).q))) - τ - ⌈-s⌉₊‖
        ≤ C * ls (S i).q + 2 ∧
      ‖(S i).comp.A (JJ (S i).q) v ((S i).z v ((S i).n * (m * (S i).q + JJ (S i).q))) - τ‖ ≤ 2 * ρ' ∧
      |((S i).comp.A (JJ (S i).q) v ((S i).z v ((S i).n * (m * (S i).q + JJ (S i).q))) - τ).im|
        ≤ ll (S i).q := by
  obtain ⟨ε, C, h0, h1, hC, h203⟩ := lemma_20_3 H
  obtain ⟨C6, hC6, h6⟩ := Passage.lemma_16_6
  have h6' : StepInt C6 := h6
  have hC0 := Passage.C0_pos
  have hcw := Passage.cw_pos
  have hπ := Real.pi_gt_three
  set R₀ : ℝ := ‖posU (1 / 2) 0‖ + 1 with hR₀
  have hR₀0 : 0 < R₀ := by positivity
  refine ⟨C, hC, fun η hη => ?_⟩
  have hJr : Tendsto (fun i => ((JJ (S i).q : ℕ) : ℝ)) L atTop := tendsto_natCast_atTop_atTop.comp hL.J_top
  filter_upwards [h203 L hL (1 / 1000) le_rfl, On.basic H hL, chart_J H hL, chart_half H hL, hL.J_ge,
    hL.rpow_small (show (1 / 4 : ℝ) < 2 / 5 by norm_num) (show (0 : ℝ) < 1 / 4 by norm_num),
    (hL.rpow_top (a := 2 / 5) (by norm_num)).eventually_ge_atTop 4,
    hL.rpow_small (show (2 / 5 : ℝ) < 1 by norm_num) (show 0 < ε / 3 by positivity),
    hL.rpow_small (show (1 / 4 : ℝ) < 1 by norm_num) (show 0 < ε / 3 by positivity),
    hL.qr.eventually_ge_atTop (3 / ε), hL.qr.eventually_ge_atTop (1000 * (128 * (1 + R₀) * 3 * π)),
    hJr.eventually_ge_atTop (64 * C0 + 64 * C6 * C0 ^ 2 + 2),
    hL.rpow_small (show (1 / 25 : ℝ) < 3 / 20 by norm_num) (show 0 < 1 / (2 * (C + 1)) by positivity),
    (hL.rpow_top (a := 3 / 20) (by norm_num)).eventually_ge_atTop (2 * 5),
    hL.rpow_small (show (1 / 25 : ℝ) < 1 / 10 by norm_num) (show 0 < 1 / (4 * (C + 1)) by positivity),
    (hL.rpow_top (a := 1 / 10) (by norm_num)).eventually_ge_atTop 8]
    with i a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 a14 a15 a16
    m ρ' ρ s v τ hm hρ'1 hρ'2 hρ hR hT hτ hs1 hs2
  rw [Real.rpow_one] at a8 a9
  set q := (S i).q with hqdef
  set n := (S i).n with hndef
  set J := JJ q with hJdef
  have hq1 : (1 : ℝ) ≤ q := by
    have : (4 : ℝ) ≤ (q : ℝ) ^ (2 / 5 : ℝ) := a7
    by_contra h; push Not at h
    have : (q : ℝ) ^ (2 / 5 : ℝ) ≤ 1 := Real.rpow_le_one (by positivity) h.le (by norm_num)
    linarith
  have hq4 : (1 : ℝ) ≤ (q : ℝ) ^ (1 / 4 : ℝ) := Real.one_le_rpow hq1 (by norm_num)
  have hJ1 : (q : ℝ) ^ (1 / 4 : ℝ) + 1 ≤ J := by linarith
  have hJq : (J : ℝ) + (q : ℝ) ^ (1 / 4 : ℝ) + 1 ≤ ε * q := by
    have := J_le q
    have : (1 : ℝ) ≤ ε / 3 * q := by have := (div_le_iff₀ h0).1 a10; linarith
    linarith
  have hJ0 : (0 : ℝ) < J := by linarith
  have hJn : 1 ≤ J := by exact_mod_cast (show (1 : ℝ) ≤ J by linarith)
  have hε1 : ε * q ≤ q := mul_le_of_le_one_left (by positivity) (by linarith)
  have hJqn : J + 1 ≤ q := by
    have : (J : ℝ) + 1 ≤ q := by linarith
    exact_mod_cast this
  have hq2 := H.q2 i
  have hn1 := H.hn i
  have hnq : (q : ℝ) ^ 2 ≤ n := by
    have : q ^ 2 ≤ n := le_trans (H.kq i) (H.kn i)
    exact_mod_cast this
  have hn2 : 2 ≤ n :=
    calc 2 ≤ 2 ^ 2 := by norm_num
      _ ≤ q ^ 2 := Nat.pow_le_pow_left hq2 2
      _ ≤ n := le_trans (H.kq i) (H.kn i)
  -- the setting
  have hρ0 : 0 < ρ' := lt_of_lt_of_le (Real.rpow_pos_of_pos (by linarith) _) hρ'1
  have hdepth : (q : ℝ) - 4 ≤ (m + 1) * q + s := by
    have : (1 : ℝ) ≤ m := by exact_mod_cast hm
    have b1 : (2 : ℝ) * q ≤ (m + 1) * q := by gcongr; linarith
    have b2 : (J : ℝ) ≤ q := Nat.cast_le.2 (by omega)
    linarith
  have hG : (S i).G v 0 ≤ (2 : ℝ) ^ (-((n : ℝ) * ((q : ℝ) - 4))) := by
    rw [hR.1]
    exact Real.rpow_le_rpow_of_exponent_le (by norm_num) (by
      have : (0 : ℝ) ≤ n := Nat.cast_nonneg _
      have := mul_le_mul_of_nonneg_left hdepth this
      linarith)
  have hOn : On (S i) (1 / 1000) ρ v τ := ⟨hT, hρ'1.trans hρ'2, hρ, hτ.trans (by
    have : 0 ≤ ρ := hρ0.le.trans hρ'2
    exact mul_le_mul_of_nonneg_right hη this), hG⟩
  obtain ⟨-, -, -, hv0, hqv, -, T⟩ := a2 _ _ _ _ (by norm_num) hOn
  -- the depth `y`
  set N := ⌈-s⌉₊ with hN
  have hN1 : -s ≤ N := Nat.le_ceil _
  have hN2 : (N : ℝ) < -s + 1 := Nat.ceil_lt_add_one (by linarith)
  set y := J + N with hy
  have hyr : (y : ℝ) = J + N := by push_cast [hy]; ring
  set t : ℝ := q - J + s with ht
  have hyt : (q : ℝ) - y + (s + N) = t := by rw [hyr, ht]; ring
  have hy1 : ρ / 2 ≤ y := by rw [hyr]; have : (0 : ℝ) ≤ N := Nat.cast_nonneg _; linarith
  have hy2 : (y : ℝ) ≤ ε * q := by rw [hyr]; linarith
  have hyJ : (y : ℝ) ≤ J + ρ + 1 := by rw [hyr]; linarith
  obtain ⟨⟨Ey, hyv⟩, hW⟩ := a1 ρ v τ hOn y hy1 hy2
  obtain ⟨-, hWp, hWA⟩ := hW (s + N) ⟨by linarith, by linarith⟩
  rw [hyt] at hWp hWA
  -- the charts between `J` and `y`
  have hE : ∀ j, J ≤ j → j ≤ y → Est (S i).comp j v (1 / 400) ∧ ‖(j : ℂ) * v‖ ≤ cw := by
    intro j hj1 hj2
    have b1 : (J : ℝ) ≤ j := by exact_mod_cast hj1
    have b2 : (j : ℝ) ≤ y := by exact_mod_cast hj2
    exact (a1 ρ v τ hOn j (by linarith) (by linarith)).1
  obtain ⟨EJ, hJv⟩ := hE J le_rfl (by omega)
  have heJ : 0 < ‖(S i).comp.e J v‖ := norm_pos_iff.2 EJ.he
  have hne : (S i).comp.e J v ≠ 0 := EJ.he
  have hpu : ∀ j, J ≤ j → j ≤ y → ‖pos (S i).comp J v ((S i).comp.u j v)‖ ≤ 1 / 100 ∧
      ‖(S i).comp.e j v / (S i).comp.e J v - 1‖ ≤ 1 / 100 := fun j hj1 hj2 =>
    a3 ρ v τ j (hOn.mono (by norm_num) (hρ0.le.trans hρ'2)) hj1 (by
      have : (j : ℝ) ≤ y := by exact_mod_cast hj2
      linarith)
  have hmem : ∀ z, ‖pos (S i).comp J v z‖ < 1 / 8 → z ∈ (S i).comp.ch J v '' Passage.Nn := fun z hz =>
    ⟨pos (S i).comp J v z, Passage.ball_zero_sub (by rwa [mem_ball, dist_zero_right]), ch_pos EJ.he z⟩
  -- the point `w(q - J + s)` in the chart at `J`
  set W := (S i).w v t with hWdef
  have hWJ : ‖pos (S i).comp J v W‖ ≤ 1 / 80 := by
    rw [pos_change Ey.he W]
    obtain ⟨b1, b2⟩ := hpu y (by omega) le_rfl
    have b3 : ‖(S i).comp.e y v / (S i).comp.e J v‖ ≤ 1 + 1 / 100 := by
      have := norm_le_norm_add_norm_sub' ((S i).comp.e y v / (S i).comp.e J v) 1
      rw [norm_one] at this; linarith
    refine (norm_add_le _ _).trans ?_
    rw [norm_mul]
    have b4 : ‖((S i).comp.u y v - (S i).comp.u J v) / (S i).comp.e J v‖ ≤ 1 / 100 := b1
    have := mul_le_mul b3 hWp (norm_nonneg _) (by norm_num)
    linarith
  -- the step integrals
  have hK0 : 0 ≤ 64 * C6 * C0 ^ 2 := by positivity
  have hsum := step_sum h6' hC6 (J := J) (y := y) (by omega) EJ (fun j h1 h2 => (hE j h1 h2.le).1)
    (by linarith) hJ0 (fun j h1 h2 => hmem _ (by linarith [(hpu j h1 h2).1])) (hmem W (by linarith))
  have hsum' : ‖(S i).comp.A J v W - (S i).comp.A y v W - (N : ℂ)‖ ≤ 1 := by
    have e : ((y : ℂ) - J) = N := by rw [hy]; push_cast; ring
    rw [e] at hsum
    refine hsum.trans ?_
    have e2 : (y : ℝ) - J = N := by rw [hyr]; ring
    rw [e2]
    have b1 : (N : ℝ) ≤ J := by linarith
    have b2 : 64 * C6 * C0 ^ 2 ≤ J := by linarith
    calc (N : ℝ) * (64 * C6 * C0 ^ 2 / (J : ℝ) ^ 2) ≤ J * (J / (J : ℝ) ^ 2) := by gcongr
      _ = 1 := by field_simp
  -- the point `P = z_{(mq+J)n} = ζ_{q-J}(s)`
  have hR' : (S i).OnRay v ((((m : ℕ) : ℝ) + 1) * (S i).q + s) := hR
  have hz := Rec.z_eq_ze T hn1 (m := m) (j := J) hJn (by omega) hR' hq2
  set P := (S i).z v (n * (m * q + J)) with hPdef
  have hqJ : (((q - J : ℕ) : ℕ) : ℝ) = q - J := by rw [Nat.cast_sub (by omega)]
  have hd0 : 0 ≤ (((q - J : ℕ)) : ℝ) + s := by rw [hqJ]; linarith
  have hGexp : ∀ e : ℝ, e + 1 ≤ n * ((m + 1) * q + s) →
      (2 : ℝ) ^ (-((n : ℝ) * ((m + 1) * q + s))) ≤ (2 : ℝ) ^ (-(e + 1)) := fun e he =>
    Real.rpow_le_rpow_of_exponent_le (by norm_num) (by linarith)
  have hnm : (n : ℝ) * (((q - J : ℕ) : ℝ) + s) + 1 ≤ n * ((m + 1) * q + s) - n * (J / 2 : ℕ) := by
    rw [hqJ]
    have b1 : ((J / 2 : ℕ) : ℝ) ≤ J / 2 := by
      exact Nat.cast_div_le
    have b2 : (1 : ℝ) ≤ m := by exact_mod_cast hm
    have b3 : (1 : ℝ) ≤ n := by exact_mod_cast hn1
    have c1 : (m : ℝ) * q ≥ q := le_mul_of_one_le_left (by positivity) b2
    have c2 : 1 ≤ (m : ℝ) * q + J - ((J / 2 : ℕ) : ℝ) := by linarith
    have c3 := mul_le_mul_of_nonneg_left c2 (show (0 : ℝ) ≤ n by positivity)
    linarith
  have hP0 : (S i).G v ((S i).comp.u (J / 2) v) ≤ (2 : ℝ) ^ (-((n : ℝ) * (((q - J : ℕ) : ℝ) + s) + 1)) := by
    rw [Rec.comp_u, Rec.G_z T, hR.1, ← Real.rpow_natCast, ← Real.rpow_add two_pos]
    refine Real.rpow_le_rpow_of_exponent_le (by norm_num) ?_
    push_cast at hnm ⊢; linarith
  have h00 : (S i).G v 0 ≤ (2 : ℝ) ^ (-((n : ℝ) * (((q - J : ℕ) : ℝ) + s) + 1)) := by
    rw [hR.1]
    exact hGexp _ (by have : (0 : ℝ) ≤ n * (J / 2 : ℕ) := by positivity
                      linarith)
  have hzw := Rec.ze_w T hn2 (H.hAB i) (H.hB i) hq2 (j := q - J) (by omega) (by omega) hs2 hd0 h00 hP0
  rw [hqJ, ← hz] at hzw
  have hWt : (S i).w v ((q : ℝ) - J + s) = W := rfl
  rw [hWt] at hzw
  -- `|P - W| = O(2^{-3n} |e_J|)`
  have hhalf := a4 ρ v τ (hOn.mono (by norm_num) (hρ0.le.trans hρ'2))
  have hWu : ‖W - (S i).comp.u (J / 2) v‖ ≤ ‖(S i).comp.e J v‖ * (1 / 80 + R₀) := by
    have e : W - (S i).comp.u (J / 2) v
        = (S i).comp.e J v * (pos (S i).comp J v W - pos (S i).comp J v ((S i).comp.u (J / 2) v)) := by
      simp only [pos]; field_simp; ring
    rw [e, norm_mul]
    gcongr
    exact (norm_sub_le _ _).trans (add_le_add hWJ hhalf)
  have h2n : (2 : ℝ) ^ ((n : ℝ) * (1 + s)) ≤ 1 / (q : ℝ) ^ 2 := by
    refine le_trans (Real.rpow_le_rpow_of_exponent_le (by norm_num) ?_) (two_rpow_neg_le hq1 hnq)
    have : (0 : ℝ) ≤ n := Nat.cast_nonneg _
    have := mul_nonneg this (show (0 : ℝ) ≤ -4 - s by linarith)
    linarith
  set κn : ℝ := 128 * (1 / 80 + R₀) / (q : ℝ) ^ 2 with hκn
  have hPW : ‖pos (S i).comp J v P - pos (S i).comp J v W‖ ≤ κn := by
    have e : pos (S i).comp J v P - pos (S i).comp J v W = (P - W) / (S i).comp.e J v := by
      simp only [pos]; field_simp; ring
    rw [e, norm_div, div_le_iff₀ heJ]
    calc ‖P - W‖ ≤ 32 * ‖W - (S i).comp.u (J / 2) v‖ * (4 * (2 : ℝ) ^ ((n : ℝ) * (1 + s))) := hzw
      _ ≤ 32 * (‖(S i).comp.e J v‖ * (1 / 80 + R₀)) * (4 * (1 / (q : ℝ) ^ 2)) := by gcongr
      _ = κn * ‖(S i).comp.e J v‖ := by rw [hκn]; ring
  obtain ⟨hκ1, hκ2⟩ := kappa_bound hR₀0 (Nat.one_le_cast.2 hJn)
    (Nat.cast_le.2 (show J ≤ q by omega)) hπ a11
  rw [← hκn] at hκ1 hκ2
  have hPJ : ‖pos (S i).comp J v P‖ ≤ 1 / 80 + 1 / 1000 := by
    have := norm_le_norm_add_norm_sub' (pos (S i).comp J v P) (pos (S i).comp J v W)
    linarith
  have hJv2 : ‖(J : ℂ) * v‖ ≤ 2 * cw := by linarith
  have hlips := (EJ.Ax_lips hJ0 hJv2 (x := pos (S i).comp J v P) (y := pos (S i).comp J v W)
    (by rw [mem_ball, dist_zero_right]; linarith) (by rw [mem_ball, dist_zero_right]; linarith)).2
  rw [Comp.Ax, Comp.Ax, ch_pos EJ.he, ch_pos EJ.he] at hlips
  have hAPW : ‖(S i).comp.A J v P - (S i).comp.A J v W‖ ≤ 1 := by
    refine hlips.trans ?_
    calc 3 * π * J * ‖pos (S i).comp J v P - pos (S i).comp J v W‖ ≤ 3 * π * J * κn := by gcongr
      _ ≤ 1 := by linarith
  -- the coordinate
  have hmain : ‖(S i).comp.A J v P - τ - N‖ ≤ C * ls q + 2 := by
    have e : (S i).comp.A J v P - τ - N = ((S i).comp.A J v P - (S i).comp.A J v W)
        + ((S i).comp.A J v W - (S i).comp.A y v W - N) + ((S i).comp.A y v W - τ) := by ring
    rw [e]
    refine (norm_add_le _ _).trans ((add_le_add (norm_add_le _ _) le_rfl).trans ?_)
    linarith
  refine ⟨by linarith, hmain, ?_, ?_⟩
  · have hls : C * ls q + 3 ≤ ρ' := by
      have b1 := ls_le q
      have b2 : C * (q : ℝ) ^ (1 / 25 : ℝ) ≤ (q : ℝ) ^ (3 / 20 : ℝ) / 2 := by
        have := a13
        calc C * (q : ℝ) ^ (1 / 25 : ℝ) ≤ (C + 1) * (1 / (2 * (C + 1)) * (q : ℝ) ^ (3 / 20 : ℝ)) := by
              gcongr; linarith
          _ = (q : ℝ) ^ (3 / 20 : ℝ) / 2 := by field_simp
      have : C * (ls q : ℝ) ≤ C * (q : ℝ) ^ (1 / 25 : ℝ) := by gcongr
      linarith
    have e : (S i).comp.A J v P - τ = ((S i).comp.A J v P - τ - N) + N := by ring
    rw [e]
    refine (norm_add_le _ _).trans ?_
    rw [Complex.norm_natCast]
    linarith
  · have hIm : ((S i).comp.A J v P - τ).im = ((S i).comp.A J v P - τ - N).im := by simp
    rw [hIm]
    refine (Complex.abs_im_le_norm _).trans (hmain.trans ?_)
    have b1 := ls_le q
    have b2 : ((q : ℝ) ^ (1 / 10 : ℝ)) / 2 ≤ ll q := by
      have := Nat.lt_floor_add_one ((q : ℝ) ^ (1 / 10 : ℝ))
      rw [ll]; linarith
    have b3 : C * (ls q : ℝ) ≤ (q : ℝ) ^ (1 / 10 : ℝ) / 4 := by
      calc C * (ls q : ℝ) ≤ (C + 1) * (1 / (4 * (C + 1)) * (q : ℝ) ^ (1 / 10 : ℝ)) := by
            gcongr
            · linarith
            · exact b1.trans a15
        _ = _ := by field_simp
    linarith

end

end MLC.SibP
