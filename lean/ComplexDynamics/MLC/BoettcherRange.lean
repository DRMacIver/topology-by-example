/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Green
public import MLC.Koebe
public import MLC.Sides
public import Mathlib.Analysis.Complex.RemovableSingularity
public import Mathlib.Analysis.Complex.AbsMax

@[expose] public section

/-! # Normalisation and range of a Böttcher coordinate

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex

namespace MLC.ParamFacts
open MLC.FinOrb MLC.RecordWire MLC.Centers

/-! ### The Böttcher coordinate at infinity: `Centers.Ext Y` from `RecordWire.Boe Y` -/

/-- `Y w c / w → 1` at `∞`, for every `c`: `Y w / w` has a limit `l ≠ 0`, and `l = l²` by the functional equation. (`ArmWire.boe_boettcher` is the case `c ∈ M`.) -/
theorem boe_norm {Y : ℂ → ℂ → ℂ} (hY : Boe Y) (c : ℂ) : Tendsto (fun w => Y w c / w) (Bornology.cobounded ℂ) (𝓝 1) := by
  obtain ⟨r, hr, hg⟩ : ∃ r : ℝ, 1 ≤ r ∧ ∀ {w : ℂ}, r < ‖w‖ → Gr c 0 < Real.log ‖w‖ := ⟨Real.exp (Gr c 0), Real.one_le_exp (Gr_nonneg c 0), fun hw => by
    rwa [Real.lt_log_iff_exp_lt ((Real.exp_pos _).trans hw)]⟩
  have hd : ∀ w : ℂ, r < ‖w‖ → DifferentiableAt ℂ (fun w => Y w c) w := fun w hw =>
    (AnalyticAt.comp (g := fun p : ℂ × ℂ => Y p.1 p.2) (f := fun w : ℂ => (w, c)) (hY.an w c (hr.trans_lt hw) (hg hw)) (analyticAt_id.prod analyticAt_const)).differentiableAt
  have hc := norm_nonneg c
  have hdist : ∀ z, |Lp z - Gr c z| ≤ Real.log (1 + ‖c‖) := fun z => by
    have := dist_le_of_le_geometric_two_of_tendsto₀ (Gr_dist c z) (Gr_tendsto c z)
    simpa [Real.dist_eq] using this
  have hup : ∀ w : ℂ, r < ‖w‖ → max 1 ‖Y w c‖ ≤ (1 + ‖c‖) * ‖w‖ ∧ ‖w‖ ≤ (1 + ‖c‖) * max 1 ‖Y w c‖ := fun w hw => by
    have hw1 : 1 < ‖w‖ := hr.trans_lt hw
    have h1 := abs_le.1 (hdist (Y w c))
    rw [hY.gr w c hw1 (hg hw), Lp] at h1
    have hm : 0 < max 1 ‖Y w c‖ := lt_of_lt_of_le one_pos (le_max_left _ _)
    constructor
    · rw [← Real.log_le_log_iff hm (by positivity), Real.log_mul (by positivity) (by positivity)]; linarith
    · rw [← Real.log_le_log_iff (by positivity) (by positivity), Real.log_mul (by positivity) (by positivity)]; linarith
  -- the limit at `∞`
  have hlim : ∃ l : ℂ, Tendsto (fun w => Y w c / w) (Bornology.cobounded ℂ) (𝓝 l) := by
    have h1 : Tendsto (fun u : ℂ => Y u⁻¹ c * u) (𝓝[≠] 0) (𝓝 (limUnder (𝓝[≠] 0) fun u : ℂ => Y u⁻¹ c * u)) := by
      have hev : ∀ᶠ u : ℂ in 𝓝[≠] 0, u ≠ 0 ∧ r < ‖u⁻¹‖ := by
        filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds (ball_mem_nhds (0 : ℂ) (inv_pos.2 (one_pos.trans_le hr)))] with u hu hu'
        have hu0 : u ≠ 0 := hu
        refine ⟨hu0, ?_⟩
        rw [norm_inv]; exact (lt_inv_comm₀ (norm_pos_iff.2 hu0) (one_pos.trans_le hr)).1 (mem_ball_zero_iff.1 hu')
      refine Complex.tendsto_limUnder_of_differentiable_on_punctured_nhds_of_bounded_under (hev.mono fun u hu => ?_) ⟨1 + ‖c‖, ?_⟩
      · exact (DifferentiableAt.comp u (hd _ hu.2) (differentiableAt_inv hu.1)).mul differentiableAt_id
      · refine eventually_map.2 (hev.mono fun u hu => ?_)
        rw [mul_zero, sub_zero, norm_mul]
        have h2 := (le_max_right _ _).trans (hup _ hu.2).1
        have h3 := norm_pos_iff.2 hu.1
        calc _ ≤ (1 + ‖c‖) * ‖u⁻¹‖ * ‖u‖ := by gcongr
          _ = _ := by rw [norm_inv]; field_simp
    refine ⟨_, (h1.comp (tendsto_nhdsWithin_iff.2 ⟨tendsto_inv₀_cobounded, ?_⟩)).congr fun w => by simp [div_eq_mul_inv]⟩
    filter_upwards [tendsto_norm_cobounded_atTop.eventually_gt_atTop 0] with w hw using inv_ne_zero (norm_pos_iff.1 hw)
  obtain ⟨l, hl⟩ := hlim
  have hbig := fun x : ℝ => (tendsto_norm_cobounded_atTop (E := ℂ)).eventually_gt_atTop x
  have hl0 : l ≠ 0 := by
    have h1 : 1 / (1 + ‖c‖) ≤ ‖l‖ := by
      refine ge_of_tendsto hl.norm ?_
      filter_upwards [hbig r, hbig (1 + ‖c‖)] with w h1 h2
      obtain ⟨-, h3⟩ := hup w h1
      have h4 : 1 ≤ ‖Y w c‖ := by
        by_contra! h5
        rw [max_eq_left h5.le, mul_one] at h3; linarith
      rw [max_eq_right h4] at h3
      rw [norm_div, div_le_div_iff₀ (by positivity) (by linarith)]; linarith
    have h2 : 0 < 1 / (1 + ‖c‖) := by positivity
    exact norm_pos_iff.1 (h2.trans_le h1)
  have hsq : Tendsto (fun w : ℂ => w ^ 2) (Bornology.cobounded ℂ) (Bornology.cobounded ℂ) := by
    rw [← tendsto_norm_atTop_iff_cobounded]
    simp only [norm_pow]; exact (tendsto_pow_atTop two_ne_zero).comp tendsto_norm_cobounded_atTop
  have h1 : Tendsto (fun w : ℂ => (Y w c / w) ^ 2 + c * (w⁻¹) ^ 2) (Bornology.cobounded ℂ) (𝓝 (l ^ 2 + c * 0 ^ 2)) :=
    (hl.pow 2).add ((tendsto_inv₀_cobounded.pow 2).const_mul c)
  have h2 := tendsto_nhds_unique (hl.comp hsq) (h1.congr' (by
    filter_upwards [hbig r] with w hw
    have hw0 : w ≠ 0 := norm_pos_iff.1 (by linarith)
    rw [Function.comp_apply, ← hY.dyn w c (hr.trans_lt hw) (hg hw), MLC.f]; field_simp))
  have h3 : l * (l - 1) = 0 := by linear_combination -h2
  rw [sub_eq_zero.1 ((mul_eq_zero.1 h3).resolve_left hl0)] at hl
  exact hl

