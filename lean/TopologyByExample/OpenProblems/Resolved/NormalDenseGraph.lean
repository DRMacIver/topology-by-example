/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.FranklinRajagopalanSums
import TopologyByExample.Theorems.DenseGraphNormal

/-!
# Normality of the dense graph

The dense graph over a normal space is normal. The dense graph of the Franklin–Rajagopalan
space is separable and locally connected, and it contains that space as a closed subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.NormalDenseGraph

open DenseGraph

/-- The dense graph of the Franklin–Rajagopalan space answers TBE-OP-11663. -/
public theorem op11663 : FrontierMined.GeneralObstructionRowMUA11663 := by
  have he := isClosedEmbedding_v (S := selected FranklinRajagopalan)
  exact ⟨onDense FranklinRajagopalan, inferInstance, inferInstance, DenseGraph.normalSpace,
    fun _ ↦ FranklinRajagopalan.not_perfectlyNormalSpace he.isInducing.perfectlyNormalSpace,
    inferInstance, inferInstance, fun _ ↦ FranklinRajagopalan.not_lindelofSpace
      ⟨by rw [he.isInducing.isLindelof_iff, image_univ]; exact he.isClosed_range.isLindelof⟩⟩

end TopologyByExample.OpenProblems.Resolved.NormalDenseGraph
