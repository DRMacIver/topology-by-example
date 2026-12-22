/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitPoleData

/-!
# The two-pole extension of a finite discrete space is aspherical

The result for spaces in the lowest universe carries over along a homeomorphism with `Fin n`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

/-- The two-pole extension of a nonempty finite discrete space is aspherical. -/
theorem TwoPoleExtension.asphericalSpace_of_finite_discrete {X : Type*} [TopologicalSpace X]
    [Finite X] [DiscreteTopology X] [Nonempty X] : AsphericalSpace (TwoPoleExtension X) := by
  let e : X ≃ₜ Fin (Nat.card X) := (Finite.equivFin X).toHomeomorphOfDiscrete
  have : Nonempty (Fin (Nat.card X)) := Nonempty.map e ‹_›
  exact (Homeomorph.asphericalSpace_iff (TwoPoleExtension.congr e)).mpr
    FinitePoset.Extended.Poles.graph

end TopologyByExample
