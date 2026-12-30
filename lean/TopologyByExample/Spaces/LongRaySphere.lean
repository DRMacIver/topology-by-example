/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts

/-!
# Four-dimensional charts on the product of the three-sphere with the long ray

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LongRaySphere

noncomputable section

open LocalModels

theorem chart (x : ThreeSphere × LongRay) : ModelAt true x 4 := by
  have hc : At x.1 (EuclideanSpace ℝ (Fin 3)) :=
    At.pull threeSphereHomeomorphEuclSphere3.isOpenEmbedding (from_charts _)
  exact (hc.change (coords 3)).prod (long_ray.out x.2)

theorem fixed : Fixed true (ThreeSphere × LongRay) := ⟨4, chart⟩

end

end TopologyByExample.LongRaySphere
