/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.FiniteSupportSequences
public import Mathlib.Analysis.Convex.Contractible
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07

/-!
# A contractible metrizable meagre space (TBE-OP-10572)

The space of eventually-zero real sequences, with the topology of the countable product, is a
real topological vector space, hence contractible; it is metrizable, and it is the countable union
of the closed nowhere dense subspaces of sequences supported below a fixed index, so it is meagre
in itself.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10572

/-- TBE-OP-10572: there is a contractible metrizable space that is not of second category. -/
theorem curated100Frontier10572 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10572 :=
  ⟨FiniteSupportSequences, inferInstance, inferInstance, FiniteSupportSequences.metrizableSpace,
    FiniteSupportSequences.not_secondCategory⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10572
