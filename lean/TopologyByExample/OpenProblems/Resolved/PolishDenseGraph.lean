/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Theorems.DenseGraph
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Theorems.SparseTwin053
import Mathlib.Topology.Metrizable.Urysohn

/-!
# Dense graphs with high-dimensional vertex sets

The graph on a countable dense subset of a Polish space is Polish. The vertices
form a closed copy of the original space, and the open edge interiors together
form a locally compact subspace. Taking the RSW space as vertex set yields
countable dispersion and dimension above one in a locally connected and path
connected Polish space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.PolishDenseGraph

open DenseGraph

variable {X : Type} [TopologicalSpace X] (S : Set X)

/-- Adding edges indexed by a countable set preserves second countability. -/
public theorem countable_basis [SecondCountableTopology X] [Countable S] :
    SecondCountableTopology (DenseGraph S) := by
  obtain ⟨B, hb⟩ := exists_seq_basis X
  obtain ⟨J, hj⟩ := exists_seq_basis ℝ
  let T (p : ℕ × ℕ) := tube S (B p.1) ((p.2 : ℝ) + 1)
  let E (p : DenseGraphEdge S × ℕ) := edge p.1 '' J p.2
  suffices IsTopologicalBasis (range T ∪ range E) from
    this.secondCountableTopology ((countable_range _).union (countable_range _))
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ (⟨p, rfl⟩ | ⟨p, rfl⟩)
    · exact isOpen_tube (hb.isOpen (mem_range_self _)) (by positivity)
    · exact isOpenMap_edge p.1 _ (hj.isOpen (mem_range_self _))
  rintro (x | ⟨i, t⟩) U hx hu
  · obtain ⟨V, hv, hxv, r, _, hsub⟩ := tube_basis (hu.mem_nhds hx)
    obtain ⟨_, ⟨m, rfl⟩, hxm, hm⟩ := hb.exists_subset_of_mem_open hxv hv
    obtain ⟨n, hn⟩ := exists_nat_gt r
    exact ⟨T (m, n), Or.inl (mem_range_self _), hxm, (tube_mono hm (by dsimp; linarith)).trans hsub⟩
  · obtain ⟨_, ⟨n, rfl⟩, htn, hn⟩ := hj.exists_subset_of_mem_open
      (show t ∈ edge i ⁻¹' U from hx) (hu.preimage (continuous_edge i))
    exact ⟨E (i, n), Or.inr (mem_range_self _), mem_image_of_mem _ htn, image_subset_iff.mpr hn⟩

private theorem open_edges :
    WeaklyLocallyCompactSpace (⋃ i : DenseGraphEdge S, range (edge i)) := by
  let A := ⋃ i : DenseGraphEdge S, range (edge i)
  constructor
  rintro ⟨z, hz⟩
  obtain ⟨i, t, rfl⟩ := mem_iUnion.mp hz
  let f : ℝ → A := fun u ↦ ⟨edge i u, mem_iUnion.mpr ⟨i, u, rfl⟩⟩
  have hf : Continuous f := (continuous_edge i).subtype_mk _
  obtain ⟨K, hk, hkt⟩ := exists_compact_mem_nhds t
  refine ⟨f '' K, hk.image hf, ?_⟩
  have he : f '' K = Subtype.val ⁻¹' (edge i '' K) := by
    ext y
    constructor
    · rintro ⟨u, hu, rfl⟩
      exact ⟨u, hu, rfl⟩
    · rintro ⟨u, hu, hu'⟩
      exact ⟨u, hu, Subtype.ext hu'⟩
  rw [he]
  exact continuous_subtypeVal.continuousAt.preimage_mem_nhds
    ((isOpenMap_edge i).image_mem_nhds hkt)

private theorem complete_graph [PolishSpace X] [Countable S] :
    IsCompletelyMetrizableSpace (DenseGraph S) := by
  have := countable_basis S
  have : MetrizableSpace (DenseGraph S) := inferInstance
  have : IsCompletelyMetrizableSpace (range (v (S := S))) :=
    (Homeomorph.isCompletelyMetrizableSpace_iff
      isClosedEmbedding_v.isEmbedding.toHomeomorph).mp inferInstance
  have := open_edges S
  have : IsCompletelyMetrizableSpace (⋃ i : DenseGraphEdge S, range (edge i)) :=
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  exact isCompletelyMetrizableSpace_of_union_eq_univ DenseGraph.univ_eq.symm

private theorem witness :
    ∃ (Y : Type) (_ : TopologicalSpace Y), IsCompletelyMetrizableSpace Y ∧
      SeparableSpace Y ∧ LocallyConnectedSpace Y ∧ PathPreconnectedSpace Y ∧
      HasCountableDispersionSet Y ∧ ¬DimAtMostOneSpace Y := by
  have := rswSpace_completelyMetrizable
  have := rswSpace_infinite
  have := rswSpace_hasCountableDispersionSet
  have : PolishSpace RSWSpace := inferInstance
  have := complete_graph (selected RSWSpace)
  have : LocallyPathConnectedSpace (onDense RSWSpace) :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  exact ⟨onDense RSWSpace, inferInstance, inferInstance, inferInstance, inferInstance,
    pathPreconnectedSpace_iff_preconnectedSpace.mpr inferInstance, inferInstance, fun _ ↦
      rswSpace_not_dimAtMostOne (PolishSpaces.dimAtMostOneSpace_of_isClosedEmbedding
        (isClosedEmbedding_v (S := selected RSWSpace)))⟩

/-- Countable dispersion can occur above dimension one in a path connected Polish space. -/
public theorem op11590 : FrontierMined.PolishObstructionRowMUA11590 := by
  obtain ⟨Y, t, hc, hs, _, hp, hd, hn⟩ := witness
  exact ⟨Y, t, hc, hs, hp, hd, hn⟩

/-- Countable dispersion can occur above dimension one in a locally connected Polish space. -/
public theorem op11601 : FrontierMined.PolishObstructionRowMUA11601 := by
  obtain ⟨Y, t, hc, hs, hl, _, hd, hn⟩ := witness
  exact ⟨Y, t, hc, hs, hl, hd, hn⟩

end TopologyByExample.OpenProblems.Resolved.PolishDenseGraph
