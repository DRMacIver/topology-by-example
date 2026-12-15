/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.Theorems.PSpaces
import Mathlib.Topology.Compactness.LocallyCompact
import Mathlib.Topology.Connected.LocallyConnected

/-!
# Locally compact P-spaces are locally connected (TBE-OP-9803)

In a compact space every nonempty closed set contains a minimal nonempty closed set, and distinct
minimal nonempty closed sets are disjoint. In a compact P-space there are only finitely many of
them: otherwise choose points `m i` in infinitely many distinct ones `M i`; every point `y` has an
open neighbourhood, the intersection of the complements of the countably many `M i` not
containing `y`, which contains at most one `m i`, and finitely many of these neighbourhoods
cover the space. Every point `y` is connected (through the connected set `closure {y}`) to a point
of some minimal closed set, so a compact P-space has finitely many connected components; each is
closed, so each is also open.

If `X` is a locally compact P-space, `x ∈ X` and `U` is a neighbourhood of `x`, take a compact
neighbourhood `K ⊆ U` of `x`. As a subspace `K` is a compact P-space, so the component of `x` in
`K` is open in `K`, and it is a connected neighbourhood of `x` inside `U`. No separation axiom is
assumed.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9803

variable {X : Type*} [TopologicalSpace X]

/-- The minimal nonempty closed subsets of a space. -/
def minimalClosedSets (X : Type*) [TopologicalSpace X] : Set (Set X) :=
  {M | M.Nonempty ∧ IsClosed M ∧ ∀ M' ⊆ M, M'.Nonempty → IsClosed M' → M' = M}

/-- Two minimal nonempty closed sets that meet are equal. -/
theorem eq_of_mem_minimalClosedSets {M N : Set X} (hM : M ∈ minimalClosedSets X)
    (hN : N ∈ minimalClosedSets X) (h : (M ∩ N).Nonempty) : M = N := by
  have h1 := hM.2.2 (M ∩ N) inter_subset_left h (hM.2.1.inter hN.2.1)
  have h2 := hN.2.2 (M ∩ N) inter_subset_right h (hM.2.1.inter hN.2.1)
  rw [← h1, h2]