lemma Lp_near (c z : ℂ) : |Lp z - Gr c z| ≤ Real.log (1 + ‖c‖) := by
  have := dist_le_of_le_geometric_two_of_tendsto₀ (Gr_dist c z) (Gr_tendsto c z)
  simpa [Real.dist_eq] using this

/-- the maximum principle for `G_c` -/
lemma Gr_max {c : ℂ} {D : Set ℂ} (hD : Bornology.IsBounded D) {m : ℝ} (hm : 0 ≤ m) (h : ∀ z ∈ frontier D, Gr c z ≤ m) {z : ℂ} (hz : z ∈ closure D) : Gr c z ≤ m := by
  set L := Real.log (1 + ‖c‖)
  have hL : 0 ≤ L := Real.log_nonneg (by linarith [norm_nonneg c])
  have key : ∀ j : ℕ, 2 ^ j * Gr c z ≤ 2 ^ j * m + 2 * L := fun j => by
    have h0 : 0 ≤ 2 ^ j * m + L := by positivity
    have h1 : ‖(f c)^[j] z‖ ≤ Real.exp (2 ^ j * m + L) := by
      refine Complex.norm_le_of_forall_mem_frontier_norm_le hD ((FinOrb.differentiable_f c).iterate j).diffContOnCl (fun w hw => ?_) hz
      have h2 := (abs_le.1 (Lp_near c ((f c)^[j] w))).2
      rw [Gr_iter] at h2
      have h3 : (2 : ℝ) ^ j * Gr c w ≤ 2 ^ j * m := by have := h w hw; gcongr
      have h4 : ‖(f c)^[j] w‖ ≤ Real.exp (Lp ((f c)^[j] w)) := by
        rw [Lp, Real.exp_log (lt_of_lt_of_le one_pos (le_max_left _ _))]; exact le_max_right _ _
      exact h4.trans (Real.exp_le_exp.2 (by linarith))
    have h5 : Lp ((f c)^[j] z) ≤ 2 ^ j * m + L := by
      rw [Lp, Real.log_le_iff_le_exp (lt_of_lt_of_le one_pos (le_max_left _ _))]
      exact max_le (Real.one_le_exp h0) h1
    have h6 := (abs_le.1 (Lp_near c ((f c)^[j] z))).1
    rw [Gr_iter] at h6
    linarith
  by_contra! hlt
  obtain ⟨j, hj⟩ := pow_unbounded_of_one_lt (2 * L / (Gr c z - m)) (one_lt_two (α := ℝ))
  rw [div_lt_iff₀ (by linarith)] at hj
  have := key j; nlinarith

