/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TwoRays
import Mathlib.Tactic

/-!
# The second involution of the arc approached by two rays

This file constructs the involution of the continuum `X` which interchanges the two rays and is
the map `y ↦ - twist y` on the arc `{0} × [-1, 1]`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.ZigzagPath

@[expose] public noncomputable section

/-- Two functions on the half-line give a function of the first coordinate. -/
def glue (A B : ℝ → ℝ) (x : ℝ) : ℝ :=
  if 0 < x then A (1 / x - 1) else if x < 0 then B (1 / (-x) - 1) else 0

end

public section

theorem glue_pos (A B : ℝ → ℝ) {s : ℝ} (h : 0 ≤ s) : glue A B (pos s) = A s := by
  rw [glue, ite_eq_left (pos_pos s), inv_pos_sub h]

theorem glue_neg (A B : ℝ → ℝ) {s : ℝ} (h : 0 ≤ s) : glue A B (-pos s) = B s := by
  have := pos_pos s
  rw [glue, ite_eq_right (by linarith), ite_eq_left (by linarith), neg_neg, inv_pos_sub h]

theorem glue_zero (A B : ℝ → ℝ) : glue A B 0 = 0 := by simp [glue]

private theorem tendsto_aux : Tendsto (fun x : ℝ ↦ 1 / x - 1) (𝓝[>] 0) atTop := by
  simp only [one_div]
  exact tendsto_atTop_add_const_right _ _ tendsto_inv_nhdsGT_zero

