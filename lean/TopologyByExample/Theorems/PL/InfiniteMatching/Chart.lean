/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.InfiniteMatching.Transfer
public import TopologyByExample.Theorems.PL.LocallyFinite.Chart
public import TopologyByExample.Theorems.PL.Realization.SurfaceLinks
public import TopologyByExample.Theorems.PL.Subdivision.Restriction

/-!
# Finite charts around covers of a face order

A finite restriction containing the whole star of one vertex of the lower
face contains every face comparable to either end of a cover. A spherical
link at this single vertex suffices to produce both signed coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open Subdivision

variable {V : Type*} [DecidableEq V] {K : PreAbstractSimplicialComplex V}
  {p q : K.faces} {S : Finset V}

/-- A spherical vertex link gives conical deletions in the link of every
face incident with the vertex. -/
theorem hasConicalDeletions_of_spherical_vertex [Fintype V] {v : V} {s : Finset V}
    (h : SphericalSurface (link K {v})) (hs : s ∈ K) (hv : v ∈ s) :
    HasConicalDeletions (link K s) := by
  have hd : Disjoint ({v} : Finset V) (s.erase v) :=
    disjoint_singleton_left.mpr (notMem_erase _ _)
  have he : link (link K {v}) (s.erase v) = link K s := by
    rw [link_link hd, singleton_union, insert_erase hv]
  rw [← he]
  rcases (s.erase v).eq_empty_or_nonempty with hem | hne
  · rw [hem, link_empty]
    exact h.hasConicalDeletions
  exact h.hasConicalLinks _ (mem_link_singleton.mpr
    ⟨hne, notMem_erase _ _, by rwa [insert_erase hv]⟩)

omit [DecidableEq V] in
/-- A restriction containing the entire star of a vertex in the lower face
contains every face comparable to either endpoint of a cover. -/
theorem comparable_mem_range_partFaces {v : V}
    (hstar : ∀ s ∈ K, v ∈ s → s ⊆ S) (hv : v ∈ p.val) (hp : p ⋖ q) (r : K.faces)
    (hr : (r ≤ p ∨ p ≤ r) ∨ (r ≤ q ∨ q ≤ r)) :
    r ∈ Set.range (partFaces K S) := by
  rw [mem_range_partFaces]
  have hq := hstar _ q.property ((show p.val ⊆ q.val from hp.le) hv)
  have h : r ≤ q ∨ p ≤ r := by
    rcases hr with (h | h) | (h | h)
    · exact .inl (h.trans hp.le)
    · exact .inr h
    · exact .inl h
    · exact .inr (hp.le.trans h)
  rcases h with hr | hr
  · exact Subset.trans hr hq
  exact hstar _ r.property ((show p.val ⊆ r.val from hr) hv)

/-- It suffices to have one finite restriction containing the star of one
vertex of the lower face, with spherical link at that vertex. -/
theorem finiteChart_of_spherical_restriction (v : ↥S)
    (hstar : ∀ s ∈ K, v.val ∈ s → s ⊆ S)
    (hl : SphericalSurface (link (part K S) {v})) (hv : v.val ∈ p.val) (hp : p ⋖ q) :
    Nonempty (Edge.FiniteChart p q) := by
  let := Fintype.ofFinite (part K S).faces
  have hc := comparable_mem_range_partFaces hstar hv hp
  obtain ⟨lo, hlo⟩ := hc p (.inl (.inl le_rfl))
  obtain ⟨hi, hhi⟩ := hc q (.inr (.inl le_rfl))
  have hcov : lo ⋖ hi := CovBy.of_image (partFaces K S) (by rwa [hlo, hhi])
  have hvlo : v ∈ lo.val := by
    rw [← mem_map' (labelInclusion S)]
    change v.val ∈ (partFaces K S lo).val
    rwa [hlo]
  obtain ⟨f⟩ := chart_of_conical_link hcov
    (hasConicalDeletions_of_spherical_vertex hl lo.property hvlo)
  exact ⟨{ carrier := (part K S).faces
           embed := partFaces K S
           lo := lo
           hi := hi
           embed_lo := hlo
           embed_hi := hhi
           contains := hc
           chart := f }⟩

/-- Finite stars with spherical links supply a finite chart at every cover
of the face order, even when the complex itself is infinite. -/
theorem finiteChart_of_finite_stars (h : InfiniteMatching.SphericalRestrictions K)
    (hp : p ⋖ q) : Nonempty (Edge.FiniteChart p q) := by
  obtain ⟨v, hv⟩ := face_nonempty (K := K) p.property
  obtain ⟨S, hs, hstar, hl⟩ := h {v}
  let x : ↥S := ⟨v, hs (mem_singleton_self v)⟩
  have hvK := face_of_subset (K := K) p.property (singleton_subset_iff.mpr hv)
    (singleton_nonempty _)
  exact finiteChart_of_spherical_restriction x (hstar v (mem_singleton_self _))
    (hl x (mem_singleton_self _) hvK) hv hp

end TopologyByExample.PL
