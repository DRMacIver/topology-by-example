/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.ThinGrid

/-!
# A `P`-space of cardinality `𝔠` that is not radial (TBE-OP-10008)

The grid `ω₁ × ω₁` with an apex whose neighbourhoods have small complements, together with
continuum many isolated points (`TopologyByExample.ThinGrid.Space`), is a `P`-space of cardinality
`𝔠` that is not radial.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10008

open ThinGrid in
/-- TBE-OP-10008 has a positive answer: the grid `ω₁ × ω₁` with an apex whose neighbourhoods have
small complements, together with continuum many isolated points, is a `P`-space of cardinality
`𝔠` that is not radial. -/
theorem curated100Frontier10008 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10008 :=
  ⟨Space, inferInstance, card, pSpace, notRadial⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10008
