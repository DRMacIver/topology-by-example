/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Weak.Incidence
public import Mathlib.Topology.Compactness.LocallyCompact
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Tactic.TypeStar

/-!
# Local compactness and finite stars

A weak realization is locally compact exactly when each vertex lies in only finitely
many faces. A compact neighborhood bounds all incident faces. Conversely, the positive
coordinate of a point gives an open star containing it, contained in the compact part
on the labels of the incident faces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Set Filter Topology

namespace WeakRealization

variable {V : Type*} (K : PreAbstractSimplicialComplex V)

/-- Every face incident to a given label uses labels from a common finite set. -/
theorem exists_finite_star [WeaklyLocallyCompactSpace (WeakRealization K)] (v : V) :
    ∃ S : Finset V, ∀ s ∈ K, v ∈ s → s ⊆ S := by
  by_cases hv : v ∈ vertices K
  · let u : vertices K := ⟨v, hv⟩
    obtain ⟨C, hc, hn⟩ := exists_compact_mem_nhds (vertex u)
    obtain ⟨S, hS⟩ := exists_finite_support hc
    exact ⟨S, fun _ hs ↦ incident_subset_of_nhds u hn hS hs⟩
  exact ⟨∅, fun _ hs h ↦ (hv (mem_vertices_of_mem_face hs h)).elim⟩

/-- A finite list of labels can be enlarged to contain every face incident to one of them. -/
theorem exists_finite_stars [LocallyCompactSpace (WeakRealization K)] (A : Finset V) :
    ∃ S : Finset V, A ⊆ S ∧ ∀ v ∈ A, ∀ s ∈ K, v ∈ s → s ⊆ S := by
  classical
  choose F hF using exists_finite_star K
  refine ⟨A ∪ A.biUnion F, Finset.subset_union_left, fun v hv s hs h ↦ ?_⟩
  exact ((hF v s hs h).trans (Finset.subset_biUnion_of_mem F hv)).trans Finset.subset_union_right

/-- A finite set containing all faces through a positive coordinate supports a neighborhood. -/
theorem simplex_mem_nhds_of_star {v : V} {S : Finset V}
    (hS : ∀ s ∈ K, v ∈ s → s ⊆ S) {x : WeakRealization K} (hx : 0 < x.weight v) :
    simplex K S ∈ 𝓝 x := by
  have ho : IsOpen {y : WeakRealization K | 0 < y.weight v} :=
    isOpen_lt continuous_const (continuous_weight K v)
  exact mem_of_superset (ho.mem_nhds hx) fun y hy ↦
    hS _ y.support_mem (mem_support_iff_pos.mpr hy)

/-- When all stars have a finite label bound, every point has a compact neighborhood. -/
theorem locallyCompactSpace_of_finite_stars
    (h : ∀ v : V, ∃ S : Finset V, ∀ s ∈ K, v ∈ s → s ⊆ S) :
    LocallyCompactSpace (WeakRealization K) := by
  have : WeaklyLocallyCompactSpace (WeakRealization K) := by
    refine ⟨fun x ↦ ?_⟩
    obtain ⟨v, hv⟩ := face_nonempty x.support_mem
    obtain ⟨S, hS⟩ := h v
    exact ⟨_, isCompact_simplex K S, simplex_mem_nhds_of_star K hS (mem_support_iff_pos.mp hv)⟩
  infer_instance

/-- Local compactness is equivalent to the existence of a finite enlargement containing
the full stars of any prescribed finite set of labels. -/
theorem locallyCompactSpace_iff_exists_finite_stars :
    LocallyCompactSpace (WeakRealization K) ↔ ∀ A : Finset V,
      ∃ S : Finset V, A ⊆ S ∧ ∀ v ∈ A, ∀ s ∈ K, v ∈ s → s ⊆ S := by
  refine ⟨fun _ ↦ exists_finite_stars K, fun h ↦ locallyCompactSpace_of_finite_stars K ?_⟩
  intro v
  obtain ⟨S, _, hS⟩ := h {v}
  exact ⟨S, hS v (Finset.mem_singleton_self _)⟩

/-- A weak realization is locally compact exactly when the simplicial complex is locally
finite, in the sense that each vertex lies in finitely many faces. -/
theorem locallyCompactSpace_iff_finite_stars :
    LocallyCompactSpace (WeakRealization K) ↔
      ∀ v : V, {s : Finset V | s ∈ K ∧ v ∈ s}.Finite := by
  constructor
  · intro h v
    obtain ⟨S, hS⟩ := exists_finite_star K v
    exact S.powerset.finite_toSet.subset fun _ hs ↦ Finset.mem_powerset.mpr (hS _ hs.1 hs.2)
  intro h
  apply locallyCompactSpace_of_finite_stars K
  intro v
  have hf := (h v).biUnion (t := fun s ↦ (s : Set V)) fun s _ ↦ s.finite_toSet
  exact ⟨hf.toFinset, fun s hs hv _ hi ↦ hf.mem_toFinset.mpr
    (mem_biUnion (show s ∈ {s : Finset V | s ∈ K ∧ v ∈ s} from ⟨hs, hv⟩) hi)⟩

end WeakRealization

end TopologyByExample.PL
