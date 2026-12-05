/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneChainCharts
public import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.Topology.ContinuousMap.Basic
/-!
# Approximating interval traversals by ambient plane charts

The previously constructed traversal chart realizes any continuous interval
map as the horizontal part of an embedded arc with an arbitrarily small
vertical displacement. Composing with an ambient chart preserves this uniform
approximation, by uniform continuity on a fixed compact rectangle.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval
open TopologyByExample.PseudoArcChains

namespace TopologyByExample.ArcLike

/-- Extend the real coordinate of an interval map constantly beyond its endpoints. -/
def intervalExtension (f : C(I, I)) : C(ℝ, ℝ) where
  toFun := IccExtend zero_le_one (fun t ↦ (f t : ℝ))
  continuous_toFun := (continuous_subtypeVal.comp f.continuous).Icc_extend'

/-- The extension agrees with the interval map on its domain. -/
theorem intervalExtension_apply (f : C(I, I)) (t : I) :
    intervalExtension f t = (f t : ℝ) :=
  IccExtend_val zero_le_one (fun s : I ↦ (f s : ℝ)) t

/-- A traversal followed by an ambient plane chart can be uniformly approximated
by another chart. -/
theorem exists_approximating_plane_chart (H : (ℝ × ℝ) ≃ₜ (ℝ × ℝ)) (f : C(I, I))
    {ε : ℝ} (hε : 0 < ε) : ∃ G : (ℝ × ℝ) ≃ₜ (ℝ × ℝ),
      ∀ t : I, dist (G ((t : ℝ), 0)) (H ((f t : ℝ), 0)) < ε := by
  let K : Set (ℝ × ℝ) := Icc 0 1 ×ˢ Icc (-1) 1
  have hK : IsCompact K := isCompact_Icc.prod isCompact_Icc
  obtain ⟨δ, hδ, hcontrol⟩ := Metric.uniformContinuousOn_iff.mp
    (hK.uniformContinuousOn_of_continuous H.continuous.continuousOn) ε hε
  let α : ℝ := min (δ / 2) (1 / 2)
  have hα : 0 < α := lt_min (half_pos hδ) (by norm_num)
  have hαδ : α < δ := (min_le_left _ _).trans_lt (half_lt_self hδ)
  have hαone : α ≤ 1 := (min_le_right _ _).trans (by norm_num)
  let p := intervalExtension f
  let G := (traversalChart p p.continuous α hα.ne').trans H
  refine ⟨G, fun t ↦ ?_⟩
  have hdiff : |(t : ℝ) - f t| ≤ 1 := by
    apply abs_le.mpr
    constructor <;> linarith [t.property.1, t.property.2, (f t).property.1, (f t).property.2]
  have hsmall : |α * ((t : ℝ) - f t)| ≤ α := by
    rw [abs_mul, abs_of_pos hα]
    exact (mul_le_mul_of_nonneg_left hdiff hα.le).trans_eq (mul_one α)
  have hmem : ((f t : ℝ), α * ((t : ℝ) - f t)) ∈ K := by
    refine ⟨(f t).property, ?_⟩
    exact abs_le.mp (hsmall.trans hαone)
  have hmem' : ((f t : ℝ), (0 : ℝ)) ∈ K := ⟨(f t).property, by norm_num⟩
  have hdist : dist ((f t : ℝ), α * ((t : ℝ) - f t)) ((f t : ℝ), (0 : ℝ)) < δ := by
    simpa only [Prod.dist_eq, dist_self, Real.dist_eq, sub_zero,
      max_eq_right (abs_nonneg (α * ((t : ℝ) - f t)))]
      using hsmall.trans_lt hαδ
  have hc := hcontrol _ hmem _ hmem' hdist
  simpa only [G, Homeomorph.trans_apply, traversalChart_axis,
    p, intervalExtension_apply] using hc

end TopologyByExample.ArcLike
