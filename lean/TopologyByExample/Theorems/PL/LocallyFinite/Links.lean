/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Weak.StarCharts
public import TopologyByExample.Theorems.PL.LocalStar.Vertex
public import TopologyByExample.Theorems.PL.InfiniteMatching.Transfer

/-!
# Links in arbitrary triangulated three-manifolds

Every vertex has a compact neighborhood. Compact subsets meet only
finitely many open simplices in the weak topology, and every incident
simplex meets every neighborhood of the vertex in its relative
interior. Restricting to these finite stars permits the local
recognition theorem to be applied.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.PL

open InfiniteMatching WeakRealization

variable {V : Type*} [DecidableEq V] {K : PreAbstractSimplicialComplex V}

/-- Each finite set of vertices lies with its incident faces in a finite
restriction where the chosen vertices have spherical links. -/
theorem spherical_restrictions_of_three
    (h : ∀ x : WeakRealization K, LocalModels.At x (Fin 3 → ℝ)) :
    SphericalRestrictions K := by
  have := LocalModels.locallyCompactSpace_of_at h
  intro A
  obtain ⟨S, ha, hs⟩ := exists_finite_stars K A
  refine ⟨S, ha, hs, fun v hv hvK ↦ ?_⟩
  have he : {v} ∈ reindex K (Embedding.subtype (· ∈ S)) :=
    mem_reindex.mpr (by rw [Finset.map_singleton]; exact hvK)
  exact spherical_link_of_open_star he (at_reindex v (hs _ hv) h)

end TopologyByExample.PL
