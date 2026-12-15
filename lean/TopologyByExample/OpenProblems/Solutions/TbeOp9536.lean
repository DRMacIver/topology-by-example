/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.DoubledBetaNat

/-!
# An ultraconnected non-coherent space without nontrivial convergent sequences (TBE-OP-9536)

The hyperspace of finite subsets, with the upper Vietoris topology, of two copies of `βℕ` glued
along the principal ultrafilters (`TopologyByExample.DoubledBetaNat.DY`) is ultraconnected, not
coherent, and has no nontrivial convergent sequence.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9536

/-- TBE-OP-9536 has a positive answer. -/
theorem curated100Frontier9536 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9536 :=
  ⟨UpperVietorisFinite.UV DoubledBetaNat.DY, inferInstance,
    UpperVietorisFinite.ultraconnectedSpace, DoubledBetaNat.notCoherentSpace,
    DoubledBetaNat.notHasNontrivialConvergentSequence⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9536
