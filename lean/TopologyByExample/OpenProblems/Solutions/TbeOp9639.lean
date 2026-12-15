/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.ParityGroup

/-!
# A radial topological group that is not normal (TBE-OP-9639)

The group `TopologyByExample.ParityGroup.E` of finitely supported `ZMod 2`-valued functions with
coordinate sum `0`, with the product topology, is a Fréchet–Urysohn (hence radial) topological
group that is not normal.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9639

/-- `TBE-OP-9639`: a radial topological group that is not normal. -/
theorem curated100Frontier9639 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9639 :=
  ⟨ParityGroup.E, inferInstance, PolishSpaces.admitsTopologicalGroupStructure_of_addGroup,
    CompactHausdorff.frechetUrysohn_radial, ParityGroup.notNormalSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9639
