/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.PropositionA3.LastStep

@[expose] public section

/-! # PropositionA3, Assembly

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)
open Bornology

open Cusp (Uniformization)

section assembly

section one
variable {c : ℂ} {p : ℕ} [NeZero p] (B : Cycle c p)

lemma shift_dmult (h0 : B.mult ≠ 0) (h1 : B.mult ≠ 1) (hd : B.dmult = 0) (t : ZMod p) : (B.shift t).dmult = 0 := by
  have hm : (B.shift t).mult = B.mult := B.shift_mult t
  have e1 := ((B.shift t).lemma_6_1_b (by rwa [hm]) (by rwa [hm])).1
  have e2 := (B.lemma_6_1_b h0 h1).1
  have e3 : ∑ i, (B.shift t).a i = ∑ i, B.a i := by
    have : ∀ i, (B.shift t).a i = B.a (i + t) := fun i => by rw [Cycle.a, Cycle.a, hm]; rfl
    simp only [this]
    exact Equiv.sum_comp (Equiv.addRight t) B.a
  rw [e3, e2, hd, hm, zero_div, eq_comm, div_eq_zero_iff] at e1
  exact e1.resolve_right h0

lemma ratioLe_of_ratio (hp : 2 ≤ p) (h0 : B.mult ≠ 0) {K : ℝ} (h : B.ratio ≤ K) : RatioLe B K := by
  obtain ⟨i, hi⟩ := B.exists_rad
  have hr := B.rad_pos h0
  have hne : ((fun u : ZMod p × ZMod p => max ‖B.b u.1‖ ‖B.b u.2‖) '' {u | u.1 ≠ u.2}).Nonempty := by
    refine ⟨_, ⟨((0 : ℕ), (1 : ℕ)), fun h => ?_, rfl⟩⟩
    have h1 : ((0 : ℕ) : ZMod p) = (1 : ℕ) := h
    rw [ZMod.natCast_eq_natCast_iff', Nat.mod_eq_of_lt (by omega), Nat.mod_eq_of_lt (by omega)] at h1
    omega
  obtain ⟨u, hu, hu2⟩ := hne.csInf_mem ((Set.toFinite _).image _)
  have hu2 : max ‖B.b u.1‖ ‖B.b u.2‖ = B.rad' := hu2
  have hK : B.rad' ≤ K * B.rad := by rwa [Cycle.ratio, div_le_iff₀ hr] at h
  have hmin : ∀ m, ‖B.b i‖ ≤ ‖B.b m‖ := fun m => by rw [hi]; exact B.rad_le m
  by_cases h1 : i = u.1
  · exact ⟨i, u.2, by rw [h1]; exact hu, hmin, by rw [hi]; exact ((le_max_right _ _).trans_eq hu2).trans hK⟩
  · exact ⟨i, u.1, h1, hmin, by rw [hi]; exact ((le_max_left _ _).trans_eq hu2).trans hK⟩

lemma exists_closest (hp : 2 ≤ p) : ∃ (t : ZMod p) (j : ℕ), Closest (B.shift t) j ∧ ell (B.shift t) j ≠ 0 := by
  have hne : (Finset.univ.filter fun u : ZMod p × ZMod p => u.1 ≠ u.2).Nonempty := by
    refine ⟨((0 : ℕ), (1 : ℕ)), Finset.mem_filter.2 ⟨Finset.mem_univ _, fun h => ?_⟩⟩
    have h1 : ((0 : ℕ) : ZMod p) = (1 : ℕ) := h
    rw [ZMod.natCast_eq_natCast_iff', Nat.mod_eq_of_lt (by omega), Nat.mod_eq_of_lt (by omega)] at h1
    omega
  obtain ⟨u, hu, hmin⟩ := Finset.exists_min_image _ (fun u : ZMod p × ZMod p => ‖B.b u.1 - B.b u.2‖) hne
  have hu : u.1 ≠ u.2 := (Finset.mem_filter.1 hu).2
  have hell : ell (B.shift u.2) (u.1 - u.2).val = B.b u.1 - B.b u.2 := by
    simp [ell, pt, Cycle.shift]
  refine ⟨u.2, (u.1 - u.2).val, fun i k hik => ?_, ?_⟩
  · rw [hell]
    exact hmin (i + u.2, k + u.2) (Finset.mem_filter.2 ⟨Finset.mem_univ _, fun h => hik (add_right_cancel h)⟩)
  · rw [hell]; exact sub_ne_zero.2 fun h => hu (B.inj h)

lemma two_le_of_stat (h0 : B.mult ≠ 0) (h1 : B.mult ≠ 1) (hd : B.dmult = 0) : 2 ≤ p := by
  by_contra hlt
  have h5 := NeZero.one_le (n := p)
  have key : ∀ (q : ℕ) (_ : NeZero q) (B' : Cycle c q), q = 1 → B'.mult ≠ 0 → B'.mult ≠ 1 → B'.dmult ≠ 0 := by
    rintro q _ B' rfl a b
    exact Quad.dmult_ne_zero_one B' a b
  exact key p inferInstance B (by omega) h0 h1 hd

lemma mult_bounds (h : ‖B.mult - 1‖ ≤ 1 / 2) : 1 / 2 ≤ ‖B.mult‖ ∧ ‖B.mult‖ ≤ 2 ∧ B.mult ≠ 0 := by
  have h1 := norm_sub_norm_le (1 : ℂ) B.mult
  have h2 := norm_sub_norm_le B.mult 1
  rw [norm_one, norm_sub_rev] at h1; rw [norm_one] at h2
  refine ⟨by linarith, by linarith, fun h0 => ?_⟩
  rw [h0, zero_sub, norm_neg, norm_one] at h; linarith

end one

lemma tendsto_of_lt {μ : ℕ → ℂ} (h : ∀ n : ℕ, ‖μ n - 1‖ < 1 / ((n : ℝ) + 2)) : Tendsto μ atTop (𝓝 1) := by
  have hε : Tendsto (fun n : ℕ => 1 / ((n : ℝ) + 2)) atTop (𝓝 0) := by
    have := (tendsto_add_atTop_iff_nat 1).2 (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
    refine this.congr fun n => ?_
    push_cast; ring
  exact tendsto_iff_norm_sub_tendsto_zero.2 (squeeze_zero (fun n => norm_nonneg _) (fun n => (h n).le) hε)

lemma one_div_le_half (n : ℕ) : 1 / ((n : ℝ) + 2) ≤ 1 / 2 := by
  apply one_div_le_one_div_of_le <;> linarith [Nat.cast_nonneg (α := ℝ) n]

/-- **"The two smallest moduli are comparable"**, with constants independent of the period. -/
theorem ratio_bound (hU : Uniformization) : ∃ K η : ℝ, 1 ≤ K ∧ 0 < η ∧ ∀ (c : ℂ) (p : ℕ) [NeZero p] (B : Cycle c p),
    B.mult ≠ 1 → ‖B.mult - 1‖ < η → B.dmult = 0 → B.ratio ≤ K := by
  by_contra! H
  obtain ⟨A, T₀, hA, hT₀, hmodel⟩ := Crit.Big.return_model (S := 1) one_pos
  set T := max T₀ (max 20 (128 * A))
  have hT1 : 1 ≤ T := hT₀.trans (le_max_left _ _)
  obtain ⟨L₀, hL₀⟩ := Crit.big_of hU hT1
  have H' : ∀ n : ℕ, ∃ (c : ℂ) (p : ℕ) (_ : NeZero p) (B : Cycle c p), ‖B.mult - 1‖ < 1 / ((n : ℝ) + 2) ∧
      B.mult ≠ 1 ∧ B.dmult = 0 ∧ ‖B.b 0‖ = B.rad ∧ n + |L₀| ≤ B.ratio := fun n => by
    obtain ⟨c, p, hp, B, h1, h2, h3, h4⟩ := H (n + |L₀| + 1) (1 / ((n : ℝ) + 2)) (by linarith [abs_nonneg L₀, Nat.cast_nonneg (α := ℝ) n]) (by positivity)
    obtain ⟨t, ht⟩ := B.exists_rad
    have h0 := (mult_bounds B (h2.le.trans (one_div_le_half n))).2.2
    refine ⟨c, p, hp, B.shift t, by rwa [B.shift_mult], by rwa [B.shift_mult], shift_dmult B h0 h1 h3 t, ?_, ?_⟩
    · rw [B.shift_rad, ← ht]; simp [Cycle.shift]
    · rw [B.shift_ratio]; linarith
  choose c p hp B h1 h2 h3 h4 h5 using H'
  have hb := fun n => mult_bounds (B n) ((h1 n).le.trans (one_div_le_half n))
  have hp2 := fun n => two_le_of_stat (B n) (hb n).2.2 (h2 n) (h3 n)
  refine stepA hU hA hmodel B h4 (tendsto_of_lt h1) h2 (fun n => (h1 n).le.trans (one_div_le_half n)) h3 (T := T) (le_max_left _ _)
    ((le_max_left _ _).trans (le_max_right _ _)) ((le_max_right _ _).trans (le_max_right _ _)) (fun n => ?_) fun T' hT' => ?_
  · exact hL₀ _ _ (B n) (hp2 n) (h4 n) (hb n).2.1 (hb n).1 (by linarith [h5 n, le_abs_self L₀, Nat.cast_nonneg (α := ℝ) n])
  · obtain ⟨L₁, hL₁⟩ := Crit.big_of hU hT'
    obtain ⟨N, hN⟩ := exists_nat_ge L₁
    filter_upwards [eventually_ge_atTop N] with n hn
    have hn' : (N : ℝ) ≤ n := by exact_mod_cast hn
    exact hL₁ _ _ (B n) (hp2 n) (h4 n) (hb n).2.1 (hb n).1 (by linarith [h5 n, abs_nonneg L₀])

/-- **Proposition A.3** (cycles with multiplier close to `1` are not stationary). -/
theorem proposition_A_3 (hU : Uniformization) (hS : Near.Schottky) (RM : RiemannMapping) :
    ∃ η₀ : ℝ, 0 < η₀ ∧ η₀ < 1 ∧ ∀ (c : ℂ) (p : ℕ) [NeZero p] (B : Cycle c p), 0 < ‖B.mult - 1‖ → ‖B.mult - 1‖ < η₀ →
      B.dmult ≠ 0 := by
  by_contra! H
  obtain ⟨K, η₁, hK, hη₁, hratio⟩ := ratio_bound hU
  have H' : ∀ n : ℕ, ∃ (c : ℂ) (p : ℕ) (_ : NeZero p) (B : Cycle c p) (j : ℕ), ‖B.mult - 1‖ < 1 / ((n : ℝ) + 2) ∧
      B.mult ≠ 1 ∧ B.dmult = 0 ∧ 2 ≤ p ∧ RatioLe B K ∧ Closest B j ∧ ell B j ≠ 0 := fun n => by
    have hpos : 0 < min (1 / ((n : ℝ) + 2)) η₁ := lt_min (by positivity) hη₁
    obtain ⟨c, p, hp, B, h1, h2, h3⟩ := H _ hpos ((min_le_left _ _).trans_lt ((one_div_le_half n).trans_lt (by norm_num)))
    have h1 : B.mult ≠ 1 := sub_ne_zero.1 (norm_pos_iff.1 h1)
    have h4 := h2.trans_le (min_le_left _ _)
    have h0 := (mult_bounds B (h4.le.trans (one_div_le_half n))).2.2
    have hp2 := two_le_of_stat B h0 h1 h3
    obtain ⟨t, j, h5, h6⟩ := exists_closest B hp2
    exact ⟨c, p, hp, B.shift t, j, by rwa [B.shift_mult], by rwa [B.shift_mult], shift_dmult B h0 h1 h3 t, hp2,
      ratioLe_of_ratio _ hp2 (by rwa [B.shift_mult]) (by rw [B.shift_ratio]; exact hratio c p B h1 (h2.trans_le (min_le_right _ _)) h3), h5, h6⟩
  choose c p hp B j h1 h2 h3 hp2 hL hcl hj using H'
  have hhalf := fun n => (h1 n).le.trans (one_div_le_half n)
  have hb := fun n => mult_bounds (B n) (hhalf n)
  have hμ := tendsto_of_lt h1
  have hG := stepB hU hp2 hμ h2 hhalf h3 hK hL hj hcl
  obtain ⟨hId, -, φ, hφ, S, η, hC⟩ := lemma_A_2 hU hS RM hp2 hμ hL hj hcl hG
  obtain ⟨ρ, C, hρ, -, hC1, hT⟩ := (cuspLemmas hU).l25 K hK
  set 𝒰 : Ultrafilter ℕ := hyperfilter ℕ
  have h𝒰 : (𝒰 : Filter ℕ) ≤ atTop := by rw [← Nat.cofinite_eq_atTop]; exact hyperfilter_le_cofinite
  have hφ' := hφ.tendsto_atTop.mono_left h𝒰
  have hgood : ∀ L ε : ℝ, 0 < ε → ∀ᶠ n in atTop, Good (B (φ n)) (j (φ n)) L ε := fun L ε hε =>
    hφ.tendsto_atTop.eventually (eventually_good (Eventually.of_forall fun n => ⟨(hb n).2.2, hj n⟩) hId L hε)
  have hLim : Lim atTop (fun n => B (φ n)) (fun n => j (φ n)) S :=
    ⟨hgood, fun n => hcl _, hC.closed, fun R ε hε => (hC.conv R ε hε).mono fun n h => h 0 (Nat.pos_of_ne_zero (NeZero.ne _))⟩
  have hStat : Stat 𝒰 (fun n => B (φ n)) (fun n => j (φ n)) S (etaOf S) (C * (1 + 8 * C ^ 2 / ρ)) :=
    { two := fun n => hp2 _
      m0 := fun n => (hb _).2.2
      m1 := fun n => h2 _
      stat := fun n => h3 _
      ell_ne := fun n => hj _
      closest := fun n => hcl _
      lim := hμ.comp hφ'
      good := fun L ε hε => h𝒰 (hgood L ε hε)
      partC := partC (hLim.mono h𝒰)
      C_nonneg := by positivity
      coef := fun n i => coef_bound (hb _).2.2 (h2 _) (hp2 _) (hcl _) (hj _) hρ hC1
        (hT _ _ (B (φ n)) (hp2 _) (hb _).2.2 (hb _).2.1 (hL _)) i }
  exact hStat.false

/-- **Proposition A.3**, stated with an arbitrary holomorphic continuation `γ` of the cycle. -/
theorem proposition_A_3' (hU : Uniformization) (hS : Near.Schottky) (RM : RiemannMapping) :
    ∃ η₀ : ℝ, 0 < η₀ ∧ η₀ < 1 ∧ ∀ (c : ℂ) (p : ℕ) [NeZero p] (B : Cycle c p), 0 < ‖B.mult - 1‖ → ‖B.mult - 1‖ < η₀ →
      (∃ γ, B.Continuation γ) ∧ ∀ γ, B.Continuation γ → deriv (fun c' => ∏ i, 2 * γ c' i) c ≠ 0 := by
  obtain ⟨η₀, h0, h1, H⟩ := proposition_A_3 hU hS RM
  refine ⟨η₀, h0, h1, fun c p _ B h2 h3 => ?_⟩
  have h4 : B.mult ≠ 1 := sub_ne_zero.1 (norm_pos_iff.1 h2)
  have h5 : B.mult ≠ 0 := fun h => by rw [h, zero_sub, norm_neg, norm_one] at h3; linarith
  obtain ⟨γ, hγ, -⟩ := B.exists_continuation h4
  exact ⟨⟨γ, hγ⟩, fun γ hγ => by rw [← B.dmult_eq h5 h4 hγ]; exact H c p B h2 h3⟩

end assembly

end MLC.Ident
