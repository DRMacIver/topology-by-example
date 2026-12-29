/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Finite sets of affine fixed points

All fixed points are read in one open chart. Their linear parts
are specified only on neighbourhoods of the corresponding coordinate
points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {X E F : Type} [MetricSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- In coordinates centred at x, the germ of h is the linear map A. -/
def Germ (h : X → X) (e : E → X) (x : E) (A : E →ₗ[ℝ] E) : Prop :=
  ∀ᶠ y in 𝓝 x, h (e y) = e (x + A (y - x))

/-- All fixed points belong to one chart and have affine germs there. -/
structure FiniteAffine (h : X → X) (e : E → X) (S : Set E) : Prop where
  /-- Open coordinate chart. -/
  chart : IsOpenEmbedding e
  /-- There are finitely many fixed coordinates. -/
  finite : S.Finite
  /-- Exact fixed set, including exclusion of points outside the chart. -/
  fixed : ∀ x, h x = x ↔ x ∈ e '' S
  /-- Every fixed point has an affine germ. -/
  affine : ∀ x ∈ S, ∃ A, Germ h e x A

variable {h : X → X} {e : E → X} {S : Set E}

theorem FiniteAffine.at_chart (a : FiniteAffine h e S) (x : E) :
    h (e x) = e x ↔ x ∈ S :=
  (a.fixed _).trans a.chart.injective.mem_set_image

theorem FiniteAffine.change (a : FiniteAffine h e S) (W : E ≃L[ℝ] F) :
    FiniteAffine h (e ∘ W.symm) (W '' S) where
  chart := a.chart.comp W.symm.toHomeomorph.isOpenEmbedding
  finite := a.finite.image W
  fixed x := by
    rw [a.fixed x, image_image]
    have he : (fun z ↦ (e ∘ W.symm) (W z)) = e :=
      funext fun z ↦ congrArg e (W.symm_apply_apply z)
    rw [he]
  affine := by
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨A, ha⟩ := a.affine x hx
    let B := W.toLinearEquiv.toLinearMap.comp (A.comp W.symm.toLinearEquiv.toLinearMap)
    refine ⟨B, ?_⟩
    have ht : Tendsto W.symm (𝓝 (W x)) (𝓝 x) := by
      simpa only [W.symm_apply_apply] using W.symm.continuous.tendsto (W x)
    filter_upwards [ht.eventually ha] with y hy
    change h (e (W.symm y)) = e (W.symm (W x + W (A (W.symm (y - W x)))))
    rw [hy, map_add, W.symm_apply_apply, W.symm_apply_apply, map_sub W.symm,
      W.symm_apply_apply]

end TopologyByExample.FixedPointIndex.Cancellation
