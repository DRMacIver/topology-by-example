/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.Theorems.CompactTightPiWeight

/-!
# TBE-OP-0521

The construction and proof are in `TopologyByExample.Theorems.CompactTightPiWeight`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0521

/-- `TBE-OP-0521` holds: the Arhangel'skiĭ–Šapirovskiĭ bound for Hausdorff spaces. -/
theorem proved : EncyclopediaAndHandbook.ArhangelskiiLindelofTightnessPseudocharBound :=
  fun X _ _ ↦ card_le_two_pow X

end TopologyByExample.OpenProblems.Solutions.TbeOp0521
