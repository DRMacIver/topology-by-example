/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakSphere
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Tactic.TypeStar

/-!
# Weak contractibility from nullhomotopic inclusions of compact sets

Each sphere map factors through its compact image. Contracting the inclusion
of this image suffices to contract the sphere map in the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Nullhomotopies of compact inclusions supply a point and contract every sphere map. -/
theorem LocalHomotopy.weakContractible_of_null_inclusions
    (h : ∀ {K : Set X}, IsCompact K → (ContinuousMap.subtypeVal K).Nullhomotopic) :
    LocalHomotopy.WeakContractible X := by
  obtain ⟨x, -⟩ := h isCompact_empty
  refine ⟨⟨x⟩, fun _ f ↦ ?_⟩
  let g : C(_, range f) := ⟨_, f.continuous.rangeFactorization⟩
  exact (h (isCompact_range f.continuous)).comp_left g

/-- If all compact inclusions contract, the space is path connected, simply connected
and aspherical. -/
theorem homotopy_of_null_inclusions
    (h : ∀ {K : Set X}, IsCompact K → (ContinuousMap.subtypeVal K).Nullhomotopic) :
    PathConnectedSpace X ∧ SimplyConnectedSpace X ∧ AsphericalSpace X := by
  have hw := LocalHomotopy.weakContractible_of_null_inclusions h
  have hs := LocalHomotopy.simplyConnected_of_weak hw
  exact ⟨inferInstance, hs, LocalHomotopy.aspherical_of_weak hw⟩

end TopologyByExample
