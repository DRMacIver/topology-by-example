/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.UpperSetFinsetReal

/-!
# A ccc metacompact space that is not Lindelöf (TBE-OP-10520)

The nonempty finite sets of reals with the upper set topology of inclusion
(`TopologyByExample.UpperSetFinsetReal.Space`) satisfy the countable chain condition and are
metacompact but not Lindelöf.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10520

open TopologyByExample.UpperSetFinsetReal

/-- TBE-OP-10520 has a positive answer. -/
theorem curated100Frontier10520 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10520 :=
  ⟨Space, inferInstance, ccc, metacompactSpace, not_lindelofSpace⟩


end TopologyByExample.OpenProblems.Solutions.TbeOp10520
