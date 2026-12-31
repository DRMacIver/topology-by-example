/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Triangulation.Motion
public import TopologyByExample.Theorems.ManifoldIsotopyBound
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The Euler obstruction for triangulated closed manifolds

Lefschetz theory applied to a motion gives Euler characteristic
zero in dimension three. Combined with the results in the other
dimensions, this gives the exact Euler obstruction in every dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Topology TopologyByExample.FixedPointIndex

namespace TopologyByExample.PL

variable {X : Type*} [TopologicalSpace X]

namespace FinitelyTriangulable

/-- Every finitely triangulable three-manifold without boundary has
Euler characteristic zero. -/
theorem eulerCharacteristicZero_of_three (hT : FinitelyTriangulable X)
    (h : ∀ x : X, LocalModels.At x (Fin 3 → ℝ)) : EulerCharacteristicZeroSpace X := by
  have := hT.compactSpace
  have := hT.cwComplexSpace
  obtain ⟨F, hf⟩ := hT.motion_of_three h
  exact eulerCharacteristicZero_of_motion _ F.homotopic (hf 1 zero_lt_one)

/-- For a connected closed triangulated manifold, vanishing of the Euler
characteristic is equivalent to the existence of a fixed-point-free
homeomorphism isotopic to the identity. -/
theorem isotopy_iff_eulerCharacteristicZero [ConnectedSpace X]
    (hT : FinitelyTriangulable X) {d : ℕ} (h : ∀ x : X, LocalModels.At x (Fin d → ℝ)) :
    (∃ F : Isotopy X, ∀ x, F.map 1 x ≠ x) ↔ EulerCharacteristicZeroSpace X := by
  have := hT.compactSpace
  have := hT.cwComplexSpace
  by_cases hd : d = 3
  · subst d
    obtain ⟨F, hf⟩ := hT.motion_of_three h
    exact iff_of_true ⟨F, hf 1 zero_lt_one⟩ (hT.eulerCharacteristicZero_of_three h)
  exact isotopy_iff_eulerCharacteristicZero_of_ne_three hd h

/-- A connected homogeneous space with a finite triangulation and
Euler characteristic zero admits a fixed-point-free homeomorphism. -/
theorem not_homeomorphismFixedPointProperty_of_homogeneous [PreconnectedSpace X]
    [EulerCharacteristicZeroSpace X] (hT : FinitelyTriangulable X) (h : HomogeneousSpace X) :
    ¬HomeomorphismFixedPointProperty X := by
  have := hT.compactSpace
  have := hT.cwComplexSpace
  intro hF
  exact hT.not_homeomorphismFixedPointProperty_of_three (homogeneous_iff_three.mp h) hF

assert_standard_axioms eulerCharacteristicZero_of_three
assert_standard_axioms isotopy_iff_eulerCharacteristicZero
assert_standard_axioms not_homeomorphismFixedPointProperty_of_homogeneous

end FinitelyTriangulable

end TopologyByExample.PL
