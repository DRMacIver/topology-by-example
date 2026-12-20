/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.DisjointParts
import TopologyByExample.Slices.Dispersion.ChainProfile
import TopologyByExample.Slices.Dispersion.PetalsArcs
import TopologyByExample.Slices.Dispersion.PetalsFacts
import all TopologyByExample.Slices.Dispersion.TailCover
import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.LeafBundle029
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.PolishSpacesDimDecomp
import all TopologyByExample.Theorems.ProjectionMeagreEdges
import TopologyByExample.Theorems.TinyBundle057
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Two countable unions of arcs

The finite-support subtree of the rigid dendrite is covered by nowhere dense
compact edges. It supplies a failure of Baireness without losing either arc
sign. The uniform bouquet of circles supplies infinite-rank homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Pilot

open PolishSpaces CWComplexes LocalHomotopy IndependentProjection.MeagreTree

private theorem tree_subpara : SubparacompactSpace Tree := by
  refine subparacompact_of_closed_cover (fun i ↦ (Subtype.val : range (edge i) → Tree))
    (fun i ↦ (compact_edge i).isClosed.isClosedEmbedding_subtypeVal) ?_ ?_
  · intro x
    obtain ⟨i, hi⟩ := mem_iUnion.mp (edge_cover.symm.subset (mem_univ x))
    exact ⟨i, ⟨x, hi⟩, rfl⟩
  · intro i
    have := isCompact_iff_compactSpace.mp (compact_edge i)
    exact subparacompact_compact

/-- Join the meagre tree to a line to force failure of the fixed point property. -/
theorem treeArcMix :
    ArcMix True False True True True True True True True True True True True True False := by
  have := RigidDendrite.secondCountableTopology
  have := RigidDendrite.metrizableSpace
  have := RigidDendrite.hasCountableDispersionSet
  have := RigidDendrite.dimAtMostOneSpace
  have := dimAtMostOne_secondCountable_regular_countableDimensional (X := RigidDendrite)
  have := contractible
  have := locallyPathConnected
  have := locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected (X := Tree)
  have := injectivelyPathConnectedSpace_of_t2_pathPreconnected (X := Tree)
  have u : Factor Tree True False True True True True True True True (FixedPointProperty Tree) :=
    ⟨iff_true_intro alphaOne_of_firstCountable,
      iff_false_intro fun _ ↦ not_isMeagre_of_isOpen isOpen_univ univ_nonempty meagre,
      iff_true_intro (countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal),
      iff_true_intro CountablePiWeight.of_second,
      iff_true_intro (hasCountableDispersionSet_subspace carrier),
      iff_true_intro (semi_of_weak weak_of_contractible),
      iff_true_intro SatV1.stronglyParacompactSpace_of_regular_lindelof,
      iff_true_intro tree_subpara,
      iff_true_intro CompactHausdorff.secondCountable_weightAtMostContinuum,
      contractible_simplyConnected, contractible_acyclic, Iff.rfl, root, isClosed_singleton⟩
  simpa only [and_true, and_false] using
    (u.arcMix (iff_true_intro inferInstance) (iff_true_intro inferInstance)).join lineArcMix

open PilotChain PilotPetals in
/-- The uniform bouquet retains both arc signs and has infinite-rank first homology. -/
theorem chainArcMix :
    ArcMix True True True True False True True True True True True False True True False := by
  obtain ⟨-, -, -, hz, -, -, hd, hm, _⟩ := circleSummand
  obtain ⟨ht, hh, hg⟩ := PilotChain.algebra
  have := Circle.nontrivial
  have := PilotPetals.arcConnectedSpace (1 : Circle)
  have := PilotPetals.locallyArcConnectedSpace (1 : Circle) inferInstance
  have v : Summand PilotChain.Space False True True False :=
    ⟨⟨PilotPetals.root 1⟩, PilotPetals.alpha _, baireSpace _, countableDimensionalSpace _ hz,
      countablePiWeight _, iff_false_intro hg, iff_true_intro (dispersion _ (hd.mpr trivial)),
      semiContractible hm pointed, stronglyParacompact _, subparacompact _,
      iff_true_intro ht, iff_false_intro hh, weightAtMostContinuum _⟩
  exact v.arcMix (iff_false_intro PilotChain.not_fixedPointProperty)

assert_standard_axioms treeArcMix
assert_standard_axioms chainArcMix

end TopologyByExample.Pilot
