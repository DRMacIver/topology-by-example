/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.Solutions.TbeOp1495

/-!
# Compact Gδ subsets of regular paratopological groups

A regular T₁ space is Hausdorff, so the dyadicity result for Hausdorff
paratopological groups applies to the regular case.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2851

/-- TBE-OP-2851 follows from the Hausdorff case of TBE-OP-1495. -/
public theorem proved : RecentProgress2.ArhangelskiiCompactGDeltaInParatopologicalGroupDyadic :=
  fun G _ _ K hG _ _ hK hGδ ↦ TbeOp1495.proved G K hG inferInstance hK hGδ

end TopologyByExample.OpenProblems.Solutions.TbeOp2851
