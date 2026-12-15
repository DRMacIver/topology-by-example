/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.MadSequentialNoetherian

/-!
# A Noetherian sequential space that is not Fréchet–Urysohn (TBE-OP-10891)

The witness and its properties are in `TopologyByExample.Spaces.MadSequentialNoetherian`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.MadSequentialNoetherian

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10891

/-- `TBE-OP-10891`: there is a Noetherian sequential space that is not Fréchet–Urysohn. -/
theorem curated100Frontier10891 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10891 :=
  ⟨Pt, inferInstance, noetherianSpace, sequentialSpace, not_frechetUrysohnSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10891
