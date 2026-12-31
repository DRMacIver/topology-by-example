/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Triangulation.Basic
public import TopologyByExample.Theorems.PL.Manifold.Motion
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Motions of finitely triangulable three-manifolds

Pull the local charts back onto the complex and transport the
resulting isotopy along the triangulation. No Euclidean coordinates
on the complex have to be given beforehand.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Topology TopologyByExample.FixedPointIndex

namespace TopologyByExample.PL

open scoped unitInterval

variable {X : Type*} [TopologicalSpace X] {V : Type*} [Fintype V]

/-- Local Euclidean charts pull back along a triangulation. -/
theorem FiniteTriangulation.charts (T : FiniteTriangulation X V) {n : ℕ}
    (h : ∀ x : X, LocalModels.At x (Fin n → ℝ)) :
    ∀ x : Realization T.complex, LocalModels.At x (Fin n → ℝ) :=
  ((LocalModels.charts_iff T.homeomorph).mpr ⟨h⟩).out

/-- On a finitely triangulated three-manifold without boundary there is
an isotopy through homeomorphisms moving every point at every positive time. -/
theorem FiniteTriangulation.motion_of_three (T : FiniteTriangulation X V)
    (h : ∀ x : X, LocalModels.At x (Fin 3 → ℝ)) :
    ∃ H : Isotopy X, ∀ t : I, 0 < t → ∀ x, H.map t x ≠ x :=
  transport_motion T.homeomorph (PL.motion_of_three (T.charts h))

/-- The existence of a finite triangulation suffices for such a motion. -/
theorem FinitelyTriangulable.motion_of_three (hT : FinitelyTriangulable X)
    (h : ∀ x : X, LocalModels.At x (Fin 3 → ℝ)) :
    ∃ H : Isotopy X, ∀ t : I, 0 < t → ∀ x, H.map t x ≠ x := by
  obtain ⟨_, ⟨T⟩⟩ := hT
  exact T.motion_of_three h

/-- Every finitely triangulable three-manifold without boundary has
a fixed-point-free homeomorphism. -/
theorem FinitelyTriangulable.not_homeomorphismFixedPointProperty_of_three
    (hT : FinitelyTriangulable X) (h : ∀ x : X, LocalModels.At x (Fin 3 → ℝ)) :
    ¬HomeomorphismFixedPointProperty X := by
  obtain ⟨H, hf⟩ := hT.motion_of_three h
  intro hp
  obtain ⟨x, hx⟩ := hp.out (H.map 1)
  exact hf 1 zero_lt_one x hx

assert_standard_axioms FiniteTriangulation.motion_of_three
assert_standard_axioms FinitelyTriangulable.motion_of_three
assert_standard_axioms FinitelyTriangulable.not_homeomorphismFixedPointProperty_of_three

end TopologyByExample.PL
