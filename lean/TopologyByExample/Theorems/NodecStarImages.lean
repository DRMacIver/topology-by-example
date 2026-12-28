/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecStars
public import TopologyByExample.Theorems.FunctionallyCountable
import all TopologyByExample.Theorems.NodecSequences

/-!
# Real images of strongly star-compact nodec spaces

Off a finite exceptional set of values every fibre is open. A closed set
missing those exceptions contains only finitely many values, since a star
selection must meet each corresponding fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologyByExample.StarCover

namespace TopologyByExample.NodecSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem finite_away [T1Space Y] (h : NodecSpace X) (hs : StronglyStarCompact X)
    {f : X → Y} (hf : Continuous f) {F : Set Y} (hc : IsClosed F)
    (he : ∀ x, IsClosed ({x} : Set X) → ¬ IsOpen ({x} : Set X) → f x ∉ F) :
    (range f ∩ F).Finite := by
  classical
  let U (y : Y) := if y ∈ F then f ⁻¹' {y} else f ⁻¹' Fᶜ
  have ho (y : Y) : IsOpen (U y) := by
    unfold U
    by_cases hy : y ∈ F
    · rw [ite_eq_left hy]
      refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
      by_cases hx' : IsClosed ({x} : Set X)
      · have hi : IsOpen ({x} : Set X) := by_contra fun hn ↦
          he x hx' hn ((show f x = y from hx).symm ▸ hy)
        exact Filter.mem_of_superset (hi.mem_nhds rfl) (singleton_subset_iff.mpr hx)
      have hsub := closure_minimal (singleton_subset_iff.mpr hx)
        (isClosed_singleton.preimage hf)
      exact Filter.mem_of_superset (mem_interior_iff_mem_nhds.mp (h.interior_singleton hx')) hsub
    rw [ite_eq_right hy]
    exact hc.isOpen_compl.preimage hf
  have cov (x : X) : ∃ y, x ∈ U y := by
    refine ⟨f x, ?_⟩
    unfold U
    split
    · exact rfl
    exact ‹f x ∉ F›
  obtain ⟨A, ha, hs⟩ := PointStar.elim hs U ho cov
  refine ((show A.Finite from ha).image f).subset ?_
  rintro _ ⟨⟨x, rfl⟩, hx⟩
  obtain ⟨y, hy, z, hz, hz'⟩ := hs x
  unfold U at hy hz'
  split at hy
  · rename_i hfy
    rw [ite_eq_left hfy] at hz'
    exact ⟨z, hz, (show f z = y from hz').trans (show f x = y from hy).symm⟩
  exact (hy hx).elim

/-- Every strongly star-compact nodec space is functionally countable. -/
theorem functionallyCountable_of_stronglyStarCompact (h : NodecSpace X)
    (hs : StronglyStarCompact X) : FunctionallyCountable X := by
  intro f hf
  let E := f '' {x | IsClosed ({x} : Set X) ∧ ¬ IsOpen ({x} : Set X)}
  have he : E.Finite := h.finite_image_closed hs hf
  obtain ⟨U, ho, hu⟩ := he.isClosed.isGδ.eq_iInter_nat
  have hfin (n : ℕ) : (range f ∩ (U n)ᶜ).Finite := by
    refine h.finite_away hs hf (ho n).isClosed_compl fun x hc hi hn ↦ ?_
    have hx : f x ∈ E := ⟨x, ⟨hc, hi⟩, rfl⟩
    exact hn (mem_iInter.mp (hu ▸ hx) n)
  refine (he.countable.union (countable_iUnion fun n ↦ (hfin n).countable)).mono ?_
  intro y hy
  by_cases hE : y ∈ E
  · exact .inl hE
  rw [hu, mem_iInter] at hE
  obtain ⟨n, hn⟩ := not_forall.mp hE
  exact .inr (mem_iUnion.mpr ⟨n, hy, hn⟩)

end TopologyByExample.NodecSpace
