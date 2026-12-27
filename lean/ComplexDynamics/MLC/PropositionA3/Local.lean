/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.PropositionA3.Differentials

@[expose] public section

/-! # PropositionA3, Local

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)

section locid

/-- locally uniform convergence to a continuous function is continuous convergence -/
lemma tlu_tendsto {ι : Type*} {l : Filter ι} {F : ι → ℂ → ℂ} {f : ℂ → ℂ} {V : Set ℂ} (hV : IsOpen V)
    (h : TendstoLocallyUniformlyOn F f l V) (hf : ContinuousOn f V) {x : ℂ} (hx : x ∈ V) :
    Tendsto (fun z : ι × ℂ => F z.1 z.2) (l ×ˢ 𝓝 x) (𝓝 (f x)) := by
  have h1 := tendstoLocallyUniformlyOn_iff_forall_tendsto.1 h x hx
  rw [hV.nhdsWithin_eq hx] at h1
  have h2 : Tendsto (fun z : ι × ℂ => f z.2) (l ×ˢ 𝓝 x) (𝓝 (f x)) :=
    (hf.continuousAt (hV.mem_nhds hx)).tendsto.comp tendsto_snd
  rw [tendsto_uniformity_iff_dist_tendsto_zero] at h1
  rw [tendsto_iff_dist_tendsto_zero] at h2 ⊢
  refine squeeze_zero (fun _ => dist_nonneg) (fun z => ?_) (by simpa using h1.add h2)
  rw [dist_comm (f z.2)]
  exact dist_triangle _ _ _

lemma tendsto_comp2 {ι : Type*} {l : Filter ι} {F K : ι → ℂ → ℂ} {x k y : ℂ}
    (h1 : Tendsto (fun z : ι × ℂ => F z.1 z.2) (l ×ˢ 𝓝 k) (𝓝 y)) (h2 : Tendsto (fun z : ι × ℂ => K z.1 z.2) (l ×ˢ 𝓝 x) (𝓝 k)) :
    Tendsto (fun z : ι × ℂ => F z.1 (K z.1 z.2)) (l ×ˢ 𝓝 x) (𝓝 y) := by
  have h3 : Tendsto (fun z : ι × ℂ => (z.1, K z.1 z.2)) (l ×ˢ 𝓝 x) (l ×ˢ 𝓝 k) := tendsto_fst.prodMk h2
  exact h1.comp h3

