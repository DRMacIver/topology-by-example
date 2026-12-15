/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.CantorPlusCofinitePoint

/-!
# A totally path-disconnected fixed-point space with non-unique sequential limits (TBE-OP-10992)

The Cantor set with one extra point whose neighbourhoods are the cofinite sets
(`TopologyByExample.CantorPlusCofinitePoint`) is `T₁`, totally path-disconnected and has the
fixed-point property, and its sequential limits are not unique.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10992

/-- `TBE-OP-10992` has a positive answer. -/
theorem curated100Frontier10992 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10992 :=
  ⟨CantorPlusCofinitePoint, inferInstance, inferInstance, inferInstance,
    CantorPlusCofinitePoint.not_uniqueSequentialLimitsSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10992
