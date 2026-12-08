/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.Solutions.ParatopologicalSubmetrizable

/-!
# TBE-OP-2423: regular first-countable paratopological groups are submetrizable

We prove `RecentProgress2.ArhangelskiiFirstCountableParatopologicalSubmetrizable`
(Arhangel'skiĭ, *Recent Progress in General Topology II*, Problem 3.11(a)): every regular `T₁`
first-countable paratopological group admits a coarser metrizable topology. A regular `T₁` space
is Hausdorff, and every first-countable Hausdorff paratopological group is submetrizable: the
quasi-Roelcke uniformity is separated, countably generated and coarser than the topology (see
`TopologyByExample.OpenProblems.Solutions.ParatopologicalSubmetrizable`). This is a result of
T. Banakh and A. Ravsky (Topology Proc. 47 (2016), Theorem 6.4; Proc. Amer. Math. Soc. 145
(2017), Corollary 8).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2423

open TopologyByExample.OpenProblems

/-- **TBE-OP-2423** holds: every regular first-countable paratopological group is
submetrizable. -/
theorem proved :
    RecentProgress2.ArhangelskiiFirstCountableParatopologicalSubmetrizable := by
  intro G _ _ hG _ _ _
  exact ParatopologicalSubmetrizable.submetrizableSpace hG

end TopologyByExample.OpenProblems.Solutions.TbeOp2423
