/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.Theorems.HlcDimension.Main

/-!
# The dimension of hereditarily locally connected spaces (TBE-OP-1195)

The shrinking version of the covering dimension bound supplies the
required finite open refinement with the original number of indices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.HoustonAndNadlerContinua

/-- The upper bound of Levin and Tymchatyn for the dimension of a
connected separable metrizable hereditarily locally connected space. -/
theorem tymchatynSeparableMetricHlcDimAtMostOne : TymchatynSeparableMetricHlcDimAtMostOne := by
  intro X _ _ _ _ h k U hu hc
  obtain ⟨V, hv, hs, he, hn⟩ :=
    (HlcDimension.Hereditary.dim_le_one (X := X) h).out k U hu hc
  exact ⟨k, V, fun i ↦ ⟨hv i, i, hs i⟩, he, hn⟩

end TopologyByExample.OpenProblems.HoustonAndNadlerContinua