/-- The Green function is continuous in the dynamical plane. -/
theorem continuous_Gr_slice (c : ℂ) : Continuous (Gr c) := by
  have he : Gr c = (fun x : ℂ × ℂ => Gr x.1 x.2) ∘ (fun z : ℂ => (c, z)) := rfl
  rw [he]
  exact LitRen.Gr_joint.comp (continuous_const.prodMk continuous_id)

/-- **Every point above the critical point has a Böttcher coordinate.** The image of `Y(·, c)` is open and relatively closed in `{G_c > G_c(0)}` and contains a neighborhood of `∞`; a bounded open rest would contradict the
maximum principle for `G_c`. -/
theorem boe_surj {Y : ℂ → ℂ → ℂ} (hY : Boe Y) (c z : ℂ) (hz : Gr c 0 < Gr c z) : ∃ w : ℂ, 1 < ‖w‖ ∧ Gr c 0 < Real.log ‖w‖ ∧ Y w c = z := by
  set D : Set ℂ := {w | 1 < ‖w‖ ∧ Gr c 0 < Real.log ‖w‖}
  have hDe : D = {w | Real.exp (Gr c 0) < ‖w‖} := by
    ext w; constructor
    · rintro ⟨h1, h2⟩; exact (Real.lt_log_iff_exp_lt (one_pos.trans h1)).1 h2
    · intro h
      have h1 : Real.exp (Gr c 0) < ‖w‖ := h
      exact ⟨(Real.one_le_exp (Gr_nonneg c 0)).trans_lt h1, (Real.lt_log_iff_exp_lt ((Real.exp_pos _).trans h1)).2 h1⟩
  have hDo : IsOpen D := by rw [hDe]; exact isOpen_lt continuous_const continuous_norm
  have hd : DifferentiableOn ℂ (fun w => Y w c) D := fun w hw =>
    (AnalyticAt.comp (g := fun p : ℂ × ℂ => Y p.1 p.2) (f := fun w : ℂ => (w, c)) (hY.an w c hw.1 hw.2) (analyticAt_id.prod analyticAt_const)).differentiableAt.differentiableWithinAt
  have hi : InjOn (fun w => Y w c) D := fun w hw w' hw' h => hY.inj w w' c hw.1 hw.2 hw'.1 hw'.2 h
  set A := (fun w => Y w c) '' D
  set Ω : Set ℂ := {z | Gr c 0 < Gr c z}
  have hΩ : IsOpen Ω := isOpen_lt continuous_const (continuous_Gr_slice c)
  have hAo : IsOpen A := by
    rw [isOpen_iff_mem_nhds]
    rintro _ ⟨w, hw, rfl⟩
    have h1 : AnalyticAt ℂ (fun w => Y w c) w := hd.analyticAt (hDo.mem_nhds hw)
    have h2 := h1.hasStrictDerivAt.map_nhds_eq (Koebe.deriv_ne_zero_of_injOn hDo hd hi hw)
    rw [← h2]; exact image_mem_map (hDo.mem_nhds hw)
  have hAc : ∀ z ∈ Ω, z ∈ closure A → z ∈ A := fun z hz hcl => by
    obtain ⟨u, hu, hlim⟩ := mem_closure_iff_seq_limit.1 hcl
    choose w hw hwu using hu
    have h1 : Tendsto (fun k => ‖w k‖) atTop (𝓝 (Real.exp (Gr c z))) := by
      refine ((Real.continuous_exp.comp (continuous_Gr_slice c)).continuousAt.tendsto.comp hlim).congr fun k => ?_
      simp only [Function.comp_apply]
      rw [← hwu k, hY.gr _ _ (hw k).1 (hw k).2, Real.exp_log (by linarith [(hw k).1])]
    obtain ⟨b, hb⟩ := (isBounded_range_of_tendsto _ h1).exists_norm_le
    obtain ⟨w₀, -, φ, hφ, h2⟩ := tendsto_subseq_of_bounded (isBounded_closedBall (x := (0 : ℂ)) (r := b)) (x := w) (fun k => by
      rw [mem_closedBall_zero_iff]; simpa using hb _ ⟨k, rfl⟩)
    have h3 : ‖w₀‖ = Real.exp (Gr c z) := tendsto_nhds_unique h2.norm (h1.comp hφ.tendsto_atTop)
    have h4 : w₀ ∈ D := by rw [hDe, mem_ofPred_eq, h3]; exact Real.exp_lt_exp.2 hz
    refine ⟨w₀, h4, tendsto_nhds_unique (((hd.differentiableAt (hDo.mem_nhds h4)).continuousAt.tendsto.comp h2).congr fun k => hwu _) (hlim.comp hφ.tendsto_atTop)⟩
  have hAΩ : A ⊆ Ω := by rintro _ ⟨w, hw, rfl⟩; change Gr c 0 < Gr c (Y w c); rw [hY.gr _ _ hw.1 hw.2]; exact hw.2
  -- a neighborhood of infinity
  set r := Real.exp (Gr c 0 + Real.log (1 + ‖c‖))
  have hfar : (closedBall (0 : ℂ) r)ᶜ ⊆ A := by
    have h1 : (closedBall (0 : ℂ) r)ᶜ ⊆ Ω := fun z hz => by
      rw [mem_compl_iff, mem_closedBall_zero_iff, not_le] at hz
      have h2 := (abs_le.1 (Lp_near c z)).2
      have h3 : Real.log ‖z‖ ≤ Lp z := Real.log_le_log ((Real.exp_pos _).trans hz) (le_max_right _ _)
      have h4 := (Real.lt_log_iff_exp_lt ((Real.exp_pos _).trans hz)).2 hz
      change Gr c 0 < Gr c z; linarith
    have h2 : IsPreconnected (closedBall (0 : ℂ) r)ᶜ := (Sides.compl_closedBall 0 r).isPreconnected
    have h3 := isPreconnected_iff_subset_of_disjoint.1 h2 A (closure A)ᶜ hAo isClosed_closure.isOpen_compl (fun z hz => by
      by_cases h : z ∈ closure A
      · exact Or.inl (hAc z (h1 hz) h)
      · exact Or.inr h) (by ext z; simp only [mem_inter_iff, mem_compl_iff, mem_empty_iff_false, iff_false]; rintro ⟨-, h4, h5⟩; exact h5 (subset_closure h4))
    refine h3.resolve_right fun h4 => ?_
    have h5 := boe_norm hY c
    have h6 : Tendsto (fun w => ‖Y w c‖) (Bornology.cobounded ℂ) atTop := by
      have := h5.norm.pos_mul_atTop (by simp) (tendsto_norm_cobounded_atTop (E := ℂ))
      refine this.congr' ?_
      filter_upwards [tendsto_norm_cobounded_atTop.eventually_gt_atTop 0] with w hw
      rw [norm_div, div_mul_cancel₀ _ hw.ne']
    obtain ⟨w, h7, h8⟩ := ((h6.eventually_gt_atTop r).and (tendsto_norm_cobounded_atTop.eventually_gt_atTop (Real.exp (Gr c 0)))).exists
    have h9 : Y w c ∈ A := ⟨w, by rw [hDe]; exact h8, rfl⟩
    exact h4 (by rw [mem_compl_iff, mem_closedBall_zero_iff, not_le]; exact h7) (subset_closure h9)
  suffices h : z ∈ A by obtain ⟨w, hw, h⟩ := h; exact ⟨w, hw.1, hw.2, h⟩
  by_contra hcon
  set E := Ω ∩ (closure A)ᶜ
  have hzE : z ∈ E := ⟨hz, fun h => hcon (hAc z hz h)⟩
  have hEb : Bornology.IsBounded E := isBounded_closedBall.subset fun x hx => by
    by_contra h; exact hx.2 (subset_closure (hfar h))
  have hEo : IsOpen E := hΩ.inter isClosed_closure.isOpen_compl
  have h1 := Gr_max (c := c) hEb (Gr_nonneg c 0) (fun x hx => by
    by_contra! hx1
    have hxE : x ∉ E := by rw [hEo.frontier_eq] at hx; exact hx.2
    have hxA : x ∈ A := hAc x hx1 (by by_contra h; exact hxE ⟨hx1, h⟩)
    obtain ⟨y, hy1, hy2⟩ := mem_closure_iff.1 (frontier_subset_closure hx) A hAo hxA
    exact hy2.2 (subset_closure hy1)) (subset_closure hzE)
  exact absurd hz (not_lt.2 h1)

/-- **`Centers.Ext Y` is a consequence of `RecordWire.Boe Y`.** -/
theorem ext_of_boe {Y : ℂ → ℂ → ℂ} (h : Boe Y) : Centers.Ext Y where
  diff w c h1 h2 := (h.an w c h1 h2).differentiableAt.comp c (f := fun c => (w, c)) (by fun_prop)
  diffw w c h1 h2 := (h.an w c h1 h2).differentiableAt.comp w (f := fun w => (w, c)) (by fun_prop)
  gr := h.gr
  dyn := h.dyn
  inj := h.inj
  surj c z hz := let ⟨w, h1, _, h3⟩ := boe_surj h c z hz; ⟨w, h1, h3⟩
  norm := boe_norm h
  cont := fun p hp => (h.an p.1 p.2 hp.1 hp.2).continuousAt.continuousWithinAt

end MLC.ParamFacts
