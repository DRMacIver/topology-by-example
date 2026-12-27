/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.PropositionA3.Mass

@[expose] public section

/-! # PropositionA3, Differentials

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)

/-! ## Limits of Levin's differentials ([Jas26b, Lemma 6.4] in the form used in A.3) -/

section pfrac
open Quad (tau0 tau1 rem cell ctr Cell)

/-- a sum of principal parts with one common double coefficient -/
noncomputable def pfr {κ : Type} [Fintype κ] (e : κ → ℂ) (w : ℂ) (a : κ → ℂ) (x : ℂ) : ℂ :=
  ∑ i, (w / (x - e i) ^ 2 + a i / (x - e i))

lemma pfr_split {κ : Type} [Fintype κ] [DecidableEq κ] (e : κ → ℂ) (w : ℂ) (a : κ → ℂ) (i₀ : κ) (x : ℂ) :
    pfr e w a x = w / (x - e i₀) ^ 2 + a i₀ / (x - e i₀) + ∑ i ∈ Finset.univ.erase i₀, rem (e i) w (a i) x +
      (∑ i ∈ Finset.univ.erase i₀, tau0 (e i) w (a i) + (∑ i ∈ Finset.univ.erase i₀, tau1 (e i) w (a i)) * x) := by
  have : ∑ i ∈ Finset.univ.erase i₀, rem (e i) w (a i) x = ∑ i ∈ Finset.univ.erase i₀, (w / (x - e i) ^ 2 + a i / (x - e i))
      - (∑ i ∈ Finset.univ.erase i₀, tau0 (e i) w (a i) + (∑ i ∈ Finset.univ.erase i₀, tau1 (e i) w (a i)) * x) := by
    rw [Finset.sum_mul, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]; rfl
  rw [pfr, ← Finset.add_sum_erase _ _ (Finset.mem_univ i₀), this]; ring

/-- separated points: the sum of `|e|^{-3}` is bounded -/
lemma exists_cube {σ : ℝ} (hσ : 0 < σ) : ∃ K : ℝ, 0 ≤ K ∧ ∀ (κ : Type) [Fintype κ] [DecidableEq κ] (e : κ → ℂ) (i₀ : κ),
    e i₀ = 0 → (∀ i k, i ≠ k → σ ≤ ‖e i - e k‖) → ∑ i ∈ Finset.univ.erase i₀, 1 / ‖e i‖ ^ 3 ≤ K := by
  set h := σ / 4 with hh
  have hh0 : 0 < h := by positivity
  refine ⟨∑' k : Cell, (2 / h) ^ 3 * (1 / ‖k‖ ^ 3), tsum_nonneg fun k => by positivity, ?_⟩
  intro κ _ _ e i₀ h0 hs
  have hge : ∀ i ∈ Finset.univ.erase i₀, 4 * h ≤ ‖e i‖ := fun i hi => by
    have := hs i i₀ (Finset.ne_of_mem_erase hi); rw [h0, sub_zero] at this; linarith
  have hinj : InjOn (fun i => cell h (e i)) (Finset.univ.erase i₀ : Finset κ) := by
    intro i _ k _ hik
    by_contra hne
    have h1 := Quad.dist_ctr_cell hh0 (e i)
    have h2 := Quad.dist_ctr_cell hh0 (e k)
    have hik : cell h (e i) = cell h (e k) := hik
    rw [← hik, norm_sub_rev] at h2
    have h3 := hs i k hne
    have h4 := norm_sub_le_norm_sub_add_norm_sub (e i) (ctr h (cell h (e i))) (e k)
    linarith
  have hsum : Summable fun k : Cell => (2 / h) ^ 3 * (1 / ‖k‖ ^ 3) := Quad.summable_cell.mul_left _
  calc _ ≤ ∑ i ∈ Finset.univ.erase i₀, (2 / h) ^ 3 * (1 / ‖cell h (e i)‖ ^ 3) := by
        refine Finset.sum_le_sum fun i hi => ?_
        have hi' := hge i hi
        have h1 := Quad.dist_ctr_cell hh0 (e i)
        have h2 := Quad.norm_ctr_ge hh0 (cell h (e i))
        have h3 : ‖ctr h (cell h (e i))‖ ≤ ‖e i‖ + ‖e i - ctr h (cell h (e i))‖ := by
          have := norm_sub_norm_le (ctr h (cell h (e i))) (e i); rw [norm_sub_rev] at this; linarith
        have h4 : h * ‖cell h (e i)‖ ≤ 2 * ‖e i‖ := by linarith
        have h5 : 0 < ‖cell h (e i)‖ := by
          rw [norm_pos_iff]; intro hz
          rw [hz] at h1
          have : ctr h 0 = 0 := by simp [ctr, Complex.ext_iff]
          rw [this, sub_zero] at h1; linarith
        have h6 : 0 < ‖e i‖ := by linarith
        have h7 : (2 / h) ^ 3 * (1 / ‖cell h (e i)‖ ^ 3) = 1 / (h * ‖cell h (e i)‖ / 2) ^ 3 := by field_simp
        rw [h7]
        refine one_div_le_one_div_of_le (by positivity) ?_
        gcongr; linarith
    _ = ∑ k ∈ (Finset.univ.erase i₀).image fun i => cell h (e i), (2 / h) ^ 3 * (1 / ‖k‖ ^ 3) :=
        (Finset.sum_image (f := fun k : Cell => (2 / h) ^ 3 * (1 / ‖k‖ ^ 3)) hinj).symm
    _ ≤ _ := hsum.sum_le_tsum _ fun k _ => by positivity

