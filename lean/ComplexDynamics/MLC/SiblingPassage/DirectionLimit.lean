/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.SiblingPassage.Flow

@[expose] public section

/-! # SiblingPassage, Direction Limit

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

/-! ### part M3 -/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.SibP
open MLC.Passage (Comp PassageHyp Est ell g kap hq cover X tpi_ne C0 cw)
open MLC.Chains (UU ll JJ)

section
variable {ι : Type*} {S : ι → Rec} {r : ℝ} {L : Filter ι}

lemma Lg.l_top (hL : Lg S L) : Tendsto (fun i => ll (S i).q) L atTop :=
  tendsto_nat_floor_atTop.comp (hL.rpow_top (by norm_num))

lemma ll_le (q : ℕ) : (ll q : ℝ) ≤ (q : ℝ) ^ (1 / 10 : ℝ) := Nat.floor_le (by positivity)

lemma Lg.l_small (hL : Lg S L) : ∀ᶠ i in L, (ll (S i).q : ℝ) + 5 ≤ ((S i).q : ℝ) ^ (3 / 20 : ℝ) ∧
    ((S i).q : ℝ) ^ (3 / 20 : ℝ) ≤ (S i).q := by
  filter_upwards [hL.rpow_small (show (1 / 10 : ℝ) < 3 / 20 by norm_num) (show (0 : ℝ) < 1 / 2 by norm_num),
    (hL.rpow_top (a := 3 / 20) (by norm_num)).eventually_ge_atTop 10, hL.qr.eventually_ge_atTop 1] with i a1 a2 a3
  have := ll_le (S i).q
  refine ⟨by linarith, ?_⟩
  calc ((S i).q : ℝ) ^ (3 / 20 : ℝ) ≤ ((S i).q : ℝ) ^ (1 : ℝ) := Real.rpow_le_rpow_of_exponent_le a3 (by norm_num)
    _ = _ := Real.rpow_one _

