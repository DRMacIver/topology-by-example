/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Spaces.ThinDeletedReal

/-!
# The real line with thin sets removable (TBE-OP-8834)

The witness and its properties are in `TopologyByExample.Spaces.ThinDeletedReal`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace
open TopologyByExample.ThinDeletedReal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8834

/-- TBE-OP-8834 holds: there is a hereditarily separable space with no nontrivial convergent
sequence that is not σ-compact. -/
theorem curated100Frontier8834 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8834 :=
  ⟨Space, inferInstance, hereditarilySeparable, not_hasNontrivialConvergentSequence,
    not_sigmaCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8834
