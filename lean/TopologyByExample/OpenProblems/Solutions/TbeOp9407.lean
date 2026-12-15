/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.Spaces.FanCantorDeletion

/-!
# A dispersion point without nontrivial convergent sequences, not strongly connected (TBE-OP-9407)

The space `TopologyByExample.FanCantorDeletion.Pt` has a dispersion point and no nontrivial
convergent sequence, and it is not strongly connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9407

open FanCantorDeletion in
/-- TBE-OP-9407: there is a space with a dispersion point and no nontrivial convergent sequence
that is not strongly connected. -/
theorem curated100Frontier9407 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9407 :=
  ⟨Pt, inferInstance, hasDispersionPoint, not_hasNontrivialConvergentSequence,
    not_stronglyConnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9407
