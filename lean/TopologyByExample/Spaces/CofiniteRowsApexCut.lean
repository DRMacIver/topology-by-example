/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteRowsApex
public import TopologyByExample.Theorems.CutPoints
import TopologyByExample.Theorems.ConnectednessExtremes
import all TopologyByExample.Spaces.CofiniteRowLimits

/-!
# The common limit of the cofinite rows is a cut point

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.RowLimits.Apex

open Space

theorem hasCutPoint : HasCutPoint Apex := by
  have : SuperconnectedSpace Apex := superconnected
  have : AntiUrysohnSpace Apex := SuperconnectedSpace.antiUrysohn
  have : StronglyConnectedSpace Apex := AntiUrysohnSpace.stronglyConnected
  refine ⟨tip (), fun h ↦ ?_⟩
  obtain ⟨i, j, hne⟩ := exists_pair_ne Index
  obtain ⟨z, -, hz, hz'⟩ := h (patch {i} ∅) (patch {i}ᶜ ∅)
    (open_patch (by simp)) (open_patch (by simp)) (by
      rintro (⟨k, n⟩ | ⟨⟨⟩⟩) hx
      · exact em (k = i)
      exact (hx rfl).elim)
    ⟨row i 0, by simp, rfl⟩ ⟨row j 0, by simp, hne.symm⟩
  cases z with
  | row _ _ => exact hz' hz
  | tip _ => exact hz

end TopologyByExample.RowLimits.Apex
