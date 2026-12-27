/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.LemmaA2.Automorphisms
public import MLC.LemmaA2.SymmetricDomains

@[expose] public section

/-! # LemmaA2, Overlaps

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)

/-! ## 17. The second case, Steps 6 and 7: overlaps of the images, and the area -/

lemma inj_compact {ι : Type*} {𝒰 : Ultrafilter ι} {F : ι → ℂ → ℂ} (hF : ∀ i, Differentiable ℂ (F i)) {K : Set ℂ}
    (hK : IsCompact K) (h : ∀ x ∈ K, IdAt 𝒰 F x) : ∀ᶠ i in 𝒰, InjOn (F i) K := by
  by_contra hcon
  have h1 : ∀ᶠ i in (𝒰 : Filter ι), ∃ z : ℂ × ℂ, z.1 ∈ K ∧ z.2 ∈ K ∧ F i z.1 = F i z.2 ∧ z.1 ≠ z.2 := by
    refine (Ultrafilter.eventually_not.2 hcon).mono fun i hi => ?_
    unfold InjOn at hi
    push Not at hi
    obtain ⟨x, hx, y, hy, hxy, hne⟩ := hi
    exact ⟨(x, y), hx, hy, hxy, hne⟩
  obtain ⟨z, hz⟩ := h1.choice
  have lim : ∀ u : ι → ℂ, (∀ᶠ i in 𝒰, u i ∈ K) → ∃ x ∈ K, Tendsto u 𝒰 (𝓝 x) := fun u hu =>
    hK.ultrafilter_le_nhds (𝒰.map u) (le_principal_iff.2 (Ultrafilter.mem_map.2 hu))
  obtain ⟨x, hx, hx'⟩ := lim (fun i => (z i).1) (hz.mono fun i h => h.1)
  obtain ⟨y, hy, hy'⟩ := lim (fun i => (z i).2) (hz.mono fun i h => h.2.1)
  have h2 : x = y := tendsto_nhds_unique (idAt_tendsto (h x hx) hx')
    ((idAt_tendsto (h y hy) hy').congr' (hz.mono fun i h => h.2.2.1.symm))
  rw [← h2] at hy'
  obtain ⟨r, hr, h3⟩ := inj_near hF (h x hx)
  obtain ⟨i, h4, h5, h6, h7⟩ := (h3.and ((hx'.eventually (ball_mem_nhds x hr)).and ((hy'.eventually (ball_mem_nhds x hr)).and hz))).exists
  exact h7.2.2.2 (h4 h5 h6 h7.2.2.1)

lemma compact_lim {ι : Type*} {𝒰 : Ultrafilter ι} {K : Set ℂ} (hK : IsCompact K) {u : ι → ℂ} (hu : ∀ᶠ i in 𝒰, u i ∈ K) :
    ∃ x ∈ K, Tendsto u 𝒰 (𝓝 x) :=
  hK.ultrafilter_le_nhds (𝒰.map u) (le_principal_iff.2 (Ultrafilter.mem_map.2 hu))

/-- `s log(1/s)` is nearly constant under small changes of `s`. -/
lemma slog {δ a : ℝ} (hδ : 0 < δ) (ha : a < 1) : ∃ ε > 0, ∀ s ∈ Icc δ a, ∀ s' : ℝ, |s' - s| ≤ ε → 0 < s' ∧ s' < 1 ∧
    s' * Real.log (1 / s') ≤ 3 / 2 * (s * Real.log (1 / s)) := by
  set b := (1 + a) / 2
  have hb : b < 1 := by simp only [b]; linarith
  set q : ℝ → ℝ := fun s => s * Real.log (1 / s)
  have hq : ContinuousOn q (Icc (δ / 2) b) := by
    refine continuousOn_id.mul (ContinuousOn.log (continuousOn_const.div continuousOn_id fun s hs => ?_) fun s hs => ?_)
    · have : 0 < s := by linarith [hs.1]
      exact this.ne'
    · have : 0 < s := by linarith [hs.1]
      exact (one_div_pos.2 this).ne'
  have hpos : ∀ s ∈ Icc (δ / 2) b, 0 < q s := fun s hs => by
    have h1 : 0 < s := by linarith [hs.1]
    exact mul_pos h1 (Real.log_pos (by rw [lt_div_iff₀ h1]; linarith [hs.2]))
  by_cases hne : δ ≤ a
  swap
  · exact ⟨1, one_pos, fun s hs => absurd (hs.1.trans hs.2) hne⟩
  obtain ⟨s₀, hs₀, hmin⟩ := isCompact_Icc.exists_isMinOn (s := Icc (δ / 2) b) ⟨δ, by linarith, by simp only [b]; linarith⟩ hq
  have huc := isCompact_Icc.uniformContinuousOn_of_continuous hq
  rw [Metric.uniformContinuousOn_iff] at huc
  obtain ⟨e, he, h1⟩ := huc (q s₀ / 2) (half_pos (hpos s₀ hs₀))
  refine ⟨min (e / 2) (min (δ / 2) ((1 - a) / 2)), by have : 0 < 1 - a := by linarith
                                                      positivity, fun s hs s' hs' => ?_⟩
  have h2 := hs'.trans (min_le_left _ _)
  have h3 := abs_le.1 (hs'.trans ((min_le_right _ _).trans (min_le_left _ _)))
  have h4 := abs_le.1 (hs'.trans ((min_le_right _ _).trans (min_le_right _ _)))
  have hsm : s ∈ Icc (δ / 2) b := ⟨by linarith [hs.1], by simp only [b]; linarith [hs.2]⟩
  have hsm' : s' ∈ Icc (δ / 2) b := ⟨by linarith [hs.1], by simp only [b]; linarith [hs.2]⟩
  refine ⟨by linarith [hsm'.1], by linarith [hsm'.2], ?_⟩
  have h5 := h1 s' hsm' s hsm (by rw [Real.dist_eq]; linarith)
  rw [Real.dist_eq] at h5
  have h6 := (abs_lt.1 h5).2
  have h7 : q s₀ ≤ q s := hmin hsm
  change q s' ≤ 3 / 2 * q s
  linarith

lemma abs_det_smul (a : ℂ) : |((ContinuousLinearMap.toSpanSingleton ℂ a).restrictScalars ℝ).det| = ‖a‖ ^ 2 := by
  have : ((ContinuousLinearMap.toSpanSingleton ℂ a).restrictScalars ℝ).det = ‖a‖ ^ 2 := by
    rw [ContinuousLinearMap.det, ← LinearMap.det_toMatrix basisOneI, Matrix.det_fin_two]
    simp [LinearMap.toMatrix_apply, coe_basisOneI, Complex.sq_norm, Complex.normSq_apply]
  rw [this, abs_of_nonneg (by positivity)]

open MeasureTheory ENNReal in
/-- Change of variables for an injective holomorphic map. -/
lemma lintegral_image {h : ℂ → ℂ} {K : Set ℂ} (hK : MeasurableSet K) (hd : ∀ z ∈ K, DifferentiableAt ℂ h z) (hi : InjOn h K)
    (g : ℂ → ℝ≥0∞) : ∫⁻ w in h '' K, g w = ∫⁻ z in K, ENNReal.ofReal (‖deriv h z‖ ^ 2) * g (h z) := by
  have h1 : ∀ z ∈ K, HasFDerivWithinAt h ((ContinuousLinearMap.toSpanSingleton ℂ (deriv h z)).restrictScalars ℝ) K z := fun z hz =>
    ((hd z hz).hasDerivAt.hasFDerivAt.restrictScalars ℝ).hasFDerivWithinAt
  rw [lintegral_image_eq_lintegral_abs_det_fderiv_mul volume hK h1 hi]
  exact lintegral_congr fun z => by rw [abs_det_smul]

section seq
variable {T : CuspTheory} {𝒰 : Ultrafilter ℕ} {c : ℕ → ℂ} {p : ℕ → ℕ} [∀ n, NeZero (p n)] {B : ∀ n, Cycle (c n) (p n)}
  {j : ℕ → ℕ} {Y : ℕ → Finset ℂ} {c₃ : ℝ}

/-- The marks `a` whose symmetry moves some point of `K` into `K`. -/
def Over (𝒰 : Ultrafilter ℕ) (B : ∀ n, Cycle (c n) (p n)) (j : ℕ → ℕ) (K : Set ℂ) : Set ℂ :=
  {a | ∃ m g, IsSym 𝒰 B j m a g ∧ ∃ y ∈ K, g y ∈ K}

namespace Setting
variable (S : Setting T 𝒰 B j Y c₃)
include S

/-- **Step 6**: if `f^m` maps a point of `Ψ(G(K))` into `Ψ(G(K))`, the mark of `b_m` is close to a mark in `Over K`. -/
lemma overlap_mark {K : Set ℂ} (hK : IsCompact K) (hKΩ : K ⊆ Om 𝒰 B j Y c₃) : ∀ᶠ n in 𝒰, ∀ m < p n, ∀ x ∈ K, ∀ y ∈ K,
    FF (B n) (j n) m (GG (B n) (j n) y) = GG (B n) (j n) x →
    ∃ a ∈ Over 𝒰 B j K, ‖PsiI (B n) (j n) 0 (pt (B n) m) - a‖ < 1 / 3 := by
  by_contra hcon
  have h1 : ∀ᶠ n in (𝒰 : Filter ℕ), ∃ z : ℕ × ℂ × ℂ, z.1 < p n ∧ z.2.1 ∈ K ∧ z.2.2 ∈ K ∧
      FF (B n) (j n) z.1 (GG (B n) (j n) z.2.2) = GG (B n) (j n) z.2.1 ∧
      ∀ a ∈ Over 𝒰 B j K, 1 / 3 ≤ ‖PsiI (B n) (j n) 0 (pt (B n) z.1) - a‖ := by
    refine (Ultrafilter.eventually_not.2 hcon).mono fun n hn => ?_
    push Not at hn
    obtain ⟨m, hm, x, hx, y, hy, h1, h2⟩ := hn
    exact ⟨(m, x, y), hm, hx, hy, h1, h2⟩
  obtain ⟨z, hz⟩ := h1.choice
  obtain ⟨x₀, hx₀, hx⟩ := compact_lim hK (u := fun n => (z n).2.1) (hz.mono fun n h => h.2.1)
  obtain ⟨y₀, hy₀, hy⟩ := compact_lim hK (u := fun n => (z n).2.2) (hz.mono fun n h => h.2.2.1)
  have hKW := hKΩ.trans S.Om_sub_W0
  have hGx := idAt_tendsto (W0_sub (hKW hx₀)) hx
  have hGy := idAt_tendsto (W0_sub (hKW hy₀)) hy
  -- the marks are bounded
  obtain ⟨a, ha, ha1, r, hr, hlift⟩ := S.Om_lift y₀ (hKΩ hy₀)
  set a₁ := (1 + a) / 2 with ha₁
  have h01 : a < a₁ := by simp only [a₁]; linarith
  have h11 : a₁ < 1 := by simp only [a₁]; linarith
  obtain ⟨C, k, -, hk, h23⟩ := S.N.l23 a₁ (by linarith) h11
  have hb : ∀ᶠ n in 𝒰, ‖PsiI (B n) (j n) 0 (pt (B n) (z n).1)‖ ≤ (‖x₀‖ + 1) / k := by
    filter_upwards [hz, hlift, hGy.eventually (ball_mem_nhds y₀ hr), S.sec.rot a₁ ((1 - a) / 2) (by linarith) h11 (by linarith),
      S.ev, hGx.norm.eventually_le_const (show ‖x₀‖ < ‖x₀‖ + 1 by linarith)] with n g1 g2 g3 g4 g5 g6
    rcases Nat.eq_zero_or_pos (z n).1 with h0 | h0
    · rw [h0, PsiI_pt, norm_zero]; positivity
    obtain ⟨t, ht, htG⟩ := g2 _ g3
    obtain ⟨Φ, ζ, hζ, -, -, -, e1, e2, -⟩ := g4 0 (z n).1 h0 g1.1.le
    have hta : t ∈ ball (0 : ℂ) a₁ := by rw [mem_ball_zero_iff]; linarith
    have h3 : ‖Φ t‖ ≤ a₁ := by
      have h4 := (le_add_of_nonneg_right (norm_nonneg _)).trans (e2 t hta)
      have h5 := norm_add_le (Φ t - ζ * t) (ζ * t)
      rw [sub_add_cancel, norm_mul, hζ, one_mul] at h5
      simp only [a₁]; linarith
    have h4 : (f (c n))^[(z n).1] (Psi (B n) (j n) 0 (GG (B n) (j n) (z n).2.2)) =
        T.χ (Y n) (pt (B n) (z n).1) (Φ t) := by
      rw [← htG, Qc, Psi_PsiI (B n) g5.2.2 (S.hj n), e1 t hta, zero_add]
    have hne : pt (B n) 0 ≠ pt (B n) (z n).1 := pt_ne (by omega) g1.1 (by omega)
    have h5 := (h23 (Y n) (pt (B n) (z n).1) g5.2.1 (g5.1 _) (Φ t) h3).2 _ (g5.1 0) hne
    rw [← h4] at h5
    have h6 : GG (B n) (j n) (z n).2.1 = PsiI (B n) (j n) 0 ((f (c n))^[(z n).1] (Psi (B n) (j n) 0 (GG (B n) (j n) (z n).2.2))) :=
      g1.2.2.2.1.symm
    rw [h6, norm_PsiI0] at g6
    have hl := S.ell_pos n
    rw [div_le_iff₀ hl] at g6
    rw [norm_PsiI0, div_le_div_iff₀ hl hk]
    linarith
  obtain ⟨b, hb', -⟩ := exists_lim hb
  obtain ⟨g, hg⟩ := S.exists_sym (hz.mono fun n h => h.1.le) hb' (hKW hy₀) hGy (hKW hx₀)
    (hGx.congr' (hz.mono fun n h => h.2.2.2.1.symm))
  have h2 : g y₀ = x₀ := tendsto_nhds_unique (hg.tendsto (hKW hy₀) hGy) (hGx.congr' (hz.mono fun n h => h.2.2.2.1.symm))
  have h3 : b ∈ Over 𝒰 B j K := ⟨_, g, hg, y₀, hy₀, by rw [h2]; exact hx₀⟩
  obtain ⟨n, h4, h5⟩ := (hz.and (hb'.eventually (ball_mem_nhds b (show (0 : ℝ) < 1 / 3 by norm_num)))).exists
  have h6 := h4.2.2.2.2 b h3
  rw [← dist_eq_norm] at h6
  exact absurd (mem_ball.1 h5) (not_lt.2 h6)

open Classical in
/-- **Step 6**, multiplicity form: every point lies in at most `N` of the `p` images of `Ψ(K)`. -/
lemma multiplicity {K : Set ℂ} (hK : IsCompact K) (hKΩ : K ⊆ Om 𝒰 B j Y c₃) (hfin : (Over 𝒰 B j K).Finite) :
    ∀ᶠ n in 𝒰, ∀ w : ℂ, ((Finset.range (p n)).filter fun l => w ∈ (fun x => (f (c n))^[l] (Psi (B n) (j n) 0 x)) '' K).card ≤
      hfin.toFinset.card := by
  filter_upwards [S.overlap_mark hK hKΩ, S.ev] with n h1 h2 w
  set L := (Finset.range (p n)).filter fun l => w ∈ (fun x => (f (c n))^[l] (Psi (B n) (j n) 0 x)) '' K
  rcases L.eq_empty_or_nonempty with h0 | hne
  · rw [h0, Finset.card_empty]; exact Nat.zero_le _
  have hL : ∀ l ∈ L, l < p n ∧ ∃ x ∈ K, (f (c n))^[l] (Psi (B n) (j n) 0 x) = w := fun l hl => by
    obtain ⟨h3, x, hx, h4⟩ := Finset.mem_filter.1 hl
    exact ⟨Finset.mem_range.1 h3, x, hx, h4⟩
  set l₀ := L.min' hne
  obtain ⟨hl₀, x₀, hx₀, hx₀w⟩ := hL l₀ (L.min'_mem hne)
  have h3 : ∀ l ∈ L, ∃ a ∈ Over 𝒰 B j K, ‖PsiI (B n) (j n) 0 (pt (B n) (l - l₀)) - a‖ < 1 / 3 := fun l hl => by
    obtain ⟨hlp, x, hx, hxw⟩ := hL l hl
    have hle : l₀ ≤ l := L.min'_le l hl
    refine h1 (l - l₀) (by omega) x₀ hx₀ x hx ?_
    have h4 : (f (c n))^[l - l₀] ((f (c n))^[p n] (Psi (B n) (j n) 0 x)) = (f (c n))^[p n] (Psi (B n) (j n) 0 x₀) := by
      calc _ = (f (c n))^[p n - l₀] ((f (c n))^[l] (Psi (B n) (j n) 0 x)) := by
            rw [← Function.iterate_add_apply, ← Function.iterate_add_apply]; congr 1; omega
        _ = (f (c n))^[p n - l₀] ((f (c n))^[l₀] (Psi (B n) (j n) 0 x₀)) := by rw [hxw, hx₀w]
        _ = _ := by rw [← Function.iterate_add_apply]; congr 1; omega
    rw [FF, Psi_GG (B n) h2.2.2 (S.hj n), h4]; rfl
  choose! a ha hla using h3
  refine Finset.card_le_card_of_injOn a (fun l hl => by simpa using ha l hl) fun l hl k hk hlk => ?_
  have hl := Finset.mem_coe.1 hl
  have hk := Finset.mem_coe.1 hk
  have e1 := hla l hl
  have e2 := hla k hk
  rw [← hlk, norm_sub_rev] at e2
  have e3 := norm_sub_le_norm_sub_add_norm_sub (PsiI (B n) (j n) 0 (pt (B n) (l - l₀))) (a l) (PsiI (B n) (j n) 0 (pt (B n) (k - l₀)))
  have e4 : pt (B n) (l - l₀) = pt (B n) (k - l₀) := by
    by_contra hne'
    have := (S.hcl n).marks (S.hj n) (pt_mem _ _) (pt_mem _ _) hne'
    linarith
  have e5 := pt_inj (B n) (by have := (hL l hl).1; omega) (by have := (hL k hk).1; omega) e4
  have := L.min'_le l hl
  have := L.min'_le k hk
  omega

/-- The density of the hyperbolic metric of `ℂ \ Ψ⁻¹(Y)`. -/
noncomputable def _root_.MLC.Ident.dens (T : CuspTheory) (B : ∀ n, Cycle (c n) (p n)) (j : ℕ → ℕ) (Y : ℕ → Finset ℂ) (n : ℕ)
    (x : ℂ) : ℝ := ‖ell (B n) (j n)‖ * T.lam (Y n) (Psi (B n) (j n) 0 x)

/-- The iterates are almost isometric on compact subsets of `Ω`, by (A.6). -/
lemma near_isometry {K : Set ℂ} (hK : IsCompact K) (hKΩ : K ⊆ Om 𝒰 B j Y c₃) : ∀ᶠ n in 𝒰, ∀ l < p n, ∀ x ∈ K,
    1 / 2 * dens T B j Y n x ≤ ‖deriv (fun x => (f (c n))^[l] (Psi (B n) (j n) 0 x)) x‖ *
      T.lam (Y n) ((f (c n))^[l] (Psi (B n) (j n) 0 x)) := by
  obtain ⟨a, ha, ha1, hlift⟩ := LiftAt.compact hK fun x hx => S.Om_lift x (hKΩ hx)
  obtain ⟨C, _, hC, _, hbdd⟩ := S.bdd (show (0 : ℝ) < 1 / 2 by norm_num) (by norm_num)
  -- `K` keeps away from `0`
  obtain ⟨d, hd, hd'⟩ : ∃ d > 0, ∀ x ∈ K, d ≤ ‖x‖ := by
    have h0 : (0 : ℂ) ∈ Kᶜ := fun h => Om_sub (hKΩ h) S.zero_mem
    obtain ⟨d, hd, h⟩ := Metric.isOpen_iff.1 hK.isClosed.isOpen_compl 0 h0
    exact ⟨d, hd, fun x hx => by by_contra hcon; exact h (by simpa using hcon) hx⟩
  set δ := min (1 / 4) (d / (4 * C))
  have hC0 : 0 < C := by linarith
  have hδ : 0 < δ := by positivity
  obtain ⟨ε, hε, hslog⟩ := slog hδ ha1
  set a₁ := (1 + a) / 2 with ha₁
  have h01 : a < a₁ := by simp only [a₁]; linarith
  have h11 : a₁ < 1 := by simp only [a₁]; linarith
  filter_upwards [hlift, hbdd, S.sec.rot a₁ (min ε (1 / 4)) (by linarith) h11 (by positivity), S.ev, S.Qc_zero, S.Qc_diff]
    with n g1 g2 g3 g4 g5 g6 l hl x hx
  have hell := S.ell_pos n
  have hΨ : ∀ x, HasDerivAt (Psi (B n) (j n) 0) (ell (B n) (j n)) x := fun x => by
    have : HasDerivAt (Psi (B n) (j n) 0) (lm (B n) (j n) 0 * 1) x :=
      ((hasDerivAt_id' x).const_mul (lm (B n) (j n) 0)).const_add (pt (B n) 0)
    rwa [mul_one, lm_zero] at this
  have hd0 : 0 ≤ dens T B j Y n x := mul_nonneg (norm_nonneg _) (T.lam_nonneg _ _)
  rcases Nat.eq_zero_or_pos l with rfl | hl0
  · simp only [Function.iterate_zero, id_eq]
    have h1 : deriv (fun x => Psi (B n) (j n) 0 x) x = ell (B n) (j n) := (hΨ x).deriv
    rw [h1]
    change 1 / 2 * dens T B j Y n x ≤ dens T B j Y n x
    linarith
  obtain ⟨t, ht, htx⟩ := g1 x hx
  obtain ⟨Φ, ζ, hζ, hΦd, -, hΦm, e1, e2, -⟩ := g3 0 l hl0 hl.le
  have hta : t ∈ ball (0 : ℂ) a₁ := by rw [mem_ball_zero_iff]; linarith
  have ht1 : t ∈ ball (0 : ℂ) 1 := ball_subset_ball h11.le hta
  have htδ : δ ≤ ‖t‖ := by
    by_contra hcon
    push Not at hcon
    have h1 : ‖t‖ < 1 / 2 := by have := min_le_left (1 / 4 : ℝ) (d / (4 * C)); simp only [δ] at hcon; linarith
    have h2 := dist_le_div_mul_dist_of_mapsTo_ball (f := Qc T B j Y n) (c := 0) (R₁ := 1 / 2) (R₂ := C) (z := t)
      (g6.mono (ball_subset_ball (by norm_num))) (fun s hs => by
        rw [g5, mem_closedBall_zero_iff]; exact (g2 s (mem_ball_zero_iff.1 hs).le).1) (by simpa using h1)
    rw [g5, dist_zero_right, dist_zero_right, htx] at h2
    have h3 := hd' x hx
    have h4 : ‖t‖ < d / (4 * C) := hcon.trans_le (min_le_right _ _)
    rw [lt_div_iff₀ (by positivity)] at h4
    have h5 : C / (1 / 2) * ‖t‖ = ‖t‖ * (4 * C) / 2 := by ring
    linarith
  have ht0 : t ≠ 0 := norm_pos_iff.1 (hδ.trans_le htδ)
  have h1 := e2 t hta
  have h2 : |‖Φ t‖ - ‖t‖| ≤ ε := by
    have h3 := abs_norm_sub_norm_le (Φ t) (ζ * t)
    rw [norm_mul, hζ, one_mul] at h3
    have := min_le_left ε (1 / 4)
    linarith [norm_nonneg (deriv Φ t - ζ)]
  have h3 : 3 / 4 ≤ ‖deriv Φ t‖ := by
    have h4 := norm_sub_norm_le ζ (deriv Φ t)
    rw [hζ, norm_sub_rev] at h4
    have := min_le_right ε (1 / 4)
    linarith [norm_nonneg (Φ t - ζ * t)]
  obtain ⟨h4, h5, h6⟩ := hslog ‖t‖ ⟨htδ, ht⟩ _ h2
  have hΦ0 : Φ t ≠ 0 := norm_pos_iff.1 h4
  have i1 := T.isometry (Y n) (pt (B n) 0) g4.2.1 (g4.1 0) t ht1 ht0
  have i2 := T.isometry (Y n) (pt (B n) (0 + l)) g4.2.1 (g4.1 _) (Φ t) (by simpa using h5) hΦ0
  -- the chain rule
  have hχ0 : HasDerivAt (T.χ (Y n) (pt (B n) 0)) (deriv (T.χ (Y n) (pt (B n) 0)) t) t :=
    ((T.diff _ _ g4.2.1 (g4.1 0)).differentiableAt (isOpen_ball.mem_nhds ht1)).hasDerivAt
  have hχl : HasDerivAt (T.χ (Y n) (pt (B n) (0 + l))) (deriv (T.χ (Y n) (pt (B n) (0 + l))) (Φ t)) (Φ t) :=
    ((T.diff _ _ g4.2.1 (g4.1 _)).differentiableAt (isOpen_ball.mem_nhds (by simpa using h5))).hasDerivAt
  have hΦ' : HasDerivAt Φ (deriv Φ t) t := (hΦd.differentiableAt (isOpen_ball.mem_nhds hta)).hasDerivAt
  have hΨx : Psi (B n) (j n) 0 x = T.χ (Y n) (pt (B n) 0) t := by rw [← htx, Qc, Psi_PsiI (B n) g4.2.2 (S.hj n)]
  have hfl : HasDerivAt (f (c n))^[l] (deriv (f (c n))^[l] (T.χ (Y n) (pt (B n) 0) t)) (T.χ (Y n) (pt (B n) 0) t) :=
    ((diff_iter l) _).hasDerivAt
  have hcomp := hfl.comp t hχ0
  have hcomp' : HasDerivAt ((f (c n))^[l] ∘ T.χ (Y n) (pt (B n) 0)) (deriv (T.χ (Y n) (pt (B n) (0 + l))) (Φ t) * deriv Φ t) t := by
    refine (hχl.comp t hΦ').congr_of_eventuallyEq ?_
    filter_upwards [isOpen_ball.mem_nhds hta] with s hs using e1 s hs
  have hch := congrArg norm (hcomp.unique hcomp')
  rw [norm_mul, norm_mul] at hch
  have hD : HasDerivAt (fun x => (f (c n))^[l] (Psi (B n) (j n) 0 x))
      (deriv (f (c n))^[l] (T.χ (Y n) (pt (B n) 0) t) * ell (B n) (j n)) x :=
    HasDerivAt.comp (h₂ := (f (c n))^[l]) x (by rw [hΨx]; exact hfl) (hΨ x)
  rw [hD.deriv, norm_mul, dens, hΨx, e1 t hta]
  set A := ‖deriv (T.χ (Y n) (pt (B n) 0)) t‖
  set A' := ‖deriv (T.χ (Y n) (pt (B n) (0 + l))) (Φ t)‖
  set F := ‖deriv (f (c n))^[l] (T.χ (Y n) (pt (B n) 0) t)‖
  set l0 := T.lam (Y n) (T.χ (Y n) (pt (B n) 0) t)
  set l1 := T.lam (Y n) (T.χ (Y n) (pt (B n) (0 + l)) (Φ t))
  have hA : 0 < A := norm_pos_iff.2 (T.deriv_ne _ _ g4.2.1 (g4.1 0) t ht1)
  have hs1 : 0 < ‖t‖ := norm_pos_iff.2 ht0
  have q1 : 0 < ‖t‖ * Real.log (1 / ‖t‖) := mul_pos hs1 (Real.log_pos (by rw [lt_div_iff₀ hs1]; linarith))
  have q2 : 0 < ‖Φ t‖ * Real.log (1 / ‖Φ t‖) := mul_pos h4 (Real.log_pos (by rw [lt_div_iff₀ h4]; linarith))
  have h7 : 1 / 2 * (l0 * A) ≤ F * l1 * A := by
    rw [i1, show F * l1 * A = l1 * (F * A) by ring, hch, ← mul_assoc, i2, mul_one_div, div_mul_eq_mul_div, one_mul,
      div_le_div_iff₀ q1 q2]
    nlinarith
  have h8 : 1 / 2 * l0 ≤ F * l1 := le_of_mul_le_mul_right (by linarith) hA
  calc 1 / 2 * (‖ell (B n) (j n)‖ * l0) = ‖ell (B n) (j n)‖ * (1 / 2 * l0) := by ring
    _ ≤ ‖ell (B n) (j n)‖ * (F * l1) := by gcongr
    _ = _ := by ring

open MeasureTheory ENNReal in
/-- **Step 7: area.** -/
theorem area_bound {K : Set ℂ} (hK : IsCompact K) (hKΩ : K ⊆ Om 𝒰 B j Y c₃) (hfin : (Over 𝒰 B j K).Finite) :
    ∀ᶠ n in 𝒰, ∫⁻ x in K, ENNReal.ofReal (dens T B j Y n x ^ 2) ≤ ENNReal.ofReal (16 * π * hfin.toFinset.card) := by
  classical
  set N := hfin.toFinset.card
  filter_upwards [S.multiplicity hK hKΩ hfin, S.near_isometry hK hKΩ, S.ev, S.sec.sub,
    inj_compact (fun n => differentiable_GG (B n)) hK fun x hx => W0_sub (S.Om_sub_W0 (hKΩ hx))] with n g1 g2 g3 g4 g5
  set g : ℂ → ℝ≥0∞ := fun z => ENNReal.ofReal (T.lam (Y n) z ^ 2)
  set h : ℕ → ℂ → ℂ := fun l x => (f (c n))^[l] (Psi (B n) (j n) 0 x)
  have hhd : ∀ l, Differentiable ℂ (h l) := fun l => (diff_iter l).comp (differentiable_Psi (B n) 0)
  have hhi : ∀ l < p n, InjOn (h l) K := fun l hl x hx y hy hxy => FF_inj g3.2.2 (S.hj n) hl.le g5 hx hy (by
    simp only [FF]; exact congrArg _ hxy)
  have hKm := hK.measurableSet
  have him : ∀ l, MeasurableSet (h l '' K) := fun l => (hK.image (hhd l).continuous).measurableSet
  -- the total area
  have hYm : (volume : Measure ℂ) (Y n : Set ℂ) = 0 := (Y n).finite_toSet.measure_zero _
  have htot : ∫⁻ z, g z ≤ ENNReal.ofReal (4 * π * p n) := by
    have h1 : ∫⁻ z, g z = ∫⁻ z in (Y n : Set ℂ)ᶜ, g z := by
      rw [← lintegral_add_compl g (Y n).finite_toSet.measurableSet, setLIntegral_measure_zero _ _ hYm, zero_add]
    rw [h1, T.area (Y n) g3.2.1]
    refine ENNReal.ofReal_le_ofReal ?_
    have h4 : ((Y n).card : ℝ) ≤ 2 * p n := by exact_mod_cast g4.2
    have := Real.pi_pos
    nlinarith
  have hsum : ∑ l ∈ Finset.range (p n), ∫⁻ z in h l '' K, g z ≤ N * ENNReal.ofReal (4 * π * p n) := by
    calc ∑ l ∈ Finset.range (p n), ∫⁻ z in h l '' K, g z
        = ∑ l ∈ Finset.range (p n), ∫⁻ z, (h l '' K).indicator g z :=
          Finset.sum_congr rfl fun l _ => (lintegral_indicator (him l) g).symm
      _ ≤ ∫⁻ z, ∑ l ∈ Finset.range (p n), (h l '' K).indicator g z := by
          have key : ∀ s : Finset ℕ, ∑ l ∈ s, ∫⁻ z, (h l '' K).indicator g z ≤ ∫⁻ z, ∑ l ∈ s, (h l '' K).indicator g z := fun s => by
            induction s using Finset.induction_on with
            | empty => simp
            | insert i s hi ih =>
              simp only [Finset.sum_insert hi]
              exact (add_le_add_right ih _).trans (le_lintegral_add _ _)
          exact key _
      _ ≤ ∫⁻ z, N * g z := by
          refine lintegral_mono fun z => ?_
          have h1 : ∑ l ∈ Finset.range (p n), (h l '' K).indicator g z =
              ((Finset.range (p n)).filter fun l => z ∈ h l '' K).card * g z := by
            rw [← nsmul_eq_mul, ← Finset.sum_const, Finset.sum_filter]
            exact Finset.sum_congr rfl fun l _ => by rw [Set.indicator_apply]
          rw [h1]
          gcongr
          exact g1 z
      _ = N * ∫⁻ z, g z := lintegral_const_mul' _ _ (ENNReal.natCast_ne_top N)
      _ ≤ _ := by gcongr
  have hlow : ∀ l ∈ Finset.range (p n), ENNReal.ofReal (1 / 4) * ∫⁻ x in K, ENNReal.ofReal (dens T B j Y n x ^ 2) ≤
      ∫⁻ z in h l '' K, g z := fun l hl => by
    have hl := Finset.mem_range.1 hl
    rw [lintegral_image hKm (fun z _ => hhd l z) (hhi l hl), ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    refine setLIntegral_mono' hKm fun x hx => ?_
    rw [← ENNReal.ofReal_mul (by norm_num), ← ENNReal.ofReal_mul (sq_nonneg _), ← mul_pow]
    refine ENNReal.ofReal_le_ofReal ?_
    have h1 := g2 l hl x hx
    have h2 : 0 ≤ 1 / 2 * dens T B j Y n x :=
      mul_nonneg (by norm_num) (mul_nonneg (norm_nonneg _) (T.lam_nonneg _ _))
    calc 1 / 4 * dens T B j Y n x ^ 2 = (1 / 2 * dens T B j Y n x) ^ 2 := by ring
      _ ≤ _ := by gcongr
  have h1 := (Finset.sum_le_sum hlow).trans hsum
  rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul] at h1
  have hp0 : (0 : ℝ) < p n := by exact_mod_cast (show 0 < p n by have := S.hp n; omega)
  -- divide by `p/4`
  have h2 : ENNReal.ofReal (p n / 4) * ∫⁻ x in K, ENNReal.ofReal (dens T B j Y n x ^ 2) ≤
      ENNReal.ofReal (p n / 4) * ENNReal.ofReal (16 * π * N) := by
    calc _ = (p n : ℝ≥0∞) * (ENNReal.ofReal (1 / 4) * ∫⁻ x in K, ENNReal.ofReal (dens T B j Y n x ^ 2)) := by
          rw [← mul_assoc, ← ENNReal.ofReal_natCast, ← ENNReal.ofReal_mul hp0.le]; congr 2; ring
      _ ≤ _ := h1
      _ = _ := by
          rw [← ENNReal.ofReal_natCast, ← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (by positivity)]
          congr 1; ring
  exact (ENNReal.mul_le_mul_iff_right (by simpa using hp0) ENNReal.ofReal_ne_top).1 h2

end Setting

end seq

end MLC.Ident
