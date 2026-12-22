/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionAssembly
public import TopologyByExample.Theorems.ProjectionGenerators
import TopologyByExample.Theorems.ProjectionConeCozero
import TopologyByExample.Theorems.ProjectionConeDimension
import TopologyByExample.Theorems.ProjectionTag
import Mathlib.Tactic.FinCases
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.CWCompactTheorems
import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.CompactHausdorffExamples
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.DiscreteKernels
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.LeafBundle003
import TopologyByExample.Theorems.LeafBundle025
import all TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.SparseTwin029
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.SparseTwin032
import TopologyByExample.Theorems.TinyBundle009
import TopologyByExample.Theorems.WeaklyLindelof

/-!
# A sphere times the compact ordinal cone

The cone is contractible, so the product has the homotopy type of the
sphere. Its positive-height part retains the failures of local connectedness,
radiality, countable π-character and complete normality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace Cardinal Topology

namespace TopologyByExample.IndependentProjection

open CWComplexes CWManifolds CompactHausdorff PolishSpaces OrdinalCone

private abbrev ConeProduct := Tag.S × Cone

/-- The sphere times the cone on the compact ordinal interval changes
exactly properties 4, 8, 21 and 27. -/
theorem inputs_ordinal_cone : Inputs (Generators.changes [4, 8, 21, 27]) := by
  have := sphere_cwComplexSpace
  have := sphere_simplyConnected
  have : CompactSpace Cone := UniformCone.compactSpace
  have : ContractibleSpace Cone := uniformCone_contractible
  have : CountableDimensionalSpace Tag.S := CWComplexes.countableDimensional
  have := OrdinalCone.countable_dimension
  have := para_of_lindelof (X := ConeProduct)
  have hs : #ConeProduct ≤ 𝔠 := cardinalityAtMostContinuum_prod
    secondCountable_t0_cardinalityAtMostContinuum
    (uniformCone_cardinalityAtMostContinuum_iff.mpr omegaOnePlusOne_cardinalityAtMostContinuum)
  let e : ContinuousMap.HomotopyEquiv ConeProduct Tag.S := prodHomotopyEquivOfContractibleRight
  have : SimplyConnectedSpace ConeProduct := e.simplyConnectedSpace_iff.mpr sphere_simplyConnected
  refine ⟨ConeProduct, inferInstance, finiteClopens_of_preconnected _, fun _ ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨_, h⟩ := cw_compact_hasEuler_all Tag.S
    obtain ⟨N, hn⟩ := Filter.eventually_atTop.mp (h ℚ).bounded
    refine ⟨⟨N, fun n hN ↦ ?_⟩, fun n ↦ ?_⟩
    · have := hn n hN
      exact (homotopyEquivSingularHomologyEquiv ℚ e n).toEquiv.subsingleton
    have := (h ℚ).finite n
    exact Module.Finite.equiv (homotopyEquivSingularHomologyEquiv ℚ e n).symm
  fin_cases i <;>
    simp +decide only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, ↓reduceIte, Generators.changes,
      not_false_eq_true, not_true_eq_false, iff_true, iff_false] at hi ⊢
  · exact collectionwiseNormalSpace_of_paracompactSpace
  · obtain ⟨n, hn⟩ := (cw_compact_finiteDimensional (X := Tag.S)).out
    exact ⟨_, coveringDimLe_prod_of_compact hn OrdinalCone.dimension⟩
  · exact LocalHomotopy.weak_of_simple
  · change ¬ LocallyInjectivelyPathConnectedSpace ConeProduct
    intro _
    exact OrdinalCone.not_locallyConnected (locallyConnectedSpace_of_prod_right (X := Tag.S))
  · exact closedRetracts_of_t2
  · exact meta_of_para
  · exact VanDouwenDSpace.of_compact_t0
  · exact OrdinalCone.not_radial Tag.S
  · exact simplyConnected_abelianFundamentalGroup
  · exact shrinking_of_normal_paracompact
  · exact Alpha.two_three (Alpha.one_two (OrdinalCone.alpha Tag.S))
  · exact fun h ↦ sphere_not_hSpace (prod_admitsHSpaceStructure_iff.mp h).1
  · exact hs.trans_lt (cantor _)
  · exact fun h ↦ not_countableExtent_of_exists_closed_discrete_continuum_le h
      (countableExtent_of_limitPointCompact limitPointCompact_of_countablyCompactSpace)
  · exact compact_t2_cardinalityAtMostContinuum_weight hs
  · exact (inferInstance : BaireSpace ConeProduct)
  · exact semiContractible_of_equiv e (LocalHomotopy.semi_of_lc
      (LocalHomotopy.lc_of_local Local.localContractible))
  · exact OrdinalCone.not_pi Tag.S
  · exact simplyConnected_trivialFirstHomology
  · exact OrdinalCone.cozero Tag.S
  · exact prod_torsionFreeHomology_iff_of_contractible_right.mpr sphere_torsionFreeHomology
  · exact WeaklyLindelofSpace.of_lindelof
  · exact OrdinalCone.not_completelyNormal Tag.S
  · exact (inferInstance : CompactlyCoherentSpace ConeProduct)
  · exact prod_finitelyGeneratedHomology_iff_of_contractible_right.mpr
      cw_compact_finitelyGeneratedHomology
  · exact prod_countableDimensional
  · exact HomeoGroups.compact_t2_compactOpenHomeoGroup

end TopologyByExample.IndependentProjection
