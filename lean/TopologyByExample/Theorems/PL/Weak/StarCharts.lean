/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Weak.FiniteStars
public import TopologyByExample.Theorems.PL.Weak.LocalCharts
public import TopologyByExample.Theorems.PL.Weak.Finite
import Mathlib.Tactic.TypeStar

/-!
# Pulling charts back to finite stars

At a point with positive weight at a vertex, any induced subcomplex containing the
entire star of that vertex contains a neighborhood of the point. Restricting local
coordinates to this subcomplex supplies a chart on its finite coordinate realization.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Set Topology

namespace WeakRealization

variable {V : Type*} {K : PreAbstractSimplicialComplex V} {S : Finset V}
  (v : ↥S) (hs : ∀ s ∈ K, v.val ∈ s → s ⊆ S)

include hs

/-- An embedded finite star contains a neighborhood of each of its points with positive
weight at the central vertex. -/
theorem range_reindexMap_mem_nhds
    (x : WeakRealization (reindex K (Function.Embedding.subtype (· ∈ S)))) (hx : 0 < x.weight v) :
    range (reindexMap K (Function.Embedding.subtype (· ∈ S))) ∈
      𝓝 (reindexMap K (Function.Embedding.subtype (· ∈ S)) x) := by
  let e : ↥S ↪ V := Function.Embedding.subtype (· ∈ S)
  have hw : (reindexMap K e x).weight v.val = x.weight v :=
    map_weight e (fun _ ht ↦ mem_reindex.mp ht) x v
  have hn := simplex_mem_nhds_of_star K hs (show 0 < (reindexMap K e x).weight v.val by
    rwa [hw])
  exact Filter.mem_of_superset hn fun y hy ↦
    (mem_range_reindexMap K e y).mpr fun i hi ↦ ⟨⟨i, hy hi⟩, rfl⟩

/-- A chart on the weak realization pulls back to the induced complex on a finite set
containing the whole star of a positive vertex. -/
theorem at_reindex_weak {M : Type*} [TopologicalSpace M]
    (h : ∀ x : WeakRealization K, LocalModels.At x M)
    (x : WeakRealization (reindex K (Function.Embedding.subtype (· ∈ S)))) (hx : 0 < x.weight v) :
    LocalModels.At x M := by
  let e : ↥S ↪ V := Function.Embedding.subtype (· ∈ S)
  have he : IsClosedEmbedding (reindexMap K e) :=
    isClosedEmbedding_map e (fun _ ht ↦ mem_reindex.mp ht)
  exact LocalModels.At.pull_of_range_mem_nhds he.isEmbedding (range_reindexMap_mem_nhds v hs x hx)
    (h _)

/-- The ordinary finite realization of the induced complex has Euclidean charts
throughout the open star of the vertex. -/
theorem at_reindex {n : ℕ}
    (h : ∀ x : WeakRealization K, LocalModels.At x (Fin n → ℝ)) :
    ∀ x : Realization (reindex K (Function.Embedding.subtype (· ∈ S))), 0 < x.val v →
      LocalModels.At x (Fin n → ℝ) := by
  intro x hx
  let e := finiteHomeomorph (reindex K (Function.Embedding.subtype (· ∈ S)))
  apply LocalModels.At.pull e.symm.isOpenEmbedding
  apply at_reindex_weak v hs h
  rw [← finiteHomeomorph_val, Homeomorph.apply_symm_apply]
  exact hx

end WeakRealization

end TopologyByExample.PL
