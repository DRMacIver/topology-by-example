/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.Solutions.DieudonneComplete
public import TopologyByExample.OpenProblems.Solutions.ParatopologicalSubmetrizable

/-!
# TBE-OP-2366: First-countable Tychonoff paratopological groups are Dieudonné complete

We prove `ArhangelskiiTkachenkoGroups2.FirstCountableTychonoffParatopologicalGroupDieudonneComplete`
(Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*, 2008, Open Problem 6.9.1,
p. 395). Every first-countable Hausdorff paratopological group is submetrizable by Banakh and
Ravsky's theorem (`ParatopologicalSubmetrizable`), and every submetrizable Tychonoff space is
Dieudonné complete (`DieudonneComplete.completeSpace_fineUniformSpace_of_submetrizable`).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2366

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.DieudonneComplete

/-- **TBE-OP-2366** holds: every first-countable Tychonoff paratopological group is
Dieudonné complete. -/
theorem proved :
    ArhangelskiiTkachenkoGroups2.FirstCountableTychonoffParatopologicalGroupDieudonneComplete := by
  intro G _ _ hG hT35 hFC
  have hsub : SubmetrizableSpace G := ParatopologicalSubmetrizable.submetrizableSpace hG
  exact ⟨fineUniformSpace G, toTopologicalSpace_fineUniformSpace G,
    completeSpace_fineUniformSpace_of_submetrizable G hsub⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2366
