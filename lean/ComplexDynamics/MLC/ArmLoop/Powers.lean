/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.ArmLoop.Lifting

@[expose] public section

/-! # ArmLoop, Powers

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section PartS

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ComplexConjugate ENNReal

namespace MLC.ArmLoop
open MLC.Cusp MLC.Center MLC.LoopLength
namespace Rays
variable {C p : ℝ} {G : Rays C p}

/-- `P_l`, the component of `F^{-l}(P₀)` that contains `w₁` -/
noncomputable def Pl (G : Rays C p) (a b : ℝ) (l : ℕ) : Set ℂ := connectedComponentIn ((f G.c)^[l * G.n] ⁻¹' G.P₀ a b) (G.w 1)

/-- The parametrization of the closed piece `P_l`: `F^l (g_l z) = g (z^{2^l})`. -/
structure IsPl (G : Rays C p) (a b : ℝ) (g : ℂ → ℂ) (l : ℕ) (gl H : ℂ → ℂ) : Prop where
  cont : ContinuousOn gl (closedBall 0 1)
  inj : InjOn gl (closedBall 0 1)
  zero : gl 0 = G.w 1
  model : ∀ z : ℂ, ‖z‖ ≤ 1 → (f G.c)^[l * G.n] (gl z) = g (z ^ 2 ^ l)
  int : gl '' ball 0 1 = G.Pl a b l
  bd : gl '' sphere 0 1 = frontier (G.Pl a b l)
  closed : gl '' closedBall 0 1 = closure (G.Pl a b l)
  bdd : Bornology.IsBounded (G.Pl a b l)
  opn : IsOpen (G.Pl a b l)
  conn : IsConnected (G.Pl a b l)
  basin : G.β 1 '' ball 0 1 ⊆ G.Pl a b l
  W : G.W ∩ G.Pl a b l = {G.w 1}
  /-- the logarithmic parametrization -/
  Hc : ContinuousOn H Hr
  HF : ∀ y ∈ Hr, (f G.c)^[l * G.n] (H y) = g (exp (-y))
  HY : ∀ y ∈ Hr, H y ∈ (G.Wm (l * G.n))ᶜ
  Hgl : ∀ y ∈ Hr, H y = gl (exp (-y / 2 ^ l))

lemma exists_pow_log (l : ℕ) {z : ℂ} (hz : z ≠ 0) (hz1 : ‖z‖ ≤ 1) :
    -(2 ^ l * Complex.log z) ∈ Hr ∧ exp (- -(2 ^ l * Complex.log z) / 2 ^ l) = z ∧ exp (- -(2 ^ l * Complex.log z)) = z ^ 2 ^ l := by
  have hM : (2 : ℂ) ^ l ≠ 0 := pow_ne_zero _ two_ne_zero
  refine ⟨?_, ?_, ?_⟩
  · rw [Hr, mem_ofPred_eq, show (2 : ℂ) ^ l = ((2 ^ l : ℝ) : ℂ) by push_cast; rfl, neg_re, re_ofReal_mul, Complex.log_re]
    have := Real.log_nonpos (norm_nonneg z) hz1
    have h2 : (0 : ℝ) < 2 ^ l := by positivity
    nlinarith
  · rw [neg_neg, mul_div_cancel_left₀ _ hM, Complex.exp_log hz]
  · rw [neg_neg, show (2 : ℂ) ^ l * Complex.log z = ((2 ^ l : ℕ) : ℂ) * Complex.log z by push_cast; rfl, exp_natCast_mul, Complex.exp_log hz]

lemma punct_conn : IsPreconnected (ball (0 : ℂ) 1 \ {0}) := by
  have e : ball (0 : ℂ) 1 \ {0} = (fun y : ℂ => exp (-y)) '' {y : ℂ | 0 < y.re} := by
    ext z; constructor
    · rintro ⟨h1, h2⟩
      refine ⟨-Complex.log z, ?_, by simp only [neg_neg]; exact Complex.exp_log h2⟩
      rw [mem_ofPred_eq, neg_re, Complex.log_re, neg_pos]
      exact Real.log_neg (norm_pos_iff.2 h2) (mem_ball_zero_iff.1 h1)
    · rintro ⟨y, hy, rfl⟩
      exact ⟨by rw [mem_ball_zero_iff, norm_exp_neg, Real.exp_lt_one_iff]; have : 0 < y.re := hy; linarith, exp_ne_zero _⟩
  rw [e]
  exact (convex_halfSpace_re_gt 0).isPreconnected.image _ (by fun_prop)

/-- the continuity of the parametrization -/
lemma gl_cont {l : ℕ} {H gl β : ℂ → ℂ} {w : ℂ} (hHc : ContinuousOn H Hr) (hgH : ∀ y ∈ Hr, H y = gl (exp (-y / 2 ^ l)))
    (hβ : ContinuousOn β (closedBall 0 1)) (hβ0 : β 0 = w) (hgl0 : gl 0 = w) {ρ : ℝ} (hρ0 : 0 < ρ) (hρ1 : ρ ≤ 1) {Λ : ℂ → ℂ} (hΛ : ContinuousOn Λ (ball 0 ρ))
    (hHρ : ∀ y ∈ Hr, exp (-y) ∈ ball (0 : ℂ) ρ → ‖exp ((-y + Λ (exp (-y))) / 2 ^ l)‖ < 1 ∧ H y = β (exp ((-y + Λ (exp (-y))) / 2 ^ l))) :
    ContinuousOn gl (closedBall 0 1) := by
  have hM : (2 : ℂ) ^ l ≠ 0 := pow_ne_zero _ two_ne_zero
  have hMr : (0 : ℝ) < 2 ^ l := by positivity
  intro z₀ hz₀
  have hz₀1 := mem_closedBall_zero_iff.1 hz₀
  rcases eq_or_ne z₀ 0 with rfl | h0
  · -- near `0` the map is `β (z exp (Λ (z^N) / N))`
    refine ContinuousAt.continuousWithinAt ?_
    set k : ℂ → ℂ := fun z => z * exp (Λ (z ^ 2 ^ l) / 2 ^ l) with hk
    have hk0 : k 0 = 0 := by simp [hk]
    have hpow : ∀ z : ℂ, ‖z‖ < ρ → z ^ 2 ^ l ∈ ball (0 : ℂ) ρ := fun z hz => by
      rw [mem_ball_zero_iff, norm_pow]
      exact (pow_le_of_le_one (norm_nonneg _) (by linarith) (by positivity)).trans_lt hz
    have hkc : ContinuousAt k 0 := by
      have h1 : ContinuousAt Λ ((0 : ℂ) ^ 2 ^ l) := hΛ.continuousAt (isOpen_ball.mem_nhds (hpow 0 (by simpa using hρ0)))
      exact continuousAt_id.mul ((ContinuousAt.comp (f := fun z : ℂ => z ^ 2 ^ l) h1 (by fun_prop)).div_const _).cexp
    have hβk : ContinuousAt (fun z => β (k z)) 0 := by
      have h1 : ContinuousAt β (k 0) := by rw [hk0]; exact hβ.continuousAt (closedBall_mem_nhds _ one_pos)
      exact h1.comp hkc
    refine hβk.congr ?_
    filter_upwards [ball_mem_nhds (0 : ℂ) hρ0] with z hz
    have hz1 := mem_ball_zero_iff.1 hz
    rcases eq_or_ne z 0 with rfl | hz0
    · rw [hk0, hβ0, hgl0]
    · obtain ⟨h1, h2, h3⟩ := exists_pow_log l hz0 (by linarith : ‖z‖ ≤ 1)
      have h4 := (hHρ _ h1 (by rw [h3]; exact hpow z hz1)).2
      rw [hgH _ h1, h2, h3, neg_neg, add_div, mul_div_cancel_left₀ _ hM, exp_add, Complex.exp_log hz0] at h4
      exact h4.symm
  · -- a local logarithm
    set L : ℂ → ℂ := fun z => -(2 ^ l * (Complex.log z₀ + Complex.log (z / z₀))) with hL
    have hLc : ContinuousAt L z₀ := by
      have h1 : ContinuousAt (fun z : ℂ => Complex.log (z / z₀)) z₀ :=
        ContinuousAt.clog (by fun_prop) (by rw [div_self h0]; exact one_mem_slitPlane)
      exact (continuousAt_const.mul (continuousAt_const.add h1)).neg
    have hLe : ∀ z : ℂ, z ≠ 0 → exp (-L z / 2 ^ l) = z := fun z hz => by
      rw [hL]; simp only
      rw [neg_neg, mul_div_cancel_left₀ _ hM, exp_add, Complex.exp_log h0, Complex.exp_log (div_ne_zero hz h0)]; field_simp
    have hLH : ∀ z : ℂ, z ≠ 0 → ‖z‖ ≤ 1 → L z ∈ Hr := fun z hz hz1 => by
      rw [Hr, mem_ofPred_eq, hL]; simp only
      rw [show (2 : ℂ) ^ l = ((2 ^ l : ℝ) : ℂ) by push_cast; rfl, neg_re, re_ofReal_mul, add_re, Complex.log_re, Complex.log_re, norm_div,
        Real.log_div (norm_ne_zero_iff.2 hz) (norm_ne_zero_iff.2 h0)]
      have := Real.log_nonpos (norm_nonneg z) hz1
      nlinarith
    have hev : ∀ᶠ z in 𝓝[closedBall 0 1] z₀, z ≠ 0 ∧ ‖z‖ ≤ 1 := by
      filter_upwards [nhdsWithin_le_nhds (isOpen_ne.mem_nhds h0), self_mem_nhdsWithin] with z h1 h2 using ⟨h1, mem_closedBall_zero_iff.1 h2⟩
    have h1 : Tendsto L (𝓝[closedBall 0 1] z₀) (𝓝[Hr] (L z₀)) :=
      tendsto_nhdsWithin_iff.2 ⟨hLc.tendsto.mono_left nhdsWithin_le_nhds, hev.mono fun z hz => hLH z hz.1 hz.2⟩
    have h2 := (hHc _ (hLH z₀ h0 hz₀1)).tendsto.comp h1
    rw [hgH _ (hLH z₀ h0 hz₀1), hLe z₀ h0] at h2
    refine Tendsto.congr' ?_ h2
    filter_upwards [hev] with z hz
    simp only [Function.comp]
    rw [hgH _ (hLH z hz.1 hz.2), hLe z hz.1]

/-- lifts of open maps are open -/
lemma open_lift {q H h : ℂ → ℂ} (hq : Continuous q) {O : Set ℂ} (hO : IsOpen O) (hH : ContinuousOn H O) (hloc : ∀ y ∈ O, ∃ V, IsOpen V ∧ H y ∈ V ∧ InjOn q V)
    (he : ∀ y ∈ O, q (H y) = h y) (hh : ∀ s ⊆ O, IsOpen s → IsOpen (h '' s)) : IsOpen (H '' O) := by
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨y, hy, rfl⟩
  obtain ⟨V, hV, hyV, hVi⟩ := hloc y hy
  have hN := hH.isOpen_inter_preimage hO hV
  have hM := hh _ inter_subset_left hN
  filter_upwards [hV.mem_nhds hyV, (hM.preimage hq).mem_nhds (mem_preimage.2 (mem_image_of_mem h (show y ∈ O ∩ H ⁻¹' V from ⟨hy, hyV⟩) |> fun k => by rw [he y hy]; exact k))] with x hx hx'
  obtain ⟨y', ⟨h1, h2⟩, h3⟩ := hx'
  exact ⟨y', h1, hVi h2 hx (by rw [he y' h1, h3])⟩

lemma cont_iter (G : Rays C p) (m : ℕ) : Continuous (f G.c)^[m] := by
  have : Continuous (f G.c) := by unfold f; fun_prop
  exact this.iterate m

/-- **[Jas26b, Lemma 11.5], first part.** -/
theorem exists_Pl (hU : Uniformization) (hP : G.Portrait) {a b : ℝ} (hc : G.Cons 1 a b) (hw : G.w 1 ∈ G.Sec a b) {g : ℂ → ℂ} (hg : G.IsCap a b g)
    (l : ℕ) : ∃ gl H, G.IsPl a b g l gl H := by
  classical
  obtain ⟨h114, hWP⟩ := lemma_11_4 hP hc hw
  have hgW : ∀ ζ : ℂ, ‖ζ‖ ≤ 1 → ζ ≠ 0 → g ζ ∈ G.Wᶜ := fun ζ h1 h0 hm => by
    rcases lt_or_eq_of_le h1 with h | h
    · have h2 : g ζ ∈ G.W ∩ G.P₀ a b := ⟨hm, by rw [← hg.ball]; exact ⟨ζ, mem_ball_zero_iff.2 h, rfl⟩⟩
      rw [hWP, mem_singleton_iff, ← hg.zero] at h2
      exact h0 (hg.inj (mem_closedBall_zero_iff.2 h1) (by simp) h2)
    · have h2 : g ζ ∈ g '' Metric.sphere 0 1 := ⟨ζ, mem_sphere_zero_iff_norm.2 h, rfl⟩
      rw [hg.sphere] at h2
      obtain ⟨s, hs, θ, -, -, h3⟩ := h2
      exact G.ψ_W (one_le_exp (ray_Hr hs.1 θ)) (h3 ▸ hm)
  obtain ⟨H, hHc, hHF, hHY, hHi, ρ, hρ0, hρ1, Λ, hΛ, hHρ⟩ := exists_lift hU hg.cont hg.inj hg.diff hg.zero hgW l
  set q := (f G.c)^[l * G.n] with hq
  have hM : (2 : ℂ) ^ l ≠ 0 := pow_ne_zero _ two_ne_zero
  set gl : ℂ → ℂ := fun z => if z = 0 then G.w 1 else H (-(2 ^ l * Complex.log z)) with hgl
  have gl0 : gl 0 = G.w 1 := by simp [hgl]
  have gl1 : ∀ z : ℂ, z ≠ 0 → gl z = H (-(2 ^ l * Complex.log z)) := fun z hz => by simp [hgl, hz]
  have hHgl : ∀ y ∈ Hr, H y = gl (exp (-y / 2 ^ l)) := fun y hy => by
    have h1 : ‖exp (-y / 2 ^ l)‖ ≤ 1 := by
      have : exp (-y / 2 ^ l) ^ 2 ^ l = exp (-y) := by rw [← exp_natCast_mul]; congr 1; push_cast; field_simp
      have h2 := exp_Hr hy
      rw [← this, norm_pow] at h2
      exact (pow_le_one_iff_of_nonneg (norm_nonneg _) (by positivity)).1 h2
    obtain ⟨k1, k2, -⟩ := exists_pow_log l (exp_ne_zero (-y / 2 ^ l)) h1
    rw [gl1 _ (exp_ne_zero _)]; exact ((hHi y hy _ k1).2 k2.symm)
  have hwm : G.w 1 ∈ G.Wm (l * G.n) := G.W_sub _ ⟨1, rfl⟩
  have hglY : ∀ z : ℂ, z ≠ 0 → ‖z‖ ≤ 1 → gl z ∈ (G.Wm (l * G.n))ᶜ := fun z hz hz1 => by rw [gl1 z hz]; exact hHY _ (exists_pow_log l hz hz1).1
  have hglc : ContinuousOn gl (closedBall 0 1) := gl_cont hHc hHgl (G.β_cont 1) (G.β_zero 1) gl0 hρ0 hρ1 hΛ hHρ
  have hgli : InjOn gl (closedBall 0 1) := fun x hx y hy h => by
    have hx1 := mem_closedBall_zero_iff.1 hx
    have hy1 := mem_closedBall_zero_iff.1 hy
    rcases eq_or_ne x 0 with rfl | hx0 <;> rcases eq_or_ne y 0 with rfl | hy0
    · rfl
    · exact absurd hwm (by rw [← gl0, h]; exact hglY y hy0 hy1)
    · exact absurd hwm (by rw [← gl0, ← h]; exact hglY x hx0 hx1)
    · obtain ⟨k1, k2, -⟩ := exists_pow_log l hx0 hx1
      obtain ⟨k3, k4, -⟩ := exists_pow_log l hy0 hy1
      rw [gl1 x hx0, gl1 y hy0, hHi _ k1 _ k3, k2, k4] at h; exact h
  have hqw : q (G.w 1) = G.w 1 := by
    rw [hq, G.iter_w, G.w_eq]; exact ⟨l, by push_cast; ring⟩
  have hmodel : ∀ z : ℂ, ‖z‖ ≤ 1 → q (gl z) = g (z ^ 2 ^ l) := fun z hz => by
    rcases eq_or_ne z 0 with rfl | hz0
    · rw [gl0, hqw, zero_pow (by positivity), hg.zero]
    · obtain ⟨k1, -, k3⟩ := exists_pow_log l hz0 hz
      rw [gl1 z hz0, hHF _ k1, k3]
  have hqc : Continuous q := G.cont_iter _
  have hP0 : ∀ z : ℂ, ‖z‖ ≤ 1 → (q (gl z) ∈ G.P₀ a b ↔ ‖z‖ < 1) := fun z hz => by
    have hzp : ‖z ^ 2 ^ l‖ ≤ 1 := by rw [norm_pow]; exact pow_le_one₀ (norm_nonneg _) hz
    rw [hmodel z hz, ← hg.ball]
    refine ⟨fun h => ?_, fun h => ⟨_, by rw [mem_ball_zero_iff, norm_pow]; exact pow_lt_one₀ (norm_nonneg _) h (by positivity), rfl⟩⟩
    obtain ⟨x, hx, hxe⟩ := h
    have h1 := hg.inj (ball_subset_closedBall hx) (mem_closedBall_zero_iff.2 hzp) hxe
    rw [h1, mem_ball_zero_iff, norm_pow] at hx
    exact (pow_lt_one_iff_of_nonneg (norm_nonneg _) (by positivity)).1 hx
  -- the open set `O = P_l \ {w₁}`
  set O := H '' {y : ℂ | 0 < y.re} with hO
  have hOgl : O = gl '' (ball 0 1 \ {0}) := by
    ext x; constructor
    · rintro ⟨y, hy, rfl⟩
      have hy' : 0 < y.re := hy
      refine ⟨exp (-y / 2 ^ l), ⟨?_, exp_ne_zero _⟩, (hHgl y hy'.le).symm⟩
      rw [mem_ball_zero_iff, norm_exp, Real.exp_lt_one_iff, show (-y / 2 ^ l : ℂ) = ((1 / 2 ^ l : ℝ) : ℂ) * -y by push_cast; ring, re_ofReal_mul, neg_re]
      have : (0 : ℝ) < 1 / 2 ^ l := by positivity
      nlinarith
    · rintro ⟨z, ⟨hz, hz0⟩, rfl⟩
      have hz1 := mem_ball_zero_iff.1 hz
      refine ⟨_, ?_, (gl1 z hz0).symm⟩
      rw [mem_ofPred_eq, show (2 : ℂ) ^ l = ((2 ^ l : ℝ) : ℂ) by push_cast; rfl, neg_re, re_ofReal_mul, Complex.log_re]
      have := Real.log_neg (norm_pos_iff.2 hz0) hz1
      have h2 : (0 : ℝ) < 2 ^ l := by positivity
      nlinarith
  obtain ⟨PY, hPY⟩ := G.exists_Y hU (l * G.n)
  have hsubH : {y : ℂ | 0 < y.re} ⊆ Hr := fun y hy => show 0 ≤ y.re from le_of_lt hy
  have hOo : IsOpen O := by
    refine open_lift hqc (isOpen_lt continuous_const continuous_re) (hHc.mono hsubH) (fun y hy => G.iter_inj_near _ hPY (hHY y (hsubH hy)))
      (fun y hy => hHF y (hsubH hy)) (fun s hs hso => ?_)
    have e : (fun y : ℂ => g (exp (-y))) '' s = g '' (exp '' (Neg.neg '' s)) := by rw [image_image, image_image]
    rw [e]
    refine open_of_inj hg.diff (hg.inj.mono ball_subset_closedBall) ?_ (Complex.isOpenMap_exp _ ((Homeomorph.neg ℂ).isOpenMap _ hso))
    rintro _ ⟨_, ⟨y, hy, rfl⟩, rfl⟩
    rw [mem_ball_zero_iff, norm_exp_neg, Real.exp_lt_one_iff]
    have : 0 < y.re := hs hy
    linarith
  have hballO : gl '' ball 0 1 = O ∪ {G.w 1} := by
    have e1 : ({G.w 1} : Set ℂ) = gl '' {0} := by rw [image_singleton, gl0]
    have e2 : ball (0 : ℂ) 1 = (ball 0 1 \ {0}) ∪ {0} := by ext z; by_cases h : z = 0 <;> simp [h]
    rw [hOgl, e1, ← image_union, ← e2]
  have hKc : IsCompact (gl '' closedBall 0 1) := (isCompact_closedBall 0 1).image_of_continuousOn hglc
  have hclos : ∀ x, x ∈ closure (gl '' ball 0 1) → q x ∈ G.P₀ a b → x ∈ gl '' ball 0 1 := fun x hx hqx => by
    obtain ⟨z, hz, rfl⟩ := closure_minimal (image_mono ball_subset_closedBall) hKc.isClosed hx
    exact ⟨z, mem_ball_zero_iff.2 ((hP0 z (mem_closedBall_zero_iff.1 hz)).1 hqx), rfl⟩
  have hqβ : ∀ x : ℂ, ‖x‖ < 1 → q (G.β 1 x) ∈ G.P₀ a b := fun x hx => by
    rw [hq, G.F_iter l 1 hx.le]
    exact h114 ⟨_, by rw [mem_ball_zero_iff, norm_pow]; exact pow_lt_one₀ (norm_nonneg _) hx (by positivity), rfl⟩
  -- `D₁ ⊂ P_l`
  have hβO : G.β 1 '' (ball 0 1 \ {0}) ⊆ O := by
    refine sub_of_frontier (punct_conn.image _ ((G.β_cont 1).mono fun x hx => ball_subset_closedBall hx.1)) hOo ?_ ?_
    · set y : ℂ := ((max 0 (-Real.log ρ) + 1 : ℝ) : ℂ) with hy
      have hy0 : 0 < y.re := by rw [hy, ofReal_re]; positivity
      have hyρ : exp (-y) ∈ ball (0 : ℂ) ρ := by
        rw [mem_ball_zero_iff, norm_exp_neg, ← Real.lt_log_iff_exp_lt hρ0, hy, ofReal_re]
        linarith [le_max_right 0 (-Real.log ρ)]
      obtain ⟨h1, h2⟩ := hHρ y hy0.le hyρ
      exact ⟨H y, ⟨_, ⟨mem_ball_zero_iff.2 h1, exp_ne_zero _⟩, h2.symm⟩, y, hy0, rfl⟩
    · rintro _ ⟨x, ⟨hx, hx0⟩, rfl⟩ hf
      have hx1 := mem_ball_zero_iff.1 hx
      have h1 := hclos _ (closure_mono (by rw [hballO]; exact subset_union_left) hf.1) (hqβ x hx1)
      rw [hballO] at h1
      rcases h1 with h1 | h1
      · exact hf.2 (by rwa [hOo.interior_eq])
      · rw [mem_singleton_iff, ← G.β_zero 1] at h1
        exact hx0 (G.β_inj 1 (ball_subset_closedBall hx) (by simp) h1)
  have hβU : G.β 1 '' ball 0 1 ⊆ gl '' ball 0 1 := by
    rintro _ ⟨x, hx, rfl⟩
    rw [hballO]
    rcases eq_or_ne x 0 with rfl | h0
    · right; exact G.β_zero 1
    · left; exact hβO ⟨x, ⟨hx, h0⟩, rfl⟩
  have hUo : IsOpen (gl '' ball 0 1) := by
    have e : gl '' ball 0 1 = O ∪ G.β 1 '' ball 0 1 := by
      refine Subset.antisymm ?_ (union_subset (by rw [hballO]; exact subset_union_left) hβU)
      rw [hballO]; exact union_subset_union_right _ (by rintro _ rfl; exact ⟨0, by simp, G.β_zero 1⟩)
    rw [e]; exact hOo.union (open_of_inj (G.β_diff 1) ((G.β_inj 1).mono ball_subset_closedBall) subset_rfl isOpen_ball)
  have hw1 : G.w 1 ∈ gl '' ball 0 1 := ⟨0, by simp, gl0⟩
  have hwq : G.w 1 ∈ q ⁻¹' G.P₀ a b := by rw [mem_preimage, hqw]; exact h114 ⟨0, by simp, G.β_zero 1⟩
  have hUconn : IsPreconnected (gl '' ball 0 1) := (convex_ball 0 1).isPreconnected.image _ (hglc.mono ball_subset_closedBall)
  have hPlq : ∀ x ∈ G.Pl a b l, q x ∈ G.P₀ a b := fun x hx => (connectedComponentIn_subset _ _ hx : x ∈ q ⁻¹' G.P₀ a b)
  have hball : gl '' ball 0 1 = G.Pl a b l := by
    refine Subset.antisymm (hUconn.subset_connectedComponentIn hw1 ?_) (sub_of_frontier isPreconnected_connectedComponentIn hUo
      ⟨G.w 1, mem_connectedComponentIn hwq, hw1⟩ fun x hx hf => ?_)
    · rintro _ ⟨z, hz, rfl⟩
      exact (hP0 z (mem_closedBall_zero_iff.1 (ball_subset_closedBall hz))).2 (mem_ball_zero_iff.1 hz)
    · exact hf.2 (by rw [hUo.interior_eq]; exact hclos x hf.1 (hPlq x hx))
  have hclosed : gl '' closedBall 0 1 = closure (G.Pl a b l) := by
    rw [← hball]
    refine Subset.antisymm ?_ (closure_minimal (image_mono ball_subset_closedBall) hKc.isClosed)
    have h1 : ContinuousOn gl (closure (ball 0 1)) := by rw [closure_ball (0 : ℂ) one_ne_zero]; exact hglc
    have h2 := h1.image_closure
    rw [closure_ball (0 : ℂ) one_ne_zero] at h2
    exact h2
  have hsph : gl '' Metric.sphere 0 1 = frontier (G.Pl a b l) := by
    rw [frontier, ← hball, hUo.interior_eq, hball, ← hclosed, ← hball, ← hgli.image_sdiff_subset ball_subset_closedBall, closedBall_sdiff_ball]
  refine ⟨gl, H, hglc, hgli, gl0, hmodel, hball, hsph, hclosed, ?_, by rw [← hball]; exact hUo,
    ⟨⟨G.w 1, by rw [← hball]; exact hw1⟩, by rw [← hball]; exact hUconn⟩, by rw [← hball]; exact hβU, ?_, hHc, hHF, hHY, hHgl⟩
  · rw [← hball]; exact hKc.isBounded.subset (image_mono ball_subset_closedBall)
  · refine Subset.antisymm ?_ (by rintro _ rfl; exact ⟨⟨1, rfl⟩, by rw [← hball]; exact hw1⟩)
    rintro _ ⟨⟨i, rfl⟩, hi⟩
    have h1 : q (G.w i) ∈ G.P₀ a b := hPlq _ hi
    have h2 : q (G.w i) = G.w i := by rw [hq, G.iter_w, G.w_eq]; exact ⟨l, by push_cast; ring⟩
    rw [← hWP]; exact ⟨⟨i, rfl⟩, by rw [← h2]; exact h1⟩

end Rays
end MLC.ArmLoop

end PartS
