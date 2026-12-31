/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.ClosedThree
public import TopologyByExample.Theorems.CWThreeManifoldHSpace
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Homology and multiplication on closed three-manifolds

Triangulation supplies a CW structure on the given space. In particular
the torsion and multiplication arguments for a three-dimensional CW
manifold apply without a cell structure or a fixed-point hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.PL

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- A connected closed three-manifold with trivial first integral homology
has torsion-free integral homology. -/
theorem torsionFree_of_three [ConnectedSpace X] [TrivialFirstHomologySpace X]
    (h : ∀ x : X, LocalModels.At x (Fin 3 → ℝ)) : TorsionFreeHomologySpace X := by
  have := cwComplexSpace_of_three h
  have : PathConnectedSpace X := CWComplexes.cw_connected_nonempty_pathConnected
  exact LocalModels.Fundamental.low_torsionFree (n := 2) (by decide) le_rfl h

/-- Every simply connected closed three-manifold admits an H-space structure. -/
theorem hSpace_of_three [SimplyConnectedSpace X] (h : ∀ x : X, LocalModels.At x (Fin 3 → ℝ)) :
    AdmitsHSpaceStructure X := by
  have := cwComplexSpace_of_three h
  have := eulerCharacteristicZero_of_three h
  exact CWComplexes.cw_simplyConnected_three_hSpace h

assert_standard_axioms torsionFree_of_three
assert_standard_axioms hSpace_of_three

end TopologyByExample.PL
