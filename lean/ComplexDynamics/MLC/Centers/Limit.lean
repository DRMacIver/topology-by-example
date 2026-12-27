/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Green
public import MLC.Centers.Follow
public import MLC.Centers.Inverse

@[expose] public section

/-! # Centers, Limit

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

/-! ## The parabolic model at the root and the limit `Φ_s → Φ₀` (Lemma 10.2(b)) -/

/-- **The first half of [Jas26b, Lemma 10.2(b)]**, at the root `c` of a satellite component of period `n`: the parabolic basin `D_0` that contains the
critical point has period `n` (`phases`), it is a Jordan domain (`hp`: the Riemann map extends to a homeomorphism of the closed half-plane; `∞` is the
parabolic point), and `Φ₀ : ℍ → D_0` conjugates `g(v) = v - 1/v` to `f^n`.

`hp` is ACCEPTED (Fatou components of parabolic quadratic polynomials are Jordan domains; Carathéodory). `phases` and `conj` are the classical parabolic
Blaschke model, `(3 b² + 1)/(3 + b²)` in the disk [Douady-Hubbard]; the paper gives its own proof, from [Mil90, Section 7], so they are labelled NEW.
PROVED where used (`RootMap.root_model`); the labels give the origin. -/
structure RootModel (c : ℂ) (n : ℕ) (Φ₀ : ℂ → ℂ) : Prop where
  hp : HP Φ₀ (basin c 0)
  base : Φ₀ Complex.I = 0
  conj : ∀ v : ℂ, 0 < v.im → (f c)^[n] (Φ₀ v) = Φ₀ (v - 1 / v)
  phases : ∀ j : ℕ, 0 < j → j < n → (f c)^[j] 0 ∉ basin c 0

lemma cinv_ball {χ : ℂ} (h : χ ∈ ball (0 : ℂ) 1) : 1 - χ ≠ 0 := fun h2 => by
  rw [mem_ball_zero_iff, ← sub_eq_zero.1 h2, norm_one] at h; exact lt_irrefl _ h

lemma cay_cinv {χ : ℂ} (h : χ ∈ ball (0 : ℂ) 1) : cay (cinv χ) = χ := by
  have h1 := cinv_ball h
  have e1 : cinv χ - Complex.I = 2 * Complex.I * χ / (1 - χ) := by rw [cinv]; field_simp; ring
  have e2 : cinv χ + Complex.I = 2 * Complex.I / (1 - χ) := by rw [cinv]; field_simp; ring
  rw [cay, e1, e2, div_div_div_cancel_right₀ h1, mul_div_cancel_left₀ _ (mul_ne_zero two_ne_zero I_ne_zero)]

lemma cinv_diff : DifferentiableOn ℂ cinv (ball 0 1) := by
  unfold cinv
  have h1 : Differentiable ℂ fun χ : ℂ => Complex.I * (1 + χ) := by fun_prop
  have h2 : Differentiable ℂ fun χ : ℂ => 1 - χ := by fun_prop
  exact h1.differentiableOn.div h2.differentiableOn fun χ h => cinv_ball h

lemma cinv_maps : MapsTo cinv (ball 0 1) {v | 0 < v.im} := fun _ h => cinv_im (mem_ball_zero_iff.1 h)

lemma isOpen_H : IsOpen {v : ℂ | 0 < v.im} := isOpen_lt continuous_const continuous_im
lemma preconn_H : IsPreconnected {v : ℂ | 0 < v.im} := (convex_halfSpace_im_gt 0).isPreconnected

lemma HP.unif {Φ : ℂ → ℂ} {D : Set ℂ} (h : HP Φ D) (h0 : Φ Complex.I = 0) : Unif (Φ ∘ cinv) D 0 := by
  refine ⟨h.diff.comp cinv_diff cinv_maps, fun x hx y hy e => ?_, ?_, ?_⟩
  · have := h.inj (show 0 ≤ (cinv x).im from le_of_lt (cinv_maps hx)) (show 0 ≤ (cinv y).im from le_of_lt (cinv_maps hy)) e
    rw [← cay_cinv hx, this, cay_cinv hy]
  · rw [← h.img, image_comp]; congr 1
    refine Subset.antisymm (image_subset_iff.2 cinv_maps) fun v hv => ⟨cay v, mem_ball_zero_iff.2 (norm_cay_lt hv), cinv_cay (le_of_lt hv)⟩
  · simp only [Function.comp, cinv]; simpa using h0

