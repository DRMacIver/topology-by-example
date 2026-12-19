/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFanRigid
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
# Compact stars with a two-sphere at the hub

Finite exceptions give compactness even with arbitrarily many arms.
An uncountable index set obstructs cozero complementation, and a
sufficiently large one also exceeds both cardinal bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.IndependentProjection

open CWComplexes CWManifolds WedgeAt Fan Fan.Space RigidDendrite

namespace Fan

theorem countable_exceptions {ι : Type} : (cocountable : Filter ι) ≤ cofinite :=
  fun _ ht ↦ mem_cocountable.mpr (mem_cofinite.mp ht).countable

private theorem compact_inputs (ι : Type) [Uncountable ι] (hc : #ι ≤ 𝔠 ∨ 2 ^ 𝔠 ≤ #ι) :
    Inputs (fun i ↦ (i = 14 ∨ i = 16) ∧ ¬ #ι ≤ 𝔠 ∨ i = 22) := by
  have := sphere_cwComplexSpace
  have := sphere_simplyConnected
  have := cw_locallyPathConnected (X := Tag.S)
  have := RigidDendrite.metrizableSpace
  have := RigidDendrite.secondCountableTopology
  have := RigidDendrite.nontrivial
  have := RigidDendrite.pathConnectedSpace
  have := RigidDendrite.compactSpace
  have := MeagreTree.ambient_locallyPathConnected
  let X := Tree (cofinite : Filter ι) univ
  have : T2Space X := Fan.hausdorff le_rfl
  have : CompactSpace X := Fan.compact
  have : Nontrivial X := Function.Injective.nontrivial
    (show Function.LeftInverse fold (arm (Classical.arbitrary ι) : RigidDendrite → X)
      from fold_arm _).injective
  have : PathConnectedSpace X := Fan.connected
  have : LocallyPathConnectedSpace X := Fan.locallyPathConnected isPathConnected_univ (mem_univ _)
  have : FiniteDimensionalSpace X := tree_dim
  have : CountableDimensionalSpace X := tree_countable
  have : CountablePiCharacter X := Fan.pi
  have : FrechetUrysohnSpace X := Fan.frechet isOpen_univ
  let H : Tag.Contraction (hub : X) := Fan.contraction le_rfl radial fun _ _ _ ↦ trivial
  let s := Classical.arbitrary Tag.S
  let W := Tagged (cofinite : Filter ι) univ root s
  have he : IsClosedEmbedding (fun z : W ↦ (retractLeft z, retractRight z)) := Tag.axes
  have hm : IsClosedEmbedding (inr : X → W) := isClosedEmbedding_inr isClosed_singleton
  have : T2Space W := he.isEmbedding.t2Space
  have : CompactSpace W := he.compactSpace
  have : LocallyPathConnectedSpace W :=
    (WedgeAt.locallyPathConnectedSpace_iff isClosed_singleton isClosed_singleton).mpr
      ⟨inferInstance, inferInstance⟩
  have : FrechetUrysohnSpace W := Tag.frechet
  have : ParaLindelofSpace W := para_of_lindelof
  let e := Tag.equiv (s := s) H
  have : SimplyConnectedSpace W := e.simplyConnectedSpace_iff.mpr sphere_simplyConnected
  have ha : Alpha.Space .one W := Fan.alpha isOpen_univ
  refine ⟨W, inferInstance, finiteClopens_of_preconnected _, fun _ ↦ Tag.finite H, fun i hi ↦ ?_⟩
  fin_cases i <;>
    simp +decide only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, ↓reduceIte, true_and, false_and,
      not_false_eq_true, not_true_eq_false, iff_true, iff_false, or_false, or_true,
      not_not] at hi ⊢
  · exact collectionwiseNormalSpace_of_paracompactSpace
  · exact Tag.dim
  · exact LocalHomotopy.weak_of_simple
  · exact locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected
  · exact closedRetracts_of_t2
  · exact meta_of_para
  · exact VanDouwenDSpace.of_compact_t0
  · exact CompactHausdorff.frechetUrysohn_radial
  · exact simplyConnected_abelianFundamentalGroup
  · exact shrinking_of_normal_paracompact
  · exact Alpha.two_three (Alpha.half_two (Alpha.one_half ha))
  · exact Tag.not_hSpace H
  · refine ⟨fun h ↦ hc.resolve_right (fun h' ↦ h.not_ge (h'.trans Fan.large)), fun h ↦ ?_⟩
    exact (tagged_small h CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum).trans_lt
      (cantor _)
  · exact fun h ↦ not_countableExtent_of_exists_closed_discrete_continuum_le h
      (countableExtent_of_limitPointCompact limitPointCompact_of_countablyCompactSpace)
  · constructor
    · intro hw
      have : WeightAtMostContinuum W := hw
      have := GapTransfers.weightAtMostContinuum_of_isEmbedding hm.isEmbedding
      exact index_bound (F := (cofinite : Filter ι)) (P := univ) (o := root)
    exact cofinite_tagged_weight isOpen_univ
  · exact Tag.baire
  · exact semiContractible_of_equiv e (LocalHomotopy.semi_of_lc
      (LocalHomotopy.lc_of_local Local.localContractible))
  · exact Tag.pi
  · exact simplyConnected_trivialFirstHomology
  · exact not_cozero_tag le_rfl countable_exceptions dense_univ
  · exact (torsionFreeHomologySpace_iff_of_homotopyEquiv e).mpr sphere_torsionFreeHomology
  · exact WeaklyLindelofSpace.of_lindelof
  · exact tagged_completelyNormal
  · exact (inferInstance : CompactlyCoherentSpace W)
  · exact (finitelyGeneratedHomologySpace_iff_of_homotopyEquiv e).mpr
      cw_compact_finitelyGeneratedHomology
  · exact Tag.countableDim
  · exact HomeoGroups.compact_t2_compactOpenHomeoGroup

end Fan

/-- A compact star changing only cozero complementation. -/
theorem inputs_compactStar : Inputs (Generators.changes [23]) := by
  have h := mk_omega.le.trans aleph_one_le_continuum
  convert Fan.compact_inputs OmegaOne (.inl h) using 1
  funext i
  fin_cases i <;> simp [Generators.changes, h]

/-- Use a power set of reals to break the two cardinal bounds as well. -/
theorem inputs_largeCompactStar : Inputs (Generators.changes [15, 17, 23]) := by
  have h : #(Set ℝ) = 2 ^ 𝔠 := by rw [mk_set, mk_real]
  have : Uncountable (Set ℝ) := aleph0_lt_mk_iff.mp (by
    rw [h]
    exact lt_trans aleph0_lt_continuum (cantor _))
  convert Fan.compact_inputs (Set ℝ) (.inr h.ge) using 1
  funext i
  fin_cases i <;> simp [Generators.changes, h, (cantor 𝔠).not_ge]

end TopologyByExample.IndependentProjection
