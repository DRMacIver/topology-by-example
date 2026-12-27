/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.LemmaA2.Separation

@[expose] public section

/-! # LemmaA2, Return Domain

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)

/-! ## 14. The second case, Steps 3 and 4: the limit domain and the return on it -/

/-- A holomorphic map between disks that is not close to the boundary at one point is not close to it nearby
(Schwarz-Pick). -/
lemma away {a : ℝ} (ha : 0 ≤ a) (ha1 : a < 1) : ∃ a' : ℝ, 0 < a' ∧ a' < 1 ∧ ∀ (σ : ℂ → ℂ) (x : ℂ) (r : ℝ), 0 < r →
    DifferentiableOn ℂ σ (ball x r) → MapsTo σ (ball x r) (ball 0 1) → ∀ x' ∈ ball x (r / 4), ‖σ x'‖ ≤ a →
    ∀ y ∈ ball x (r / 4), ‖σ y‖ ≤ a' := by
  have h00 : 0 < 1 - a := by linarith
  have h0 : 0 < (1 - a) ^ 2 := by positivity
  have hs : 0 < 1 - 16 / 25 * (1 - a) ^ 2 := by nlinarith
  refine ⟨√(1 - 16 / 25 * (1 - a) ^ 2), Real.sqrt_pos.2 hs, ?_, fun σ x r hr hd hm x' hx' hσ y hy => ?_⟩
  · rw [Real.sqrt_lt' one_pos]; linarith
  have hr' : (r : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
  have hmem : ∀ w : ℂ, ‖w‖ < 1 → x + r * w ∈ ball x r := fun w hw => by
    rw [mem_ball_iff_norm, add_sub_cancel_left, norm_mul, norm_real, Real.norm_of_nonneg hr.le]
    exact mul_lt_of_lt_one_right hr hw
  have hsc : ∀ z ∈ ball x (r / 4), ‖(z - x) / r‖ < 1 / 4 ∧ x + r * ((z - x) / r) = z := fun z hz => by
    rw [mem_ball_iff_norm] at hz
    constructor
    · rw [norm_div, norm_real, Real.norm_of_nonneg hr.le, div_lt_iff₀ hr]; linarith
    · field_simp; ring
  obtain ⟨hu, hu'⟩ := hsc y hy
  obtain ⟨hv, hv'⟩ := hsc x' hx'
  set u := (y - x) / r
  set v := (x' - x) / r
  have h1 := Pick.φ_le (f := fun w => σ (x + r * w)) (hd.comp (by fun_prop) fun w hw => hmem w (by simpa using hw))
    (fun z hz => by simpa using hm (hmem z hz)) (u := u) (v := v) (by linarith) (by linarith)
  simp only [hu', hv'] at h1
  have h2 : ‖Pick.φ v u‖ ≤ 3 / 5 := by
    have h3 : 1 - ‖v‖ * ‖u‖ ≤ ‖1 - (starRingEnd ℂ) v * u‖ := by
      have := norm_sub_norm_le 1 ((starRingEnd ℂ) v * u)
      rwa [norm_one, norm_mul, RCLike.norm_conj] at this
    have h4 : ‖v‖ * ‖u‖ ≤ 1 / 16 := by nlinarith [norm_nonneg v, norm_nonneg u]
    have h5 := norm_sub_le u v
    rw [Pick.φ, norm_div, div_le_iff₀ (by linarith)]
    linarith
  have hσ1 : ‖σ x'‖ < 1 := by linarith
  have hσy : ‖σ y‖ < 1 := by simpa using hm (ball_subset_ball (by linarith) hy)
  have h6 := Pick.φ_sq hσ1 hσy
  have h7 := norm_pos_iff.2 (Pick.den_ne hσ1 hσy)
  have h8 : 1 - a ≤ ‖1 - (starRingEnd ℂ) (σ x') * σ y‖ := by
    have := norm_sub_norm_le 1 ((starRingEnd ℂ) (σ x') * σ y)
    rw [norm_one, norm_mul, RCLike.norm_conj] at this
    have : ‖σ x'‖ * ‖σ y‖ ≤ ‖σ x'‖ := mul_le_of_le_one_right (norm_nonneg _) hσy.le
    linarith
  have h9 := h1.trans h2
  have h10 : 16 / 25 ≤ (1 - ‖σ y‖ ^ 2) * (1 - ‖σ x'‖ ^ 2) / ‖1 - (starRingEnd ℂ) (σ x') * σ y‖ ^ 2 := by
    rw [← h6]; nlinarith [norm_nonneg (Pick.φ (σ x') (σ y))]
  rw [le_div_iff₀ (by positivity)] at h10
  have h11 : (1 - a) ^ 2 ≤ ‖1 - (starRingEnd ℂ) (σ x') * σ y‖ ^ 2 := by
    have : 0 ≤ 1 - a := by linarith
    gcongr
  refine Real.le_sqrt_of_sq_le ?_
  have h12 := Pick.pos hσy
  nlinarith [sq_nonneg ‖σ x'‖, mul_nonneg h12.le (sq_nonneg ‖σ x'‖)]

/-- A punctured disk is connected. -/
lemma punct_connected {r : ℝ} (hr : 0 < r) : IsPreconnected (ball (0 : ℂ) r \ {0}) := by
  have h1 : ball (0 : ℂ) r \ {0} = Complex.exp '' {z | z.re < Real.log r} := by
    ext z
    simp only [Set.mem_sdiff, mem_ball_zero_iff, mem_singleton_iff, mem_image, mem_ofPred_eq]
    constructor
    · rintro ⟨h1, h2⟩
      exact ⟨Complex.log z, by rw [Complex.log_re]; exact Real.log_lt_log (norm_pos_iff.2 h2) h1, Complex.exp_log h2⟩
    · rintro ⟨w, hw, rfl⟩
      exact ⟨by rw [Complex.norm_exp, ← Real.lt_log_iff_exp_lt hr]; exact hw, Complex.exp_ne_zero _⟩
  rw [h1]
  exact ((convex_halfSpace_re_lt _).isPreconnected).image _ Complex.continuous_exp.continuousOn

section seq
variable {T : CuspTheory} {𝒰 : Ultrafilter ℕ} {c : ℕ → ℂ} {p : ℕ → ℕ} [∀ n, NeZero (p n)] {B : ∀ n, Cycle (c n) (p n)}
  {j : ℕ → ℕ} {Y : ℕ → Finset ℂ} {c₃ : ℝ}

/-- The data of the second case. -/
structure Setting (T : CuspTheory) (𝒰 : Ultrafilter ℕ) (B : ∀ n, Cycle (c n) (p n)) (j : ℕ → ℕ) (Y : ℕ → Finset ℂ)
    (c₃ : ℝ) : Prop where
  N : CuspLemmas T
  hp : ∀ n, 2 ≤ p n
  hμ : Tendsto (fun n => (B n).mult) 𝒰 (𝓝 1)
  hj : ∀ n, ell (B n) (j n) ≠ 0
  hcl : ∀ n, Closest (B n) (j n)
  tr : ∃ ρ₀ C : ℝ, 0 < ρ₀ ∧ 1 ≤ C ∧ ∀ᶠ n in 𝒰, Transport (B n) ρ₀ C
  hG : IdAt 𝒰 (fun n => GG (B n) (j n)) 0
  sec : Second T 𝒰 B Y c₃

/-- The normalized cusp chart at `b_0`. -/
noncomputable def Qc (T : CuspTheory) (B : ∀ n, Cycle (c n) (p n)) (j : ℕ → ℕ) (Y : ℕ → Finset ℂ) (n : ℕ) (t : ℂ) : ℂ :=
  PsiI (B n) (j n) 0 (T.χ (Y n) (pt (B n) 0) t)

/-- `Y_∞`, the limit of the sets `Ψ⁻¹(Y)` along the ultrafilter. -/
def Yinf (𝒰 : Ultrafilter ℕ) (B : ∀ n, Cycle (c n) (p n)) (j : ℕ → ℕ) (Y : ℕ → Finset ℂ) : Set ℂ :=
  {x | ∀ r > 0, ∀ᶠ n in 𝒰, ∃ y ∈ Y n, ‖PsiI (B n) (j n) 0 y - x‖ < r}

lemma notMem_Yinf {x : ℂ} : x ∉ Yinf 𝒰 B j Y ↔ ∃ r > 0, ∀ᶠ n in 𝒰, ∀ y ∈ Y n, r ≤ ‖PsiI (B n) (j n) 0 y - x‖ := by
  rw [Yinf, mem_ofPred_eq]
  push Not
  rfl

lemma isClosed_Yinf : IsClosed (Yinf 𝒰 B j Y) := by
  rw [← isOpen_compl_iff, Metric.isOpen_iff]
  intro x hx
  obtain ⟨r, hr, h⟩ := notMem_Yinf.1 hx
  refine ⟨r / 2, by positivity, fun x' hx' => notMem_Yinf.2 ⟨r / 2, by positivity, h.mono fun n hn y hy => ?_⟩⟩
  have h1 := hn y hy
  have h2 := norm_sub_le_norm_sub_add_norm_sub (PsiI (B n) (j n) 0 y) x' x
  rw [mem_ball_iff_norm] at hx'
  linarith

lemma compact_free {K : Set ℂ} (hK : IsCompact K) (h : K ⊆ (Yinf 𝒰 B j Y)ᶜ) : ∃ r > 0, ∀ᶠ n in 𝒰, ∀ x ∈ K,
    ∀ y ∈ Y n, r ≤ ‖PsiI (B n) (j n) 0 y - x‖ := by
  rcases K.eq_empty_or_nonempty with rfl | hne
  · exact ⟨1, one_pos, by simp⟩
  have h1 := fun x (hx : x ∈ K) => notMem_Yinf.1 (h hx)
  choose! r hr hF using h1
  obtain ⟨t, ht, htK⟩ := hK.elim_nhds_subcover (fun x => ball x (r x / 2)) fun x hx => ball_mem_nhds _ (half_pos (hr x hx))
  have htn : t.Nonempty := by
    obtain ⟨x, hx⟩ := hne
    obtain ⟨y, hy, -⟩ := mem_iUnion₂.1 (htK hx)
    exact ⟨y, hy⟩
  refine ⟨t.inf' htn fun x => r x / 2, (Finset.lt_inf'_iff _).2 fun x hx => half_pos (hr x (ht x hx)), ?_⟩
  filter_upwards [(Filter.eventually_all_finset t).2 fun x hx => hF x (ht x hx)] with n hn x hx y hy
  obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.1 (htK hx)
  have h1 := hn z hz y hy
  have h2 := norm_sub_le_norm_sub_add_norm_sub (PsiI (B n) (j n) 0 y) x z
  rw [mem_ball_iff_norm] at hxz
  have h3 := Finset.inf'_le (fun x => r x / 2) hz
  linarith

namespace Setting
variable (S : Setting T 𝒰 B j Y c₃)
include S

lemma ev : ∀ᶠ n in 𝒰, (∀ m, pt (B n) m ∈ Y n) ∧ 2 ≤ (Y n).card ∧ (B n).mult ≠ 0 := by
  filter_upwards [S.sec.sub, S.hμ.eventually_ne one_ne_zero] with n h1 h2
  exact ⟨fun m => h1.1 ((mem_bfin _).2 (pt_mem _ _)), (S.hp n).trans ((card_bfin (B n)).symm.le.trans
    (Finset.card_le_card h1.1)), h2⟩

lemma ell_pos (n : ℕ) : 0 < ‖ell (B n) (j n)‖ := norm_pos_iff.2 (S.hj n)

lemma ptj_ne (n : ℕ) : pt (B n) (j n) ≠ pt (B n) 0 := fun h => S.hj n (sub_eq_zero.2 h)

lemma ell_le_sp (n m : ℕ) : ‖ell (B n) (j n)‖ ≤ sp (B n) m := by
  obtain ⟨w, hw, hwm⟩ := exists_other (B := B n) (S.hp n) m
  refine (le_infDist (show (pts (B n) \ {pt (B n) m}).Nonempty from ⟨w, hw, hwm⟩)).2 fun z hz => ?_
  rw [dist_comm, dist_eq_norm]; exact (S.hcl n).sep hz.1 (pt_mem _ _) hz.2

omit S in
lemma norm_PsiI0 (n : ℕ) (z : ℂ) : ‖PsiI (B n) (j n) 0 z‖ = ‖z - pt (B n) 0‖ / ‖ell (B n) (j n)‖ := by
  rw [norm_PsiI, lm_zero]

/-- `0` is isolated in the sets `Ψ⁻¹(Y)`, uniformly. -/
lemma isolated : ∀ᶠ n in 𝒰, ∀ y ∈ Y n, y ≠ pt (B n) 0 → c₃ ≤ ‖PsiI (B n) (j n) 0 y‖ := by
  filter_upwards [S.sec.sep] with n h y hy hne
  rw [norm_PsiI0, le_div_iff₀ (S.ell_pos n), norm_sub_rev]
  exact (mul_le_mul_of_nonneg_left (S.ell_le_sp n 0) S.sec.pos.le).trans ((h 0).trans (esp_le hy hne))

lemma zero_mem : (0 : ℂ) ∈ Yinf 𝒰 B j Y := fun r hr => S.ev.mono fun n h =>
  ⟨_, h.1 0, by rw [PsiI_pt]; simpa using hr⟩

lemma le_of_mem {x : ℂ} (hx : x ∈ Yinf 𝒰 B j Y) (h0 : x ≠ 0) : c₃ ≤ ‖x‖ := by
  by_contra hcon
  push Not at hcon
  have h1 : 0 < ‖x‖ := norm_pos_iff.2 h0
  obtain ⟨n, ⟨y, hy, hyx⟩, h2⟩ := ((hx (min ‖x‖ (c₃ - ‖x‖)) (lt_min h1 (by linarith))).and S.isolated).exists
  by_cases h3 : y = pt (B n) 0
  · rw [h3, PsiI_pt, zero_sub, norm_neg] at hyx
    exact absurd (min_le_left _ _) (not_le.2 hyx)
  · have h4 := h2 y hy h3
    have h5 := norm_sub_norm_le (PsiI (B n) (j n) 0 y) x
    have := min_le_right ‖x‖ (c₃ - ‖x‖)
    linarith

lemma Qc_zero : ∀ᶠ n in 𝒰, Qc T B j Y n 0 = 0 := S.ev.mono fun n h => by
  rw [Qc, T.zero _ _ h.2.1 (h.1 0), PsiI_pt]

lemma Qc_diff : ∀ᶠ n in 𝒰, DifferentiableOn ℂ (Qc T B j Y n) (ball 0 1) := S.ev.mono fun n h =>
  (differentiable_PsiI (B n) 0).comp_differentiableOn (T.diff _ _ h.2.1 (h.1 0))

/-- Lemma 2.3 for the normalized charts: they are uniformly bounded on smaller disks and keep away from the other
points of `Ψ⁻¹(Y)`. -/
lemma bdd {a : ℝ} (ha : 0 < a) (ha1 : a < 1) : ∃ C k : ℝ, 1 ≤ C ∧ 0 < k ∧ ∀ᶠ n in 𝒰, ∀ t : ℂ, ‖t‖ ≤ a →
    ‖Qc T B j Y n t‖ ≤ C ∧ ∀ y ∈ Y n, y ≠ pt (B n) 0 → k ≤ ‖Qc T B j Y n t - PsiI (B n) (j n) 0 y‖ := by
  obtain ⟨C, k, hC, hk, h⟩ := S.N.l23 a ha ha1
  have hc₃ := S.sec.pos
  refine ⟨C, k * c₃, hC, by positivity, ?_⟩
  filter_upwards [S.ev, S.isolated] with n h1 h2 t ht
  obtain ⟨h3, h4⟩ := h (Y n) (pt (B n) 0) h1.2.1 (h1.1 0) t ht
  have hl := S.ell_pos n
  constructor
  · rw [Qc, norm_PsiI0, div_le_iff₀ hl]
    refine h3.trans (mul_le_mul_of_nonneg_left ?_ (by linarith))
    exact (esp_le (h1.1 (j n)) (S.ptj_ne n)).trans (by rw [norm_sub_rev, ell])
  · intro y hy hne
    have h5 := h4 y hy hne
    have h6 := h2 y hy hne
    rw [norm_PsiI0, norm_sub_rev] at h6
    rw [Qc, PsiI_sub, lm_zero, norm_div, le_div_iff₀ hl]
    calc k * c₃ * ‖ell (B n) (j n)‖ = k * (c₃ * ‖ell (B n) (j n)‖) := by ring
      _ ≤ k * ‖pt (B n) 0 - y‖ := by gcongr; exact (le_div_iff₀ hl).1 h6
      _ ≤ _ := h5

/-- Inverse branches of the normalized chart on disks that avoid `Ψ⁻¹(Y)`. -/
lemma lift : ∀ᶠ n in 𝒰, ∀ (x : ℂ) (r : ℝ), (∀ y ∈ Y n, r ≤ ‖PsiI (B n) (j n) 0 y - x‖) → ∀ t ∈ ball (0 : ℂ) 1, t ≠ 0 →
    Qc T B j Y n t ∈ ball x r → ∃ σ : ℂ → ℂ, DifferentiableOn ℂ σ (ball x r) ∧ MapsTo σ (ball x r) (ball 0 1) ∧
      σ (Qc T B j Y n t) = t ∧ ∀ y ∈ ball x r, Qc T B j Y n (σ y) = y := by
  filter_upwards [S.ev] with n h1 x r hr t ht ht0 htx
  have hl := S.ell_pos n
  have hP : ∀ z, PsiI (B n) (j n) 0 (Psi (B n) (j n) 0 z) = z := PsiI_Psi (B n) h1.2.2 (S.hj n) 0
  have hP' : ∀ z, Psi (B n) (j n) 0 (PsiI (B n) (j n) 0 z) = z := Psi_PsiI (B n) h1.2.2 (S.hj n) 0
  have key : ∀ z, z ∈ ball x r → Psi (B n) (j n) 0 z ∈ ball (Psi (B n) (j n) 0 x) (r * ‖ell (B n) (j n)‖) := fun z hz => by
    rw [mem_ball_iff_norm] at hz ⊢
    rw [show Psi (B n) (j n) 0 z - Psi (B n) (j n) 0 x = ell (B n) (j n) * (z - x) by simp only [Psi, lm_zero]; ring,
      norm_mul, mul_comm]
    gcongr
  obtain ⟨σ, h2, h3, h4, h5⟩ := T.lift (Y n) (pt (B n) 0) h1.2.1 (h1.1 0) (Psi (B n) (j n) 0 x) (r * ‖ell (B n) (j n)‖)
    (by
      rw [Set.disjoint_left]
      intro y hy hyY
      have h6 := hr y hyY
      rw [mem_ball_iff_norm] at hy
      have h7 : y - Psi (B n) (j n) 0 x = ell (B n) (j n) * (PsiI (B n) (j n) 0 y - x) := by
        conv_lhs => rw [← hP' y]
        simp only [Psi, lm_zero]; ring
      rw [h7, norm_mul, mul_comm] at hy
      exact absurd (lt_of_mul_lt_mul_right hy hl.le) (not_lt.2 h6)) t ht ht0 (by
      have := key _ htx
      rwa [Qc, hP'] at this)
  refine ⟨fun z => σ (Psi (B n) (j n) 0 z), h2.comp (differentiable_Psi (B n) 0).differentiableOn key,
    fun z hz => h3 (key z hz), ?_, fun y hy => ?_⟩
  · simp only [Qc, hP']; exact h4
  · rw [Qc, h5 _ (key y hy), hP]

/-- A disk about `0` of fixed size is covered by the charts on a smaller disk. -/
lemma small : ∃ ρ a : ℝ, 0 < ρ ∧ 0 < a ∧ a < 1 ∧ ∀ᶠ n in 𝒰, ∀ x ∈ ball (0 : ℂ) ρ, ∃ t : ℂ, ‖t‖ ≤ a ∧ Qc T B j Y n t = x := by
  obtain ⟨C₀, u, hC₀, hu, hu1, h21⟩ := S.N.l21
  have hc₃ := S.sec.pos
  refine ⟨c₃ * u / 80, u / 20, by positivity, by positivity, by linarith, ?_⟩
  filter_upwards [S.ev, S.sec.sep, S.Qc_zero, S.Qc_diff] with n h1 h2 h0 hd
  have hl := S.ell_pos n
  obtain ⟨h3, -, h4, -⟩ := h21 (Y n) (pt (B n) 0) h1.2.1 (h1.1 0)
  have hsub : ball (0 : ℂ) u ⊆ ball 0 1 := ball_subset_ball hu1.le
  have hinj : InjOn (Qc T B j Y n) (ball 0 u) := fun x hx y hy hxy => h4 hx hy (by
    have := congrArg (Psi (B n) (j n) 0) hxy
    simpa only [Qc, Psi_PsiI (B n) h1.2.2 (S.hj n)] using this)
  have hD : ‖deriv (Qc T B j Y n) 0‖ = T.R (Y n) (pt (B n) 0) / ‖ell (B n) (j n)‖ := by
    have h5 : HasDerivAt (T.χ (Y n) (pt (B n) 0)) (deriv (T.χ (Y n) (pt (B n) 0)) 0) 0 :=
      ((T.diff _ _ h1.2.1 (h1.1 0)).differentiableAt (ball_mem_nhds _ one_pos)).hasDerivAt
    have h6 : HasDerivAt (Qc T B j Y n) (deriv (T.χ (Y n) (pt (B n) 0)) 0 / lm (B n) (j n) 0) 0 :=
      (h5.sub_const _).div_const _
    rw [h6.deriv, norm_div, lm_zero, CuspTheory.R]
  have hD3 : c₃ ≤ ‖deriv (Qc T B j Y n) 0‖ := by
    rw [hD, le_div_iff₀ hl]
    exact (mul_le_mul_of_nonneg_left (S.ell_le_sp n 0) hc₃.le).trans ((h2 0).trans h3)
  have h5 : ball (Qc T B j Y n 0) (c₃ * u / 40 / 2) ⊆ Qc T B j Y n '' closedBall 0 (u / 20) := by
    refine DiffContOnCl.ball_subset_image_closedBall ?_ (by positivity) (fun z hz => ?_) ?_
    · refine (hd.mono ?_).diffContOnCl
      rw [closure_ball _ (by positivity)]
      exact closedBall_subset_ball (by linarith)
    · rw [mem_sphere_zero_iff_norm] at hz
      have h6 := Near.near_affine hu (hd.mono hsub) hinj h0 (x := z) (by linarith)
      rw [h0, sub_zero]
      have h7 := norm_sub_norm_le (deriv (Qc T B j Y n) 0 * z) (deriv (Qc T B j Y n) 0 * z - Qc T B j Y n z)
      rw [sub_sub_cancel, norm_sub_rev, norm_mul, hz] at h7
      have h8 : 10 * ‖deriv (Qc T B j Y n) 0‖ * ‖z‖ ^ 2 / u = ‖deriv (Qc T B j Y n) 0‖ * (u / 40) := by
        rw [hz]; field_simp; ring
      rw [h8] at h6
      nlinarith
    · have h6 : ∀ᶠ z in 𝓝[≠] (0 : ℂ), Qc T B j Y n z ≠ Qc T B j Y n 0 := by
        filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds (ball_mem_nhds _ hu)] with z hz hzu h7
        exact hz (hinj hzu (mem_ball_self hu) h7)
      exact h6.frequently.filter_mono nhdsWithin_le_nhds
  intro x hx
  obtain ⟨t, ht, htx⟩ := h5 (by rw [h0]; rwa [show c₃ * u / 40 / 2 = c₃ * u / 80 by ring])
  exact ⟨t, by simpa using ht, htx⟩

end Setting

/-- `x` has a neighborhood that is covered by the normalized charts on one smaller disk. -/
def LiftAt (T : CuspTheory) (𝒰 : Ultrafilter ℕ) (B : ∀ n, Cycle (c n) (p n)) (j : ℕ → ℕ) (Y : ℕ → Finset ℂ) (x : ℂ) : Prop :=
  ∃ a : ℝ, 0 < a ∧ a < 1 ∧ ∃ r > 0, ∀ᶠ n in 𝒰, ∀ y ∈ ball x r, ∃ t : ℂ, ‖t‖ ≤ a ∧ Qc T B j Y n t = y

lemma LiftAt.isOpen : IsOpen {x | LiftAt T 𝒰 B j Y x} := by
  rw [Metric.isOpen_iff]
  rintro x ⟨a, h1, h2, r, hr, h⟩
  exact ⟨r / 2, by positivity, fun y hy => ⟨a, h1, h2, r / 2, by positivity, h.mono fun n hn w hw => hn w (by
    rw [mem_ball] at *; linarith [dist_triangle w y x])⟩⟩

lemma LiftAt.compact {K : Set ℂ} (hK : IsCompact K) (h : ∀ x ∈ K, LiftAt T 𝒰 B j Y x) : ∃ a : ℝ, 0 < a ∧ a < 1 ∧
    ∀ᶠ n in 𝒰, ∀ y ∈ K, ∃ t : ℂ, ‖t‖ ≤ a ∧ Qc T B j Y n t = y := by
  rcases K.eq_empty_or_nonempty with rfl | hne
  · exact ⟨1 / 2, by norm_num, by norm_num, by simp⟩
  choose! a h1 h2 r hr hF using h
  obtain ⟨t, ht, htK⟩ := hK.elim_nhds_subcover (fun x => ball x (r x)) fun x hx => ball_mem_nhds _ (hr x hx)
  have htn : t.Nonempty := by
    obtain ⟨x, hx⟩ := hne
    obtain ⟨y, hy, -⟩ := mem_iUnion₂.1 (htK hx)
    exact ⟨y, hy⟩
  refine ⟨t.sup' htn a, ?_, (Finset.sup'_lt_iff _).2 fun x hx => h2 x (ht x hx), ?_⟩
  · obtain ⟨x, hx⟩ := htn
    exact (h1 x (ht x hx)).trans_le (Finset.le_sup' a hx)
  filter_upwards [(Filter.eventually_all_finset t).2 fun x hx => hF x (ht x hx)] with n hn y hy
  obtain ⟨z, hz, hyz⟩ := mem_iUnion₂.1 (htK hy)
  obtain ⟨s, hs, hsy⟩ := hn z hz y hyz
  exact ⟨s, hs.trans (Finset.le_sup' a hz), hsy⟩

/-- `Ω`, the component of `ℂ \ Y_∞` that contains a punctured neighborhood of `0`. -/
noncomputable def Om (𝒰 : Ultrafilter ℕ) (B : ∀ n, Cycle (c n) (p n)) (j : ℕ → ℕ) (Y : ℕ → Finset ℂ) (c₃ : ℝ) : Set ℂ :=
  connectedComponentIn (Yinf 𝒰 B j Y)ᶜ ((c₃ / 2 : ℝ) : ℂ)

namespace Setting
variable (S : Setting T 𝒰 B j Y c₃)
include S

omit S in
lemma isOpen_Om : IsOpen (Om 𝒰 B j Y c₃) := isClosed_Yinf.isOpen_compl.connectedComponentIn

omit S in
lemma Om_sub : Om 𝒰 B j Y c₃ ⊆ (Yinf 𝒰 B j Y)ᶜ := connectedComponentIn_subset _ _

lemma punct_sub : ball (0 : ℂ) c₃ \ {0} ⊆ Om 𝒰 B j Y c₃ := by
  have hc₃ := S.sec.pos
  refine IsPreconnected.subset_connectedComponentIn ?_ ?_ fun x hx hxY => ?_
  · exact punct_connected hc₃
  · refine ⟨?_, by simp [hc₃.ne']⟩
    rw [mem_ball_zero_iff, norm_real, Real.norm_of_nonneg (by positivity)]; linarith
  · exact absurd (S.le_of_mem hxY hx.2) (not_le.2 (mem_ball_zero_iff.1 hx.1))

/-- Every point of `Ω` is covered by the charts, uniformly on compact sets. -/
theorem Om_lift : ∀ x ∈ Om 𝒰 B j Y c₃, LiftAt T 𝒰 B j Y x := by
  have hc₃ := S.sec.pos
  obtain ⟨ρ, a, hρ, ha, ha1, hsm⟩ := S.small
  have hpre : IsPreconnected (Om 𝒰 B j Y c₃) := isPreconnected_connectedComponentIn
  refine hpre.subset_of_closure_inter_subset (LiftAt.isOpen (T := T)) ?_ ?_
  · set s := min ρ c₃ / 2
    have hs : 0 < s := by positivity
    have hs1 : s < ρ := by have := min_le_left ρ c₃; simp only [s]; linarith
    have hs2 : s < c₃ := by have := min_le_right ρ c₃; simp only [s]; linarith
    have hns : ‖(s : ℂ)‖ = s := by rw [norm_real, Real.norm_of_nonneg hs.le]
    refine ⟨(s : ℂ), S.punct_sub ⟨by rw [mem_ball_zero_iff, hns]; exact hs2, by simp [hs.ne']⟩, a, ha, ha1, ρ - s,
      by linarith, hsm.mono fun n hn y hy => hn y ?_⟩
    rw [mem_ball_iff_norm] at hy
    rw [mem_ball_zero_iff]
    have := norm_add_le (y - s) (s : ℂ)
    rw [sub_add_cancel, hns] at this; linarith
  · rintro x ⟨hxc, hxΩ⟩
    obtain ⟨r, hr, hfree⟩ := notMem_Yinf.1 (Om_sub hxΩ)
    obtain ⟨x', hx', hxx'⟩ := Metric.mem_closure_iff.1 hxc (r / 4) (by positivity)
    obtain ⟨b, hb, hb1, s, hs, h1⟩ := hx'
    obtain ⟨a', ha', ha'1, h2⟩ := away hb.le hb1
    refine ⟨a', ha', ha'1, r / 4, by positivity, ?_⟩
    have hx'r : x' ∈ ball x (r / 4) := by rw [mem_ball, dist_comm]; exact hxx'
    filter_upwards [h1, hfree, S.lift, S.Qc_zero, S.ev] with n g1 g2 g3 g4 g5 y hy
    obtain ⟨t, ht, htx⟩ := g1 x' (mem_ball_self hs)
    have hsub : ball x (r / 4) ⊆ ball x r := ball_subset_ball (by linarith)
    have ht0 : t ≠ 0 := fun h => by
      have h3 := g2 _ (g5.1 0)
      rw [h, g4] at htx
      rw [PsiI_pt, htx, ← dist_eq_norm] at h3
      have := mem_ball.1 hx'r
      linarith
    obtain ⟨σ, h3, h4, h5, h6⟩ := g3 x r g2 t (by rw [mem_ball_zero_iff]; linarith) ht0 (by rw [htx]; exact hsub hx'r)
    rw [htx] at h5
    exact ⟨σ y, h2 σ x r hr h3 h4 x' hx'r (by rw [h5]; exact ht) y hy, h6 y (hsub hy)⟩

/-- **Step 4: the return on `Ω`.** -/
theorem Om_idAt : ∀ x ∈ Om 𝒰 B j Y c₃, IdAt 𝒰 (fun n => GG (B n) (j n)) x := by
  intro x hx
  obtain ⟨a, ha, ha1, r, hr, h1⟩ := S.Om_lift x hx
  set a₁ := (1 + a) / 2
  set a₂ := (1 + a₁) / 2
  have h01 : a < a₁ := by simp only [a₁]; linarith
  have h11 : a₁ < 1 := by simp only [a₁]; linarith
  have h12 : a₁ < a₂ := by simp only [a₂]; linarith
  have h21 : a₂ < 1 := by simp only [a₂]; linarith
  obtain ⟨C, k, hC, -, hb⟩ := S.bdd (show 0 < a₂ by linarith) h21
  refine ⟨r, hr, fun ε hε => ?_⟩
  set M := C / (a₂ - a₁)
  have hM : 0 < M := div_pos (by linarith) (by linarith)
  set ε' := min (ε / (2 * M)) ((a₁ - a) / 4)
  have hε' : 0 < ε' := lt_min (by positivity) (by linarith)
  have hζ : Tendsto (fun n => (B n).mult / ‖(B n).mult‖) 𝒰 (𝓝 1) := by
    have h3 : Tendsto (fun n => ((‖(B n).mult‖ : ℝ) : ℂ)) 𝒰 (𝓝 1) := by
      have := (continuous_ofReal.tendsto _).comp S.hμ.norm
      rw [norm_one, ofReal_one] at this
      exact this
    have := S.hμ.div h3 one_ne_zero
    rw [div_one] at this
    exact this
  filter_upwards [h1, hb, S.sec.rot a₁ ε' (by linarith) h11 hε', S.ev, S.Qc_diff,
    hζ.eventually (ball_mem_nhds _ hε')] with n g1 g2 g3 g4 g5 g6 w hw
  obtain ⟨t, ht, rfl⟩ := g1 w hw
  obtain ⟨Φ, ζ, -, -, -, -, e1, e2, e3⟩ := g3 0 (p n) (by have := S.hp n; omega) le_rfl
  have hta : t ∈ ball (0 : ℂ) a₁ := by rw [mem_ball_zero_iff]; linarith
  have h2 : GG (B n) (j n) (Qc T B j Y n t) = Qc T B j Y n (Φ t) := by
    rw [GG, Qc, Psi_PsiI (B n) g4.2.2 (S.hj n), e1 t hta, zero_add, pt_p, Qc]
  have h3 : ‖Φ t - t‖ ≤ 2 * ε' := by
    have h4 := (le_add_of_nonneg_right (norm_nonneg _)).trans (e2 t hta)
    rw [e3 rfl] at h4
    have g6 : dist ((B n).mult / ‖(B n).mult‖) 1 < ε' := g6
    rw [dist_eq_norm] at g6
    have h5 : Φ t - t = (Φ t - (B n).mult / ‖(B n).mult‖ * t) + ((B n).mult / ‖(B n).mult‖ - 1) * t := by ring
    rw [h5]
    refine (norm_add_le _ _).trans ?_
    rw [norm_mul]
    have : ‖(B n).mult / ‖(B n).mult‖ - 1‖ * ‖t‖ ≤ ε' * 1 := by gcongr; linarith
    linarith
  have h4 : ‖Φ t‖ < a₁ := by
    have := norm_add_le (Φ t - t) t
    rw [sub_add_cancel] at this
    have := min_le_right (ε / (2 * M)) ((a₁ - a) / 4)
    simp only [ε'] at h3
    linarith
  -- the charts are Lipschitz on the disk of radius `a₁`
  have h5 : ∀ s ∈ ball (0 : ℂ) a₁, ‖deriv (Qc T B j Y n) s‖ ≤ M := fun s hs => by
    have hs := mem_ball_zero_iff.1 hs
    have hsub : closedBall s (a₂ - a₁) ⊆ closedBall 0 a₂ := closedBall_subset_closedBall' (by rw [dist_zero_right]; linarith)
    refine norm_deriv_le_of_forall_mem_sphere_norm_le (by linarith) ?_ fun z hz =>
      (g2 z (by simpa using hsub (sphere_subset_closedBall hz))).1
    refine (g5.mono ?_).diffContOnCl
    rw [closure_ball _ (by linarith)]
    exact hsub.trans (closedBall_subset_ball h21)
  have h6 := (convex_ball (0 : ℂ) a₁).norm_image_sub_le_of_norm_deriv_le (f := Qc T B j Y n) (C := M)
    (fun s hs => g5.differentiableAt (isOpen_ball.mem_nhds (ball_subset_ball h11.le hs))) h5 hta (mem_ball_zero_iff.2 h4)
  rw [h2]
  refine h6.trans ?_
  calc M * ‖Φ t - t‖ ≤ M * (2 * (ε / (2 * M))) := by gcongr; exact h3.trans (by gcongr; exact min_le_left _ _)
    _ = ε := by field_simp

end Setting

end seq

end MLC.Ident
