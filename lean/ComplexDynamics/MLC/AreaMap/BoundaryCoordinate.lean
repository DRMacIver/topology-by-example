/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.AreaMap.Repelling
public import MLC.AreaMap.Linearization

@[expose] public section

/-! # AreaMap, Boundary Coordinate

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex Function
open scoped Real ComplexConjugate

namespace MLC.AMap
open MLC.Vertex

/-! ## 7. The boundary coordinate of the Blaschke product -/

lemma bet_gt {μ : ℂ} (hμ : ‖μ‖ < 1) : 1 < bet μ := beta_gt hμ

lemma continuousAt_bet {μ : ℂ} (hμ : ‖μ‖ < 1) : ContinuousAt bet μ := by
  have h1 : ContinuousAt (fun μ : ℂ => ‖1 - μ‖ ^ 2) μ := by fun_prop
  have h2 : ContinuousAt (fun μ : ℂ => 1 - ‖μ‖ ^ 2) μ := by fun_prop
  exact continuousAt_const.add (h1.div h2 (one_sub_pos hμ).ne')

/-- `Φ` is the inverse of a linearizing coordinate of `B` at its fixed point `1` that takes the inside of the circle to the upper
half-plane: `Φ(β u) = B(Φ(u))`, normalized by `Φ'(0) = i`. -/
structure PhiG (μ : ℂ) (ρ : ℝ) (Φ : ℂ → ℂ) : Prop where
  pos : 0 < ρ
  diff : DifferentiableOn ℂ Φ (ball 0 ρ)
  inj : InjOn Φ (ball 0 ρ)
  zero : Φ 0 = 1
  der : HasDerivAt Φ I 0
  maps : ∀ u ∈ ball (0 : ℂ) ρ, 0 < u.im → Φ u ∈ ball (0 : ℂ) 1
  eqn : ∀ u ∈ ball (0 : ℂ) ρ, bet μ * u ∈ ball (0 : ℂ) ρ → Bl μ (Φ u) = Φ (bet μ * u)

lemma tendsto_quot {χ : ℂ → ℂ} {d : ℂ} (h : HasDerivAt χ d 0) (h0 : χ 0 = 0) {ι : Type*} {l : Filter ι} {t : ι → ℂ} (ht : Tendsto t l (𝓝 0))
    (htn : ∀ᶠ i in l, t i ≠ 0) (w : ℂ) : Tendsto (fun i => χ (t i * w) / t i) l (𝓝 (d * w)) := by
  have h1 : HasDerivAt (fun x => χ (x * w)) (d * w) 0 := by
    have h2 : HasDerivAt (fun x : ℂ => x * w) w 0 := by simpa using (hasDerivAt_id' (0 : ℂ)).mul_const w
    exact h.comp_of_eq 0 h2 (by simp)
  have h2 := (hasDerivAt_iff_tendsto_slope.1 h1).comp (tendsto_nhdsWithin_iff.2 ⟨ht, htn⟩)
  refine h2.congr fun i => ?_
  simp [slope_def_field, h0]

/-- `B` in the coordinate `u`, `b = 1 + i u` -/
noncomputable def BG (μ u : ℂ) : ℂ := (Bl μ (1 + I * u) - 1) / I

lemma BG_eq (μ u : ℂ) : Bl μ (1 + I * u) = 1 + I * BG μ u := by
  simp only [BG]; rw [mul_div_cancel₀ _ I_ne_zero]; ring

lemma BG_reg {μ₀ : ℂ} (hμ₀ : ‖μ₀‖ < 1) : ∀ᶠ p : ℂ × ℂ in 𝓝 (μ₀, 0), ContinuousAt (fun p : ℂ × ℂ => BG p.1 p.2) p ∧
    DifferentiableAt ℂ (BG p.1) p.2 := by
  have hden : Continuous fun p : ℂ × ℂ => (1 - conj p.1) + conj p.1 * (1 - p.1) * (1 + I * p.2) := by fun_prop
  have hnum : Continuous fun p : ℂ × ℂ => (1 + I * p.2) * ((1 - p.1) * (1 + I * p.2) + p.1 * (1 - conj p.1)) := by fun_prop
  have hden0 : (1 - conj μ₀) + conj μ₀ * (1 - μ₀) * (1 + I * 0) ≠ 0 := by
    have := Bl_den_ne hμ₀ (b := 1) (by simp)
    simpa using this
  filter_upwards [hden.continuousAt.eventually_ne hden0] with p hp
  have hd1 : DifferentiableAt ℂ (fun u : ℂ => (1 + I * u) * ((1 - p.1) * (1 + I * u) + p.1 * (1 - conj p.1))) p.2 := by fun_prop
  have hd2 : DifferentiableAt ℂ (fun u : ℂ => (1 - conj p.1) + conj p.1 * (1 - p.1) * (1 + I * u)) p.2 := by fun_prop
  exact ⟨((hnum.continuousAt.div hden.continuousAt hp).sub continuousAt_const).div_const _,
    ((hd1.fun_div hd2 hp).sub_const _).div_const _⟩

lemma BG_deriv {μ : ℂ} (hμ : ‖μ‖ < 1) : BG μ 0 = 0 ∧ HasDerivAt (BG μ) (bet μ) 0 := by
  refine ⟨by simp [BG, Bl_one hμ], ?_⟩
  have h3 : HasDerivAt (fun u : ℂ => 1 + I * u) I 0 := by
    simpa using ((hasDerivAt_id' (0 : ℂ)).const_mul I).const_add 1
  have h4 := (((hasDerivAt_Bl_one hμ).comp_of_eq 0 h3 (by simp)).sub_const 1).div_const I
  exact h4.congr_deriv (mul_div_cancel_right₀ _ I_ne_zero)

/-- the upper half-disk goes into the disk -/
lemma maps_aux {μ : ℂ} (hμ' : ‖μ‖ < 1) {χ : ℂ → ℂ} {ρ : ℝ} (a3 : χ 0 = 0) (a4 : HasDerivAt χ 1 0)
    (heq : ∀ u ∈ ball (0 : ℂ) ρ, bet μ * u ∈ ball (0 : ℂ) ρ → Bl μ (1 + I * χ u) = 1 + I * χ (bet μ * u)) {u : ℂ}
    (hu : u ∈ ball (0 : ℂ) ρ) (hui : 0 < u.im) : 1 + I * χ u ∈ ball (0 : ℂ) 1 := by
  have hβ := bet_gt hμ'
  have hβ0 : (0 : ℝ) < bet μ := by linarith
  have hle : ∀ j : ℕ, (((bet μ)⁻¹ ^ j : ℝ) : ℂ) * u ∈ ball (0 : ℂ) ρ := fun j => by
    rw [mem_ball_zero_iff] at hu ⊢
    rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg (by positivity)]
    exact (mul_le_of_le_one_left (norm_nonneg _) (pow_le_one₀ (by positivity) (inv_le_one_of_one_le₀ hβ.le))).trans_lt hu
  have ht : Tendsto (fun j : ℕ => (bet μ)⁻¹ ^ j) atTop (𝓝[>] 0) :=
    tendsto_nhdsWithin_iff.2 ⟨tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity) (inv_lt_one_of_one_lt₀ hβ),
      Eventually.of_forall fun j => by change 0 < (bet μ)⁻¹ ^ j; positivity⟩
  have htc : Tendsto (fun j : ℕ => (((bet μ)⁻¹ ^ j : ℝ) : ℂ)) atTop (𝓝 0) := by
    have := (continuous_ofReal.tendsto (0 : ℝ)).comp (ht.mono_right nhdsWithin_le_nhds); rwa [ofReal_zero] at this
  have h3 := tendsto_quot a4 a3 htc (Eventually.of_forall fun j => by
    refine ofReal_ne_zero.2 ?_; positivity) u
  rw [one_mul] at h3
  obtain ⟨r, hr, hr'⟩ := CB.pt_ev hui
  obtain ⟨j, hj, hj'⟩ := ((ht.eventually hr').and (h3.eventually (ball_mem_nhds _ hr))).exists
  have h4 := hj _ hj'
  have h5 : CB.pt ((bet μ)⁻¹ ^ j) (χ ((((bet μ)⁻¹ ^ j : ℝ) : ℂ) * u) / (((bet μ)⁻¹ ^ j : ℝ) : ℂ)) =
      1 + I * χ ((((bet μ)⁻¹ ^ j : ℝ) : ℂ) * u) := by
    have : (((bet μ)⁻¹ ^ j : ℝ) : ℂ) ≠ 0 := by refine ofReal_ne_zero.2 ?_; positivity
    rw [CB.pt, mul_assoc, mul_div_cancel₀ _ this]
  rw [h5] at h4
  have h6 : ∀ i ≤ j, 1 + I * χ ((((bet μ)⁻¹ ^ (j - i) : ℝ) : ℂ) * u) ∈ ball (0 : ℂ) 1 := by
    intro i
    induction i with
    | zero => intro _; simpa using h4
    | succ i ih =>
      intro hi
      have h7 := Bl_mem hμ' (ih (by omega))
      have h8 : (bet μ : ℂ) * ((((bet μ)⁻¹ ^ (j - i) : ℝ) : ℂ) * u) = (((bet μ)⁻¹ ^ (j - (i + 1)) : ℝ) : ℂ) * u := by
        rw [← mul_assoc, ← ofReal_mul, show j - i = (j - (i + 1)) + 1 by omega, pow_succ']
        congr 2; field_simp
      rw [heq _ (hle _) (by rw [h8]; exact hle _), h8] at h7
      exact h7
  have := h6 j le_rfl
  simpa using this

lemma PhiG_of {μ : ℂ} (hμ' : ‖μ‖ < 1) {χ : ℂ → ℂ} {ρ : ℝ} (hρ : 0 < ρ) (a2 : DifferentiableOn ℂ χ (ball 0 ρ)) (a3 : χ 0 = 0)
    (a4 : HasDerivAt χ 1 0) (a5 : ∀ x ∈ ball (0 : ℂ) ρ, ∀ y ∈ ball (0 : ℂ) ρ, ‖χ x - χ y - (x - y)‖ ≤ 1 / 4 * ‖x - y‖)
    (a7 : ∀ w ∈ ball (0 : ℂ) ρ, bet μ * w ∈ ball (0 : ℂ) ρ → BG μ (χ w) = χ (bet μ * w)) : PhiG μ ρ (fun u => 1 + I * χ u) := by
  have heq : ∀ u ∈ ball (0 : ℂ) ρ, bet μ * u ∈ ball (0 : ℂ) ρ → Bl μ (1 + I * χ u) = 1 + I * χ (bet μ * u) := fun u hu hu' => by
    rw [BG_eq, a7 u hu hu']
  constructor
  · exact hρ
  · exact (a2.const_mul I).const_add 1
  · intro x hx y hy e
    have e' : χ x = χ y := mul_left_cancel₀ I_ne_zero (add_left_cancel e)
    have := inj_of_close a5 hx hy
    rw [e', sub_self, norm_zero, mul_zero] at this
    exact sub_eq_zero.1 (norm_le_zero_iff.1 this)
  · simp [a3]
  · have := (a4.const_mul I).const_add 1
    rwa [mul_one] at this
  · exact fun u hu hui => maps_aux hμ' a3 a4 heq hu hui
  · exact heq

lemma exists_PhiG {μ₀ : ℂ} (hμ₀ : μ₀ ∈ ball (0 : ℂ) 1) {V : Set ℂ} (hV : V ∈ 𝓝 μ₀) : ∃ (s ρ : ℝ) (Φ : ℂ → ℂ → ℂ), 0 < s ∧
    ball μ₀ s ⊆ V ∩ ball 0 1 ∧ 0 < ρ ∧ ContinuousOn (fun p : ℂ × ℂ => Φ p.1 p.2) (ball μ₀ s ×ˢ ball 0 ρ) ∧
      ∀ μ ∈ ball μ₀ s, PhiG μ ρ (Φ μ) := by
  have hμn : ‖μ₀‖ < 1 := by simpa using hμ₀
  have hD : ∀ᶠ t in 𝓝 μ₀, BG t 0 = 0 ∧ HasDerivAt (BG t) ((fun μ => (bet μ : ℂ)) t) 0 ∧ ContinuousAt (fun μ => (bet μ : ℂ)) t := by
    filter_upwards [isOpen_ball.mem_nhds hμ₀] with μ hμ
    have hμ' : ‖μ‖ < 1 := by simpa using hμ
    exact ⟨(BG_deriv hμ').1, (BG_deriv hμ').2, continuous_ofReal.continuousAt.comp (continuousAt_bet hμ')⟩
  have hD1 : 1 < ‖(fun μ => (bet μ : ℂ)) μ₀‖ := by
    have h1 := bet_gt hμn
    have h2 : ‖(bet μ₀ : ℂ)‖ = bet μ₀ := by rw [Complex.norm_real, Real.norm_of_nonneg (by linarith)]
    simp only [h2]; exact h1
  obtain ⟨s, ρ, χ, hs, hsV, hρ, h1, h2⟩ := koenigs_param' (BG_reg hμn) hD hD1 (inter_mem hV (isOpen_ball.mem_nhds hμ₀))
  have hc : ContinuousOn (fun p : ℂ × ℂ => 1 + I * χ p.1 p.2) (ball μ₀ s ×ˢ ball 0 ρ) :=
    continuousOn_const.add (continuousOn_const.mul h1)
  refine ⟨s, ρ, fun μ u => 1 + I * χ μ u, hs, hsV, hρ, hc, fun μ hμ => ?_⟩
  obtain ⟨-, a2, a3, a4, a5, a7⟩ := h2 μ hμ
  have hμ' : ‖μ‖ < 1 := by simpa using (hsV hμ).2
  exact PhiG_of hμ' hρ a2 a3 a4 a5 a7

/-- The coordinate is unique. -/
lemma PhiG.unique {μ : ℂ} (hμ : ‖μ‖ < 1) {ρ ρ' : ℝ} {Φ Φ' : ℂ → ℂ} (h : PhiG μ ρ Φ) (h' : PhiG μ ρ' Φ') : ∀ᶠ u in 𝓝 (0 : ℂ), Φ u = Φ' u := by
  have hβ := bet_gt hμ
  have hβ0 : (0 : ℝ) < bet μ := by linarith
  obtain ⟨g, g1, g2, g3, g4, g5⟩ := Lin.exists_local_inverse (h'.diff.analyticAt (ball_mem_nhds _ h'.pos)) h'.zero h'.der I_ne_zero
  have hΦ : Tendsto Φ (𝓝 0) (𝓝 1) := by have := h.der.continuousAt.tendsto; rwa [h.zero] at this
  set χ : ℂ → ℂ := fun u => g (Φ u)
  have hχd : HasDerivAt χ 1 0 := by
    have := g3.comp_of_eq 0 h.der h.zero.symm
    exact this.congr_deriv (inv_mul_cancel₀ I_ne_zero)
  have hχ0 : χ 0 = 0 := by simp only [χ]; rw [h.zero, g2]
  have hχt : Tendsto χ (𝓝 0) (𝓝 0) := by have := hχd.continuousAt.tendsto; rwa [hχ0] at this
  have hbt : ∀ {q : ℂ → ℂ}, Tendsto q (𝓝 0) (𝓝 0) → Tendsto (fun u => (bet μ : ℂ) * q u) (𝓝 0) (𝓝 0) := fun {q} hq => by
    simpa using hq.const_mul (bet μ : ℂ)
  have h1 : ∀ᶠ u in 𝓝 (0 : ℂ), χ (bet μ * u) = bet μ * χ u ∧ Φ' (χ u) = Φ u := by
    filter_upwards [ball_mem_nhds _ h.pos, (hbt tendsto_id).eventually (ball_mem_nhds _ h.pos), hΦ.eventually g5,
      hχt.eventually (ball_mem_nhds _ h'.pos), (hbt hχt).eventually (ball_mem_nhds _ h'.pos), (hbt hχt).eventually g4]
      with u a1 a2 a3 a4 a5 a6
    refine ⟨?_, a3⟩
    have b1 : Φ (bet μ * u) = Φ' (bet μ * χ u) := by rw [← h.eqn u a1 a2, ← a3, h'.eqn _ a4 a5]
    change g (Φ (bet μ * u)) = _
    rw [b1, a6]
  obtain ⟨r, hr, H⟩ := Metric.eventually_nhds_iff_ball.1 h1
  filter_upwards [ball_mem_nhds _ hr] with u hu
  have hle : ∀ j : ℕ, (((bet μ)⁻¹ ^ j : ℝ) : ℂ) * u ∈ ball (0 : ℂ) r := fun j => by
    rw [mem_ball_zero_iff] at hu ⊢
    rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg (by positivity)]
    exact (mul_le_of_le_one_left (norm_nonneg _) (pow_le_one₀ (by positivity) (inv_le_one_of_one_le₀ hβ.le))).trans_lt hu
  have hq : ∀ j : ℕ, χ ((((bet μ)⁻¹ ^ j : ℝ) : ℂ) * u) / (((bet μ)⁻¹ ^ j : ℝ) : ℂ) = χ u := by
    intro j
    induction j with
    | zero => simp
    | succ j ih =>
      rw [← ih]
      have h8 : (bet μ : ℂ) * ((((bet μ)⁻¹ ^ (j + 1) : ℝ) : ℂ) * u) = (((bet μ)⁻¹ ^ j : ℝ) : ℂ) * u := by
        rw [← mul_assoc, ← ofReal_mul, pow_succ']
        congr 2; field_simp
      have h9 := (H _ (hle (j + 1))).1
      rw [h8] at h9
      rw [h9, pow_succ', ofReal_mul]
      have : (((bet μ)⁻¹ ^ j : ℝ) : ℂ) ≠ 0 := by refine ofReal_ne_zero.2 ?_; positivity
      have h10 : ((bet μ : ℝ) : ℂ) ≠ 0 := ofReal_ne_zero.2 hβ0.ne'
      push_cast at this ⊢
      field_simp
  have ht : Tendsto (fun j : ℕ => (((bet μ)⁻¹ ^ j : ℝ) : ℂ)) atTop (𝓝 0) := by
    have := (continuous_ofReal.tendsto (0 : ℝ)).comp (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (bet μ)⁻¹) (by positivity)
      (inv_lt_one_of_one_lt₀ hβ))
    rwa [ofReal_zero] at this
  have h3 := tendsto_quot hχd hχ0 ht (Eventually.of_forall fun j => by
      refine ofReal_ne_zero.2 ?_; positivity) u
  rw [one_mul] at h3
  have h4 : χ u = u := tendsto_nhds_unique (tendsto_const_nhds.congr fun j => (hq j).symm) h3
  have h5 := (H u hu).2
  rw [h4] at h5
  exact h5.symm

/-- `b_0⁻¹` has the sectorial limit `y` at `1`: "the arm of `D_0` lands at `y`". -/
def Land (φ : ℂ → ℂ) (y : ℂ) : Prop := ∀ w₀ : ℂ, 0 < w₀.im → Tendsto (fun p : ℝ × ℂ => φ (CB.pt p.1 p.2)) (𝓝[>] 0 ×ˢ 𝓝 w₀) (𝓝 y)

lemma tendsto_ofReal_zero : Tendsto (fun t : ℝ => (t : ℂ)) (𝓝[>] 0) (𝓝 0) := by
  have := (continuous_ofReal.tendsto (0 : ℝ)).mono_left (nhdsWithin_le_nhds (s := Ioi 0)); rwa [ofReal_zero] at this

lemma PhiG.land {μ : ℂ} {ρ : ℝ} {Φ φ : ℂ → ℂ} {y : ℂ} (h : PhiG μ ρ Φ) (hy : Land φ y) {w : ℂ} (hw : 0 < w.im) :
    Tendsto (fun t : ℝ => φ (Φ (t * w))) (𝓝[>] 0) (𝓝 y) := by
  have h1 : HasDerivAt (fun u => (Φ u - 1) / I) 1 0 := by
    have := (h.der.sub_const 1).div_const I; rwa [div_self I_ne_zero] at this
  have hne : ∀ᶠ t : ℝ in 𝓝[>] 0, (t : ℂ) ≠ 0 := by
    filter_upwards [self_mem_nhdsWithin] with t ht using ofReal_ne_zero.2 (ne_of_gt ht)
  have h2 := tendsto_quot h1 (by simp [h.zero]) tendsto_ofReal_zero hne w
  rw [one_mul] at h2
  refine ((hy w hw).comp (tendsto_id.prodMk h2)).congr' ?_
  filter_upwards [hne] with t ht
  simp only [comp_apply, id, CB.pt]
  congr 1; field_simp; ring

/-- **The trap.** Let the arm of the basin at `μ₀` land at the repelling point `y₀`. Then for all parameters near `μ₀` and all `w` near `w₀`,
the curves `t ↦ φ_μ(Φ_μ(t w))`, `0 < t ≤ ε₀`, stay near `y₀`. -/
theorem trap {ψ : ℂ → ℂ} {φ : ℂ → ℂ → ℂ} {n : ℕ} (hn : 0 < n) (hψ : ContinuousOn ψ (ball 0 1))
    (h : ∀ μ ∈ ball (0 : ℂ) 1, NB (ψ μ) n μ (φ μ)) {μ₀ y₀ : ℂ} (hμ₀ : μ₀ ∈ ball (0 : ℂ) 1) (hf : (f (ψ μ₀))^[n] y₀ = y₀)
    (hland : Land (φ μ₀) y₀) (hrep : 1 < ‖m n (ψ μ₀) y₀‖) {s ρ : ℝ} {Φ : ℂ → ℂ → ℂ} (hs : 0 < s) (hsb : ball μ₀ s ⊆ ball 0 1)
    (hΦc : ContinuousOn (fun p : ℂ × ℂ => Φ p.1 p.2) (ball μ₀ s ×ˢ ball 0 ρ)) (hΦ : ∀ μ ∈ ball μ₀ s, PhiG μ ρ (Φ μ))
    {w₀ : ℂ} (hw₀ : 0 < w₀.im) {r : ℝ} (hr : 0 < r) :
    ∃ ε₀ > 0, ∀ᶠ p : ℂ × ℂ in 𝓝 (μ₀, w₀), p.1 ∈ ball μ₀ s ∧ 0 < p.2.im ∧ ∀ t ∈ Ioc (0 : ℝ) ε₀, (t : ℂ) * p.2 ∈ ball (0 : ℂ) ρ ∧
      ‖φ p.1 (Φ p.1 (t * p.2)) - y₀‖ < r := by
  have hμs : μ₀ ∈ ball μ₀ s := mem_ball_self hs
  have hμn : ‖μ₀‖ < 1 := by simpa using hμ₀
  have hρ := (hΦ μ₀ hμs).pos
  have hψc : ContinuousAt ψ μ₀ := hψ.continuousAt (isOpen_ball.mem_nhds hμ₀)
  -- expansion
  obtain ⟨q, hq1, hq2⟩ := exists_between hrep
  have hF : HasDerivAt (f (ψ μ₀))^[n] (m n (ψ μ₀) y₀) y₀ := (hasDerivAt_iter n _ y₀).differentiableAt.hasDerivAt
  have hexp : ∀ᶠ z in 𝓝 y₀, q * ‖z - y₀‖ ≤ ‖(f (ψ μ₀))^[n] z - y₀‖ := by
    filter_upwards [hF.isLittleO.def (sub_pos.2 hq2)] with z hz
    rw [hf, smul_eq_mul] at hz
    have h1 := norm_sub_norm_le ((z - y₀) * m n (ψ μ₀) y₀) ((z - y₀) * m n (ψ μ₀) y₀ - ((f (ψ μ₀))^[n] z - y₀))
    rw [sub_sub_cancel, norm_sub_rev _ ((f (ψ μ₀))^[n] z - y₀), norm_mul] at h1
    linarith
  obtain ⟨r₂, hr₂, H⟩ := Metric.eventually_nhds_iff_ball.1 hexp
  set r₁ := min r (r₂ / 2)
  have hr₁ : 0 < r₁ := by positivity
  have hr₁2 : r₁ < r₂ := by have := min_le_right r (r₂ / 2); simp only [r₁]; linarith
  have hnear : ∀ᶠ μ in 𝓝 μ₀, ∀ z ∈ closedBall y₀ r₁, ‖(f (ψ μ))^[n] z - (f (ψ μ₀))^[n] z‖ < (q - 1) * r₁ := by
    refine (isCompact_closedBall y₀ r₁).eventually_forall_of_forall_eventually fun z _ => ?_
    have c1 : ContinuousAt (fun p : ℂ × ℂ => (f (ψ p.1))^[n] p.2) (μ₀, z) :=
      tendsto_iter' (hψc.tendsto.comp (continuous_fst.tendsto (μ₀, z))) (continuous_snd.tendsto (μ₀, z)) n
    have c2 : ContinuousAt (fun p : ℂ × ℂ => (f (ψ μ₀))^[n] p.2) (μ₀, z) :=
      tendsto_iter' tendsto_const_nhds (continuous_snd.tendsto (μ₀, z)) n
    have c3 : ContinuousAt (fun p : ℂ × ℂ => ‖(f (ψ p.1))^[n] p.2 - (f (ψ μ₀))^[n] p.2‖) (μ₀, z) := (c1.sub c2).norm
    refine c3.eventually (gt_mem_nhds ?_)
    simp only [sub_self, norm_zero]
    exact mul_pos (by linarith) hr₁
  -- the scale
  have hL := (hΦ μ₀ hμs).land hland hw₀
  have hL2 : ∀ᶠ t : ℝ in 𝓝[>] 0, ‖φ μ₀ (Φ μ₀ (t * w₀)) - y₀‖ < r₁ := by
    have := (hL.sub_const y₀).norm
    rw [sub_self, norm_zero] at this
    exact this.eventually_lt_const hr₁
  have hL3 : ∀ᶠ t : ℝ in 𝓝[>] 0, t * (‖w₀‖ + 1) < ρ := by
    have : Tendsto (fun t : ℝ => t * (‖w₀‖ + 1)) (𝓝[>] 0) (𝓝 0) := by
      have := ((tendsto_id (α := ℝ) (x := 𝓝 0)).mul_const (‖w₀‖ + 1)).mono_left (nhdsWithin_le_nhds (s := Ioi 0))
      simpa using this
    exact this.eventually_lt_const hρ
  obtain ⟨ε₀, hε₀, Hε⟩ : ∃ ε₀ > 0, ∀ t ∈ Ioc (0 : ℝ) ε₀, ‖φ μ₀ (Φ μ₀ (t * w₀)) - y₀‖ < r₁ ∧ t * (‖w₀‖ + 1) < ρ := by
    obtain ⟨e, he, he'⟩ := (mem_nhdsGT_iff_exists_Ioc_subset).1 (hL2.and hL3)
    exact ⟨e, he, fun t ht => he' ht⟩
  set b := bet μ₀ + 1
  have hb : 1 < b := by have := bet_gt hμn; simp only [b]; linarith
  have hb0 : 0 < b := by linarith
  have hT : ∀ᶠ p : ℂ × ℂ in 𝓝 (μ₀, w₀), ∀ t ∈ Icc (ε₀ / b) ε₀, ‖φ p.1 (Φ p.1 (t * p.2)) - y₀‖ < r₁ := by
    refine isCompact_Icc.eventually_forall_of_forall_eventually fun t ht => ?_
    have ht0 : 0 < t := lt_of_lt_of_le (by positivity) ht.1
    obtain ⟨h1, h2⟩ := Hε t ⟨ht0, ht.2⟩
    have hmem : (t : ℂ) * w₀ ∈ ball (0 : ℂ) ρ := by
      rw [mem_ball_zero_iff, norm_mul, Complex.norm_real, Real.norm_of_nonneg ht0.le]; nlinarith
    have hmem' : Φ μ₀ (t * w₀) ∈ ball (0 : ℂ) 1 := (hΦ μ₀ hμs).maps _ hmem (by rw [im_ofReal_mul]; positivity)
    have c1 : ContinuousAt (fun q : (ℂ × ℂ) × ℝ => Φ q.1.1 (q.2 * q.1.2)) ((μ₀, w₀), t) :=
      ContinuousAt.comp (g := fun p : ℂ × ℂ => Φ p.1 p.2) (f := fun q : (ℂ × ℂ) × ℝ => (q.1.1, (q.2 : ℂ) * q.1.2))
        (hΦc.continuousAt ((isOpen_ball.prod isOpen_ball).mem_nhds ⟨hμs, hmem⟩)) (by fun_prop)
    have c2 : ContinuousAt (fun q : (ℂ × ℂ) × ℝ => φ q.1.1 (Φ q.1.1 (q.2 * q.1.2))) ((μ₀, w₀), t) :=
      ContinuousAt.comp (g := fun p : ℂ × ℂ => φ p.1 p.2) (f := fun q : (ℂ × ℂ) × ℝ => (q.1.1, Φ q.1.1 (q.2 * q.1.2)))
        (NB.continuousAt hn hψ h hμ₀ hmem') (ContinuousAt.prodMk (by fun_prop) c1)
    exact (c2.sub continuousAt_const).norm.eventually (gt_mem_nhds h1)
  refine ⟨ε₀, hε₀, ?_⟩
  have e1 : ∀ᶠ p : ℂ × ℂ in 𝓝 (μ₀, w₀), p.1 ∈ ball μ₀ s ∧ (∀ z ∈ closedBall y₀ r₁, ‖(f (ψ p.1))^[n] z - (f (ψ μ₀))^[n] z‖ < (q - 1) * r₁) ∧
      bet p.1 < b := (continuous_fst.tendsto (μ₀, w₀)).eventually ((isOpen_ball.eventually_mem hμs).and
        (hnear.and ((continuousAt_bet hμn).eventually (gt_mem_nhds (lt_add_one _)))))
  have e2 : ∀ᶠ p : ℂ × ℂ in 𝓝 (μ₀, w₀), 0 < p.2.im ∧ ‖p.2‖ < ‖w₀‖ + 1 := (continuous_snd.tendsto (μ₀, w₀)).eventually
    ((continuous_im.continuousAt.eventually (lt_mem_nhds hw₀)).and (continuous_norm.continuousAt.eventually (gt_mem_nhds (lt_add_one _))))
  filter_upwards [hT, e1, e2] with p hp1 ⟨hp2, hp3, hp4⟩ ⟨hp5, hp6⟩
  have hmem : ∀ t ∈ Ioc (0 : ℝ) ε₀, (t : ℂ) * p.2 ∈ ball (0 : ℂ) ρ := fun t ht => by
    rw [mem_ball_zero_iff, norm_mul, Complex.norm_real, Real.norm_of_nonneg ht.1.le]
    exact (mul_le_mul_of_nonneg_left hp6.le ht.1.le).trans_lt (Hε t ht).2
  refine ⟨hp2, hp5, fun t ht => ⟨hmem t ht, lt_of_lt_of_le ?_ (min_le_left r (r₂ / 2))⟩⟩
  have hpn : ‖p.1‖ < 1 := by simpa using hsb hp2
  have hP := hΦ p.1 hp2
  have hN := h p.1 (hsb hp2)
  have hβ := bet_gt hpn
  set γ : ℝ → ℂ := fun t => φ p.1 (Φ p.1 (t * p.2)) - y₀
  have hin : ∀ t ∈ Ioc (0 : ℝ) ε₀, Φ p.1 (t * p.2) ∈ ball (0 : ℂ) 1 := fun t ht =>
    hP.maps _ (hmem t ht) (by rw [im_ofReal_mul]; exact mul_pos ht.1 hp5)
  have hγc : ∀ t ∈ Ioc (0 : ℝ) ε₀, ContinuousAt γ t := fun t ht => by
    have c1 : ContinuousAt (fun t : ℝ => Φ p.1 (t * p.2)) t :=
      ContinuousAt.comp (g := Φ p.1) (f := fun t : ℝ => (t : ℂ) * p.2) (hP.diff.differentiableAt (isOpen_ball.mem_nhds (hmem t ht))).continuousAt (by fun_prop)
    exact (ContinuousAt.comp (g := φ p.1) (f := fun t : ℝ => Φ p.1 (t * p.2)) (hN.da (hin t ht)).continuousAt c1).sub continuousAt_const
  by_contra! hcon
  -- the largest bad parameter
  have htb : t < ε₀ / b := by
    by_contra! h1
    exact absurd (hp1 t ⟨h1, ht.2⟩) (not_lt.2 hcon)
  set A := Icc t ε₀ ∩ {x | r₁ ≤ ‖γ x‖}
  have hsubI : Icc t ε₀ ⊆ Ioc 0 ε₀ := fun x hx => ⟨ht.1.trans_le hx.1, hx.2⟩
  have hAc : IsCompact A := by
    refine isCompact_Icc.of_isClosed_subset ?_ inter_subset_left
    exact ContinuousOn.preimage_isClosed_of_isClosed (f := fun x => ‖γ x‖)
      (fun x hx => (hγc x (hsubI hx)).norm.continuousWithinAt) isClosed_Icc isClosed_Ici
  obtain ⟨x, hxA, hxm⟩ := hAc.exists_isGreatest ⟨t, ⟨le_rfl, ht.2⟩, hcon⟩
  have hx0 := (hsubI hxA.1).1
  have hxb : x < ε₀ / b := by
    by_contra! h1
    exact absurd (hp1 x ⟨h1, hxA.1.2⟩) (not_lt.2 hxA.2)
  have hxε : bet p.1 * x ≤ ε₀ := by
    rw [lt_div_iff₀ hb0] at hxb
    nlinarith
  have hxlt : x < bet p.1 * x := by nlinarith
  have hbig : ∀ x', x < x' → x' ≤ ε₀ → ‖γ x'‖ < r₁ := fun x' h1 h2 => by
    by_contra! h3
    exact absurd (hxm ⟨⟨hxA.1.1.trans h1.le, h2⟩, h3⟩) (not_le.2 h1)
  have hxle : ‖γ x‖ ≤ r₁ := by
    have h1 : Tendsto (fun x => ‖γ x‖) (𝓝[>] x) (𝓝 ‖γ x‖) := (hγc x (hsubI hxA.1)).norm.tendsto.mono_left nhdsWithin_le_nhds
    refine le_of_tendsto h1 ?_
    filter_upwards [Ioo_mem_nhdsGT hxlt] with x' hx'
    exact (hbig x' hx'.1 (hx'.2.le.trans hxε)).le
  have hstep : (f (ψ p.1))^[n] (φ p.1 (Φ p.1 (x * p.2))) = φ p.1 (Φ p.1 ((bet p.1 * x : ℝ) * p.2)) := by
    have e : (bet p.1 : ℂ) * (x * p.2) = ((bet p.1 * x : ℝ) : ℂ) * p.2 := by push_cast; ring
    rw [hN.eqn _ (hin x (hsubI hxA.1)), hP.eqn _ (hmem x (hsubI hxA.1)) (by rw [e]; exact hmem _ ⟨hx0.trans hxlt, hxε⟩), e]
  set z := φ p.1 (Φ p.1 (x * p.2))
  have hz : z ∈ closedBall y₀ r₁ := by rw [mem_closedBall_iff_norm]; exact hxle
  have h1 := hbig _ hxlt hxε
  have h1' : ‖(f (ψ p.1))^[n] z - y₀‖ < r₁ := by rw [hstep]; exact h1
  have h2 := hp3 z hz
  have h3 := H z (closedBall_subset_ball hr₁2 hz)
  have h4 : ‖(f (ψ μ₀))^[n] z - y₀‖ ≤ ‖(f (ψ p.1))^[n] z - y₀‖ + ‖(f (ψ p.1))^[n] z - (f (ψ μ₀))^[n] z‖ := by
    have : (f (ψ μ₀))^[n] z - y₀ = ((f (ψ p.1))^[n] z - y₀) - ((f (ψ p.1))^[n] z - (f (ψ μ₀))^[n] z) := by ring
    rw [this]; exact norm_sub_le _ _
  have h5 : r₁ ≤ ‖z - y₀‖ := hxA.2
  nlinarith

/-- **The landing point moves holomorphically** (Lemma 5.1(c), second part, for the point `b_0 = 1`): near `μ₀` it is the branch of fixed points
given by the implicit function theorem. -/
theorem land_analytic {ψ : ℂ → ℂ} {φ : ℂ → ℂ → ℂ} {n : ℕ} (hn : 0 < n) (hψ : DifferentiableOn ℂ ψ (ball 0 1))
    (h : ∀ μ ∈ ball (0 : ℂ) 1, NB (ψ μ) n μ (φ μ)) {y : ℂ → ℂ} (hf : ∀ μ ∈ ball (0 : ℂ) 1, (f (ψ μ))^[n] (y μ) = y μ)
    (hland : ∀ μ ∈ ball (0 : ℂ) 1, Land (φ μ) (y μ)) (hrep : ∀ μ ∈ ball (0 : ℂ) 1, 1 < ‖m n (ψ μ) (y μ)‖) :
    DifferentiableOn ℂ y (ball 0 1) := by
  intro μ₀ hμ₀
  have hne : m n (ψ μ₀) (y μ₀) ≠ 1 := fun e => by have := hrep μ₀ hμ₀; rw [e, norm_one] at this; exact lt_irrefl _ this
  obtain ⟨η, h1, h2, -, h4⟩ := simple_root (hψ.analyticAt (isOpen_ball.mem_nhds hμ₀)) (hf μ₀ hμ₀) hne
  obtain ⟨r, hr, H⟩ := Metric.eventually_nhds_iff_ball.1 h4
  obtain ⟨s, ρ, Φ, hs, hsb, hρ, hΦc, hΦ⟩ := exists_PhiG hμ₀ univ_mem
  rw [univ_inter] at hsb
  obtain ⟨ε₀, hε₀, h5⟩ := trap hn hψ.continuousOn h hμ₀ (hf μ₀ hμ₀) (hland μ₀ hμ₀) (hrep μ₀ hμ₀) hs hsb hΦc hΦ
    (w₀ := I) (by simp) (half_pos hr)
  have h6 : ∀ᶠ μ in 𝓝 μ₀, μ ∈ ball μ₀ s ∧ ∀ t ∈ Ioc (0 : ℝ) ε₀, ‖φ μ (Φ μ (t * I)) - y μ₀‖ < r / 2 := by
    have : Tendsto (fun μ : ℂ => (μ, I)) (𝓝 μ₀) (𝓝 (μ₀, I)) := tendsto_id.prodMk_nhds tendsto_const_nhds
    exact (this.eventually h5).mono fun μ hμ => ⟨hμ.1, fun t ht => (hμ.2.2 t ht).2⟩
  have h7 : y =ᶠ[𝓝 μ₀] η := by
    filter_upwards [h6, ball_mem_nhds _ hr] with μ ⟨a1, a2⟩ a3
    have a4 := (hΦ μ a1).land (hland μ (hsb a1)) (w := I) (by simp)
    have a5 : ‖y μ - y μ₀‖ ≤ r / 2 := by
      refine le_of_tendsto (a4.sub_const (y μ₀)).norm ?_
      filter_upwards [Ioc_mem_nhdsGT hε₀] with t ht using (a2 t ht).le
    refine (H (μ, y μ) ?_ (hf μ (hsb a1))).symm
    rw [← ball_prod_same]
    exact ⟨a3, by rw [mem_ball_iff_norm]; linarith⟩
  exact (h1.differentiableAt.congr_of_eventuallyEq h7).differentiableWithinAt

end MLC.AMap
