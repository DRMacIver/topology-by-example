/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.InfiniteMatching.Transfer

/-!
# Perfect matchings for locally finite triangulations in dimension three

A finite union of vertex stars is contained in a finite restriction.
This makes the cover graph locally finite, and the spherical links in
these restrictions give both Hall inequalities. Pairing the two parts
then gives an involution of the whole face poset.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function Finset

namespace TopologyByExample.PL

variable {V : Type*} [DecidableEq V] {K : PreAbstractSimplicialComplex V}

namespace InfiniteMatching

namespace SphericalRestrictions

/-- A rank bound follows by testing the vertices of one face. -/
theorem rank (h : SphericalRestrictions K) (s : Finset V) (hs : s ∈ K) : #s ≤ 4 := by
  obtain ⟨S, hsub, _, hl⟩ := h s
  let e : ↥S ↪ V := Embedding.subtype (· ∈ S)
  let t := s.subtype (· ∈ S)
  have he : t.map e = s := subtype_map_of_mem (fun _ hx ↦ hsub hx)
  have ht : t ∈ reindex K e := mem_reindex.mpr (he.symm ▸ hs)
  rw [← he, card_map]
  refine rank_of_links ht fun v hv ↦ hl v (mem_subtype.mp hv) ?_
  exact face_of_subset hs (singleton_subset_iff.mpr (mem_subtype.mp hv))
    (singleton_nonempty _)

/-- The two sides cover every face. -/
theorem partition (h : SphericalRestrictions K) : K.faces = side K 1 ∪ side K 2 := by
  ext s
  rw [Set.mem_union]
  constructor
  · intro hs
    have := h.rank s hs
    have := card_pos.mpr (face_nonempty (K := K) hs)
    rcases (show #s = 1 ∨ #s = 3 ∨ #s = 2 ∨ #s = 4 by omega) with h1 | h3 | h2 | h4
    · exact .inl ⟨hs, .inl h1⟩
    · exact .inl ⟨hs, .inr h3⟩
    · exact .inr ⟨hs, .inl h2⟩
    · exact .inr ⟨hs, .inr h4⟩
  · exact fun hs ↦ hs.elim And.left And.left

omit [DecidableEq V] in
/-- Each face lies on at most one side. -/
theorem disjoint (K : PreAbstractSimplicialComplex V) : Disjoint (side K 1) (side K 2) := by
  refine Set.disjoint_left.mpr fun s hs ht ↦ ?_
  have := hs.2
  have := ht.2
  omega

/-- A fixed face has only finitely many incident covers on the other side. -/
theorem finite_neighbors (h : SphericalRestrictions K) (i j : ℕ) :
    ∀ s ∈ side K i, {t | t ∈ side K j ∧ Adj s t}.Finite := by
  intro s hs
  obtain ⟨v, hv⟩ := face_nonempty hs.1
  obtain ⟨S, hsub, hstar, _⟩ := h s
  refine S.powerset.finite_toSet.subset fun t ht ↦ mem_powerset.mpr ?_
  rcases ht with ⟨ht, hst | hts⟩
  · exact hstar v hv t ht.1 (hst.1.le hv)
  · exact Subset.trans hts.1.le hsub

/-- The two injections obtained from Hall tests yield an adjacent involution. -/
theorem involution (h : SphericalRestrictions K) :
    ∃ m : K.faces → K.faces, Involutive m ∧ ∀ s, Adj s.val (m s).val := by
  have hf : HallBound (side K 1) (side K 2) Adj :=
    h.hallBound fun _ ↦ test_vertices_triangles _
  have hr : HallBound (side K 2) (side K 1) Adj :=
    h.hallBound fun _ ↦ test_edges_tetrahedra _
  rw [h.partition]
  exact involution_of_hall (disjoint K) (fun _ _ h ↦ h.symm) (h.finite_neighbors 1 2)
    (h.finite_neighbors 2 1) hf hr

end SphericalRestrictions

end InfiniteMatching

/-- A possibly infinite simplicial complex admits a perfect matching of its
nonempty faces along cover relations if every finite collection of vertex
stars lies in a finite restriction in which those vertices have spherical links. -/
theorem exists_matching_of_finite_stars (K : PreAbstractSimplicialComplex V)
    (h : ∀ A : Finset V, ∃ S : Finset V, A ⊆ S ∧
      (∀ v ∈ A, ∀ s ∈ K, v ∈ s → s ⊆ S) ∧
      ∀ v : ↥S, (v : V) ∈ A → {(v : V)} ∈ K →
        SphericalSurface (link (reindex K (Embedding.subtype (· ∈ S))) {v})) :
    ∃ m : K.faces → K.faces, Involutive m ∧ ∀ i, i ⋖ m i ∨ m i ⋖ i := by
  obtain ⟨m, hm, hp⟩ := InfiniteMatching.SphericalRestrictions.involution (K := K) h
  exact ⟨m, hm, fun i ↦ (hp i).imp face_covBy_iff.mpr face_covBy_iff.mpr⟩

end TopologyByExample.PL
