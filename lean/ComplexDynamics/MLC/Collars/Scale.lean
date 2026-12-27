/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Collars.Flow

@[expose] public section

/-! # Collars, Scale

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.Near
open Cyc (E)

/-! ## Limits of bounded holomorphic functions along an ultrafilter -/

lemma taylor_two {G : ℂ → ℂ} {a : ℂ} {ρ S : ℝ} (hG : DifferentiableOn ℂ G (ball a ρ)) (hS : ∀ z ∈ ball a ρ, ‖G z‖ ≤ S) (hρ : 0 < ρ) :
    ‖deriv G a‖ ≤ 2 * S / ρ ∧ ∀ z ∈ ball a ρ, ‖G z - G a - (z - a) * deriv G a‖ ≤ 2 * (2 * S / ρ) / ρ * ‖z - a‖ ^ 2 := by
  have hU : ball a ρ ∈ 𝓝 a := ball_mem_nhds a hρ
  have hD : DifferentiableOn ℂ (dslope G a) (ball a ρ) := (differentiableOn_dslope hU).2 hG
  have h1 : ∀ z ∈ ball a ρ, z ≠ a → ‖dslope G a z‖ ≤ 2 * S / ρ := fun z hz hza => by
    rw [dslope_of_ne _ hza, slope_def_field, norm_div, div_le_iff₀ (norm_pos_iff.2 (sub_ne_zero.2 hza))]
    exact osc hG hS hz
  have h2 : ‖dslope G a a‖ ≤ 2 * S / ρ := by
    have hc : ContinuousAt (dslope G a) a := (hD.differentiableAt hU).continuousAt
    refine le_of_tendsto (hc.tendsto.mono_left nhdsWithin_le_nhds : Tendsto _ (𝓝[≠] a) _).norm ?_
    filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds hU] with z hz hz' using h1 z hz' hz
  have h3 : ∀ z ∈ ball a ρ, ‖dslope G a z‖ ≤ 2 * S / ρ := fun z hz => by
    by_cases h : z = a
    · rw [h]; exact h2
    · exact h1 z hz h
  refine ⟨by rwa [dslope_same] at h2, fun z hz => ?_⟩
  have h4 := osc hD h3 hz
  have h5 : G z - G a - (z - a) * deriv G a = (z - a) * (dslope G a z - dslope G a a) := by
    rw [mul_sub, dslope_same, ← smul_eq_mul (z - a) (dslope G a z), sub_smul_dslope]
  rw [h5, norm_mul]
  calc _ ≤ ‖z - a‖ * (2 * (2 * S / ρ) / ρ * ‖z - a‖) := by gcongr
    _ = _ := by ring

lemma ultra_lim {ι : Type*} (𝓤 : Ultrafilter ι) {u : ι → ℂ} {S : ℝ} (h : ∀ᶠ n in 𝓤, ‖u n‖ ≤ S) :
    ∃ v, Tendsto u 𝓤 (𝓝 v) := by
  obtain ⟨v, -, hv⟩ := (isCompact_closedBall (0 : ℂ) S).ultrafilter_le_nhds' (𝓤.map u)
    (show ∀ᶠ n in 𝓤, u n ∈ closedBall (0 : ℂ) S by filter_upwards [h] with n hn; simpa using hn)
  exact ⟨v, hv⟩

