/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactRangeTests
public import TopologyByExample.Theorems.NodecCompactSubspaces
public import TopologyByExample.Theorems.NodecSigma
public import TopologyByExample.Theorems.FiniteCellularity
import all TopologyByExample.Theorems.NodecSequences

/-!
# Nodec spaces with a countable k-network

A hyperconnected open subspace has hereditarily compact compact sets, so its
closed points are determined by finite tests from the network. A countable
network already controls the complement of the hyperconnected part.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X] [T0Space X] [CountableKNetwork X]

private theorem countable_hyperconnected [PreirreducibleSpace X] (h : NodecSpace X) :
    Countable X := by
  have : CountablyManyRegularOpenSets X := CountablyManyRegularOpenSets.of_preirreducible
  have generic {x : X} (hx : ¬ IsClosed ({x} : Set X)) (y : X) : x ⤳ y := by
    have hd := isOpen_interior.dense ⟨x, h.interior_singleton hx⟩
    apply specializes_iff_mem_closure.mpr
    simpa only [closure_closure] using (hd.mono interior_subset) y
  have one : {x : X | ¬ IsClosed ({x} : Set X)}.Subsingleton :=
    fun x hx y hy ↦ ((generic hx y).antisymm (generic hy x)).eq
  refine countable_univ_iff.mp
    ((one.countable.union CountableKNetwork.countable_compact_ranges).mono fun x _ ↦ ?_)
  by_cases hx : IsClosed ({x} : Set X)
  · exact .inr ⟨hx, fun u hu ↦ h.compact_subset hu.isCompact_insert_range (subset_insert _ _)⟩
  exact .inl hx

/-- A T₀ nodec space with a countable k-network is countable. -/
theorem countable_of_kNetwork (h : NodecSpace X) : Countable X := by
  have : CountableNetwork X := CountableKNetwork.network
  have : HereditarilyLindelofSpace X := CountableNetwork.hereditarilyLindelof
  have hR := h.countable_outside_part LindelofSigma.of_countableNetwork
  choose V ho hv hi using fun x : hyperconnectedPart X ↦ x.property
  obtain ⟨F, hf, he⟩ := eq_open_union_countable V ho
  have hc (i : hyperconnectedPart X) : (V i).Countable := by
    have : CountableKNetwork (V i) := CountableKNetwork.of_isInducing .subtypeVal
    have : PreirreducibleSpace (V i) := Subtype.preirreducibleSpace (hi i)
    exact countable_coe_iff.mp ((h.of_isEmbedding .subtypeVal).countable_hyperconnected)
  refine countable_univ_iff.mp
    ((hR.union (hf.biUnion fun i _ ↦ hc i)).mono fun x _ ↦ ?_)
  by_cases hx : x ∈ hyperconnectedPart X
  · exact .inr (he.symm.subset (mem_iUnion.mpr ⟨⟨x, hx⟩, hv ⟨x, hx⟩⟩))
  exact .inl hx

end TopologyByExample.NodecSpace