/-- a holomorphic map of the half-plane into `D` with the values of `Φ₀` at `i` and `2i` is `Φ₀` -/
lemma eq_of_two {Φ g : ℂ → ℂ} {D : Set ℂ} (h : HP Φ D) (h0 : Φ Complex.I = 0) (hg : DifferentiableOn ℂ g {v | 0 < v.im}) (hm : MapsTo g {v | 0 < v.im} D)
    (h1 : g Complex.I = 0) (h2 : g (2 * Complex.I) = Φ (2 * Complex.I)) : EqOn g Φ {v | 0 < v.im} := by
  obtain ⟨G, hG, hGm, hGl, hGr⟩ := (h.unif h0).exists_inv
  set T := G ∘ g ∘ cinv with hT
  have hTd : DifferentiableOn ℂ T (ball 0 1) := hG.comp (hg.comp cinv_diff cinv_maps) (hm.comp cinv_maps)
  have hTm : MapsTo T (ball 0 1) (ball 0 1) := hGm.comp (hm.comp cinv_maps)
  have e0 : cinv 0 = Complex.I := by simp [cinv]
  have h3 : (1 / 3 : ℂ) ∈ ball (0 : ℂ) 1 := by rw [mem_ball_zero_iff]; norm_num
  have T0 : T 0 = 0 := by
    simp only [T, Function.comp, e0, h1]
    have := hGl 0 (mem_ball_self one_pos); simp only [Function.comp, e0, h0] at this; exact this
  have T3 : T (1 / 3) = 1 / 3 := by
    simp only [T, Function.comp]; rw [cinv_third, h2, ← cinv_third]; exact hGl _ h3
  have h4 := affine_of_mapsTo_ball_of_norm_dslope_eq_div (f := T) (c := 0) (R₁ := 1) (R₂ := 1) hTd
    (by rw [T0]; exact fun x hx => ball_subset_closedBall (hTm hx)) h3 (by
      rw [dslope_of_ne _ (by norm_num), slope_def_field, T0, T3]; norm_num)
  have h5 : dslope T 0 (1 / 3) = 1 := by rw [dslope_of_ne _ (by norm_num), slope_def_field, T0, T3]; norm_num
  intro v hv
  have hc : cay v ∈ ball (0 : ℂ) 1 := mem_ball_zero_iff.2 (norm_cay_lt hv)
  have h6 := h4 hc
  simp only [T0, h5, sub_zero, zero_add, smul_eq_mul, mul_one] at h6
  have h7 := congrArg (Φ ∘ cinv) h6
  have h8 := hGr (g v) (hm hv)
  simp only [T, Function.comp, cinv_cay (le_of_lt hv)] at h7 h8
  rw [← h8, h7]

lemma Gr_basin {c z : ℂ} {i : ℕ} (h : z ∈ basin c i) : Gr c z = 0 := interior_subset (connectedComponentIn_subset _ _ h)

/-- limits of points of `K_{c_s}` are in `K_c` -/
lemma Gr_lim {ι : Type*} {l : Filter ι} [l.NeBot] {c : ι → ℂ} {z : ι → ℂ} {c₀ z₀ : ℂ} (hc : Tendsto c l (𝓝 c₀)) (hz : Tendsto z l (𝓝 z₀))
    (h : ∀ᶠ i in l, Gr (c i) (z i) = 0) : Gr c₀ z₀ = 0 := by
  refine AMap.Gr_of_mem ?_
  have key : ∀ j : ℕ, ‖(f c₀)^[j] z₀‖ ≤ 1 + ‖c₀‖ := fun j => by
    have h1 : Tendsto (fun i => (f (c i))^[j] (z i)) l (𝓝 ((f c₀)^[j] z₀)) := (continuous_iter j).continuousAt.tendsto.comp (hc.prodMk_nhds hz)
    refine le_of_tendsto_of_tendsto h1.norm (hc.norm.const_add 1) ?_
    filter_upwards [h] with i hi
    exact norm_le_of_Gr' (by rw [Gr_iter, hi, mul_zero])
  exact (isBounded_iff_forall_norm_le.2 ⟨1 + ‖c₀‖, by rintro _ ⟨j, rfl⟩; exact key j⟩ : Bornology.IsBounded (range fun j : ℕ => (f c₀)^[j] z₀))

