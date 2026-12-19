/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionAssembly
public import TopologyByExample.Theorems.ProjectionGenerators
import TopologyByExample.Theorems.ProjectionMeagreOrder
import TopologyByExample.Theorems.ProjectionMeagreAlpha
import TopologyByExample.Theorems.ProjectionMeagreCategory
import TopologyByExample.Theorems.ProjectionTagGroups
import Mathlib.Tactic.FinCases
import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.Consolidated.Sweep30Part03
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.LeafBundle003
import TopologyByExample.Theorems.LeafBundle025
import TopologyByExample.Theorems.NetworkKernels
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.PolishSpacesCompactDim
import TopologyByExample.Theorems.PolishSpacesDimDecomp
import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SigmaCompactSubmetrizable
import TopologyByExample.Theorems.SparseTwin013
import TopologyByExample.Theorems.SparseTwin016
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.TinyBundle009
import TopologyByExample.Theorems.TinyBundle057
import TopologyByExample.Theorems.TinyBundle062
import TopologyByExample.Theorems.UltrametricPairs
import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Two nonradial spaces with the first α-property

Both examples are obtained by attaching a sphere to a tree with a compact
exhaustion. In one the tree has a dense open metrizable part. In the other
the tree is meagre and has no point of countable π-character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.IndependentProjection

open CWComplexes CWManifolds WedgeAt

namespace WeakTree

