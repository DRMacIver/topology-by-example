/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EscapingMoreBaire
public import TopologyByExample.Theorems.EscapingMoreCompactTests
public import TopologyByExample.Theorems.EscapingMoreCharacter
public import TopologyByExample.Spaces.EscapingMoreCompleteTests
public import TopologyByExample.Spaces.EscapingMoreDiscrete
public import TopologyByExample.Spaces.EscapingMoreDispersion
public import TopologyByExample.Spaces.EscapingMoreExtent
public import TopologyByExample.Spaces.EscapingMoreGroups
public import TopologyByExample.Spaces.EscapingMoreLines
public import TopologyByExample.Theorems.EscapingMoreLocalCountable
public import TopologyByExample.Theorems.EscapingMoreOrderPaths
public import TopologyByExample.Spaces.EscapingMoreToronto

/-!
# Further applications to escaping trace extensions

The component comparison excludes local orderability in the presence of
a nonconstant path. The diagonal comparison detects Čech completeness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Topology

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem not_orderable (h : ¬TotallyPathDisconnectedSpace X) :
    ¬LocallyOrderableSpace M.Space := by
  intro ho
  apply h
  apply M.totally_path_iff.mp
  exact IsolatedSequences.ordered_paths (M.isolated.symm ▸ M.integers_dense)

variable [T2Space X] [CompletelyRegularSpace X]

theorem cech (ha : M.Adapted) (h : ∃ G : ℕ → Set (Set X), IsCompleteDevelopment G) :
    CechCompleteSpace M.Space := by
  have : CompletelyRegularSpace M.Space := M.regular_of_adapted ha
  have := M.complete_iff.mpr h
  exact OpenClusters.cech_complete Develop.diagonal

theorem not_cech [Develop.Developable X] (ha : M.Adapted)
    (h : ¬∃ G : ℕ → Set (Set X), IsCompleteDevelopment G) :
    ¬CechCompleteSpace M.Space :=
  fun hc ↦ M.not_diagonal ha h ((M.develops_iff_cech ha).1.mpr hc)

end TopologyByExample.EscapingTraces.Data
