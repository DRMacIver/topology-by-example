/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.InfiniteMatching.Pairs
public import TopologyByExample.Theorems.PL.InfiniteMatching.Sides
public import TopologyByExample.Theorems.PL.Weak.Relabel
public import Mathlib.Data.Finset.Preimage

/-!
# Passing Hall bounds from finite restrictions to the whole complex

Given a finite test family on each side, take all the vertices occurring
in either family. In a finite restriction containing their stars, the two
families have the same sizes and all their tested adjacencies are preserved.
The link conditions need only hold at these vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL.InfiniteMatching

open Function

variable {V W : Type*} {K : PreAbstractSimplicialComplex V} {i j : ℕ}
  {A : Finset (Finset V)}

/-- Relabelling a face preserves which side contains it. -/
theorem mem_side_reindex (f : W ↪ V) {t : Finset W} :
    t ∈ side (reindex K f) i ↔ t.map f ∈ side K i := by
  simp only [side, Set.mem_ofPred_eq, mem_reindex, card_map]

/-- Adjacency is preserved and reflected under an injective relabelling. -/
theorem adj_map (f : W ↪ V) {s t : Finset W} :
    Adj (s.map f) (t.map f) ↔ Adj s t := by
  classical
  simp only [Adj, covBy_iff_card_sdiff_eq_one, map_subset_map, ← map_sdiff, card_map]

variable [DecidableEq V] {S U : Finset V}

/-- Finite restrictions with full stars and spherical links at the specified vertices. -/
def SphericalRestrictions (K : PreAbstractSimplicialComplex V) : Prop :=
  ∀ U : Finset V, ∃ S : Finset V, U ⊆ S ∧
    (∀ v ∈ U, ∀ s ∈ K, v ∈ s → s ⊆ S) ∧
    ∀ v : ↥S, (v : V) ∈ U → {(v : V)} ∈ K →
      SphericalSurface (link (reindex K (Embedding.subtype (· ∈ S))) {v})

/-- Pull a family of faces back to a finite set of labels. -/
def restrictFamily (S : Finset V) (A : Finset (Finset V)) : Finset (Finset ↥S) :=
  A.preimage (Finset.map (Embedding.subtype (· ∈ S))) (map_injective _).injOn

omit [DecidableEq V] in
theorem mem_restrictFamily {s : Finset ↥S} :
    s ∈ restrictFamily S A ↔ s.map (Embedding.subtype (· ∈ S)) ∈ A :=
  mem_preimage

omit [DecidableEq V] in
/-- Restricting a family keeps its cardinality if all its labels are retained. -/
theorem card_restrictFamily (h : ∀ s ∈ A, s ⊆ S) : #(restrictFamily S A) = #A := by
  classical
  refine card_bij (fun s _ ↦ s.map (Embedding.subtype (· ∈ S))) ?_ ?_ ?_
  · exact fun _ hs ↦ mem_restrictFamily.mp hs
  · exact fun _ _ _ _ h ↦ map_inj.mp h
  · intro s hs
    have he : (s.subtype (· ∈ S)).map (Embedding.subtype _) = s :=
      subtype_map_of_mem (fun _ hv ↦ h _ hs hv)
    exact ⟨s.subtype (· ∈ S), mem_restrictFamily.mpr (he.symm ▸ hs), he⟩

private theorem regular_restriction (hA : ↑A ⊆ side K i) (ha : ∀ s ∈ A, s ⊆ U)
    (h : ∀ v : ↥S, (v : V) ∈ U → {(v : V)} ∈ K →
      SphericalSurface (link (reindex K (Embedding.subtype (· ∈ S))) {v})) :
    Regular (reindex K (Embedding.subtype (· ∈ S))) (restrictFamily S A) := by
  intro s hs v hv
  have hm := mem_restrictFamily.mp hs
  have hv' : v.val ∈ s.map (Embedding.subtype (· ∈ S)) := mem_map.mpr ⟨v, hv, rfl⟩
  exact h v (ha _ hm hv')
    (face_of_subset (hA hm).1 (singleton_subset_iff.mpr hv') (singleton_nonempty _))

/-- Test both families inside a finite restriction containing the stars of all
vertices touched by either family. -/
theorem SphericalRestrictions.hallBound (h : SphericalRestrictions K)
    (ht : ∀ S : Finset V, TestBound (reindex K (Embedding.subtype (· ∈ S))) i j) :
    HallBound (side K i) (side K j) Adj := by
  intro A B hA hB hAB
  let U := (A ∪ B).biUnion id
  have ha (s) (hs : s ∈ A) : s ⊆ U :=
    fun _ hv ↦ mem_biUnion.mpr ⟨s, mem_union_left B hs, hv⟩
  have hb (s) (hs : s ∈ B) : s ⊆ U :=
    fun _ hv ↦ mem_biUnion.mpr ⟨s, mem_union_right A hs, hv⟩
  obtain ⟨S, hs, _, hl⟩ := h U
  rw [← card_restrictFamily (fun s h ↦ Subset.trans (ha s h) hs),
    ← card_restrictFamily (fun s h ↦ Subset.trans (hb s h) hs)]
  refine ht S _ _ ?_ ?_ (regular_restriction hA ha hl) (regular_restriction hB hb hl) ?_
  · exact fun _ h ↦ (mem_side_reindex _).mpr (hA (mem_restrictFamily.mp h))
  · exact fun _ h ↦ (mem_side_reindex _).mpr (hB (mem_restrictFamily.mp h))
  · intro a ha b hb hab
    exact mem_restrictFamily.mpr (hAB _ (mem_restrictFamily.mp ha) _
      ((mem_side_reindex _).mp hb) ((adj_map _).mpr hab))

end TopologyByExample.PL.InfiniteMatching
