/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteContraction
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Slices.FiniteT0.BundlePart01
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.TinyBundle020
import Mathlib.Topology.Compactification.OnePoint.Sphere

/-!
# Weak contractibility in the absence of simple closed curves

The image of a positive-dimensional sphere in a Hausdorff space is a Peano
continuum. If the ambient space contains no circle, the image contains none
either. The contraction theorem for such continua therefore suffices to
contract every sphere map of positive dimension. For the zero-sphere only
path connectedness is needed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.PolishSpaces

universe u

/-- A positive-dimensional sphere is a quotient of a cube. -/
private theorem sphere_locallyConnected (n : ℕ) : LocallyConnectedSpace (EuclSphere (n + 1)) := by
  let e : OnePoint (Fin (n + 1) → ℝ) ≃ₜ EuclSphere (n + 1) :=
    onePointEquivSphereOfFinrankEq (by simp)
  have hq := IsQuotientMap.of_surjective_continuous
    (CubeBoundary.cubicalSphere_surjective (Fin (n + 1)))
    (CubeBoundary.cubicalSphere _).continuous
  have : LocallyPathConnectedSpace unitInterval := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  exact (e.isQuotientMap.comp hq).isCoinducing.locallyConnectedSpace

/-- Paths to a common endpoint give a homotopy on a discrete domain. -/
private theorem discrete_null {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [DiscreteTopology Y] [PathConnectedSpace X] (f : C(Y, X)) : f.Nullhomotopic := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  let p (y : Y) := PathConnectedSpace.somePath (f y) x
  exact ⟨x, ⟨{
    toFun z := p z.2 z.1
    continuous_toFun := continuous_prod_of_discrete_right.mpr fun y ↦ (p y).continuous
    map_zero_left := fun y ↦ (p y).source
    map_one_left := fun y ↦ (p y).target
  }⟩⟩

/-- The contraction theorem for Peano continua with no circle implies weak
contractibility for arbitrary path connected Hausdorff spaces with no circle. -/
theorem weakContractible_of_no_circle {X : Type u} [TopologicalSpace X] [T2Space X]
    [PathConnectedSpace X] (hn : NoSimpleClosedCurve X) :
    LocalHomotopy.WeakContractible X := by
  refine ⟨inferInstance, fun n f ↦ ?_⟩
  cases n with
  | zero =>
    have := euclSphereZeroHomeomorphBool.symm.discreteTopology
    exact discrete_null f
  | succ n =>
    have := euclSphere_pathConnected n
    have := sphere_locallyConnected n
    let g : C(EuclSphere (n + 1), range f) := ⟨_, f.continuous.rangeFactorization⟩
    let i : C(range f, X) := ⟨Subtype.val, continuous_subtypeVal⟩
    have hs : Surjective g := rangeFactorization_surjective
    have : CompactSpace (range f) := isCompact_iff_compactSpace.mp (isCompact_range f.continuous)
    have : ConnectedSpace (range f) :=
      isConnected_iff_connectedSpace.mp (isConnected_range f.continuous)
    have : LocallyConnectedSpace (range f) :=
      (IsQuotientMap.of_surjective_continuous hs g.continuous).isCoinducing.locallyConnectedSpace
    have : SecondCountableTopology (range f) :=
      secondCountable_of_compact_surjection g.continuous hs
    have : LocallyPathConnectedSpace (range f) := by
      let := metrizableSpaceMetric (range f)
      exact locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
    have : ContractibleSpace (range f) :=
      NoSimpleClosedCurve.contractibleSpace fun e he ↦
        hn (i.comp e) (Subtype.val_injective.comp he)
    exact ((id_nullhomotopic (range f)).comp_left g).comp_right i

end TopologyByExample.PolishSpaces
