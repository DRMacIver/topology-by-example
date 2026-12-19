/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionAssembly
public import TopologyByExample.Theorems.ProjectionGenerators
import TopologyByExample.Theorems.ProjectionMeagreEdges
import TopologyByExample.Theorems.ProjectionMeagreRigid
import TopologyByExample.Theorems.ProjectionTagGroups
import TopologyByExample.Theorems.ProjectionTagTopology
import Mathlib.Tactic.FinCases
import TopologyByExample.Spaces.BaseLevels
import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Theorems.Collectionwise
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.LeafBundle003
import TopologyByExample.Theorems.LeafBundle025
import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.PolishSpacesDimDecomp
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.TinyBundle009
import TopologyByExample.Theorems.TinyBundle057
import TopologyByExample.Theorems.UltrametricPairs
import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Changing only the Baire property

Attach a sphere at the root of the finite-support tree of the rigid dendrite.
Away from the root the tree gives a nonempty open meagre subspace. Rigidity
ensures continuity of the homeomorphism group operations on the tree, and
attaching the sphere preserves this continuity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.IndependentProjection

open CWComplexes CWManifolds WedgeAt MeagreTree

private abbrev MeagreWedge (s : Tag.S) := WedgeAt Tag.S Tree s root

private theorem not_baire_wedge (s : Tag.S) : ¬ BaireSpace (MeagreWedge s) := by
  intro _
  have he : IsClosedEmbedding (inr : Tree → MeagreWedge s) :=
    isClosedEmbedding_inr isClosed_singleton
  have ho : IsOpen ((inr : Tree → MeagreWedge s) '' {root}ᶜ) :=
    isOpen_image_inr_of_notMem isOpen_compl_singleton (by simp)
  have := MeagreTree.nontrivial
  obtain ⟨x, hx⟩ := exists_ne root
  exact not_isMeagre_of_isOpen ho ⟨_, x, hx, rfl⟩
    (he.isEmbedding.isInducing.isMeagre_image (meagre.mono (subset_univ _)))

/-- The rooted meagre tree with a two-sphere attached changes only the Baire property. -/
theorem inputs_meagre : Inputs (Generators.changes [19]) := by
  have := sphere_cwComplexSpace
  have := sphere_simplyConnected
  have := cw_locallyPathConnected (X := Tag.S)
  have := MeagreTree.nontrivial
  have := MeagreTree.contractible
  have := MeagreTree.locallyPathConnected
  have := MeagreTree.finiteDimensional
  have := MeagreTree.rigid
  have : MetrizableSpace Tree := by
    have := RigidDendrite.metrizableSpace
    exact IsEmbedding.subtypeVal.metrizableSpace
  have : SecondCountableTopology Tree := by
    have := RigidDendrite.secondCountableTopology
    exact IsEmbedding.subtypeVal.secondCountableTopology
  have := HomeoGroups.rigid_compactOpenHomeoGroup (X := Tree)
  let s := Classical.arbitrary Tag.S
  have he : IsClosedEmbedding (fun w : MeagreWedge s ↦ (retractLeft w, retractRight w)) :=
    Tag.axes
  have := he.isEmbedding.metrizableSpace
  have := he.isEmbedding.secondCountableTopology
  have := Tag.dim (s := s) (x := root)
  have := monotoneNormal_of_metrizable (X := MeagreWedge s)
  have := sigmaLocallyFiniteBase_of_metrizableSpace (X := MeagreWedge s)
  have := SigmaLocallyFiniteKNetwork.of_basis (X := MeagreWedge s)
  have := SigmaLocallyFiniteKNetwork.network (X := MeagreWedge s)
  have : LocallyPathConnectedSpace (MeagreWedge s) :=
    (WedgeAt.locallyPathConnectedSpace_iff isClosed_singleton isClosed_singleton).mpr
      ⟨inferInstance, inferInstance⟩
  let e := Tag.equiv (s := s) contraction
  have : SimplyConnectedSpace (MeagreWedge s) :=
    e.simplyConnectedSpace_iff.mpr sphere_simplyConnected
  refine ⟨MeagreWedge s, inferInstance, finiteClopens_of_preconnected _,
    fun _ ↦ Tag.finite contraction, fun i hi ↦ ?_⟩
  fin_cases i <;> simp +decide only [Generators.changes, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
    ↓reduceIte, not_false_eq_true, not_true_eq_false, iff_true, iff_false] at hi ⊢
  · exact collectionwise_of_monotoneNormal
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
  · exact Tag.not_hSpace contraction
  · exact (CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum
      (X := MeagreWedge s)).trans_lt (cantor _)
  · exact fun h ↦ not_normalSpace_of_exists_closed_discrete_continuum_le h inferInstance
  · exact CompactHausdorff.secondCountable_weightAtMostContinuum
  · exact not_baire_wedge s
  · exact semiContractible_of_equiv e (LocalHomotopy.semi_of_lc
      (LocalHomotopy.lc_of_local Local.localContractible))
  · exact CountablePiCharacter.of_first
  · exact simplyConnected_trivialFirstHomology
  · exact perfectlyNormal_cozeroComplemented
  · exact (torsionFreeHomologySpace_iff_of_homotopyEquiv e).mpr sphere_torsionFreeHomology
  · exact WeaklyLindelofSpace.of_lindelof
  · exact (inferInstance : CompletelyNormalSpace (MeagreWedge s))
  · exact (inferInstance : CompactlyCoherentSpace (MeagreWedge s))
  · exact (finitelyGeneratedHomologySpace_iff_of_homotopyEquiv e).mpr
      cw_compact_finitelyGeneratedHomology
  · exact PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional
  · exact Tag.compactOpen

end TopologyByExample.IndependentProjection
