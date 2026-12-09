/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0201.Construction

/-!
# Existence of a `⁺`-Ramsey MAD family in ZFC (TBE-OP-0548)

This is the same question as TBE-OP-0201, stated for trees that need not be closed under initial
segments. It follows from the same theorem of O. Guzmán-González (Israel J. Math. 229 (2019)):
a tree given by its levels is first pruned to the part closed under initial segments, which keeps
every successor set positive. The development is in the directory `Solutions/TbeOp0201/`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0548

open TbeOp0201

/-- **Guzmán-González.** There is, in ZFC, a MAD family such that every tree whose successor sets
are positive has a branch with positive range. -/
theorem proved : RecentProgress3Part2.HrusakPlusRamseyMadFamilyZfc := by
  obtain ⟨𝒜, hmad, hR⟩ := exists_mad_plusRamsey
  exact hrusak0548_of hmad hR

end TopologyByExample.OpenProblems.Solutions.TbeOp0548
