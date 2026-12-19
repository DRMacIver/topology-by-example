/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFanRigid
import all TopologyByExample.Operators.GapTransfers
import TopologyByExample.Spaces.BaseLevels
import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Theorems.ProjectionTagTopology
import TopologyByExample.Theorems.Collectionwise
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.LeafBundle003
import TopologyByExample.Theorems.LeafBundle025
import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.TinyBundle009
import TopologyByExample.Theorems.TinyBundle057
import TopologyByExample.Theorems.TinyBundle067
import TopologyByExample.Theorems.UltrametricPairs
import Mathlib.Tactic.FinCases

/-!
# Uncountable metric stars

One point from each arm gives an uncountable closed discrete set, ruling
out weak Lindelöfness. Its size reaches the continuum exactly when the
index set does. Above the continuum the disjoint open arms also preclude
a base of size at most the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.IndependentProjection

open CWComplexes CWManifolds WedgeAt Fan Fan.Space RigidDendrite

namespace Fan

private theorem metric_inputs (ι : Type) [Uncountable ι] (hc : #ι ≤ 𝔠 ∨ 2 ^ 𝔠 ≤ #ι) :
    Inputs (fun i ↦ (i = 14 ∨ i = 16) ∧ ¬ #ι ≤ 𝔠 ∨ i = 15 ∧ 𝔠 ≤ #ι ∨ i = 25) := by
  have := sphere_cwComplexSpace
  have := sphere_simplyConnected
  have := cw_locallyPathConnected (X := Tag.S)
  have := RigidDendrite.metrizableSpace
  have := RigidDendrite.secondCountableTopology
  have := RigidDendrite.nontrivial
  have := RigidDendrite.pathConnectedSpace
  have := RigidDendrite.compactSpace
  have := MeagreTree.ambient_locallyPathConnected
  let X := Tree (⊥ : Filter ι) univ
  have : MetrizableSpace X := Fan.metrizable
  have : Nontrivial X := Function.Injective.nontrivial
    (show Function.LeftInverse fold (arm (Classical.arbitrary ι) : RigidDendrite → X)
      from fold_arm _).injective
  have : PathConnectedSpace X := Fan.connected
  have : LocallyPathConnectedSpace X := Fan.locallyPathConnected isPathConnected_univ (mem_univ _)
  have : BaireSpace X := Fan.baire
  have : FiniteDimensionalSpace X := tree_dim
  have : CountableDimensionalSpace X := tree_countable
  have : CompactOpenHomeoGroup X := tree_group bot_le fun D h ↦ ⟨∅, trivial, by simpa⟩
  let H : Tag.Contraction (hub : X) := Fan.contraction bot_le radial fun _ _ _ ↦ trivial
  have : ContractibleSpace X :=
    (contractible_iff_id_nullhomotopic X).mpr ⟨hub, ⟨H.toHomotopy.symm⟩⟩
  let s := Classical.arbitrary Tag.S
  let W := Tagged (⊥ : Filter ι) univ root s
  have he : IsClosedEmbedding (fun z : W ↦ (retractLeft z, retractRight z)) := Tag.axes
  have hm : IsClosedEmbedding (inr : X → W) := isClosedEmbedding_inr isClosed_singleton
  have : MetrizableSpace W := he.isEmbedding.metrizableSpace
  have : LocallyPathConnectedSpace W :=
    (WedgeAt.locallyPathConnectedSpace_iff isClosed_singleton isClosed_singleton).mpr
      ⟨inferInstance, inferInstance⟩
  have := monotoneNormal_of_metrizable (X := W)
  have := sigmaLocallyFiniteBase_of_metrizableSpace (X := W)
  have := SigmaLocallyFiniteKNetwork.of_basis (X := W)
  have := SigmaLocallyFiniteKNetwork.network (X := W)
  have : CollectionwiseNormalSpace W := collectionwise_of_monotoneNormal
  let e := Tag.equiv (s := s) H
  have : SimplyConnectedSpace W := e.simplyConnectedSpace_iff.mpr sphere_simplyConnected
  have smallW (h : #ι ≤ 𝔠) : #W ≤ 𝔠 :=
    tagged_small h CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum
  obtain ⟨D, hd, hi, hl⟩ := cross_section univ root ι
  refine ⟨W, inferInstance, finiteClopens_of_preconnected _, fun _ ↦ Tag.finite H, fun i hi' ↦ ?_⟩
  fin_cases i <;>
    simp +decide only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, ↓reduceIte, true_and, false_and,
      not_false_eq_true, not_true_eq_false, iff_true, iff_false, false_or, or_false, or_true,
      not_not] at hi' ⊢
  · exact (inferInstance : CollectionwiseNormalSpace W)
  · exact Tag.dim
  · exact LocalHomotopy.weak_of_simple
  · exact locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected
  · exact closedRetracts_of_t2
  · exact SigmaLocallyFiniteBase.metaLindelof
  · exact vanDouwen_of_t1_sigmaLocallyFiniteNetwork
  · exact CompactHausdorff.frechetUrysohn_radial
  · exact simplyConnected_abelianFundamentalGroup
  · exact shrinking_of_perfectlyNormal
  · exact Alpha.two_three (Alpha.half_two (Alpha.one_half Alpha.firstCountable))
  · exact Tag.not_hSpace H
  · exact ⟨fun h ↦ hc.resolve_right (fun h' ↦ h.not_ge (h'.trans Fan.large)),
      fun h ↦ (smallW h).trans_lt (cantor _)⟩
  · exact ⟨fun ⟨_, _, h, hk⟩ ↦ hk.trans (discrete_le h),
      fun h ↦ GapTransfers.closedDiscreteContinuum_of_isClosedEmbedding hm ⟨D, hd, hi, h.trans hl⟩⟩
  · constructor
    · intro hw
      have : WeightAtMostContinuum W := hw
      have := GapTransfers.weightAtMostContinuum_of_isEmbedding hm.isEmbedding
      exact index_bound (F := (⊥ : Filter ι)) (P := univ) (o := root)
    exact fun h ↦ firstCountable_cardAtMostContinuum_weightAtMostContinuum (smallW h)
  · exact Tag.baire
  · exact semiContractible_of_equiv e (LocalHomotopy.semi_of_lc
      (LocalHomotopy.lc_of_local Local.localContractible))
  · exact CountablePiCharacter.of_first
  · exact simplyConnected_trivialFirstHomology
  · exact perfectlyNormal_cozeroComplemented
  · exact (torsionFreeHomologySpace_iff_of_homotopyEquiv e).mpr sphere_torsionFreeHomology
  · apply not_weak (hm.isClosed_iff_image_isClosed.mp hd) (hi.image hm.isInducing)
    rw [mk_image_eq hm.injective]
    exact lt_of_lt_of_le (aleph0_lt_mk_iff.mpr inferInstance) hl
  · exact (inferInstance : CompletelyNormalSpace W)
  · exact (inferInstance : CompactlyCoherentSpace W)
  · exact (finitelyGeneratedHomologySpace_iff_of_homotopyEquiv e).mpr
      cw_compact_finitelyGeneratedHomology
  · exact Tag.countableDim
  · exact Tag.compactOpen

end Fan

/-- Continuum many rigid arms give a closed discrete continuum. -/
theorem inputs_realMetric : Inputs (Generators.changes [16, 26]) := by
  convert Fan.metric_inputs ℝ (.inl mk_real.le) using 1
  funext i
  fin_cases i <;> simp [Generators.changes, mk_real]

/-- A larger star also exceeds both cardinal bounds. -/
theorem inputs_largeMetric : Inputs (Generators.changes [15, 16, 17, 26]) := by
  have h : #(Set ℝ) = 2 ^ 𝔠 := by rw [mk_set, mk_real]
  have : Uncountable (Set ℝ) := aleph0_lt_mk_iff.mp (by
    rw [h]
    exact lt_trans aleph0_lt_continuum (cantor _))
  convert Fan.metric_inputs (Set ℝ) (.inr h.ge) using 1
  funext i
  fin_cases i <;> simp [Generators.changes, h, (cantor 𝔠).not_ge, (cantor 𝔠).le]

/-- If the continuum exceeds the first uncountable cardinal, the metric
star can fail weak Lindelöfness while having no closed discrete continuum. -/
theorem inputs_smallMetric (hc : ¬ 𝔠 = aleph.{0} 1) : Inputs (Generators.changes [26]) := by
  have h := aleph_one_le_continuum.lt_of_ne (Ne.symm hc)
  convert Fan.metric_inputs OmegaOne (.inl (mk_omega.le.trans h.le)) using 1
  funext i
  fin_cases i <;> simp [Generators.changes, mk_omega, h, aleph0_lt_continuum]

end TopologyByExample.IndependentProjection
