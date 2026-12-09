/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.Solutions.DieudonneComplete
public import TopologyByExample.OpenProblems.Solutions.ParatopologicalSubmetrizable

/-!
# TBE-OP-2007: Every Tychonoff first-countable paratopological group is Dieudonné complete

We prove `RecentProgress3Part2.ArhangelskiiTkachenkoFirstCountableTychonoffParatopDieudonneComplete`
(Tkachenko, *Recent Progress in General Topology III*, Problem 8.8, p. 864; Arhangel'skii and
Tkachenko, Problem 6.9.1). By Banakh and Ravsky's theorem (`ParatopologicalSubmetrizable`), every
first-countable Hausdorff paratopological group is submetrizable; and every submetrizable Tychonoff
space is Dieudonné complete (`DieudonneComplete.completeSpace_fineUniformSpace_of_submetrizable`).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2007

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.DieudonneComplete

/-- **TBE-OP-2007** holds: every Tychonoff first-countable paratopological group is
Dieudonné complete. -/
theorem proved :
    RecentProgress3Part2.ArhangelskiiTkachenkoFirstCountableTychonoffParatopDieudonneComplete := by
  intro G _ _ hG hT35 hFC
  have hsub : SubmetrizableSpace G := ParatopologicalSubmetrizable.submetrizableSpace hG
  exact ⟨hT35, fineUniformSpace G, toTopologicalSpace_fineUniformSpace G,
    completeSpace_fineUniformSpace_of_submetrizable G hsub⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2007
