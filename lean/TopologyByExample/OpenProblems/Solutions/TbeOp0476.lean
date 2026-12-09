/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.Solutions.ParatopologicalSubmetrizable

/-!
# TBE-OP-0476: Hausdorff first-countable paratopological groups are submetrizable

Arhangel'skiĭ's Problem 3.11, repeated by Tkachenko as Problem 8.7 of his chapter of *Recent
Progress in General Topology III*, asks whether every Hausdorff first-countable paratopological
group admits a coarser metrizable topology. T. Banakh and A. Ravsky answered yes (*Each regular
paratopological group is completely regular*, Proc. Amer. Math. Soc. 145 (2017), Theorem 4 and
Corollary 8; arXiv:1410.1504, read directly): for a Hausdorff paratopological group the
quasi-Roelcke uniformity is separated and coarser than the topology, and it is countably
generated when the group is first countable.

**This file contains no new mathematics.** The theorem is already formalized as
`TopologyByExample.OpenProblems.Solutions.ParatopologicalSubmetrizable.submetrizableSpace`
(written for TBE-OP-2423, the version of the same question for regular groups), and the proof
below is a one-line application of it.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0476

open TopologyByExample.OpenProblems

/-- **TBE-OP-0476** holds: every Hausdorff first-countable paratopological group is
submetrizable. -/
theorem proved :
    RecentProgress3Part2.ArhangelskiiFirstCountableHausdorffParatopGroupSubmetrizable := by
  intro G _ _ hG _ _
  exact ParatopologicalSubmetrizable.submetrizableSpace hG

end TopologyByExample.OpenProblems.Solutions.TbeOp0476
