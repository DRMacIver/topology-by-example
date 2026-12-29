/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Moise
public import TopologyByExample.Theorems.PL.Triangulation.Euler
public import TopologyByExample.Theorems.PL.Triangulation.Small
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Fixed-point-free isotopies of closed topological three-manifolds

The triangulation theorem lets us apply the matching and slide construction
on the original space. No connectedness, orientability or CW hypothesis is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologyByExample.FixedPointIndex

namespace TopologyByExample.PL

open scoped unitInterval

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- Every closed topological three-manifold has a CW structure. -/
theorem cwComplexSpace_of_three (h : ∀ x : X, LocalModels.At x (Fin 3 → ℝ)) :
    CWComplexSpace X :=
  (finitelyTriangulable_of_three h).cwComplexSpace

/-- The identity on a closed topological three-manifold admits an isotopy
moving every point at each positive time. -/
theorem motion_of_closed_three (h : ∀ x : X, LocalModels.At x (Fin 3 → ℝ)) :
    ∃ H : Isotopy X, ∀ t : I, 0 < t → ∀ x, H.map t x ≠ x :=
  (finitelyTriangulable_of_three h).motion_of_three h

/-- One may prescribe a neighborhood of the diagonal containing the graph at all times. -/
theorem motion_in_of_three (h : ∀ x : X, LocalModels.At x (Fin 3 → ℝ)) {U : Set (X × X)}
    (ho : IsOpen U) (hu : ∀ x, (x, x) ∈ U) :
    ∃ H : Isotopy X, (∀ t x, (x, H.map t x) ∈ U) ∧
      ∀ t : I, 0 < t → ∀ x, H.map t x ≠ x :=
  (finitelyTriangulable_of_three h).motion_in_of_three h ho hu

/-- In any compatible metric the entire isotopy can be made uniformly small. -/
theorem small_motion_of_three {Y : Type*} [MetricSpace Y] [CompactSpace Y]
    (h : ∀ y : Y, LocalModels.At y (Fin 3 → ℝ)) {ε : ℝ} (hε : 0 < ε) :
    ∃ H : Isotopy Y, (∀ t x, dist (H.map t x) x < ε) ∧
      ∀ t : I, 0 < t → ∀ x, H.map t x ≠ x :=
  (finitelyTriangulable_of_three h).small_motion_of_three h hε

/-- Every closed topological three-manifold has Euler characteristic zero. -/
theorem eulerCharacteristicZero_of_three (h : ∀ x : X, LocalModels.At x (Fin 3 → ℝ)) :
    EulerCharacteristicZeroSpace X :=
  (finitelyTriangulable_of_three h).eulerCharacteristicZero_of_three h

/-- No closed topological three-manifold has the homeomorphism fixed-point property. -/
theorem not_homeomorphismFixedPointProperty_of_closed_three
    (h : ∀ x : X, LocalModels.At x (Fin 3 → ℝ)) : ¬HomeomorphismFixedPointProperty X :=
  (finitelyTriangulable_of_three h).not_homeomorphismFixedPointProperty_of_three h

assert_standard_axioms cwComplexSpace_of_three
assert_standard_axioms motion_of_closed_three
assert_standard_axioms motion_in_of_three
assert_standard_axioms small_motion_of_three
assert_standard_axioms eulerCharacteristicZero_of_three
assert_standard_axioms not_homeomorphismFixedPointProperty_of_closed_three

end TopologyByExample.PL
