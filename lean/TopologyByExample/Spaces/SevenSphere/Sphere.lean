/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SevenSphere.Octonion
public import TopologyByExample.Spaces.CWManifoldBase
import TopologyByExample.Theorems.CompactGroup.Dimensions
import TopologyByExample.Theorems.CompactGroup.Faithful
import TopologyByExample.Theorems.SevenSphere.Lie
import TopologyByExample.Theorems.SevenSphere.Characters
public import Mathlib.Geometry.Manifold.Instances.Sphere

/-!
# The seven-sphere is a homogeneous H-space without a topological group structure

The group obstruction combines Deklan Webster's argument using the
Killing form with a faithful matrix model obtained by lifting the
exponential and comparing the dimensions of two charts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Topology

namespace TopologyByExample

open CWManifolds

/-- A compact simply connected Hausdorff seven-manifold of finite covering
dimension admits no compatible topological group structure. -/
public theorem CompactGroup.not_group_of_seven_chart {X : Type} [TopologicalSpace X]
    [T2Space X] [CompactSpace X] [FiniteDimensionalSpace X] [SimplyConnectedSpace X]
    [ChartedSpace (EuclideanSpace ℝ (Fin 7)) X] : ¬AdmitsTopologicalGroupStructure X := by
  rintro ⟨_, _⟩
  have : LocallyPathConnectedSpace X :=
    ChartedSpace.locallyPathConnectedSpace (EuclideanSpace ℝ (Fin 7)) X
  obtain ⟨ι, _, _, ⟨R⟩⟩ := CompactGroup.faithful_model (G := X)
  apply R.finrank_ne_seven (fun _ hχ ↦ SevenSphere.character_trivial hχ)
  exact (R.finrank_eq_of_chart _ (mem_chart_source (EuclideanSpace ℝ (Fin 7)) (1 : X))).trans
    finrank_euclideanSpace_fin

namespace SevenSphere

/-- The unit octonion belongs to the seven-sphere. -/
public theorem nonempty : Nonempty (EuclSphere 7) := ⟨unit⟩

/-- The seven-sphere is compact. -/
public theorem compactSpace : CompactSpace (EuclSphere 7) := inferInstance

/-- A point and an open seven-cell give a CW structure on the seven-sphere. -/
public theorem cwComplexSpace : CWComplexSpace (EuclSphere 7) :=
  euclSphere_cwComplexSpace 7 (by decide)

/-- The seven-sphere is simply connected. -/
public theorem simplyConnectedSpace : SimplyConnectedSpace (EuclSphere 7) :=
  euclSphere_simplyConnected 5

/-- Its integral homology is free in degrees zero and seven and vanishes otherwise. -/
public theorem torsionFreeHomologySpace : TorsionFreeHomologySpace (EuclSphere 7) := by
  refine ⟨fun n ↦ ?_⟩
  by_cases h₀ : n = 0
  · subst n
    exact torsionFree_of_linearEquiv_int (singularHomologyEuclSphereZeroEquiv ℤ 7 (by decide))
  by_cases h₇ : n = 7
  · subst n
    exact torsionFree_of_linearEquiv_int (singularHomologyEuclSphereTopEquiv ℤ 7 (by decide))
  exact torsionFree_of_subsingleton
    (singularHomology_euclSphere_subsingleton ℤ 7 (by decide) n h₀ h₇)

/-- An orthogonal reflection carries any point of the seven-sphere to any other. -/
public theorem homogeneousSpace : HomogeneousSpace (EuclSphere 7) :=
  sphere_homogeneous 7

/-- The antipodal homeomorphism of the seven-sphere has no fixed point. -/
public theorem not_homeomorphismFixedPointProperty :
    ¬HomeomorphismFixedPointProperty (EuclSphere 7) := by
  intro h
  obtain ⟨x, hx⟩ := h.out (Homeomorph.neg _)
  exact ne_neg_of_mem_unit_sphere ℝ x hx.symm

/-- No topological group has the topology of the seven-sphere. -/
public theorem sphere_not_group : ¬AdmitsTopologicalGroupStructure (EuclSphere 7) := by
  have := simplyConnectedSpace
  have := cwComplexSpace
  have : FiniteDimensionalSpace (EuclSphere 7) := CWComplexes.cw_compact_finiteDimensional
  exact CompactGroup.not_group_of_seven_chart

end SevenSphere

end TopologyByExample
