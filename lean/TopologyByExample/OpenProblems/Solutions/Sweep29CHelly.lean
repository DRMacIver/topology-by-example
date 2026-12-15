/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins

/-!
# Helly space modulo the double arrow is locally path connected

Helly space (the nondecreasing maps `[0, 1] → [0, 1]` with the pointwise topology) is locally arc
connected, since it is a convex subset of a locally convex space. The quotient collapsing the
embedded double arrow to a point is a quotient map, and quotients of locally path connected spaces
are locally path connected. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Sweep29CHelly

open TopologyByExample TopologyByExample.CompactHausdorff

/-- Helly space modulo the double arrow is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace HellyModDoubleArrow.Space := by
  have : LocallyInjectivelyPathConnectedSpace Helly.Space
      := Helly.locallyInjectivelyPathConnectedSpace
  have hq : Topology.IsQuotientMap
      (ClosedQuotient.quot (F := HellyModDoubleArrow.doubleArrow)) :=
    ⟨⟨rfl⟩, ClosedQuotient.quot_surjective HellyModDoubleArrow.nonempty_doubleArrow⟩
  exact hq.locallyPathConnectedSpace

end TopologyByExample.OpenProblems.Solutions.Sweep29CHelly
