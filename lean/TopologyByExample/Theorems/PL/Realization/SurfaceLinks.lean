/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Realization.Lower
public import TopologyByExample.Theorems.PL.Cycles.Link
public import TopologyByExample.Theorems.PL.Cycles.Arc
public import TopologyByExample.Theorems.PL.Surface.Cone

/-!
# Conical links in dimension three

The vertex links in a spherical surface are cycles. The vertex links in a
cycle are boundaries of edges. Combining conical vertex deletions at these
three levels gives signed coordinates along every cover in the face order
of a complex with spherical vertex links.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Finset

variable {V : Type*} [DecidableEq V] {s t : Finset V}

/-- A link in a simplex boundary is again a simplex boundary. -/
theorem link_simplexBoundary_of_subset (h : t ⊆ s) :
    link (simplexBoundary s) t = simplexBoundary (s \ t) := by
  refine SetLike.ext fun u ↦ ?_
  rw [mem_link, mem_simplexBoundary, mem_simplexBoundary]
  constructor
  · rintro ⟨hu, hd, _, htu, hn⟩
    refine ⟨hu, subset_sdiff.mpr ⟨Subset.trans subset_union_right htu, hd⟩,
      fun g ↦ hn ?_⟩
    exact (union_sdiff_of_subset h).symm.subset.trans (union_subset_union_right g)
  · rintro ⟨hu, hus, hn⟩
    obtain ⟨hu', hd⟩ := subset_sdiff.mp hus
    refine ⟨hu, hd, hu.mono subset_union_right, union_subset h hu', fun g ↦ hn ?_⟩
    intro i hi
    exact (mem_union.mp (g (mem_sdiff.mp hi).1)).resolve_left (mem_sdiff.mp hi).2

private theorem mem_boundary_pair {a b : V} (h : a ≠ b) :
    t ∈ simplexBoundary {a, b} ↔ t = {a} ∨ t = {b} := by
  have hp : #({a, b} : Finset V) = 2 := by
    rw [card_insert_of_notMem (mt mem_singleton.mp h), card_singleton]
  constructor
  · intro ht
    have hlt := card_lt_card ht.2
    have hpos := card_pos.mpr ht.1
    obtain ⟨i, rfl⟩ := card_eq_one.mp (show #t = 1 by omega)
    have hi := singleton_subset_iff.mp ht.2.1
    rw [mem_insert, mem_singleton] at hi
    exact hi.imp (congrArg singleton) (congrArg singleton)
  · rintro (rfl | rfl)
    · rw [pair_comm]
      exact ⟨singleton_nonempty _, ssubset_insert (mt mem_singleton.mp h.symm)⟩
    · exact ⟨singleton_nonempty _, ssubset_insert (mt mem_singleton.mp h)⟩

variable [Fintype V] {K : PreAbstractSimplicialComplex V}

/-- The link of every nonempty face has conical vertex deletions. -/
def HasConicalLinks (K : PreAbstractSimplicialComplex V) : Prop :=
  ∀ s ∈ K, HasConicalDeletions (link K s)

/-- It suffices to check vertex links and all links inside each one. -/
theorem HasConicalLinks.of_vertices
    (h : ∀ v, {v} ∈ K → HasConicalDeletions (link K {v}) ∧ HasConicalLinks (link K {v})) :
    HasConicalLinks K := by
  intro s hs
  obtain ⟨v, hv⟩ := face_nonempty hs
  obtain ⟨hd, hl⟩ := h v (face_of_subset hs (singleton_subset_iff.mpr hv) (singleton_nonempty _))
  by_cases he : s.erase v = ∅
  · have h' := ((erase_eq_empty_iff s v).mp he).resolve_left (face_nonempty hs).ne_empty
    rw [h']
    exact hd
  have hm : s.erase v ∈ link K {v} :=
    mem_link_singleton.mpr ⟨ne_empty_iff_nonempty.mp he, notMem_erase _ _, by
      rw [insert_erase hv]
      exact hs⟩
  have hd' : Disjoint ({v} : Finset V) (s.erase v) :=
    disjoint_singleton_left.mpr (notMem_erase _ _)
  have ht := hl _ hm
  rwa [link_link hd', singleton_union, insert_erase hv] at ht

/-- All links in any simplex boundary have conical vertex deletions. -/
theorem simplexBoundary_hasConicalLinks (s : Finset V) : HasConicalLinks (simplexBoundary s) := by
  intro t ht
  rw [link_simplexBoundary_of_subset ht.2.1]
  exact simplexBoundary_hasConicalDeletions _

/-- The vertex links of a cycle are boundaries of edges. -/
theorem SphericalCurve.hasConicalLinks (h : SphericalCurve K) : HasConicalLinks K := by
  refine HasConicalLinks.of_vertices fun v hv ↦ ?_
  obtain ⟨a, b, hab, hn⟩ := h.two_neighbors hv
  have he : link K {v} = simplexBoundary {a, b} := by
    refine SetLike.ext fun t ↦ ?_
    rw [h.mem_link_iff hn, mem_boundary_pair hab]
  rw [he]
  exact ⟨simplexBoundary_hasConicalDeletions _, simplexBoundary_hasConicalLinks _⟩

/-- The punctured-surface theorem produces conical vertex deletions. -/
theorem SphericalSurface.hasConicalDeletions (h : SphericalSurface K) : HasConicalDeletions K := by
  intro v hv
  obtain ⟨f, hf⟩ := h.deletion_cone hv
  exact isCone_deletion_of_homeomorph f hf

/-- Every link on a spherical surface has conical vertex deletions. -/
theorem SphericalSurface.hasConicalLinks (h : SphericalSurface K) : HasConicalLinks K := by
  refine HasConicalLinks.of_vertices fun v hv ↦ ?_
  have hc := h.sphericalCurve_link hv
  exact ⟨fun _ hu ↦ hc.isCone_deletion hu, hc.hasConicalLinks⟩

/-- Spherical vertex links give conical deletions at all higher links as well. -/
theorem hasConicalLinks_of_spherical_links
    (h : ∀ v, {v} ∈ K → SphericalSurface (link K {v})) : HasConicalLinks K :=
  HasConicalLinks.of_vertices fun v hv ↦
    ⟨(h v hv).hasConicalDeletions, (h v hv).hasConicalLinks⟩

omit [Fintype V] in
/-- Signed coordinates along each cover in the face order of a complex
with spherical vertex links. -/
theorem chart_of_spherical_links [Finite V] [Fintype K.faces]
    (h : ∀ v, {v} ∈ K → SphericalSurface (link K {v})) {p q : K.faces} (hpq : p ⋖ q) :
    Nonempty (Edge.Chart p q) := by
  let := Fintype.ofFinite V
  exact chart_of_conical_link hpq (hasConicalLinks_of_spherical_links h p.val p.property)

end TopologyByExample.PL
