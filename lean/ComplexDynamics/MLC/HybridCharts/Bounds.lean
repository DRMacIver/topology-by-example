/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.HybridCharts.Paths

@[expose] public section

/-! # HybridCharts, Bounds

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

namespace MLC
namespace HC

section
open Set Filter Topology Metric Asymptotics Polynomial

/-- The bounds of [Jas26a, Proposition 6.1] for a restriction `f_c^p : E → V` about a non-degenerate continuum `K₀`, with
`z₁ = f_c^p(0)`: `E` contains the closed `b diam K₀`-neighborhood of `K₀`, and `diam V ≤ D diam K₀`. The bound
`mod (V ∖ E) ≥ m₀` of the paper is used in Section 8.1 only through [Jas26a, Lemma 6.5], which turns it into the last field,
`E ⊆ φ(D_θ)` with `θ = 1 - e^{-2π/m₀}/8`, for the Riemann map `φ` of `V` with `φ(0) = z₁`. -/
structure Bd (b D θ : ℝ) (z₁ : ℂ) (K₀ E V : Set ℂ) : Prop where
  pos : 0 < diam K₀
  inner : ∀ k ∈ K₀, closedBall k (b * diam K₀) ⊆ E
  outer : ∀ x ∈ V, ∀ x' ∈ V, dist x x' ≤ D * diam K₀
  well : ∃ φ, Unif φ V z₁ ∧ E ⊆ φ '' closedBall 0 θ

lemma second_coef {p : ℕ} (hp : 1 ≤ p) {c : ℂ} {ψ φ : ℂ → ℂ} {E V : Set ℂ} {z₁ : ℂ} (hψ : Unif ψ E 0) (hφ : Unif φ V z₁)
    (h : ∀ t ∈ ball (0 : ℂ) 1, (f c)^[p] (ψ t) = φ (t ^ 2)) : deriv φ 0 = A p c * deriv ψ 0 ^ 2 := by
  have h0 : (0 : ℂ) ∈ ball (0 : ℂ) 1 := mem_ball_self one_pos
  have hdψ := (hψ.diff.differentiableAt (ball_mem_nhds 0 one_pos)).hasDerivAt
  have hdφ := (hφ.diff.differentiableAt (ball_mem_nhds 0 one_pos)).hasDerivAt
  have t1 : Tendsto (fun t : ℂ => (ψ t / t) ^ 2) (𝓝[≠] 0) (𝓝 (deriv ψ 0 ^ 2)) := by
    refine ((hasDerivAt_iff_tendsto_slope.1 hdψ).pow 2).congr fun t => ?_
    rw [slope_def_field, hψ.zero, sub_zero, sub_zero]
  have t2 : Tendsto (fun z : ℂ => ((f c)^[p] z - (f c)^[p] 0) / z ^ 2) (𝓝[≠] 0) (𝓝 (A p c)) := by
    have h1 := (iter_expand hp c).trans_isLittleO (g := fun z : ℂ => z ^ 3) (k := fun z : ℂ => z ^ 2)
      (isLittleO_pow_pow (by norm_num))
    have h2 := (h1.mono (nhdsWithin_le_nhds (s := {0}ᶜ))).tendsto_div_nhds_zero
    have h3 := h2.add_const (A p c)
    rw [zero_add] at h3
    refine h3.congr' ?_
    filter_upwards [self_mem_nhdsWithin] with z hz
    have hz' : z ≠ 0 := hz
    field_simp; ring
  have hψ0 : Tendsto ψ (𝓝[≠] 0) (𝓝[≠] 0) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have := hdψ.continuousAt.tendsto; rw [hψ.zero] at this; exact this.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds (ball_mem_nhds (0 : ℂ) one_pos)] with t ht ht1 he
      exact ht (hψ.inj ht1 h0 (by rw [he, hψ.zero]))
  have hsq : Tendsto (fun t : ℂ => t ^ 2) (𝓝[≠] 0) (𝓝[≠] 0) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have := (continuous_pow 2 (M := ℂ)).tendsto 0
      rw [zero_pow two_ne_zero] at this; exact this.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with t ht using pow_ne_zero 2 ht
  have t3 : Tendsto (fun t : ℂ => (φ (t ^ 2) - φ 0) / t ^ 2) (𝓝[≠] 0) (𝓝 (deriv φ 0)) := by
    refine ((hasDerivAt_iff_tendsto_slope.1 hdφ).comp hsq).congr fun t => ?_
    simp only [Function.comp_apply, slope_def_field, sub_zero]
  refine tendsto_nhds_unique t3 (((t2.comp hψ0).mul t1).congr' ?_)
  filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds (ball_mem_nhds (0 : ℂ) one_pos), hψ0.eventually self_mem_nhdsWithin]
    with t ht ht1 hψt
  have ht' : t ≠ 0 := ht
  have hψt' : ψ t ≠ 0 := hψt
  have e0 : (f c)^[p] 0 = φ 0 := by have := h 0 h0; rwa [hψ.zero, zero_pow two_ne_zero] at this
  rw [Function.comp_apply, h t ht1, e0]
  field_simp

