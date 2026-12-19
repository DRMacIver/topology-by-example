/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionMetricStarGroup
public import TopologyByExample.Theorems.ProjectionGenerators
import Mathlib.Tactic.FinCases
import TopologyByExample.Theorems.ProjectionFanArms
import TopologyByExample.Theorems.ProjectionFanLocal
import TopologyByExample.Theorems.ProjectionFanMetric
import TopologyByExample.Theorems.Collectionwise
import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.CWNormal
import TopologyByExample.Theorems.LeafBundle003
import TopologyByExample.Theorems.LeafBundle025
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesDimDecomp
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.SparseTwin032
import TopologyByExample.Theorems.TinyBundle009
import TopologyByExample.Theorems.TinyBundle057
import TopologyByExample.Theorems.UltrametricPairs
import TopologyByExample.Theorems.WeaklyLindelof

/-!
# A single change in the compact-open group coordinate

The countable star with a uniform radius is separable and metrizable.
Contract its intervals towards the centre, fixing the sphere attached
there. The sphere determines the global homotopy properties.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.IndependentProjection

open CWComplexes CWManifolds PolishSpaces Fan.Space

namespace MetricStar

private def contract : Tag.Contraction (0 : I) where
  toFun z := z.1 * z.2
  continuous_toFun := continuous_fst.mul continuous_snd
  map_zero_left _ := by simp
  map_one_left _ := by simp
  prop' := by
    intro t x hx
    change x = 0 at hx
    simp [hx]

private theorem countable : SecondCountableTopology Star := by
  let f : ℕ × I → Star := fun p ↦ Fan.arm p.1 p.2
  have hc : Continuous f := continuous_prod_of_discrete_left.mpr Fan.continuous_arm
  have hs : Function.Surjective f := by
    intro z
    obtain ⟨n, t, hz⟩ := Fan.covered z
    exact ⟨(n, t), hz⟩
  have : SeparableSpace Star := hs.denseRange.separableSpace hc
  have : MetrizableSpace Star := Fan.metrizable
  let := metrizableSpaceMetric Star
  exact UniformSpace.secondCountable_of_separable _

private theorem dim : FiniteDimensionalSpace Star := by
  let D := {t : I // t ≠ 0}
  have : EmbeddableInRealLine D :=
    ⟨_, IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal⟩
  have : DimAtMostOneSpace D := embeddableInRealLine_dimAtMostOne
  have : FiniteDimensionalSpace D := dimAtMostOne_finiteDimensional
  exact Fan.dim

end MetricStar

/-- The metric interval star with a two-sphere at its centre changes
only the compact-open homeomorphism group coordinate. -/
theorem inputs_metricStar : Inputs (Generators.changes [32]) := by
  have := sphere_cwComplexSpace
  have := sphere_simplyConnected
  have := unitInterval_cwComplexSpace
  have := unitInterval_contractible
  have := cw_locallyPathConnected (X := I)
  have := cw_locallyPathConnected (X := Tag.S)
  let X := MetricStar.Star
  have : MetrizableSpace X := Fan.metrizable
  have : SecondCountableTopology X := MetricStar.countable
  have : Nontrivial X := Function.Injective.nontrivial
    (show Function.LeftInverse Fan.fold (Fan.arm 0 : I → X) from Fan.fold_arm 0).injective
  have : PathConnectedSpace X := Fan.connected
  have : LocallyPathConnectedSpace X := Fan.locallyPathConnected isPathConnected_univ (mem_univ _)
  have : BaireSpace X := Fan.baire
  have : FiniteDimensionalSpace X := MetricStar.dim
  let s := Classical.arbitrary Tag.S
  let W := WedgeAt Tag.S X s hub
  have he : IsClosedEmbedding (fun z : W ↦ (WedgeAt.retractLeft z, WedgeAt.retractRight z)) :=
    Tag.axes
  have : MetrizableSpace W := he.isEmbedding.metrizableSpace
  have : SecondCountableTopology W := he.isInducing.secondCountableTopology
  have : LocallyPathConnectedSpace W :=
    (WedgeAt.locallyPathConnectedSpace_iff isClosed_singleton isClosed_singleton).mpr
      ⟨inferInstance, inferInstance⟩
  have : FiniteDimensionalSpace W := Tag.dim
  have := monotoneNormal_of_metrizable (X := W)
  have := sigmaLocallyFiniteBase_of_metrizableSpace (X := W)
  have := SigmaLocallyFiniteKNetwork.of_basis (X := W)
  have := SigmaLocallyFiniteKNetwork.network (X := W)
  have : CountableSpread W := countableSpread_of_hereditarilyLindelof
  let H : Tag.Contraction (hub : X) :=
    Fan.contraction bot_le MetricStar.contract fun _ _ _ ↦ trivial
  let e := Tag.equiv (s := s) H
  have : SimplyConnectedSpace W := e.simplyConnectedSpace_iff.mpr sphere_simplyConnected
  refine ⟨W, inferInstance, finiteClopens_of_preconnected _, fun _ ↦ Tag.finite H, fun i hi ↦ ?_⟩
  fin_cases i <;>
    simp +decide only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, ↓reduceIte, Generators.changes,
      not_false_eq_true, not_true_eq_false, iff_true, iff_false] at hi ⊢
  · exact collectionwise_of_monotoneNormal
  · exact (inferInstance : FiniteDimensionalSpace W)
  · exact LocalHomotopy.weak_of_simple
  · exact locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected
  · exact closedRetracts_of_t2
  · have : ParaLindelofSpace W := para_of_lindelof
    exact meta_of_para
  · exact vanDouwen_of_t1_sigmaLocallyFiniteNetwork
  · exact CompactHausdorff.frechetUrysohn_radial
  · exact simplyConnected_abelianFundamentalGroup
  · exact shrinking_of_perfectlyNormal
  · exact Alpha.two_three (Alpha.half_two (Alpha.one_half Alpha.firstCountable))
  · exact Tag.not_hSpace H
  · exact (CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum
      (X := W)).trans_lt (Cardinal.cantor _)
  · exact fun h ↦ not_countableExtent_of_exists_closed_discrete_continuum_le h
      countableExtent_of_countableSpread
  · exact CompactHausdorff.secondCountable_weightAtMostContinuum
  · exact Tag.baire
  · exact semiContractible_of_equiv e (LocalHomotopy.semi_of_lc
      (LocalHomotopy.lc_of_local Local.localContractible))
  · exact CountablePiCharacter.of_first
  · exact (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr sphere_trivialFirstHomology
  · exact perfectlyNormal_cozeroComplemented
  · exact (torsionFreeHomologySpace_iff_of_homotopyEquiv e).mpr sphere_torsionFreeHomology
  · exact WeaklyLindelofSpace.of_lindelof
  · exact (inferInstance : CompletelyNormalSpace W)
  · exact (inferInstance : CompactlyCoherentSpace W)
  · exact (finitelyGeneratedHomologySpace_iff_of_homotopyEquiv e).mpr
      sphere_finitelyGeneratedHomology
  · exact finiteDimensional_secondCountable_regular_countableDimensional
  · exact MetricStar.not_group

end TopologyByExample.IndependentProjection
