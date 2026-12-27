/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSaturation
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
import Mathlib.Tactic.TypeStar

/-!
# Compact coherence from dense compact subsets

If every subspace has a dense compact subset then compact traces
detect closure. In particular spaces without infinite discrete
subspaces are compactly coherent.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- If every subspace has a dense compact subset, compact traces detect closure. -/
theorem compactlyCoherent_of_compact_dense
    (h : ∀ A : Set X, ∃ K ⊆ A, IsCompact K ∧ A ⊆ closure K) :
    CompactlyCoherentSpace X := by
  refine CompactlyCoherentSpace.of_isClosed fun A ha ↦ isClosed_of_closure_subset ?_
  obtain ⟨K, hs, hk, hd⟩ := h A
  intro x hx
  obtain ⟨F, hf, he⟩ := isClosed_induced_iff.mp (ha _ (hk.insert x))
  have sub : K ⊆ F := by
    intro y hy
    have hm : (⟨y, mem_insert_of_mem x hy⟩ : ↥(insert x K)) ∈ Subtype.val ⁻¹' A := hs hy
    rw [← he] at hm
    exact hm
  have hm := closure_minimal sub hf (closure_minimal hd isClosed_closure hx)
  have hy : (⟨x, mem_insert x K⟩ : ↥(insert x K)) ∈ Subtype.val ⁻¹' F := hm
  rw [he] at hy
  exact hy

namespace NoInfiniteDiscreteSubspace

/-- Every subspace has a compact subset dense in it. -/
theorem dense_compact_in [NoInfiniteDiscreteSubspace X] (A : Set X) :
    ∃ K ⊆ A, IsCompact K ∧ A ⊆ closure K := by
  have : NoInfiniteDiscreteSubspace A := of_embedding IsEmbedding.subtypeVal
  obtain ⟨K, hd, hk, -⟩ := dense_compact A
  exact ⟨Subtype.val '' K, fun _ ⟨a, _, e⟩ ↦ e ▸ a.property,
    hk.image continuous_subtypeVal, Subtype.dense_iff.mp hd⟩

/-- A space without infinite discrete subspaces is a k₁-space. -/
theorem compactlyCoherent [NoInfiniteDiscreteSubspace X] : CompactlyCoherentSpace X :=
  compactlyCoherent_of_compact_dense dense_compact_in

end NoInfiniteDiscreteSubspace

end TopologyByExample
