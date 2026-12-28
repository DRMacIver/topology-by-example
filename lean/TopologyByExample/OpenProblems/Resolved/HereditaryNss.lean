/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1
import TopologyByExample.OpenProblems.Resolved.RecentProgress3Part1Part03
import TopologyByExample.Theorems.HereditaryNss.Reduction
import TopologyByExample.Theorems.HereditaryNss.Essential

/-!
# Hereditary local minimality in connected locally compact groups

The approximation by compact kernels for Problem 0322 and the local
minimality test give the NSS conclusion of Problem 2436.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions

open Set Topology Filter Function

open RecentProgress3Part1 TbeOp0322 HereditaryNss

/-- Problem 7.49 of Dikranjan and Megrelishvili (TBE-OP-2436).
A locally compact connected Hausdorff group all of whose subgroups are
locally minimal has no small subgroups. -/
theorem tbeOp2436 : LocallyCompactConnectedAllSubgroupsLocallyMinimalIsLie := by
  intro G _ _ _ _ _ _ h
  have ht : AllTest G := all_of_rigid fun D ↦ rigid_of_minimal (h D).2.2
  have hk : Kernels G := by
    intro U hu
    obtain ⟨K, hn, hc, hs, V, hv, h₁, hm⟩ := exists_nss_kernel weighted U hu
    exact ⟨K, hn, hc, hs, V, hv.mem_nhds h₁, fun H hh ↦ SetLike.ext' (hm H hh)⟩
  obtain ⟨U, hu, hs⟩ := small_of_tests ht hk
  obtain ⟨V, hv, ho, h₁⟩ := mem_nhds_iff.mp hu
  exact ⟨V, ho, h₁, fun H hh ↦ by rw [hs H (hh.trans hv)]; rfl⟩

end TopologyByExample.OpenProblems.Solutions
