/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PeanoRecognitionEuler
public import TopologyByExample.Spaces.MengerRecognitionProperties

/-!
# First homology of the Menger curve

Every open subset of the Menger curve containing a point contains a circle.
The corresponding winding maps detect infinitely many independent classes
in degree one, in particular over the rationals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.MengerCurve

/-- The first homology group of the Menger curve is not finitely generated. -/
theorem infinite_first_homology (R : Type) [CommRing R] [Nontrivial R] :
    ¬Module.Finite R (SingularHomology R MengerCurve 1) := by
  have := dimension
  exact PolishSpaces.infinite_first_homology_of_small_circles R circles

/-- The rational homology of the curve fails the finiteness condition for
vanishing Euler characteristic. -/
theorem not_euler : ¬EulerCharacteristicZeroSpace MengerCurve := by
  have := dimension
  exact PolishSpaces.not_euler_of_small_circles circles

end TopologyByExample.MengerCurve