/-- A compact P-space has only finitely many minimal nonempty closed sets. -/
theorem finite_minimalClosedSets [CompactSpace X] [PSpace X] : (minimalClosedSets X).Finite := by
  by_contra hinf
  have : Infinite (minimalClosedSets X) := infinite_coe_iff.2 hinf
  let e := Infinite.natEmbedding (minimalClosedSets X)
  have hne : ∀ i, ((e i : minimalClosedSets X) : Set X).Nonempty := fun i ↦ (e i).property.1
  choose m hm using hne
  have key : ∀ y : X, ∃ W, IsOpen W ∧ y ∈ W ∧ {n | m n ∈ W}.Subsingleton := by
    intro y
    let W := ⋂ i : {i // y ∉ ((e i : minimalClosedSets X) : Set X)},
      ((e i.val : minimalClosedSets X) : Set X)ᶜ
    refine ⟨W, PSpace.isOpen_iInter _ fun i ↦ (e i.val).property.2.1.isOpen_compl,
      mem_iInter.2 fun i ↦ i.property, ?_⟩
    have hy : ∀ n, m n ∈ W → y ∈ ((e n : minimalClosedSets X) : Set X) := by
      intro n hn
      by_contra hy
      exact mem_iInter.1 hn ⟨n, hy⟩ (hm n)
    intro a ha b hb
    have h := eq_of_mem_minimalClosedSets (e a).property (e b).property ⟨y, hy a ha, hy b hb⟩
    exact e.injective (Subtype.ext h)
  choose W hWo hyW hWs using key
  obtain ⟨t, -, hcover⟩ := isCompact_univ.elim_nhds_subcover W
    fun y _ ↦ (hWo y).mem_nhds (hyW y)
  have : (univ : Set ℕ) ⊆ ⋃ y ∈ t, {n | m n ∈ W y} := by
    intro n _
    simpa using hcover (mem_univ (m n))
  exact infinite_univ ((t.finite_toSet.biUnion fun y _ ↦ (hWs y).finite).subset this)

/-- In a compact P-space every connected component is open. -/
theorem isOpen_connectedComponent [CompactSpace X] [PSpace X] (x : X) :
    IsOpen (connectedComponent x) := by
  have : Nonempty X := ⟨x⟩
  have hpt : ∀ M ∈ minimalClosedSets X, ∃ p, p ∈ M := fun M hM ↦ hM.1
  choose! p hp using hpt
  have hcov : ∀ y : X, ∃ M ∈ minimalClosedSets X,
      connectedComponent y = connectedComponent (p M) := by
    intro y
    obtain ⟨M, hMy, hMne, hMc, hMmin⟩ :=
      isClosed_closure.exists_minimal_nonempty_closed_subset (singleton_nonempty y).closure
    have hM : M ∈ minimalClosedSets X := ⟨hMne, hMc, hMmin⟩
    refine ⟨M, hM, connectedComponent_eq ?_⟩
    exact isConnected_singleton.closure.isPreconnected.subset_connectedComponent
      (subset_closure rfl) (hMy (hp M hM))
  have hcompl : (connectedComponent x)ᶜ = ⋃ M ∈ {M ∈ minimalClosedSets X |
      connectedComponent (p M) ≠ connectedComponent x}, connectedComponent (p M) := by
    ext z
    simp only [mem_compl_iff, mem_iUnion, mem_ofPred_eq, exists_prop]
    constructor
    · intro hz
      obtain ⟨M, hM, hzM⟩ := hcov z
      refine ⟨M, ⟨hM, fun h ↦ hz ?_⟩, hzM ▸ mem_connectedComponent⟩
      rw [← h, ← hzM]
      exact mem_connectedComponent
    · rintro ⟨M, ⟨hM, hne⟩, hz⟩ hzx
      exact hne ((connectedComponent_eq hz).trans (connectedComponent_eq hzx).symm)
  rw [← isClosed_compl_iff, hcompl]
  exact (finite_minimalClosedSets.subset fun (M : Set X) (h : M ∈ {M ∈ minimalClosedSets X |
      connectedComponent (p M) ≠ connectedComponent x}) ↦ h.1).isClosed_biUnion
    fun _ _ ↦ isClosed_connectedComponent

/-- A locally compact P-space is locally connected. -/
theorem locallyConnectedSpace [LocallyCompactSpace X] [PSpace X] : LocallyConnectedSpace X := by
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro x U hU
  obtain ⟨K, hKx, hKU, hK⟩ := local_compact_nhds hU
  have : CompactSpace K := isCompact_iff_compactSpace.1 hK
  let x' : K := ⟨x, mem_of_mem_nhds hKx⟩
  obtain ⟨W, hW, hWC⟩ := isOpen_induced_iff.1 (isOpen_connectedComponent x')
  refine ⟨(↑) '' connectedComponent x', ?_,
    isPreconnected_connectedComponent.image _ continuous_subtypeVal.continuousOn,
    (image_subset_range _ _).trans (by simpa using hKU)⟩
  have hxW : x ∈ W := by
    have : x' ∈ (Subtype.val ⁻¹' W : Set K) := hWC ▸ mem_connectedComponent
    exact this
  refine Filter.mem_of_superset (Filter.inter_mem (hW.mem_nhds hxW) hKx) ?_
  rintro y ⟨hyW, hyK⟩
  refine ⟨⟨y, hyK⟩, ?_, rfl⟩
  rw [← hWC]
  exact hyW

/-- `TBE-OP-9803` has a negative answer: every locally compact P-space is locally connected. -/
theorem not_curated100Frontier9803 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9803 := by
  rintro ⟨X, _, hc, hp, hl⟩
  exact hl locallyConnectedSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp9803