/-- If a disk about `ψ(0)` lies in the image, the derivative of a Riemann map is at least its radius. -/
lemma le_deriv {ψ : ℂ → ℂ} {E : Set ℂ} {a : ℂ} (hψ : Unif ψ E a) {r : ℝ} (hr : 0 < r) (h : ball a r ⊆ E) :
    r ≤ ‖deriv ψ 0‖ := by
  obtain ⟨χ, hχ, hm, hl, hrr⟩ := hψ.exists_inv
  have h0 : (0 : ℂ) ∈ ball (0 : ℂ) 1 := mem_ball_self one_pos
  have hχa : χ a = 0 := by rw [← hψ.zero]; exact hl 0 h0
  have ha : a ∈ ball a r := mem_ball_self hr
  have h1 := Complex.norm_deriv_le_div_of_mapsTo_ball (R₂ := 1) (hχ.mono h) (fun z hz => by
    rw [hχa]; exact ball_subset_closedBall (hm (h hz))) hr
  have hdχ : HasDerivAt χ (deriv χ a) (ψ 0) := by
    rw [hψ.zero]
    exact ((hχ.mono h).differentiableAt (isOpen_ball.mem_nhds ha)).hasDerivAt
  have h2 := (hdχ.comp 0 (hψ.diff.differentiableAt (ball_mem_nhds 0 one_pos)).hasDerivAt).unique
    ((hasDerivAt_id (0 : ℂ)).congr_of_eventuallyEq (by
      filter_upwards [ball_mem_nhds (0 : ℂ) one_pos] with t ht using hl t ht))
  have h3 : ‖deriv χ a‖ * ‖deriv ψ 0‖ = 1 := by rw [← norm_mul, h2, norm_one]
  rw [le_div_iff₀ hr] at h1
  have := norm_nonneg (deriv ψ 0)
  nlinarith [norm_nonneg (deriv χ a)]