/-- nonnegative functions with masses tending to `0` have limit `0` -/
lemma zero_of_integral {ι : Type*} {l : Filter ι} [l.NeBot] {V : Set ℂ} (hV : IsOpen V) {F G : ι → ℂ → ℝ} {y : ℝ} {x : ℂ}
    {t : ι → ℝ} (hx : x ∈ V) (hF : Tendsto (fun z : ι × ℂ => F z.1 z.2) (l ×ˢ 𝓝 x) (𝓝 y)) (hF0 : ∀ᶠ n in l, ∀ x ∈ V, 0 ≤ F n x)
    (hG : ∀ᶠ n in l, MeasureTheory.IntegrableOn (G n) V ∧ ∫ x in V, G n x ≤ t n ∧ ∀ x ∈ V, F n x ≤ G n x)
    (ht : Tendsto t l (𝓝 0)) : y ≤ 0 := by
  by_contra hne
  push Not at hne
  obtain ⟨pa, ha, pb, hb, hab⟩ := eventually_prod_iff.1 (hF.eventually (lt_mem_nhds (show y / 2 < y by linarith)))
  obtain ⟨s, hs, hs'⟩ := Metric.mem_nhds_iff.1 (inter_mem hb (hV.mem_nhds hx))
  have hvol : 0 < MeasureTheory.volume.real (ball x s) := by
    rw [MeasureTheory.measureReal_def]
    exact ENNReal.toReal_pos (measure_ball_pos _ _ hs).ne' MeasureTheory.measure_ball_lt_top.ne
  have hsV : ball x s ⊆ V := fun y hy => (hs' hy).2
  have h3 : ∀ᶠ n in l, y / 2 * MeasureTheory.volume.real (ball x s) ≤ t n := by
    filter_upwards [ha, hF0, hG] with n h4 h5 ⟨h6, h7, h8⟩
    refine le_trans ?_ h7
    have hsub : ∫ y in ball x s, G n y ≤ ∫ y in V, G n y := by
      refine MeasureTheory.setIntegral_mono_set h6 ?_ (Eventually.of_forall hsV)
      exact (MeasureTheory.ae_restrict_iff' hV.measurableSet).2 (Eventually.of_forall fun y hy => (h5 y hy).trans (h8 y hy))
    refine le_trans ?_ hsub
    have : ∫ _ in ball x s, y / 2 = y / 2 * MeasureTheory.volume.real (ball x s) := by
      rw [MeasureTheory.setIntegral_const, smul_eq_mul, mul_comm]
    rw [← this]
    refine MeasureTheory.setIntegral_mono_on (MeasureTheory.integrableOn_const MeasureTheory.measure_ball_lt_top.ne)
      (h6.mono_set hsV) measurableSet_ball fun z hz => ?_
    have a2 : y / 2 < F n z := hab h4 (hs' hz).1
    linarith [h8 z (hsV hz)]
  have h9 := ge_of_tendsto ht h3
  have : 0 < y / 2 * MeasureTheory.volume.real (ball x s) := by positivity
  linarith

/-- **The local argument of A.3.** `q` has order at least `-2` at `0` and does not vanish identically,
`K(x) = x + O(x²)`; if `K^* q / q` is real near `0`, then `K` is the identity. (With `K = x + γ x^{k+1} + ⋯` and `m` the
order of `q`, `K^* q / q = 1 + (m + 2k + 2) γ x^k + ⋯`, and `m + 2k + 2 > 0`.) -/
theorem local_id {q h K : ℂ → ℂ} (hh : AnalyticAt ℂ h 0) (hq : ∀ᶠ x in 𝓝[≠] (0 : ℂ), h x = x ^ 2 * q x)
    (hne : ¬ ∀ᶠ x in 𝓝 (0 : ℂ), h x = 0) (hK : AnalyticAt ℂ K 0) (hK0 : K 0 = 0) (hK1 : deriv K 0 = 1)
    (hr : ∀ᶠ x in 𝓝[≠] (0 : ℂ), (q (K x) * deriv K x ^ 2 / q x).im = 0) : ∀ᶠ x in 𝓝 (0 : ℂ), K x = x := by
  obtain ⟨k, g, hg, hg0, hhg⟩ := hh.exists_eventuallyEq_pow_smul_ne_zero_iff.2 hne
  -- `K x = x κ x`
  obtain ⟨κ, hκ, hKκ⟩ : ∃ κ : ℂ → ℂ, AnalyticAt ℂ κ 0 ∧ ∀ᶠ x in 𝓝 (0 : ℂ), K x = x * κ x := by
    have h1 : ((1 : ℕ) : ℕ∞) ≤ analyticOrderAt K 0 := by
      rw [Nat.cast_one, Order.one_le_iff_ne_zero, ne_eq, hK.analyticOrderAt_eq_zero, not_not]; exact hK0
    obtain ⟨κ, hκ, he⟩ := (natCast_le_analyticOrderAt hK).1 h1
    exact ⟨κ, hκ, he.mono fun x hx => by simpa using hx⟩
  have hdK : ∀ᶠ x in 𝓝 (0 : ℂ), deriv K x = κ x + x * deriv κ x := by
    filter_upwards [hKκ.eventually_nhds, hκ.eventually_analyticAt] with x hx hx'
    rw [EventuallyEq.deriv_eq hx]
    have h1 : deriv (fun x => x * κ x) x = _ := ((hasDerivAt_id' x).mul hx'.differentiableAt.hasDerivAt).deriv
    rw [h1, one_mul]
  have hκ1 : κ 0 = 1 := by have := hdK.self_of_nhds; rw [hK1] at this; simpa using this.symm
  have hKc : Tendsto K (𝓝 0) (𝓝 0) := by simpa [hK0] using hK.continuousAt.tendsto
  have hκne : ∀ᶠ x in 𝓝 (0 : ℂ), κ x ≠ 0 := hκ.continuousAt.eventually_ne (by rw [hκ1]; exact one_ne_zero)
  have hKp : Tendsto K (𝓝[≠] 0) (𝓝[≠] 0) := by
    refine tendsto_nhdsWithin_iff.2 ⟨hKc.mono_left nhdsWithin_le_nhds, ?_⟩
    filter_upwards [hKκ.filter_mono nhdsWithin_le_nhds, hκne.filter_mono nhdsWithin_le_nhds, self_mem_nhdsWithin] with x h1 h2 h3
    show K x ≠ 0
    rw [h1]; exact mul_ne_zero h3 h2
  -- the quotient
  set ρ : ℂ → ℂ := fun x => κ x ^ k * g (K x) * deriv K x ^ 2 / (κ x ^ 2 * g x) with hρ
  have hgK : AnalyticAt ℂ (fun x => g (K x)) 0 := AnalyticAt.comp (g := g) (by rwa [hK0]) hK
  have hden : κ 0 ^ 2 * g 0 ≠ 0 := by rw [hκ1]; simpa using hg0
  have hρa : AnalyticAt ℂ ρ 0 := (((hκ.pow k).mul hgK).mul (hK.deriv.pow 2)).div ((hκ.pow 2).mul hg) hden
  have hρ0 : ρ 0 = 1 := by simp only [hρ]; rw [hκ1, hK0, hK1]; simp [hg0]
  have hgne : ∀ᶠ x in 𝓝 (0 : ℂ), g x ≠ 0 := hg.continuousAt.eventually_ne hg0
  have hqg : ∀ᶠ x in 𝓝[≠] (0 : ℂ), q x = x ^ k * g x / x ^ 2 := by
    filter_upwards [hq, hhg.filter_mono nhdsWithin_le_nhds, self_mem_nhdsWithin] with x h1 h2 h3
    have h3 : x ≠ 0 := h3
    rw [eq_div_iff (pow_ne_zero 2 h3), mul_comm, ← h1, h2]; simp
  have hρq : ∀ᶠ x in 𝓝[≠] (0 : ℂ), ρ x = q (K x) * deriv K x ^ 2 / q x := by
    filter_upwards [hqg, hKp.eventually hqg, hKκ.filter_mono nhdsWithin_le_nhds, self_mem_nhdsWithin,
      hκne.filter_mono nhdsWithin_le_nhds, hgne.filter_mono nhdsWithin_le_nhds] with x h1 h2 h3 h4 h5 h6
    have h4 : x ≠ 0 := h4
    rw [h1, h2]
    simp only [hρ]
    have : K x ^ k = x ^ k * κ x ^ k := by rw [h3, mul_pow]
    rw [this]
    have h7 : K x ^ 2 = x ^ 2 * κ x ^ 2 := by rw [h3, mul_pow]
    rw [h7]; field_simp
  have him : ∀ᶠ x in 𝓝 (0 : ℂ), (ρ x).im = 0 := by
    have : ∀ᶠ x in 𝓝[≠] (0 : ℂ), (ρ x).im = 0 := by filter_upwards [hρq, hr] with x h1 h2; rw [h1, h2]
    rw [eventually_nhdsWithin_iff] at this
    filter_upwards [this] with x hx
    by_cases h : x = 0
    · rw [h, hρ0]; simp
    · exact hx h
  have hρ1 := Quad.eventually_const_of_real hρa him
  rw [hρ0] at hρ1
  -- suppose `K ≠ id`
  by_contra hcon
  have hcon' : ¬ ∀ᶠ x in 𝓝 (0 : ℂ), κ x - 1 = 0 := fun h => hcon <| by
    filter_upwards [h, hKκ] with x h1 h2; rw [h2, sub_eq_zero.1 h1, mul_one]
  obtain ⟨j, γ, hγ, hγ0, he⟩ := (hκ.sub analyticAt_const).exists_eventuallyEq_pow_smul_ne_zero_iff.2 hcon'
  have hj : j ≠ 0 := by
    rintro rfl
    have := he.self_of_nhds
    simp [hκ1] at this
    exact hγ0 this.symm
  obtain ⟨i, rfl⟩ : ∃ i, j = i + 1 := ⟨j - 1, by omega⟩
  have hκe : ∀ᶠ x in 𝓝 (0 : ℂ), κ x = 1 + x ^ (i + 1) * γ x := by
    filter_upwards [he] with x hx
    simp only [Pi.sub_apply, smul_eq_mul, sub_zero] at hx
    linear_combination hx
  have hdκ : ∀ᶠ x in 𝓝 (0 : ℂ), x * deriv κ x = x ^ (i + 1) * ((i + 1 : ℕ) * γ x + x * deriv γ x) := by
    filter_upwards [hκe.eventually_nhds, hγ.eventually_analyticAt] with x hx hx'
    rw [EventuallyEq.deriv_eq hx]
    have h1 := ((hasDerivAt_pow (i + 1) x).mul hx'.differentiableAt.hasDerivAt).const_add 1
    have h2 : deriv (fun x => 1 + x ^ (i + 1) * γ x) x = _ := h1.deriv
    rw [h2]; push_cast; ring
  -- `g (K x) - g x = x^{i+2} (⋯)`
  obtain ⟨d, hd, hgd⟩ : ∃ d : ℂ → ℂ, Tendsto d (𝓝[≠] 0) (𝓝 0) ∧ ∀ᶠ x in 𝓝[≠] (0 : ℂ), g (K x) - g x = x ^ (i + 1) * d x := by
    have hs : HasStrictDerivAt g (deriv g 0) 0 := hg.hasStrictDerivAt
    have hs2 : Tendsto (fun x => (K x, x)) (𝓝[≠] (0 : ℂ)) (𝓝 ((0 : ℂ), (0 : ℂ))) :=
      (hKc.prodMk_nhds tendsto_id).mono_left nhdsWithin_le_nhds
    have hO := (hs.isBigO_sub (f := g)).comp_tendsto hs2
    refine ⟨fun x => (g (K x) - g x) / x ^ (i + 1), ?_, ?_⟩
    · obtain ⟨c, hc⟩ := hO.bound
      refine squeeze_zero_norm' (a := fun x => c * (‖x‖ * ‖γ x‖)) ?_ ?_
      · filter_upwards [hc, hKκ.filter_mono nhdsWithin_le_nhds, hκe.filter_mono nhdsWithin_le_nhds, self_mem_nhdsWithin]
          with x h1 h2 h3 h4
        have h4 : x ≠ 0 := h4
        have h5 : 0 < ‖x ^ (i + 1)‖ := norm_pos_iff.2 (pow_ne_zero _ h4)
        rw [norm_div, div_le_iff₀ h5]
        refine h1.trans (le_of_eq ?_)
        show c * ‖K x - x‖ = _
        rw [h2, h3, show x * (1 + x ^ (i + 1) * γ x) - x = x * γ x * x ^ (i + 1) by ring, norm_mul, norm_mul]; ring
      · have h1 : Tendsto (fun x : ℂ => c * (‖x‖ * ‖γ x‖)) (𝓝 0) (𝓝 (c * (‖(0 : ℂ)‖ * ‖γ 0‖))) :=
          ((continuous_norm.tendsto 0).mul hγ.continuousAt.norm).const_mul c
        simp only [norm_zero, zero_mul, mul_zero] at h1
        exact h1.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with x h4
      have h4 : x ≠ 0 := h4
      field_simp
  have hcoef : ∀ᶠ x in 𝓝[≠] (0 : ℂ), γ x * (∑ l ∈ Finset.range k, κ x ^ l) * (g (K x) * deriv K x ^ 2) + d x * deriv K x ^ 2
      + g x * ((γ x + ((i + 1 : ℕ) * γ x + x * deriv γ x)) * (deriv K x + 1)) - g x * (γ x * (κ x + 1)) = 0 := by
    filter_upwards [hρ1.filter_mono nhdsWithin_le_nhds, hκe.filter_mono nhdsWithin_le_nhds, hdκ.filter_mono nhdsWithin_le_nhds,
      hdK.filter_mono nhdsWithin_le_nhds, hgd, self_mem_nhdsWithin, hκne.filter_mono nhdsWithin_le_nhds,
      hgne.filter_mono nhdsWithin_le_nhds] with x h1 h2 h3 h4 h5 h6 h7 h8
    have h6 : x ≠ 0 := h6
    have e1 : κ x ^ k * g (K x) * deriv K x ^ 2 = κ x ^ 2 * g x := by
      have : ρ x = 1 := h1
      simp only [hρ] at this
      rwa [div_eq_one_iff_eq (mul_ne_zero (pow_ne_zero 2 h7) h8)] at this
    have e2 : κ x ^ k - 1 = x ^ (i + 1) * (γ x * ∑ l ∈ Finset.range k, κ x ^ l) := by
      have := geom_sum_mul (κ x) k
      rw [← this]; rw [show κ x - 1 = x ^ (i + 1) * γ x by rw [h2]; ring]; ring
    have e3 : deriv K x - 1 = x ^ (i + 1) * (γ x + ((i + 1 : ℕ) * γ x + x * deriv γ x)) := by
      rw [h4, h3]; rw [show κ x = 1 + x ^ (i + 1) * γ x from h2]; ring
    have e4 : κ x - 1 = x ^ (i + 1) * γ x := by rw [h2]; ring
    have hx : x ^ (i + 1) ≠ 0 := pow_ne_zero _ h6
    refine (mul_eq_zero.1 ?_).resolve_left hx
    linear_combination e1 - (g (K x) * deriv K x ^ 2) * e2 - deriv K x ^ 2 * h5 - g x * (deriv K x + 1) * e3
      + g x * (κ x + 1) * e4
  have hlim : Tendsto (fun x => γ x * (∑ l ∈ Finset.range k, κ x ^ l) * (g (K x) * deriv K x ^ 2) + d x * deriv K x ^ 2
      + g x * ((γ x + ((i + 1 : ℕ) * γ x + x * deriv γ x)) * (deriv K x + 1)) - g x * (γ x * (κ x + 1))) (𝓝[≠] 0)
      (𝓝 (γ 0 * (∑ l ∈ Finset.range k, κ 0 ^ l) * (g (K 0) * deriv K 0 ^ 2) + 0 * deriv K 0 ^ 2
      + g 0 * ((γ 0 + ((i + 1 : ℕ) * γ 0 + 0 * deriv γ 0)) * (deriv K 0 + 1)) - g 0 * (γ 0 * (κ 0 + 1)))) := by
    have tγ := hγ.continuousAt.tendsto.mono_left (nhdsWithin_le_nhds (s := {0}ᶜ))
    have tκ := hκ.continuousAt.tendsto.mono_left (nhdsWithin_le_nhds (s := {0}ᶜ))
    have tg := hg.continuousAt.tendsto.mono_left (nhdsWithin_le_nhds (s := {0}ᶜ))
    have tgK := hgK.continuousAt.tendsto.mono_left (nhdsWithin_le_nhds (s := {0}ᶜ))
    have tK := hK.deriv.continuousAt.tendsto.mono_left (nhdsWithin_le_nhds (s := {0}ᶜ))
    have tdγ := hγ.deriv.continuousAt.tendsto.mono_left (nhdsWithin_le_nhds (s := {0}ᶜ))
    have tx : Tendsto (fun x : ℂ => x) (𝓝[≠] 0) (𝓝 0) := tendsto_id.mono_left nhdsWithin_le_nhds
    exact ((((tγ.mul (tendsto_finsetSum _ fun l _ => tκ.pow l)).mul (tgK.mul (tK.pow 2))).add (hd.mul (tK.pow 2))).add
      (tg.mul ((tγ.add ((tγ.const_mul _).add (tx.mul tdγ))).mul (tK.add_const 1)))).sub (tg.mul (tγ.mul (tκ.add_const 1)))
  have h0 := tendsto_nhds_unique (tendsto_const_nhds.congr' (hcoef.mono fun x hx => hx.symm)) hlim
  rw [hκ1, hK0, hK1] at h0
  simp only [one_pow, Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one] at h0
  have h1 : g 0 * γ 0 * ((k + 2 * (i + 1) : ℕ) : ℂ) = 0 := by push_cast at h0 ⊢; linear_combination -h0
  have h2 : ((k + 2 * (i + 1) : ℕ) : ℂ) ≠ 0 := Nat.cast_ne_zero.2 (by omega)
  exact mul_ne_zero (mul_ne_zero hg0 hγ0) h2 h1

/-- An ultrafilter version of "either bounded or tends to infinity". -/
lemma bdd_or_atTop {ι : Type*} (𝒰 : Ultrafilter ι) (N : ι → ℝ) : (∃ M, ∀ᶠ n in 𝒰, N n ≤ M) ∨ Tendsto N 𝒰 atTop := by
  by_cases h : ∃ M, ∀ᶠ n in 𝒰, N n ≤ M
  · exact Or.inl h
  · push Not at h
    refine Or.inr (tendsto_atTop.2 fun M => ?_)
    exact (h M).mono fun n hn => hn.le

/-- the limit near a pole has order at least `-2` and does not vanish identically -/
lemma PLim.germ {ι : Type*} {𝒰 : Ultrafilter ι} {κ : ι → Type} [∀ n, Fintype (κ n)] {e : ∀ n, κ n → ℂ} {w : ι → ℂ}
    {a : ∀ n, κ n → ℂ} {S : Set ℂ} {σ : ℝ} {N : ι → ℝ} {q : ℂ → ℂ} (L : PLim 𝒰 e w a S σ N q) (hσ : 0 < σ)
    (i₀ : ∀ n, κ n) (h0 : ∀ n, e n (i₀ n) = 0) (h0S : (0 : ℂ) ∈ S) (hSs : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → σ ≤ ‖x - y‖)
    (hlow : ∃ k > 0, ∀ᶠ n in 𝒰, k ≤ ‖w n‖ ∨ k ≤ ‖a n (i₀ n)‖) :
    ∃ h : ℂ → ℂ, AnalyticAt ℂ h 0 ∧ (∀ᶠ x in 𝓝[≠] (0 : ℂ), h x = x ^ 2 * q x) ∧ ¬ ∀ᶠ x in 𝓝 (0 : ℂ), h x = 0 := by
  obtain ⟨h, h1, h2, h3, h4⟩ := L.pole 0 h0S i₀ (by simp only [h0]; exact tendsto_const_nhds)
  have hr : 0 < σ / 4 := by positivity
  have hb : ball (0 : ℂ) (σ / 4) ∈ 𝓝 0 := ball_mem_nhds _ hr
  have ha : AnalyticAt ℂ h 0 := h1.analyticAt hb
  have hq : ∀ᶠ x in 𝓝[≠] (0 : ℂ), h x = x ^ 2 * q x := by
    filter_upwards [mem_nhdsWithin_of_mem_nhds hb, self_mem_nhdsWithin] with x hx hx'
    simpa using h2 x hx hx'
  refine ⟨h, ha, hq, fun hz => ?_⟩
  have hNn : ∀ n, ‖(N n : ℂ)‖ = N n := fun n => by
    rw [Complex.norm_real, Real.norm_of_nonneg (zero_le_one.trans (L.one_le n))]
  rcases bdd_or_atTop 𝒰 N with ⟨M, hM⟩ | hN
  · obtain ⟨k, hk, hlow⟩ := hlow
    have key : ∀ u : ι → ℂ, (∀ᶠ n in 𝒰, k ≤ ‖u n‖) → ∀ y, Tendsto (fun n => u n / N n) 𝒰 (𝓝 y) → y ≠ 0 := by
      intro u hu y hy h0
      rw [h0] at hy
      obtain ⟨n0, hn0⟩ := hM.exists
      have hM1 : 0 < M := by linarith [L.one_le n0]
      obtain ⟨n, h5, h6, h7⟩ := ((Metric.tendsto_nhds.1 hy (k / M) (by positivity)).and (hu.and hM)).exists
      have hN := L.one_le n
      rw [dist_zero_right, norm_div, hNn, div_lt_div_iff₀ (by linarith) hM1] at h5
      nlinarith
    rcases Ultrafilter.eventually_or.1 hlow with h5 | h5
    · exact key _ h5 _ h3 hz.self_of_nhds
    · refine key _ h5 _ h4 ?_
      have : h =ᶠ[𝓝 0] fun _ => 0 := hz
      rw [this.deriv_eq]; simp
  · obtain ⟨t₀, t₁, ht, hq'⟩ := L.affine hN
    have hev : ∀ᶠ x in 𝓝[≠] (0 : ℂ), t₀ + t₁ * x = 0 := by
      filter_upwards [hq, hz.filter_mono nhdsWithin_le_nhds, mem_nhdsWithin_of_mem_nhds (ball_mem_nhds 0 hσ),
        self_mem_nhdsWithin] with x h5 h6 h7 h8
      have h8 : x ≠ 0 := h8
      rw [← hq' x fun hx => ?_]
      · rw [h6] at h5; exact (mul_eq_zero.1 h5.symm).resolve_left (pow_ne_zero 2 h8)
      · have := hSs x hx 0 h0S h8
        rw [mem_ball, dist_eq_norm] at h7; linarith
    have hc : ContinuousAt (fun x : ℂ => t₀ + t₁ * x) 0 := by fun_prop
    have ht0 : t₀ = 0 := by
      have h5 := tendsto_nhds_unique (tendsto_const_nhds.congr' (hev.mono fun x hx => hx.symm))
        (hc.tendsto.mono_left (nhdsWithin_le_nhds (s := {0}ᶜ)))
      simpa using h5.symm
    obtain ⟨x, h5, h6⟩ := (hev.and self_mem_nhdsWithin).exists
    have h6 : x ≠ 0 := h6
    rw [ht0, zero_add] at h5
    rcases ht with ht | ht
    · exact ht ht0
    · exact ht ((mul_eq_zero.1 h5).resolve_right h6)

/-- the defect of the limit vanishes at a point -/
lemma defect_lim {ι : Type*} {l : Filter ι} [l.NeBot] {V : Set ℂ} (hV : IsOpen V) {A P : ι → ℂ → ℂ} {N : ι → ℝ}
    (hN : ∀ n, 1 ≤ N n) {α β x : ℂ} (hx : x ∈ V) {G : ι → ℂ → ℝ} {t : ι → ℝ}
    (tA : Tendsto (fun z : ι × ℂ => A z.1 z.2 / N z.1) (l ×ˢ 𝓝 x) (𝓝 α))
    (tP : Tendsto (fun z : ι × ℂ => P z.1 z.2 / N z.1) (l ×ˢ 𝓝 x) (𝓝 β))
    (hG : ∀ᶠ n in l, MeasureTheory.IntegrableOn (G n) V ∧ ∫ x in V, G n x ≤ t n ∧
      ∀ x ∈ V, ‖A n x - P n x‖ + ‖P n x‖ - ‖A n x‖ ≤ G n x) (ht : Tendsto t l (𝓝 0)) :
    ‖α - β‖ + ‖β‖ - ‖α‖ = 0 := by
  have tri : ∀ A P : ℂ, 0 ≤ ‖A - P‖ + ‖P‖ - ‖A‖ := fun A P => by
    have := norm_sub_norm_le A P; linarith
  have pos : ∀ n, 0 < N n := fun n => one_pos.trans_le (hN n)
  refine le_antisymm ?_ (tri α β)
  refine zero_of_integral hV (F := fun n y => ‖A n y / N n - P n y / N n‖ + ‖P n y / N n‖ - ‖A n y / N n‖)
    (G := G) (t := t) hx (((tA.sub tP).norm.add tP.norm).sub tA.norm) (Eventually.of_forall fun n y _ => tri _ _) ?_ ht
  filter_upwards [hG] with n ⟨h1, h2, h3⟩
  refine ⟨h1, h2, fun y hy => ?_⟩
  have e : ‖A n y / N n - P n y / N n‖ + ‖P n y / N n‖ - ‖A n y / N n‖ = (‖A n y - P n y‖ + ‖P n y‖ - ‖A n y‖) / N n := by
    rw [← sub_div, norm_div, norm_div, norm_div, Complex.norm_real, Real.norm_of_nonneg (pos n).le]; ring
  show ‖A n y / N n - P n y / N n‖ + ‖P n y / N n‖ - ‖A n y / N n‖ ≤ _
  rw [e]
  exact (div_le_self (tri _ _) (hN n)).trans (h3 y hy)

/-- **The return is close to the identity near `0`.** `K n` is the return map or its inverse branch in the coordinate `x`;
the masses `t n` of the defects tend to `0`. -/
theorem near_id {ι : Type*} {𝒰 : Ultrafilter ι} {κ : ι → Type} [∀ n, Fintype (κ n)] {e : ∀ n, κ n → ℂ} {w : ι → ℂ}
    {a : ∀ n, κ n → ℂ} {S : Set ℂ} {σ : ℝ} {N : ι → ℝ} {q : ℂ → ℂ} (L : PLim 𝒰 e w a S σ N q) (hσ : 0 < σ)
    (i₀ : ∀ n, κ n) (h0 : ∀ n, e n (i₀ n) = 0) (h0S : (0 : ℂ) ∈ S) (hS : IsClosed S)
    (hSs : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → σ ≤ ‖x - y‖)
    (hlow : ∃ k > 0, ∀ᶠ n in 𝒰, k ≤ ‖w n‖ ∨ k ≤ ‖a n (i₀ n)‖) {r : ℝ} (hr : 0 < r) {K : ι → ℂ → ℂ} {R : ℝ}
    (hK : ∀ᶠ n in 𝒰, DifferentiableOn ℂ (K n) (ball 0 r) ∧ ∀ x ∈ ball (0 : ℂ) r, ‖K n x‖ ≤ R)
    (hK0 : ∀ᶠ n in 𝒰, K n 0 = 0) (hK1 : Tendsto (fun n => deriv (K n) 0) 𝒰 (𝓝 1)) {G : ι → ℂ → ℝ} {t : ι → ℝ}
    (hG : (∀ᶠ n in 𝒰, MeasureTheory.IntegrableOn (G n) (ball 0 r \ {0}) ∧ ∫ x in ball 0 r \ {0}, G n x ≤ t n ∧
        ∀ x ∈ ball (0 : ℂ) r \ {0}, ‖pfr (e n) (w n) (a n) (K n x) * deriv (K n) x ^ 2 - pfr (e n) (w n) (a n) x‖ +
          ‖pfr (e n) (w n) (a n) x‖ - ‖pfr (e n) (w n) (a n) (K n x) * deriv (K n) x ^ 2‖ ≤ G n x) ∨
      ∀ᶠ n in 𝒰, MeasureTheory.IntegrableOn (G n) (ball 0 r \ {0}) ∧ ∫ x in ball 0 r \ {0}, G n x ≤ t n ∧
        ∀ x ∈ ball (0 : ℂ) r \ {0}, ‖pfr (e n) (w n) (a n) x - pfr (e n) (w n) (a n) (K n x) * deriv (K n) x ^ 2‖ +
          ‖pfr (e n) (w n) (a n) (K n x) * deriv (K n) x ^ 2‖ - ‖pfr (e n) (w n) (a n) x‖ ≤ G n x)
    (ht : Tendsto t 𝒰 (𝓝 0)) : IdAt (𝒰 : Filter ι) K 0 := by
  obtain ⟨h, hh, hq, hne⟩ := L.germ hσ i₀ h0 h0S hSs hlow
  obtain ⟨k, hk, hkc⟩ := montel (𝒰 := 𝒰) (isOpen_ball (x := (0 : ℂ)) (ε := r)) (F := K) (by
    intro x hx
    obtain ⟨s, hs, hs'⟩ := Metric.isOpen_iff.1 isOpen_ball x hx
    exact ⟨s, hs, R, hK.mono fun n hn => ⟨hn.1.mono hs', fun y hy => hn.2 y (hs' hy)⟩⟩)
  have h0r : (0 : ℂ) ∈ ball (0 : ℂ) r := mem_ball_self hr
  have hdc : TendstoLocallyUniformlyOn (fun n => deriv (K n)) (deriv k) 𝒰 (ball 0 r) :=
    hkc.deriv (hK.mono fun n hn => hn.1) isOpen_ball
  have k0 : k 0 = 0 := tendsto_nhds_unique (hkc.tendsto_at h0r)
    (tendsto_const_nhds.congr' (hK0.mono fun n hn => hn.symm))
  have k1 : deriv k 0 = 1 := tendsto_nhds_unique (hdc.tendsto_at h0r) hK1
  have hka : AnalyticAt ℂ k 0 := hk.analyticAt (isOpen_ball.mem_nhds h0r)
  have hkne : ∀ᶠ x in 𝓝[≠] (0 : ℂ), k x ≠ 0 := by
    have := hka.differentiableAt.hasDerivAt.eventually_ne (c := 0) (by rw [k1]; exact one_ne_zero)
    exact this
  have hSn : ∀ᶠ y in 𝓝 (0 : ℂ), y ∈ S → y = 0 := by
    filter_upwards [ball_mem_nhds (0 : ℂ) hσ] with y hy hyS
    by_contra hy0
    have := hSs y hyS 0 h0S hy0
    rw [mem_ball, dist_eq_norm] at hy; linarith
  have hqc : ContinuousOn q Sᶜ := L.diff.continuousOn
  have hNn : ∀ n, ‖(N n : ℂ)‖ = N n := fun n => by
    rw [Complex.norm_real, Real.norm_of_nonneg (zero_le_one.trans (L.one_le n))]
  -- the defect of the limit vanishes
  have hreal : ∀ᶠ x in 𝓝[≠] (0 : ℂ), (q (k x) * deriv k x ^ 2 / q x).im = 0 := by
    have hktend : Tendsto k (𝓝[≠] 0) (𝓝 0) := by
      have := hka.continuousAt.tendsto; rw [k0] at this; exact this.mono_left nhdsWithin_le_nhds
    filter_upwards [hkne, mem_nhdsWithin_of_mem_nhds (isOpen_ball.mem_nhds h0r), self_mem_nhdsWithin,
      hSn.filter_mono nhdsWithin_le_nhds, hktend.eventually hSn] with x hx1 hx2 hx3 hx4 hx5
    have hx3 : x ≠ 0 := hx3
    have hxS : x ∉ S := fun h => hx3 (hx4 h)
    have hkS : k x ∉ S := fun h => hx1 (hx5 h)
    by_cases hqx : q x = 0
    · rw [hqx]; simp
    have tP : Tendsto (fun z : ι × ℂ => pfr (e z.1) (w z.1) (a z.1) z.2 / N z.1) (↑𝒰 ×ˢ 𝓝 x) (𝓝 (q x)) :=
      tlu_tendsto hS.isOpen_compl L.conv hqc hxS
    have tk : Tendsto (fun z : ι × ℂ => K z.1 z.2) (↑𝒰 ×ˢ 𝓝 x) (𝓝 (k x)) :=
      tlu_tendsto isOpen_ball hkc hk.continuousOn hx2
    have td : Tendsto (fun z : ι × ℂ => deriv (K z.1) z.2) (↑𝒰 ×ˢ 𝓝 x) (𝓝 (deriv k x)) :=
      tlu_tendsto isOpen_ball hdc (hk.deriv isOpen_ball).continuousOn hx2
    have tP2 : Tendsto (fun z : ι × ℂ => pfr (e z.1) (w z.1) (a z.1) (K z.1 z.2) / N z.1) (↑𝒰 ×ˢ 𝓝 x) (𝓝 (q (k x))) :=
      tendsto_comp2 (F := fun n y => pfr (e n) (w n) (a n) y / N n) (tlu_tendsto hS.isOpen_compl L.conv hqc hkS) tk
    have tA := tP2.mul (td.pow 2)
    set V : Set ℂ := ball 0 r \ {0}
    have hV : IsOpen V := isOpen_ball.sdiff isClosed_singleton
    have hxV : x ∈ V := ⟨hx2, hx3⟩
    have tA' : Tendsto (fun z : ι × ℂ => (pfr (e z.1) (w z.1) (a z.1) (K z.1 z.2) * deriv (K z.1) z.2 ^ 2) / N z.1)
        (↑𝒰 ×ˢ 𝓝 x) (𝓝 (q (k x) * deriv k x ^ 2)) := tA.congr fun z => by rw [div_mul_eq_mul_div]
    rcases hG with h5 | h5
    · have h7 := defect_lim hV (A := fun n y => pfr (e n) (w n) (a n) (K n y) * deriv (K n) y ^ 2)
        (P := fun n y => pfr (e n) (w n) (a n) y) L.one_le hxV tA' tP h5 ht
      rw [add_comm ‖_ - _‖] at h7
      by_cases hA : q (k x) * deriv k x ^ 2 = 0
      · rw [hA]; simp
      · have h8 := (Quad.ratio_of_defect hA h7).1
        rw [← inv_div, h8, ← Complex.ofReal_inv, Complex.ofReal_im]
    · have h7 := defect_lim hV (P := fun n y => pfr (e n) (w n) (a n) (K n y) * deriv (K n) y ^ 2)
        (A := fun n y => pfr (e n) (w n) (a n) y) L.one_le hxV tP tA' h5 ht
      rw [add_comm ‖_ - _‖] at h7
      rw [(Quad.ratio_of_defect hqx h7).1, Complex.ofReal_im]
  have hid := local_id hh hq hne hka k0 k1 hreal
  obtain ⟨s, hs, hs'⟩ := Metric.mem_nhds_iff.1 hid
  set u := min (s / 2) (r / 2)
  have hu : 0 < u := by positivity
  refine ⟨u, hu, fun ε hε => ?_⟩
  have hcpt : TendstoUniformlyOn K k 𝒰 (closedBall 0 u) :=
    (tendstoLocallyUniformlyOn_iff_forall_isCompact isOpen_ball).1 hkc _
      (closedBall_subset_ball (by have := min_le_right (s / 2) (r / 2); show u < r; linarith)) (isCompact_closedBall _ _)
  filter_upwards [Metric.tendstoUniformlyOn_iff.1 hcpt ε hε] with n hn y hy
  have h1 := hn y (ball_subset_closedBall hy)
  have h2 : k y = y := hs' (ball_subset_ball (by have := min_le_left (s / 2) (r / 2); show u ≤ s; linarith) hy)
  rw [h2, dist_comm, dist_eq_norm] at h1
  exact h1.le

end locid

end MLC.Ident
