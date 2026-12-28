/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TraceRefinement
public import TopologyByExample.Theorems.SigmaPowers
public import TopologyByExample.Theorems.CompactBounded
public import TopologyByExample.Theorems.Subspaces.Dense
public import Mathlib.Topology.Instances.ZMod
import Mathlib.Tactic.TypeStar

/-!
# A Cantor cube refined along its Σ-product

The countably supported functions still provide a dense, ω-bounded
and sequentially compact subspace. This gives several compactness
properties of the refinement itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample


/-- Countable subsets of a Σ-product lie in compact subproducts. -/
theorem SigmaProduct.omegaBounded {I M : Type*} [Group M] [TopologicalSpace M]
    [CompactSpace M] [T2Space M] (s : Set (sigmaProduct I M)) (hs : s.Countable) :
    IsCompact (closure s) := by
  obtain ⟨J, hj, h⟩ := common_support hs
  have hk := isCompact_range (continuous_pad (M := M) J hj)
  refine hk.of_isClosed_subset isClosed_closure (closure_minimal ?_ hk.isClosed)
  exact fun x hx ↦ ⟨_, pad_restrict _ hj x (h x hx)⟩

namespace SigmaCantorTrace

open TraceRefinement

/-- The two point group. -/
abbrev M := Multiplicative (ZMod 2)

/-- The dense subset of the cube consisting of countably supported functions. -/
abbrev D : Set (ℝ → M) := sigmaProduct ℝ M

/-- The cube refined along its Σ-product. -/
abbrev Space := TraceRefinement D

/-- The countably supported functions still have dense image. -/
theorem dense : DenseRange (core : D → Space) :=
  denseRange_core SigmaPowers.dense

/-- The refined space is H-closed. -/
theorem hClosed : HClosedSpace Space :=
  TraceRefinement.hClosed SigmaPowers.dense

/-- The ordinary cube separates points by continuous functions. -/
theorem functionallyHausdorff : FunctionallyHausdorffSpace Space := by
  refine ⟨fun x y hne ↦ ?_⟩
  have h : x.val ≠ y.val := fun he ↦ hne (congrArg mk he)
  obtain ⟨f, hf, hx, hy⟩ := CompletelyRegularSpace.completely_regular
    x.val {y.val} isClosed_singleton h
  exact ⟨⟨_, hf.comp continuous_val⟩, hx, hy (mem_singleton y.val)⟩

/-- The countable chain condition follows from that of the Σ-product. -/
theorem ccc : ∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable :=
  Subspaces.ccc_of_dense continuous_core dense SigmaPowers.ccc

/-- Every countable family of nonempty open sets has a compact transversal. -/
theorem compactBounded : CompactBoundedSpace Space := by
  have h : CompactBoundedSpace (sigmaProduct ℝ M) :=
    .of_omegaBounded SigmaProduct.omegaBounded
  exact h.dense_image continuous_core dense

/-- The dense Σ-product witnesses countable pracompactness. -/
theorem countablyPracompact : CountablyPracompactSpace Space := by
  have h : CountablyPracompactSpace (sigmaProduct ℝ M) := .of_countablyCompact
  exact h.dense_image continuous_core dense

/-- The dense Σ-product also provides selections with convergent subsequences. -/
theorem selectivelySequentially : SelectivelySequentiallyPseudocompactSpace Space := by
  have h : SelectivelySequentiallyPseudocompactSpace (sigmaProduct ℝ M) := .of_seqCompact
  exact h.dense_image continuous_core dense

end SigmaCantorTrace

end TopologyByExample