/-- the sum of the remainders grows at most like `|x|⁴`, away from the poles -/
lemma exists_core {σ C : ℝ} (hσ : 0 < σ) (hC : 0 ≤ C) : ∃ M : ℝ, 0 ≤ M ∧ ∀ (κ : Type) [Fintype κ] [DecidableEq κ]
    (e : κ → ℂ) (i₀ : κ) (w : ℂ) (a : κ → ℂ), e i₀ = 0 → (∀ i k, i ≠ k → σ ≤ ‖e i - e k‖) → ‖w‖ ≤ 1 → (∀ i, ‖a i‖ ≤ C) →
    ∀ (x : ℂ) (d : ℝ), 0 < d → d ≤ 1 → (∀ i, i ≠ i₀ → d ≤ ‖x - e i‖) →
      ‖∑ i ∈ Finset.univ.erase i₀, rem (e i) w (a i) x‖ ≤ M * (1 + ‖x‖) ^ 4 / d ^ 2 := by
  obtain ⟨K, hK, hKs⟩ := exists_cube hσ
  set D : ℝ := 8 * (1 + C + (1 / σ ^ 2 + C / σ + 2 / σ ^ 3 + C / σ ^ 2)) + (8 + 2 * C) with hD
  have hD0 : 0 ≤ D := by positivity
  refine ⟨D * K, by positivity, ?_⟩
  intro κ _ _ e i₀ w a h0 hs hw ha x d hd hd1 hx
  set R := 1 + ‖x‖ with hR
  have hR1 : 1 ≤ R := by rw [hR]; linarith [norm_nonneg x]
  have hd2 : (1 : ℝ) ≤ 1 / d ^ 2 := by rw [le_div_iff₀ (by positivity)]; nlinarith
  refine (norm_sum_le _ _).trans ?_
  have term : ∀ i ∈ Finset.univ.erase i₀, ‖rem (e i) w (a i) x‖ ≤ D * R ^ 4 / d ^ 2 * (1 / ‖e i‖ ^ 3) := by
    intro i hi
    have hi' := Finset.ne_of_mem_erase hi
    have hge : σ ≤ ‖e i‖ := by have := hs i i₀ hi'; rwa [h0, sub_zero] at this
    have he0 : 0 < ‖e i‖ := by linarith
    have hxi := hx i hi'
    by_cases h2 : 2 * R ≤ ‖e i‖
    · refine (Quad.norm_rem_le (by linarith : 0 < R) hw (ha i) (by linarith) h2).trans ?_
      rw [div_eq_mul_one_div]
      gcongr
      have h5 : 8 * R + 2 * C * R ^ 2 ≤ (8 + 2 * C) * R ^ 4 := by
        have a1 : R ≤ R ^ 4 := by simpa using pow_le_pow_right₀ hR1 (by norm_num : 1 ≤ 4)
        have a2 : R ^ 2 ≤ R ^ 4 := pow_le_pow_right₀ hR1 (by norm_num)
        nlinarith
      calc _ ≤ (8 + 2 * C) * R ^ 4 := h5
        _ ≤ D * R ^ 4 := by gcongr; rw [hD]; have : 0 ≤ 8 * (1 + C + (1 / σ ^ 2 + C / σ + 2 / σ ^ 3 + C / σ ^ 2)) := by positivity
                            linarith
        _ ≤ D * R ^ 4 / d ^ 2 := by rw [div_eq_mul_one_div]; exact le_mul_of_one_le_right (by positivity) hd2
    · push Not at h2
      have b : ‖rem (e i) w (a i) x‖ ≤ (1 + C + (1 / σ ^ 2 + C / σ + 2 / σ ^ 3 + C / σ ^ 2)) * R / d ^ 2 := by
        have t1 : ‖w / (x - e i) ^ 2‖ ≤ 1 / d ^ 2 := by rw [norm_div, norm_pow]; gcongr
        have t2 : ‖a i / (x - e i)‖ ≤ C / d ^ 2 := by
          rw [norm_div]
          have := ha i
          have hd3 : d ^ 2 ≤ ‖x - e i‖ := by nlinarith
          gcongr
        have t3 : ‖tau0 (e i) w (a i)‖ ≤ 1 / σ ^ 2 + C / σ := by
          refine (norm_sub_le _ _).trans ?_
          rw [norm_div, norm_div, norm_pow]; have := ha i; gcongr
        have t4 : ‖tau1 (e i) w (a i)‖ ≤ 2 / σ ^ 3 + C / σ ^ 2 := by
          refine (norm_sub_le _ _).trans ?_
          rw [norm_div, norm_div, norm_pow, norm_pow, norm_mul, Complex.norm_ofNat]; have := ha i
          gcongr; linarith
        have t5 : ‖rem (e i) w (a i) x‖ ≤ 1 / d ^ 2 + C / d ^ 2 + ((1 / σ ^ 2 + C / σ) + (2 / σ ^ 3 + C / σ ^ 2) * R) := by
          refine (norm_sub_le _ _).trans (add_le_add ((norm_add_le _ _).trans (add_le_add t1 t2))
            ((norm_add_le _ _).trans (add_le_add t3 ?_)))
          rw [norm_mul]; gcongr; linarith
        refine t5.trans ?_
        have e1 : (1 + C + (1 / σ ^ 2 + C / σ + 2 / σ ^ 3 + C / σ ^ 2)) * R / d ^ 2 =
          (1 + C) * R * (1 / d ^ 2) + ((1 / σ ^ 2 + C / σ) * R + (2 / σ ^ 3 + C / σ ^ 2) * R) * (1 / d ^ 2) := by ring
        rw [e1]
        refine add_le_add ?_ ?_
        · calc 1 / d ^ 2 + C / d ^ 2 = (1 + C) * 1 * (1 / d ^ 2) := by ring
            _ ≤ _ := by gcongr
        · calc _ ≤ (1 / σ ^ 2 + C / σ) * R + (2 / σ ^ 3 + C / σ ^ 2) * R := by
                gcongr; exact le_mul_of_one_le_right (by positivity) hR1
            _ ≤ _ := le_mul_of_one_le_right (by positivity) hd2
      refine b.trans ?_
      have h3 : 1 ≤ (2 * R) ^ 3 * (1 / ‖e i‖ ^ 3) := by
        rw [mul_one_div, ← div_pow]; exact one_le_pow₀ ((one_le_div he0).2 h2.le)
      set E := 1 + C + (1 / σ ^ 2 + C / σ + 2 / σ ^ 3 + C / σ ^ 2)
      have hE : 0 ≤ E := by positivity
      calc E * R / d ^ 2 ≤ E * R / d ^ 2 * ((2 * R) ^ 3 * (1 / ‖e i‖ ^ 3)) := le_mul_of_one_le_right (by positivity) h3
        _ = 8 * E * R ^ 4 / d ^ 2 * (1 / ‖e i‖ ^ 3) := by ring
        _ ≤ _ := by gcongr; rw [hD]; linarith
  refine (Finset.sum_le_sum term).trans ?_
  rw [← Finset.mul_sum]
  calc _ ≤ D * R ^ 4 / d ^ 2 * K := by gcongr; exact hKs κ e i₀ h0 hs
    _ = _ := by ring

