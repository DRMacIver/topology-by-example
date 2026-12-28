/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolarizedInterval
public import TopologyByExample.Spaces.MoreDeletionStrategic
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# Polarized partitions on the countable-deletion refinement

The refined interval still has the polarized property and the obstruction
to selecting single members.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.PolarizedCovers

open CoverGames

open CountableDeletion

/-- The countable-deletion refinement of a σ-compact space is polarized. -/
theorem deletion {X : Type} [TopologicalSpace X] [SigmaCompactSpace X] :
    Polarized (CountableDeletion X) :=
  strategic_compact strategic_k_menger

/-- A second example is the unit interval with countable deletions. -/
theorem deletion_interval : Polarized (CountableDeletion unitInterval) ∧
    ¬ Wins .omega .one .sequence (CountableDeletion unitInterval) :=
  ⟨deletion, not_single continuousOut (fun x ↦ ⟨mk x, rfl⟩)⟩

end TopologyByExample.PolarizedCovers