lemma ultra_diff {ι : Type*} (𝓤 : Ultrafilter ι) {g : ι → ℂ → ℂ} {G : ℂ → ℂ} {a : ℂ} {ρ S : ℝ} (hρ : 0 < ρ)
    (hg : ∀ᶠ n in 𝓤, DifferentiableOn ℂ (g n) (ball a ρ) ∧ ∀ z ∈ ball a ρ, ‖g n z‖ ≤ S)
    (hG : ∀ z ∈ ball a ρ, Tendsto (fun n => g n z) 𝓤 (𝓝 (G z))) : DifferentiableAt ℂ G a := by
  obtain ⟨D, hD⟩ := ultra_lim 𝓤 (u := fun n => deriv (g n) a) (S := 2 * S / ρ)
    (by filter_upwards [hg] with n hn using (taylor_two hn.1 hn.2 hρ).1)
  have h1 : ∀ z ∈ ball a ρ, ‖G z - G a - (z - a) * D‖ ≤ 2 * (2 * S / ρ) / ρ * ‖z - a‖ ^ 2 := fun z hz => by
    refine le_of_tendsto (((hG z hz).sub (hG a (mem_ball_self hρ))).sub (hD.const_mul (z - a))).norm ?_
    filter_upwards [hg] with n hn using (taylor_two hn.1 hn.2 hρ).2 z hz
  refine (HasDerivAt.differentiableAt (f' := D) ?_)
  rw [hasDerivAt_iff_isLittleO]
  have h2 : (fun z => G z - G a - (z - a) • D) =O[𝓝 a] fun z => ‖z - a‖ ^ 2 :=
    Asymptotics.IsBigO.of_bound _ (by
      filter_upwards [ball_mem_nhds a hρ] with z hz
      rw [norm_pow, norm_norm, smul_eq_mul]; exact h1 z hz)
  refine h2.trans_isLittleO ?_
  have h3 : (fun z : ℂ => ‖z - a‖ ^ 2) =o[𝓝 a] fun z => ‖z - a‖ ^ 1 := by
    have h4 : Tendsto (fun z : ℂ => ‖z - a‖) (𝓝 a) (𝓝 0) := by
      have : ContinuousAt (fun z : ℂ => ‖z - a‖) a := by fun_prop
      simpa [ContinuousAt] using this
    exact (Asymptotics.isLittleO_pow_pow (𝕜 := ℝ) one_lt_two).comp_tendsto h4
  simpa using h3.norm_right

/-! ## A real holomorphic function is constant -/

/-- If `G(a) = e^{-a t(a)}` with `t(a)` real on the left half plane, then `t` is constant. -/
lemma real_const {G : ℂ → ℂ} (hG : ∀ a : ℂ, a.re < 0 → DifferentiableAt ℂ G a)
    (h : ∀ a : ℂ, a.re < 0 → ∃ t : ℝ, G a * exp (a * t) = 1) : ∃ t : ℝ, ∀ a : ℂ, a.re < 0 → G a = exp (-(a * t)) := by
  set t : ℂ → ℝ := fun a => -(Real.log (‖G a‖ ^ 2) / 2) / a.re
  have hne : ∀ a : ℂ, a.re < 0 → G a ≠ 0 := fun a ha h0 => by
    obtain ⟨u, hu⟩ := h a ha; rw [h0, zero_mul] at hu; exact zero_ne_one hu
  have key : ∀ a : ℂ, a.re < 0 → G a = exp (-(a * t a)) := fun a ha => by
    obtain ⟨u, hu⟩ := h a ha
    have h1 : G a = exp (-(a * u)) := by rw [exp_neg]; exact eq_inv_of_mul_eq_one_left hu
    have h2 : t a = u := by
      have h3 : ‖G a‖ = Real.exp (-(a.re * u)) := by rw [h1, norm_exp]; simp
      have h4 := ha.ne; simp only [t]; rw [Real.log_pow, h3, Real.log_exp]; push_cast; field_simp
    rw [h2]; exact h1
  -- the derivative in the direction `h`
  have hd : ∀ a : ℂ, a.re < 0 → ∃ q : ℂ, ∀ v : ℂ, ∃ d : ℝ, HasDerivAt (fun r : ℝ => t (a + r * v)) d 0 ∧ (d : ℂ) = v * q := by
    intro a ha
    have ha0 : a ≠ 0 := fun h => by rw [h] at ha; simp at ha
    refine ⟨-(deriv G a / G a + t a) / a, fun v => ?_⟩
    have hline : HasDerivAt (fun r : ℝ => a + r * v) v 0 := by
      simpa using ((hasDerivAt_id' (0 : ℝ)).ofReal_comp.mul_const v).const_add a
    have hGl : HasDerivAt (fun r : ℝ => G (a + r * v)) (deriv G a * v) 0 := by
      have h1 : HasDerivAt G (deriv G a) (a + (0 : ℝ) * v) := by simpa using (hG a ha).hasDerivAt
      exact h1.comp (0 : ℝ) hline
    have hre : HasDerivAt (fun r : ℝ => (a + r * v).re) v.re 0 := by
      have : (fun r : ℝ => (a + r * v).re) = fun r : ℝ => a.re + r * v.re := by funext r; simp
      rw [this]; simpa using ((hasDerivAt_id' (0 : ℝ)).mul_const v.re).const_add a.re
    have e0 : a + ((0 : ℝ) : ℂ) * v = a := by simp
    obtain ⟨d, hdd⟩ : ∃ d, HasDerivAt (fun r : ℝ => t (a + r * v)) d 0 :=
      ⟨_, (((hGl.norm_sq).log (by simpa using hne a ha)).div_const 2).neg.div hre (by simpa using ha.ne)⟩
    refine ⟨d, hdd, ?_⟩
    have h1 : HasDerivAt (fun r : ℝ => exp (-((a + r * v) * t (a + r * v)))) (exp (-(a * t a)) * -(v * t a + a * d)) 0 := by
      have := (hline.mul hdd.ofReal_comp).neg.cexp
      simpa using this
    have h2 : (fun r : ℝ => G (a + r * v)) =ᶠ[𝓝 0] fun r : ℝ => exp (-((a + r * v) * t (a + r * v))) := by
      have h3 : ∀ᶠ r : ℝ in 𝓝 0, (a + r * v).re < 0 :=
        hre.continuousAt.eventually_lt continuousAt_const (by simpa using ha)
      filter_upwards [h3] with r hr using key _ hr
    have h4 := (h1.congr_of_eventuallyEq h2).unique hGl
    rw [← key a ha] at h4
    have h5 := hne a ha
    field_simp
    linear_combination -h4
  have hd0 : ∀ a : ℂ, a.re < 0 → ∀ v : ℂ, HasDerivAt (fun r : ℝ => t (a + r * v)) 0 0 := by
    intro a ha v
    obtain ⟨q, hq⟩ := hd a ha
    obtain ⟨d₁, h1, h2⟩ := hq v
    obtain ⟨d₂, -, h4⟩ := hq (I * v)
    have h5 : (d₂ : ℂ) = I * d₁ := by rw [h4, h2]; ring
    have h6 := congrArg im h5
    simp at h6
    rwa [← h6] at h1
  refine ⟨t (-1), fun a ha => ?_⟩
  rw [key a ha]
  have hseg : ∀ r ∈ Icc (0 : ℝ) 1, ((-1 : ℂ) + r * (a + 1)).re < 0 := fun r hr => by
    have : ((-1 : ℂ) + r * (a + 1)).re = -(1 - r) + r * a.re := by simp; ring
    rw [this]; rcases hr.1.eq_or_lt with h | h
    · rw [← h]; norm_num
    · nlinarith [hr.2]
  have h1 : ∀ r ∈ Icc (0 : ℝ) 1, HasDerivAt (fun r : ℝ => t (-1 + r * (a + 1))) 0 r := fun r hr => by
    have h2 := hd0 _ (hseg r hr) (a + 1)
    have h3 : HasDerivAt (fun u : ℝ => u - r) 1 r := (hasDerivAt_id' r).sub_const r
    have h2' : HasDerivAt (fun u : ℝ => t (-1 + r * (a + 1) + u * (a + 1))) 0 (r - r) := by rwa [sub_self]
    have h4 := HasDerivAt.comp (h₂ := fun u : ℝ => t (-1 + r * (a + 1) + u * (a + 1))) (h := fun u : ℝ => u - r) r h2' h3
    rw [zero_mul] at h4
    refine h4.congr_of_eventuallyEq (Eventually.of_forall fun u => ?_)
    simp only [Function.comp_apply]; congr 1; push_cast; ring
  have h2 := constant_of_has_deriv_right_zero (a := (0 : ℝ)) (b := 1) (f := fun r : ℝ => t (-1 + r * (a + 1)))
    (fun r hr => (h1 r hr).continuousAt.continuousWithinAt)
    (fun r hr => (h1 r ⟨hr.1, hr.2.le⟩).hasDerivWithinAt) 1 ⟨zero_le_one, le_rfl⟩
  simp only [ofReal_one, one_mul, ofReal_zero, zero_mul, add_zero, neg_add_cancel_comm_assoc] at h2
  rw [h2]

namespace Cyc
variable {C Λ : ℝ} {Z : Cyc C Λ} {s : ℂ}

/-- A point of fixed angle and fixed depth, as a function of the multiplier `μ ∈ D`: it moves holomorphically and it escapes. (That
the points of the external rays at depth `> 0` have these properties is [Jas26b, Section 17.2, before Lemma 17.3].) -/
structure Mov (Z : Cyc C Λ) (y : ℂ → ℂ) : Prop where
  diff : ∀ μ : ℂ, ‖μ‖ < 1 → DifferentiableAt ℂ y μ
  esc : ∀ s : ℂ, s.re < Λ → ‖1 + exp s‖ < 1 → ¬ Bornology.IsBounded (range fun m : ℕ => (f (Z.c s))^[m] (y (1 + exp s)))

/-- the images of a moving point move holomorphically and escape -/
lemma one_add_exp_sA {J : ℝ} (hJ : 0 < J) {a : ℂ} (ha : a.re < 0) : 1 + exp (sA J a) = exp (a / J) ∧ ‖1 + exp (sA J a)‖ < 1 := by
  have h1 : 1 + exp (sA J a) = exp (a / J) := by rw [exp_sA hJ ha]; ring
  refine ⟨h1, ?_⟩
  rw [h1, norm_exp, Real.exp_lt_one_iff, div_ofReal_re]; exact div_neg_of_neg_of_pos ha hJ

/-- the point in the chart at `w_i`, as a function of `a`, `μ = e^{a/J}` -/
noncomputable def gA (Z : Cyc C Λ) (J : ℝ) (y : ℂ → ℂ) (i : ℤ) (a : ℂ) : ℂ := Z.chart i (sA J a) (y (exp (a / J)))

lemma w_bdd (hs : s.re < Λ) (i : ℤ) : Bornology.IsBounded (range fun m : ℕ => (f (Z.c s))^[m] (Z.w i s)) := by
  refine orbit_bounded Z.n_pos (R := ‖Z.w i s‖) 0 fun m => ?_
  have h1 : (f (Z.c s))^[Z.n] (Z.w i s) = Z.w i s := by rw [iter_w hs, Z.per]
  rw [Function.iterate_fixed h1]

lemma gA_ne {J : ℝ} (hJ : 0 < J) {y : ℂ → ℂ} (hy : Mov Z y) (i : ℤ) {a : ℂ} (ha : a.re < 0) (hs : (sA J a).re < Λ) :
    Z.gA J y i a ≠ 0 ∧ Z.gA J y i a ≠ 1 := by
  have h1 := hy.esc _ hs (one_add_exp_sA hJ ha).2
  rw [(one_add_exp_sA hJ ha).1] at h1
  have h2 := of_chart (Z := Z) hs i (y (exp (a / J)))
  constructor <;> intro h <;> rw [gA] at h <;> rw [h] at h2 <;> refine h1 ?_
  · rw [mul_zero, add_zero] at h2; rw [← h2]; exact w_bdd hs i
  · rw [mul_one, δ, add_sub_cancel] at h2; rw [← h2]; exact w_bdd hs _

lemma gA_diff {J : ℝ} (hJ : 0 < J) {y : ℂ → ℂ} (hy : Mov Z y) (i : ℤ) {a : ℂ} (ha : a.re < 0) (hs : (sA J a).re < Λ) :
    DifferentiableAt ℂ (Z.gA J y i) a := by
  have h1 : DifferentiableAt ℂ (sA J) a := by
    have h2 : DifferentiableAt ℂ (fun a : ℂ => 1 - exp (a / J)) a := by fun_prop
    exact (h2.clog (one_sub_slit hJ ha)).add_const _
  have h3 : DifferentiableAt ℂ (fun a => y (exp (a / J))) a := by
    have h4 : ‖exp (a / J)‖ < 1 := by have := one_add_exp_sA hJ ha; rw [this.1] at this; exact this.2
    exact DifferentiableAt.comp a (hy.diff _ h4) (by fun_prop)
  have h5 : DifferentiableAt ℂ (fun a => Z.w i (sA J a)) a := DifferentiableAt.comp a (Z.w_diff i _ hs) h1
  have h6 : DifferentiableAt ℂ (fun a => Z.δ i (sA J a)) a := DifferentiableAt.comp a (δ_diff hs i) h1
  exact (h3.sub h5).div h6 (δ_ne hs i)

/-- Schottky's theorem along a chain of `N` disks of radius `ρ`. -/
lemma chain' (hS : Schottky) (K : ℝ) (N : ℕ) : ∃ S : ℝ, ∀ (g : ℂ → ℂ) (x : ℕ → ℂ) (ρ : ℝ), 0 < ρ →
    (∀ j ≤ N, DifferentiableOn ℂ g (ball (x j) ρ) ∧ ∀ z ∈ ball (x j) ρ, g z ≠ 0 ∧ g z ≠ 1) →
    (∀ j < N, ‖x (j + 1) - x j‖ < ρ / 2) → ‖g (x 0)‖ ≤ K → ∀ j ≤ N, ‖g (x j)‖ ≤ S := by
  induction N with
  | zero => exact ⟨K, fun g x ρ _ _ _ h0 j hj => by rw [Nat.le_zero.1 hj]; exact h0⟩
  | succ N ih =>
    obtain ⟨S, hS1⟩ := ih
    obtain ⟨S', hS2⟩ := hS.disk S
    refine ⟨max S S', fun g x ρ hρ hg hx h0 j hj => ?_⟩
    have h1 := hS1 g x ρ hρ (fun j hj => hg j (by omega)) (fun j hj => hx j (by omega)) h0
    rcases Nat.lt_or_ge j (N + 1) with hlt | hge
    · exact (h1 j (by omega)).trans (le_max_left _ _)
    · obtain rfl : j = N + 1 := by omega
      refine le_max_of_le_right (hS2 g (x N) ρ hρ (hg N (by omega)).1 (hg N (by omega)).2 (h1 N le_rfl) _ ?_)
      rw [mem_ball_iff_norm]; exact hx N (by omega)

/-- Schottky's theorem along a segment whose `ρ`-neighborhood lies in the domain. -/
lemma along' (hS : Schottky) (K ρ ℓ : ℝ) (hρ : 0 < ρ) : ∃ S : ℝ, ∀ (g : ℂ → ℂ) (a b : ℂ), ‖b - a‖ ≤ ℓ →
    (∀ x ∈ segment ℝ a b, DifferentiableOn ℂ g (ball x ρ) ∧ ∀ z ∈ ball x ρ, g z ≠ 0 ∧ g z ≠ 1) →
    ‖g a‖ ≤ K → ‖g b‖ ≤ S := by
  obtain ⟨N, hN⟩ := exists_nat_gt (2 * ℓ / ρ)
  obtain ⟨S, h⟩ := chain' hS K (N + 1)
  refine ⟨S, fun g a b hab hg ha => ?_⟩
  have hN0 : (0 : ℝ) < N + 1 := by positivity
  let x : ℕ → ℂ := fun j => a + ((j : ℝ) / (N + 1) : ℝ) • (b - a)
  have hx : ∀ j ≤ N + 1, x j ∈ segment ℝ a b := fun j hj => by
    rw [segment_eq_image']
    refine ⟨(j : ℝ) / (N + 1), ⟨by positivity, ?_⟩, rfl⟩
    rw [div_le_one hN0]; exact_mod_cast hj
  have h1 := h g x ρ hρ (fun j hj => hg _ (hx j hj)) (fun j _ => ?_) (by simpa [x] using ha) (N + 1) le_rfl
  · have : x (N + 1) = b := by
      simp only [x]; push_cast; rw [div_self hN0.ne', one_smul]; ring
    rwa [this] at h1
  · have e : x (j + 1) - x j = ((1 : ℝ) / (N + 1) : ℝ) • (b - a) := by
      simp only [x]; rw [add_sub_add_left_eq_sub, ← sub_smul]; congr 1; push_cast; ring
    rw [e, norm_smul, Real.norm_of_nonneg (by positivity), div_mul_eq_mul_div, one_mul, div_lt_div_iff₀ hN0 (by norm_num)]
    have h2 : 2 * ℓ < N * ρ := by rwa [div_lt_iff₀ hρ] at hN
    nlinarith

/-- local bounds of the moving points, by Schottky's theorem, uniform in the component -/
lemma gA_bound (hS : Schottky) (K : ℝ) {a₀ : ℂ} (ha₀ : a₀.re < 0) : ∃ ρ > 0, ∃ (S J₀ : ℝ), 1 ≤ J₀ ∧ (∀ a ∈ ball a₀ ρ, a.re < 0) ∧
    ∀ (Z : Cyc C Λ), ∀ J, J₀ ≤ J → ∀ y, Mov Z y → ∀ i, ‖Z.gA J y i (-1)‖ ≤ K →
      DifferentiableOn ℂ (Z.gA J y i) (ball a₀ ρ) ∧ ∀ a ∈ ball a₀ ρ, ‖Z.gA J y i a‖ ≤ S := by
  set ρ := min 1 (-a₀.re) / 4
  have hm : 0 < min 1 (-a₀.re) := lt_min one_pos (by linarith)
  have hρ : 0 < ρ := by positivity
  have hρ1 : 4 * ρ ≤ 1 := by simp only [ρ]; linarith [min_le_left 1 (-a₀.re)]
  have hρ2 : 4 * ρ ≤ -a₀.re := by simp only [ρ]; linarith [min_le_right 1 (-a₀.re)]
  set R := ‖a₀‖ + 3
  obtain ⟨S, hS1⟩ := along' hS K ρ (R + 1) hρ
  obtain ⟨J₀, hJ1, hJ2, hJ3⟩ : ∃ J₀ : ℝ, 1 ≤ J₀ ∧ R ≤ J₀ ∧ 2 * R * Real.exp (-Λ) < J₀ :=
    ⟨max (max 1 R) (2 * R * Real.exp (-Λ) + 1), (le_max_left _ _).trans (le_max_left _ _),
      (le_max_right _ _).trans (le_max_left _ _), by linarith [le_max_right (max 1 R) (2 * R * Real.exp (-Λ) + 1)]⟩
  have hball : ∀ a ∈ ball a₀ ρ, a.re < -(2 * ρ) ∧ ‖a‖ ≤ ‖a₀‖ + 1 := fun a ha => by
    rw [mem_ball_iff_norm] at ha
    have h1 := (le_abs_self _).trans (abs_re_le_norm (a - a₀))
    have h2 := norm_add_le (a - a₀) a₀
    rw [sub_add_cancel] at h2; rw [sub_re] at h1
    constructor <;> linarith
  refine ⟨ρ, hρ, S, J₀, hJ1, fun a ha => by linarith [(hball a ha).1], fun Z J hJ y hy i hK => ?_⟩
  have hJ0 : 0 < J := by linarith
  have hreg : ∀ a : ℂ, a.re < 0 → ‖a‖ ≤ R → (sA J a).re < Λ := fun a ha haR =>
    sA_re_lt hJ0 (hJ2.trans hJ) (hJ3.trans_le hJ) ha haR
  have hdiff : ∀ a : ℂ, a.re < 0 → ‖a‖ ≤ R → DifferentiableAt ℂ (Z.gA J y i) a := fun a ha haR => gA_diff hJ0 hy i ha (hreg a ha haR)
  refine ⟨fun a ha => (hdiff a (by linarith [(hball a ha).1]) (by linarith [(hball a ha).2])).differentiableWithinAt, fun a ha => ?_⟩
  obtain ⟨h1, h2⟩ := hball a ha
  refine hS1 _ (-1) a ?_ (fun x hx => ?_) hK
  · have := norm_sub_le a (-1); rw [norm_neg, norm_one] at this; linarith
  · have hx1 : x.re ≤ -(2 * ρ) := by
      have hc : Convex ℝ {z : ℂ | z.re ≤ -(2 * ρ)} := convex_halfSpace_re_le _
      exact hc.segment_subset (show (-1 : ℂ).re ≤ _ by simp; linarith) h1.le hx
    have hx2 : ‖x‖ ≤ ‖a₀‖ + 1 := by
      have := (convex_closedBall (0 : ℂ) (‖a₀‖ + 1)).segment_subset (x := -1) (y := a) (by simp) (by simpa using h2) hx
      simpa using this
    have hx3 : ∀ z ∈ ball x ρ, z.re < 0 ∧ ‖z‖ ≤ R := fun z hz => by
      rw [mem_ball_iff_norm] at hz
      have h3 := (le_abs_self _).trans (abs_re_le_norm (z - x))
      have h4 := norm_add_le (z - x) x
      rw [sub_add_cancel] at h4; rw [sub_re] at h3
      constructor <;> linarith
    exact ⟨fun z hz => (hdiff z (hx3 z hz).1 (hx3 z hz).2).differentiableWithinAt,
      fun z hz => gA_ne hJ0 hy i (hx3 z hz).1 (hreg z (hx3 z hz).1 (hx3 z hz).2)⟩

lemma scale_ident {G : ℂ → ℂ} (hGd : ∀ a : ℂ, a.re < 0 → DifferentiableAt ℂ G a) {l' : ℝ} (hl0 : 0 < l')
    (ht : ∀ a : ℂ, a.re < 0 → E (G a) = exp (-(a * l'))) (h1' : G (-1) = X₀ (π + l' * I)) :
    ∀ a₀ : ℂ, a₀.re < 0 → G a₀ = X₀ (π - I * l' * a₀) := by
  have him' : ∀ a₀ : ℂ, a₀.re < 0 → 0 < ((π : ℂ) - I * l' * a₀).im := fun a₀ ha₀ => by
    have : ((π : ℂ) - I * l' * a₀).im = -(l' * a₀.re) := by simp
    rw [this]; nlinarith
  obtain ⟨m, hm⟩ : ∃ m : ℂ → ℂ, ∀ a, m a = G a - X₀ (π - I * l' * a) := ⟨_, fun _ => rfl⟩
  have hmf : m = fun a => G a - X₀ (π - I * l' * a) := funext hm
  have hmd : ∀ a₀ : ℂ, a₀.re < 0 → HasDerivAt m 0 a₀ := by
    intro a₀ ha₀
    have h1 : DifferentiableAt ℂ m a₀ := by
      have h2 : DifferentiableAt ℂ X₀ (π - I * l' * a₀) := (hasDerivAt_X₀ (him' a₀ ha₀)).differentiableAt
      have h3 : DifferentiableAt ℂ (fun a : ℂ => (π : ℂ) - I * l' * a) a₀ := by fun_prop
      have h4 : DifferentiableAt ℂ (fun a : ℂ => X₀ (π - I * l' * a)) a₀ :=
        DifferentiableAt.comp (g := X₀) (f := fun a : ℂ => (π : ℂ) - I * l' * a) a₀ h2 h3
      rw [hmf]; exact (hGd a₀ ha₀).sub h4
    have hexp : ∀ a : ℂ, a.re < 0 → exp (2 * π * I * m a) = 1 := fun a ha => by
      have h3 := ht a ha
      have h4 := E_X₀ (him' a ha)
      have h5 : -exp (-(I * ((π : ℂ) - I * l' * a))) = exp (-(a * l')) := by
        have e : -(I * ((π : ℂ) - I * l' * a)) = -(a * l') - π * I := by
          linear_combination (l' * a : ℂ) * I_sq
        rw [e, exp_sub, exp_pi_mul_I]; ring
      rw [h5, ← h3] at h4
      have h6 := E_eq (G a)
      have h7 := E_eq (X₀ (π - I * l' * a))
      rw [h4] at h7
      have h8 : 1 - E (G a) ≠ 0 := left_ne_zero_of_mul_eq_one h6
      have h9 := mul_left_cancel₀ h8 (h6.trans h7.symm)
      have e : 2 * π * I * m a = 2 * π * I * G a - 2 * π * I * X₀ (π - I * l' * a) := by rw [hm]; ring
      rw [e, exp_sub, h9, div_self (exp_ne_zero _)]
    have h2 := (h1.hasDerivAt.const_mul (2 * π * I)).cexp
    have h3 : (fun a => exp (2 * π * I * m a)) =ᶠ[𝓝 a₀] fun _ => 1 := by
      filter_upwards [(isOpen_lt continuous_re continuous_const).mem_nhds ha₀] with a ha using hexp a ha
    have h4 := (h2.congr_of_eventuallyEq h3.symm).unique (hasDerivAt_const a₀ (1 : ℂ))
    rw [hexp a₀ ha₀, one_mul] at h4
    have h5 := (mul_eq_zero.1 h4).resolve_left two_pi_I_ne'
    rw [← h5]; exact h1.hasDerivAt
  intro a₀ ha₀
  have hconv : Convex ℝ {a : ℂ | a.re < 0} := convex_halfSpace_re_lt 0
  have h1 := hconv.norm_image_sub_le_of_norm_hasDerivWithin_le (f := m) (f' := fun _ => 0) (C := 0)
    (fun a ha => (hmd a ha).hasDerivWithinAt) (fun _ _ => by simp) (show (-1 : ℂ) ∈ {a : ℂ | a.re < 0} by simp) ha₀
  rw [zero_mul, norm_le_zero_iff] at h1
  have h2 : m (-1) = 0 := by
    rw [hm, h1', sub_eq_zero]; congr 1; ring
  rw [h2, sub_zero] at h1
  rw [hm] at h1; exact sub_eq_zero.1 h1

/-- **Lemma 17.3 (change of scale)**, for all `a` in the left half plane, `μ = e^{a/J}`: a moving point that is at
`μ = e^{-1/J}` on the panel of the edge `(w_i, w_{i+h})` at the parameter `χ + iλ` has `χ = π + o(1)`, and at `μ = e^{a/J}` it is within
`o(1)` of `x_{-aλ}(π)` in the chart of the same edge. -/
theorem change_of_scale (hC : 0 < C) (hS : Schottky) {a b ε : ℝ} (ha : 0 < a) (hε : 0 < ε) {α : ℂ} (hα : α.re < 0) :
    ∃ (N : ℕ) (J₀ : ℝ), 1 ≤ J₀ ∧ ∀ (Z : Cyc C Λ), N ≤ Z.k → ∀ J, J₀ ≤ J → ∀ y, Mov Z y → ∀ i, ∀ χ ∈ Icc (0 : ℝ) (2 * π),
      ∀ lam ∈ Icc a b, y (Real.exp (-1 / J)) = Z.par i (sJ J) (χ + lam * I) →
        |χ - π| ≤ ε ∧ ‖Z.gA J y i α - X₀ (π - I * lam * α)‖ ≤ ε := by
  by_contra hcon
  push Not at hcon
  have hbad : ∀ n : ℕ, ∃ (Z : Cyc C Λ) (J : ℝ) (y : ℂ → ℂ) (i : ℤ) (χ lam : ℝ), n ≤ Z.k ∧ (n + 1 : ℝ) ≤ J ∧ Mov Z y ∧
      χ ∈ Icc (0 : ℝ) (2 * π) ∧ lam ∈ Icc a b ∧ y (Real.exp (-1 / J)) = Z.par i (sJ J) (χ + lam * I) ∧
      (|χ - π| ≤ ε → ε < ‖Z.gA J y i α - X₀ (π - I * lam * α)‖) := fun n => by
    obtain ⟨Z, h1, J, h2, y, h3, i, χ, h4, lam, h5, h6, h7⟩ := hcon n (n + 1) (by linarith [n.cast_nonneg (α := ℝ)])
    exact ⟨Z, J, y, i, χ, lam, h1, h2, h3, h4, h5, h6, h7⟩
  choose Z J y i χ lam hk hJ hy hχ hlam heq hne using hbad
  set 𝓤 : Ultrafilter ℕ := Filter.hyperfilter ℕ
  have h𝓤 : (𝓤 : Filter ℕ) ≤ atTop := Nat.hyperfilter_le_atTop
  have hcut : ∀ (N : ℕ) (J₀ : ℝ), ∀ᶠ n in 𝓤, N ≤ (Z n).k ∧ J₀ ≤ J n := fun N J₀ => by
    refine Filter.Eventually.filter_mono h𝓤 ?_
    filter_upwards [eventually_ge_atTop N, eventually_ge_atTop ⌈J₀⌉₊] with n h1 h2
    exact ⟨h1.trans (hk n), by linarith [hJ n, Nat.ceil_le.1 h2]⟩
  have hJ0 : ∀ n, 0 < J n := fun n => by linarith [hJ n, n.cast_nonneg (α := ℝ)]
  set g : ℕ → ℂ → ℂ := fun n => (Z n).gA (J n) (y n) (i n)
  -- the value at `a = -1`
  have hval : ∀ ε > 0, ∀ᶠ n in 𝓤, ‖g n (-1) - X₀ (χ n + lam n * I)‖ ≤ ε := fun ε hε => by
    obtain ⟨N, J₀, -, H⟩ := real_cutoff (par_close (C := C) (Λ := Λ) hC hS (a := a) (b := b) ha hε 1)
    filter_upwards [hcut N J₀] with n hn
    have h1 := (H (Z n) hn.1 (J n) hn.2 (i n)).1 (χ n + lam n * I) (by
      simp [abs_of_nonneg (hχ n).1]; exact (hχ n).2) (by simpa using hlam n)
    simp only at h1
    rw [← heq n] at h1
    have e : exp (-1 / (J n : ℂ)) = (Real.exp (-1 / J n) : ℂ) := by push_cast; rfl
    simp only [g, gA]; rw [sA_neg_one (hJ0 n), e]; exact h1
  obtain ⟨K, hK, HK⟩ := X₀_bound (a := a) (b := b) (B := 2 * π) ha (by positivity)
  have hbd : ∀ᶠ n in 𝓤, ‖g n (-1)‖ ≤ K + 1 := by
    filter_upwards [hval 1 one_pos] with n hn
    have h1 := HK (χ n + lam n * I) (by simpa using (hlam n).1) (by simpa using (hlam n).2)
      (by simpa [abs_of_nonneg (hχ n).1] using (hχ n).2)
    have := norm_add_le (g n (-1) - X₀ (χ n + lam n * I)) (X₀ (χ n + lam n * I))
    rw [sub_add_cancel] at this; linarith
  -- local bounds and the limit
  have hloc : ∀ a₀ : ℂ, a₀.re < 0 → ∃ ρ > 0, ∃ S : ℝ, (∀ a ∈ ball a₀ ρ, a.re < 0) ∧
      ∀ᶠ n in 𝓤, DifferentiableOn ℂ (g n) (ball a₀ ρ) ∧ ∀ z ∈ ball a₀ ρ, ‖g n z‖ ≤ S := fun a₀ ha₀ => by
    obtain ⟨ρ, hρ, S, J₀, -, h1, H⟩ := gA_bound (C := C) (Λ := Λ) hS (K + 1) ha₀
    refine ⟨ρ, hρ, S, h1, ?_⟩
    filter_upwards [hcut 0 J₀, hbd] with n h2 h3 using H (Z n) (J n) h2.2 (y n) (hy n) (i n) h3
  have hlim : ∀ a₀ : ℂ, ∃ v, a₀.re < 0 → Tendsto (fun n => g n a₀) 𝓤 (𝓝 v) := fun a₀ => by
    by_cases ha₀ : a₀.re < 0
    · obtain ⟨ρ, hρ, S, -, h⟩ := hloc a₀ ha₀
      obtain ⟨v, hv⟩ := ultra_lim 𝓤 (u := fun n => g n a₀) (S := S) (by
        filter_upwards [h] with n hn using hn.2 _ (mem_ball_self hρ))
      exact ⟨v, fun _ => hv⟩
    · exact ⟨0, fun h => absurd h ha₀⟩
  choose G hG using hlim
  have hGd : ∀ a₀ : ℂ, a₀.re < 0 → DifferentiableAt ℂ G a₀ := fun a₀ ha₀ => by
    obtain ⟨ρ, hρ, S, h1, h2⟩ := hloc a₀ ha₀
    exact ultra_diff 𝓤 hρ h2 fun z hz => hG z (h1 z hz)
  -- the values of `E`
  have hE : ∀ a₀ : ℂ, a₀.re < 0 → ∃ t : ℝ, E (G a₀) * exp (a₀ * t) = 1 := fun a₀ ha₀ => by
    by_contra h
    push Not at h
    obtain ⟨N, J₀, ε', -, hε', H⟩ := attract (C := C) (Λ := Λ) hC hS ha₀ (x₀ := G a₀) (fun t _ => h t)
    have h1 : ∀ᶠ n in 𝓤, ‖g n a₀ - G a₀‖ < ε' := by
      have := Metric.tendsto_nhds.1 (hG a₀ ha₀) ε' hε'
      simpa only [dist_eq_norm_sub] using this
    obtain ⟨N', J₁, -, -, H'⟩ := sA_cutoff (lim_s (C := C) Λ) ‖a₀‖
    obtain ⟨n, h2, h3, h4⟩ := (h1.and ((hcut N J₀).and (hcut N' J₁))).exists
    have h5 := H (Z n) h3.1 (J n) h3.2 (i n) _ h2.le
    have h6 := one_add_exp_sA (hJ0 n) ha₀
    refine (hy n).esc (sA (J n) a₀) (H' (Z n) h4.1 (J n) h4.2 a₀ ha₀ le_rfl 0) h6.2 ?_
    rw [h6.1]; exact h5
  have hEd : ∀ a₀ : ℂ, a₀.re < 0 → DifferentiableAt ℂ (fun a => E (G a)) a₀ := fun a₀ ha₀ => by
    have := hGd a₀ ha₀; unfold E; fun_prop
  obtain ⟨t, ht⟩ := real_const hEd hE
  -- the limits of `χ` and `λ`
  obtain ⟨χ', hχ', hχl⟩ := isCompact_Icc.ultrafilter_le_nhds' (𝓤.map χ) (show ∀ᶠ n in 𝓤, χ n ∈ Icc (0 : ℝ) (2 * π) from
    Eventually.of_forall hχ)
  obtain ⟨l', hl', hll⟩ := isCompact_Icc.ultrafilter_le_nhds' (𝓤.map lam) (show ∀ᶠ n in 𝓤, lam n ∈ Icc a b from
    Eventually.of_forall hlam)
  replace hχl : Tendsto χ 𝓤 (𝓝 χ') := hχl
  replace hll : Tendsto lam 𝓤 (𝓝 l') := hll
  have hl0 : 0 < l' := ha.trans_le hl'.1
  have him : 0 < ((χ' : ℂ) + l' * I).im := by simpa using hl0
  have hG1 : G (-1) = X₀ (χ' + l' * I) := by
    have h1 : Tendsto (fun n => X₀ (χ n + lam n * I)) 𝓤 (𝓝 (X₀ (χ' + l' * I))) :=
      (hasDerivAt_X₀ him).continuousAt.tendsto.comp
        (((continuous_ofReal.tendsto _).comp hχl).add (((continuous_ofReal.tendsto _).comp hll).mul_const I))
    have h2 : Tendsto (fun n => g n (-1) - X₀ (χ n + lam n * I)) 𝓤 (𝓝 0) := by
      rw [Metric.tendsto_nhds]
      intro e he
      filter_upwards [hval (e / 2) (by positivity)] with n hn
      rw [dist_zero_right]; linarith
    have h3 := h2.add h1
    simp only [sub_add_cancel, zero_add] at h3
    exact tendsto_nhds_unique (hG (-1) (by simp)) h3
  have hE1 := ht (-1) (by simp)
  have htl : t = l' := by
    have h1 := norm_E_X₀ him
    rw [← hG1, hE1, norm_exp] at h1
    simpa using h1
  have hχπ : χ' = π := by
    rw [hG1, E_X₀ him, htl] at hE1
    have h1 : exp (-(I * ((χ' : ℂ) + l' * I))) = exp (l' + π * I) := by
      rw [exp_add, exp_pi_mul_I]
      have : exp (l' : ℂ) = exp (-(-1 * l')) := by congr 1; ring
      rw [this, ← hE1]; ring
    obtain ⟨m, hm⟩ := exp_eq_exp_iff_exists_int.1 h1
    have h2 := congrArg im hm
    simp at h2
    have hpi := Real.pi_pos
    have h3 : (m : ℝ) < 0 := by
      by_contra h; push Not at h
      nlinarith [hχ'.1]
    have h4 : (-2 : ℝ) < m := by
      by_contra h; push Not at h
      nlinarith [hχ'.2]
    have h5 : m = -1 := by
      have h3' : m < 0 := by exact_mod_cast h3
      have h4' : (-2 : ℤ) < m := by exact_mod_cast h4
      omega
    rw [h5] at h2; push_cast at h2; linarith
  -- the limit function
  have him' : ∀ a₀ : ℂ, a₀.re < 0 → 0 < ((π : ℂ) - I * l' * a₀).im := fun a₀ ha₀ => by
    have : ((π : ℂ) - I * l' * a₀).im = -(l' * a₀.re) := by simp
    rw [this]; nlinarith
  have hGX : ∀ a₀ : ℂ, a₀.re < 0 → G a₀ = X₀ (π - I * l' * a₀) := by
    rw [htl] at ht
    exact scale_ident hGd hl0 ht (by rw [hG1, hχπ])
  -- contradiction
  have h1 : ∀ᶠ n in 𝓤, |χ n - π| < ε := by
    have := Metric.tendsto_nhds.1 hχl ε hε
    simpa only [Real.dist_eq, hχπ] using this
  have h2 : Tendsto (fun n => g n α - X₀ (π - I * lam n * α)) 𝓤 (𝓝 0) := by
    have h3 : Tendsto (fun n => X₀ (π - I * lam n * α)) 𝓤 (𝓝 (X₀ (π - I * l' * α))) :=
      (hasDerivAt_X₀ (him' α hα)).continuousAt.tendsto.comp
        (((((continuous_ofReal.tendsto _).comp hll).const_mul I).mul_const α).const_sub _)
    have := (hG α hα).sub h3
    rwa [hGX α hα, sub_self] at this
  have h3 : ∀ᶠ n in 𝓤, ‖g n α - X₀ (π - I * lam n * α)‖ < ε := by
    have := Metric.tendsto_nhds.1 h2 ε hε
    simpa only [dist_zero_right] using this
  obtain ⟨n, h4, h5⟩ := (h1.and h3).exists
  exact absurd (hne n h4.le) (not_lt.2 h5.le)

end Cyc
end MLC.Near