set_option maxHeartbeats 1000000 in
/-- The direction step in the proof of Lemma 20.5, along an ultrafilter. -/
lemma dir_core (H : Fam S r) (U : Ultrafilter ι) (hL : Lg S U) {ε C : ℝ} (h0 : 0 < ε) (h1 : ε ≤ 1 / 1000)
    (h203 : ∀ᶠ i in U, C203 (S i) ε C) {ρ s : ι → ℝ} {v τ : ι → ℂ}
    (hOn : ∀ᶠ i in U, On (S i) (1 / 1000) (ρ i) (v i) (τ i))
    (hs : ∀ᶠ i in U, (ls (S i).q : ℝ) ≤ s i ∧ s i ≤ (S i).q - ρ i)
    (hZ : ∀ᶠ i in U, pos (S i).comp (ll (S i).q) (v i) ((S i).ze (v i) (ll (S i).q) (s i)) ∈ ball (-1 / 2 : ℂ) (1 / 50))
    (hB1 : ∀ᶠ i in U, (ls (S i).q : ℝ) ≤ ‖(S i).comp.b (ll (S i).q) (v i) ((S i).ze (v i) (ll (S i).q) (s i))‖)
    (hB2 : Tendsto (fun i => ‖(S i).comp.b (ll (S i).q) (v i) ((S i).ze (v i) (ll (S i).q) (s i))‖
      / (ll (S i).q : ℝ)) U (𝓝 0))
    {δ : ℝ} (hδ : 0 < δ)
    (hdir : ∀ᶠ i in U, δ ≤ ‖(S i).comp.b (ll (S i).q) (v i) ((S i).ze (v i) (ll (S i).q) (s i))
      / ‖(S i).comp.b (ll (S i).q) (v i) ((S i).ze (v i) (ll (S i).q) (s i))‖ + 1‖) : False := by
  set l : ι → ℕ := fun i => ll (S i).q with hl
  set B : ι → ℂ := fun i => (S i).comp.b (l i) (v i) ((S i).ze (v i) (l i) (s i)) with hBdef
  have hk := hL.k_top H
  have hπ := Real.pi_gt_three
  have hbas := On.basic H hL
  have hlt : Tendsto l U atTop := hL.l_top
  have hlr : Tendsto (fun i => ((l i : ℕ) : ℝ)) U atTop := tendsto_natCast_atTop_atTop.comp hlt
  have hlv : Tendsto (fun i => (l i : ℝ) * ‖v i‖) U (𝓝 0) :=
    On.lv H hL (Eventually.of_forall fun _ => by norm_num) hOn
  have hBt : Tendsto (fun i => ‖B i‖) U atTop :=
    tendsto_atTop_mono' (U : Filter ι) (f₁ := fun i => ((ls (S i).q : ℕ) : ℝ)) (f₂ := fun i => ‖B i‖) hB1
      (tendsto_natCast_atTop_atTop.comp hL.ls_top)
  -- the direction `υ`
  obtain ⟨υ, -, hυ⟩ := ulim U (x := fun i => B i / ‖B i‖) (B := 1) (Eventually.of_forall fun i => by
    rw [norm_div, Complex.norm_real, norm_norm]; exact div_self_le_one _)
  have hυn : ‖υ‖ = 1 := by
    have h2 : Tendsto (fun i => ‖B i / ‖B i‖‖) U (𝓝 1) := by
      refine tendsto_const_nhds.congr' ?_
      filter_upwards [hBt.eventually_gt_atTop 0] with i hi
      rw [norm_div, Complex.norm_real, norm_norm, div_self hi.ne']
    exact tendsto_nhds_unique hυ.norm h2
  have hυ2 : υ ≠ -1 := by
    intro h
    have h3 := (hυ.add_const 1).norm
    rw [h, neg_add_cancel, norm_zero] at h3
    obtain ⟨i, hi1, hi2⟩ := (hdir.and (h3.eventually (gt_mem_nhds hδ))).exists
    linarith
  -- the turn `j₁ = ⌈800|b|⌉`
  set j1 : ι → ℕ := fun i => ⌈800 * ‖B i‖⌉₊ with hj1
  have hj1b : ∀ i, 800 * ‖B i‖ ≤ j1 i ∧ (j1 i : ℝ) < 800 * ‖B i‖ + 1 := fun i =>
    ⟨Nat.le_ceil _, Nat.ceil_lt_add_one (by positivity)⟩
  have hj1r : Tendsto (fun i => ((j1 i : ℕ) : ℝ)) U atTop :=
    tendsto_atTop_mono (fun i => (hj1b i).1) (hBt.const_mul_atTop (by norm_num))
  have hj1t : Tendsto j1 U atTop := by rwa [← tendsto_natCast_atTop_iff (R := ℝ)]
  have hj1l : ∀ᶠ i in U, j1 i + 1 ≤ l i := by
    filter_upwards [hB2.eventually (gt_mem_nhds (show (0 : ℝ) < 1 / 1000 by norm_num)),
      hlr.eventually_ge_atTop 1000] with i a1 a2
    have a3 : (0 : ℝ) < l i := by linarith
    rw [div_lt_iff₀ a3] at a1
    have := (hj1b i).2
    have : ((j1 i + 1 : ℕ) : ℝ) ≤ l i := by push_cast; linarith
    exact_mod_cast this
  have hBj : Tendsto (fun i => B i / (j1 i : ℂ)) U (𝓝 (υ / 800)) := by
    have hinv : Tendsto (fun i => 1 / ‖B i‖) U (𝓝 0) := hBt.const_div_atTop 1
    have hr : Tendsto (fun i => ‖B i‖ / (j1 i : ℝ)) U (𝓝 (1 / 800)) := by
      have hlo : Tendsto (fun i => 1 / (800 + 1 / ‖B i‖)) U (𝓝 (1 / 800)) := by
        simpa using (hinv.const_add 800).inv₀ (by norm_num)
      refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlo tendsto_const_nhds ?_ ?_
      · filter_upwards [hBt.eventually_gt_atTop 0] with i a1
        have e : 1 / (800 + 1 / ‖B i‖) = ‖B i‖ / (800 * ‖B i‖ + 1) := by field_simp
        rw [e]
        exact div_le_div_of_nonneg_left (norm_nonneg _) (by linarith [(hj1b i).1]) (hj1b i).2.le
      · filter_upwards [hBt.eventually_gt_atTop 0] with i a1
        have := (hj1b i).1
        rw [div_le_div_iff₀ (by linarith) (by norm_num)]; linarith
    have := hυ.mul ((Complex.continuous_ofReal.tendsto _).comp hr)
    rw [show υ * ((1 / 800 : ℝ) : ℂ) = υ / 800 by push_cast; ring] at this
    refine this.congr' ?_
    filter_upwards [hBt.eventually_gt_atTop 0, hj1t.eventually_gt_atTop 0] with i a1 a2
    have a3 : (‖B i‖ : ℂ) ≠ 0 := by exact_mod_cast a1.ne'
    have a4 : (j1 i : ℂ) ≠ 0 := by exact_mod_cast a2.ne'
    simp only [Function.comp]; push_cast; field_simp
  -- estimates on the turns between `j₁` and `l`
  obtain ⟨C6, hC6, h6⟩ := Passage.lemma_16_6
  obtain ⟨k₁, J₁, hJ₁, hest⟩ := Passage.exists_est H.pass (δ := 1 / 400) (by norm_num)
  have hC0 := Passage.C0_pos
  have hcw := Passage.cw_pos
  have hcw8 := Passage.cw_spec.2.1
  set C' := 128 * C6 * C0 ^ 2 with hC'
  have hC'0 : 0 < C' := by positivity
  have hjv : ∀ᶠ i in U, ∀ j : ℕ, j ≤ l i → ‖(j : ℂ) * v i‖ ≤ (l i : ℝ) * ‖v i‖ ∧ ‖(j : ℂ) * v i‖ ≤ cw := by
    filter_upwards [hlv.eventually (gt_mem_nhds hcw)] with i a1 j hj
    rw [norm_mul, Complex.norm_natCast]
    have : (j : ℝ) * ‖v i‖ ≤ (l i : ℝ) * ‖v i‖ :=
      mul_le_mul_of_nonneg_right (by exact_mod_cast hj) (norm_nonneg _)
    exact ⟨this, this.trans a1.le⟩
  -- the domains
  have hdom : ∀ᶠ i in U, Bot ((S i).c (v i)) ((S i).Bo (v i)) ((S i).G (v i)) ∧ l i < (S i).q ∧
      (S i).G (v i) 0 < (2 : ℝ) ^ (-((S i).n * ((l i : ℝ) + s i))) := by
    filter_upwards [hOn, hbas, hs, hL.l_small] with i a1 a2 a3 a4
    obtain ⟨-, -, -, -, -, -, T⟩ := a2 _ _ _ _ (by norm_num) a1
    have a5 := a1.lo
    refine ⟨T, ?_, a1.dom (H.hn i) (by linarith)⟩
    have : (l i : ℝ) < (S i).q := by linarith
    exact_mod_cast this
  -- following the outgoing coordinate down to `j₁`
  have hdown : ∀ᶠ i in U, (S i).comp.e (j1 i) (v i) ≠ 0 ∧
      pos (S i).comp (j1 i) (v i) ((S i).ze (v i) (j1 i) (s i)) ∈ ball (-1 / 2 : ℂ) (1 / 200) ∧
      ‖(S i).comp.b (j1 i) (v i) ((S i).ze (v i) (j1 i) (s i)) - B i‖ ≤ C' := by
    filter_upwards [hjv, hj1l, hZ, hk.eventually_ge_atTop k₁, hj1t.eventually_ge_atTop (max J₁ 2),
      hj1r.eventually_ge_atTop (2000 * C0), hBt.eventually_ge_atTop (C' + 1), hdom]
      with i a1 a2 a3 a4 a5 a6 a7 a8
    obtain ⟨T, a9, a10⟩ := a8
    simp only [max_le_iff] at a5
    have hE : ∀ j, j1 i ≤ j → j ≤ l i → Est (S i).comp j (v i) (1 / 400) := fun j h1 h2 =>
      (hest i a4 j (a5.1.trans h1) (v i) ((a1 j h2).2.trans (by linarith))).2
    have hb : ‖(S i).comp.b (l i) (v i) ((S i).ze (v i) (l i) (s i))‖ + C' ≤ (j1 i : ℝ) / 400 := by
      have := (hj1b i).1; change ‖B i‖ + C' ≤ _; linarith
    have key := follow_down h6 hC6 a5.2 a6 (by omega) hE (fun j h1 h2 => (a1 j h2).2.trans (by linarith)) a3 hb
      (l i - j1 i) (by omega)
    rw [show l i - (l i - j1 i) = j1 i by omega] at key
    have hit : ((S i).comp.F (v i))^[l i - j1 i] ((S i).ze (v i) (l i) (s i)) = (S i).ze (v i) (j1 i) (s i) := by
      have e : j1 i + (l i - j1 i) = l i := by omega
      have := Rec.F_iter_ze (j := j1 i) (s := s i) T (H.hn i) (l i - j1 i) (by rw [e]; exact a9)
        (by rw [e]; exact a10)
      rw [e] at this
      exact this
    rw [hit] at key
    refine ⟨(hE (j1 i) le_rfl (by omega)).he, key.1, key.2.trans ?_⟩
    have b1 : (2 : ℝ) ≤ j1 i := by exact_mod_cast a5.2
    have b2 : ((j1 i + 1 : ℕ) : ℝ) ≤ l i := by exact_mod_cast a2
    push_cast at b2
    have b3 : 1 / ((j1 i : ℝ) - 1) ≤ 1 := by rw [div_le_one (by linarith)]; linarith
    have b4 : 0 ≤ 1 / ((l i : ℝ) - 1) := by
      have : (0 : ℝ) ≤ (l i : ℝ) - 1 := by linarith
      positivity
    nlinarith
  -- the position at `j₁`
  set y0 : ι → ℂ := fun i => pos (S i).comp (j1 i) (v i) ((S i).ze (v i) (j1 i) (s i)) with hy0
  set W0 : ℂ := -1 - υ / 800 with hW0
  have hEy : Tendsto (fun i => Passage.E (y0 i)) U (𝓝 (2 + υ / 800)) := by
    have hA : Tendsto (fun i => -(S i).comp.Ax (j1 i) (v i) (y0 i) / (j1 i : ℂ) - Passage.E (y0 i)) U (𝓝 0) := by
      rw [Metric.tendsto_nhds]; intro δ' hδ'
      obtain ⟨k₂, J₂, -, hest2⟩ := Passage.exists_est H.pass (δ := δ' / 2) (by positivity)
      have hC2 := Passage.C2_pos
      filter_upwards [hk.eventually_ge_atTop k₂, hj1t.eventually_ge_atTop J₂, hjv, hj1l, hdown,
        hlv.eventually (gt_mem_nhds (show 0 < δ' / (2 * Passage.C2 + 1) by positivity))] with i a1 a2 a3 a4 a5 a6
      have hj := a3 (j1 i) (by omega)
      have E2 := (hest2 i a1 _ a2 (v i) (hj.2.trans (by linarith))).2
      have := E2.Ax_est (x := y0 i) (Passage.ball_half_sub (ball_subset_ball (by norm_num) a5.2.1))
      rw [dist_zero_right]
      refine this.trans_lt ?_
      have h7 : Passage.C2 * ‖(j1 i : ℂ) * v i‖ < δ' / 2 := by
        calc _ ≤ Passage.C2 * ((l i : ℝ) * ‖v i‖) := by gcongr; exact hj.1
          _ ≤ Passage.C2 * (δ' / (2 * Passage.C2 + 1)) := by gcongr
          _ < δ' / 2 := by
            rw [mul_div_assoc', div_lt_div_iff₀ (by positivity) (by norm_num)]; nlinarith
      linarith
    have hb' : Tendsto (fun i => (S i).comp.b (j1 i) (v i) ((S i).ze (v i) (j1 i) (s i)) / (j1 i : ℂ)) U
        (𝓝 (υ / 800)) := by
      have h2 : Tendsto (fun i => ((S i).comp.b (j1 i) (v i) ((S i).ze (v i) (j1 i) (s i)) - B i) / (j1 i : ℂ)) U
          (𝓝 0) := by
        refine squeeze_zero_norm' ?_ (hj1r.const_div_atTop C')
        filter_upwards [hdown, hj1t.eventually_gt_atTop 0] with i a1 a2
        rw [norm_div, Complex.norm_natCast]
        exact div_le_div_of_nonneg_right a1.2.2 (Nat.cast_nonneg _)
      have := h2.add hBj
      rw [zero_add] at this
      refine this.congr' ?_
      filter_upwards [hj1t.eventually_gt_atTop 0] with i a1
      have : (j1 i : ℂ) ≠ 0 := by exact_mod_cast a1.ne'
      field_simp; ring
    have h3 := (hb'.const_add 2).sub hA
    rw [sub_zero] at h3
    refine h3.congr' ?_
    filter_upwards [hdown, hj1t.eventually_gt_atTop 0] with i a1 a2
    have : (j1 i : ℂ) ≠ 0 := by exact_mod_cast a2.ne'
    simp only [hy0, Comp.Ax, ch_pos a1.1, Comp.b]
    field_simp; ring
  have hWy : Tendsto (fun i => exp (-(2 * π * I * y0 i))) U (𝓝 W0) := by
    have h := hEy.const_sub 1
    rw [show (1 : ℂ) - (2 + υ / 800) = W0 by rw [hW0]; ring] at h
    refine h.congr fun i => ?_
    simp [Passage.E]
  have hslit : ∀ t ∈ Icc (0 : ℝ) 1, -W0 - t ∈ slitPlane := fun t ht => slit_of hυn hυ2 ht
  obtain ⟨hxc, hxd⟩ := flow_path hslit
  have hy0lim : Tendsto y0 U (𝓝 (Lw (W0 + ((0 : ℝ) : ℂ)))) := by
    have h0 : -W0 ∈ slitPlane := by simpa using hslit 0 ⟨le_rfl, zero_le_one⟩
    have := (Lw_cont h0).tendsto.comp hWy
    rw [Complex.ofReal_zero, add_zero]
    refine this.congr' ?_
    filter_upwards [hdown] with i a1
    simp only [Function.comp]
    exact Lw_exp (ball_subset_ball (by norm_num) a1.2.1)
  -- the flow over `j₁` turns
  obtain ⟨R0, hR0⟩ := isCompact_Icc.exists_bound_of_continuousOn hxc
  have hR0' : 0 ≤ R0 := (norm_nonneg _).trans (hR0 0 ⟨le_rfl, zero_le_one⟩)
  set Cg := Real.exp (2 * π * (R0 + 2)) + 1 with hCg
  have hCg1 : 1 ≤ Cg := by have := Real.exp_pos (2 * π * (R0 + 2)); linarith
  set ηf := Real.exp (-Cg) / 4 with hηf
  have hηf0 : 0 < ηf := by positivity
  have hpn : ∀ y ∈ Passage.pathNhd (fun t : ℝ => Lw (W0 + t)) 1 (2 * 1), ‖y‖ ≤ R0 + 2 := by
    rintro y ⟨t, ht, hy⟩
    have := norm_le_norm_add_norm_sub' y (Lw (W0 + t))
    linarith [hR0 t ht]
  have hgb : ∀ y : ℂ, ‖y‖ ≤ R0 + 2 → ‖g 0 y‖ ≤ Cg ∧ ‖deriv (g 0) y‖ ≤ Cg := by
    intro y hy
    have h2 : ‖exp (2 * π * I * y)‖ ≤ Real.exp (2 * π * (R0 + 2)) := by
      refine (norm_exp_le_exp_norm _).trans (Real.exp_le_exp.2 ?_)
      rw [norm_mul, Passage.norm_tpi]; gcongr
    rw [(g0_deriv y).deriv, g0_eq, norm_div, norm_neg, Passage.norm_tpi]
    constructor
    · rw [div_le_iff₀ (by positivity)]; nlinarith [norm_nonneg (exp (2 * π * I * y))]
    · linarith
  obtain ⟨εg, hεg, hgc⟩ := g_close (R := R0 + 2) (half_pos hηf0)
  obtain ⟨k₃, J₃, -, h165⟩ := Passage.prop_16_5a H.pass (ε := π) Real.pi_pos (by linarith) (R0 + 2) (half_pos hηf0)
  have hy0d : ∀ᶠ i in U, ‖y0 i - Lw (W0 + ((0 : ℝ) : ℂ))‖ ≤ ηf := by
    filter_upwards [Metric.tendsto_nhds.1 hy0lim ηf hηf0] with i a1
    rw [dist_eq_norm] at a1; exact a1.le
  have hflow : ∀ᶠ i in U, ‖pos (S i).comp (j1 i) (v i) ((S i).ze (v i) 0 (s i))‖ ≤ R0 + 1 := by
    filter_upwards [hk.eventually_ge_atTop k₃, hj1t.eventually_ge_atTop J₃, hjv, hj1l,
      hlv.eventually (gt_mem_nhds hεg), hj1r.eventually_ge_atTop (Cg ^ 2 / ηf + 1), hy0d, hdown, hdom]
      with i a1 a2 a3 a4 a5 a6 a7 a8 a9
    obtain ⟨T, a10, a11⟩ := a9
    have hjv1 := a3 (j1 i) (by omega)
    have hj : (1 : ℝ) ≤ j1 i := by
      have : 0 < Cg ^ 2 / ηf := by positivity
      linarith
    have hj0 : (0 : ℝ) < j1 i := by linarith
    have hG : ∀ y ∈ Passage.pathNhd (fun t : ℝ => Lw (W0 + t)) 1 (2 * 1),
        ‖(y + (S i).comp.D (j1 i) (v i) y) - y - g 0 y / ((j1 i : ℝ) : ℂ)‖ ≤ ηf / (j1 i : ℝ) := by
      intro y hy
      have b1 := (h165 i a1 _ a2 (v i) (hjv1.2.trans (by linarith))).2.2 y (hpn y hy)
      have b2 := hgc _ (hjv1.1.trans_lt a5) y (hpn y hy)
      have e : (y + (S i).comp.D (j1 i) (v i) y) - y - g 0 y / ((j1 i : ℝ) : ℂ)
          = ((j1 i : ℂ) * (S i).comp.D (j1 i) (v i) y - g 0 y) / (j1 i : ℂ) := by
        have : (j1 i : ℂ) ≠ 0 := by exact_mod_cast hj0.ne'
        push_cast; field_simp; ring
      rw [e, norm_div, Complex.norm_natCast]
      refine div_le_div_of_nonneg_right ?_ hj0.le
      have := norm_sub_le_norm_sub_add_norm_sub ((j1 i : ℂ) * (S i).comp.D (j1 i) (v i) y)
        (g ((j1 i : ℂ) * v i) y) (g 0 y)
      linarith
    have hsmall : Real.exp Cg * (‖y0 i - Lw (W0 + ((0 : ℝ) : ℂ))‖ + ηf + Cg ^ 2 / (j1 i : ℝ)) < 1 := by
      have c1 : Cg ^ 2 / (j1 i : ℝ) ≤ ηf := by
        rw [div_le_iff₀ hj0]
        have := (div_le_iff₀ hηf0).1 (show Cg ^ 2 / ηf ≤ (j1 i : ℝ) by linarith)
        linarith
      have c2 : Real.exp Cg * ηf = 1 / 4 := by
        rw [hηf, mul_div_assoc', ← Real.exp_add, add_neg_cancel, Real.exp_zero]
      have c3 : Real.exp Cg * (‖y0 i - Lw (W0 + ((0 : ℝ) : ℂ))‖ + ηf + Cg ^ 2 / (j1 i : ℝ))
          ≤ Real.exp Cg * (ηf + ηf + ηf) := by gcongr
      linarith
    have L1 := Passage.lemma_16_1a (x := fun t : ℝ => Lw (W0 + t)) (g := g 0)
      (G := fun y => y + (S i).comp.D (j1 i) (v i) y) (s₁ := 1) (ϱ := 1) (Cg := Cg) (η := ηf)
      (N := (j1 i : ℝ)) (U := univ) isOpen_univ le_rfl hj hxd (subset_univ _)
      (fun y _ => (g0_deriv y).differentiableAt.differentiableWithinAt) hCg1
      (fun y hy => (hgb y (hpn y hy)).1) (fun y hy => (hgb y (hpn y hy)).2) hηf0.le hG le_rfl hsmall (j1 i)
      (by rw [mul_one])
    rw [div_self hj0.ne', ← pos_iter a8.1] at L1
    have hit : ((S i).comp.F (v i))^[j1 i] ((S i).ze (v i) (j1 i) (s i)) = (S i).ze (v i) 0 (s i) := by
      have e : 0 + j1 i = j1 i := by omega
      have := Rec.F_iter_ze (j := 0) (s := s i) T (H.hn i) (j1 i) (by rw [e]; omega) (by
        rw [e]; refine Rec.lower T a11 ?_
        have : (0 : ℝ) ≤ (S i).n := Nat.cast_nonneg _
        have : (j1 i : ℝ) ≤ l i := by exact_mod_cast (by omega : j1 i ≤ l i)
        nlinarith)
      rw [e] at this
      exact this
    rw [hit] at L1
    have := norm_le_norm_add_norm_sub' (pos (S i).comp (j1 i) (v i) ((S i).ze (v i) 0 (s i)))
      (Lw (W0 + ((1 : ℝ) : ℂ)))
    linarith [hR0 1 ⟨zero_le_one, le_rfl⟩]
  -- the derivative at `ζ_0(s)`
  obtain ⟨Cq, hCq, hgq⟩ := g_bdd (M := π) (by linarith) (R0 + 1)
  have hj1v : ∀ᶠ i in U, ‖(j1 i : ℂ) * v i‖ ≤ 2 * π - π := by
    filter_upwards [hjv, hj1l] with i a1 a2
    exact (a1 (j1 i) (by omega)).2.trans (by linarith)
  have hd1 := seq_dF H hk (ε := π) Real.pi_pos (by linarith) hj1t hj1v hflow
  have hd2 := to_one hj1t hd1 (C := Cq) (by
    filter_upwards [hj1v, hflow] with i a1 a2 using (hgq _ _ (by linarith) a2).2)
  have hd3 := dF_ze H hL h0 h1 h203 (κ := 1 / 2) (by norm_num)
  have hfin : ∀ᶠ i in (U : Filter ι), False := by
    filter_upwards [Metric.tendsto_nhds.1 hd2 (1 / 2) (by norm_num), hd3, hOn, hs, hdown] with i a1 a2 a3 a4 a5
    have b1 := a2 _ _ _ _ a3 a4.1 a4.2
    rw [ch_pos a5.1, dist_eq_norm, Rec.comp_F] at a1
    rw [Rec.F] at b1
    have : ‖(2 : ℂ)‖ ≤ 1 := by
      have e : (2 : ℂ) = (deriv (f ((S i).c (v i)))^[(S i).n] ((S i).ze (v i) 0 (s i)) + 1)
       - (deriv (f ((S i).c (v i)))^[(S i).n] ((S i).ze (v i) 0 (s i)) - 1) := by ring
      rw [e]
      refine (norm_sub_le _ _).trans ?_
      linarith
    norm_num at this
  obtain ⟨_, h⟩ := hfin.exists
  exact h
end

end MLC.SibP
