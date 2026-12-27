/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionCategory
public import TopologyByExample.Spaces.LeftDeletionTopology
public import TopologyByExample.Spaces.DeletionGames
public import TopologyByExample.Theorems.RetractGames

/-!
# Finite selections for the countable rule

A continuous identity from the unrestricted countable-deletion
refinement transports the finite selection property for ω-covers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

open CoverGames

namespace Line

/-- The countable-deletion topology allows the same deletions without
the directional or closedness requirements. -/
theorem from_countable :
    Continuous (fun x : CountableDeletion ℝ ↦ (⟨x.out⟩ : Line countable)) := by
  refine continuous_def.mpr fun U hu ↦ CountableDeletion.isOpenIff.mpr fun x hx ↦ ?_
  obtain ⟨V, hv, hx', F, hf, hs⟩ := open_iff.mp hu ⟨x.out⟩ hx
  exact ⟨V, hv, hx', F, hf.small, fun y hy h ↦ hs (show (⟨y.out⟩ : Line countable) ∈
    val ⁻¹' (V \ F) from ⟨hy, h⟩)⟩

theorem omega_menger : Wins .omega .fin .sequence (Line countable) :=
  CountableDeletion.omegaMenger.omega_image from_countable fun x ↦
    ⟨CountableDeletion.mk x.val, rfl⟩

end Line

end TopologyByExample.LeftDeletion
