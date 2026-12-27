/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps

/-!
# Induced maps at the image basepoint

The map induced by a homotopy equivalence is bijective at every basepoint.
These lemmas keep the induced homomorphism at the actual image point, so
they can be applied directly to a composition of inclusions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- The map induced on fundamental groups by a composite. -/
theorem fundamentalGroup_map_comp (f : C(X, Y)) (g : C(Y, Z)) (x : X) :
    FundamentalGroup.map (g.comp f) x =
      (FundamentalGroup.map g (f x)).comp (FundamentalGroup.map f x) := by
  apply MonoidHom.ext
  rintro ⟨p⟩
  exact Quotient.inductionOn p fun _ ↦ rfl

/-- The map on fundamental groups of a homotopy equivalence is bijective. -/
theorem bijective_fundamentalGroup_map_of_homotopyEquiv
    (e : ContinuousMap.HomotopyEquiv X Y) (x : X) :
    Function.Bijective (FundamentalGroup.map e.toFun x) := by
  let u := FundamentalGroupoid.mk x
  let h := (FundamentalGroupoidFunctor.equivOfHomotopyEquiv e).fullyFaithfulFunctor.homEquiv
    (X := u) (Y := u)
  exact (CategoryTheory.End.homEquiv.trans (h.trans CategoryTheory.End.homEquiv.symm)).bijective

end TopologyByExample
