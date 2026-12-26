/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PuncturedDoubleTests
public import TopologyByExample.Theorems.PuncturedDoubleHomology
public import TopologyByExample.Spaces.CWCircleBase

/-!
# A compact Rothberger space retaining the homology of the circle

Attach new points along the punctured neighbourhoods of the circle, with
the additional cofinite convergence to the identity in the first copy.
The coordinate projection splits the induced map on homology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample

/-- The punctured double of the circle at the identity. -/
abbrev PuncturedCircle := PuncturedDouble (1 : Circle)

namespace PuncturedCircle

/-- The first integral homology contains the first homology of the circle. -/
theorem not_trivialFirstHomology : ¬TrivialFirstHomologySpace PuncturedCircle :=
  fun h ↦ CWManifolds.circle_not_trivialFirstHomology
    (PuncturedDouble.reflects_trivialFirstHomology _ h)

/-- There is a compact T₁ space whose closed sets are detected by compact Hausdorff
subspaces, on which the second player wins the Rothberger game, with nonzero H₁. -/
theorem example_exists :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T1Space X ∧
      CompactTests.KThree X ∧ CoverGames.Wins .point .one .history X ∧
      ¬TrivialFirstHomologySpace X :=
  ⟨PuncturedCircle, inferInstance, inferInstance, inferInstance, PuncturedDouble.kThree,
    PuncturedDouble.strategic, not_trivialFirstHomology⟩

end PuncturedCircle

end TopologyByExample
