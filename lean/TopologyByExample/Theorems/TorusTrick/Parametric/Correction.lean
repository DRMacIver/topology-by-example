/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusTrick.Parametric.Reachability
import TopologyByExample.Theorems.TorusTrick.Parametric.Squeeze
import TopologyByExample.Theorems.FixedPointIsotopyChart
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.Linarith

/-!
# Correcting an isotopy at a sink without changing the fixed set

First localize the isotopy. At the final time the localization fixes a
neighbourhood of the chart centre. Squeeze the half ball into this
neighbourhood before applying the localization. The resulting correction
realizes the same germs throughout and preserves strict contraction at
the final time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.TorusTrick

variable {X : Type} [MetricSpace X] {e : E → X}

private theorem eq_iff_zero (he : IsOpenEmbedding e) {x y : E} (h : ‖y‖ ≤ ‖x‖ / 2) :
    e y = e x ↔ x = 0 := by
  rw [he.injective.eq_iff]
  constructor
  · rintro rfl
    exact norm_le_zero_iff.mp (by linarith)
  · rintro rfl
    rw [norm_zero, zero_div] at h
    exact norm_le_zero_iff.mp h

/-- Localize at a sink with at least twofold contraction on a coordinate ball.
The final correction leaves the entire fixed set unchanged. -/
theorem sink_correction_unit (he : IsOpenEmbedding e) (G : Isotopy X)
    (hG : ∀ t, G.map t (e 0) = e 0) (h₁ : G.map 1 =ᶠ[𝓝 (e 0)] id)
    (f : X ≃ₜ X) (hf : ∀ x, ‖x‖ < 1 → ∃ y, f (e x) = e y ∧ ‖y‖ ≤ ‖x‖ / 2) :
    ∃ D ∈ Isotopy.supportedIn (e '' ball 0 1),
      (∃ W, IsOpen W ∧ e 0 ∈ W ∧ ∀ t x, x ∈ W → D.map t x = G.map t x) ∧
      ∀ x, D.map 1 (f x) = x ↔ f x = x := by
  obtain ⟨J, hJ, hj⟩ := localizes_unit he G hG
  have hi : {x : E | J.map 1 (e x) = e x} ∈ 𝓝 0 := by
    filter_upwards [he.continuous.continuousAt.preimage_mem_nhds (hj.and h₁)] with x hx
    exact (hx.1 1).trans hx.2
  obtain ⟨A, hA, ha, hn, hm⟩ := radial_squeeze hi
  obtain ⟨F, heq, hF⟩ := extend_chart_isotopy he A hA
  have hs : F.trans J ∈ Isotopy.supportedIn (e '' ball 0 1) :=
    Isotopy.trans_mem_supportedIn hF hJ
  refine ⟨F.trans J, hs, ?_, ?_⟩
  · obtain ⟨W, hw, ho, h₀⟩ :=
      _root_.mem_nhds_iff.mp (hj.and (he.image_mem_nhds.mpr ha))
    refine ⟨W, ho, h₀, ?_⟩
    intro t x hx
    obtain ⟨h, y, hy, rfl⟩ := hw hx
    change J.map t (F.map t (e y)) = G.map t (e y)
    rw [heq, hy t, h t]
  intro z
  by_cases hz : z ∈ e '' ball 0 1
  · obtain ⟨x, hx, rfl⟩ := hz
    have hx' := mem_ball_zero_iff.mp hx
    obtain ⟨y, hy, hxy⟩ := hf x hx'
    have hfix : J.map 1 (e (A.map 1 y)) = e (A.map 1 y) := hm y (by linarith)
    change J.map 1 (F.map 1 (f (e x))) = e x ↔ f (e x) = e x
    rw [hy, heq, hfix, eq_iff_zero he ((hn 1 y).trans hxy), eq_iff_zero he hxy]
  exact ⟨fun h ↦ ((F.trans J).map 1).injective (h.trans (hs 1 z hz).symm),
    fun h ↦ by rw [h, hs 1 z hz]⟩

/-- At a half-scale sink, a centre-fixing isotopy whose final germ is the identity
can be realized near the sink inside any prescribed chart ball. The result can be
postcomposed with the given homeomorphism without gaining or losing fixed points. -/
theorem sink_correction (he : IsOpenEmbedding e) (G : Isotopy X)
    (hG : ∀ t, G.map t (e 0) = e 0) (h₁ : G.map 1 =ᶠ[𝓝 (e 0)] id)
    (f : X ≃ₜ X) {r : ℝ} (hr : 0 < r)
    (hf : ∀ x, ‖x‖ ≤ r → f (e x) = e ((1 / 2 : ℝ) • x)) :
    ∃ D : Isotopy X, D ∈ Isotopy.supportedIn (e '' ball 0 r) ∧
      (∃ W, IsOpen W ∧ e 0 ∈ W ∧ ∀ t x, x ∈ W → D.map t x = G.map t x) ∧
      ∀ x, D.map 1 (f x) = x ↔ f x = x := by
  let d : E ≃ₜ E := Homeomorph.smulOfNeZero r hr.ne'
  have h₀ : (e ∘ d) 0 = e 0 := congrArg e (smul_zero r)
  have hn (x : E) (hx : ‖x‖ < 1) : ‖d x‖ < r := by
    change ‖r • x‖ < r
    rw [norm_smul, Real.norm_of_nonneg hr.le]
    exact mul_lt_of_lt_one_right hr hx
  have hd (x : E) (hx : ‖x‖ < 1) :
      ∃ y, f ((e ∘ d) x) = (e ∘ d) y ∧ ‖y‖ ≤ ‖x‖ / 2 := by
    refine ⟨(1 / 2 : ℝ) • x, ?_, ?_⟩
    · rw [Function.comp_apply, hf _ (hn x hx).le, Function.comp_apply]
      exact congrArg e (smul_comm (1 / 2 : ℝ) r x)
    rw [norm_smul, Real.norm_of_nonneg (by norm_num : (0 : ℝ) ≤ 1 / 2)]
    linarith
  obtain ⟨D, hs, h, hfix⟩ := sink_correction_unit (he.comp d.isOpenEmbedding) G
    (by rwa [h₀]) (by rwa [h₀]) f hd
  rw [h₀] at h
  refine ⟨D, fun t x hx ↦ hs t x ?_, h, hfix⟩
  rintro ⟨y, hy, rfl⟩
  exact hx ⟨d y, mem_ball_zero_iff.mpr (hn y (mem_ball_zero_iff.mp hy)), rfl⟩

assert_standard_axioms sink_correction

end TopologyByExample.FixedPointIndex.TorusTrick
