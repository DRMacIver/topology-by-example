/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Centers.Admissibility

@[expose] public section

/-! # Centers, Start

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

/-! ## The start: the main cardioid -/

/-- a path in a convex set on which the length element is bounded -/
lemma short_line {U K : Set ℂ} {ρ : ℂ → ℝ} (hK : Convex ℝ K) (hU : K ⊆ U) {M : ℝ} (hρ : ∀ z ∈ K, ρ z ≤ M) {x y : ℂ} {γ : Path x y}
    (hγ : ∀ t, γ t ∈ K) : Short U ρ γ (M * ‖y - x‖) := by
  let g : ℝ → ℂ := fun s => x + ((max 0 (min 1 s) : ℝ) : ℂ) * (y - x)
  have hx : x ∈ K := by have := hγ 0; rwa [γ.source] at this
  have hy : y ∈ K := by have := hγ 1; rwa [γ.target] at this
  have hg : ∀ s, g s ∈ K := fun s => by
    have h1 : 0 ≤ max 0 (min 1 s) := le_max_left _ _
    have h2 : max 0 (min 1 s) ≤ 1 := max_le zero_le_one (min_le_left _ _)
    have := hK hx hy (sub_nonneg.2 h2) h1 (by ring)
    convert this using 1
    simp only [g, real_smul]; push_cast; ring
  have hgL : LipschitzWith ‖y - x‖₊ g := LipschitzWith.of_dist_le_mul fun s t => by
    rw [dist_eq_norm, show g s - g t = ((max 0 (min 1 s) - max 0 (min 1 t) : ℝ) : ℂ) * (y - x) by simp only [g]; push_cast; ring, norm_mul,
      norm_real, Real.norm_eq_abs, Real.dist_eq, coe_nnNorm, mul_comm]
    exact mul_le_mul_of_nonneg_left (clip_sub s t) (norm_nonneg _)
  let p : Path x y := ⟨⟨fun s => g s, hgL.continuous.comp continuous_subtypeVal⟩, by simp [g], by simp [g]⟩
  have he : p.extend = g := by
    funext s
    change g (projIcc (0 : ℝ) 1 zero_le_one s) = g s
    have h1 : 0 ≤ max 0 (min 1 s) := le_max_left _ _
    have h2 : max 0 (min 1 s) ≤ 1 := max_le zero_le_one (min_le_left _ _)
    simp only [g, coe_projIcc]
    rw [min_eq_right h2, max_eq_right h1]
  refine ⟨p, by rw [he]; exact hgL.locallyLipschitz, HomIn.of_segment fun t => (hK.segment_subset (hγ t) (hg t)).trans hU, ?_⟩
  rw [he]
  have hM : ENNReal.ofReal (M * ‖y - x‖) = ∫⁻ _ in Icc (0 : ℝ) 1, ENNReal.ofReal M * ‖y - x‖ₑ := by
    rw [setLIntegral_const, Real.volume_Icc, sub_zero, ENNReal.ofReal_one, mul_one, ENNReal.ofReal_mul' (norm_nonneg _), ofReal_norm]
  rw [hM]
  unfold len
  refine setLIntegral_mono_ae' measurableSet_Icc ?_
  filter_upwards with s _
  gcongr
  · exact hρ _ (hg s)
  · rw [← ofReal_norm, ← ofReal_norm]
    refine ENNReal.ofReal_le_ofReal ?_
    have := norm_deriv_le_of_lipschitz hgL (x₀ := s)
    simpa using this

/-- the only conformal conjugacy of `b ↦ b²` to itself at `0` is the identity -/
lemma sq_conj {g : ℂ → ℂ} (hd : DifferentiableOn ℂ g (ball 0 1)) (hi : InjOn g (ball 0 1)) (h0 : g 0 = 0)
    (hs : ∀ b ∈ ball (0 : ℂ) 1, g (b ^ 2) = g b ^ 2) : ∀ b ∈ ball (0 : ℂ) 1, g b = b := by
  have h00 : (0 : ℂ) ∈ ball (0 : ℂ) 1 := mem_ball_self one_pos
  set h := dslope g 0 with hh
  have hhd : DifferentiableOn ℂ h (ball 0 1) := (Complex.differentiableOn_dslope (isOpen_ball.mem_nhds h00)).2 hd
  have hh0 : h 0 ≠ 0 := by rw [hh, dslope_same]; exact Koebe.deriv_ne_zero_of_injOn isOpen_ball hd hi h00
  have hg : ∀ b, g b = b * h b := fun b => by
    have := sub_smul_dslope g 0 b
    rw [sub_zero, h0, sub_zero, smul_eq_mul] at this; exact this.symm
  have hsq : ∀ b ∈ ball (0 : ℂ) 1, b ^ 2 ∈ ball (0 : ℂ) 1 := fun b hb => by
    rw [mem_ball_zero_iff] at hb ⊢; rw [norm_pow]; exact pow_lt_one₀ (norm_nonneg _) hb two_ne_zero
  have hh1 : ∀ b ∈ ball (0 : ℂ) 1, b ≠ 0 → h (b ^ 2) = h b ^ 2 := fun b hb hb0 => by
    have h1 := hs b hb
    rw [hg, hg b, mul_pow] at h1
    exact mul_left_cancel₀ (pow_ne_zero 2 hb0) h1
  have hc : ContinuousAt h 0 := (hhd.differentiableAt (isOpen_ball.mem_nhds h00)).continuousAt
  have h01 : h 0 = 1 := by
    have h1 : Tendsto (fun b : ℂ => h (b ^ 2)) (𝓝[≠] 0) (𝓝 (h 0)) := by
      have : Tendsto (fun b : ℂ => b ^ 2) (𝓝[≠] 0) (𝓝 0) := by
        have := (continuous_pow 2 : Continuous fun b : ℂ => b ^ 2).tendsto 0
        rw [zero_pow two_ne_zero] at this; exact this.mono_left nhdsWithin_le_nhds
      exact hc.tendsto.comp this
    have h2 : Tendsto (fun b : ℂ => h b ^ 2) (𝓝[≠] 0) (𝓝 (h 0 ^ 2)) := (hc.tendsto.mono_left nhdsWithin_le_nhds).pow 2
    have h3 : h 0 = h 0 ^ 2 := by
      refine tendsto_nhds_unique h1 (h2.congr' ?_)
      filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (isOpen_ball.mem_nhds h00)] with b hb hb'
      exact (hh1 b hb' hb).symm
    have h4 : h 0 * (h 0 - 1) = 0 := by linear_combination -h3
    exact sub_eq_zero.1 ((mul_eq_zero.1 h4).resolve_left hh0)
  have hn1 : ∀ b ∈ ball (0 : ℂ) 1, ‖h b‖ = 1 := fun b hb => by
    rcases eq_or_ne b 0 with rfl | hb0
    · rw [h01, norm_one]
    have hit : ∀ j : ℕ, b ^ 2 ^ j ∈ ball (0 : ℂ) 1 ∧ h (b ^ 2 ^ j) = h b ^ 2 ^ j := fun j => by
      induction j with
      | zero => simpa using hb
      | succ j ih =>
        rw [pow_succ, pow_mul]
        exact ⟨hsq _ ih.1, by rw [hh1 _ ih.1 (pow_ne_zero _ hb0), ih.2, ← pow_mul]⟩
    have h2 : Tendsto (fun j : ℕ => 2 ^ j) atTop atTop := tendsto_pow_atTop_atTop_of_one_lt one_lt_two
    have h3 : Tendsto (fun j : ℕ => h (b ^ 2 ^ j)) atTop (𝓝 1) := by
      rw [← h01]
      exact hc.tendsto.comp ((tendsto_pow_atTop_nhds_zero_of_norm_lt_one (mem_ball_zero_iff.1 hb)).comp h2)
    have h4 : Tendsto (fun j : ℕ => ‖h b‖ ^ 2 ^ j) atTop (𝓝 1) := by
      have := h3.norm; rw [norm_one] at this
      exact this.congr fun j => by rw [(hit j).2, norm_pow]
    rcases lt_trichotomy ‖h b‖ 1 with h5 | h5 | h5
    · have := tendsto_nhds_unique h4 ((tendsto_pow_atTop_nhds_zero_of_lt_one (norm_nonneg _) h5).comp h2)
      norm_num at this
    · exact h5
    · exact absurd h4 (not_tendsto_nhds_of_tendsto_atTop ((tendsto_pow_atTop_atTop_of_one_lt h5).comp h2) _)
  have hconst := Complex.eqOn_of_isPreconnected_of_isMaxOn_norm (convex_ball (0 : ℂ) 1).isPreconnected isOpen_ball hhd h00
    (fun b hb => by simp only [mem_ofPred_eq, Function.comp]; rw [hn1 b hb, hn1 0 h00])
  intro b hb
  rw [hg, hconst hb, Function.const_apply, h01, mul_one]

/-- at `c = 0` the internal coordinate and the Böttcher coordinate at `∞` are the identity -/
lemma center_zero {Y : ℂ → ℂ → ℂ} (hY : Ext Y) {B : ℕ → ℂ → ℂ} (hB : Coord 0 1 B) :
    (∀ b ∈ closedBall (0 : ℂ) 1, B 0 b = b) ∧ ∀ w : ℂ, 1 < ‖w‖ → Y w 0 = w := by
  have hG : Gr 0 0 = 0 := by rw [Gr_zero]; simp [FinOrb.Lp]
  constructor
  · have hΨ := hB.chart 0 one_pos
    have h1 := sq_conj hΨ.diff hΨ.inj' (hB.zero 0 one_pos) fun b hb => by
      have := hB.dyn 0 one_pos b (ball_subset_closedBall hb)
      simp only [f, add_zero, zero_add, Nat.mod_self, ite_true] at this
      exact this.symm
    have h2 : EqOn (B 0) id (closure (ball 0 1)) := by
      refine EqOn.of_subset_closure (s := ball 0 1) (fun b hb => h1 b hb) ?_ continuousOn_id subset_closure subset_rfl
      rw [closure_ball (0 : ℂ) one_ne_zero]; exact hΨ.cont
    rw [closure_ball (0 : ℂ) one_ne_zero] at h2
    exact fun b hb => h2 hb
  · intro w hw
    have h1 := sq_conj (gi_diff hY hG) (gi_inj hY hG) (ite_eq_left rfl) fun b hb => by
      rcases eq_or_ne b 0 with rfl | hb0
      · simp [gi]
      · have g1 := one_lt_inv' hb0 (mem_ball_zero_iff.1 hb)
        have := hY.dyn b⁻¹ 0 g1 (by rw [hG]; exact Real.log_pos g1)
        rw [gi, gi, ite_eq_right hb0, ite_eq_right (pow_ne_zero 2 hb0), ← inv_pow, ← this, f, add_zero, inv_pow]
    have hw0 : w ≠ 0 := norm_pos_iff.1 (by linarith)
    have h2 := h1 w⁻¹ (by rw [mem_ball_zero_iff, norm_inv]; exact inv_lt_one_of_one_lt₀ hw)
    rw [gi, ite_eq_right (inv_ne_zero hw0), inv_inv] at h2
    exact inv_injective h2

/-- "If `H⁻` is the main cardioid, the first segment is radial from modulus `1/2` to at most `e` with the single mark `0`" (Section 10.5) -/
lemma start_zero {Y : ℂ → ℂ → ℂ} (hY : Ext Y) {B : ℕ → ℂ → ℂ} (hB : Coord 0 1 B) {ϑ d : ℝ} (hd : 0 ≤ d) {u : ℂ} (hu : ‖u‖ = 1)
    (hl : Lands Y 0 ϑ (B 0 u)) : Cls ({0} : Set ℂ)ᶜ (ed {0}) (bf Y 0 ϑ d (B 0) u) 6 := by
  obtain ⟨h1, h2⟩ := center_zero hY hB
  have hG : Gr 0 0 = 0 := by rw [Gr_zero]; simp [FinOrb.Lp]
  have hu' : u ∈ closedBall (0 : ℂ) 1 := mem_closedBall_zero_iff.2 hu.le
  have h3 : ∀ d, ray Y 0 ϑ d = wd ϑ d := fun d => h2 _ (one_lt_wd ϑ d)
  have huc : uc ϑ = u := by
    have h4 : Tendsto (wd ϑ) atTop (𝓝 (uc ϑ)) := by
      have h5 : Tendsto (fun d : ℝ => (2 : ℝ) ^ (-d)) atTop (𝓝 0) := by
        have := tendsto_rpow_atTop_of_base_lt_one (1 / 2) (by norm_num) (by norm_num)
        refine this.congr fun d => ?_
        rw [Real.rpow_neg (by norm_num), one_div, Real.inv_rpow (by norm_num)]
      have h6 := ((continuous_ofReal.comp Real.continuous_exp).tendsto 0).comp h5
      simp only [Function.comp, Real.exp_zero, ofReal_one] at h6
      have := h6.mul_const (uc ϑ)
      rwa [one_mul] at this
    refine tendsto_nhds_unique h4 ?_
    rw [Lands, h1 u hu'] at hl
    exact hl.congr h3
  -- all points lie on the segment
  let K : Set ℂ := (fun r : ℝ => (r : ℂ) * u) '' Icc (1 / 2) 3
  have hK : Convex ℝ K := by
    rintro _ ⟨r, hr, rfl⟩ _ ⟨r', hr', rfl⟩ a b ha hb hab
    refine ⟨a * r + b * r', (convex_Icc (1 / 2 : ℝ) 3) hr hr' ha hb hab, ?_⟩
    simp only [real_smul]; push_cast; ring
  have hKn : ∀ z ∈ K, 1 / 2 ≤ ‖z‖ := by
    rintro _ ⟨r, hr, rfl⟩
    rw [norm_mul, hu, mul_one, norm_real, Real.norm_of_nonneg (by linarith [hr.1])]; exact hr.1
  have hr1 : ∀ t : ℝ, 0 < t → t ≤ 1 → Real.exp ((2 : ℝ) ^ (-(d + (1 / t - 1)))) ∈ Icc (1 / 2 : ℝ) 3 := fun t h0 h1 => by
    have h4 : (2 : ℝ) ^ (-(d + (1 / t - 1))) ≤ 1 := by
      refine Real.rpow_le_one_of_one_le_of_nonpos one_le_two ?_
      have : 1 ≤ 1 / t := by rw [le_div_iff₀ h0]; linarith
      linarith
    constructor
    · have := Real.one_le_exp (Real.rpow_pos_of_pos two_pos (-(d + (1 / t - 1)))).le; linarith
    · have := Real.exp_le_exp.2 h4; have := Real.exp_one_lt_d9; linarith
  let β : Path (B 0 ((1 / 2 : ℝ) * u)) (ray Y 0 ϑ d) := ((hB.chart 0 one_pos).rad (q := 1 / 2) (by norm_num) (by norm_num) hu).trans (rpath hY hG hl d)
  have hβ : ∀ t, β t = bf Y 0 ϑ d (B 0) u t := fun t => by
    change ((((hB.chart 0 one_pos).rad (q := 1 / 2) (by norm_num) (by norm_num) hu).trans (rpath hY hG hl d) : Path _ _) : I → ℂ) t = _
    rw [Path.trans_apply, bf]; split_ifs <;> rfl
  have hβK : ∀ t, β t ∈ K := fun t => by
    rw [hβ, bf]
    split_ifs with ht
    · rw [h1 _ (rd_mem (by norm_num) (by norm_num) hu ⟨2 * t, by linarith [t.2.1], by linarith⟩), rd]
      exact ⟨_, ⟨by nlinarith [t.2.1], by linarith⟩, rfl⟩
    · have ht' := not_le.1 ht
      rw [rfun, ite_eq_right (by linarith), h3, wd, huc]
      exact ⟨_, hr1 _ (by linarith) (by linarith [t.2.2]), rfl⟩
  refine (cls_iff β hβ).2 ((short_line (U := ({0} : Set ℂ)ᶜ) (ρ := ed {0}) hK (fun z hz h => ?_) (M := 2) (fun z hz => ?_) hβK).mono ?_)
  · have := hKn z hz; rw [mem_singleton_iff.1 h, norm_zero] at this; norm_num at this
  · have := hKn z hz
    rw [ed, infDist_singleton, dist_zero_right, inv_le_comm₀ (by linarith) two_pos]; linarith
  · have hx := hβK 0; have hy := hβK 1
    rw [β.source] at hx; rw [β.target] at hy
    obtain ⟨r, hr, hr'⟩ := hx
    obtain ⟨s, hs, hs'⟩ := hy
    simp only at hr' hs'
    rw [← hr', ← hs', ← sub_mul, norm_mul, hu, mul_one, ← ofReal_sub, norm_real, Real.norm_eq_abs]
    have : |s - r| ≤ 5 / 2 := by rw [abs_le]; constructor <;> linarith [hr.1, hr.2, hs.1, hs.2]
    linarith

/-! ## The start: satellite components -/

lemma marks_finite (n : ℕ) (B : ℕ → ℂ → ℂ) : (Sys.marks n B).Finite := by
  refine ((Finset.range n).finite_toSet.image fun i => B i 0).subset ?_
  rintro _ ⟨i, hi, rfl⟩; exact ⟨i, by simpa using hi, rfl⟩

lemma CenterCoord.basins (h : CenterCoord) : CenterBasins := fun c n hc => by
  obtain ⟨B, hB⟩ := h c n hc
  exact ⟨B, fun i hi => ⟨⟨(hB.chart i hi).diff, (hB.chart i hi).inj', hB.img i hi, hB.zero i hi⟩, fun z hz => hB.dyn i hi z (ball_subset_closedBall hz)⟩⟩

/-- **At the center of `H⁻`** (Section 10.5): from the admissible length to the `W⁻`-length -/
lemma start_sat (hH : Cusp.HempelBound) (hco : CenterCoord) {c : ℂ} {n : ℕ} (hc : IsCycle c n 0 0)
    (ht : ∃ i, 0 < i ∧ i < n ∧ (closure (basin c 0) ∩ closure (basin c i)).Nonempty) {B : ℕ → ℂ → ℂ} (hB : Coord c n B) {Y : ℂ → ℂ → ℂ} {ϑ d : ℝ}
    {u : ℂ} (hu : ‖u‖ = 1) {x y : ℂ} {β : Path x y} (hβ : ∀ t, β t = bf Y c ϑ d (B 0) u t) {K : ℝ} (hK : 0 ≤ K)
    (h : ShortA (Sys.marks n B)ᶜ (Adm c n B) (Cusp.lam (Sys.marks n B)ᶜ) β K) :
    Cls (Sys.marks n B)ᶜ (ed (Sys.marks n B)) (bf Y c ϑ d (B 0) u) ((A0 + 8) * Real.exp (2 * K)) := by
  have hn := hc.pos
  obtain ⟨γ, h1, h2, -, h3⟩ := h
  have hW0 : B 0 0 ∈ Sys.marks n B := ⟨0, hn, rfl⟩
  have H0 : RiemannMap (B 0) (basin c 0) 0 := ⟨(hB.chart 0 hn).diff, (hB.chart 0 hn).inj', hB.img 0 hn, hB.zero 0 hn⟩
  have hst : St (Sys.marks n B) 8 (γ.extend 0) := by
    have e : γ.extend 0 = B 0 (((1 / 2 : ℝ) : ℂ) * u) := by
      rw [γ.extend_zero, ← β.source, hβ, bf, ite_eq_left (by norm_num), Icc.coe_zero, mul_zero, rd_zero]
    rw [e]
    refine start_bound (hB.chart 0 hn).diff (hB.chart 0 hn).inj' hW0 ?_ ?_ (by rw [norm_mul, hu, norm_real]; norm_num)
    · rintro m hm ⟨i, hi, h4⟩
      by_cases hi0 : i = 0
      · subst hi0; exact (hB.chart 0 hn).inj' hm (mem_ball_self one_pos) h4
      · exact absurd ⟨0, mem_ball_self one_pos, h4.symm⟩ (disjoint_left.1 (hB.disj 0 hn i hi (Ne.symm hi0)) ⟨m, hm, rfl⟩)
    · obtain ⟨i, hi0, hin, h4⟩ := lemma_6_1a hco.basins hc ht
      rw [H0.rad_eq] at h4
      refine ⟨B i 0, ⟨i, hin, rfl⟩, fun h5 => ?_, by rw [hB.zero 0 hn, Function.iterate_zero, id, sub_zero, hB.zero i hin]; exact h4.le⟩
      exact disjoint_left.1 (hB.disj i hin 0 hn (by omega)) ⟨0, mem_ball_self one_pos, rfl⟩ ⟨0, mem_ball_self one_pos, h5.symm⟩
  exact (cls_iff β hβ).2 ⟨γ, h1, h2, W_length hH (marks_finite n B) ⟨_, hW0⟩ (by norm_num) h1 (fun t => extend_mem (U := (Sys.marks n B)ᶜ) h2.right t)
    hst hK h3⟩

end MLC.Centers
end
