/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Triangulation.Euler
public import TopologyByExample.Theorems.PL.Euler.Odd
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Motions of odd-dimensional triangulated manifolds

In odd dimension the sphere of directions has Euler characteristic
two, so counting chains from opposite ends proves that the Euler
characteristic of the manifold vanishes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Topology TopologyByExample.FixedPointIndex

namespace TopologyByExample.PL

variable {X : Type*} [TopologicalSpace X] {n : ℕ}

namespace FinitelyTriangulable

/-- Every finitely triangulated odd-dimensional manifold without
boundary has Euler characteristic zero. -/
theorem eulerCharacteristicZero_of_odd (hT : FinitelyTriangulable X)
    (ho : Odd n) (h : ∀ x : X, LocalModels.At x (Fin n → ℝ)) :
    EulerCharacteristicZeroSpace X := by
  classical
  obtain ⟨k, rfl⟩ := ho
  obtain ⟨_, ⟨T⟩⟩ := hT
  let := Fintype.ofFinite T.complex.faces
  apply (Homeomorph.eulerCharacteristicZeroSpace_iff T.subdivision).mp
  apply eulerCharacteristicZero_of_links
  intro p _
  rw [chainSum_directions (T.charts h), (even_two_mul k).neg_one_pow]

/-- In every odd dimension a connected, finitely triangulated manifold
without boundary has a fixed-point-free homeomorphism isotopic to the
identity. -/
theorem isotopy_of_odd [ConnectedSpace X] (hT : FinitelyTriangulable X)
    (ho : Odd n) (h : ∀ x : X, LocalModels.At x (Fin n → ℝ)) :
    ∃ F : Isotopy X, ∀ x, F.map 1 x ≠ x :=
  (hT.isotopy_iff_eulerCharacteristicZero h).mpr (hT.eulerCharacteristicZero_of_odd ho h)

assert_standard_axioms eulerCharacteristicZero_of_odd
assert_standard_axioms isotopy_of_odd

end FinitelyTriangulable

end TopologyByExample.PL
