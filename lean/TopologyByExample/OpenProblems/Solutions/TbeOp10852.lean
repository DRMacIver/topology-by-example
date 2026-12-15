/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.SecondCountableSubmetrizable

/-!
# Second countable functionally Hausdorff spaces are submetrizable (TBE-OP-10852)

Every second countable functionally Hausdorff space is submetrizable
(`TopologyByExample.submetrizableSpace_of_secondCountableTopology_of_functionallyHausdorffSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10852

/-- `TBE-OP-10852` has a negative answer: every second countable functionally Hausdorff space is
submetrizable. -/
theorem not_curated100Frontier10852 :
    ¬TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10852 := by
  rintro ⟨X, _, hF, hS, hN⟩
  exact hN submetrizableSpace_of_secondCountableTopology_of_functionallyHausdorffSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp10852
