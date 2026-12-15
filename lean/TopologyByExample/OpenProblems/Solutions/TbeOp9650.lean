/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.WithGenericPoint

/-!
# A hereditarily separable space with a dispersion point that is not hereditarily Lindelöf
(TBE-OP-9650)

The witness and its properties are in `TopologyByExample.Spaces.WithGenericPoint`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.WithGenericPoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9650

/-- TBE-OP-9650 holds: there is a hereditarily separable space with a dispersion point that is
not hereditarily Lindelöf. -/
theorem curated100Frontier9650 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9650 :=
  ⟨WithGeneric OmegaOneInitialCantor, inferInstance, hasDispersionPoint,
    hereditarilySeparableSpace,
    not_hereditarilyLindelofSpace OmegaOneInitialCantor.not_lindelofSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9650