/-- **[Jas26a, (8.1), (8.2)]**: the Riemann maps of a pair with the bounds of Proposition 6.1, in the `A`-coordinate, lie
in `Box`, with constants that do not depend on the copy. -/
lemma to_box {p : ℕ} (hp : 1 ≤ p) {c : ℂ} {E V K₀ : Set ℂ} {b D θ : ℝ} (hb : 0 < b) (h : Adm p c E V)
    (h0 : 0 ∈ K₀) (h1 : (f c)^[p] 0 ∈ K₀) (hB : Bd b D θ ((f c)^[p] 0) K₀ E V) :
    A p c ≠ 0 ∧ ∃ s ∈ Box (D ^ 2 / b ^ 2) (b ^ 2 / D ^ 2) θ, src s = pre (A p c)⁻¹ E ∧ tgt s = pre (A p c)⁻¹ V ∧
      EqOn (G s) (Ret p c) (src s) := by
  have hq := h.ql
  obtain ⟨⟨ψ, φ, hψ, hφ, hψφ⟩, -, -⟩ := hq
  set d := diam K₀ with hd
  have hd0 : 0 < d := hB.pos
  have hEV := h.ql.subset
  have h0E := h.ql.zero_mem
  have h00 : (0 : ℂ) ∈ ball (0 : ℂ) 1 := mem_ball_self one_pos
  have hbd : 0 < b * d := by positivity
  have l1 := le_deriv hψ hbd (ball_subset_closedBall.trans (hB.inner 0 h0))
  have l2 := le_deriv hφ hbd ((ball_subset_closedBall.trans (hB.inner _ h1)).trans hEV)
  have hψm : ∀ t ∈ ball (0 : ℂ) 1, ψ t ∈ E := fun t ht => by rw [← hψ.image]; exact mem_image_of_mem _ ht
  have hφm : ∀ t ∈ ball (0 : ℂ) 1, φ t ∈ V := fun t ht => by rw [← hφ.image]; exact mem_image_of_mem _ ht
  have u1 := Complex.norm_deriv_le_div_of_mapsTo_ball (R₂ := D * d) hψ.diff (fun t ht =>
    mem_closedBall.2 (hB.outer _ (hEV (hψm t ht)) _ (hEV (hψm 0 h00)))) one_pos
  have u2 := Complex.norm_deriv_le_div_of_mapsTo_ball (R₂ := D * d) hφ.diff (fun t ht =>
    mem_closedBall.2 (hB.outer _ (hφm t ht) _ (hφm 0 h00))) one_pos
  rw [div_one] at u1 u2
  have hD : 0 < D := by
    have := hbd.trans_le (l1.trans u1); exact pos_of_mul_pos_left this hd0.le
  have hsc := second_coef hp hψ hφ hψφ
  have hsc' : ‖deriv φ 0‖ = ‖A p c‖ * ‖deriv ψ 0‖ ^ 2 := by rw [hsc, norm_mul, norm_pow]
  have hA : A p c ≠ 0 := fun hA => by
    rw [hA, norm_zero, zero_mul] at hsc'; linarith
  have hA0 : 0 < ‖A p c‖ := norm_pos_iff.2 hA
  have a1 : ‖A p c‖ * d ≤ D / b ^ 2 := by
    have : ‖A p c‖ * (b * d) ^ 2 ≤ D * d := by
      calc _ ≤ ‖A p c‖ * ‖deriv ψ 0‖ ^ 2 := by gcongr
        _ ≤ D * d := hsc' ▸ u2
    rw [le_div_iff₀ (by positivity)]
    have h3 : ‖A p c‖ * d * b ^ 2 * d ≤ D * d := by calc _ = ‖A p c‖ * (b * d) ^ 2 := by ring
      _ ≤ _ := this
    exact le_of_mul_le_mul_right h3 hd0
  have a2 : b / D ^ 2 ≤ ‖A p c‖ * d := by
    have : b * d ≤ ‖A p c‖ * (D * d) ^ 2 := by
      calc _ ≤ ‖A p c‖ * ‖deriv ψ 0‖ ^ 2 := hsc' ▸ l2
        _ ≤ _ := by gcongr
    rw [div_le_iff₀ (by positivity)]
    have h3 : b * d ≤ ‖A p c‖ * d * D ^ 2 * d := this.trans_eq (by ring)
    exact le_of_mul_le_mul_right h3 hd0
  have hAi : (A p c)⁻¹ ≠ 0 := inv_ne_zero hA
  have hψ' := Unif.sc hAi hψ
  have hφ' := Unif.sc hAi hφ
  rw [mul_zero] at hψ'
  simp only [inv_inv] at hψ' hφ'
  have hbound : ∀ x ∈ V, ‖A p c * x‖ ≤ D ^ 2 / b ^ 2 := fun x hx => by
    have h3 := hB.outer x hx 0 (hEV h0E)
    rw [dist_zero_right] at h3
    rw [norm_mul]
    calc _ ≤ ‖A p c‖ * (D * d) := by gcongr
      _ = ‖A p c‖ * d * D := by ring
      _ ≤ D / b ^ 2 * D := by gcongr
      _ = _ := by ring
  obtain ⟨a, ha, hae⟩ := exists_ev hψ'.diff fun t ht => hbound _ (hEV (hψm t ht))
  obtain ⟨a', ha', hae'⟩ := exists_ev hφ'.diff fun t ht => hbound _ (hφm t ht)
  have hda : a 1 = A p c * deriv ψ 0 := by
    refine (ev_deriv ha).unique ?_
    refine ((hψ.diff.differentiableAt (ball_mem_nhds 0 one_pos)).hasDerivAt.const_mul (A p c)).congr_of_eventuallyEq ?_
    filter_upwards [ball_mem_nhds (0 : ℂ) one_pos] with t ht using (hae t ht).symm
  have hda' : a' 1 = A p c * deriv φ 0 := by
    refine (ev_deriv ha').unique ?_
    refine ((hφ.diff.differentiableAt (ball_mem_nhds 0 one_pos)).hasDerivAt.const_mul (A p c)).congr_of_eventuallyEq ?_
    filter_upwards [ball_mem_nhds (0 : ℂ) one_pos] with t ht using (hae' t ht).symm
  have hbox : ((a, a') : Co) ∈ Box (D ^ 2 / b ^ 2) (b ^ 2 / D ^ 2) θ := by
    refine ⟨fun n => ⟨ha n, ha' n⟩, ?_, ?_, ?_, ?_, ?_, fun t ht => ?_, fun t ht => ?_⟩
    · have := hae 0 h00; rw [hψ.zero, mul_zero, ev_zero] at this; exact this.symm
    · simp only [hda, norm_mul]
      calc b ^ 2 / D ^ 2 = b / D ^ 2 * b := by ring
        _ ≤ ‖A p c‖ * d * b := by gcongr
        _ = ‖A p c‖ * (b * d) := by ring
        _ ≤ _ := by gcongr
    · simp only [hda, hda', hsc]; ring
    · exact hψ'.inj.congr fun t ht => hae t ht
    · exact hφ'.inj.congr fun t ht => hae' t ht
    · -- the source is well inside the target
      obtain ⟨φ₁, hφ₁, hE⟩ := hB.well
      obtain ⟨χ, hχ, hm, hl, hr⟩ := hφ.exists_inv
      obtain ⟨u, hu, hue⟩ := hE (hψm t ht)
      have hθu : ‖u‖ ≤ θ := mem_closedBall_zero_iff.1 hu
      by_cases hu1 : ‖u‖ < 1
      · have hm1 : MapsTo φ₁ (ball 0 1) V := fun t ht => by rw [← hφ₁.image]; exact mem_image_of_mem _ ht
        have hS := Complex.norm_le_norm_of_mapsTo_ball (f := χ ∘ φ₁) (hχ.comp hφ₁.diff hm1)
          (fun z hz => ball_subset_closedBall (hm (hm1 hz)))
          (by rw [Function.comp_apply, hφ₁.zero, ← hφ.zero]; exact hl 0 h00) hu1
        rw [Function.comp_apply, hue] at hS
        have hχm := hm (hEV (hψm t ht))
        refine ⟨χ (ψ t), mem_closedBall_zero_iff.2 (hS.trans hθu), ?_⟩
        change ev a t = ev a' _
        rw [← hae t ht, ← hae' _ hχm, hr _ (hEV (hψm t ht))]
      · have hχm := hm (hEV (hψm t ht))
        refine ⟨χ (ψ t), mem_closedBall_zero_iff.2 ?_, ?_⟩
        · exact (mem_ball_zero_iff.1 hχm).le.trans ((not_lt.1 hu1).trans hθu)
        · change ev a t = ev a' _
          rw [← hae t ht, ← hae' _ hχm, hr _ (hEV (hψm t ht))]
    · change ‖ev a' t‖ ≤ _
      rw [← hae' t ht]; exact hbound _ (hφm t ht)
  refine ⟨hA, _, hbox, ?_, ?_, ?_⟩
  · rw [← hψ'.image]; exact (image_congr fun t ht => hae t ht).symm
  · rw [← hφ'.image]; exact (image_congr fun t ht => hae' t ht).symm
  · rintro _ ⟨t, ht, rfl⟩
    rw [G_ev hbox ht]
    change ev a' _ = Ret p c (ev a t)
    rw [← hae t ht, ← hae' _ (sq_mem_ball ht), Ret_apply, mul_div_cancel_left₀ _ hA, hψφ t ht]

/-! ## Charts -/

section
variable {y : M} {U Q T : Set ℂ} {W : Set (Tan U)} {Ψ : Tan U → ℂ}

/-- Compact connected subsets of the continued source stay in it for nearby maps. -/
lemma Eqn.cs_lower (E : Eqn y U Q T W Ψ) {h₀ : Tan U} {C : Set ℂ} (hC : IsCompact C) (hCp : IsPreconnected C)
    (h0 : (0 : ℂ) ∈ C) (hCs : C ⊆ cs (fn h₀) U Q) : ∀ᶠ h in 𝓝 h₀, C ⊆ cs (fn h) U Q := by
  have hCU : C ⊆ U := fun z hz => (cs_subset _ _ _ (hCs hz)).1
  have hcont : ContinuousOn (fn h₀) C := (fn_diff h₀).2.mono (hCU.trans subset_closure)
  obtain ⟨ε, hε, hεQ⟩ := (hC.image_of_continuousOn hcont).exists_thickening_subset_open E.openQ (by
    rintro _ ⟨z, hz, rfl⟩; exact (cs_subset _ _ _ (hCs hz)).2)
  filter_upwards [ball_mem_nhds h₀ hε] with h hh
  refine hCp.subset_connectedComponentIn h0 fun z hz => ⟨hCU hz, hεQ ?_⟩
  refine mem_thickening_iff.2 ⟨_, mem_image_of_mem _ hz, ?_⟩
  rw [dist_eq_norm]
  rw [mem_ball, dist_eq_norm] at hh
  exact (fn_sub_le h h₀ (subset_closure (hCU hz))).trans_lt hh

/-- A compact subset of a disk lies in a compact connected one, the image of a closed disk, with room. -/
lemma exists_exhaust {ψ : ℂ → ℂ} {E K : Set ℂ} {a : ℂ} (h : Unif ψ E a) (hK : IsCompact K) (hKE : K ⊆ E) :
    ∃ O C : Set ℂ, IsOpen O ∧ IsCompact C ∧ IsPreconnected C ∧ IsPreconnected O ∧ a ∈ O ∧ K ⊆ O ∧ O ⊆ C ∧ C ⊆ E := by
  obtain ⟨χ, hχ, hm, hl, hr⟩ := h.exists_inv
  obtain ⟨ρ, hρ, hρ1, hKρ⟩ : ∃ ρ : ℝ, 0 < ρ ∧ ρ < 1 ∧ ∀ z ∈ K, ‖χ z‖ < ρ := by
    rcases K.eq_empty_or_nonempty with he | hne
    · exact ⟨1 / 2, by norm_num, by norm_num, by simp [he]⟩
    · obtain ⟨z, hz, hmax⟩ := hK.exists_isMaxOn hne ((hχ.continuousOn.mono hKE).norm)
      have h1 : ‖χ z‖ < 1 := mem_ball_zero_iff.1 (hm (hKE hz))
      have h2 := norm_nonneg (χ z)
      exact ⟨(1 + ‖χ z‖) / 2, by linarith, by linarith, fun w hw => by have := isMaxOn_iff.1 hmax w hw; linarith⟩
  have hsub : closedBall (0 : ℂ) ρ ⊆ ball 0 1 := closedBall_subset_ball hρ1
  have hcont := h.diff.continuousOn.mono hsub
  refine ⟨ψ '' ball 0 ρ, ψ '' closedBall 0 ρ, ?_, (isCompact_closedBall _ _).image_of_continuousOn hcont,
    (convex_closedBall _ _).isPreconnected.image _ hcont,
    (convex_ball _ _).isPreconnected.image _ (hcont.mono ball_subset_closedBall), ⟨0, mem_ball_self hρ, h.zero⟩,
    fun z hz => ⟨χ z, mem_ball_zero_iff.2 (hKρ z hz), hr z (hKE hz)⟩, image_mono ball_subset_closedBall, ?_⟩
  · rw [isOpen_iff_mem_nhds]
    rintro _ ⟨t, ht, rfl⟩
    have ht1 := hsub (ball_subset_closedBall ht)
    have h1 := Koebe.deriv_ne_zero_of_injOn isOpen_ball h.diff h.inj ht1
    rw [← (h.diff.analyticAt (isOpen_ball.mem_nhds ht1)).hasStrictDerivAt.map_nhds_eq h1]
    exact image_mem_map (isOpen_ball.mem_nhds ht)
  · rw [← h.image]; exact image_mono hsub

end

/-- A chart of [Jas26a, Section 8.3], centered at the map `G s₀` of a pair `s₀` of class `y`. `Up` is `𝒰⁺`. -/
structure Chart (y : M) (b M' δ θ : ℝ) where
  s₀ : Co
  U : Set ℂ
  Up : Set ℂ
  Q : Set ℂ
  T : Set ℂ
  W : Set (Tan U)
  Ψ : Tan U → ℂ
  h₀ : Tan U
  r : ℝ
  E : Eqn y U Q T W Ψ
  box : s₀ ∈ Box M' δ θ
  cls : Cls y (G s₀) (src s₀)
  r_pos : 0 < r
  ballW : closedBall h₀ r ⊆ W
  center : ∀ z ∈ closure U, fn h₀ z = G s₀ z
  openUp : IsOpen Up
  compUp : IsCompact (closure Up)
  UUp : closure U ⊆ Up
  Upsrc : closure Up ⊆ src s₀
  Upthick : closure Up ⊆ thickening (b / 2 * diam (Kf (G s₀) (src s₀))) (Kf (G s₀) (src s₀))
  nz : ∀ h ∈ closedBall h₀ r, fn h 0 ≠ 0 ∧ fn h 0 ∈ cs (fn h) U Q

lemma diam_pos_of {g : ℂ → ℂ} {U' V' : Set ℂ} (hq : QL g U' V') (h0 : 0 ∈ Kf g U') (hz : g 0 ≠ 0) : 0 < diam (Kf g U') := by
  have := dist_le_diam_of_mem hq.isCompact_Kf.isBounded (Kf_maps h0) h0
  rw [dist_zero_right] at this
  exact (norm_pos_iff.2 hz).trans_le this

end

end HC
end MLC