theorem continuous_glue {A B : ℝ → ℝ} (hA : Continuous A) (hB : Continuous B)
    (hA0 : Tendsto A atTop (𝓝 0)) (hB0 : Tendsto B atTop (𝓝 0)) : Continuous (glue A B) := by
  refine continuous_iff_continuousAt.2 fun x ↦ ?_
  rcases lt_trichotomy x 0 with h | rfl | h
  · refine ContinuousAt.congr (f := fun x ↦ B (1 / (-x) - 1)) ?_ ?_
    · exact hB.continuousAt.comp ((continuousAt_const.div continuousAt_id.neg
        (neg_ne_zero.2 h.ne)).sub continuousAt_const)
    · filter_upwards [Iio_mem_nhds h] with y (hy : y < 0)
      rw [glue, ite_eq_right (not_lt.2 hy.le), ite_eq_left hy]
  · refine continuousAt_iff_continuous_left'_right'.2 ⟨?_, ?_⟩
    · rw [ContinuousWithinAt, glue_zero]
      have h1 : Tendsto (fun x : ℝ ↦ 1 / (-x) - 1) (𝓝[<] 0) atTop := by
        refine tendsto_aux.comp ?_
        have := tendsto_neg_nhdsLT (a := (0 : ℝ))
        rwa [neg_zero] at this
      refine (hB0.comp h1).congr' ?_
      filter_upwards [self_mem_nhdsWithin] with y (hy : y < 0)
      rw [glue, ite_eq_right (not_lt.2 hy.le), ite_eq_left hy]; rfl
    · rw [ContinuousWithinAt, glue_zero]
      refine (hA0.comp tendsto_aux).congr' ?_
      filter_upwards [self_mem_nhdsWithin] with y (hy : 0 < y)
      rw [glue, ite_eq_left hy]; rfl
  · refine ContinuousAt.congr (f := fun x ↦ A (1 / x - 1)) ?_ ?_
    · exact hA.continuousAt.comp ((continuousAt_const.div continuousAt_id h.ne').sub
        continuousAt_const)
    · filter_upwards [Ioi_mem_nhds h] with y (hy : 0 < y)
      rw [glue, ite_eq_left hy]

private theorem continuous_twist_comp {f : ℝ → ℝ} (hf : Continuous f)
    (h : ∀ s, f s ∈ Icc (-1 : ℝ) 1) : Continuous fun s ↦ twist (f s) :=
  continuousOn_twist.comp_continuous hf h

private theorem wave_abs_mem (s : ℝ) : wave |s| ∈ Icc (-1 : ℝ) 1 := wave_mem (abs_nonneg s)

/-- If `twist a - b` tends to zero then `a + twist (-b)` tends to zero. -/
private theorem tendsto_twist {a b : ℝ → ℝ} (ha : ∀ s, a s ∈ Icc (-1 : ℝ) 1)
    (hb : ∀ s, b s ∈ Icc (-1 : ℝ) 1) (h : Tendsto (fun s ↦ twist (a s) - b s) atTop (𝓝 0)) :
    Tendsto (fun s ↦ a s + twist (-b s)) atTop (𝓝 0) := by
  have hu := isCompact_Icc.uniformContinuousOn_of_continuous continuousOn_twist
  refine Metric.tendsto_atTop.2 fun ε hε ↦ ?_
  obtain ⟨δ, hδ, h1⟩ := Metric.uniformContinuousOn_iff.1 hu ε hε
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 h δ hδ
  refine ⟨N, fun s hs ↦ ?_⟩
  have h2 := hN s hs
  have h3 := h1 (-b s) ⟨by linarith [(hb s).2], by linarith [(hb s).1]⟩ (-twist (a s))
    ⟨by linarith [(twist_mem (ha s)).2], by linarith [(twist_mem (ha s)).1]⟩ (by
      rw [dist_zero_right, Real.norm_eq_abs] at h2
      rw [Real.dist_eq]
      rwa [show -b s - -twist (a s) = twist (a s) - b s by ring])
  rw [twist_neg_twist (ha s).1, Real.dist_eq] at h3
  rw [dist_zero_right, Real.norm_eq_abs]
  rwa [show a s + twist (-b s) = twist (-b s) - -a s by ring]

/-- There is an involution of `X` which interchanges the rays and is `y ↦ - twist y` on the
arc. -/
theorem exists_involution : ∃ h : X ≃ₜ X, (∀ q, h (h q) = q) ∧
    (∀ q : X, 0 < q.val.1 → (h q).val.1 < 0) ∧ (∀ q : X, q.val.1 < 0 → 0 < (h q).val.1) ∧
    ∀ y (hy : y ∈ Icc (-1 : ℝ) 1), (h ⟨(0, y), mid_mem hy⟩).val = (0, -twist y) := by
  obtain ⟨θ, hθm, hθ0, hθ⟩ := exists_shift
  have hθs : θ.symm 0 = 0 := by rw [← hθ0, θ.symm_apply_apply, hθ0]
  have hsm : Monotone θ.symm := fun s t hst ↦ by
    by_contra! hlt
    have := hθm hlt
    rw [θ.apply_symm_apply, θ.apply_symm_apply] at this
    exact absurd hst (not_le.2 this)
  have hθp {s : ℝ} (h : 0 ≤ s) : 0 ≤ θ s := hθ0 ▸ hθm.monotone h
  have hsp {s : ℝ} (h : 0 ≤ s) : 0 ≤ θ.symm s := by
    have := hsm h
    rwa [hθs] at this
  have hθt : Tendsto θ atTop atTop := hθm.monotone.tendsto_atTop_atTop fun b ↦
    ⟨θ.symm b, (θ.apply_symm_apply b).ge⟩
  have hst : Tendsto θ.symm atTop atTop := hsm.tendsto_atTop_atTop fun b ↦
    ⟨θ b, (θ.symm_apply_apply b).ge⟩
  let ξ : ℝ → ℝ := glue (fun s ↦ -pos (θ s)) (fun s ↦ pos (θ.symm s))
  let r : ℝ → ℝ := glue (fun s ↦ twist (wave |s|) - wave |θ s|)
    (fun s ↦ wave |θ.symm s| + twist (-wave |s|))
  have hξ : Continuous ξ := by
    refine continuous_glue (continuous_pos.comp θ.continuous).neg
      (continuous_pos.comp θ.symm.continuous) ?_ (tendsto_pos.comp hst)
    have := (tendsto_pos.comp hθt).neg
    rwa [neg_zero] at this
  have ht1 : Tendsto (fun s ↦ twist (wave |s|) - wave |θ s|) atTop (𝓝 0) := by
    refine hθ.congr' ?_
    filter_upwards [eventually_ge_atTop 0] with s hs
    rw [abs_of_nonneg hs, abs_of_nonneg (hθp hs)]
  have hr : Continuous r := by
    refine continuous_glue ?_ ?_ ht1 ?_
    · exact (continuous_twist_comp (continuous_wave.comp continuous_abs) wave_abs_mem).sub
        (continuous_wave.comp θ.continuous.abs)
    · refine (continuous_wave.comp θ.symm.continuous.abs).add
        (continuous_twist_comp (continuous_wave.comp continuous_abs).neg fun s ↦ ?_)
      exact ⟨by linarith [(wave_abs_mem s).2], by linarith [(wave_abs_mem s).1]⟩
    · have h1 := (tendsto_twist (fun s ↦ wave_abs_mem s) (fun s ↦ wave_abs_mem (θ s)) ht1).comp hst
      refine h1.congr fun s ↦ ?_
      simp only [Function.comp_apply, θ.apply_symm_apply]
  let H : ℝ × ℝ → ℝ × ℝ := fun q ↦ (ξ q.1, -twist q.2 + r q.1)
  have H1 {s : ℝ} (h : 0 ≤ s) : H (pos s, wave s) = (-pos (θ s), -wave (θ s)) := by
    refine Prod.ext (show ξ (pos s) = _ from glue_pos _ _ h) ?_
    change -twist (wave s) + r (pos s) = _
    rw [show r (pos s) = _ from glue_pos _ _ h, abs_of_nonneg h, abs_of_nonneg (hθp h)]
    ring
  have H2 {s : ℝ} (h : 0 ≤ s) : H (-pos s, -wave s) = (pos (θ.symm s), wave (θ.symm s)) := by
    refine Prod.ext (show ξ (-pos s) = _ from glue_neg _ _ h) ?_
    change -twist (-wave s) + r (-pos s) = _
    rw [show r (-pos s) = _ from glue_neg _ _ h, abs_of_nonneg h, abs_of_nonneg (hsp h)]
    ring
  have H3 (y : ℝ) : H (0, y) = (0, -twist y) := by
    refine Prod.ext (show ξ 0 = _ from glue_zero _ _) ?_
    change -twist y + r 0 = _
    rw [show r 0 = _ from glue_zero _ _, add_zero]
  have hmem {q : ℝ × ℝ} (hq : q ∈ X) : H q ∈ X := by
    rcases X_cases hq with ⟨s, hs, rfl⟩ | ⟨s, hs, rfl⟩ | ⟨y, hy, rfl⟩
    · rw [H1 hs]; exact left_mem (hθp hs)
    · rw [H2 hs]; exact right_mem (hsp hs)
    · rw [H3]
      have := twist_mem hy
      exact mid_mem ⟨by linarith [this.2], by linarith [this.1]⟩
  have hinv {q : ℝ × ℝ} (hq : q ∈ X) : H (H q) = q := by
    rcases X_cases hq with ⟨s, hs, rfl⟩ | ⟨s, hs, rfl⟩ | ⟨y, hy, rfl⟩
    · rw [H1 hs, H2 (hθp hs), θ.symm_apply_apply]
    · rw [H2 hs, H1 (hsp hs), θ.apply_symm_apply]
    · rw [H3, H3, twist_neg_twist hy.1, neg_neg]
  have hcH : Continuous fun q : X ↦ H q := by
    refine (hξ.comp (continuous_fst.comp continuous_subtypeVal)).prodMk (Continuous.add ?_
      (hr.comp (continuous_fst.comp continuous_subtypeVal)))
    exact (continuousOn_twist.comp_continuous (continuous_snd.comp continuous_subtypeVal)
      fun q ↦ abs_le.1 q.property.1.2).neg
  let h' : X → X := fun q ↦ ⟨H q, hmem q.property⟩
  have hc : Continuous h' := hcH.subtype_mk _
  have hi (q : X) : h' (h' q) = q := Subtype.ext (hinv q.property)
  refine ⟨⟨⟨h', h', hi, hi⟩, hc, hc⟩, hi, fun q hq ↦ ?_, fun q hq ↦ ?_, fun y _ ↦ H3 y⟩
  · obtain ⟨s, hs, e⟩ := right_of_pos q.property hq
    change (H q.val).1 < 0
    rw [e, H1 hs]
    exact neg_neg_of_pos (pos_pos _)
  · obtain ⟨s, hs, e⟩ := right_of_pos (neg_mem q.property) (neg_pos.2 hq)
    change 0 < (H q.val).1
    rw [show q.val = (-pos s, -wave s) by rw [← neg_neg q.val, e]; rfl, H2 hs]
    exact pos_pos _

end

end TopologyByExample.OpenProblems.Resolved.ZigzagPath
