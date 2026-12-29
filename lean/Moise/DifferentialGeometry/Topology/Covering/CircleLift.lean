/-
Adapted from DifferentialGeometry v1.0.0 for Topology by Example.
Keep the lift of a continuous nullhomotopic map to the circle.
Modified by Codex (OpenAI) under the direction of David R. MacIver.
-/
module

public import Mathlib.Analysis.Complex.BranchLogRoot
public import Mathlib.Analysis.Convex.Contractible
public import Mathlib.Geometry.Manifold.ContMDiff.Atlas
public import Mathlib.Geometry.Manifold.Instances.Sphere
public import Mathlib.Topology.Covering.AddCircle
public import Mathlib.Topology.Homotopy.Lifting
public import DifferentialGeometry.Topology.Manifold.AddCircle.CircleDiffeomorphism

public section

noncomputable section
open Set Filter Topology
open scoped Manifold ContDiff Topology
namespace ContinuousMap

theorem exists_real_lift_of_nullhomotopic {X : Type*} [TopologicalSpace X]
    (g : C(X, Circle)) (hg : g.Nullhomotopic) :
    ∃ l : C(X, ℝ), ∀ x, Circle.exp (l x) = g x := by
  obtain ⟨y, ⟨H⟩⟩ := hg
  obtain ⟨a, ha⟩ := Circle.exp_surjective y
  have hcov : IsCoveringMap Circle.exp := Circle.isCoveringMap_exp
  have hzero : ∀ x, H.symm (0, x) = Circle.exp a := fun x =>
    (H.symm.apply_zero x).trans ha.symm
  let L := hcov.liftHomotopy H.symm.toContinuousMap (ContinuousMap.const X a) hzero
  refine ⟨⟨fun x => L (1, x), L.continuous.comp (continuous_const.prodMk continuous_id)⟩,
    fun x => ?_⟩
  exact (congrFun (hcov.liftHomotopy_lifts H.symm.toContinuousMap
    (ContinuousMap.const X a) hzero) (1, x)).trans (H.symm.apply_one x)

end ContinuousMap
