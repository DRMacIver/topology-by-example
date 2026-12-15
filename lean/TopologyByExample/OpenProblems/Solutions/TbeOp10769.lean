/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.KnasterKuratowskiSheets

/-!
# A biconnected realcompact space that is not Baire (TBE-OP-10769)

The union of the rationally tilted sheets over the Knaster–Kuratowski fan
(`TopologyByExample.KnasterKuratowskiSheets.Sheets`) is biconnected and realcompact but not a
Baire space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10769

open TopologyByExample.KnasterKuratowskiSheets

/-- TBE-OP-10769 has a positive answer: the union of the rationally tilted sheets over the
Knaster–Kuratowski fan is biconnected and realcompact, but not a Baire space. -/
theorem curated100Frontier10769 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10769 :=
  ⟨Sheets, inferInstance, biconnectedSpace, realcompactSpace, not_baireSpace⟩


end TopologyByExample.OpenProblems.Solutions.TbeOp10769
