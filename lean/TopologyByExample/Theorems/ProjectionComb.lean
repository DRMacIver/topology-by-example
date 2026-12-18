/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionAssembly
public import TopologyByExample.Theorems.ProjectionGenerators
import Mathlib.Tactic.FinCases
import TopologyByExample.Operators.Product
import TopologyByExample.Spaces.BaseLevels
import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Spaces.SparseTwin001
import TopologyByExample.Spaces.UnitInterval
import TopologyByExample.Theorems.CWHopf
import TopologyByExample.Theorems.CWNormal
import TopologyByExample.Theorems.Collectionwise
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CountablyCompactPerfectlyNormalWeight
import TopologyByExample.Theorems.LeafBundle003
import TopologyByExample.Theorems.LeafBundle025
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesDimDecomp
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.SparseTwin032
import TopologyByExample.Theorems.TinyBundle009
import TopologyByExample.Theorems.TinyBundle057
import TopologyByExample.Theorems.UltrametricPairs
import TopologyByExample.Theorems.WeaklyLindelof

/-!
# The comb and Hilbert cube times a sphere

A contractible factor preserves the homotopy type of the two-sphere. The sphere
rules out an H-space multiplication. In the resulting compact metrizable
products, the comb changes local path connectedness and the Hilbert cube
changes both dimension properties.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace Cardinal Topology

namespace TopologyByExample.IndependentProjection

open CWComplexes CWManifolds PolishSpaces

private abbrev Sphere := EuclSphere 2

private def productChanges (X : Type) [TopologicalSpace X] : Pattern := fun i ↦
  (i = 1 ∧ ¬ FiniteDimensionalSpace (X × Sphere)) ∨
  (i = 3 ∧ ¬ LocallyInjectivelyPathConnectedSpace (X × Sphere)) ∨
  (i = 30 ∧ ¬ CountableDimensionalSpace (X × Sphere))

private theorem sphereProduct (X : Type) [TopologicalSpace X] [ContractibleSpace X]
    [CompactSpace X] [MetrizableSpace X] : Inputs (productChanges X) := by
  have := sphere_cwComplexSpace
  have := sphere_simplyConnected
  have : SimplyConnectedSpace (X × Sphere) := prod_simplyConnected_iff.mpr
    ⟨inferInstance, sphere_simplyConnected⟩
  refine ⟨X × Sphere, inferInstance, finiteClopens_of_preconnected _, fun _ ↦ ?_, ?_⟩
  · let e : ContinuousMap.HomotopyEquiv (X × Sphere) Sphere :=
      (Homeomorph.prodComm X Sphere).toHomotopyEquiv.trans prodHomotopyEquivOfContractibleRight
    obtain ⟨_, h⟩ := cw_compact_hasEuler_all Sphere
    obtain ⟨N, hn⟩ := Filter.eventually_atTop.mp (h ℚ).bounded
    refine ⟨⟨N, fun n hN ↦ ?_⟩, fun n ↦ ?_⟩
    · have := hn n hN
      exact (homotopyEquivSingularHomologyEquiv ℚ e n).toEquiv.subsingleton
    · have := (h ℚ).finite n
      exact Module.Finite.equiv (homotopyEquivSingularHomologyEquiv ℚ e n).symm
  have := monotoneNormal_of_metrizable (X := X × Sphere)
  have := sigmaLocallyFiniteBase_of_metrizableSpace (X := X × Sphere)
  have := SigmaLocallyFiniteKNetwork.of_basis (X := X × Sphere)
  have := SigmaLocallyFiniteKNetwork.network (X := X × Sphere)
  have hw : LocalHomotopy.WeakLocalContractible (X × Sphere) := by
    rintro ⟨x, y⟩
    obtain ⟨s, hs, hc⟩ := LocalHomotopy.weak_of_local (Local.localContractible (X := Sphere)) y
    have : ContractibleSpace (Set.univ : Set X) := (Homeomorph.Set.univ X).contractibleSpace
    exact ⟨Set.univ ×ˢ s, prod_mem_nhds Filter.univ_mem hs,
      (Homeomorph.Set.prod _ _).contractibleSpace⟩
  intro i hi
  fin_cases i <;>
    simp +decide only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, ↓reduceIte, productChanges,
      true_and, false_and, false_or, or_false, not_false_eq_true, not_not, iff_true,
      iff_false] at hi ⊢
  · exact collectionwise_of_monotoneNormal
  · exact Iff.rfl
  · exact LocalHomotopy.simple_of_weak hw
  · exact Iff.rfl
  · exact closedRetracts_of_t2
  · exact SigmaLocallyFiniteBase.metaLindelof
  · exact vanDouwen_of_t1_sigmaLocallyFiniteNetwork
  · exact CompactHausdorff.frechetUrysohn_radial
  · exact simplyConnected_abelianFundamentalGroup
  · exact shrinking_of_perfectlyNormal
  · exact Alpha.two_three (Alpha.half_two (Alpha.one_half Alpha.firstCountable))
  · exact fun h ↦ sphere_not_hSpace (prod_admitsHSpaceStructure_iff.mp h).2
  · exact (mk_le_continuum_of_countablyCompactSpace_of_perfectlyNormalSpace
      (X := X × Sphere)).trans_lt (cantor _)
  · exact fun h ↦ not_countableExtent_of_exists_closed_discrete_continuum_le h
      (countableExtent_of_limitPointCompact limitPointCompact_of_countablyCompactSpace)
  · exact weightAtMostContinuum_of_countablyCompactSpace_of_perfectlyNormalSpace
  · exact (inferInstance : BaireSpace (X × Sphere))
  · exact LocalHomotopy.semi_of_weak hw
  · exact CountablePiCharacter.of_first
  · exact prod_trivialFirstHomology_iff_of_contractible_left.mpr sphere_trivialFirstHomology
  · exact perfectlyNormal_cozeroComplemented
  · exact prod_torsionFreeHomology_iff_of_contractible_left.mpr sphere_torsionFreeHomology
  · exact WeaklyLindelofSpace.of_lindelof
  · exact (inferInstance : CompletelyNormalSpace (X × Sphere))
  · exact (inferInstance : CompactlyCoherentSpace (X × Sphere))
  · exact prod_finitelyGeneratedHomology_iff_of_contractible_left.mpr
      cw_compact_finitelyGeneratedHomology
  · exact Iff.rfl
  · exact HomeoGroups.compact_t2_compactOpenHomeoGroup

