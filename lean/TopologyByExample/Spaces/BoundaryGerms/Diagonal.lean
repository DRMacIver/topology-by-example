/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoundaryGerms.Square
public import TopologyByExample.Theorems.BoundaryGerms.Extent
import TopologyByExample.Operators.KatetovDiagonal

/-!
# A Gδ diagonal from the projection

Equality of projections is closed and Gδ. Intersecting this
relation with the union of chart squares gives the diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

theorem gdelta_diagonal : IsGδ (diagonal Square) :=
  gdeltaDiagonal_of_local_injection square.continuous_project square.local_injection
    isClosed_diagonal.isGδ

end TopologyByExample.BoundaryGerms
