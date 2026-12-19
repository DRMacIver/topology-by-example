/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpFanSelection
public import TopologyByExample.Theorems.FreeSelection

/-!
# Fan tightness, finite powers and selection on free groups

Menger and Rothberger selection on finite powers have parallel formulations
in terms of either Markov free group and the space of continuous real functions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

open CoverGames

/-- With finite choices this characterises countable fan tightness of the
function space, and with one choice it characterises strong fan tightness. -/
theorem freeGroups_and_fanTightness {X : Type*} [TopologicalSpace X]
    [CompletelyRegularSpace X] {r : Size} :
    (FanTightness r (PointwiseFunctionSpace X ℝ) ↔
      ∀ n : ℕ, Wins .point r .sequence (Fin n → X)) ∧
    (FanTightness r (PointwiseFunctionSpace X ℝ) ↔ Wins .point r .sequence (FreeTopGroup X)) ∧
    (FanTightness r (PointwiseFunctionSpace X ℝ) ↔
      Wins .point r .sequence (FreeAbelianTopGroup X)) := by
  rw [PointwiseFunctionSpace.fanTightness_iff_omega]
  exact ⟨omega_selection_iff_fin, FreeTopGroup.selection_iff_omega.symm,
    FreeAbelianTopGroup.selection_iff_omega.symm⟩

end TopologyByExample
