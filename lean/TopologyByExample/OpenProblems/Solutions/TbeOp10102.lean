/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.SmallSetLTwo

/-!
# A KC, locally path-connected space that is not sober (TBE-OP-10102)

`ℓ²(ω₁)`, with the closed sets the whole space and the norm-closed sets supported on countably
many coordinates (`TopologyByExample.SmallSetLTwo`), is KC and locally path-connected, and not
sober.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10102

/-- `TBE-OP-10102` has a positive answer. -/
theorem curated100Frontier10102 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10102 :=
  ⟨SmallSetLTwo, inferInstance, SmallSetLTwo.kcSpace, SmallSetLTwo.locallyPathConnectedSpace,
    SmallSetLTwo.not_soberSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10102
