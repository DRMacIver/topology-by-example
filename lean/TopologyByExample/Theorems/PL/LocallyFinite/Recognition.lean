/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.LocallyFinite.Links
public import TopologyByExample.Theorems.PL.Manifold.Recognition
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Local recognition in dimension three

A finite vertex link can be tested by counting faces and checking connectivity.
The test at one vertex suffices to obtain charts on its open star. The resulting
criterion for the weak realization makes sense for any set of vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.PL

open WeakRealization InfiniteMatching

variable {V : Type*} [DecidableEq V] {K : PreAbstractSimplicialComplex V}

/-- One three-dimensional chart at a vertex is equivalent to the combinatorial
sphere conditions on its link. -/
theorem at_vertex_iff_spherical_link [Fintype V] {v : V} (hv : {v} ∈ K) :
    LocalModels.At (vertexPoint hv) (Fin 3 → ℝ) ↔ SphericalSurface (link K {v}) := by
  refine ⟨spherical_link_of_at_vertex hv, fun hs ↦ at_of_mem_star hv hs.sphere.some ?_⟩
  change _ ⊆ (vertexPoint hv).support
  rw [support_vertexPoint]

omit [DecidableEq V] in
/-- A finite restriction containing all faces through a vertex gives the
correct local model at each point of its open star. -/
theorem WeakRealization.at_of_reindex {M : Type*} [TopologicalSpace M]
    {S : Finset V} (v : ↥S) (hs : ∀ s ∈ K, v.val ∈ s → s ⊆ S)
    (h : ∀ z : Realization (reindex K (Embedding.subtype (· ∈ S))), 0 < z.val v →
      LocalModels.At z M)
    (x : WeakRealization K) (hx : v.val ∈ x.support) : LocalModels.At x M := by
  let e : ↥S ↪ V := Embedding.subtype (· ∈ S)
  have he : IsClosedEmbedding (reindexMap K e) :=
    isClosedEmbedding_map e (fun _ ht ↦ mem_reindex.mp ht)
  obtain ⟨y, rfl⟩ := (mem_range_reindexMap K e x).mpr fun i hi ↦
    ⟨⟨i, hs _ x.support_mem hx hi⟩, rfl⟩
  have hw : (reindexMap K e y).weight v.val = y.weight v :=
    map_weight e (fun _ ht ↦ mem_reindex.mp ht) y v
  have hy : 0 < y.weight v := hw ▸ mem_support_iff_pos.mp hx
  apply (LocalModels.at_iff_of_range_mem_nhds he.isEmbedding
    (range_reindexMap_mem_nhds v hs y hy)).mpr
  exact LocalModels.At.pull (finiteHomeomorph _).isOpenEmbedding (h _ hy)

/-- The weak realization of an arbitrary complex is locally Euclidean of
dimension three exactly when the vertex stars are finite and the links
satisfy the combinatorial sphere conditions. -/
theorem three_iff_spherical_restrictions :
    (∀ x : WeakRealization K, LocalModels.At x (Fin 3 → ℝ)) ↔ SphericalRestrictions K := by
  refine ⟨spherical_restrictions_of_three, fun h x ↦ ?_⟩
  obtain ⟨i, hi⟩ := face_nonempty x.support_mem
  obtain ⟨S, ha, hs, hl⟩ := h x.support
  let v : ↥S := ⟨i, ha hi⟩
  have hv : {v.val} ∈ K := face_of_subset x.support_mem (Finset.singleton_subset_iff.mpr hi)
    (Finset.singleton_nonempty _)
  have hm : {v} ∈ reindex K (Embedding.subtype (· ∈ S)) :=
    mem_reindex.mpr (by rw [Finset.map_singleton]; exact hv)
  exact at_of_reindex v (hs _ hi) (fun z hz ↦
    at_of_mem_star hm (hl v hi hv).sphere.some
      (Finset.singleton_subset_iff.mpr ((z.mem_support v).mpr hz))) x hi

assert_standard_axioms at_vertex_iff_spherical_link
assert_standard_axioms three_iff_spherical_restrictions

end TopologyByExample.PL
