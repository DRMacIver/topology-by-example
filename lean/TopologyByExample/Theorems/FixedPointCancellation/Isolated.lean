/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Finite
public import TopologyByExample.Theorems.FixedPointCancellation.Regular
import TopologyByExample.Theorems.FixedPointCancellation.Inverse

/-!
# Isolated affine fixed points are regular

Injectivity excludes nonzero kernel vectors. A fixed direction of
the linear part would give other fixed points arbitrarily close.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {X E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {e : E → X} {h : X → X} {x : E} {S : Set E} {A : E →ₗ[ℝ] E}

theorem Germ.centred (hg : Germ h e x A) :
    ∀ᶠ y in 𝓝 0, h (e (x + y)) = e (x + A y) := by
  have ht : Tendsto (fun y ↦ x + y) (𝓝 0) (𝓝 x) := by
    have hc : Continuous fun y ↦ x + y := by fun_prop
    simpa only [add_zero] using hc.tendsto (0 : E)
  filter_upwards [ht.eventually hg] with y hy
  rwa [add_sub_cancel_left] at hy

theorem Germ.fixed (hg : Germ h e x A) : h (e x) = e x := by
  simpa only [add_zero, map_zero] using hg.centred.self_of_nhds

omit [NormedSpace ℝ E] in
theorem finite_away (hf : S.Finite) (x : E) : ∀ᶠ y in 𝓝 x, y ∈ S → y = x := by
  have h := (hf.sdiff (t := {x})).isClosed.isOpen_compl
  filter_upwards [h.mem_nhds (show x ∈ (S \ {x})ᶜ from fun h ↦ h.2 rfl)] with y hy
  exact fun h ↦ by_contra fun hn ↦ hy ⟨h, hn⟩

/-- The linear part of an isolated affine fixed point of a homeomorphism
is regular. -/
theorem FiniteAffine.regular [MetricSpace X] {h : X ≃ₜ X} (a : FiniteAffine h e S)
    (hg : Germ h e x A) : Regular A := by
  have hi : Function.Injective A := by
    apply injective_of_germ
    filter_upwards [hg.centred] with y hy
    intro he
    rw [he, add_zero, ← hg.fixed] at hy
    exact add_eq_left.mp (a.chart.injective (h.injective hy))
  have hj : Function.Injective ((LinearMap.id - A) : E →ₗ[ℝ] E) := by
    apply injective_of_germ
    have ht : Tendsto (fun y ↦ x + y) (𝓝 0) (𝓝 x) := by
      have hc : Continuous fun y ↦ x + y := by fun_prop
      simpa only [add_zero] using hc.tendsto (0 : E)
    filter_upwards [hg.centred, ht.eventually (finite_away a.finite x)] with y hy hy'
    intro he
    have he' : A y = y := (sub_eq_zero.mp he).symm
    rw [he'] at hy
    exact add_eq_left.mp (hy' ((a.at_chart _).mp hy))
  refine ⟨fun y hy ↦ hi (hy.trans (map_zero _).symm), fun y hy ↦ hj ?_⟩
  rw [map_zero, LinearMap.sub_apply, LinearMap.id_apply, hy, sub_self]

end TopologyByExample.FixedPointIndex.Cancellation
