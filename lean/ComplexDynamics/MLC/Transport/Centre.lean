/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Transport.SmallSteps

@[expose] public section

/-! # Transport, Centre

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate ENNReal

namespace MLC.Transport
open MLC.FinOrb

/-! ## 10. The end of a step and the start at the center -/

/-- **Large `k`, the end of a step** [Jas26b, p. 60]: capture by `π(𝔻_a)` gives capture by `π(𝔻_{a'})` after `m` more turns,
`m ≥ 4a'/(c₈δ²)`, "since multiplication by `1 - c₈δ²/(2k)` that many times takes `𝔻_a` into `𝔻_{a'}`" (`capture_turns`). -/
theorem disk_shrink {O : Obj} {Dm : Set ℂ} {N : ℕ} (B : Basic O Dm N) (hN : 1 ≤ N) {μ : ℂ} (hμ : μ ∈ Dm) {ϖ Iv : ℂ → ℂ}
    {a₀ a a' c₈ δ : ℝ} (hc₈ : 0 < c₈) (hδ : 0 < δ) (hy : c₈ * δ ^ 2 / (2 * O.k) ≤ 1)
    (P : DiskAt O μ ϖ Iv a₀ (1 - c₈ * δ ^ 2 / (2 * O.k))) (ha₀ : 0 ≤ a₀) (ha : a₀ ≤ a) (haa' : a ≤ a') (ha'k : a' ≤ O.k / 2)
    {j m : ℕ} (hjm : j + m ≤ N) (hm : 4 * a' / (c₈ * δ ^ 2) ≤ m)
    (hcap : Captures (O.F μ) O.n (O.α μ) (fun σ d => O.y σ d μ) (ϖ '' Dk O.k a) j (gOf O.k ϖ Iv a₀)) :
    Captures (O.F μ) O.n (O.α μ) (fun σ d => O.y σ d μ) (ϖ '' Dk O.k a') (j + m) (gOf O.k ϖ Iv a₀) := by
  have hk : 0 < O.k := by have := B.two_le; omega
  have hk' : (0 : ℝ) < O.k := by exact_mod_cast hk
  have hq0 : 0 ≤ 1 - c₈ * δ ^ 2 / (2 * O.k) := by linarith
  have hpos : 0 < c₈ * δ ^ 2 / (2 * O.k) := by positivity
  have hq1 : 1 - c₈ * δ ^ 2 / (2 * O.k) < 1 := by linarith
  have ha'k' : a' < O.k := by linarith
  have hdom := P.domain hq0 hq1 ha₀ (ha.trans haa') ha'k'
  have hct := MLC.LoopLength.capture_turns hc₈ hδ hy hk' (ha₀.trans ha) (ha₀.trans (ha.trans haa')) ha'k
    (g := Iv) (fun u hu => P.contr u (P.sub ha hk (by rw [Dk, mem_ball_zero_iff]; exact hu))) hm
  refine hcap.shrink (B.raysAt hμ hN) le_rfl hjm (image_mono (ball_subset_ball (by
    have : a / O.k ≤ a' / O.k := div_le_div_of_nonneg_right haa' hk'.le
    linarith))) hdom.1 hdom.2.2.1 ?_
  rintro _ ⟨u, hu, rfl⟩
  rw [(P.I_iter hq0 hq1.le ha hk m hu).2.2]
  refine ⟨_, ?_, rfl⟩
  rw [Dk, mem_ball_zero_iff]
  exact hct u (by rw [Dk, mem_ball_zero_iff] at hu; exact hu)

/-- **Large `k`, the start at the center** [Jas26b, p. 60]: "At `c_H` the domain `π(𝔻_{a'})` captures the sides at turn
`⌈2L² + C₁₇√L + C₁₇a'⌉`, by Proposition 11.3(b), Lemma 11.2(b) and the injectivity of `π` on `𝔻_{a'}`." Here `u σ d` are the
lifts of the rays to the based disk at the center (Section 11.2), `T₁ = 2L² + C₁₇√L + C₁₇a'`; `h113` is Proposition 11.3(b) and
`h112` is Lemma 11.2(b). -/
theorem center_large {O : Obj} {Dm : Set ℂ} {N : ℕ} (B : Basic O Dm N) (_h0 : (0 : ℂ) ∈ Dm) {ϖ Iv : ℂ → ℂ} {a₀ q a' : ℝ}
    (P : DiskAt O 0 ϖ Iv a₀ q) (hq0 : 0 ≤ q) (hq1 : q < 1) (ha₀ : 0 ≤ a₀) (ha' : a₀ ≤ a') (ha'k : a' < O.k)
    {u : Bool → ℝ → ℂ} (hlift : ∀ σ, ∀ d ∈ Icc (0 : ℝ) ((N + 2) * O.n : ℕ), ϖ (u σ d) = O.y σ d 0) {T₁ : ℝ}
    (h113 : ∀ σ d, O.n * T₁ ≤ d → u σ d ∈ Dk O.k a') (h112 : ∀ σ d, O.n * T₁ ≤ d → u σ (d + O.n) = Iv (u σ d))
    (hT : ⌈T₁⌉₊ ≤ N) :
    Captures (O.F 0) O.n (O.α 0) (fun σ d => O.y σ d 0) (ϖ '' Dk O.k a') ⌈T₁⌉₊ (gOf O.k ϖ Iv a₀) := by
  have hn := B.n_pos
  have hk : 0 < O.k := by have := B.two_le; omega
  have hdom := P.domain hq0 hq1 ha₀ ha' ha'k
  have hn0 : (0 : ℝ) ≤ O.n := Nat.cast_nonneg _
  have hDj : ∀ d ∈ Icc ((⌈T₁⌉₊ * O.n : ℕ) : ℝ) ((⌈T₁⌉₊ + 2) * O.n : ℕ), d ∈ Icc (0 : ℝ) ((N + 2) * O.n : ℕ) := fun d hd => by
    refine ⟨le_trans (Nat.cast_nonneg _) hd.1, hd.2.trans ?_⟩
    exact_mod_cast Nat.mul_le_mul_right _ (by omega)
  have hT1 : ∀ d ∈ Icc ((⌈T₁⌉₊ * O.n : ℕ) : ℝ) ((⌈T₁⌉₊ + 2) * O.n : ℕ), O.n * T₁ ≤ d := fun d hd => by
    have h1 := hd.1; push_cast at h1
    have := Nat.le_ceil T₁
    nlinarith
  refine ⟨hdom.1, hdom.2.1, hdom.2.2.1, hdom.2.2.2.1, hdom.2.2.2.2.1, hdom.2.2.2.2.2, fun σ d hd => ?_, fun σ d hd => ?_⟩
  · exact ⟨u σ d, h113 σ d (hT1 d hd), hlift σ d (hDj d hd)⟩
  · have hd' : d ∈ Icc ((⌈T₁⌉₊ * O.n : ℕ) : ℝ) ((⌈T₁⌉₊ + 2) * O.n : ℕ) := ⟨hd.1, hd.2.trans (by
      exact_mod_cast Nat.mul_le_mul_right _ (by omega))⟩
    have hdn : d + O.n ∈ Icc (0 : ℝ) ((N + 2) * O.n : ℕ) := by
      have := hDj _ hd'; refine ⟨by linarith [this.1], ?_⟩
      have h1 := hd.2; push_cast at h1 ⊢
      have : (⌈T₁⌉₊ : ℝ) + 1 ≤ N + 1 := by exact_mod_cast Nat.succ_le_succ hT
      nlinarith
    rw [← hlift σ d (hDj d hd'), P.g_pi (P.sub ha' hk (h113 σ d (hT1 d hd'))), ← h112 σ d (hT1 d hd'), hlift σ _ hdn]

/-- **Small `k`, the start at the center** [Jas26b, p. 61]: "a small absolute disk about `0` in the based disk embeds at the
center, by Lemma 6.9(d), and Koebe's theorem gives `|π(u) - α| ≤ C|u|s` near `0`, since the image misses `z_1, …, z_n`. So
Proposition 11.3(c) gives capture by `D(α, x' s)` after at most `2L² + C√L + Ck log(2/x')` turns, using the radial path in the
disk for the equation for `g`." Here `ρ₀` is the radius of Lemma 6.9(d), `Iv` the inverse lift at the center on `D(0, ρ₀)`,
`h113` Proposition 11.3(c) with `x'' = ρ₀ X/32`, `h112` Lemma 11.2(b). -/
theorem center_small {O : Obj} {Dm : Set ℂ} {N : ℕ} (B : Basic O Dm N) (_h0 : (0 : ℂ) ∈ Dm) {ϖ Iv : ℂ → ℂ} {ρ₀ : ℝ}
    (hρ₀ : 0 < ρ₀) (hρ₁ : ρ₀ ≤ 1) (hϖ : DifferentiableOn ℂ ϖ (ball 0 1)) (hϖ0 : ϖ 0 = O.α 0) (h69 : InjOn ϖ (ball 0 ρ₀))
    (hϖz : ∀ u ∈ ball (0 : ℂ) ρ₀, ∀ l, 1 ≤ l → l ≤ O.n → ϖ u ≠ O.z l 0)
    (hIc : ContinuousOn Iv (ball 0 ρ₀)) (hIm : MapsTo Iv (ball 0 ρ₀) (ball 0 1)) (hI0 : Iv 0 = 0)
    (hIe : ∀ u ∈ ball (0 : ℂ) ρ₀, O.F 0 (ϖ (Iv u)) = ϖ u)
    {r : ℝ} {g : ℂ → ℂ} {y X : ℝ} (R : RoundAt O 0 O.n r g y) (hy0 : 0 < y) (hy : y ≤ 1 / 2) (hX0 : 0 < X) (hX : X ≤ y / 4)
    {u : Bool → ℝ → ℂ} (hlift : ∀ σ, ∀ d ∈ Icc (0 : ℝ) ((N + 2) * O.n : ℕ), ϖ (u σ d) = O.y σ d 0) {T₁ : ℝ}
    (h113 : ∀ σ d, O.n * T₁ ≤ d → ‖u σ d‖ ≤ ρ₀ * X / 32) (h112 : ∀ σ d, O.n * T₁ ≤ d → u σ (d + O.n) = Iv (u σ d))
    (hT : ⌈T₁⌉₊ ≤ N) :
    Captures (O.F 0) O.n (O.α 0) (fun σ d => O.y σ d 0) (ball (O.α 0) (X * r)) ⌈T₁⌉₊ g := by
  have hn := B.n_pos
  have hdom := R.domain hy0 hy hX0 hX
  have hr := R.pos
  have hX1 : X ≤ 1 / 8 := by linarith
  -- Koebe: `|π(u) - α| ≤ 16 r |u| / ρ₀` for `|u| ≤ ρ₀/2`
  have hsub : ball (0 : ℂ) ρ₀ ⊆ ball 0 1 := ball_subset_ball hρ₁
  have hd0 : ‖deriv ϖ 0‖ ≤ 4 * r / ρ₀ := by
    have hq := MLC.Cusp.quarter' hρ₀ (hϖ.mono hsub) h69
    obtain ⟨i, hi1, hin, hie⟩ := R.eq
    have h1 : O.z i 0 ∉ ball (ϖ 0) (ρ₀ * ‖deriv ϖ 0‖ / 4) := fun h => by
      obtain ⟨v, hv, hve⟩ := hq h
      exact hϖz v hv i hi1 hin hve
    rw [mem_ball_iff_norm, not_lt, hϖ0, ← hie] at h1
    rw [le_div_iff₀ hρ₀]; linarith
  have hkb : ∀ v : ℂ, ‖v‖ ≤ ρ₀ / 2 → ‖ϖ v - O.α 0‖ ≤ 16 * r / ρ₀ * ‖v‖ := fun v hv => by
    have h1 := koebe_ball hρ₀ (hϖ.mono hsub) h69 (z := v) (a := 0) (by rw [sub_zero]; linarith)
    rw [sub_zero, hϖ0] at h1
    have h2 : (1 / 2 : ℝ) ^ 2 ≤ (1 - ‖v‖ / ρ₀) ^ 2 := by
      have : ‖v‖ / ρ₀ ≤ 1 / 2 := by rw [div_le_iff₀ hρ₀]; linarith
      exact pow_le_pow_left₀ (by norm_num) (by linarith) 2
    calc ‖ϖ v - O.α 0‖ ≤ ‖deriv ϖ 0‖ * ‖v‖ / (1 - ‖v‖ / ρ₀) ^ 2 := h1
      _ ≤ (4 * r / ρ₀) * ‖v‖ / (1 / 2) ^ 2 := by gcongr
      _ = 16 * r / ρ₀ * ‖v‖ := by ring
  -- the points `u σ d` with `d ≥ n T₁` lie in the small disk and project into `D(α, X r / 2)`
  have hsmall : ∀ σ d, O.n * T₁ ≤ d → ∀ t ∈ Icc (0 : ℝ) 1, ‖ϖ ((t : ℂ) * u σ d) - O.α 0‖ ≤ X * r / 2 ∧
      (t : ℂ) * u σ d ∈ ball (0 : ℂ) ρ₀ := fun σ d hd t ht => by
    have h1 := h113 σ d hd
    have h2 : ‖(t : ℂ) * u σ d‖ ≤ ρ₀ * X / 32 := by
      rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg ht.1]
      calc t * ‖u σ d‖ ≤ 1 * ‖u σ d‖ := by gcongr; exact ht.2
        _ ≤ _ := by rw [one_mul]; exact h1
    refine ⟨(hkb _ (by nlinarith)).trans ?_, mem_ball_zero_iff.2 (by nlinarith)⟩
    calc 16 * r / ρ₀ * ‖(t : ℂ) * u σ d‖ ≤ 16 * r / ρ₀ * (ρ₀ * X / 32) := by gcongr
      _ = X * r / 2 := by field_simp; ring
  have hDj : ∀ d ∈ Icc ((⌈T₁⌉₊ * O.n : ℕ) : ℝ) ((⌈T₁⌉₊ + 2) * O.n : ℕ), d ∈ Icc (0 : ℝ) ((N + 2) * O.n : ℕ) := fun d hd => by
    refine ⟨le_trans (Nat.cast_nonneg _) hd.1, hd.2.trans ?_⟩
    exact_mod_cast Nat.mul_le_mul_right _ (by omega)
  have hT1 : ∀ d ∈ Icc ((⌈T₁⌉₊ * O.n : ℕ) : ℝ) ((⌈T₁⌉₊ + 2) * O.n : ℕ), O.n * T₁ ≤ d := fun d hd => by
    have h1 := hd.1; push_cast at h1
    have := Nat.le_ceil T₁
    have hn0 : (0 : ℝ) ≤ O.n := Nat.cast_nonneg _
    nlinarith
  refine ⟨hdom.1, hdom.2.1, hdom.2.2.1, hdom.2.2.2.1, hdom.2.2.2.2.1, hdom.2.2.2.2.2, fun σ d hd => ?_, fun σ d hd => ?_⟩
  · have h1 := (hsmall σ d (hT1 d hd) 1 ⟨zero_le_one, le_rfl⟩).1
    rw [Complex.ofReal_one, one_mul, hlift σ d (hDj d hd)] at h1
    rw [mem_ball_iff_norm]; nlinarith
  · have hd' : d ∈ Icc ((⌈T₁⌉₊ * O.n : ℕ) : ℝ) ((⌈T₁⌉₊ + 2) * O.n : ℕ) := ⟨hd.1, hd.2.trans (by
      exact_mod_cast Nat.mul_le_mul_right _ (by omega))⟩
    have hdn : d + O.n ∈ Icc (0 : ℝ) ((N + 2) * O.n : ℕ) := by
      have := hDj _ hd'; refine ⟨by linarith [this.1, (Nat.cast_nonneg O.n : (0 : ℝ) ≤ O.n)], ?_⟩
      have h1 := hd.2; push_cast at h1 ⊢
      have : (⌈T₁⌉₊ : ℝ) + 1 ≤ N + 1 := by exact_mod_cast Nat.succ_le_succ hT
      nlinarith
    rw [← hlift σ d (hDj d hd'), ← hlift σ _ hdn, h112 σ d (hT1 d hd')]
    -- the radial path: both `t ↦ π(I(t u))` and `t ↦ g(π(t u))` lift `t ↦ π(t u)` from `α`
    have hsm := hsmall σ d (hT1 d hd')
    have hin : ∀ t ∈ Icc (0 : ℝ) 1, ϖ ((t : ℂ) * u σ d) ∈ ball (O.α 0) r := fun t ht => by
      rw [mem_ball_iff_norm]; nlinarith [(hsm t ht).1]
    have hpath : ContinuousOn (fun t : ℝ => (t : ℂ) * u σ d) (Icc 0 1) := by fun_prop
    have hc1 : ContinuousOn (fun t : ℝ => g (ϖ ((t : ℂ) * u σ d))) (Icc 0 1) :=
      R.diff.continuousOn.comp (hϖ.continuousOn.comp hpath fun t ht => hsub (hsm t ht).2) hin
    have hc2 : ContinuousOn (fun t : ℝ => ϖ (Iv ((t : ℂ) * u σ d))) (Icc 0 1) :=
      hϖ.continuousOn.comp (hIc.comp hpath fun t ht => (hsm t ht).2) fun t ht => hIm (hsm t ht).2
    have := root_uniq (c := fun _ : ℝ => O.ψ 0) isPreconnected_Icc continuousOn_const O.n hc1 hc2
      (fun t ht => by
        show O.F 0 _ = O.F 0 _
        rw [R.inv _ (hin t ht), hIe _ (hsm t ht).2]) (fun t ht l hl hln => by
        show O.F 0 _ ≠ _
        rw [R.inv _ (hin t ht)]; exact R.avoid _ (hin t ht) l hl hln) (a := 0) ⟨le_rfl, zero_le_one⟩
      (by simp only [Complex.ofReal_zero, zero_mul, hI0, hϖ0, R.fix]) ⟨zero_le_one, le_rfl⟩
    simpa using this

end MLC.Transport
