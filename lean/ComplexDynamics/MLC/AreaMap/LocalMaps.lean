/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.AreaMap.BoundaryCoordinate

@[expose] public section

/-! # AreaMap, Local Maps

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex Function
open scoped Real ComplexConjugate

namespace MLC.AMap
open MLC.Vertex

/-! ## 8. The map `E` of Appendix B.3 -/

lemma m_mul {q : ℕ} {c z : ℂ} (hz : (f c)^[q] z = z) (r : ℕ) : m (q * r) c z = m q c z ^ r := by
  have hF : HasDerivAt (f c)^[q] (m q c z) z := (hasDerivAt_iter q c z).differentiableAt.hasDerivAt
  have := HasDerivAt.iterate z hF hz r
  rw [← iterate_mul] at this
  exact this.deriv

/-- Linearizing coordinates near one parameter: `Φ` for the Blaschke product at `1`, `χ` for `f^q` at the landing point `y`
(`χ` is the inverse of the coordinate `ψ` of the paper, translated by `y`). -/
structure Loc (ψ y : ℂ → ℂ) (q : ℕ) (μ₀ : ℂ) (s ρ ρ' : ℝ) (Φ χ : ℂ → ℂ → ℂ) : Prop where
  s_pos : 0 < s
  sub : ball μ₀ s ⊆ ball 0 1
  ρ'_pos : 0 < ρ'
  Φc : ContinuousOn (fun p : ℂ × ℂ => Φ p.1 p.2) (ball μ₀ s ×ˢ ball 0 ρ)
  hΦ : ∀ μ ∈ ball μ₀ s, PhiG μ ρ (Φ μ)
  χc : ContinuousOn (fun p : ℂ × ℂ => χ p.1 p.2) (ball μ₀ s ×ˢ ball 0 ρ')
  rep : ∀ μ ∈ ball μ₀ s, 1 < ‖m q (ψ μ) (y μ)‖
  χd : ∀ μ ∈ ball μ₀ s, DifferentiableOn ℂ (χ μ) (ball 0 ρ')
  χ0 : ∀ μ ∈ ball μ₀ s, χ μ 0 = 0
  χ1 : ∀ μ ∈ ball μ₀ s, HasDerivAt (χ μ) 1 0
  χi : ∀ μ ∈ ball μ₀ s, ∀ u ∈ ball (0 : ℂ) ρ', ∀ v ∈ ball (0 : ℂ) ρ', ‖χ μ u - χ μ v - (u - v)‖ ≤ 1 / 4 * ‖u - v‖
  χe : ∀ μ ∈ ball μ₀ s, ∀ v ∈ ball (0 : ℂ) ρ', m q (ψ μ) (y μ) * v ∈ ball (0 : ℂ) ρ' →
    (f (ψ μ))^[q] (y μ + χ μ v) = y μ + χ μ (m q (ψ μ) (y μ) * v)

lemma exists_loc {ψ y : ℂ → ℂ} {q : ℕ} (hψ : DifferentiableOn ℂ ψ (ball 0 1)) (hy : DifferentiableOn ℂ y (ball 0 1))
    (hf : ∀ μ ∈ ball (0 : ℂ) 1, (f (ψ μ))^[q] (y μ) = y μ) (hrep : ∀ μ ∈ ball (0 : ℂ) 1, 1 < ‖m q (ψ μ) (y μ)‖) {μ₀ : ℂ}
    (hμ₀ : μ₀ ∈ ball (0 : ℂ) 1) : ∃ s ρ ρ' Φ χ, Loc ψ y q μ₀ s ρ ρ' Φ χ := by
  have hψc : ∀ μ ∈ ball (0 : ℂ) 1, ContinuousAt ψ μ := fun μ hμ => (hψ.differentiableAt (isOpen_ball.mem_nhds hμ)).continuousAt
  have hyc : ∀ μ ∈ ball (0 : ℂ) 1, ContinuousAt y μ := fun μ hμ => (hy.differentiableAt (isOpen_ball.mem_nhds hμ)).continuousAt
  have hev : ∀ᶠ μ in 𝓝 μ₀, μ ∈ ball (0 : ℂ) 1 := isOpen_ball.mem_nhds hμ₀
  obtain ⟨s₁, ρ', χ, hs₁, hsub, hρ', h1, h2⟩ := koenigs_param' (G := fun μ z => (f (ψ μ))^[q] (y μ + z) - y μ)
    (D := fun μ => m q (ψ μ) (y μ)) (t₀ := μ₀) (by
      have : ∀ᶠ p : ℂ × ℂ in 𝓝 (μ₀, 0), p.1 ∈ ball (0 : ℂ) 1 := (continuous_fst.tendsto (μ₀, (0 : ℂ))).eventually hev
      filter_upwards [this] with p hp
      have c1 : Tendsto (fun p : ℂ × ℂ => ψ p.1) (𝓝 p) (𝓝 (ψ p.1)) := (hψc _ hp).tendsto.comp (continuous_fst.tendsto p)
      have c2 : Tendsto (fun p : ℂ × ℂ => y p.1) (𝓝 p) (𝓝 (y p.1)) := (hyc _ hp).tendsto.comp (continuous_fst.tendsto p)
      refine ⟨(tendsto_iter' c1 (c2.add (continuous_snd.tendsto p)) q).sub c2, ?_⟩
      have d1 := ((hasDerivAt_iter q (ψ p.1) (y p.1 + p.2)).comp_const_add (y p.1) p.2).sub_const (y p.1)
      exact d1.differentiableAt) (by
      filter_upwards [hev] with μ hμ
      refine ⟨by rw [add_zero, hf μ hμ, sub_self], ?_, tendsto_m (hψc μ hμ).tendsto (hyc μ hμ).tendsto q⟩
      have d1 := (((hasDerivAt_iter q (ψ μ) (y μ + 0)).comp_const_add (y μ) 0).sub_const (y μ))
      rw [add_zero, ← m_eq] at d1
      exact d1) (hrep μ₀ hμ₀) hev
  obtain ⟨s, ρ, Φ, hs, hsb, hρ, hΦc, hΦ⟩ := exists_PhiG hμ₀ (ball_mem_nhds μ₀ hs₁)
  have hsb1 : ball μ₀ s ⊆ ball μ₀ s₁ := fun μ hμ => (hsb hμ).1
  refine ⟨s, ρ, ρ', Φ, χ, ⟨hs, fun μ hμ => (hsb hμ).2, hρ', hΦc, hΦ, h1.mono (prod_mono hsb1 subset_rfl), ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · exact fun μ hμ => (h2 μ (hsb1 hμ)).1
  · exact fun μ hμ => (h2 μ (hsb1 hμ)).2.1
  · exact fun μ hμ => (h2 μ (hsb1 hμ)).2.2.1
  · exact fun μ hμ => (h2 μ (hsb1 hμ)).2.2.2.1
  · exact fun μ hμ => (h2 μ (hsb1 hμ)).2.2.2.2.1
  · intro μ hμ v hv hv'
    have := (h2 μ (hsb1 hμ)).2.2.2.2.2 v hv hv'
    linear_combination this

namespace Loc
variable {ψ y : ℂ → ℂ} {q : ℕ} {μ₀ : ℂ} {s ρ ρ' : ℝ} {Φ χ : ℂ → ℂ → ℂ}

lemma injχ (L : Loc ψ y q μ₀ s ρ ρ' Φ χ) {μ : ℂ} (hμ : μ ∈ ball μ₀ s) : InjOn (χ μ) (ball 0 ρ') := fun u hu v hv e => by
  have := inj_of_close (L.χi μ hμ) hu hv
  rw [e, sub_self, norm_zero, mul_zero] at this
  exact sub_eq_zero.1 (norm_le_zero_iff.1 this)

/-- the inverse of `χ` -/
noncomputable def X (χ : ℂ → ℂ → ℂ) (ρ' : ℝ) (μ x : ℂ) : ℂ := invFunOn (χ μ) (ball 0 ρ') x

lemma X_spec (L : Loc ψ y q μ₀ s ρ ρ' Φ χ) {μ x : ℂ} (hμ : μ ∈ ball μ₀ s) (hx : ‖x‖ < ρ' / 4) :
    X χ ρ' μ x ∈ ball (0 : ℂ) ρ' ∧ χ μ (X χ ρ' μ x) = x ∧ ‖X χ ρ' μ x‖ ≤ 2 * ‖x‖ := by
  have himg : x ∈ χ μ '' ball 0 ρ' := by
    refine koebe.quarter L.ρ'_pos (L.χd μ hμ) (L.injχ hμ) ?_
    rw [L.χ0 μ hμ, (L.χ1 μ hμ).deriv, mem_ball_zero_iff]; simpa using hx
  have h1 : X χ ρ' μ x ∈ ball (0 : ℂ) ρ' := invFunOn_mem himg
  have h2 : χ μ (X χ ρ' μ x) = x := invFunOn_eq himg
  refine ⟨h1, h2, ?_⟩
  have := inj_of_close (L.χi μ hμ) h1 (mem_ball_self L.ρ'_pos)
  rwa [L.χ0 μ hμ, h2, sub_zero, sub_zero] at this

lemma X_cont_aux (L : Loc ψ y q μ₀ s ρ ρ' Φ χ) {μ x v : ℂ} (hμ : μ ∈ ball μ₀ s) (h1 : v ∈ ball (0 : ℂ) ρ') (h2 : χ μ v = x) :
    Tendsto (fun p : ℂ × ℂ => 2 * ‖p.2 - χ p.1 v‖) (𝓝 (μ, x)) (𝓝 0) := by
  have c0 : Tendsto (fun p : ℂ × ℂ => χ p.1 p.2) (𝓝 (μ, v)) (𝓝 x) := by
    have := (L.χc.continuousAt ((isOpen_ball.prod isOpen_ball).mem_nhds (mk_mem_prod hμ h1))).tendsto
    rwa [h2] at this
  have c00 : Tendsto (fun p : ℂ × ℂ => (p.1, v)) (𝓝 (μ, x)) (𝓝 (μ, v)) := (continuous_fst.tendsto (μ, x)).prodMk_nhds tendsto_const_nhds
  have c1 : Tendsto (fun p : ℂ × ℂ => χ p.1 v) (𝓝 (μ, x)) (𝓝 x) := c0.comp c00
  have c3 : Tendsto (fun p : ℂ × ℂ => p.2 - χ p.1 v) (𝓝 (μ, x)) (𝓝 (x - x)) := (continuous_snd.tendsto (μ, x)).sub c1
  rw [sub_self] at c3
  have c4 := c3.norm.const_mul 2
  rwa [norm_zero, mul_zero] at c4

lemma X_cont (L : Loc ψ y q μ₀ s ρ ρ' Φ χ) {μ x : ℂ} (hμ : μ ∈ ball μ₀ s) (hx : ‖x‖ < ρ' / 4) :
    ContinuousAt (fun p : ℂ × ℂ => X χ ρ' p.1 p.2) (μ, x) := by
  obtain ⟨h1, h2, -⟩ := L.X_spec hμ hx
  rw [ContinuousAt, tendsto_iff_norm_sub_tendsto_zero]
  refine squeeze_zero' (Eventually.of_forall fun p => norm_nonneg _) ?_ (L.X_cont_aux hμ h1 h2)
  have e1 : ∀ᶠ p : ℂ × ℂ in 𝓝 (μ, x), p.1 ∈ ball μ₀ s := (continuous_fst.tendsto (μ, x)).eventually (isOpen_ball.mem_nhds hμ)
  have e2 : ∀ᶠ p : ℂ × ℂ in 𝓝 (μ, x), ‖p.2‖ < ρ' / 4 := (continuous_snd.tendsto (μ, x)).norm.eventually (gt_mem_nhds hx)
  filter_upwards [e1, e2] with p hp hp'
  obtain ⟨h3, h4, -⟩ := L.X_spec hp hp'
  have := inj_of_close (L.χi p.1 hp) h3 h1
  rwa [h4] at this

lemma X_diff (L : Loc ψ y q μ₀ s ρ ρ' Φ χ) {μ x : ℂ} (hμ : μ ∈ ball μ₀ s) (hx : ‖x‖ < ρ' / 4) :
    DifferentiableAt ℂ (X χ ρ' μ) x := by
  obtain ⟨h1, h2, -⟩ := L.X_spec hμ hx
  have := Chart.hasDerivAt_invFunOn isOpen_ball (L.χd μ hμ) (L.injχ hμ) h1
    (Koebe.deriv_ne_zero_of_injOn isOpen_ball (L.χd μ hμ) (L.injχ hμ) h1)
  rw [h2] at this
  exact this.differentiableAt

lemma χ_iter (L : Loc ψ y q μ₀ s ρ ρ' Φ χ) {μ : ℂ} (hμ : μ ∈ ball μ₀ s) (i : ℕ) {v : ℂ}
    (hv : m q (ψ μ) (y μ) ^ i * v ∈ ball (0 : ℂ) ρ') : (f (ψ μ))^[q * i] (y μ + χ μ v) = y μ + χ μ (m q (ψ μ) (y μ) ^ i * v) := by
  have hl := L.rep μ hμ
  set l := m q (ψ μ) (y μ)
  induction i with
  | zero => simp
  | succ i ih =>
    have e : l ^ (i + 1) * v = l * (l ^ i * v) := by ring
    have h1 : l ^ i * v ∈ ball (0 : ℂ) ρ' := by
      rw [e, mem_ball_zero_iff, norm_mul] at hv
      rw [mem_ball_zero_iff]
      exact (le_mul_of_one_le_left (norm_nonneg _) hl.le).trans_lt hv
    rw [mul_add, mul_one, add_comm, iterate_add_apply, ih h1, L.χe μ hμ _ h1 (by rw [← e]; exact hv), ← e]

end Loc

lemma PhiG.iter {μ : ℂ} (hμ : ‖μ‖ < 1) {ρ : ℝ} {Φ : ℂ → ℂ} (h : PhiG μ ρ Φ) (i : ℕ) {u : ℂ} (hu : (bet μ : ℂ) ^ i * u ∈ ball (0 : ℂ) ρ) :
    (Bl μ)^[i] (Φ u) = Φ ((bet μ : ℂ) ^ i * u) := by
  have hβ := bet_gt hμ
  induction i with
  | zero => simp
  | succ i ih =>
    have e : (bet μ : ℂ) ^ (i + 1) * u = bet μ * ((bet μ : ℂ) ^ i * u) := by ring
    have h1 : (bet μ : ℂ) ^ i * u ∈ ball (0 : ℂ) ρ := by
      rw [e, mem_ball_zero_iff, norm_mul, Complex.norm_real, Real.norm_of_nonneg (by linarith)] at hu
      rw [mem_ball_zero_iff]
      exact (le_mul_of_one_le_left (norm_nonneg _) hβ.le).trans_lt hu
    rw [iterate_succ_apply', ih h1, h.eqn _ h1 (by rw [← e]; exact hu), ← e]

/-- the scaled point `β^{-j} w` -/
noncomputable def sc (μ : ℂ) (j : ℕ) (w : ℂ) : ℂ := (((bet μ)⁻¹ ^ j : ℝ) : ℂ) * w

lemma sc_succ {μ : ℂ} (hμ : ‖μ‖ < 1) (j : ℕ) (w : ℂ) : (bet μ : ℂ) * sc μ (j + 1) w = sc μ j w := by
  have : (0 : ℝ) < bet μ := one_pos.trans (bet_gt hμ)
  rw [sc, sc, ← mul_assoc, ← ofReal_mul, pow_succ']
  congr 2; field_simp

lemma sc_im {μ : ℂ} (hμ : ‖μ‖ < 1) (j : ℕ) {w : ℂ} (hw : 0 < w.im) : 0 < (sc μ j w).im := by
  have : (0 : ℝ) < bet μ := one_pos.trans (bet_gt hμ)
  rw [sc, im_ofReal_mul]; positivity

lemma sc_tendsto {μ : ℂ} (hμ : ‖μ‖ < 1) (w : ℂ) : Tendsto (fun j => sc μ j w) atTop (𝓝 0) := by
  have hβ := bet_gt hμ
  have hβ0 : (0 : ℝ) < bet μ := by linarith
  have := ((continuous_ofReal.tendsto (0 : ℝ)).comp (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (bet μ)⁻¹) (by positivity)
    (inv_lt_one_of_one_lt₀ hβ))).mul_const w
  rw [ofReal_zero, zero_mul] at this
  exact this

section
variable {ψ y : ℂ → ℂ} {φ : ℂ → ℂ → ℂ} {n q r : ℕ}

/-- **The local form of `E`**: near `(μ₀, w₀)` there is a continuous function `e`, holomorphic in `w`, with
`y + χ (λ^{-rj} e) = φ (Φ (β^{-j} w))` for all `j ≥ j₀`. -/
theorem local_E (hn : 0 < n) (hqr : q * r = n) (hψ : DifferentiableOn ℂ ψ (ball 0 1))
    (h : ∀ μ ∈ ball (0 : ℂ) 1, NB (ψ μ) n μ (φ μ)) (hy : DifferentiableOn ℂ y (ball 0 1))
    (hf : ∀ μ ∈ ball (0 : ℂ) 1, (f (ψ μ))^[q] (y μ) = y μ) (hland : ∀ μ ∈ ball (0 : ℂ) 1, Land (φ μ) (y μ))
    {μ₀ : ℂ} {s ρ ρ' : ℝ} {Φ χ : ℂ → ℂ → ℂ} (L : Loc ψ y q μ₀ s ρ ρ' Φ χ) {w₀ : ℂ} (hw₀ : 0 < w₀.im) :
    ∃ (e : ℂ × ℂ → ℂ) (j₀ : ℕ), ∀ᶠ p : ℂ × ℂ in 𝓝 (μ₀, w₀), p.1 ∈ ball μ₀ s ∧ ContinuousAt e p ∧
      DifferentiableAt ℂ (fun w => e (p.1, w)) p.2 ∧ ∀ j ≥ j₀, sc p.1 j p.2 ∈ ball (0 : ℂ) ρ ∧
        ((m q (ψ p.1) (y p.1) ^ r)⁻¹) ^ j * e p ∈ ball (0 : ℂ) ρ' ∧
        y p.1 + χ p.1 (((m q (ψ p.1) (y p.1) ^ r)⁻¹) ^ j * e p) = φ p.1 (Φ p.1 (sc p.1 j p.2)) := by
  have hμs : μ₀ ∈ ball μ₀ s := mem_ball_self L.s_pos
  have hμ₀ : μ₀ ∈ ball (0 : ℂ) 1 := L.sub hμs
  have hμn : ‖μ₀‖ < 1 := by simpa using hμ₀
  have hψc : ∀ μ ∈ ball (0 : ℂ) 1, ContinuousAt ψ μ := fun μ hμ => (hψ.differentiableAt (isOpen_ball.mem_nhds hμ)).continuousAt
  have hyc : ∀ μ ∈ ball (0 : ℂ) 1, ContinuousAt y μ := fun μ hμ => (hy.differentiableAt (isOpen_ball.mem_nhds hμ)).continuousAt
  have hr0 : r ≠ 0 := by rintro rfl; omega
  have hFn : ∀ μ ∈ ball (0 : ℂ) 1, (f (ψ μ))^[n] (y μ) = y μ := fun μ hμ => by
    rw [← hqr, iterate_mul, iterate_fixed (hf μ hμ)]
  have hmn : ∀ μ ∈ ball (0 : ℂ) 1, m n (ψ μ) (y μ) = m q (ψ μ) (y μ) ^ r := fun μ hμ => by rw [← hqr, m_mul (hf μ hμ)]
  set Λ : ℂ → ℂ := fun μ => m q (ψ μ) (y μ) ^ r
  have hΛ1 : ∀ μ ∈ ball μ₀ s, 1 < ‖Λ μ‖ := fun μ hμ => by
    simp only [Λ]; rw [norm_pow]; exact one_lt_pow₀ (L.rep μ hμ) hr0
  have hΛc : ∀ μ ∈ ball (0 : ℂ) 1, ContinuousAt Λ μ := fun μ hμ =>
    ContinuousAt.pow (f := fun μ => m q (ψ μ) (y μ)) (tendsto_m (hψc μ hμ).tendsto (hyc μ hμ).tendsto q) r
  set B := ‖Λ μ₀‖ + 1
  have hB : 2 < B := by have := hΛ1 μ₀ hμs; simp only [B]; linarith
  have hρ' := L.ρ'_pos
  set r₀ := ρ' / (8 * B)
  have hr₀ : 0 < r₀ := by positivity
  have hr₀B : 4 * r₀ * B = ρ' / 2 := by simp only [r₀]; field_simp; ring
  have hr₀2 : 2 * r₀ < ρ' / 4 := by nlinarith
  obtain ⟨ε₀, hε₀, hT⟩ := trap hn hψ.continuousOn h hμ₀ (hFn μ₀ hμ₀) (hland μ₀ hμ₀) (by rw [hmn μ₀ hμ₀]; exact hΛ1 μ₀ hμs)
    L.s_pos L.sub L.Φc L.hΦ hw₀ hr₀
  obtain ⟨b, hb1, hb2⟩ := exists_between (bet_gt hμn)
  have hb0 : 0 < b := by linarith
  obtain ⟨j₀, hj₀⟩ := (((tendsto_pow_atTop_nhds_zero_of_lt_one (r := b⁻¹) (by positivity) (inv_lt_one_of_one_lt₀ hb1)).eventually_le_const
    hε₀)).exists
  set x : ℕ → ℂ × ℂ → ℂ := fun j p => φ p.1 (Φ p.1 (sc p.1 j p.2)) - y p.1
  set ej : ℕ → ℂ × ℂ → ℂ := fun j p => Loc.X χ ρ' p.1 (x j p)
  refine ⟨fun p => Λ p.1 ^ j₀ * ej j₀ p, j₀, ?_⟩
  have e1 : ∀ᶠ μ in 𝓝 μ₀, ‖y μ - y μ₀‖ < r₀ ∧ ‖Λ μ‖ < B ∧ b < bet μ := by
    have h1 : ∀ᶠ μ in 𝓝 μ₀, ‖y μ - y μ₀‖ < r₀ := by
      have := ((hyc μ₀ hμ₀).sub continuousAt_const).norm (f := fun μ => y μ - y μ₀)
      exact this.eventually (gt_mem_nhds (by simpa using hr₀))
    exact h1.and (((hΛc μ₀ hμ₀).norm.eventually (gt_mem_nhds (lt_add_one _))).and
      ((continuousAt_bet hμn).eventually (lt_mem_nhds hb2)))
  filter_upwards [hT, (continuous_fst.tendsto (μ₀, w₀)).eventually e1] with p ⟨hp1, hp2, hp3⟩ ⟨hp4, hp5, hp6⟩
  have hp0 := L.sub hp1
  have hpn : ‖p.1‖ < 1 := by simpa using hp0
  have hΛ0 : Λ p.1 ≠ 0 := norm_pos_iff.1 (one_pos.trans (hΛ1 _ hp1))
  have hbp : 0 < bet p.1 := hb0.trans hp6
  -- the scaled points
  have hscale : ∀ j ≥ j₀, (bet p.1)⁻¹ ^ j ∈ Ioc (0 : ℝ) ε₀ := fun j hj => by
    refine ⟨by positivity, ?_⟩
    calc (bet p.1)⁻¹ ^ j ≤ b⁻¹ ^ j := by gcongr
      _ ≤ b⁻¹ ^ j₀ := pow_le_pow_of_le_one (by positivity) (inv_le_one_of_one_le₀ hb1.le) hj
      _ ≤ ε₀ := hj₀
  have hsc : ∀ j ≥ j₀, sc p.1 j p.2 ∈ ball (0 : ℂ) ρ := fun j hj => (hp3 _ (hscale j hj)).1
  have hin : ∀ j ≥ j₀, Φ p.1 (sc p.1 j p.2) ∈ ball (0 : ℂ) 1 := fun j hj => (L.hΦ _ hp1).maps _ (hsc j hj) (sc_im hpn j hp2)
  have hx : ∀ j ≥ j₀, ‖x j p‖ < 2 * r₀ := fun j hj => by
    have h1 := (hp3 _ (hscale j hj)).2
    have e : x j p = (φ p.1 (Φ p.1 (sc p.1 j p.2)) - y μ₀) - (y p.1 - y μ₀) := by simp only [x]; ring
    rw [e]
    refine (norm_sub_le _ _).trans_lt ?_
    have h1' : ‖φ p.1 (Φ p.1 (sc p.1 j p.2)) - y μ₀‖ < r₀ := h1
    linarith
  have hX : ∀ j ≥ j₀, ej j p ∈ ball (0 : ℂ) ρ' ∧ χ p.1 (ej j p) = x j p ∧ ‖ej j p‖ ≤ 2 * ‖x j p‖ := fun j hj =>
    L.X_spec hp1 ((hx j hj).trans hr₀2)
  have hstep : ∀ j ≥ j₀, Λ p.1 * ej (j + 1) p = ej j p := fun j hj => by
    have hj1 : j₀ ≤ j + 1 := by omega
    obtain ⟨a1, a2, a3⟩ := hX (j + 1) hj1
    have h1 : Λ p.1 * ej (j + 1) p ∈ ball (0 : ℂ) ρ' := by
      rw [mem_ball_zero_iff, norm_mul]
      have h2 := hx (j + 1) hj1
      calc _ ≤ B * (4 * r₀) := by gcongr; linarith
        _ < ρ' := by linarith
    refine L.injχ hp1 h1 (hX j hj).1 ?_
    have h2 := L.χ_iter hp1 r h1
    rw [hqr, a2, (show y p.1 + x (j + 1) p = φ p.1 (Φ p.1 (sc p.1 (j + 1) p.2)) by simp only [x]; ring),
      (h _ hp0).eqn _ (hin _ hj1), (L.hΦ _ hp1).eqn _ (hsc _ hj1) (by rw [sc_succ hpn]; exact hsc j hj), sc_succ hpn] at h2
    rw [(hX j hj).2.1]
    simp only [x]; rw [h2]; ring
  have hall : ∀ i, Λ p.1 ^ i * ej (j₀ + i) p = ej j₀ p := by
    intro i
    induction i with
    | zero => simp
    | succ i ih => rw [pow_succ, mul_assoc, ← add_assoc, hstep _ (by omega), ih]
  -- regularity
  have hsc_c : ContinuousAt (fun p : ℂ × ℂ => (p.1, sc p.1 j₀ p.2)) p := by
    have h1 : ContinuousAt (fun p : ℂ × ℂ => (((bet p.1)⁻¹ ^ j₀ : ℝ) : ℂ)) p := by
      have h2 : ContinuousAt (fun p : ℂ × ℂ => bet p.1) p := ContinuousAt.comp (g := bet) (continuousAt_bet hpn) continuousAt_fst
      exact continuous_ofReal.continuousAt.comp ((h2.inv₀ hbp.ne').pow j₀)
    exact continuousAt_fst.prodMk (h1.mul continuousAt_snd)
  have hx_c : ContinuousAt (x j₀) p := by
    have h1 : ContinuousAt (fun p : ℂ × ℂ => (p.1, Φ p.1 (sc p.1 j₀ p.2))) p :=
      continuousAt_fst.prodMk (ContinuousAt.comp (g := fun p : ℂ × ℂ => Φ p.1 p.2) (f := fun p : ℂ × ℂ => (p.1, sc p.1 j₀ p.2))
        (L.Φc.continuousAt ((isOpen_ball.prod isOpen_ball).mem_nhds ⟨hp1, hsc j₀ le_rfl⟩)) hsc_c)
    have h2 := ContinuousAt.comp (g := fun p : ℂ × ℂ => φ p.1 p.2) (f := fun p : ℂ × ℂ => (p.1, Φ p.1 (sc p.1 j₀ p.2))) (x := p)
      (NB.continuousAt hn hψ.continuousOn h hp0 (hin j₀ le_rfl)) h1
    exact h2.sub (ContinuousAt.comp (g := y) (hyc _ hp0) continuousAt_fst)
  have hx4 := (hx j₀ le_rfl).trans hr₀2
  refine ⟨hp1, ?_, ?_, fun j hj => ⟨hsc j hj, ?_⟩⟩
  · refine ContinuousAt.mul (ContinuousAt.pow (ContinuousAt.comp (g := Λ) (hΛc _ hp0) continuousAt_fst) _) ?_
    exact ContinuousAt.comp (g := fun p : ℂ × ℂ => Loc.X χ ρ' p.1 p.2) (f := fun p => (p.1, x j₀ p)) (L.X_cont hp1 hx4)
      (continuousAt_fst.prodMk hx_c)
  · have d1 : DifferentiableAt ℂ (fun w => Φ p.1 (sc p.1 j₀ w)) p.2 := DifferentiableAt.comp (g := Φ p.1) (f := fun w => sc p.1 j₀ w) p.2
      ((L.hΦ _ hp1).diff.differentiableAt (isOpen_ball.mem_nhds (hsc j₀ le_rfl))) (by unfold sc; fun_prop)
    have d2 : DifferentiableAt ℂ (fun w => φ p.1 (Φ p.1 (sc p.1 j₀ w))) p.2 :=
      DifferentiableAt.comp (g := φ p.1) (f := fun w => Φ p.1 (sc p.1 j₀ w)) p.2 ((h _ hp0).da (hin j₀ le_rfl)) d1
    have d3 : DifferentiableAt ℂ (fun w => x j₀ (p.1, w)) p.2 := d2.sub_const (y p.1)
    have d4 : DifferentiableAt ℂ (fun w => ej j₀ (p.1, w)) p.2 :=
      DifferentiableAt.comp (g := Loc.X χ ρ' p.1) (f := fun w => x j₀ (p.1, w)) p.2 (L.X_diff hp1 hx4) d3
    exact d4.const_mul (Λ p.1 ^ j₀)
  · obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le hj
    have e : (Λ p.1)⁻¹ ^ (j₀ + i) * (Λ p.1 ^ j₀ * ej j₀ p) = ej (j₀ + i) p := by
      rw [← hall i, inv_pow, pow_add]; field_simp
    change (Λ p.1)⁻¹ ^ (j₀ + i) * (Λ p.1 ^ j₀ * ej j₀ p) ∈ _ ∧ y p.1 + χ p.1 ((Λ p.1)⁻¹ ^ (j₀ + i) * (Λ p.1 ^ j₀ * ej j₀ p)) = _
    rw [e]
    refine ⟨(hX _ hj).1, ?_⟩
    rw [(hX _ hj).2.1]; simp only [x]; ring

/-- How `E μ` is made of the coordinates `Φ` of `B` at `1` and `χ` of `f^q` at `y`: `y + χ(κ^{-j} E(w)) = φ(Φ(β^{-j} w))` for large `j`,
`κ = λ^r`. -/
def ELink (c : ℂ) (φ : ℂ → ℂ) (q : ℕ) (μ y lam κ : ℂ) (E : ℂ → ℂ) : Prop := ∃ (ρ ρ' : ℝ) (Φ χ : ℂ → ℂ), PhiG μ ρ Φ ∧ 0 < ρ' ∧
  DifferentiableOn ℂ χ (ball 0 ρ') ∧ χ 0 = 0 ∧ HasDerivAt χ 1 0 ∧
  (∀ v ∈ ball (0 : ℂ) ρ', lam * v ∈ ball (0 : ℂ) ρ' → (f c)^[q] (y + χ v) = y + χ (lam * v)) ∧
  ∀ w : ℂ, 0 < w.im → ∀ᶠ j in atTop, sc μ j w ∈ ball (0 : ℂ) ρ ∧ (κ⁻¹) ^ j * E w ∈ ball (0 : ℂ) ρ' ∧ y + χ ((κ⁻¹) ^ j * E w) = φ (Φ (sc μ j w))

/-- **[Jas26b, Appendix B.3]**, with joint continuity: the map `E`. Here `f^q` fixes the landing point `y(μ)` of the arm of `D_0`, with multiplier
`λ(μ)`, and `n = q r`. -/
theorem exists_areaMap (hn : 0 < n) (hqr : q * r = n) (hψ : DifferentiableOn ℂ ψ (ball 0 1))
    (h : ∀ μ ∈ ball (0 : ℂ) 1, NB (ψ μ) n μ (φ μ)) (hy : DifferentiableOn ℂ y (ball 0 1))
    (hf : ∀ μ ∈ ball (0 : ℂ) 1, (f (ψ μ))^[q] (y μ) = y μ) (hland : ∀ μ ∈ ball (0 : ℂ) 1, Land (φ μ) (y μ))
    (hyf : ∀ μ ∈ ball (0 : ℂ) 1, y μ ∈ frontier (φ μ '' ball 0 1)) (hrep : ∀ μ ∈ ball (0 : ℂ) 1, 1 < ‖m q (ψ μ) (y μ)‖) :
    ∃ E : ℂ → ℂ → ℂ, AreaMap r (fun μ => m q (ψ μ) (y μ)) E ∧
      ∀ μ ∈ ball (0 : ℂ) 1, ELink (ψ μ) (φ μ) q μ (y μ) (m q (ψ μ) (y μ)) (m q (ψ μ) (y μ) ^ r) (E μ) := by
  have hr0 : r ≠ 0 := by rintro rfl; omega
  have hdat : ∀ μ, ∃ (s ρ ρ' : ℝ) (Φ χ : ℂ → ℂ → ℂ), μ ∈ ball (0 : ℂ) 1 → Loc ψ y q μ s ρ ρ' Φ χ := fun μ => by
    by_cases hμ : μ ∈ ball (0 : ℂ) 1
    · obtain ⟨s, ρ, ρ', Φ, χ, L⟩ := exists_loc hψ hy hf hrep hμ
      exact ⟨s, ρ, ρ', Φ, χ, fun _ => L⟩
    · exact ⟨0, 0, 0, 0, 0, fun a => absurd a hμ⟩
  choose s ρ ρ' Φ χ hL using hdat
  set l : ℂ → ℂ := fun μ => m q (ψ μ) (y μ)
  set E : ℂ → ℂ → ℂ := fun μ w => limUnder atTop fun j : ℕ => (φ μ (Φ μ μ (sc μ j w)) - y μ) / ((l μ ^ r)⁻¹) ^ j
  have hl1 : ∀ μ ∈ ball (0 : ℂ) 1, 1 < ‖l μ ^ r‖ := fun μ hμ => by rw [norm_pow]; exact one_lt_pow₀ (hrep μ hμ) hr0
  -- `E` has the local form
  have key : ∀ μ₀ ∈ ball (0 : ℂ) 1, ∀ w₀ : ℂ, 0 < w₀.im → ∃ (e : ℂ × ℂ → ℂ) (j₀ : ℕ), ∀ᶠ p : ℂ × ℂ in 𝓝 (μ₀, w₀),
      p.1 ∈ ball μ₀ (s μ₀) ∧ ContinuousAt e p ∧ DifferentiableAt ℂ (fun w => e (p.1, w)) p.2 ∧ E p.1 p.2 = e p ∧ ∀ j ≥ j₀,
        sc p.1 j p.2 ∈ ball (0 : ℂ) (ρ μ₀) ∧ ((l p.1 ^ r)⁻¹) ^ j * e p ∈ ball (0 : ℂ) (ρ' μ₀) ∧
        y p.1 + χ μ₀ p.1 (((l p.1 ^ r)⁻¹) ^ j * e p) = φ p.1 (Φ μ₀ p.1 (sc p.1 j p.2)) := by
    intro μ₀ hμ₀ w₀ hw₀
    have L := hL μ₀ hμ₀
    obtain ⟨e, j₀, H⟩ := local_E hn hqr hψ h hy hf hland L hw₀
    refine ⟨e, j₀, H.mono fun p ⟨a1, a2, a3, a4⟩ => ⟨a1, a2, a3, ?_, a4⟩⟩
    have hp0 := L.sub a1
    have hpn : ‖p.1‖ < 1 := by simpa using hp0
    have hΛ := hl1 p.1 hp0
    have hΛ0 : l p.1 ^ r ≠ 0 := norm_pos_iff.1 (one_pos.trans hΛ)
    have h1 : Tendsto (fun j : ℕ => ((l p.1 ^ r)⁻¹) ^ j) atTop (𝓝 0) :=
      tendsto_pow_atTop_nhds_zero_of_norm_lt_one (by rw [norm_inv]; exact inv_lt_one_of_one_lt₀ hΛ)
    have h2 := tendsto_quot (L.χ1 _ a1) (L.χ0 _ a1) h1 (Eventually.of_forall fun j => pow_ne_zero _ (inv_ne_zero hΛ0)) (e p)
    rw [one_mul] at h2
    refine Tendsto.limUnder_eq (h2.congr' ?_)
    have hU := (sc_tendsto hpn p.2).eventually (((hL p.1 hp0).hΦ p.1 (mem_ball_self (hL p.1 hp0).s_pos)).unique hpn (L.hΦ _ a1))
    filter_upwards [hU, eventually_ge_atTop j₀] with j hj hj'
    rw [hj, ← (a4 j hj').2.2, add_sub_cancel_left]
  -- at one parameter
  have key1 : ∀ μ ∈ ball (0 : ℂ) 1, ∀ w : ℂ, 0 < w.im → ∀ᶠ j in atTop, sc μ j w ∈ ball (0 : ℂ) (ρ μ) ∧
      ((l μ ^ r)⁻¹) ^ j * E μ w ∈ ball (0 : ℂ) (ρ' μ) ∧ y μ + χ μ μ (((l μ ^ r)⁻¹) ^ j * E μ w) = φ μ (Φ μ μ (sc μ j w)) := by
    intro μ hμ w hw
    obtain ⟨e, j₀, H⟩ := key μ hμ w hw
    obtain ⟨-, -, -, a3, a4⟩ := H.self_of_nhds
    simp only at a3 a4
    rw [a3]
    exact (eventually_ge_atTop j₀).mono a4
  have hLμ : ∀ μ ∈ ball (0 : ℂ) 1, μ ∈ ball μ (s μ) := fun μ hμ => mem_ball_self (hL μ hμ).s_pos
  have hΦm : ∀ μ ∈ ball (0 : ℂ) 1, ∀ w : ℂ, 0 < w.im → ∀ j, sc μ j w ∈ ball (0 : ℂ) (ρ μ) → Φ μ μ (sc μ j w) ∈ ball (0 : ℂ) 1 :=
    fun μ hμ w hw j hj => ((hL μ hμ).hΦ μ (hLμ μ hμ)).maps _ hj (sc_im (by simpa using hμ) j hw)
  -- the injectivity relation with exponent `i ≥ 0`
  have hinj : ∀ μ ∈ ball (0 : ℂ) 1, ∀ w w' : ℂ, 0 < w.im → 0 < w'.im → ∀ i : ℕ, E μ w = l μ ^ i * E μ w' →
      ∃ a : ℕ, w / w' = (bet μ : ℂ) ^ a := by
    intro μ hμ w w' hw hw' i he
    have hμn : ‖μ‖ < 1 := by simpa using hμ
    have L := hL μ hμ
    have hP := L.hΦ μ (hLμ μ hμ)
    have hN := h μ hμ
    set a := q * i / n
    have hsm : ∀ᶠ j in atTop, (bet μ : ℂ) ^ a * sc μ j w' ∈ ball (0 : ℂ) (ρ μ) := by
      have := (sc_tendsto hμn w').const_mul ((bet μ : ℂ) ^ a)
      rw [mul_zero] at this
      exact this.eventually (ball_mem_nhds _ hP.pos)
    obtain ⟨j, ⟨a1, a2, a3⟩, ⟨b1, b2, b3⟩, c1⟩ := ((key1 μ hμ w hw).and ((key1 μ hμ w' hw').and hsm)).exists
    have e1 : ((l μ ^ r)⁻¹) ^ j * E μ w = l μ ^ i * (((l μ ^ r)⁻¹) ^ j * E μ w') := by rw [he]; ring
    have h1 := L.χ_iter (hLμ μ hμ) i (v := ((l μ ^ r)⁻¹) ^ j * E μ w') (by
      change l μ ^ i * _ ∈ _
      rw [← e1]; exact a2)
    change _ = y μ + χ μ μ (l μ ^ i * _) at h1
    rw [← e1, a3, b3] at h1
    have hb' := hΦm μ hμ w' hw' j b1
    have hb := hΦm μ hμ w hw j a1
    have h2 : q * i = q * i % n + n * a := (Nat.mod_add_div _ _).symm
    rw [h2, iterate_add_apply, iterate_mul, hN.iter hμn hb'] at h1
    have hb'' := Bl_iter_mem hμn hb' a
    rcases Nat.eq_zero_or_pos (q * i % n) with h3 | h3
    · rw [h3, iterate_zero, id] at h1
      have h4 := hN.inj hb'' hb h1
      rw [hP.iter hμn a c1] at h4
      have h5 := hP.inj c1 a1 h4
      refine ⟨a, ?_⟩
      have hw0 : w' ≠ 0 := fun e => by rw [e] at hw'; simp at hw'
      have hs0 : (((bet μ)⁻¹ ^ j : ℝ) : ℂ) ≠ 0 := by
        have : (0 : ℝ) < bet μ := one_pos.trans (bet_gt hμn)
        refine ofReal_ne_zero.2 ?_; positivity
      rw [div_eq_iff hw0]
      simp only [sc] at h5
      exact mul_left_cancel₀ hs0 (by linear_combination -h5)
    · exact absurd ⟨_, hb, h1.symm⟩ (hN.disj _ h3 (Nat.mod_lt _ hn) _ hb'')
  have hE0 : ∀ μ ∈ ball (0 : ℂ) 1, ∀ w : ℂ, 0 < w.im → E μ w ≠ 0 := fun μ hμ w hw h0 => by
    obtain ⟨j, a1, -, a3⟩ := (key1 μ hμ w hw).exists
    rw [h0, mul_zero, (hL μ hμ).χ0 μ (hLμ μ hμ), add_zero] at a3
    have := hyf μ hμ
    rw [(h μ hμ).isOpen_image.frontier_eq] at this
    exact this.2 (a3 ▸ ⟨_, hΦm μ hμ w hw j a1, rfl⟩)
  refine ⟨E, ⟨fun μ hμ w hw => ?_, fun μ hμ w hw => hE0 μ hμ w hw, fun μ hμ w hw => ?_, fun μ hμ w hw w' hw' j he => ?_, fun p hp => ?_⟩,
    fun μ hμ => ⟨ρ μ, ρ' μ, Φ μ μ, χ μ μ, (hL μ hμ).hΦ μ (hLμ μ hμ), (hL μ hμ).ρ'_pos, (hL μ hμ).χd μ (hLμ μ hμ), (hL μ hμ).χ0 μ (hLμ μ hμ),
      (hL μ hμ).χ1 μ (hLμ μ hμ), (hL μ hμ).χe μ (hLμ μ hμ), key1 μ hμ⟩⟩
  · obtain ⟨e, j₀, H⟩ := key μ hμ w hw
    have h1 : (fun w' => E μ w') =ᶠ[𝓝 w] fun w' => e (μ, w') := by
      have : Tendsto (fun w' : ℂ => (μ, w')) (𝓝 w) (𝓝 (μ, w)) := tendsto_const_nhds.prodMk_nhds tendsto_id
      exact (this.eventually H).mono fun w' hw' => hw'.2.2.2.1
    exact (H.self_of_nhds.2.2.1.congr_of_eventuallyEq h1).differentiableWithinAt
  · -- scaling
    have hμn : ‖μ‖ < 1 := by simpa using hμ
    have hβ : 0 < bet μ := one_pos.trans (bet_gt hμn)
    have hβw : 0 < ((bet μ : ℂ) * w).im := by rw [im_ofReal_mul]; exact mul_pos hβ hw
    have hΛ0 : l μ ^ r ≠ 0 := norm_pos_iff.1 (one_pos.trans (hl1 μ hμ))
    obtain ⟨j, ⟨a1, a2, a3⟩, b1⟩ := ((key1 μ hμ w hw).and
      ((tendsto_add_atTop_nat 1).eventually (key1 μ hμ _ hβw))).exists
    obtain ⟨b1, b2, b3⟩ := b1
    have e : sc μ (j + 1) ((bet μ : ℂ) * w) = sc μ j w := by rw [← sc_succ hμn j w]; simp only [sc]; ring
    rw [e, ← a3] at b3
    have h1 := (hL μ hμ).injχ (hLμ μ hμ) b2 a2 (add_left_cancel b3)
    change E μ ((bet μ : ℂ) * w) = l μ ^ r * E μ w
    rw [pow_succ, mul_assoc] at h1
    have h2 := mul_left_cancel₀ (pow_ne_zero j (inv_ne_zero hΛ0)) h1
    rw [← h2, mul_inv_cancel_left₀ hΛ0]
  · change ∃ i : ℤ, w / w' = (bet μ : ℂ) ^ i
    change _ = l μ ^ j at he
    have hl0 : l μ ≠ 0 := norm_pos_iff.1 (one_pos.trans (hrep μ hμ))
    obtain ⟨i, rfl | rfl⟩ := j.eq_nat_or_neg
    · rw [zpow_natCast, div_eq_iff (hE0 μ hμ w' hw')] at he
      obtain ⟨a, ha⟩ := hinj μ hμ w w' hw hw' i he
      exact ⟨a, by rw [ha, zpow_natCast]⟩
    · have he' : E μ w' = l μ ^ i * E μ w := by
        rw [zpow_neg, zpow_natCast, div_eq_iff (hE0 μ hμ w' hw')] at he
        rw [he, mul_inv_cancel_left₀ (pow_ne_zero _ hl0)]
      obtain ⟨a, ha⟩ := hinj μ hμ w' w hw' hw i he'
      exact ⟨-a, by rw [zpow_neg, zpow_natCast, ← ha, inv_div]⟩
  · obtain ⟨e, j₀, H⟩ := key p.1 hp.1 p.2 hp.2
    have h1 : (fun p : ℂ × ℂ => E p.1 p.2) =ᶠ[𝓝 p] e := H.mono fun p' hp' => hp'.2.2.2.1
    exact (H.self_of_nhds.2.1.congr_of_eventuallyEq h1).continuousWithinAt

end

end MLC.AMap
