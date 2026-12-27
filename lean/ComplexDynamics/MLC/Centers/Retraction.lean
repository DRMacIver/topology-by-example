/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Centers.Motion
public import MLC.Cusps
public import MLC.Delay

@[expose] public section

/-! # Centers, Retraction

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal

namespace MLC.Centers
open MLC.Cusp MLC.Delay

/-! ## From the hyperbolic length to the `W`-length -/

lemma ll_comp {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F] {g : ℝ → E}
    (hg : LocallyLipschitz g) {φ : E → F} (hφ : ∀ t, ContDiffAt ℝ 1 φ (g t)) : LocallyLipschitz fun t => φ (g t) := by
  intro t
  obtain ⟨K, s, hs, hK⟩ := (hφ t).exists_lipschitzOnWith
  obtain ⟨K', s', hs', hK'⟩ := hg t
  exact ⟨K * K', s' ∩ g ⁻¹' s, inter_mem hs' (hg.continuous.continuousAt.preimage_mem_nhds hs),
    hK.comp (hK'.mono inter_subset_left) fun x hx => hx.2⟩

/-- comparison of derivatives by comparison of increments -/
lemma norm_deriv_le_of {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
    {f : ℝ → E} {g : ℝ → F} {t M : ℝ} (hf : DifferentiableAt ℝ f t) (hg : DifferentiableAt ℝ g t)
    (h : ∀ᶠ s in 𝓝 t, ‖g s - g t‖ ≤ M * ‖f s - f t‖) : ‖deriv g t‖ ≤ M * ‖deriv f t‖ := by
  have h1 := (hasDerivAt_iff_tendsto_slope.1 hf.hasDerivAt).norm.const_mul M
  have h2 := (hasDerivAt_iff_tendsto_slope.1 hg.hasDerivAt).norm
  refine le_of_tendsto_of_tendsto h2 h1 ?_
  filter_upwards [h.filter_mono nhdsWithin_le_nhds] with s hs
  rw [slope_def_module, slope_def_module, norm_smul, norm_smul, mul_left_comm]
  gcongr

/-- the constant of Hempel's bound -/
noncomputable def A0 : ℝ := open Classical in if h : HempelBound then h.choose else 1

lemma A0_pos : 0 < A0 := by
  unfold A0; split_ifs with h
  · exact h.choose_spec.1
  · exact one_pos

lemma A0_spec (h : HempelBound) {z : ℂ} (h0 : z ≠ 0) (h1 : z ≠ 1) : 1 / (‖z‖ * (A0 + |Real.log ‖z‖|)) ≤ lam {0, 1}ᶜ z := by
  rw [A0, dite_eq_left h]; exact h.choose_spec.2 z h0 h1

variable {W : Set ℂ} {w w' z : ℂ}

/-- the density of `ℂ \\ W` is at least that of the plane without two points of `W`, with Hempel's bound -/
lemma lam_lower (hH : HempelBound) (hW : W.Finite) (hw : w ∈ W) (hw' : w' ∈ W) (hne : w' ≠ w) (hz : z ∉ W) :
    1 / ‖z - w‖ ≤ (A0 + |Real.log ‖(z - w) / (w' - w)‖|) * lam Wᶜ z := by
  have hd : w' - w ≠ 0 := sub_ne_zero.2 hne
  have hzw : z - w ≠ 0 := sub_ne_zero.2 fun h => hz (h ▸ hw)
  have hzw' : z ≠ w' := fun h => hz (h ▸ hw')
  have hm : MapsTo (fun z => (z - w) / (w' - w)) Wᶜ ({0, 1} : Set ℂ)ᶜ := by
    intro x hx h
    rcases h with h | h
    · rw [div_eq_zero_iff] at h
      rcases h with h | h
      · exact hx (by rw [sub_eq_zero.1 h]; exact hw)
      · exact hd h
    · rw [mem_singleton_iff, div_eq_one_iff_eq hd] at h
      exact hx (by rw [sub_left_inj.1 h]; exact hw')
  have h1 := lam_comp_le hW.isClosed.isOpen_compl (h := fun z => (z - w) / (w' - w)) (by fun_prop) hm (z := z) hz
  have h2 : deriv (fun z => (z - w) / (w' - w)) z = 1 / (w' - w) := by
    simp
  have h3 := A0_spec hH (z := (z - w) / (w' - w)) (div_ne_zero hzw hd) (fun h => hzw' (sub_left_inj.1 ((div_eq_one_iff_eq hd).1 h)))
  rw [h2] at h1
  have hA := A0_pos
  have hzp := norm_pos_iff.2 hzw
  have hdp := norm_pos_iff.2 hd
  set y := A0 + |Real.log ‖(z - w) / (w' - w)‖| with hy
  have hy0 : 0 < y := by have := abs_nonneg (Real.log ‖(z - w) / (w' - w)‖); linarith
  have h4 : 1 / (‖(z - w) / (w' - w)‖ * y) * ‖1 / (w' - w)‖ ≤ lam Wᶜ z :=
    (mul_le_mul_of_nonneg_right h3 (norm_nonneg _)).trans h1
  have h5 : 1 / (‖(z - w) / (w' - w)‖ * y) * ‖1 / (w' - w)‖ = 1 / ‖z - w‖ / y := by
    rw [norm_div, norm_div, norm_one]; field_simp
  rw [h5, div_le_iff₀ hy0] at h4
  linarith

/-- **(2.8) along a path**: `A₀ + |log |g||` for `g = (z - w)/(w' - w)` grows at most by the factor `e^ℓ` along a path of
hyperbolic length `ℓ` in `ℂ \\ W`. -/
lemma growth_log (hH : HempelBound) (hW : W.Finite) (hw : w ∈ W) (hw' : w' ∈ W) (hne : w' ≠ w) {γ : ℝ → ℂ}
    (hγ : LocallyLipschitz γ) (hav : ∀ t, γ t ∉ W) {ℓ : ℝ} (hℓ : 0 ≤ ℓ) (hl : len (lam Wᶜ) γ 0 1 ≤ ENNReal.ofReal ℓ) {t : ℝ}
    (ht : t ∈ Icc (0:ℝ) 1) :
    A0 + |Real.log ‖(γ t - w) / (w' - w)‖| ≤ Real.exp ℓ * (A0 + |Real.log ‖(γ 0 - w) / (w' - w)‖|) := by
  have hd : w' - w ≠ 0 := sub_ne_zero.2 hne
  have hγw : ∀ s, γ s - w ≠ 0 := fun s h => hav s (by rw [sub_eq_zero.1 h]; exact hw)
  have hA := A0_pos
  set v : ℝ → ℝ := fun s => Real.log ‖(γ s - w) / (w' - w)‖ with hv
  set y : ℝ → ℝ := fun s => A0 + |v s| with hy
  have hy0 : ∀ s, 0 < y s := fun s => by have := abs_nonneg (v s); simp only [hy]; linarith
  have hvl : LocallyLipschitz v := by
    refine ll_comp (φ := fun z => Real.log ‖(z - w) / (w' - w)‖) hγ fun s => ?_
    have h1 : ContDiffAt ℝ 1 (fun z : ℂ => (z - w) / (w' - w)) (γ s) := by fun_prop
    have h2 := div_ne_zero (hγw s) hd
    exact (h1.norm ℝ h2).log (norm_ne_zero_iff.2 h2)
  have hyl : LocallyLipschitz y := by
    have h1 : LocallyLipschitz fun s => |v s| := (lipschitzWith_one_norm (E := ℝ)).locallyLipschitz.comp hvl
    exact (LocallyLipschitz.const A0).add h1
  have hul : LocallyLipschitz fun s => Real.log (y s) :=
    ll_comp (φ := Real.log) hyl fun s => Real.contDiffAt_log.2 (hy0 s).ne'
  have hvd : ∀ᵐ s, DifferentiableAt ℝ v s := by
    filter_upwards [ae_diff (Complex.ofRealCLM.lipschitzWith.locallyLipschitz.comp hvl)] with s hs
    exact (Complex.reCLM.differentiableAt.comp s hs : DifferentiableAt ℝ (fun r => (((v r : ℝ) : ℂ)).re) s)
  have hyd : ∀ᵐ s, DifferentiableAt ℝ y s := by
    filter_upwards [ae_diff (Complex.ofRealCLM.lipschitzWith.locallyLipschitz.comp hyl)] with s hs
    exact (Complex.reCLM.differentiableAt.comp s hs : DifferentiableAt ℝ (fun r => (((y r : ℝ) : ℂ)).re) s)
  have h1 := ftc hul ht.1 (g := fun s => ENNReal.ofReal (lam Wᶜ (γ s)) * ‖deriv γ s‖ₑ) (by
    filter_upwards [ae_diff hγ, hvd, hyd] with s hs hvs hys _ _
    have h2 : |deriv y s| ≤ |deriv v s| := by
      have := norm_deriv_le_of (M := 1) hvs hys (Eventually.of_forall fun r => by
        simp only [hy, add_sub_add_left_eq_sub, one_mul, Real.norm_eq_abs]; exact abs_abs_sub_abs_le _ _)
      simpa using this
    have h3 : |deriv v s| ≤ ‖deriv γ s‖ / ‖γ s - w‖ := by
      have h4 : HasDerivAt (fun r => (γ r - w) / (w' - w)) (deriv γ s / (w' - w)) s := (hs.hasDerivAt.sub_const w).div_const _
      have h5 := div_ne_zero (hγw s) hd
      have h6 : v = fun r => Real.log (‖(γ r - w) / (w' - w)‖ ^ 2) / 2 := by
        funext r; rw [Real.log_pow]; push_cast; ring
      have h7 := (h4.norm_sq.log (by positivity)).div_const 2
      rw [← h6] at h7
      rw [h7.deriv]
      have h8 := abs_real_inner_le_norm ((γ s - w) / (w' - w)) (deriv γ s / (w' - w))
      rw [abs_div, abs_div, abs_mul, abs_two, abs_of_nonneg (by positivity : (0:ℝ) ≤ ‖(γ s - w) / (w' - w)‖ ^ 2)]
      have h9 := norm_pos_iff.2 (hγw s)
      have h10 := norm_pos_iff.2 hd
      calc _ ≤ 2 * (‖(γ s - w) / (w' - w)‖ * ‖deriv γ s / (w' - w)‖) / ‖(γ s - w) / (w' - w)‖ ^ 2 / 2 := by gcongr
        _ = ‖deriv γ s‖ / ‖γ s - w‖ := by rw [norm_div, norm_div]; field_simp
    rw [(hys.hasDerivAt.log (hy0 s).ne').deriv, ← ofReal_norm, ← ENNReal.ofReal_mul (lam_nonneg _ _)]
    refine ENNReal.ofReal_le_ofReal ?_
    rw [div_le_iff₀ (hy0 s)]
    have h4 := lam_lower hH hW hw hw' hne (hav s)
    calc deriv y s ≤ |deriv y s| := le_abs_self _
      _ ≤ 1 / ‖γ s - w‖ * ‖deriv γ s‖ := by rw [one_div_mul_eq_div]; exact h2.trans h3
      _ ≤ (y s * lam Wᶜ (γ s)) * ‖deriv γ s‖ := by gcongr
      _ = _ := by ring)
  have h2 : Real.log (y t) - Real.log (y 0) ≤ ℓ := by
    have h3 := h1.trans ((len_sub (lam Wᶜ) γ le_rfl ht.2).trans hl)
    exact (ENNReal.ofReal_le_ofReal_iff hℓ).1 h3
  change y t ≤ Real.exp ℓ * y 0
  rw [← Real.log_le_log_iff (hy0 t) (mul_pos (Real.exp_pos _) (hy0 0)), Real.log_mul (Real.exp_pos _).ne' (hy0 0).ne', Real.log_exp]
  linarith

/-- the starting point has a bounded position with respect to each point of `W` -/
def St (W : Set ℂ) (C : ℝ) (z : ℂ) : Prop := ∀ w ∈ W, ∃ w' ∈ W, w' ≠ w ∧ |Real.log ‖(z - w) / (w' - w)‖| ≤ C

/-- **First step of Section 10.5**: from the hyperbolic length `ℓ` in `ℂ \\ W` to the `W`-length, at most `C e^{2ℓ}`. -/
theorem W_length (hH : HempelBound) (hW : W.Finite) (hW0 : W.Nonempty) {C : ℝ} (hC : 0 ≤ C) {γ : ℝ → ℂ} (hγ : LocallyLipschitz γ)
    (hav : ∀ t, γ t ∉ W) (h0 : St W C (γ 0)) {ℓ : ℝ} (hℓ : 0 ≤ ℓ) (hl : len (lam Wᶜ) γ 0 1 ≤ ENNReal.ofReal ℓ) :
    len (ed W) γ 0 1 ≤ ENNReal.ofReal ((A0 + C) * Real.exp (2 * ℓ)) := by
  have hA := A0_pos
  have h1 : ∀ t ∈ Icc (0:ℝ) 1, ed W (γ t) ≤ (Real.exp ℓ * (A0 + C)) * lam Wᶜ (γ t) := fun t ht => by
    obtain ⟨w, hw, hwd⟩ := hW.isClosed.exists_infDist_eq_dist hW0 (γ t)
    obtain ⟨w', hw', hne, h2⟩ := h0 w hw
    rw [ed, hwd, dist_eq_norm, inv_eq_one_div]
    refine (lam_lower hH hW hw hw' hne (hav t)).trans (mul_le_mul_of_nonneg_right ?_ (lam_nonneg _ _))
    refine (growth_log hH hW hw hw' hne hγ hav hℓ hl ht).trans ?_
    gcongr
  refine (len_mono (by positivity) h1).trans ?_
  refine (mul_le_mul_right hl _).trans ?_
  rw [← ENNReal.ofReal_mul (by positivity)]
  refine ENNReal.ofReal_le_ofReal ?_
  have h2 : ℓ ≤ Real.exp ℓ := by linarith [Real.add_one_le_exp ℓ]
  calc Real.exp ℓ * (A0 + C) * ℓ ≤ Real.exp ℓ * (A0 + C) * Real.exp ℓ := by gcongr
    _ = (A0 + C) * Real.exp (2 * ℓ) := by rw [two_mul, Real.exp_add]; ring

/-- a point outside the image of a disk is not close to the image of its center -/
lemma koebe_out {B : ℂ → ℂ} (hd : DifferentiableOn ℂ B (ball 0 1)) (hi : InjOn B (ball 0 1)) {a : ℂ} {r : ℝ} (hr : 0 < r)
    (har : ball a r ⊆ ball 0 1) {x : ℂ} (hx : ∀ b ∈ ball a r, B b ≠ x) : r * ‖deriv B a‖ / 4 ≤ ‖x - B a‖ := by
  by_contra! h
  obtain ⟨b, hb, hb'⟩ := quarter' hr (hd.mono har) (hi.mono har) (mem_ball_iff_norm.2 h)
  exact hx b hb hb'

/-- the circle of internal modulus `1/2` in the critical basin; the bound `σ₀ ≤ 128 r₀` is Lemma 6.1(a), `Delay.lemma_6_1a` -/
lemma start_bound {B : ℂ → ℂ} (hd : DifferentiableOn ℂ B (ball 0 1)) (hi : InjOn B (ball 0 1)) {W : Set ℂ} (h0 : B 0 ∈ W)
    (hW : ∀ m ∈ ball (0 : ℂ) 1, B m ∈ W → m = 0) (hs : ∃ w ∈ W, w ≠ B 0 ∧ ‖w - B 0‖ ≤ 128 * ‖deriv B 0‖) {b : ℂ} (hb : ‖b‖ = 1 / 2) :
    St W 8 (B b) := by
  have h00 : (0 : ℂ) ∈ ball (0 : ℂ) 1 := mem_ball_self one_pos
  have hb1 : b ∈ ball (0 : ℂ) 1 := by rw [mem_ball_zero_iff, hb]; norm_num
  set r := ‖deriv B 0‖ with hr
  have hr0 : 0 < r := norm_pos_iff.2 (Koebe.deriv_ne_zero_of_injOn isOpen_ball hd hi h00)
  -- distances from `B b`
  have h1 : ‖B b - B 0‖ ≤ 2 * r := by
    refine (Koebe.growth hd hi (by rw [hb]; norm_num)).trans (le_of_eq ?_)
    rw [hb]; ring
  have h2 : r / 8 ≤ ‖B b - B 0‖ := by
    have := koebe_out hd hi (a := 0) (r := 1 / 2) (x := B b) (by norm_num) (ball_subset_ball (by norm_num)) fun m hm h => by
      rw [hi (ball_subset_ball (by norm_num) hm) hb1 h, mem_ball_zero_iff, hb] at hm; exact lt_irrefl _ hm
    linarith
  have hsub : ball b (1 / 2) ⊆ ball (0 : ℂ) 1 := by
    refine ball_subset_ball' ?_
    rw [dist_zero_right, hb]; norm_num
  have h0b : ∀ m ∈ ball b (1 / 2), m ≠ 0 := by
    rintro m hm rfl; rw [mem_ball, dist_zero_left, hb] at hm; exact lt_irrefl _ hm
  have h3 : ∀ w ∈ W, w ≠ B 0 → r / 54 ≤ ‖B b - w‖ := fun w hw _ => by
    have h4 := koebe_out hd hi (a := b) (r := 1 / 2) (x := w) (by norm_num) hsub fun m hm h =>
      h0b m hm (hW m (hsub hm) (h ▸ hw))
    have h5 := (Koebe.distortion hd hi (z := b) (by rw [hb]; norm_num)).2
    rw [hb] at h5
    rw [norm_sub_rev]
    norm_num at h5
    linarith
  have h4 : ∀ w ∈ W, w ≠ B 0 → r / 4 ≤ ‖w - B 0‖ := fun w hw hne => by
    have := koebe_out hd hi (a := 0) (r := 1) (x := w) one_pos subset_rfl fun m hm h => by
      rw [← h] at hw; exact hne (by rw [← h, hW m hm hw])
    linarith
  -- logarithms
  have hlog : ∀ x : ℝ, 1 / 1024 ≤ x → x ≤ 1024 → |Real.log x| ≤ 8 := fun x hx1 hx2 => by
    have h5 : Real.log 1024 ≤ 8 := by
      rw [show (1024 : ℝ) = 2 ^ 10 by norm_num, Real.log_pow]; push_cast; linarith [Real.log_two_lt_d9]
    have hx0 : 0 < x := by linarith
    rw [abs_le]
    constructor
    · have h6 := Real.log_le_log (by norm_num) hx1
      rw [one_div, Real.log_inv] at h6; linarith
    · exact (Real.log_le_log hx0 hx2).trans h5
  intro w hw
  rcases eq_or_ne w (B 0) with rfl | hne
  · obtain ⟨w', hw', hne', h5⟩ := hs
    refine ⟨w', hw', hne', hlog _ ?_ ?_⟩
    · have h6 := h4 w' hw' hne'
      rw [norm_div, div_le_div_iff₀ (by norm_num) (by linarith)]; linarith
    · have h6 := h4 w' hw' hne'
      rw [norm_div, div_le_iff₀ (by linarith)]; linarith
  · have h6 := h4 w hw hne
    refine ⟨B 0, h0, hne.symm, hlog _ ?_ ?_⟩
    · rw [norm_div, norm_sub_rev (B 0) w, div_le_div_iff₀ (by norm_num) (by linarith)]
      have h7 := h3 w hw hne
      have h8 := norm_sub_le (B b - B 0) (B b - w)
      rw [show B b - B 0 - (B b - w) = w - B 0 by ring] at h8
      linarith
    · rw [norm_div, norm_sub_rev (B 0) w, div_le_iff₀ (by linarith)]
      have h8 := norm_sub_le (B b - B 0) (w - B 0)
      rw [show B b - B 0 - (w - B 0) = B b - w by ring] at h8
      linarith

end MLC.Centers
end

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Cusp MLC.Delay

variable {x y z : ℂ} {U V : Set ℂ} {ρ : ℂ → ℝ}

/-! ## Retractions -/

/-- the image of a path in `U` under a map that is continuous on `U` -/
def mapOn (γ : Path x y) {g : ℂ → ℂ} (hg : ContinuousOn g U) (h : ∀ t, γ t ∈ U) : Path (g x) (g y) :=
  ⟨⟨fun t => g (γ t), hg.comp_continuous γ.continuous h⟩, by simp, by simp⟩

lemma mapOn_extend (γ : Path x y) {g : ℂ → ℂ} (hg : ContinuousOn g U) (h : ∀ t, γ t ∈ U) (s : ℝ) :
    (mapOn γ hg h).extend s = g (γ.extend s) := rfl

lemma extend_mem {γ : Path x y} (h : ∀ t, γ t ∈ U) (s : ℝ) : γ.extend s ∈ U := h _

/-- `Short`, with a representative all of whose points lie in `A` -/
def ShortA (U A : Set ℂ) (ρ : ℂ → ℝ) {x y : ℂ} (γ : Path x y) (ℓ : ℝ) : Prop :=
  ∃ γ' : Path x y, LocallyLipschitz γ'.extend ∧ HomIn U γ γ' ∧ (∀ t, γ' t ∈ A) ∧ len ρ γ'.extend 0 1 ≤ ENNReal.ofReal ℓ

/-- a map that is Lipschitz near each point, with a constant that compares the length elements -/
lemma retract {W E A A' : Set ℂ} {R : ℂ → ℂ} {ρ ρ' : ℂ → ℝ} {K : ℝ} (hK : 0 ≤ K) (hρ' : ∀ z, 0 ≤ ρ' z)
    (hR : ∀ z ∉ W, ∃ M : ℝ≥0, (∃ s ∈ 𝓝 z, LipschitzOnWith M R s) ∧ M * ρ' (R z) ≤ K * ρ z)
    (hE : MapsTo R Wᶜ Eᶜ) (hA : ∀ z ∈ A, z ∉ W → R z ∈ A') (hc : ContinuousOn R Wᶜ) {γ : Path x y} (hγ : ∀ t, γ t ∈ Wᶜ) {ℓ : ℝ}
    (h : ShortA Wᶜ A ρ γ ℓ) : ShortA Eᶜ A' ρ' (mapOn γ hc hγ) (K * ℓ) := by
  obtain ⟨γ', h1, h2, h3, h4⟩ := h
  have h5 : ∀ t, γ' t ∈ Wᶜ := fun t => h2.right t
  refine ⟨mapOn γ' hc h5, ?_, h2.image hc hE (fun t => rfl) (fun t => rfl), fun t => hA _ (h3 t) (h5 t), ?_⟩
  · intro t
    obtain ⟨M, ⟨s, hs, hM⟩, -⟩ := hR _ (extend_mem h5 t)
    obtain ⟨K', s', hs', hK'⟩ := h1 t
    exact ⟨M * K', s' ∩ γ'.extend ⁻¹' s, inter_mem hs' (h1.continuous.continuousAt.preimage_mem_nhds hs),
      hM.comp (hK'.mono inter_subset_left) fun x hx => hx.2⟩
  · rw [ENNReal.ofReal_mul hK]
    refine le_trans ?_ (mul_le_mul_right h4 _)
    unfold len
    rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    refine setLIntegral_mono_ae' measurableSet_Icc ?_
    filter_upwards [ae_diff h1] with t ht _
    obtain ⟨M, ⟨s, hs, hM⟩, h6⟩ := hR _ (extend_mem h5 t)
    have h7 : ‖deriv (mapOn γ' hc h5).extend t‖ ≤ M * ‖deriv γ'.extend t‖ := by
      by_cases hd : DifferentiableAt ℝ (mapOn γ' hc h5).extend t
      · refine norm_deriv_le_of ht hd ?_
        filter_upwards [h1.continuous.continuousAt.preimage_mem_nhds hs] with r hr
        have := hM.dist_le_mul _ hr _ (mem_of_mem_nhds hs)
        rwa [dist_eq_norm, dist_eq_norm] at this
      · rw [deriv_zero_of_not_differentiableAt hd, norm_zero]; positivity
    rw [mapOn_extend, ← ofReal_norm, ← ofReal_norm, ← ENNReal.ofReal_mul (hρ' _)]
    rcases le_or_gt 0 (ρ (γ'.extend t)) with h8 | h8
    · rw [← ENNReal.ofReal_mul h8, ← ENNReal.ofReal_mul hK]
      refine ENNReal.ofReal_le_ofReal ?_
      calc _ ≤ ρ' (R (γ'.extend t)) * (M * ‖deriv γ'.extend t‖) := mul_le_mul_of_nonneg_left h7 (hρ' _)
        _ = (M * ρ' (R (γ'.extend t))) * ‖deriv γ'.extend t‖ := by ring
        _ ≤ (K * ρ (γ'.extend t)) * ‖deriv γ'.extend t‖ := by gcongr
        _ = _ := by ring
    · have h9 : ρ' (R (γ'.extend t)) * ‖deriv (mapOn γ' hc h5).extend t‖ ≤ 0 := by
        calc _ ≤ ρ' (R (γ'.extend t)) * (M * ‖deriv γ'.extend t‖) := mul_le_mul_of_nonneg_left h7 (hρ' _)
          _ = (M * ρ' (R (γ'.extend t))) * ‖deriv γ'.extend t‖ := by ring
          _ ≤ (K * ρ (γ'.extend t)) * ‖deriv γ'.extend t‖ := by gcongr
          _ ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonneg_of_nonpos hK h8.le) (norm_nonneg _)
      rw [ENNReal.ofReal_of_nonpos h9]; exact zero_le

/-- a map given in a chart -/
lemma chart_lip {Ψ : ℂ → ℂ} {Ω : Set ℂ} (hΩ : IsOpen Ω) (hd : DifferentiableOn ℂ Ψ Ω) (hi : InjOn Ψ Ω) {cl : ℂ → ℂ} {b : ℂ} (hb : b ∈ Ω)
    (hcb : cl b ∈ Ω) {N : ℝ≥0} (hcl : ∃ s ∈ 𝓝 b, LipschitzOnWith N cl s) {R : ℂ → ℂ} (hR : ∀ᶠ b' in 𝓝 b, R (Ψ b') = Ψ (cl b')) :
    ∃ s ∈ 𝓝 (Ψ b), LipschitzOnWith (2 * ‖deriv Ψ (cl b)‖₊ * (N * (2 * ‖deriv Ψ b‖₊⁻¹))) R s := by
  have h1 := Koebe.deriv_ne_zero_of_injOn hΩ hd hi hb
  have h2 := Koebe.deriv_ne_zero_of_injOn hΩ hd hi hcb
  have hs := (hd.analyticAt (hΩ.mem_nhds hb)).hasStrictDerivAt
  have hs' := (hd.analyticAt (hΩ.mem_nhds hcb)).hasStrictDerivAt
  set g := hs.localInverse Ψ _ b h1
  have hg0 : g (Ψ b) = b := (hs.hasStrictFDerivAt_equiv h1).localInverse_apply_image
  have hg : HasStrictDerivAt g (deriv Ψ b)⁻¹ (Ψ b) := hs.to_localInverse h1
  have hgr : ∀ᶠ z in 𝓝 (Ψ b), Ψ (g z) = z := (hs.hasStrictFDerivAt_equiv h1).eventually_right_inverse
  have hgt : Tendsto g (𝓝 (Ψ b)) (𝓝 b) := by have := hg.hasDerivAt.continuousAt.tendsto; rwa [hg0] at this
  have hp : 0 < ‖deriv Ψ b‖₊ := nnNorm_pos.2 h1
  have hp' : 0 < ‖deriv Ψ (cl b)‖₊ := nnNorm_pos.2 h2
  obtain ⟨s1, hs1, hL1⟩ := hg.hasStrictFDerivAt.exists_lipschitzOnWith_of_nnNorm_lt (2 * ‖deriv Ψ b‖₊⁻¹) (by
    have : ‖ContinuousLinearMap.toSpanSingleton ℂ (deriv Ψ b)⁻¹‖₊ = ‖deriv Ψ b‖₊⁻¹ := by
      rw [ContinuousLinearMap.nnNorm_toSpanSingleton, nnNorm_inv]
    rw [this]
    have h3 : 0 < ‖deriv Ψ b‖₊⁻¹ := inv_pos.2 hp
    rw [two_mul]; exact lt_add_of_pos_left _ h3)
  obtain ⟨s2, hs2, hL2⟩ := hs'.hasStrictFDerivAt.exists_lipschitzOnWith_of_nnNorm_lt (2 * ‖deriv Ψ (cl b)‖₊) (by
    rw [ContinuousLinearMap.nnNorm_toSpanSingleton, two_mul]; exact lt_add_of_pos_left _ hp')
  obtain ⟨s3, hs3, hL3⟩ := hcl
  have hclc : ContinuousAt cl b := (hL3.continuousOn).continuousAt hs3
  refine ⟨s1 ∩ g ⁻¹' (s3 ∩ cl ⁻¹' s2) ∩ {z | Ψ (g z) = z} ∩ g ⁻¹' {b' | R (Ψ b') = Ψ (cl b')},
    inter_mem (inter_mem (inter_mem hs1 (hgt (inter_mem hs3 (hclc.preimage_mem_nhds hs2)))) hgr) (hgt hR), ?_⟩
  have h3 : LipschitzOnWith (2 * ‖deriv Ψ (cl b)‖₊ * (N * (2 * ‖deriv Ψ b‖₊⁻¹))) (Ψ ∘ (cl ∘ g))
      (s1 ∩ g ⁻¹' (s3 ∩ cl ⁻¹' s2) ∩ {z | Ψ (g z) = z} ∩ g ⁻¹' {b' | R (Ψ b') = Ψ (cl b')}) :=
    hL2.comp (hL3.comp (hL1.mono fun z hz => hz.1.1.1) fun z hz => hz.1.1.2.1) fun z hz => hz.1.1.2.2
  have h5 : ∀ z ∈ s1 ∩ g ⁻¹' (s3 ∩ cl ⁻¹' s2) ∩ {z | Ψ (g z) = z} ∩ g ⁻¹' {b' | R (Ψ b') = Ψ (cl b')}, R z = (Ψ ∘ (cl ∘ g)) z :=
    fun z hz => by
      have h4 : R (Ψ (g z)) = Ψ (cl (g z)) := hz.2
      rw [show Ψ (g z) = z from hz.1.2] at h4
      exact h4
  intro z hz z' hz'
  rw [h5 z hz, h5 z' hz']
  exact h3 hz hz'

/-- the point of modulus `ρ` on the radius of `b` -/
noncomputable def rad' (ρ : ℝ) (b : ℂ) : ℂ := ((ρ / ‖b‖ : ℝ) : ℂ) * b

lemma norm_rad' {ρ : ℝ} (hρ : 0 ≤ ρ) {b : ℂ} (hb : b ≠ 0) : ‖rad' ρ b‖ = ρ := by
  have := norm_pos_iff.2 hb
  rw [rad', norm_mul, norm_real, Real.norm_of_nonneg (by positivity)]; field_simp

lemma rad'_sub {ρ : ℝ} (hρ : 0 ≤ ρ) {b b' : ℂ} (hb : b ≠ 0) (hb' : b' ≠ 0) : ‖rad' ρ b - rad' ρ b'‖ ≤ 2 * ρ / ‖b‖ * ‖b - b'‖ := by
  have h1 := norm_pos_iff.2 hb
  have h2 := norm_pos_iff.2 hb'
  have h3 : rad' ρ b - rad' ρ b' = ((ρ / ‖b‖ : ℝ) : ℂ) * (b - b') + ((ρ * (‖b'‖ - ‖b‖) / (‖b‖ * ‖b'‖) : ℝ) : ℂ) * b' := by
    have h1' : (‖b‖ : ℂ) ≠ 0 := by exact_mod_cast h1.ne'
    have h2' : (‖b'‖ : ℂ) ≠ 0 := by exact_mod_cast h2.ne'
    rw [rad', rad']; push_cast; field_simp; ring
  rw [h3]
  refine (norm_add_le _ _).trans ?_
  rw [norm_mul, norm_mul, norm_real, norm_real, Real.norm_of_nonneg (by positivity), Real.norm_eq_abs, abs_div, abs_mul,
    abs_of_nonneg hρ, abs_of_pos (mul_pos h1 h2)]
  have h4 := abs_norm_sub_norm_le b' b
  rw [norm_sub_rev] at h4
  have h5 : ρ * |‖b'‖ - ‖b‖| / (‖b‖ * ‖b'‖) * ‖b'‖ = ρ / ‖b‖ * |‖b'‖ - ‖b‖| := by field_simp
  rw [h5]
  have h6 : ρ / ‖b‖ * |‖b'‖ - ‖b‖| ≤ ρ / ‖b‖ * ‖b - b'‖ := by gcongr
  calc _ ≤ ρ / ‖b‖ * ‖b - b'‖ + ρ / ‖b‖ * ‖b - b'‖ := by linarith
    _ = _ := by ring

open Classical in
/-- radial retraction to the outside of the disk of radius `ρ` -/
noncomputable def cout (ρ : ℝ) (b : ℂ) : ℂ := if ‖b‖ < ρ then rad' ρ b else b

lemma cout_lip {ρ : ℝ} (h0 : 0 ≤ ρ) (h1 : ρ ≤ 1) {b : ℂ} (hb : b ≠ 0) (hb1 : ‖b‖ ≤ 1) :
    ∃ s ∈ 𝓝 b, LipschitzOnWith (4 / ‖b‖₊) (cout ρ) s := by
  have hp := norm_pos_iff.2 hb
  have key : ∀ b1 b2 : ℂ, ‖b‖ / 2 < ‖b1‖ → ‖b‖ / 2 < ‖b2‖ → ‖b1‖ ≤ ‖b2‖ → ‖cout ρ b1 - cout ρ b2‖ ≤ 4 / ‖b‖ * ‖b1 - b2‖ := by
    intro b1 b2 h2 h3 h4
    have h5 : b1 ≠ 0 := norm_pos_iff.1 (by linarith)
    have h6 : b2 ≠ 0 := norm_pos_iff.1 (by linarith)
    have h7 : (4:ℝ) ≤ 4 / ‖b‖ := by rw [le_div_iff₀ hp]; linarith
    have hn := norm_nonneg (b1 - b2)
    unfold cout
    split_ifs with h8 h9 h9
    · refine (rad'_sub h0 h5 h6).trans ?_
      have : 2 * ρ / ‖b1‖ ≤ 4 / ‖b‖ := by
        rw [div_le_div_iff₀ (norm_pos_iff.2 h5) hp]; nlinarith
      gcongr
    · have h10 : ‖rad' ρ b1 - b1‖ = ρ - ‖b1‖ := by
        have h11 : rad' ρ b1 - b1 = (((ρ - ‖b1‖) / ‖b1‖ : ℝ) : ℂ) * b1 := by
          have : (‖b1‖ : ℂ) ≠ 0 := by exact_mod_cast (norm_pos_iff.2 h5).ne'
          rw [rad']; push_cast; field_simp
        have := norm_pos_iff.2 h5
        rw [h11, norm_mul, norm_real, Real.norm_of_nonneg (div_nonneg (by linarith) (norm_nonneg _)),
          div_mul_cancel₀ _ this.ne']
      have h12 := norm_add_le (rad' ρ b1 - b1) (b1 - b2)
      rw [sub_add_sub_cancel, h10] at h12
      have h13 := norm_sub_norm_le b2 b1
      rw [norm_sub_rev] at h13
      nlinarith
    · linarith
    · nlinarith
  refine ⟨{b' | ‖b‖ / 2 < ‖b'‖}, (isOpen_lt continuous_const continuous_norm).mem_nhds (by simp only [mem_ofPred_eq]; linarith),
    LipschitzOnWith.of_dist_le_mul fun b1 h2 b2 h3 => ?_⟩
  rw [dist_eq_norm, dist_eq_norm]; push_cast
  rcases le_total ‖b1‖ ‖b2‖ with h | h
  · exact key b1 b2 h2 h3 h
  · rw [norm_sub_rev, norm_sub_rev b1]; exact key b2 b1 h3 h2 h

end MLC.Centers
end