/-- locally uniform convergence can be checked on ultrafilters -/
lemma tlu_of_ultra {F : ℝ → ℂ → ℂ} {g : ℂ → ℂ} {l : Filter ℝ} {U : Set ℂ} (hU : IsOpen U)
    (h : ∀ 𝒰 : Ultrafilter ℝ, (𝒰 : Filter ℝ) ≤ l → TendstoLocallyUniformlyOn F g 𝒰 U) : TendstoLocallyUniformlyOn F g l U := by
  rw [tendstoLocallyUniformlyOn_iff_forall_isCompact hU]
  intro K hK hKc
  rw [Metric.tendstoUniformlyOn_iff]
  intro ε hε
  by_contra hcon
  have h1 : ∃ᶠ s in l, s ∈ {s | ¬ ∀ x ∈ K, dist (g x) (F s x) < ε} := not_eventually.1 hcon
  have h2 : NeBot (l ⊓ 𝓟 {s | ¬ ∀ x ∈ K, dist (g x) (F s x) < ε}) := frequently_mem_iff_neBot.1 h1
  set 𝒰 := Ultrafilter.of (l ⊓ 𝓟 {s | ¬ ∀ x ∈ K, dist (g x) (F s x) < ε})
  have h3 : (𝒰 : Filter ℝ) ≤ l ⊓ 𝓟 {s | ¬ ∀ x ∈ K, dist (g x) (F s x) < ε} := Ultrafilter.of_le _
  have h4 := (tendstoLocallyUniformlyOn_iff_forall_isCompact hU).1 (h 𝒰 (h3.trans inf_le_left)) K hK hKc
  have h5 := Metric.tendstoUniformlyOn_iff.1 h4 ε hε
  have h6 : ∀ᶠ s in (𝒰 : Filter ℝ), s ∈ {s | ¬ ∀ x ∈ K, dist (g x) (F s x) < ε} := h3 (mem_inf_of_right (mem_principal_self _))
  obtain ⟨s, h7, h8⟩ := (h5.and h6).exists
  exact h8 h7

section
variable {ψp ψ ap a : ℂ → ℂ} {nm k : ℕ} {ξ : ℂ} {Bp B : ℂ → ℕ → ℂ → ℂ}

