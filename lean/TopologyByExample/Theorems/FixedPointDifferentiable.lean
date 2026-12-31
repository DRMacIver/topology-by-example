/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointStrictAtlas
public import Mathlib.Geometry.Manifold.IsManifold.ExtChartAt
import Mathlib.Analysis.Calculus.ContDiff.RCLike

/-!
# Strict differentiability of changes of manifold charts

In a real differentiable manifold without boundary, the two-point
condition on coordinate changes follows from continuous differentiability.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.FixedPointIndex

open scoped Manifold

variable (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A real C¹ atlas satisfies the two-point differentiability criterion. -/
theorem strictAtlas_of_isManifold (X : Type*) [TopologicalSpace X] [ChartedSpace E X]
    [IsManifold 𝓘(ℝ, E) 1 X] : StrictAtlas (chartAt E (M := X)) := by
  refine ⟨fun x ↦ mem_chart_source E x, ?_⟩
  intro i j x hi hj
  have hs : chartAt E i x ∈ ((chartAt E i).symm.trans (chartAt E j)).source :=
    ⟨(chartAt E i).map_source hi, by
      change (chartAt E i).symm (chartAt E i x) ∈ (chartAt E j).source
      rwa [(chartAt E i).left_inv hi]⟩
  have hc := contDiffOn_ext_coord_change (I := 𝓘(ℝ, E)) (n := 1) j i
  rw [ext_coord_change_source, modelWithCornersSelf_coe, image_id] at hc
  have h : ContDiffAt ℝ 1 (chartAt E j ∘ (chartAt E i).symm) (chartAt E i x) :=
    hc.contDiffAt (((chartAt E i).symm.trans (chartAt E j)).open_source.mem_nhds hs)
  exact ⟨_, h.hasStrictFDerivAt_fderiv one_ne_zero⟩

end TopologyByExample.FixedPointIndex