end pfrac

section plim
open Quad (tau0 tau1 rem)
variable {ι : Type*} {𝒰 : Ultrafilter ι} {κ : ι → Type} [∀ n, Fintype (κ n)]

lemma diff_term (w a e : ℂ) {x : ℂ} (h : x - e ≠ 0) :
    DifferentiableAt ℂ (fun x => w / (x - e) ^ 2 + a / (x - e)) x := by
  have h1 : DifferentiableAt ℂ (fun x : ℂ => x - e) x := by fun_prop
  exact ((differentiableAt_const w).div (h1.pow 2) (pow_ne_zero 2 h)).add ((differentiableAt_const a).div h1 h)

/-- `q` is the limit of the sums `pfr` divided by `N ≥ 1`, off the limit set `S` of the poles. -/
structure PLim (𝒰 : Ultrafilter ι) (e : ∀ n, κ n → ℂ) (w : ι → ℂ) (a : ∀ n, κ n → ℂ) (S : Set ℂ) (σ : ℝ)
    (N : ι → ℝ) (q : ℂ → ℂ) : Prop where
  one_le : ∀ n, 1 ≤ N n
  diff : DifferentiableOn ℂ q Sᶜ
  conv : TendstoLocallyUniformlyOn (fun n x => pfr (e n) (w n) (a n) x / N n) q 𝒰 Sᶜ
  growth : ∃ M : ℝ, 0 ≤ M ∧ ∀ x ∉ S, ∀ d : ℝ, 0 < d → d ≤ 1 → (∀ s ∈ S, d ≤ ‖x - s‖) →
    ‖q x‖ ≤ M * (1 + ‖x‖) ^ 4 / d ^ 2
  pole : ∀ b ∈ S, ∀ i : ∀ n, κ n, Tendsto (fun n => e n (i n)) 𝒰 (𝓝 b) → ∃ h : ℂ → ℂ,
    DifferentiableOn ℂ h (ball b (σ / 4)) ∧ (∀ x ∈ ball b (σ / 4), x ≠ b → h x = (x - b) ^ 2 * q x) ∧
    Tendsto (fun n => w n / N n) 𝒰 (𝓝 (h b)) ∧ Tendsto (fun n => a n (i n) / N n) 𝒰 (𝓝 (deriv h b))
  affine : Tendsto N 𝒰 atTop → ∃ t₀ t₁ : ℂ, (t₀ ≠ 0 ∨ t₁ ≠ 0) ∧ ∀ x ∉ S, q x = t₀ + t₁ * x

