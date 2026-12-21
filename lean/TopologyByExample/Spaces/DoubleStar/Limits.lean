/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleStar
public import TopologyByExample.Theorems.FiniteNeighbourhoods
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Homeomorphisms and compact saturated sets of the doubled star

The two levels of the specialization order preclude a strict specialization
within a homeomorphism orbit. Compact sets missing the centre are finite,
and any saturated set meeting the centre contains its full open star.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.DoubleStar

open Point

private theorem extremal (p : Point) :
    (∀ q, Above q p → Above p q) ∨ (∀ q, Above p q → Above q p) := by
  cases p with
  | hub | leaf _ =>
    left
    intro q
    cases q <;> simp [Above, eq_comm]
  | edge _ | tip _ =>
    right
    intro q
    cases q <;> simp [Above, eq_comm]

/-- If the image of a point specialises to it, the next iterate specialises to
the image. One of these two specializations must reverse. -/
theorem compactOpen : CompactOpenHomeoGroup Space := by
  apply compactOpen_of_comparable_orbits
  intro e x h
  rcases extremal (e x).val with hmin | hmax
  · exact spec_iff.mpr (hmin _ (spec_iff.mp h))
  · have he : e x ⤳ e (e x) := spec_iff.mpr (hmax _ (spec_iff.mp (h.map e.continuous)))
    simpa using he.map e.symm.continuous

private theorem finite_leaf (r : ℝ) : (star (leaf r)).Finite := by
  have h : ({leaf r, edge r, tip r} : Set Point).Finite := by simp
  apply ((h.prod (finite_univ (α := Bool))).image (fun p ↦ Space.mk p.1 p.2)).subset
  rintro ⟨p, b⟩ hp
  refine ⟨(p, b), ⟨?_, trivial⟩, rfl⟩
  cases p <;> simp_all [star, Above, eq_comm]

private theorem finite_off {K : Set Space} (hk : IsCompact K)
    (hn : ∀ b, (⟨hub, b⟩ : Space) ∉ K) : K.Finite := by
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover (fun r ↦ star (leaf r))
    (fun r ↦ star_open (leaf r)) (by
      rintro ⟨(_ | r | r | r), b⟩ hx
      · exact (hn b hx).elim
      all_goals exact mem_iUnion.mpr ⟨r, by simp [star, Above]⟩)
  exact (s.finite_toSet.biUnion fun r _ ↦ finite_leaf r).subset hs

private theorem finite_or_centre {K : Set Space} (hk : IsCompact K) (hs : IsSaturated K) :
    K.Finite ∨ star hub ⊆ K := by
  by_cases h : ∃ b, (⟨hub, b⟩ : Space) ∈ K
  · obtain ⟨b, hb⟩ := h
    exact Or.inr fun _ hx ↦ isSaturated_iff_forall_specLE.mp hs _ hb _
      (specLE_iff_specializes.mpr (spec_iff.mpr hx))
  · exact Or.inl (finite_off hk (not_exists.mp h))

private theorem compact_star (p : Point) : IsCompact (star p) := by
  have he : star p = nhdsKer ({⟨p, false⟩} : Set Space) := by
    ext x
    rw [mem_nhdsKer_singleton, spec_iff]
    rfl
  rw [he]
  exact isCompact_singleton.nhdsKer

/-- Two compact saturated sets have finite intersection unless both contain
the star of the centre. In that case their intersection adds only finitely
many points to that compact star. -/
theorem coherent : CoherentSpace Space := by
  constructor
  intro K L hk sk hl sl
  rcases finite_or_centre hk sk with h | h
  · exact (h.subset inter_subset_left).isCompact
  rcases finite_or_centre hl sl with g | g
  · exact (g.subset inter_subset_right).isCompact
  have he : star hub ⊆ K ∩ L := subset_inter h g
  have hf := finite_off (hk.diff (star_open hub)) (fun _ hx ↦ hx.2 (above_refl hub))
  rw [← union_sdiff_cancel he]
  exact (compact_star hub).union (hf.subset (sdiff_subset_sdiff_left inter_subset_left)).isCompact

end TopologyByExample.DoubleStar
