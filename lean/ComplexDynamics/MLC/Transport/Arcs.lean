/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Transport.Large
public import MLC.Transport.Small
public import MLC.Transport.Turns

@[expose] public section

/-! # Transport, Arcs

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate ENNReal

namespace MLC.Transport
open MLC.FinOrb

/-! ## 17. Lemma 12.4 -/

/-- **[Jas26b, Lemma 12.4]**. The absolute inputs: `C_E` (Lemma 7.3), `C₂₀` (Lemma 12.2), `C₁₇` (Proposition 11.3), `c₈`
((7.1)), `r_*` (`rs`, the initial step of Lemma 7.3), `ρ₃ ≤ r_*/4`, `ρ₀` (Lemma 6.9(d)), `C_m` (the marks at `μ_*`). Then there
are `C₂₁` and `T₀` such that for every instance with `T ≥ T₀` (`T` stands for `B_δ + 1 + log N`, of which only `B_δ ≤ T`,
`1/δ ≤ T`, `L² ≤ T`, `log(32/ϵ) ≤ 3T` are used) and `T^{C₂₁} ≤ N`, some turn `j ≤ T^{C₂₁}` has the property: at every
parameter `μ = φ_*(s)`, `|s| < 1/2`, of the half disk of the last step some domain `U` about `α` that contains none of the
marks `z_1, …, z_M` (`M = (l + 1)n`) captures the sides at turn `j` (Definition 12.3, `Captures`).
The hypotheses, in order:
* `Basic` (NEW: Lemma 4.1 with `j = 4N`, Lemma 5.3(a), ACCEPTED: Böttcher coordinates), `Dm ⊇ 𝔻 ∪ D(ζ, ϵ)`;
* (7.1), NEW;
* Lemma 7.3(a) and (7.4) for `k ≥ B_δ^{C_E}`, NEW;
* Lemma 12.2 for `k ≥ B_δ^{C₂₀}` (see the report: its (12.3) is not formalized);
* the based disk `π₀ = πs 0` at the center, Lemma 6.9(d) on `D(0, ρ₀)`, the inverse lift `I₀ = Is 0` there, NEW;
  at the center the critical orbit is the cycle `W`, NEW;
