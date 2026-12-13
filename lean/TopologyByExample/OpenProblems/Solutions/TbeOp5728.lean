/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.OpenProblems.Solutions.Sweep29CComb

/-!
# TBE-OP-5728: the rigid compact comb attachment is weakly infinite-dimensional

We prove `FrontierMined.PartialMatchRigidCompactCombAttachmentHasWeaklyInfiniteDimensional`.
The space is finite-dimensional (the comb space times `[0, 1]` is a compact finite-dimensional
base, and the rigid dendrite attachment preserves finite dimension over such a base), hence
countable-dimensional, and a countable-dimensional separable metrizable space is weakly
infinite-dimensional. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5728

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5728 holds: the rigid compact comb attachment is weakly infinite-dimensional. -/
theorem proved : FrontierMined.PartialMatchRigidCompactCombAttachmentHasWeaklyInfiniteDimensional :=
  Sweep29CComb.weaklyInfiniteDimensionalSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5728
