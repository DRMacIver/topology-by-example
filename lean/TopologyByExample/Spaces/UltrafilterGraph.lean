/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.MadFamilyKCSpace
public import TopologyByExample.Spaces.MadIdeal
public import TopologyByExample.Spaces.SparseTwin003
public import TopologyByExample.Theorems.DenseGraphPaths
public import TopologyByExample.Theorems.DenseGraphLindelof

/-!
# The complete graph on the single ultrafilter space

Choosing every vertex as an endpoint makes all tubes path connected. The closed
vertex set obstructs sequentiality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.UltrafilterGraph

/-- The single ultrafilter space used as vertex set. -/
abbrev Vertex := SingleUltrafilter (hyperfilter ℕ)

/-- The graph with all vertices chosen. -/
abbrev Space := DenseGraph (univ : Set Vertex)

private theorem t2_vertex : T2Space Vertex :=
  SingleUltrafilter.isEmbedding_toUltrafilter_hyperfilter.t2Space

private theorem regular_vertex : RegularSpace Vertex :=
  SingleUltrafilter.isEmbedding_toUltrafilter_hyperfilter.isInducing.regularSpace

private theorem nontrivial_vertex : Nontrivial Vertex :=
  ⟨⟨_,_,SingleUltrafilter.nat_ne_point 0⟩⟩

attribute [local instance] t2_vertex regular_vertex nontrivial_vertex

theorem nontrivial : Nontrivial Space :=
  (DenseGraph.isClosedEmbedding_v (S := (univ : Set Vertex))).injective.nontrivial

theorem t1 : T1Space Space := inferInstance

theorem regular : RegularSpace Space := inferInstance

theorem locallyPathConnected : LocallyPathConnectedSpace Space :=
  DenseGraph.locallyPathConnected_full

theorem connected : PreconnectedSpace Space :=
  (DenseGraph.connected (S := (univ : Set Vertex)) dense_univ).toPreconnectedSpace

theorem sigmaCompact : SigmaCompactSpace Space := by
  let : SigmaCompactSpace Vertex := by
    rw [← isSigmaCompact_univ_iff]
    rw [show (univ : Set Vertex) = ⋃ x : Vertex, {x} from by ext; simp]
    exact isSigmaCompact_iUnion_of_isCompact (fun x : Vertex ↦ {x})
      (fun _ ↦ isCompact_singleton)
  infer_instance

theorem hereditarilyLindelof : HereditarilyLindelofSpace Space := by
  let : HereditarilyLindelofSpace Vertex := ⟨fun A _ ↦ (to_countable A).isLindelof⟩
  exact DenseGraph.hereditarilyLindelof

theorem countablyTight : CountablyTightSpace Space := by
  let : CountablyTightSpace Vertex := ⟨fun A _ hx ↦ ⟨A,Subset.rfl,to_countable A,hx⟩⟩
  infer_instance

theorem dispersion : HasCountableDispersionSet Space := inferInstance

theorem secondCategory : ¬ IsMeagre (univ : Set Space) := by
  obtain ⟨a,b,hab⟩ := exists_pair_ne Vertex
  exact DenseGraph.not_meagre ⟨⟨a,trivial⟩,⟨b,trivial⟩,fun h ↦ hab (congrArg Subtype.val h),0⟩

theorem not_sequential : ¬ SequentialSpace Space := by
  intro h
  have : SequentialSpace Vertex :=
    DenseGraph.sequential_seed (S := (univ : Set Vertex))
  apply SingleUltrafilter.not_isOpen_singleton_point (F := hyperfilter ℕ)
  rw [← isClosed_compl_iff]
  apply IsSeqClosed.isClosed
  intro u y hu ht
  have hf : (range u).Finite :=
    (SingleUltrafilter.anticompactSpace_hyperfilter.finite_of_isCompact _
      ht.isCompact_insert_range).subset (subset_insert _ _)
  obtain ⟨n,rfl⟩ := hf.isClosed.mem_of_tendsto ht (Eventually.of_forall fun n ↦ mem_range_self _)
  exact hu n

end TopologyByExample.UltrafilterGraph
