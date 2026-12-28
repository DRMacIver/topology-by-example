/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecPart
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
import TopologyByExample.Theorems.SparseTwin083

/-!
# Dense unions of hyperconnected open sets in nodec k₁-spaces

The exceptional points form a closed discrete set because they are
closed and only finitely many lie in each compact set. A maximal
disjoint family of hyperconnected open sets therefore has dense union.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X] [CompactlyCoherentSpace X]

private theorem closed_outside (h : NodecSpace X)
    {A : Set X} (ha : A ⊆ (hyperconnectedPart X)ᶜ) : IsClosed A := by
  refine (CompactlyCoherentSpace.isClosed_iff _).mpr fun K hk ↦ ?_
  have hf := (h.finite_outside_part hk).subset (show K ∩ A ⊆ _ from
    fun _ hx ↦ ⟨hx.1, ha hx.2⟩)
  have hc (D : Set X) (hd : D ⊆ A) (hf : D.Finite) : IsClosed D := by
    simpa using hf.isClosed_biUnion (f := fun z ↦ ({z} : Set X))
      fun _ hz ↦ h.singleton_closed (ha (hd hz))
  have he : (Subtype.val : K → X) ⁻¹' (K ∩ A) = Subtype.val ⁻¹' A := by
    ext y
    exact ⟨fun h ↦ h.2, fun h ↦ ⟨y.property, h⟩⟩
  exact he ▸ (hc _ inter_subset_right hf).preimage continuous_subtypeVal

/-- The open hyperconnected sets have dense union in a nodec k₁-space. -/
theorem dense_part (h : NodecSpace X) : Dense (hyperconnectedPart X) := by
  refine dense_iff_inter_open.mpr fun U hu ⟨x, hx⟩ ↦ ?_
  by_contra hn
  have hc := h.closed_outside (show U \ {x} ⊆ (hyperconnectedPart X)ᶜ from
    fun y hy h ↦ hn ⟨y, hy.1, h⟩)
  have ho : IsOpen ({x} : Set X) := by
    have he : U \ (U \ {x}) = {x} := by
      exact Subset.antisymm (fun _ hh ↦ by_contra fun hn ↦ hh.2 ⟨hh.1, hn⟩)
        (singleton_subset_iff.mpr ⟨hx, fun hn ↦ hn.2 rfl⟩)
    exact he ▸ hu.sdiff hc
  exact hn ⟨x, hx, _, ho, rfl, isPreirreducible_singleton⟩

/-- A disjoint family of nonempty hyperconnected open sets with
a closed discrete complement. -/
theorem disjoint_cover (h : NodecSpace X) :
    ∃ M : Set (Set X), (∀ V ∈ M, IsOpen V ∧ IsIrreducible V) ∧ M.PairwiseDisjoint id ∧
      Dense (⋃₀ M) ∧ IsDiscrete (⋃₀ M)ᶜ := by
  obtain ⟨M, hm, hd, hmax⟩ := exists_maximal_disjoint_subfamily
    {V : Set X | IsOpen V ∧ IsIrreducible V}
  have he : Dense (⋃₀ M) := by
    refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
    obtain ⟨x, hx, V, hv, hxv, hi⟩ := h.dense_part.inter_open_nonempty U hu hn
    by_contra hno
    have hmem : U ∩ V ∈ M := hmax _ ⟨hu.inter hv, ⟨x, hx, hxv⟩,
      hi.open_subset (hu.inter hv) inter_subset_right⟩
      fun W hw ↦ disjoint_left.mpr fun y hy hyw ↦
        hno ⟨y, hy.1, mem_sUnion_of_mem hyw hw⟩
    exact hno ⟨x, hx, mem_sUnion.mpr ⟨U ∩ V, hmem, hx, hxv⟩⟩
  have ho : IsOpen (⋃₀ M) := isOpen_sUnion fun _ h ↦ (hm h).1
  exact ⟨M, fun _ h ↦ hm h, hd, he, iff_discrete.mp h _
    (isClosed_compl_and_isNowhereDense_compl.mpr ⟨ho, he⟩).2⟩

end TopologyByExample.NodecSpace
