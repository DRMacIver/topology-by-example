/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Retractions with connected fibres

For a monotone retraction `r` onto `K`, adjoining to a connected set all the fibres
over its points preserves connectedness. In particular, if `B` has connected
complement, then so does `B ∩ r ⁻¹' B`. Components of the latter set that meet
`K` are invariant under `r`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {K B : Set X} {r : X → X}

/-- A retraction onto `K` with connected point inverses. We regard its codomain as
the ambient space, so fibres outside `K` are empty. -/
structure IsMonotoneRetraction (r : X → X) (K : Set X) : Prop where
  /-- The map is continuous in the ambient topology. -/
  continuous : Continuous r
  /-- Every image point belongs to the retract. -/
  mem : ∀ x, r x ∈ K
  /-- Every point of the retract is fixed. -/
  fix : ∀ x ∈ K, r x = x
  /-- Nonempty fibres are connected. -/
  fibre : ∀ y, IsPreconnected (r ⁻¹' {y})

namespace IsMonotoneRetraction

/-- It suffices to join each point to its image within its fibre. -/
theorem of_join (hc : Continuous r) (hm : ∀ x, r x ∈ K) (he : ∀ x ∈ K, r x = x)
    (hj : ∀ x ∉ K, ∃ s : Set X, IsPreconnected s ∧ x ∈ s ∧ r x ∈ s ∧ ∀ z ∈ s, r z = r x) :
    IsMonotoneRetraction r K := by
  refine ⟨hc, hm, he, fun y ↦ isPreconnected_of_forall y ?_⟩
  intro x hx
  change r x = y at hx
  subst y
  by_cases h : x ∈ K
  · exact ⟨{x}, singleton_subset_iff.mpr rfl, he x h, rfl, isPreconnected_singleton⟩
  obtain ⟨s, hs, hxs, hrs, hconst⟩ := hj x h
  exact ⟨s, fun z hz ↦ hconst z hz, hrs, hxs, hs⟩

/-- The retraction is idempotent. -/
theorem idempotent (hr : IsMonotoneRetraction r K) (x : X) : r (r x) = r x :=
  hr.fix _ (hr.mem x)

/-- Adjoining whole fibres to a preconnected set preserves preconnectedness. -/
theorem isPreconnected_union_preimage (hr : IsMonotoneRetraction r K) (hB : IsPreconnected B) :
    IsPreconnected (B ∪ r ⁻¹' B) := by
  rcases B.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · simp only [preimage_empty, union_empty, isPreconnected_empty]
  apply isPreconnected_of_forall x
  rintro y (hy | hy)
  · exact ⟨B, subset_union_left, hx, hy, hB⟩
  refine ⟨B ∪ r ⁻¹' {r y}, union_subset_union_right _ (preimage_mono (singleton_subset_iff.mpr hy)),
    Or.inl hx, Or.inr rfl, hB.union (r y) hy ?_ (hr.fibre _)⟩
  exact hr.idempotent y

/-- One can impose the same condition on a point and its image without disconnecting
the complement. -/
theorem isPreconnected_compl_inter_preimage (hr : IsMonotoneRetraction r K)
    (hB : IsPreconnected Bᶜ) : IsPreconnected (B ∩ r ⁻¹' B)ᶜ := by
  rw [compl_inter, ← preimage_compl]
  exact hr.isPreconnected_union_preimage hB

/-- The component through a point of the retract maps to itself. -/
theorem mapsTo_component (hr : IsMonotoneRetraction r K) {x : X} (hx : x ∈ K) (hB : x ∈ B) :
    MapsTo r (connectedComponentIn (B ∩ r ⁻¹' B) x) (connectedComponentIn (B ∩ r ⁻¹' B) x) := by
  have hx' : x ∈ B ∩ r ⁻¹' B := ⟨hB, show r x ∈ B from (hr.fix _ hx).symm ▸ hB⟩
  apply mapsTo_iff_image_subset.mpr
  refine IsPreconnected.subset_connectedComponentIn
    (isPreconnected_connectedComponentIn.image r hr.continuous.continuousOn)
    ⟨x, mem_connectedComponentIn hx', hr.fix x hx⟩ ?_
  rintro _ ⟨y, hy, rfl⟩
  have hry : r y ∈ B := (connectedComponentIn_subset _ _ hy).2
  exact ⟨hry, show r (r y) ∈ B from (hr.idempotent y).symm ▸ hry⟩

end IsMonotoneRetraction

end TopologyByExample
