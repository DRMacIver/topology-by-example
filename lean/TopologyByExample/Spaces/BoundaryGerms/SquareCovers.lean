/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundaryGerms.DuplicateCovers
public import TopologyByExample.Spaces.BoundaryGerms.Partitions
public import TopologyByExample.Spaces.BoundaryGerms.Square

/-!
# The square with duplicated germs is countably metacompact

The closed Cantor embedding preserves the common closure
condition on the extra labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

theorem square_meta : CountablyMetacompactSpace Square := by
  have : GDeltaSpace Base := ⟨fun _ hc ↦ hc.isGδ⟩
  apply square.countably_metacompact
  have h := Tails.compose (P := chosen.Layer) (Y := Bits) (Z := Base) (e := chosen.forget)
    (g := edge) chosen.common continuous_edge.isClosedMap edge_injective
  exact h

end TopologyByExample.BoundaryGerms