* the lifts `u^±(d)` of the rays at the center: `π₀(u) = y`, Proposition 11.3(b),(c), Lemma 11.2(b), NEW;
* the distance of the marks at `μ_*`: `s_M ≥ ϵ^{C_m} s_n` (see the report). -/
theorem lemma_12_4 (hSch : MLC.Near.Schottky) (hS : Slodkowski) (CE C₂₀ : ℕ) (hCE : 1 ≤ CE) {C₁₇ c₈ rs ρ₃ ρ₀ Cm : ℝ}
    (hC₁₇ : 0 ≤ C₁₇) (hc₈ : 0 < c₈) (hc₈1 : c₈ ≤ 1) (hrs0 : 0 < rs) (hrs : rs ≤ 1 / 2) (hρ0 : 0 < ρ₃) (hρ : ρ₃ ≤ rs / 4)
    (hρ₀ : 0 < ρ₀) (hρ₁ : ρ₀ ≤ 1) (hCm : 0 ≤ Cm) :
    ∃ C₂₁ : ℕ, ∃ T₀ : ℝ, ∀ (O : Obj) (Dm : Set ℂ) (N : ℕ), Basic O Dm N → 1 ≤ N →
      ∀ (ζ : ℂ) (δ ϵ Bδ L T : ℝ) (M : ℕ) (πs Is : ℂ → ℂ → ℂ) (u : Bool → ℝ → ℂ),
      ‖ζ‖ = 1 → 0 < δ → δ ≤ 1 → δ ≤ ‖1 - ζ‖ → 0 < ϵ → ϵ ≤ 1 → ϵ ≤ c₈ * δ ^ 2 → ball (0 : ℂ) 1 ∪ ball ζ ϵ ⊆ Dm →
      T₀ ≤ T → 1 ≤ Bδ → Bδ ≤ T → 1 / δ ≤ T → 0 ≤ L → L ^ 2 ≤ T → Real.log (32 / ϵ) ≤ 3 * T →
      O.n ≤ M → M + (N + 2) * O.n ≤ 4 * N * O.n →
      (∀ μ ∈ Pi c₈ ζ δ, ‖deriv (O.F μ) (O.α μ)‖⁻¹ ≤ 1 - c₈ * δ ^ 2 / O.k) →
      (Bδ ^ CE ≤ O.k → ∀ μ ∈ Pi c₈ ζ δ, DiskAt O μ (πs μ) (Is μ) (Bδ ^ CE) (1 - c₈ * δ ^ 2 / (2 * O.k))) →
      (Bδ ^ CE ≤ O.k → Eq74 O Dm (Pi c₈ ζ δ ∩ Dm) rs Bδ CE πs) →
      (Bδ ^ C₂₀ ≤ O.k → ∀ r : ℝ, 0 ≤ r → r < 1 → ∀ a : ℝ, Bδ ^ C₂₀ * (1 + Real.log (2 / (1 - r))) ^ 2 ≤ a → a < O.k →
        ∀ v ∈ Dk O.k a, ∀ j : Fin M, πs ((r : ℂ) * ζ) v ≠ O.z (j + 1) ((r : ℂ) * ζ)) →
      DifferentiableOn ℂ (πs 0) (ball 0 1) → πs 0 0 = O.α 0 → InjOn (πs 0) (ball 0 ρ₀) →
      (∀ v ∈ ball (0 : ℂ) ρ₀, ∀ l, 1 ≤ l → l ≤ O.n → πs 0 v ≠ O.z l 0) →
      ContinuousOn (Is 0) (ball 0 ρ₀) → MapsTo (Is 0) (ball 0 ρ₀) (ball 0 1) → Is 0 0 = 0 →
      (∀ v ∈ ball (0 : ℂ) ρ₀, O.F 0 (πs 0 (Is 0 v)) = πs 0 v) →
      (∀ i, 1 ≤ i → i ≤ O.n → ∃ j, O.z i 0 = O.w j 0) →
      (∀ σ, ∀ d ∈ Icc (0 : ℝ) ((N + 2) * O.n : ℕ), πs 0 (u σ d) = O.y σ d 0) →
      (∀ σ d (x : ℝ), 1 ≤ x → x < O.k / 2 → O.n * (2 * L ^ 2 + C₁₇ * √L + C₁₇ * x) ≤ d → u σ d ∈ Dk O.k x) →
      (∀ σ d (x : ℝ), 0 < x → x ≤ 1 / 4 → O.n * (2 * L ^ 2 + C₁₇ * √L + C₁₇ * O.k * Real.log (2 / x)) ≤ d →
        ‖u σ d‖ ≤ x) →
      (∀ σ d, O.n * (2 * L ^ 2 + C₁₇ * √L) ≤ d → u σ (d + O.n) = Is 0 (u σ d)) →
      ϵ ^ Cm * rad O O.n (((1 - ϵ / 16 : ℝ) : ℂ) * ζ) ≤ rad O M (((1 - ϵ / 16 : ℝ) : ℂ) * ζ) →
      T ^ C₂₁ ≤ N →
      ∃ j : ℕ, (j : ℝ) ≤ T ^ C₂₁ ∧ ∀ s ∈ ball (0 : ℂ) (1 / 2), ∃ (U : Set ℂ) (g : ℂ → ℂ),
        (∀ i : Fin M, O.z (i + 1) (lastStep ζ ϵ s) ∉ U) ∧
        Captures (O.F (lastStep ζ ϵ s)) O.n (O.α (lastStep ζ ϵ s)) (fun σ d => O.y σ d (lastStep ζ ϵ s)) U j g := by
  obtain ⟨E, hE3, hE⟩ := half_disk_small hSch
  have hK := Ck_nonneg hC₁₇ hρ₀ hρ₁ (by linarith : (0 : ℝ) ≤ E) hc₈
  obtain ⟨E₀, C₂₁, T₀, hT₀, htc⟩ := MLC.LoopLength.turn_count CE C₂₀ (Cc := 4 / c₈) (Cn := 2 + 24 / ρ₃)
    (Ck := Ck C₁₇ ρ₀ E c₈) (Cm := Cm) (c₁₀ := 1) hC₁₇ (by positivity) (by positivity) hK hCm hc₈ hc₈1 one_pos le_rfl
  refine ⟨C₂₁, T₀, fun O Dm N B hN ζ δ ϵ Bδ L T M πs Is u hζ hδ hδ1 hζδ hϵ hϵ1 hϵc hDm hT hB1 hBT hδT hL hLT hΛ hnM hM
    h71 h73 h74 h122 hπd hπ0 h69 hπz hIc hIm hI0 hIe hz0 hlift h113b h113c h112 hmarks hTN => ?_⟩
  have hk2 : (2 : ℝ) ≤ O.k := by exact_mod_cast B.two_le
  have hk1 : (1 : ℝ) ≤ O.k := by linarith
  have hΛ₂0 : 0 ≤ Real.log (2 / ϵ) := Real.log_nonneg (by rw [le_div_iff₀ hϵ]; linarith)
  have hΛ₂ : Real.log (2 / ϵ) ≤ Real.log (32 / ϵ) := Real.log_le_log (by positivity) (by gcongr; norm_num)
  have hT0 : 0 ≤ T := by linarith
  have hSt : ∀ m : ℕ, (m : ℝ) ≤ 1 + 8 / ρ₃ * max 0 (Real.log (16 / ϵ)) → ((m + 1 : ℕ) : ℝ) ≤ (2 + 24 / ρ₃) * (1 + T) := by
    intro m hm
    have h1 : max 0 (Real.log (16 / ϵ)) ≤ 3 * T :=
      max_le (by linarith) ((Real.log_le_log (by positivity) (by gcongr; norm_num)).trans hΛ)
    have h2 : 8 / ρ₃ * max 0 (Real.log (16 / ϵ)) ≤ 8 / ρ₃ * (3 * T) := mul_le_mul_of_nonneg_left h1 (by positivity)
    have h3 : 8 / ρ₃ * (3 * T) = 24 / ρ₃ * T := by ring
    have h4 : 0 ≤ 24 / ρ₃ := by positivity
    push_cast
    nlinarith
  have hδ2 : δ ^ 2 ≤ 1 := by nlinarith
  have hy : c₈ * δ ^ 2 / (2 * O.k) ≤ 1 := by rw [div_le_one (by positivity)]; nlinarith
  by_cases hk : T ^ E₀ ≤ (O.k : ℝ)
  · -- large `k`
    obtain ⟨hkCE, hkC20, h2a1, h2aL, haLk, -⟩ := (htc T Bδ δ L _ _ 0 O.k hT hB1 hBT hδ hδ1 hδT hL hLT hΛ₂0 hΛ₂ hΛ
      le_rfl (by positivity) hk1).1 hk _ _ _ _ _ rfl rfl rfl rfl rfl
    have e32 : 2 / (1 - (1 - ϵ / 16)) = 32 / ϵ := by rw [sub_sub_cancel, div_div_eq_mul_div]; norm_num
    have h122' := h122 hkC20 (1 - ϵ / 16) (by linarith) (by linarith) _ (by rw [e32]; exact le_max_right _ _) haLk
    obtain ⟨m, hm, hcap⟩ := capture_large B hN hS hζ hc₈ hδ hδ1 hζδ hϵ hϵ1 hϵc hDm hrs0 hrs hρ0 hρ hCE hB1 hy
      (h73 hkCE) (h74 hkCE) hC₁₇ hlift h113b h112 hM h122' (le_max_left _ _) h2a1 h2aL
    have htc1 := (htc T Bδ δ L _ _ ((m + 1 : ℕ) : ℝ) O.k hT hB1 hBT hδ hδ1 hδT hL hLT hΛ₂0 hΛ₂ hΛ (by positivity)
      (hSt m hm) hk1).1 hk _ _ _ _ _ rfl rfl rfl rfl rfl
    have ha1 : 1 ≤ (Bδ * Bδ ^ CE) ^ CE := one_le_pow₀ (one_le_mul_of_one_le_of_one_le hB1 (one_le_pow₀ hB1))
    have hJ := large_bound hC₁₇ hc₈ hδ hL ha1
      (show 0 ≤ (Bδ * (Bδ * max (Bδ ^ CE) (Bδ ^ C₂₀ * (1 + Real.log (32 / ϵ)) ^ 2)) ^ CE) ^ CE by positivity) m
    refine ⟨_, hJ.trans htc1.2.2.2.2.2, hcap _ rfl ?_⟩
    exact_mod_cast (hJ.trans htc1.2.2.2.2.2).trans hTN
  · -- small `k`
    push Not at hk
    obtain ⟨m, hm, hcap⟩ := capture_small B hN hE (by linarith) hζ hc₈ hc₈1 hδ hδ1 hζδ hϵ hϵ1 hϵc hDm hrs0 hrs hρ0 hρ
      h71 hz0 hρ₀ hρ₁ hπd hπ0 h69 hπz hIc hIm hI0 hIe hlift h113c h112 hC₁₇ hM hnM hCm hmarks
    have htc1 := (htc T Bδ δ L _ _ ((m + 1 : ℕ) : ℝ) O.k hT hB1 hBT hδ hδ1 hδT hL hLT hΛ₂0 hΛ₂ hΛ (by positivity)
      (hSt m hm) hk1).2 hk _ _ rfl rfl
    have hJ := small_bound (k := O.k) (E := E) hC₁₇ hρ₀ hρ₁ (by linarith) hc₈ hc₈1 hk2 hδ hδ1 hL hϵ hϵ1 hCm m
    refine ⟨_, hJ.trans htc1, hcap _ rfl ?_⟩
    exact_mod_cast (hJ.trans htc1).trans hTN

end MLC.Transport
