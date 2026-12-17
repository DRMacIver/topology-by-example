/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ApexWedgeCover
public import TopologyByExample.Spaces.FanTestTree
public import TopologyByExample.Theorems.UniformBridgeProfile
public import TopologyByExample.Theorems.MediumCluster10MainClosures

/-!
# The fan test tree joined to the uniform bridge tree

The two trees share a uniform ultrafilter. Identifying corresponding apexes gives
a biconnected space with the size of the fan test tree and uncountable tightness
inherited from the uniform tree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter Cardinal
open TopologyByExample.UniformUltrafilterOmegaOne

namespace TopologyByExample.FanUniformWedge

open FanTests.Tree

/-- The tree obtained by identifying corresponding apexes of the two trees. -/
abbrev Space := ApexWedge FanTests.Tree.apex UniformBridgeTree.apex

theorem leftClosed : IsClosedEmbedding (ApexWedge.left : FanTests.Tree → Space) :=
  ApexWedge.closed_left UniformBridgeTree.apex_injective UniformBridgeTree.isClosed_apex

theorem rightClosed : IsClosedEmbedding (ApexWedge.right : UniformBridgeTree → Space) :=
  ApexWedge.closed_right injective_apex UniformBridgeTree.apex_injective isClosed_apex

instance : Nontrivial Space := rightClosed.injective.nontrivial

instance : T1Space Space where
  t1 z := by
    rcases (show z ∈ (range ApexWedge.left ∪ range ApexWedge.right : Set Space) by
      rw [ApexWedge.cover]; trivial) with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · simpa using leftClosed.isClosedMap {x} isClosed_singleton
    · simpa using rightClosed.isClosedMap {y} isClosed_singleton

instance : PerfectlyNormalSpace Space :=
  ApexWedge.perfectlyNormal injective_apex UniformBridgeTree.apex_injective
    isClosed_apex UniformBridgeTree.isClosed_apex

instance : ParacompactSpace Space :=
  ApexWedge.paracompact injective_apex UniformBridgeTree.apex_injective
    isClosed_apex UniformBridgeTree.isClosed_apex

instance : BiconnectedSpace Space := by
  obtain ⟨i, _⟩ := ultra.nonempty_of_mem univ_mem
  exact ApexWedge.biconnected injective_apex UniformBridgeTree.apex_injective
    isClosed_apex UniformBridgeTree.isClosed_apex ultra i (UniformBridgeTree.large_ne i)
    (fun _ h ↦ isTotallyDisconnected_compl_apex h)
    (fun _ h ↦ UniformBridgeTree.isTotallyDisconnected_compl_apex h)
    (fun _ h hi ↦ UniformBridgeTree.apexLabel h hi FanTests.Tree.apex)

/-- The fan summand already exceeds the power set of the continuum in size. -/
theorem big : ¬CardinalityAtMostTwoToContinuum Space :=
  fun h ↦ large ((mk_le_of_injective leftClosed.injective).trans h)

/-- Countable tightness fails in the uniform summand. -/
theorem uncountableTightness : ¬CountablyTightSpace Space :=
  MediumCluster10.not_countablyTightSpace_of_isEmbedding rightClosed.isEmbedding
    UniformBridgeTree.not_countablyTightSpace

/-- The uniform summand has no countable dispersion set. -/
theorem noCountable : ¬HasCountableDispersionSet Space := by
  intro h
  obtain ⟨D, hd, ht⟩ := h.exists_set
  apply UniformBridgeTree.not_hasCountableDispersionSet
  refine ⟨ApexWedge.right ⁻¹' D, hd.preimage rightClosed.injective, ?_⟩
  intro C hs hc x hx y hy
  apply rightClosed.injective
  exact ht _ (image_subset_iff.mpr hs) (hc.image _ rightClosed.continuous.continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)

/-- An injective convergent sequence survives the gluing. -/
theorem notSD : ¬SequentiallyDiscreteSpace Space := by
  intro h
  apply UniformBridgeTree.not_sequentiallyDiscreteSpace
  refine ⟨fun u x hu ↦ ?_⟩
  exact (h.eventually_eq_of_tendsto _ _ ((rightClosed.continuous.tendsto x).comp hu)).mono
    fun _ he ↦ rightClosed.injective he

/-- Both closed summands are meagre. -/
theorem firstCategory : IsMeagre (univ : Set Space) := by
  simpa only [image_univ, ApexWedge.cover] using
    (leftClosed.isInducing.isMeagre_image meagre).union
      (rightClosed.isInducing.isMeagre_image UniformBridgeTree.meagre)

end TopologyByExample.FanUniformWedge
