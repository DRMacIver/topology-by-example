/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointIsotopyChart
public import TopologyByExample.Theorems.FixedPointSupportedSpace
import Mathlib.Topology.UniformSpace.HeineCantor

/-!
# Extending compactly supported coordinate isotopies

Rescale a compact set into the unit ball to extend a coordinate
isotopy to the ambient space. Uniform continuity on the chosen
compact set gives a displacement estimate for all the extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {E X : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]
  [TietzeExtension.{0, 0} E] [MetricSpace X] {e : E → X} {K : Set E}

/-- Extend an isotopy fixed off a compactum in a chart. -/
theorem extend_compact_isotopy (he : IsOpenEmbedding e) (hk : IsCompact K)
    {F : Isotopy E} (hf : F ∈ Isotopy.supportedIn K) :
    ∃ H ∈ Isotopy.supportedIn (e '' K), ∀ t x, H.map t (e x) = e (F.map t x) := by
  obtain ⟨r, hr, hs⟩ := hk.isBounded.subset_ball_lt 0 0
  let g : E ≃ₜ E := Homeomorph.smulOfNeZero r⁻¹ (inv_ne_zero hr.ne')
  have hsub : MapsTo g K (ball 0 1) := by
    intro x hx
    apply mem_ball_zero_iff.mpr
    change ‖r⁻¹ • x‖ < 1
    rw [norm_smul, Real.norm_of_nonneg (inv_pos.mpr hr).le, inv_mul_lt_iff₀ hr, mul_one]
    exact mem_ball_zero_iff.mp (hs hx)
  have hfix (t x) (hx : x ∉ ball (0 : E) 1) : (F.conjugate g).map t x = x := by
    have h : g.symm x ∉ K := fun h ↦ hx ((g.apply_symm_apply x) ▸ hsub h)
    exact (congrArg g (hf t _ h)).trans (g.apply_symm_apply _)
  obtain ⟨H, hH, hout⟩ :=
    extend_chart_isotopy (he.comp g.symm.isOpenEmbedding) (F.conjugate g) hfix
  have heq (t x) : H.map t (e x) = e (F.map t x) := by
    have h : H.map t (e (g.symm (g x))) = e (g.symm (g (F.map t (g.symm (g x))))) := hH t (g x)
    simpa only [Homeomorph.symm_apply_apply] using h
  refine ⟨H, fun t x hx ↦ ?_, heq⟩
  by_cases hy : x ∈ range e
  · obtain ⟨y, rfl⟩ := hy
    rw [heq, hf _ _ (fun h ↦ hx (mem_image_of_mem _ h))]
  exact hout t _ fun ⟨y, _, h⟩ ↦ hy ⟨_, h⟩

/-- For a given compact support and chart, sufficiently small coordinate
motions extend with a prescribed ambient displacement bound. -/
theorem extend_small_isotopy (he : IsOpenEmbedding e) (hk : IsCompact K)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ F ∈ Isotopy.supportedIn K, (∀ t x, dist (F.map t x) x < δ) →
      ∃ H ∈ Isotopy.supportedIn (e '' K), (∀ t y, dist (H.map t y) y < ε) ∧
        ∀ t x, H.map t (e x) = e (F.map t x) := by
  obtain ⟨δ, hδ, hd⟩ := Metric.uniformContinuousOn_iff.mp
    (hk.uniformContinuousOn_of_continuous he.continuous.continuousOn) ε hε
  refine ⟨δ, hδ, fun F hf hsmall ↦ ?_⟩
  obtain ⟨H, hH, heq⟩ := extend_compact_isotopy he hk hf
  refine ⟨H, hH, fun t y ↦ ?_, heq⟩
  by_cases hy : y ∈ e '' K
  · obtain ⟨x, hx, rfl⟩ := hy
    rw [heq]
    exact hd _ (Isotopy.mapsTo_supportedIn hf _ hx) _ hx (hsmall t x)
  rw [hH _ _ hy, dist_self]
  exact hε

end TopologyByExample.FixedPointIndex