/-- **[Jas26b, Lemma 10.2(b)]**, second half: `Φ_s → Φ₀` locally uniformly on `ℍ` -/
theorem lemma_10_2_b (hk : 2 ≤ k) (hξ : IsPrimitiveRoot ξ k) (hBp : Charts ψp nm ap Bp) (hB : Charts ψ (k * nm) a B) (hnm : 0 < nm)
    (hc : ContinuousWithinAt (cc ψp ψ ξ) (Icc (-1) 1) 0) {Φ₀ : ℂ → ℂ} (hR : RootModel (cc ψp ψ ξ 0) (k * nm) Φ₀) :
    TendstoLocallyUniformlyOn (Phs Bp B ξ) Φ₀ (𝓝[≠] 0) {v | 0 < v.im} := by
  have hk0 : 0 < k := by omega
  have hξ1 : ‖ξ‖ = 1 := hξ.norm'_eq_one (by omega)
  set c₀ := cc ψp ψ ξ 0 with hc₀
  have hc' : Tendsto (cc ψp ψ ξ) (𝓝[≠] 0) (𝓝 c₀) := (hc.continuousAt (Icc_mem_nhds (by norm_num) (by norm_num))).tendsto.mono_left nhdsWithin_le_nhds
  have hsmall : ∀ᶠ s : ℝ in 𝓝[≠] 0, s ≠ 0 ∧ |s| < 1 := by
    filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds (Ioo_mem_nhds (show (-1 : ℝ) < 0 by norm_num) one_pos)] with s h1 h2
    exact ⟨h1, abs_lt.2 h2⟩
  refine tlu_of_ultra isOpen_H fun 𝒰 h𝒰 => ?_
  have hcU := hc'.mono_left h𝒰
  have hHP : ∀ᶠ s in (𝒰 : Filter ℝ), s ≠ 0 ∧ |s| < 1 ∧ HP (Phs Bp B ξ s) (basin (cc ψp ψ ξ s) 0) := by
    filter_upwards [h𝒰 hsmall] with s hs using ⟨hs.1, hs.2, Phs_HP hBp hB hnm hk0 hξ1 hs.1 hs.2⟩
  have hGv : ∀ᶠ s in (𝒰 : Filter ℝ), ∀ v : ℂ, 0 < v.im → Gr (cc ψp ψ ξ s) (Phs Bp B ξ s v) = 0 := by
    filter_upwards [hHP] with s hs v hv
    exact Gr_basin (i := 0) (by rw [← hs.2.2.img]; exact mem_image_of_mem _ hv)
  obtain ⟨g, hg, hlim⟩ := Ident.montel (𝒰 := 𝒰) isOpen_H (F := Phs Bp B ξ) fun x hx => by
    obtain ⟨r, hr, hrs⟩ := Metric.isOpen_iff.1 isOpen_H x hx
    refine ⟨r, hr, 1 + (‖c₀‖ + 1), ?_⟩
    filter_upwards [hHP, hGv, hcU.norm.eventually (gt_mem_nhds (lt_add_one ‖c₀‖))] with s h1 h2 h3
    exact ⟨h1.2.2.diff.mono hrs, fun w hw => (norm_le_of_Gr' (h2 w (hrs hw))).trans (by linarith)⟩
  have hpt : ∀ v : ℂ, 0 < v.im → Tendsto (fun s => Phs Bp B ξ s v) 𝒰 (𝓝 (g v)) := fun v hv => hlim.tendsto_at hv
  have hII : 0 < Complex.I.im := by simp
  have h2I : 0 < (2 * Complex.I).im := by simp
  -- `Φ(i) = 0`
  have gI : g Complex.I = 0 := by
    refine tendsto_nhds_unique (hpt _ hII) (tendsto_const_nhds.congr' ?_)
    filter_upwards [hHP] with s hs using (Phs_I hBp hB hξ1 hs.1 hs.2.1).symm
  -- `Φ(2i) = f^n(0)`
  have g2 : g (2 * Complex.I) = Φ₀ (2 * Complex.I) := by
    have e : Complex.I - 1 / Complex.I = 2 * Complex.I := by rw [one_div, inv_I]; ring
    have h1 := hR.conj _ hII
    rw [hR.base, e] at h1
    rw [← h1]
    have h2 : Tendsto (fun s => (f (cc ψp ψ ξ s))^[k * nm] (Phs Bp B ξ s Complex.I)) 𝒰 (𝓝 ((f c₀)^[k * nm] 0)) := by
      have := (continuous_iter (k * nm)).continuousAt.tendsto.comp (hcU.prodMk_nhds (hpt _ hII)); rwa [gI] at this
    refine tendsto_nhds_unique ?_ h2
    have h3 : Tendsto (fun s : ℝ => Gs ξ k s Complex.I) 𝒰 (𝓝[{v | 0 < v.im}] (2 * Complex.I)) := by
      obtain ⟨ρ, hρ, δ, hδ, h4, -⟩ := lemma_10_2_a hk hξ (v₀ := Complex.I) I_ne_zero
      have h00 : ((0 : ℝ), Complex.I) ∈ Ioo (-δ) δ ×ˢ ball Complex.I ρ := ⟨⟨by linarith, hδ⟩, mem_ball_self hρ⟩
      have h5 := (h4 _ h00).continuousAt ((isOpen_Ioo.prod isOpen_ball).mem_nhds h00)
      have h6 : ContinuousAt (fun s : ℝ => Gs ξ k s Complex.I) 0 := ContinuousAt.comp (g := fun q : ℝ × ℂ => Gs ξ k q.1 q.2) (f := fun s : ℝ => (s, Complex.I)) h5 (by fun_prop)
      have h7 := h6.tendsto
      rw [Gs_zero, gg, e] at h7
      refine tendsto_nhdsWithin_iff.2 ⟨h7.mono_left (h𝒰.trans nhdsWithin_le_nhds), ?_⟩
      filter_upwards [hHP] with s hs
      exact (conj_all (B := B) (ψ := ψ) hBp hB hnm hk0 hξ1 hs.1 hs.2.1 hII).2
    refine (hlim.tendsto_comp ((hg.continuousOn) _ h2I) h2I h3).congr' ?_
    filter_upwards [hHP] with s hs
    exact (conj_all (B := B) (ψ := ψ) hBp hB hnm hk0 hξ1 hs.1 hs.2.1 hII).1.symm
  have hne : g (2 * Complex.I) ≠ g Complex.I := by
    rw [g2, gI, ← hR.base]
    intro h
    have := congrArg im (hR.hp.inj (le_of_lt h2I) (le_of_lt hII) h); simp at this
  -- the image is open and has bounded orbits
  have hK : ∀ v : ℂ, 0 < v.im → Gr c₀ (g v) = 0 := fun v hv => Gr_lim hcU (hpt v hv) (by filter_upwards [hGv] with s hs using hs v hv)
  have hopen : IsOpen (g '' {v | 0 < v.im}) := by
    rcases (hg.analyticOnNhd isOpen_H).is_constant_or_isOpen preconn_H with ⟨w, hw⟩ | h
    · exact absurd ((hw _ h2I).trans (hw _ hII).symm) hne
    · exact h _ subset_rfl isOpen_H
  have hm : MapsTo g {v | 0 < v.im} (basin c₀ 0) := by
    have h1 : g '' {v | 0 < v.im} ⊆ interior {z | Gr c₀ z = 0} := interior_maximal (by rintro _ ⟨v, hv, rfl⟩; exact hK v hv) hopen
    have h2 := (preconn_H.image g hg.continuousOn).subset_connectedComponentIn (x := (0 : ℂ)) ⟨_, hII, gI⟩ h1
    exact fun v hv => h2 (mem_image_of_mem _ hv)
  exact hlim.congr_right (eq_of_two hR.hp hR.base hg hm gI g2)
end

end MLC.Centers
end

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

/-! ## The point `v_*` (first part of the proof of Lemma 10.3) -/

/-- "This orbit stays bounded and away from `0` as `s ↓ 0`: some point of it has modulus at most `1`, since larger moduli decrease, and
`v² ≤ (1+s²)² g_s(v)² + 2` and `1/|v| ≤ 2|g_s(v)| + |v|`." -/
lemma orbit_bound {l : ℕ} (hl : 0 < l) {s : ℝ} (hs1 : |s| < 1) {w : ℕ → ℝ} (h0 : ∀ i, w i ≠ 0) (hw : ∀ i, w (i + 1) = (w i - 1 / w i) / (1 + s ^ 2))
    (hp : ∀ i, w (i + l) = w i) (i : ℕ) : |w i| ≤ 2 * 4 ^ l ∧ 1 / (6 * 4 ^ l) ≤ |w i| := by
  have hs2 : 1 + s ^ 2 ≤ 2 := by nlinarith [abs_lt.1 hs1, sq_abs s, abs_nonneg s]
  have hs0 : 0 < 1 + s ^ 2 := by positivity
  have hg : ∀ i, w i - 1 / w i = (1 + s ^ 2) * w (i + 1) := fun i => by rw [hw]; field_simp
  have hq : ∀ i, w i ^ 2 = (1 + s ^ 2) * w (i + 1) * w i + 1 := fun i => by
    have := hg i; have h := h0 i; field_simp at this; nlinarith
  -- larger moduli decrease
  have hdec : ∀ i, 1 < |w i| → |w (i + 1)| < |w i| := fun i h => by
    have hpos := abs_pos.2 (h0 i)
    have h1 : |w (i + 1)| ≤ |w i - 1 / w i| := by
      rw [hg, abs_mul, abs_of_pos hs0]; nlinarith [abs_nonneg (w (i + 1)), sq_nonneg s]
    have h2 : |w i - 1 / w i| = |w i| - 1 / |w i| := by
      have e : w i - 1 / w i = w i * (1 - 1 / |w i| ^ 2) := by rw [sq_abs]; have := h0 i; field_simp
      have h3 : 1 / |w i| ^ 2 ≤ 1 := by rw [div_le_one (by positivity)]; nlinarith
      have h4 : |1 - 1 / |w i| ^ 2| = 1 - 1 / |w i| ^ 2 := abs_of_nonneg (sub_nonneg.2 h3)
      rw [e, abs_mul, h4]
      generalize |w i| = x at *
      field_simp
    have h3 : 0 < 1 / |w i| := by positivity
    linarith
  have hone : ∀ j, ∃ i, j ≤ i ∧ i < j + l ∧ |w i| ≤ 1 := fun j => by
    by_contra! hcon
    have : ∀ m, m ≤ l → |w (j + m)| ≤ |w j| ∧ (0 < m → |w (j + m)| < |w j|) := fun m => by
      induction m with
      | zero => intro _; simp
      | succ m ih =>
        intro hm
        obtain ⟨h1, -⟩ := ih (by omega)
        have h2 := hdec (j + m) (hcon _ (by omega) (by omega))
        rw [← Nat.add_assoc]
        exact ⟨by linarith, fun _ => by linarith⟩
    have h1 := (this l le_rfl).2 hl
    rw [hp] at h1; exact lt_irrefl _ h1
  have hback : ∀ i, w i ^ 2 + 1 ≤ 4 * (w (i + 1) ^ 2 + 1) := fun i => by
    have h1 := hq i
    have h2 : ((1 + s ^ 2) * w (i + 1)) ^ 2 ≤ 4 * w (i + 1) ^ 2 := by
      rw [mul_pow]; exact mul_le_mul_of_nonneg_right (by nlinarith) (sq_nonneg _)
    nlinarith [sq_nonneg ((1 + s ^ 2) * w (i + 1) - w i)]
  have hmany : ∀ m i, w i ^ 2 + 1 ≤ 4 ^ m * (w (i + m) ^ 2 + 1) := fun m => by
    induction m with
    | zero => intro i; simp
    | succ m ih =>
      intro i
      have h1 := hback i; have h2 := ih (i + 1)
      rw [show i + 1 + m = i + (m + 1) by ring] at h2
      calc _ ≤ 4 * (4 ^ m * (w (i + (m + 1)) ^ 2 + 1)) := by linarith
        _ = _ := by rw [pow_succ]; ring
  have hR : ∀ i, |w i| ≤ 2 * 4 ^ l := fun i => by
    obtain ⟨i', h1, h2, h3⟩ := hone i
    have h4 := hmany (i' - i) i
    rw [Nat.add_sub_cancel' h1] at h4
    have h5 : (4 : ℝ) ^ (i' - i) ≤ 4 ^ l := pow_le_pow_right₀ (by norm_num) (by omega)
    have h6 : w i' ^ 2 ≤ 1 := by rw [← sq_abs]; nlinarith [abs_nonneg (w i')]
    have h7 : (1 : ℝ) ≤ 4 ^ l := one_le_pow₀ (by norm_num)
    have h8 : w i ^ 2 ≤ 4 ^ l * 2 := by
      calc _ ≤ (4 : ℝ) ^ (i' - i) * (w i' ^ 2 + 1) := by linarith
        _ ≤ _ := by gcongr; linarith
    exact abs_le_of_sq_le_sq (by nlinarith) (by positivity)
  refine ⟨hR i, ?_⟩
  have h1 := h0 i
  have h2 : |1 / w i| ≤ 6 * 4 ^ l := by
    have e : 1 / w i = w i - (1 + s ^ 2) * w (i + 1) := by linarith [hg i]
    have h3 := abs_sub (w i) ((1 + s ^ 2) * w (i + 1))
    rw [abs_mul, abs_of_pos hs0] at h3
    have h4 : (1 + s ^ 2) * |w (i + 1)| ≤ 2 * (2 * 4 ^ l) := mul_le_mul hs2 (hR _) (abs_nonneg _) (by norm_num)
    rw [e]; linarith [hR i]
  rw [abs_div, abs_one] at h2
  exact (one_div_le (by positivity) (abs_pos.2 h1)).2 h2

section
variable {k : ℕ} {ξ : ℂ}

lemma ofReal_re_eq {z : ℂ} (h : z.im = 0) : ((z.re : ℝ) : ℂ) = z := by apply Complex.ext <;> simp [h]

/-- "Let `v_*` be a limit along a subsequence" (here along an ultrafilter) -/
theorem exists_vstar (hk : 2 ≤ k) (hξ : IsPrimitiveRoot ξ k) {l : ℕ} (hl : 0 < l) (𝒰 : Ultrafilter ℝ) (h𝒰 : (𝒰 : Filter ℝ) ≤ 𝓝[>] 0) {v : ℝ → ℂ}
    (hv : ∀ᶠ s in (𝒰 : Filter ℝ), (v s).im = 0 ∧ (∀ i, (Gs ξ k s)^[i] (v s) ≠ 0) ∧ (Gs ξ k s)^[l] (v s) = v s) :
    ∃ vs : ℂ, vs.im = 0 ∧ Tendsto v 𝒰 (𝓝 vs) ∧ (∀ i, gg^[i] vs ≠ 0) ∧ gg^[l] vs = vs := by
  have hξ1 : ‖ξ‖ = 1 := hξ.norm'_eq_one (by omega)
  have h0U : (𝒰 : Filter ℝ) ≤ 𝓝 0 := h𝒰.trans nhdsWithin_le_nhds
  have hb : ∀ᶠ s in (𝒰 : Filter ℝ), ∀ i, ((Gs ξ k s)^[i] (v s)).im = 0 ∧ ‖(Gs ξ k s)^[i] (v s)‖ ≤ 2 * 4 ^ l ∧ 1 / (6 * 4 ^ l) ≤ ‖(Gs ξ k s)^[i] (v s)‖ := by
    filter_upwards [hv, h𝒰 self_mem_nhdsWithin, h0U (Ioo_mem_nhds (show (-1 : ℝ) < 0 by norm_num) one_pos)] with s ⟨h1, h2, h3⟩ h4 h5
    have him : ∀ i, ((Gs ξ k s)^[i] (v s)).im = 0 := fun i => Gs_iter_real hξ1 h5.1 h1 i
    have h6 := orbit_bound hl (s := s) (abs_lt.2 h5) (w := fun i => ((Gs ξ k s)^[i] (v s)).re)
      (fun i h => h2 i (by rw [← ofReal_re_eq (him i), h, ofReal_zero]))
      (fun i => by
        have e : (Gs ξ k s)^[i + 1] (v s) = (((((Gs ξ k s)^[i] (v s)).re - 1 / ((Gs ξ k s)^[i] (v s)).re) / (1 + s ^ 2) : ℝ) : ℂ) := by
          rw [Function.iterate_succ_apply']
          conv_lhs => rw [← ofReal_re_eq (him i)]
          rw [Gs, ite_eq_right (not_lt.2 (le_of_lt h4)), gg]; push_cast; ring
        simp only [e, ofReal_re])
      (fun i => by simp only [Function.iterate_add_apply, h3])
    intro i
    have h7 := h6 i
    have e : ‖(Gs ξ k s)^[i] (v s)‖ = |((Gs ξ k s)^[i] (v s)).re| := by
      conv_lhs => rw [← ofReal_re_eq (him i)]
      rw [norm_real, Real.norm_eq_abs]
    exact ⟨him i, by rw [e]; exact h7.1, by rw [e]; exact h7.2⟩
  obtain ⟨vs, -, hlim⟩ := (isCompact_closedBall (0 : ℂ) (2 * 4 ^ l)).ultrafilter_le_nhds (𝒰.map v) (by
    rw [le_principal_iff]
    change ∀ᶠ s in (𝒰 : Filter ℝ), v s ∈ closedBall (0 : ℂ) (2 * 4 ^ l)
    filter_upwards [hb] with s hs using mem_closedBall_zero_iff.2 (hs 0).2.1)
  have hlim' : Tendsto v 𝒰 (𝓝 vs) := hlim
  have key : ∀ i, Tendsto (fun s => (Gs ξ k s)^[i] (v s)) 𝒰 (𝓝 (gg^[i] vs)) ∧ gg^[i] vs ≠ 0 := by
    have hne : ∀ i z, Tendsto (fun s => (Gs ξ k s)^[i] (v s)) 𝒰 (𝓝 z) → z ≠ 0 := fun i z h => by
      have h1 : 1 / (6 * 4 ^ l) ≤ ‖z‖ := ge_of_tendsto h.norm (by filter_upwards [hb] with s hs using (hs i).2.2)
      exact norm_pos_iff.1 (lt_of_lt_of_le (by positivity) h1)
    intro i
    induction i with
    | zero => exact ⟨hlim', hne 0 _ hlim'⟩
    | succ i ih =>
      have h2 : Tendsto (fun s => (Gs ξ k s)^[i + 1] (v s)) 𝒰 (𝓝 (gg^[i + 1] vs)) := by
        obtain ⟨ρ, hρ, δ, hδ, h4, -⟩ := lemma_10_2_a hk hξ ih.2
        have h00 : ((0 : ℝ), gg^[i] vs) ∈ Ioo (-δ) δ ×ˢ ball (gg^[i] vs) ρ := ⟨⟨by linarith, hδ⟩, mem_ball_self hρ⟩
        have h5 := ((h4 _ h00).continuousAt ((isOpen_Ioo.prod isOpen_ball).mem_nhds h00)).tendsto.comp ((show Tendsto id (𝒰 : Filter ℝ) (𝓝 0) from h0U).prodMk_nhds ih.1)
        simp only [Function.iterate_succ_apply']
        rw [Gs_zero] at h5; exact h5
      exact ⟨h2, hne _ _ h2⟩
  refine ⟨vs, ?_, hlim', fun i => (key i).2, ?_⟩
  · refine tendsto_nhds_unique ((continuous_im.tendsto vs).comp hlim') (tendsto_const_nhds.congr' ?_)
    filter_upwards [hv] with s hs using hs.1.symm
  · refine tendsto_nhds_unique ((key l).1.congr' ?_) hlim'
    filter_upwards [hv] with s hs using hs.2.2
end

/-! ## Closing up a family of paths -/

lemma reparam {A : Set ℝ} {γ : ℝ → ℝ → ℂ} (hγ : ContinuousOn (fun p : ℝ × ℝ => γ p.1 p.2) (A ×ˢ Ici 0)) :
    ContinuousOn (fun p : ℝ × ℝ => γ p.1 (p.2 / (1 - p.2))) (A ×ˢ Ico 0 1) := by
  have h1 : ContinuousOn (fun p : ℝ × ℝ => p.2 / (1 - p.2)) (A ×ˢ Ico 0 1) :=
    continuous_snd.continuousOn.div (continuous_const.sub continuous_snd).continuousOn fun p hp => (sub_pos.2 hp.2.2).ne'
  have h2 : ContinuousOn (fun p : ℝ × ℝ => (p.1, p.2 / (1 - p.2))) (A ×ˢ Ico 0 1) := continuous_fst.continuousOn.prodMk h1
  exact ContinuousOn.comp (g := fun p : ℝ × ℝ => γ p.1 p.2) hγ h2 fun p hp => ⟨hp.1, div_nonneg hp.2.1 (sub_pos.2 hp.2.2).le⟩

lemma close_up {A : Set ℝ} {γ : ℝ → ℝ → ℂ} {y : ℝ → ℂ} (hγ : ContinuousOn (fun p : ℝ × ℝ => γ p.1 p.2) (A ×ˢ Ici 0))
    (H : ∀ s₀ ∈ A, ∀ ε > 0, ∃ δ > 0, ∃ T : ℝ, ∀ s ∈ A, |s - s₀| < δ → ∀ τ, T ≤ τ → ‖γ s τ - y s₀‖ < ε) :
    ContinuousOn (fun p : ℝ × ℝ => if p.2 < 1 then γ p.1 (p.2 / (1 - p.2)) else y p.1) (A ×ˢ Icc 0 1) := by
  rintro ⟨s₀, t₀⟩ ⟨hs₀, ht₀⟩
  rcases ht₀.2.lt_or_eq with h1 | h1
  · have h2 := reparam hγ
    have h3 := (h2.congr (g := fun p : ℝ × ℝ => if p.2 < 1 then γ p.1 (p.2 / (1 - p.2)) else y p.1) fun p hp => ite_eq_left hp.2.2) (s₀, t₀) ⟨hs₀, ht₀.1, h1⟩
    refine h3.mono_of_mem_nhdsWithin ?_
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (continuousAt_snd.eventually (gt_mem_nhds h1))] with p hp h4
    exact ⟨hp.1, hp.2.1, h4⟩
  · simp only at h1; subst h1
    rw [Metric.continuousWithinAt_iff']
    intro ε hε
    obtain ⟨δ, hδ, T, hT⟩ := H s₀ hs₀ (ε / 2) (by positivity)
    have hy : ∀ s ∈ A, |s - s₀| < δ → ‖y s - y s₀‖ ≤ ε / 2 := fun s hs h2 => by
      have h3 : Tendsto (γ s) atTop (𝓝 (y s)) := by
        rw [Metric.tendsto_atTop]
        intro η hη
        obtain ⟨δ', hδ', T', hT'⟩ := H s hs η hη
        exact ⟨T', fun τ hτ => by rw [dist_eq_norm]; exact hT' s hs (by simpa using hδ') τ hτ⟩
      exact le_of_tendsto (h3.sub_const _).norm (by filter_upwards [eventually_ge_atTop T] with τ hτ using (hT s hs h2 τ hτ).le)
    have h4 : ∀ᶠ p : ℝ × ℝ in 𝓝 (s₀, 1), |p.1 - s₀| < δ := by
      have : Continuous fun p : ℝ × ℝ => |p.1 - s₀| := by fun_prop
      exact this.continuousAt.eventually (gt_mem_nhds (by simpa using hδ))
    have h5 : ∀ᶠ p : ℝ × ℝ in 𝓝 (s₀, 1), max T 0 * (1 - p.2) < p.2 := by
      have h6 : Continuous fun p : ℝ × ℝ => p.2 - max T 0 * (1 - p.2) := by fun_prop
      filter_upwards [h6.continuousAt.eventually (lt_mem_nhds (show (0 : ℝ) < (s₀, (1 : ℝ)).2 - max T 0 * (1 - (s₀, (1 : ℝ)).2) by simp))] with p hp
      linarith
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds h4, mem_nhdsWithin_of_mem_nhds h5] with p hp h6 h7
    simp only [lt_irrefl, ite_false]
    rw [dist_eq_norm]
    split_ifs with h8
    · have h9 : T ≤ p.2 / (1 - p.2) := by
        rw [le_div_iff₀ (by linarith)]
        exact (mul_le_mul_of_nonneg_right (le_max_left T 0) (by linarith)).trans h7.le
      linarith [hT p.1 hp.1 h6 _ h9]
    · linarith [hy p.1 hp.1 h6]

end MLC.Centers
end
