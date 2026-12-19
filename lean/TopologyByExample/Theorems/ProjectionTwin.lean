/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionTwinObstruction
public import TopologyByExample.Theorems.ProjectionWarsaw
import all TopologyByExample.Theorems.ProjectionWarsaw
import Mathlib.Tactic.FinCases
import TopologyByExample.Operators.Product
import TopologyByExample.Spaces.BaseLevels
import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Theorems.CWCompactTheorems
import TopologyByExample.Theorems.Collectionwise
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CountablyCompactPerfectlyNormalWeight
import TopologyByExample.Theorems.HomologyPairs
import TopologyByExample.Theorems.LeafBundle001
import TopologyByExample.Theorems.LeafBundle002
import TopologyByExample.Theorems.LeafBundle003
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.PolishSpacesOperators
import all TopologyByExample.Theorems.ProjectionHomologyProduct
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.SparseTwin032
import TopologyByExample.Theorems.SparseTwin033
import TopologyByExample.Theorems.TinyBundle009
import TopologyByExample.Theorems.TinyBundle057
import TopologyByExample.Theorems.UltrametricPairs
import TopologyByExample.Theorems.WeaklyLindelof
import TopologyByExample.Theorems.WeakSphere

/-!
# Two cones and a sphere

The compact wedge of two cones gives a weakly contractible locally path
connected space which fails semilocal contractibility. Its product with
a two-sphere preserves this failure and excludes H-space multiplication.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace Cardinal Topology
namespace TopologyByExample.IndependentProjection

open CWComplexes CWManifolds PolishSpaces

/-- A simultaneous change in finite dimension and semilocal contractibility. -/
theorem inputs_twin : Inputs (Generators.changes [2, 20]) := by
  have := sphere_cwComplexSpace
  have := sphere_simplyConnected
  have := cw_locallyPathConnected (X := EuclSphere 2)
  have := CWComplexes.countableDimensional (X := EuclSphere 2)
  have := LocalHomotopy.simplyConnected_of_weak Twin.weak
  have := LocalHomotopy.acyclic_of_weak Twin.weak
  have := acyclic_torsionFreeHomology (X := Twin.W)
  have := acyclic_finitelyGeneratedHomology (X := Twin.W)
  let X := EuclSphere 2 × Twin.W
  have : MetrizableSpace X := metrizableSpace_of_t3_secondCountable _
  have : SimplyConnectedSpace X :=
    prod_simplyConnected_iff.mpr ⟨sphere_simplyConnected, inferInstance⟩
  have := monotoneNormal_of_metrizable (X := X)
  have := sigmaLocallyFiniteBase_of_metrizableSpace (X := X)
  have := SigmaLocallyFiniteKNetwork.of_basis (X := X)
  have := SigmaLocallyFiniteKNetwork.network (X := X)
  refine ⟨X, inferInstance, finiteClopens_of_preconnected _,
    fun _ ↦ LineWedge.finiteSphereProduct _ acyclic_rationallyAcyclic, ?_⟩
  intro i hi
  fin_cases i <;> simp +decide only [Generators.changes, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
    ↓reduceIte, not_false_eq_true, not_true_eq_false, iff_true, iff_false] at hi ⊢
  · exact collectionwise_of_monotoneNormal
  · exact prod_not_finiteDimensional_of_right Twin.not_finite
  · exact LocalHomotopy.weak_of_simple
  · exact locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected
  · exact closedRetracts_of_t2
  · exact SigmaLocallyFiniteBase.metaLindelof
  · exact vanDouwen_of_t1_sigmaLocallyFiniteNetwork
  · exact CompactHausdorff.frechetUrysohn_radial
  · exact simplyConnected_abelianFundamentalGroup
  · exact shrinking_of_perfectlyNormal
  · exact Alpha.two_three (Alpha.half_two (Alpha.one_half Alpha.firstCountable))
  · exact fun h ↦ sphere_not_hSpace (prod_admitsHSpaceStructure_iff.mp h).1
  · exact (mk_le_continuum_of_countablyCompactSpace_of_perfectlyNormalSpace
      (X := X)).trans_lt (cantor _)
  · exact fun h ↦ not_countableExtent_of_exists_closed_discrete_continuum_le h
      (countableExtent_of_limitPointCompact limitPointCompact_of_countablyCompactSpace)
  · exact weightAtMostContinuum_of_countablyCompactSpace_of_perfectlyNormalSpace
  · exact (inferInstance : BaireSpace X)
  · exact fun h ↦ Twin.not_semi (semi_of_product h)
  · exact CountablePiCharacter.of_first
  · exact simplyConnected_trivialFirstHomology
  · exact perfectlyNormal_cozeroComplemented
  · exact SphereProd.torsionFree _ 2
  · exact WeaklyLindelofSpace.of_lindelof
  · exact (inferInstance : CompletelyNormalSpace X)
  · exact (inferInstance : CompactlyCoherentSpace X)
  · exact finitelyGeneratedSphereProduct 2
  · exact prod_countableDimensional
  · exact HomeoGroups.compact_t2_compactOpenHomeoGroup

end TopologyByExample.IndependentProjection
