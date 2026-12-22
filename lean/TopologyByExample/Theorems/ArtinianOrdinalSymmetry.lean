/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianComponentOrdinals
public import TopologyByExample.Theorems.ArtinianEqualComponents

/-!
# Symmetries of forests of identical ordinals

The common order type of the components supplies a rigid model.
Homeomorphisms permute the components freely, which constrains fixed
points and stabilizers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Topology
open Ordinal

namespace TopologyByExample.ArtinianSpace

open RigidChainProduct

universe u

variable {X : Type u} [TopologicalSpace X] [ArtinianSpace X] [T0Space X]
  [ExtremallyDisconnected X] [CompletelyNormalSpace X]

section Connected

variable [HomeomorphismFixedPointProperty X]

/-- Local finiteness forces all components to have type ω. -/
theorem connected_of_omega [LocallyFiniteSpace X] (hn : ¬HasClosedPoint X) :
    PreconnectedSpace X := by
  have := alexandrov (X := X)
  exact HomeoGroups.connected_of_equal_components (component_omega hn)

/-- Local countability and countable compactness force type ω₁. -/
theorem connected_of_omega_one [LocallyCountableSpace X] [CountablyCompactSpace X]
    (hn : ¬HasClosedPoint X) : PreconnectedSpace X := by
  have := alexandrov (X := X)
  exact HomeoGroups.connected_of_equal_components (component_omega_one hn)

end Connected

variable [AbelianHomeomorphismGroup X]

omit [T0Space X] [ExtremallyDisconnected X] [CompletelyNormalSpace X] in
private theorem trivial_of_ordinal {a : Ordinal.{u}} (he : ¬IsEmpty X)
    (h : ∀ x : X, Nonempty (LowerOrdinal a ≃ₜ connectedComponent x)) :
    ¬Stabilizers X := by
  have := alexandrov (X := X)
  have := not_isEmpty_iff.mp he
  have := scattered (X := LowerOrdinal a)
  have := HereditarilyConnectedSpace.rigid_of_scattered (X := LowerOrdinal a)
  exact HomeoGroups.trivial_of_equal_components h

/-- An abelian group acting on copies of ω has trivial point stabilizers. -/
theorem trivial_of_omega [LocallyFiniteSpace X] (he : ¬IsEmpty X) (hn : ¬HasClosedPoint X) :
    ¬Stabilizers X :=
  trivial_of_ordinal he (component_omega hn)

/-- An abelian group acting on copies of ω₁ has trivial point stabilizers. -/
theorem trivial_of_omega_one [LocallyCountableSpace X] [CountablyCompactSpace X]
    (he : ¬IsEmpty X) (hn : ¬HasClosedPoint X) : ¬Stabilizers X :=
  trivial_of_ordinal he (component_omega_one hn)

end TopologyByExample.ArtinianSpace