theorem exists_plim {e : ∀ n, κ n → ℂ} {w : ι → ℂ} {a : ∀ n, κ n → ℂ} {S : Set ℂ} {σ C : ℝ} (hσ : 0 < σ)
    (hC : 0 ≤ C) (i₀ : ∀ n, κ n) (h0 : ∀ n, e n (i₀ n) = 0) (hs : ∀ n, ∀ i k, i ≠ k → σ ≤ ‖e n i - e n k‖)
    (hw : ∀ n, ‖w n‖ ≤ 1) (ha : ∀ n i, ‖a n i‖ ≤ C) (hS : IsClosed S) (hSs : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → σ ≤ ‖x - y‖)
    (hc : LocConv (𝒰 : Filter ι) (fun n => range (e n)) S) : ∃ N q, PLim 𝒰 e w a S σ N q := by
  classical
  obtain ⟨M, hM, hcore⟩ := exists_core hσ hC
  set T0 : ι → ℂ := fun n => ∑ i ∈ Finset.univ.erase (i₀ n), tau0 (e n i) (w n) (a n i)
  set T1 : ι → ℂ := fun n => ∑ i ∈ Finset.univ.erase (i₀ n), tau1 (e n i) (w n) (a n i)
  set N : ι → ℝ := fun n => max 1 (max ‖T0 n‖ ‖T1 n‖)
  have hN1 : ∀ n, 1 ≤ N n := fun n => le_max_left _ _
  have hN0 : ∀ n, ‖T0 n‖ ≤ N n := fun n => (le_max_left _ _).trans (le_max_right _ _)
  have hN2 : ∀ n, ‖T1 n‖ ≤ N n := fun n => (le_max_right _ _).trans (le_max_right _ _)
  have hNn : ∀ n, ‖(N n : ℂ)‖ = N n := fun n => by
    rw [Complex.norm_real, Real.norm_of_nonneg (zero_le_one.trans (hN1 n))]
  set P : ι → ℂ → ℂ := fun n x => pfr (e n) (w n) (a n) x
  have hsplit : ∀ n x, P n x = w n / x ^ 2 + a n (i₀ n) / x +
      ∑ i ∈ Finset.univ.erase (i₀ n), rem (e n i) (w n) (a n i) x + (T0 n + T1 n * x) := fun n x => by
    have := pfr_split (e n) (w n) (a n) (i₀ n) x
    rwa [h0 n, sub_zero] at this
  -- the part without the affine term
  have hb0 : ∀ n x d, 0 < d → d ≤ 1 → (∀ i, d ≤ ‖x - e n i‖) →
      ‖P n x - (T0 n + T1 n * x)‖ ≤ (M + C + 1) * (1 + ‖x‖) ^ 4 / d ^ 2 := by
    intro n x d hd hd1 hx
    have hx0 : d ≤ ‖x‖ := by simpa [h0 n] using hx (i₀ n)
    have h1 := hcore (κ n) (e n) (i₀ n) (w n) (a n) (h0 n) (hs n) (hw n) (ha n) x d hd hd1 fun i _ => hx i
    have hR : 1 ≤ (1 + ‖x‖) ^ 4 := one_le_pow₀ (by linarith [norm_nonneg x])
    have t1 : ‖w n / x ^ 2‖ ≤ 1 / d ^ 2 := by rw [norm_div, norm_pow]; have := hw n; gcongr
    have t2 : ‖a n (i₀ n) / x‖ ≤ C / d ^ 2 := by
      rw [norm_div]; have := ha n (i₀ n); have : d ^ 2 ≤ ‖x‖ := by nlinarith
      gcongr
    rw [hsplit, add_sub_cancel_right]
    calc _ ≤ 1 / d ^ 2 + C / d ^ 2 + M * (1 + ‖x‖) ^ 4 / d ^ 2 :=
          (norm_add_le _ _).trans (add_le_add ((norm_add_le _ _).trans (add_le_add t1 t2)) h1)
      _ = (1 + C) * 1 / d ^ 2 + M * (1 + ‖x‖) ^ 4 / d ^ 2 := by ring
      _ ≤ (1 + C) * (1 + ‖x‖) ^ 4 / d ^ 2 + M * (1 + ‖x‖) ^ 4 / d ^ 2 := by gcongr
      _ = _ := by ring
  have hb1 : ∀ n x d, 0 < d → d ≤ 1 → (∀ i, d ≤ ‖x - e n i‖) →
      ‖P n x / N n‖ ≤ (M + C + 2) * (1 + ‖x‖) ^ 4 / d ^ 2 := by
    intro n x d hd hd1 hx
    have h1 := hb0 n x d hd hd1 hx
    have hN := hN1 n
    have hN' : 0 < N n := by linarith
    have hR : 1 ≤ 1 + ‖x‖ := by linarith [norm_nonneg x]
    have hd2 : (1 : ℝ) ≤ 1 / d ^ 2 := by rw [le_div_iff₀ (by positivity)]; nlinarith
    rw [norm_div, hNn, div_le_iff₀ hN']
    have h2 : ‖T0 n + T1 n * x‖ ≤ (1 + ‖x‖) * N n := by
      refine (norm_add_le _ _).trans ?_
      rw [norm_mul]; have := hN0 n; have := mul_le_mul_of_nonneg_right (hN2 n) (norm_nonneg x); nlinarith
    have h3 : ‖P n x‖ ≤ ‖P n x - (T0 n + T1 n * x)‖ + ‖T0 n + T1 n * x‖ := by
      simpa using norm_add_le (P n x - (T0 n + T1 n * x)) (T0 n + T1 n * x)
    have h4 : (1 + ‖x‖) ≤ (1 + ‖x‖) ^ 4 / d ^ 2 := by
      calc (1 + ‖x‖) ≤ (1 + ‖x‖) ^ 4 := by simpa using pow_le_pow_right₀ hR (by norm_num : 1 ≤ 4)
        _ ≤ _ := by rw [div_eq_mul_one_div]; exact le_mul_of_one_le_right (by positivity) hd2
    have h5 : (M + C + 1) * (1 + ‖x‖) ^ 4 / d ^ 2 ≤ (M + C + 1) * (1 + ‖x‖) ^ 4 / d ^ 2 * N n :=
      le_mul_of_one_le_right (by positivity) hN
    calc _ ≤ (M + C + 1) * (1 + ‖x‖) ^ 4 / d ^ 2 * N n + (1 + ‖x‖) ^ 4 / d ^ 2 * N n := by
          refine h3.trans (add_le_add (h1.trans h5) (h2.trans ?_)); gcongr
      _ = _ := by ring
  -- distance to the poles
  have hdist : ∀ x : ℂ, ∀ d ε : ℝ, 0 < d → 0 < ε → ε < d → (∀ s ∈ S, d ≤ ‖x - s‖) → ∀ᶠ n in 𝒰, ∀ i, d - ε ≤ ‖x - e n i‖ := by
    intro x d ε hd hε hεd hx
    filter_upwards [hc (‖x‖ + d) ε hε] with n hn i
    by_contra hlt
    push Not at hlt
    have h1 : ‖e n i‖ ≤ ‖x‖ + d := by
      have := norm_sub_norm_le (e n i) x; rw [norm_sub_rev] at this; linarith
    obtain ⟨y, hy, hy'⟩ := hn.1 _ (mem_range_self i) h1
    have h2 := hx y hy
    have h3 := norm_sub_le_norm_sub_add_norm_sub x (e n i) y
    linarith
  have hopen : IsOpen Sᶜ := hS.isOpen_compl
  have hsep : ∀ x ∈ Sᶜ, ∃ δ > 0, δ ≤ 1 ∧ ∀ s ∈ S, 3 * δ ≤ ‖x - s‖ := by
    intro x hx
    obtain ⟨r, hr, hr'⟩ := Metric.isOpen_iff.1 hopen x hx
    refine ⟨min 1 (r / 3), by positivity, min_le_left _ _, fun s hs => ?_⟩
    by_contra hlt
    push Not at hlt
    have : s ∈ ball x r := by rw [mem_ball, dist_eq_norm, norm_sub_rev]; linarith [min_le_right 1 (r / 3)]
    exact hr' this hs
  have dP : ∀ n, ∀ x, (∀ i, x ≠ e n i) → DifferentiableAt ℂ (fun x => P n x / N n) x := by
    intro n x hx
    refine DifferentiableAt.div_const (DifferentiableAt.fun_sum fun i _ => ?_) _
    have := sub_ne_zero.2 (hx i)
    exact diff_term _ _ _ this
  obtain ⟨q, hq, hqc⟩ := montel (𝒰 := 𝒰) hopen (F := fun n x => P n x / N n) (by
    intro x hx
    obtain ⟨δ, hδ, hδ1, hδs⟩ := hsep x hx
    refine ⟨δ, hδ, (M + C + 2) * (1 + (‖x‖ + 1)) ^ 4 / δ ^ 2, ?_⟩
    filter_upwards [hdist x (3 * δ) δ (by positivity) hδ (by linarith) hδs] with n hn
    have hy : ∀ y ∈ ball x δ, ∀ i, δ ≤ ‖y - e n i‖ := by
      intro y hy i
      rw [mem_ball, dist_eq_norm] at hy
      have h1 := norm_sub_le_norm_sub_add_norm_sub x y (e n i)
      rw [norm_sub_rev x y] at h1
      linarith [hn i]
    refine ⟨fun y hy' => (dP n y fun i h => ?_).differentiableWithinAt, fun y hy' => ?_⟩
    · have := hy y hy' i; rw [h, sub_self, norm_zero] at this; linarith
    · refine (hb1 n y δ hδ hδ1 (hy y hy')).trans ?_
      rw [mem_ball, dist_eq_norm] at hy'
      have : ‖y‖ ≤ ‖x‖ + 1 := by have := norm_sub_norm_le y x; linarith
      gcongr)
  have hpt : ∀ x ∉ S, Tendsto (fun n => P n x / N n) 𝒰 (𝓝 (q x)) := fun x hx => hqc.tendsto_at hx
  refine ⟨N, q, hN1, hq, hqc, ⟨4 * (M + C + 2), by positivity, ?_⟩, ?_, ?_⟩
  · intro x hx d hd hd1 hds
    refine le_of_tendsto (hpt x hx).norm ?_
    filter_upwards [hdist x d (d / 2) hd (by positivity) (by linarith) hds] with n hn
    refine (hb1 n x (d / 2) (by positivity) (by linarith) fun i => by linarith [hn i]).trans (le_of_eq ?_)
    ring
  · intro b hb i hi
    set r := σ / 4 with hr
    have hr0 : 0 < r := by positivity
    set h : ι → ℂ → ℂ := fun n x => (w n + a n (i n) * (x - e n (i n)) + (x - e n (i n)) ^ 2 *
      ∑ k ∈ Finset.univ.erase (i n), (w n / (x - e n k) ^ 2 + a n k / (x - e n k))) / N n with hh
    have heq : ∀ n x, x ≠ e n (i n) → h n x = (x - e n (i n)) ^ 2 * (P n x / N n) := by
      intro n x hx
      have h1 := sub_ne_zero.2 hx
      have : P n x = (w n / (x - e n (i n)) ^ 2 + a n (i n) / (x - e n (i n))) +
          ∑ k ∈ Finset.univ.erase (i n), (w n / (x - e n k) ^ 2 + a n k / (x - e n k)) :=
        (Finset.add_sum_erase _ _ (Finset.mem_univ _)).symm
      simp only [h]
      rw [this]; field_simp
    have hnear : ∀ᶠ n in 𝒰, ‖e n (i n) - b‖ < r / 2 := by
      have := Metric.tendsto_nhds.1 hi (r / 2) (by positivity)
      simpa [dist_eq_norm] using this
    have hfar : ∀ᶠ n in 𝒰, ∀ x, ‖x - b‖ ≤ r → ∀ k, k ≠ i n → r ≤ ‖x - e n k‖ := by
      filter_upwards [hnear] with n hn x hx k hk
      have h1 := hs n k (i n) hk
      have h2 : ‖e n k - e n (i n)‖ ≤ ‖x - e n k‖ + ‖x - b‖ + ‖e n (i n) - b‖ := by
        calc _ = ‖-(x - e n k) + (x - b) - (e n (i n) - b)‖ := by congr 1; ring
          _ ≤ _ := (norm_sub_le _ _).trans (add_le_add ((norm_add_le _ _).trans (by rw [norm_neg])) le_rfl)
      linarith
    have hdh : ∀ᶠ n in 𝒰, ∀ x, ‖x - b‖ ≤ r → DifferentiableAt ℂ (h n) x := by
      filter_upwards [hfar] with n hn x hx
      refine DifferentiableAt.div_const (DifferentiableAt.add (by fun_prop) (DifferentiableAt.mul (by fun_prop)
        (DifferentiableAt.fun_sum fun k hk => ?_))) _
      have := hn x hx k (Finset.ne_of_mem_erase hk)
      have : x - e n k ≠ 0 := norm_pos_iff.1 (by linarith)
      exact diff_term _ _ _ this
    set d := min 1 (r / 2)
    have hd : 0 < d := by positivity
    set K := (2 * r) ^ 2 * ((M + C + 2) * (1 + (‖b‖ + r)) ^ 4 / d ^ 2)
    have hbd : ∀ᶠ n in 𝒰, ∀ x ∈ closedBall b r, ‖h n x‖ ≤ K := by
      filter_upwards [hnear, hfar, hdh] with n h1 h2 h3 x hx
      refine Complex.norm_le_of_forall_mem_frontier_norm_le (U := ball b r) isBounded_ball ?_ ?_
        (by rw [closure_ball b hr0.ne']; exact hx)
      · refine ⟨fun y hy => (h3 y (by rw [← dist_eq_norm]; exact (mem_ball.1 hy).le)).differentiableWithinAt, ?_⟩
        rw [closure_ball b hr0.ne']
        exact fun y hy => (h3 y (by rw [← dist_eq_norm]; exact hy)).continuousAt.continuousWithinAt
      · intro y hy
        rw [frontier_ball b hr0.ne', mem_sphere, dist_eq_norm] at hy
        have h4 : r / 2 ≤ ‖y - e n (i n)‖ := by
          have := norm_sub_le_norm_sub_add_norm_sub y (e n (i n)) b; linarith
        have h5 : ‖y - e n (i n)‖ ≤ 2 * r := by
          have := norm_sub_le_norm_sub_add_norm_sub y b (e n (i n)); rw [norm_sub_rev b] at this; linarith
        rw [heq n y (fun h => by rw [h, sub_self, norm_zero] at h4; linarith), norm_mul, norm_pow]
        have h6 : ‖y‖ ≤ ‖b‖ + r := by have := norm_sub_norm_le y b; linarith
        refine mul_le_mul (by gcongr) ((hb1 n y d hd (min_le_left _ _) fun k => ?_).trans (by gcongr))
          (norm_nonneg _) (by positivity)
        by_cases hk : k = i n
        · rw [hk]; exact (min_le_right _ _).trans h4
        · exact (min_le_right _ _).trans (by linarith [h2 y hy.le k hk])
    obtain ⟨g, hg, hgc⟩ := montel (𝒰 := 𝒰) (isOpen_ball (x := b) (ε := r)) (F := h) (by
      intro x hx
      obtain ⟨s, hs0, hs'⟩ := Metric.isOpen_iff.1 isOpen_ball x hx
      refine ⟨s, hs0, K, ?_⟩
      filter_upwards [hbd, hdh] with n h1 h2
      refine ⟨fun y hy => (h2 y ?_).differentiableWithinAt, fun y hy => h1 y (ball_subset_closedBall (hs' hy))⟩
      have := hs' hy; rw [mem_ball, dist_eq_norm] at this; exact this.le)
    have hbb : b ∈ ball b r := mem_ball_self hr0
    have hib : Tendsto (fun n => e n (i n)) 𝒰 (𝓝[ball b r] b) :=
      tendsto_nhdsWithin_iff.2 ⟨hi, hi.eventually (isOpen_ball.mem_nhds hbb)⟩
    refine ⟨g, hg, ?_, ?_, ?_⟩
    · intro x hx hxb
      have hxS : x ∉ S := fun hxS => by
        have h1 := hSs x hxS b hb hxb
        rw [mem_ball, dist_eq_norm] at hx; linarith
      have h1 : Tendsto (fun n => (x - e n (i n)) ^ 2 * (P n x / N n)) 𝒰 (𝓝 ((x - b) ^ 2 * q x)) :=
        ((tendsto_const_nhds.sub hi).pow 2).mul (hpt x hxS)
      refine tendsto_nhds_unique (hgc.tendsto_at hx) (h1.congr' ?_)
      filter_upwards [hi.eventually (isOpen_ne.mem_nhds (Ne.symm hxb))] with n hn
      exact (heq n x (Ne.symm hn)).symm
    · have := hgc.tendsto_comp (hg.continuousOn b hbb) hbb hib
      refine this.congr fun n => ?_
      simp [h]
    · have h1 : TendstoLocallyUniformlyOn (fun n => deriv (h n)) (deriv g) 𝒰 (ball b r) := by
        refine hgc.deriv ?_ isOpen_ball
        filter_upwards [hdh] with n hn x hx
        rw [mem_ball, dist_eq_norm] at hx
        exact (hn x hx.le).differentiableWithinAt
      have := h1.tendsto_comp ((hg.deriv isOpen_ball).continuousOn b hbb) hbb hib
      refine this.congr' ?_
      filter_upwards [hfar, hnear] with n hn hn'
      have h2 : DifferentiableAt ℂ (fun x => ∑ k ∈ Finset.univ.erase (i n), (w n / (x - e n k) ^ 2 + a n k / (x - e n k)))
          (e n (i n)) := by
        refine DifferentiableAt.fun_sum fun k hk => ?_
        have := hn (e n (i n)) (by linarith) k (Finset.ne_of_mem_erase hk)
        have : e n (i n) - e n k ≠ 0 := norm_pos_iff.1 (by linarith)
        exact diff_term _ _ _ this
      have h3 := (hasDerivAt_id (e n (i n))).sub_const (e n (i n))
      have h4 := ((((h3.const_mul (a n (i n))).const_add (w n)).add ((h3.pow 2).mul h2.hasDerivAt)).div_const (N n : ℂ))
      have h5 := h4.deriv
      simp only [id, sub_self, Pi.pow_apply] at h5
      rw [show deriv (h n) (e n (i n)) = _ from h5]
      simp
  · intro hNt
    obtain ⟨t₀, ht₀, -⟩ := exists_lim (𝒰 := 𝒰) (u := fun n => T0 n / N n) (B := 1) (Eventually.of_forall fun n => by
      rw [norm_div, hNn]; exact div_le_one_of_le₀ (hN0 n) (zero_le_one.trans (hN1 n)))
    obtain ⟨t₁, ht₁, -⟩ := exists_lim (𝒰 := 𝒰) (u := fun n => T1 n / N n) (B := 1) (Eventually.of_forall fun n => by
      rw [norm_div, hNn]; exact div_le_one_of_le₀ (hN2 n) (zero_le_one.trans (hN1 n)))
    refine ⟨t₀, t₁, ?_, fun x hx => ?_⟩
    · by_contra hcon
      push Not at hcon
      rw [hcon.1] at ht₀; rw [hcon.2] at ht₁
      have h1 := Metric.tendsto_nhds.1 ht₀ 1 one_pos
      have h2 := Metric.tendsto_nhds.1 ht₁ 1 one_pos
      obtain ⟨n, h1, h2, h3⟩ := (h1.and (h2.and (hNt.eventually_gt_atTop 1))).exists
      have hN' : 0 < N n := by linarith
      rw [dist_zero_right, norm_div, hNn, div_lt_one hN'] at h1 h2
      have : N n < N n := by
        conv_lhs => rw [show N n = max 1 (max ‖T0 n‖ ‖T1 n‖) from rfl]
        exact max_lt h3 (max_lt h1 h2)
      exact lt_irrefl _ this
    · obtain ⟨δ, hδ, hδ1, hδs⟩ := hsep x hx
      have h1 : Tendsto (fun n => (P n x - (T0 n + T1 n * x)) / N n) 𝒰 (𝓝 0) := by
        refine squeeze_zero_norm' (a := fun n => ((M + C + 1) * (1 + ‖x‖) ^ 4 / δ ^ 2) / N n) ?_ (hNt.const_div_atTop _)
        filter_upwards [hdist x (3 * δ) δ (by positivity) hδ (by linarith) hδs] with n hn
        rw [norm_div, hNn]
        have := hb0 n x δ hδ hδ1 fun i => by linarith [hn i]
        have := hN1 n
        gcongr
      have h2 : Tendsto (fun n => T0 n / N n + T1 n / N n * x) 𝒰 (𝓝 (t₀ + t₁ * x)) := ht₀.add (ht₁.mul_const x)
      have h3 := h1.add h2
      rw [zero_add] at h3
      refine tendsto_nhds_unique (hpt x hx) (h3.congr fun n => ?_)
      ring

end plim

end MLC.Ident