private theorem dimension (b : Bool) [RegularSpace (Tree b)] [SigmaCompactSpace (Tree b)] :
    FiniteDimensionalSpace (Tree b) := by
  have : HasCountableDispersionSet (Tree b) := by
    obtain ⟨D, hd, ht⟩ := RigidDendrite.hasCountableDispersionSet.exists_set
    refine ⟨Tree.val ⁻¹' D, hd.preimage injective, fun t hsub hc x hx y hy ↦ ?_⟩
    exact injective (ht _ (image_subset_iff.mpr hsub)
      (hc.image Tree.val continuous_val.continuousOn)
      (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
  have : DimAtMostOneSpace (Tree b) :=
    PolishSpaces.sigmaCompact_regular_t1_hasCountableDispersionSet_dimAtMostOne
  exact PolishSpaces.dimAtMostOne_finiteDimensional

private theorem countable_dimension (b : Bool) : CountableDimensionalSpace (Tree b) := by
  have := RigidDendrite.secondCountableTopology
  have := RigidDendrite.dimAtMostOneSpace
  have := PolishSpaces.dimAtMostOne_finiteDimensional (X := RigidDendrite)
  have := PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional
    (X := RigidDendrite)
  exact OpenProblems.Solutions.Sweep30F1Toolkit.countableDimensional_of_countable_union
    (cover b) fun n ↦ PolishSpaces.countableDimensionalSpace_of_isEmbedding
      (pieceEmbedding b n).isEmbedding

private theorem coherent (b : Bool) (s : Tag.S) : CompactlyCoherentSpace (W b s) := by
  refine .of_isOpen_forall_compactSpace fun U hu ↦ (WedgeAt.isOpen_iff U).mpr
    ⟨hu Tag.S _ WedgeAt.continuous_inl, open_iff.mpr fun n ↦ ?_⟩
  have := compact_stage b n
  exact hu (stage b n) _ (WedgeAt.continuous_inr.comp (continuous_inc b n))

private def changes (b : Bool) : Pattern :=
  fun i ↦ i = 7 ∨ (b = false ∧ (i = 18 ∨ i = 20))

private theorem inputs (b : Bool) : Inputs (changes b) := by
  have := sphere_cwComplexSpace
  have := sphere_simplyConnected
  have := cw_locallyPathConnected (X := Tag.S)
  have := RigidDendrite.secondCountableTopology
  have : SigmaCompactSpace (Tree b) := SigmaCompactSpace_iff_exists_compact_covering.mpr
    ⟨_, compact_piece b, cover b⟩
  have := SatA.omega_normal (kOmega b)
  have := dimension b
  have := countable_dimension b
  have := rigid b
  have := HomeoGroups.rigid_compactOpenHomeoGroup (X := Tree b)
  let s := Classical.arbitrary Tag.S
  have he : IsClosedEmbedding (fun w : W b s ↦ (retractLeft w, retractRight w)) := Tag.axes
  have := he.sigmaCompactSpace
  have := he.isEmbedding.t2Space
  have : RegularSpace (W b s) :=
    (WedgeAt.regularSpace_iff isClosed_singleton isClosed_singleton).mpr
      ⟨inferInstance, inferInstance⟩
  have hf : Continuous (fun w : W b s ↦ (retractLeft w, (retractRight w).val)) :=
    continuous_retractLeft.prodMk (continuous_val.comp continuous_retractRight)
  have hinj : Function.Injective (fun w : W b s ↦ (retractLeft w, (retractRight w).val)) := by
    intro w z h
    obtain ⟨h₁, h₂⟩ := Prod.mk.inj h
    exact he.injective (Prod.ext h₁ (injective h₂))
  have := CountableNetwork.of_continuous_injective hf hinj
  have := CountableNetwork.hereditarilyLindelof (X := W b s)
  have := perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace (X := W b s)
  have := SigmaLocallyFiniteNetwork.of_countable (X := W b s)
  have := para_of_paracompact (X := W b s)
  have := alpha b Tag.S
  have : Alpha.Space .one (W b s) := Alpha.of_embedding he.isEmbedding
  have : LocallyPathConnectedSpace (W b s) :=
    (WedgeAt.locallyPathConnectedSpace_iff isClosed_singleton isClosed_singleton).mpr
      ⟨inferInstance, inferInstance⟩
  let e := Tag.equiv (s := s) (contraction b)
  have : SimplyConnectedSpace (W b s) := e.simplyConnectedSpace_iff.mpr sphere_simplyConnected
  refine ⟨W b s, inferInstance, finiteClopens_of_preconnected _, fun _ ↦ Tag.finite (contraction b),
    fun i hi ↦ ?_⟩
  fin_cases i <;>
    simp +decide only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, ↓reduceIte, changes,
      and_true, and_false, false_or, or_false, not_false_eq_true, not_true_eq_false,
      iff_true, iff_false] at hi ⊢
  · exact collectionwiseNormalSpace_of_paracompactSpace
  · exact Tag.dim
  · exact LocalHomotopy.weak_of_simple
  · exact locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected
  · exact closedRetracts_of_t2
  · exact meta_of_para
  · exact vanDouwen_of_t1_sigmaLocallyFiniteNetwork
  · intro h
    have : RadialSpace (W b s) := h
    have := RadialSpace.frechetUrysohnSpace_of_perfectlyNormalSpace (X := W b s)
    exact not_frechet b (isClosedEmbedding_inr (y₀ := root b) (x₀ := s)
      isClosed_singleton).isEmbedding.isInducing.frechetUrysohnSpace
  · exact simplyConnected_abelianFundamentalGroup
  · exact shrinking_of_perfectlyNormal
  · exact Alpha.two_three (Alpha.half_two (Alpha.one_half inferInstance))
  · exact Tag.not_hSpace (contraction b)
  · exact ((mk_le_of_injective hinj).trans
      CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum).trans_lt (cantor _)
  · exact fun h ↦ not_countableExtent_of_exists_closed_discrete_continuum_le h
      countableExtent_of_lindelofSpace
  · exact CountableNetwork.weightAtMostContinuum
  · exact (baire b s).trans (by simp)
  · exact semiContractible_of_equiv e (LocalHomotopy.semi_of_lc
      (LocalHomotopy.lc_of_local Local.localContractible))
  · exact (pi b s).trans (by simp)
  · exact simplyConnected_trivialFirstHomology
  · exact perfectlyNormal_cozeroComplemented
  · exact (torsionFreeHomologySpace_iff_of_homotopyEquiv e).mpr sphere_torsionFreeHomology
  · exact WeaklyLindelofSpace.of_lindelof
  · exact (inferInstance : CompletelyNormalSpace (W b s))
  · exact coherent b s
  · exact (finitelyGeneratedHomologySpace_iff_of_homotopyEquiv e).mpr
      cw_compact_finitelyGeneratedHomology
  · exact Tag.countableDim
  · exact Tag.compactOpen

end WeakTree

/-- The weak tree of finite edges changes radiality, Baire and countable π-character. -/
theorem inputs_weak_tree : Inputs (Generators.changes [8, 19, 21]) := by
  rw [show Generators.changes [8, 19, 21] = WeakTree.changes false by
    funext i; simp [Generators.changes, WeakTree.changes, Fin.ext_iff]]
  exact WeakTree.inputs false

/-- The weak topology at the spine endpoint changes only radiality. -/
theorem inputs_weak_spine : Inputs (Generators.changes [8]) := by
  rw [show Generators.changes [8] = WeakTree.changes true by
    funext i; simp [Generators.changes, WeakTree.changes, Fin.ext_iff]]
  exact WeakTree.inputs true

end TopologyByExample.IndependentProjection
