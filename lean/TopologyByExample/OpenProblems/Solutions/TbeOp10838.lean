/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.UltrafilterLayers
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces

/-!
# A core-compact semiregular space that is not locally compact (TBE-OP-10838)

`TopologyByExample.UltrafilterLayers X` is a core-compact space `X` with countably many
layers of ultrafilters on `X` added.

Applied to the core-compact but not locally compact Hofmann–Lawson space, `Z` is core-compact,
semiregular, and not locally compact, since local compactness passes to closed subspaces.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10838

/-- `TBE-OP-10838` has a positive answer, witnessed by the layered Hofmann–Lawson space. -/
theorem curated100Frontier10838 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10838 :=
  ⟨UltrafilterLayers HofmannLawsonSpace, inferInstance, UltrafilterLayers.coreCompactSpace,
    UltrafilterLayers.semiregularSpace,
    UltrafilterLayers.not_locallyCompactSpace HofmannLawsonSpace.not_locallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10838
