/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFanProduct
import all TopologyByExample.Theorems.ProjectionMetricStar
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.PiCharacterTransfers
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesDimDecomp
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.CWHopf
import TopologyByExample.Theorems.SparseTwin032
import TopologyByExample.Operators.Product
import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Theorems.ProjectionFanCovers
public import TopologyByExample.Theorems.ProjectionFanCozero
public import TopologyByExample.Theorems.ProjectionFanWeight
public import TopologyByExample.Theorems.ProjectionFanFrechet
import all TopologyByExample.Operators.GapTransfers
import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.DiscreteKernels
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.LeafBundle003
import TopologyByExample.Theorems.LeafBundle025
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.TinyBundle009
import TopologyByExample.Theorems.TinyBundle057
import TopologyByExample.Theorems.WeaklyLindelof
import Mathlib.Tactic.FinCases

/-!
# Changing cozero complementation and complete normality

The star contracts to the hub, so multiplying it by the sphere retains
exactly the homotopy type of a sphere. The product combines failure of
cozero complementation on the first factor with the deleted corner
obstruction to hereditary normality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter TopologicalSpace
open Cardinal hiding univ
open scoped unitInterval

namespace TopologyByExample.IndependentProjection

open CWComplexes CWManifolds PolishSpaces Fan Fan.Space CompactHausdorff

/-- Multiply a compact star by a sphere to obtain the pair of changes. -/
theorem inputs_compactProduct : Inputs (Generators.changes [23, 27]) := by
  have := sphere_cwComplexSpace
  have := sphere_simplyConnected
  have := unitInterval_cwComplexSpace
  have := unitInterval_contractible
  have := cw_locallyPathConnected (X := I)
  have := cw_locallyPathConnected (X := Tag.S)
  have := CWComplexes.countableDimensional (X := Tag.S)
  have := bouquetT2
  have : CompactSpace Fan.Bouquet := Fan.compact
  have : PathConnectedSpace Fan.Bouquet := Fan.connected
  have : LocallyPathConnectedSpace Fan.Bouquet := Fan.locallyPathConnected isPathConnected_univ
    (mem_univ _)
  have : CountableDimensionalSpace Fan.Bouquet := by
    let D := {t : I // t ≠ 0}
    have : EmbeddableInRealLine D :=
      ⟨_, IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal⟩
    have : DimAtMostOneSpace D := embeddableInRealLine_dimAtMostOne
    have : FiniteDimensionalSpace D := dimAtMostOne_finiteDimensional
    have : CountableDimensionalSpace D :=
      finiteDimensional_secondCountable_regular_countableDimensional
    exact Fan.countableDim
  let H : Tag.Contraction (hub : Fan.Bouquet) :=
    Fan.contraction le_rfl MetricStar.contract fun _ _ _ ↦ trivial
  have : ContractibleSpace Fan.Bouquet :=
    (contractible_iff_id_nullhomotopic Fan.Bouquet).mpr ⟨hub, ⟨H.toHomotopy.symm⟩⟩
  let W := Fan.Bouquet × Tag.S
  have : SimplyConnectedSpace W := prod_simplyConnected_iff.mpr
    ⟨inferInstance, sphere_simplyConnected⟩
  have : FrechetUrysohnSpace W := Fan.frechet_prod isOpen_univ
  have : ParaLindelofSpace W := para_of_lindelof
  have hi := mk_omega.le.trans aleph_one_le_continuum
  have : WeightAtMostContinuum Fan.Bouquet := cofinite_weight isOpen_univ hi
  have : WeightAtMostContinuum Tag.S := secondCountable_weightAtMostContinuum
  let e : ContinuousMap.HomotopyEquiv W Tag.S :=
    (Homeomorph.prodComm Fan.Bouquet Tag.S).toHomotopyEquiv.trans
      prodHomotopyEquivOfContractibleRight
  refine ⟨W, inferInstance, finiteClopens_of_preconnected _, fun _ ↦ ?_, ?_⟩
  · obtain ⟨_, h⟩ := cw_compact_hasEuler_all Tag.S
    obtain ⟨N, hn⟩ := eventually_atTop.mp (h ℚ).bounded
    refine ⟨⟨N, fun n hN ↦ ?_⟩, fun n ↦ ?_⟩
    · have := hn n hN
      exact (homotopyEquivSingularHomologyEquiv ℚ e n).toEquiv.subsingleton
    have := (h ℚ).finite n
    exact Module.Finite.equiv (homotopyEquivSingularHomologyEquiv ℚ e n).symm
  intro i ht
  fin_cases i <;>
    simp +decide only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, ↓reduceIte, Generators.changes,
      not_false_eq_true, not_true_eq_false, iff_true, iff_false] at ht ⊢
  · exact collectionwiseNormalSpace_of_paracompactSpace
  · exact cylinder_dim
  · exact LocalHomotopy.weak_of_simple
  · exact locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected
  · exact closedRetracts_of_t2
  · exact meta_of_para
  · exact VanDouwenDSpace.of_compact_t0
  · exact CompactHausdorff.frechetUrysohn_radial
  · exact simplyConnected_abelianFundamentalGroup
  · exact shrinking_of_normal_paracompact
  · exact Alpha.two_three (Alpha.half_two (Alpha.one_half Fan.alpha_prod))
  · exact fun h ↦ sphere_not_hSpace (prod_admitsHSpaceStructure_iff.mp h).2
  · have hb : #Fan.Bouquet ≤ 𝔠 := Fan.small hi secondCountable_t0_cardinalityAtMostContinuum
    have hs : #Tag.S ≤ 𝔠 := secondCountable_t0_cardinalityAtMostContinuum
    change #(Fan.Bouquet × Tag.S) < 2 ^ 𝔠
    rw [mk_prod, lift_id, lift_id]
    exact lt_of_le_of_lt (mul_le_mul' hb hs) (by rw [continuum_mul_self]; exact cantor _)
  · exact fun h ↦ not_countableExtent_of_exists_closed_discrete_continuum_le h
      (countableExtent_of_limitPointCompact limitPointCompact_of_countablyCompactSpace)
  · exact weightAtMostContinuum_prod
  · exact (inferInstance : BaireSpace W)
  · exact semiContractible_of_equiv e (LocalHomotopy.semi_of_lc
      (LocalHomotopy.lc_of_local Local.localContractible))
  · exact CountablePiCharacter.prod Fan.pi CountablePiCharacter.of_first
  · exact simplyConnected_trivialFirstHomology
  · intro h
    have : CozeroComplementedSpace W := h
    exact not_cozero (o := (0 : I)) le_rfl countable_exceptions dense_univ
      (cozero_factor (X := Fan.Bouquet) (Y := Tag.S))
  · exact prod_torsionFreeHomology_iff_of_contractible_left.mpr sphere_torsionFreeHomology
  · exact WeaklyLindelofSpace.of_lindelof
  · exact deleted
  · exact (inferInstance : CompactlyCoherentSpace W)
  · exact prod_finitelyGeneratedHomology_iff_of_contractible_left.mpr
      cw_compact_finitelyGeneratedHomology
  · exact prod_countableDimensional
  · exact HomeoGroups.compact_t2_compactOpenHomeoGroup

end TopologyByExample.IndependentProjection
