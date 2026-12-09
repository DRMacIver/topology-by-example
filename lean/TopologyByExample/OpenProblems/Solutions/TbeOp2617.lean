/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2616

/-!
# Regular countably compact spaces with a continuous weak selection are weakly orderable

Problem TBE-OP-2617 (Gutev, *Recent Progress in General Topology III*, Problem 3.10, regular
case) asks whether every regular `T₁` countably compact space with a continuous weak selection is
weakly orderable. A regular `T₁` space is Hausdorff, so this is a special case of TBE-OP-2616,
Motooka's theorem (K. Motooka, *Weak selections and countable compactness*, Topology Proc. 53
(2019), Thm 1.5; his Thm 1.6 even gives suborderability in the regular case).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2617

open TopologyByExample.OpenProblems

/-- TBE-OP-2617 has a positive answer. -/
theorem proved : RecentProgress3Part2.ArticoCountablyCompactRegularWeakSelectionWeaklyOrderable :=
  by
  intro X _ _ _ _ h
  exact TbeOp2616.isWeaklyOrderable_of_countablyCompact h

end TopologyByExample.OpenProblems.Solutions.TbeOp2617
