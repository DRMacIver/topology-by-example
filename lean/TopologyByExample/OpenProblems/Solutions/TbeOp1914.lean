/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.Solutions.DieudonneComplete

/-!
# TBE-OP-1914: Locally Dieudonné-complete topological groups are Dieudonné-complete

We prove `ArhangelskiiTkachenkoGroups1.At322LocallyDieudonneCompleteGroupDieudonneComplete`,
Open Problem 3.2.2 of Arhangel'skii and Tkachenko (*Topological Groups and Related Structures*,
2008, p. 151): every locally Dieudonné-complete Hausdorff topological group is Dieudonné-complete.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1914

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.DieudonneComplete

/-- **TBE-OP-1914** holds: every locally Dieudonné-complete Hausdorff topological group is
Dieudonné-complete. -/
theorem proved :
    ArhangelskiiTkachenkoGroups1.At322LocallyDieudonneCompleteGroupDieudonneComplete := by
  intro G _ _ hG hT2 hloc
  have hCR : CompletelyRegularSpace G :=
    CompletelyRegularSpace.of_exists_uniformSpace ⟨IsTopologicalGroup.rightUniformSpace G, rfl⟩
  have hT35 : T35Space G := ⟨⟩
  obtain ⟨U, hUo, h1U, _, u₀, hu₀, hComp₀⟩ := hloc (1 : G)
  exact ⟨hT35, fineUniformSpace G, toTopologicalSpace_fineUniformSpace G,
    completeSpace_fineUniformSpace_of_locally_dieudonne_group G ⟨U, hUo, h1U, u₀, hu₀, hComp₀⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1914
