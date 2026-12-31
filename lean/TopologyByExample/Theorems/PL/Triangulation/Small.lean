/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Triangulation.Motion
public import TopologyByExample.Theorems.PL.Motion.Small
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Arbitrarily small motions of triangulated three-manifolds

The uniform version holds for any compatible metric. The
neighborhood formulation needs only the topology of the space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologyByExample.FixedPointIndex

namespace TopologyByExample.PL

open scoped unitInterval

variable {X : Type*} [TopologicalSpace X]

/-- The whole isotopy can be taken inside any given open neighborhood of
the diagonal. -/
theorem FinitelyTriangulable.motion_in_of_three (hT : FinitelyTriangulable X)
    (h : ∀ x : X, LocalModels.At x (Fin 3 → ℝ)) {U : Set (X × X)}
    (ho : IsOpen U) (hu : ∀ x, (x, x) ∈ U) :
    ∃ H : Isotopy X, (∀ t x, (x, H.map t x) ∈ U) ∧
      ∀ t : I, 0 < t → ∀ x, H.map t x ≠ x := by
  have := hT.compactSpace
  obtain ⟨G, hf⟩ := hT.motion_of_three h
  obtain ⟨a, ha, he⟩ := G.exists_short ho hu
  exact ⟨G.stop a, he, fun t ht ↦ hf (t * a) (mul_pos ht ha)⟩

/-- In every compatible metric the displacement at every point and every
time can be bounded by a prescribed positive constant. -/
theorem FinitelyTriangulable.small_motion_of_three {Y : Type*} [MetricSpace Y]
    (hT : FinitelyTriangulable Y) (h : ∀ x : Y, LocalModels.At x (Fin 3 → ℝ))
    {ε : ℝ} (hε : 0 < ε) :
    ∃ H : Isotopy Y, (∀ t x, dist (H.map t x) x < ε) ∧
      ∀ t : I, 0 < t → ∀ x, H.map t x ≠ x := by
  have := hT.compactSpace
  obtain ⟨G, hf⟩ := hT.motion_of_three h
  exact Isotopy.small_of_motion hf hε

assert_standard_axioms FinitelyTriangulable.motion_in_of_three
assert_standard_axioms FinitelyTriangulable.small_motion_of_three

end TopologyByExample.PL
