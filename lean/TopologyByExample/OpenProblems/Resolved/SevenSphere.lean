/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
public import TopologyByExample.OpenProblems.Resolved.SphOctonion
import TopologyByExample.OpenProblems.Resolved.SphNoGroup
import TopologyByExample.Spaces.CWManifoldBase
import TopologyByExample.Spaces.CWCircleBase
import Mathlib.Geometry.Manifold.Instances.Sphere

/-!
# The seven-sphere is a homogeneous H-space without a group structure

The seven-sphere is a compact connected CW-complex, a homogeneous space and an H-space. It is simply
connected and has covering dimension seven, and no compact simply connected group has this
dimension. The fact that the spheres with a group structure are those of dimension at most one and
three is classical.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology TopologyByExample.CWManifolds
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Resolved.SevenSphere

private instance : Fact (Module.finrank ℝ (EuclideanSpace ℝ (Fin (7 + 1))) = 7 + 1) :=
  ⟨finrank_euclideanSpace_fin⟩

/-- The covering dimension of the seven-sphere is at most seven. -/
theorem sphere_coveringDimLe : TopologyByExample.CoveringDimLe (EuclSphere 7) 7 := by
  refine coveringDimLe_of_local fun x ↦ ?_
  let e := stereographic' (E := EuclideanSpace ℝ (Fin (7 + 1))) 7 (-x)
  have hx : x ∈ e.source := by
    rw [stereographic'_source]
    intro h
    have h1 : (x : EuclideanSpace ℝ (Fin (7 + 1))) = -x := congrArg Subtype.val h
    have h2 : (x : EuclideanSpace ℝ (Fin (7 + 1))) = 0 := by
      have h4 : (2 : ℝ) • (x : EuclideanSpace ℝ (Fin (7 + 1))) = 0 := by
        rw [two_smul]
        nth_rewrite 2 [h1]
        exact add_neg_cancel _
      exact (smul_eq_zero.1 h4).resolve_left two_ne_zero
    have h3 := mem_sphere_zero_iff_norm.1 x.property
    rw [h2, norm_zero] at h3
    exact zero_ne_one h3
  refine ⟨e.source, e.open_source.mem_nhds hx, fun y ↦
    EuclideanSpace.equiv (Fin 7) ℝ (e.toHomeomorphSourceTarget y : EuclideanSpace ℝ (Fin 7)), ?_⟩
  exact (EuclideanSpace.equiv (Fin 7) ℝ).toHomeomorph.isEmbedding.comp
    (IsEmbedding.subtypeVal.comp e.toHomeomorphSourceTarget.isEmbedding)

/-- The covering dimension of the seven-sphere is not at most six. -/
theorem sphere_not_coveringDimLe : ¬ TopologyByExample.CoveringDimLe (EuclSphere 7) 6 := by
  intro h
  let v : EuclSphere 7 := unit
  let e := stereographic' (E := EuclideanSpace ℝ (Fin (7 + 1))) 7 v
  have ht : e.target = univ := stereographic'_target v
  have hc : Continuous e.symm := by
    rw [← continuousOn_univ, ← ht]
    exact e.continuousOn_symm
  refine no_cube h (f := fun t ↦ e.symm ((EuclideanSpace.equiv (Fin 7) ℝ).symm fun i ↦ (t i : ℝ)))
    (hc.comp ((EuclideanSpace.equiv (Fin 7) ℝ).symm.continuous.comp
      (continuous_pi fun i ↦ continuous_subtypeVal.comp (continuous_apply i)))) fun s t hst ↦ ?_
  have h1 := e.symm.injOn (ht.ge (mem_univ _)) (ht.ge (mem_univ _)) hst
  have h2 := (EuclideanSpace.equiv (Fin 7) ℝ).symm.injective h1
  exact funext fun i ↦ Subtype.ext (congrFun h2 i)

/-- The seven-sphere has no topological group structure. -/
theorem sphere_not_group : ¬ AdmitsTopologicalGroupStructure (EuclSphere 7) := by
  rintro ⟨_, _⟩
  have : SimplyConnectedSpace (EuclSphere 7) := euclSphere_simplyConnected 5
  have : LocallyPathConnectedSpace (EuclSphere 7) :=
    ChartedSpace.locallyPathConnectedSpace (EuclideanSpace ℝ (Fin 7))
      (Metric.sphere (0 : EuclideanSpace ℝ (Fin (7 + 1))) 1)
  exact sphere_not_coveringDimLe (coveringDimLe_six sphere_coveringDimLe)

/-- There is a compact connected CW-complex that is a homogeneous H-space and admits no topological
group structure. -/
theorem op4975 :
    CompactConnectedCwComplexesRowMUA3x014HSpaceAndHomogeneousAndNotAdmitsTopH956207 := by
  have : SimplyConnectedSpace (EuclSphere 7) := euclSphere_simplyConnected 5
  exact ⟨EuclSphere 7, inferInstance, sphere_not_group, inferInstance, inferInstance,
    euclSphere_cwComplexSpace 7 (by norm_num), admitsHSpaceStructure, sphere_homogeneous 7⟩

end TopologyByExample.OpenProblems.Resolved.SevenSphere
