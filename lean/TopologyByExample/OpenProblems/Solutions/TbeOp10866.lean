/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.MadColumnsNoetherian

/-!
# A Noetherian sober space from a maximal almost disjoint family (TBE-OP-10866)

The witness and its properties are in `TopologyByExample.Spaces.MadColumnsNoetherian`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function TopologicalSpace
open TopologyByExample.MadColumnsNoetherian

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10866

/-- TBE-OP-10866 holds: there is a Noetherian sober space that is not radial. -/
theorem curated100Frontier10866 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10866 :=
  ⟨Pt, inferInstance, noetherianSpace, soberSpace, not_radialSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10866