private theorem combDimension : FiniteDimensionalSpace (CombSpace × Sphere) := by
  have := unitInterval_cwComplexSpace
  have := sphere_cwComplexSpace
  have : CWComplexSpace (unitInterval × unitInterval) := prod_cwComplex_of_locallyCompact_left
  have : CWComplexSpace ((unitInterval × unitInterval) × Sphere) :=
    prod_cwComplex_of_locallyCompact_left
  have hsub : CombSpace.comb ⊆ (unitInterval : Set ℝ) ×ˢ (unitInterval : Set ℝ) := by
    rintro ⟨x, y⟩ (⟨hx, hy⟩ | ⟨hx, hy⟩)
    · exact ⟨hx, by change y = 0 at hy; subst y; exact ⟨le_rfl, zero_le_one⟩⟩
    · exact ⟨CombSpace.teeth_subset_Icc hx, hy⟩
  let f : CombSpace → unitInterval × unitInterval := (Homeomorph.Set.prod _ _) ∘ Set.inclusion hsub
  have hf : Continuous f := (Homeomorph.Set.prod _ _).continuous.comp (continuous_inclusion hsub)
  have hi : Function.Injective f := (Homeomorph.Set.prod _ _).injective.comp
    (Set.inclusion_injective hsub)
  have he := (hf.isClosedEmbedding hi).prodMap (IsClosedEmbedding.id (X := Sphere))
  obtain ⟨n, hn⟩ := (cw_compact_finiteDimensional
    (X := (unitInterval × unitInterval) × Sphere)).out
  exact ⟨n, coveringDimLe_of_isClosedEmbedding he hn⟩

/-- The comb times the two-sphere changes only local injective path connectedness. -/
theorem inputs_comb : Inputs (Generators.changes [4]) := by
  have := sphere_simplyConnected
  have := combDimension
  have hc : CountableDimensionalSpace (CombSpace × Sphere) :=
    finiteDimensional_secondCountable_regular_countableDimensional
  have hn : ¬ LocallyInjectivelyPathConnectedSpace (CombSpace × Sphere) :=
    fun _ ↦ CombSpace.not_locallyConnectedSpace (locallyConnectedSpace_of_prod_left (Y := Sphere))
  suffices productChanges CombSpace = Generators.changes [4] by
    rw [← this]
    exact sphereProduct CombSpace
  funext i
  apply propext
  simp [productChanges, combDimension, hc, hn, Generators.changes, Fin.ext_iff]

/-- The Hilbert cube times the two-sphere changes exactly the dimension properties. -/
theorem inputs_hilbertCube : Inputs (Generators.changes [2, 31]) := by
  have := hilbertCube_contractible
  have := sphere_simplyConnected
  have := unitInterval_cwComplexSpace
  have := cw_locallyPathConnected (X := unitInterval)
  have := UnitInterval.pathConnectedSpace
  have : LocallyPathConnectedSpace (ℕ → unitInterval) :=
    Pi.locallyPathConnectedSpace (Z := fun _ : ℕ ↦ unitInterval)
  have := sphere_cwComplexSpace
  have := cw_locallyPathConnected (X := Sphere)
  have hl : LocallyInjectivelyPathConnectedSpace ((ℕ → unitInterval) × Sphere) :=
    locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected
  have hf : ¬ FiniteDimensionalSpace ((ℕ → unitInterval) × Sphere) :=
    prod_not_finiteDimensional_of_left not_finiteDimensionalSpace_hilbertCube
  have hc : ¬ CountableDimensionalSpace ((ℕ → unitInterval) × Sphere) :=
    prod_not_countableDimensional_of_left (fun _ ↦ not_weaklyInfiniteDimensionalSpace_hilbertCube
      countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional)
  suffices productChanges (ℕ → unitInterval) = Generators.changes [2, 31] by
    rw [← this]
    exact sphereProduct (ℕ → unitInterval)
  funext i
  apply propext
  simp [productChanges, hf, hc, hl, Generators.changes, Fin.ext_iff]

end TopologyByExample.IndependentProjection
