/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecAspherical
public import TopologyByExample.Theorems.ArtinianDimensionEuler
import TopologyByExample.Theorems.NodecFundamental

/-!
# Integral homology of nodec spaces

Asphericity together with freeness of the fundamental groups gives
torsion-free homology. In the path connected case, finite generation
of the fundamental group suffices for finite generation of homology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X]

private theorem lifts (h : NodecSpace X) : LiftedGroups X := by
  intro x
  have := h.free_fundamentalGroup x
  exact LocallyFree.partialLifts fun H _ ↦ inferInstance

/-- Nodec spaces have torsion-free integral singular homology in all degrees. -/
theorem torsionFree_homology (h : NodecSpace X) : TorsionFreeHomologySpace X := by
  have := h.aspherical
  exact h.lifts.torsionFree

/-- A path connected nodec space with finitely generated fundamental groups
has finitely generated total homology. -/
theorem fg_homology [PathPreconnectedSpace X] [FinitelyGeneratedFundamentalGroupSpace X]
    (h : NodecSpace X) : FinitelyGeneratedHomologySpace X := by
  have := h.aspherical
  exact h.lifts.fg

/-- In a path connected nodec space, vanishing Euler characteristic forces
commutativity of the fundamental groups. -/
theorem abelian_of_euler [PathPreconnectedSpace X] [EulerCharacteristicZeroSpace X]
    (h : NodecSpace X) : AbelianFundamentalGroupSpace X := by
  have := h.aspherical
  exact abelian_of_free_of_aspherical_euler h.free_fundamentalGroup

end TopologyByExample.NodecSpace
