/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.Solutions.ParatopologicalSubmetrizable

/-!
# TBE-OP-0476: Every Hausdorff first-countable paratopological group is submetrizable

We prove `RecentProgress3Part2.ArhangelskiiFirstCountableHausdorffParatopGroupSubmetrizable`,
which is the Hausdorff version of Arhangel'skiĭ's Problem 3.11 (Tkachenko, *Recent Progress in
General Topology III*, Problem 8.7, p. 864; also Gruenhage, Sec. 23, p. 498). This follows
immediately from `ParatopologicalSubmetrizable.submetrizableSpace`, which formalizes the
quasi-Roelcke uniformity proof of T. Banakh and A. Ravsky (*Topology Proc.* 47 (2016), Theorem 6.4;
*Proc. Amer. Math. Soc.* 145 (2017), Corollary 8).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0476

open TopologyByExample.OpenProblems

/-- **TBE-OP-0476** holds: every Hausdorff first-countable paratopological group is
submetrizable. -/
theorem proved :
    RecentProgress3Part2.ArhangelskiiFirstCountableHausdorffParatopGroupSubmetrizable :=
  fun _ _ _ hG _ _ ↦ ParatopologicalSubmetrizable.submetrizableSpace hG

end TopologyByExample.OpenProblems.Solutions.TbeOp0476
