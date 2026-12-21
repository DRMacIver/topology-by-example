/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleStar
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint

/-!
# Separation in the doubled star

Each vertex is determined by a pair of distinct maximal positions above it.
A star whose closure is a neighbourhood of the vertex contains both positions.
The copies of each position are inseparable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.DoubleStar

open Point

private theorem maximal_above {p : Point} {x : Space} (hx : x ∈ interior (closure (star p)))
    (y : Point) (hy : Above x.val y) (hm : ∀ z, Above y z → y = z) : Above p y := by
  have hc : (⟨y, false⟩ : Space) ∈ closure (star p) :=
    interior_subset (star_sub isOpen_interior hx hy)
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hc _ (star_open y) (above_refl y)
  rw [hm z.val hz]
  exact hz'

/-- Every least neighbourhood is regular open. -/
theorem star_regular (p : Point) : IsRegularOpen (star p) := by
  refine Subset.antisymm ?_ (interior_maximal subset_closure (star_open _))
  rintro ⟨q, b⟩ hx
  change Above p q
  cases q with
  | hub =>
    have h₀ := maximal_above hx (edge 0) trivial (fun _ h ↦ h)
    have h₁ := maximal_above hx (edge 1) trivial (fun _ h ↦ h)
    cases p <;> simp_all [Above]
  | leaf r =>
    have he := maximal_above hx (edge r) rfl (fun _ h ↦ h)
    have ht := maximal_above hx (tip r) rfl (fun _ h ↦ h)
    cases p <;> simp_all [Above]
  | edge r => exact maximal_above hx (edge r) (above_refl _) (fun _ h ↦ h)
  | tip r => exact maximal_above hx (tip r) (above_refl _) (fun _ h ↦ h)

/-- The least neighbourhoods form a basis of regular open sets. -/
theorem semiregular : SemiregularSpace Space := by
  refine semiregularSpace_iff_isRegularOpen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ hr ↦ hr.isOpen) ?_)
  exact fun x _ hx hu ↦ ⟨_, star_regular _, mem_star x, star_sub hu hx⟩

private theorem other_copy (x : Space) : ∃ y, y ≠ x ∧ y ⤳ x ∧ x ⤳ y := by
  refine ⟨⟨x.val, !x.copy⟩, ?_, spec_iff.mpr (above_refl _), spec_iff.mpr (above_refl _)⟩
  intro h
  have he := congrArg Space.copy h
  simp at he

/-- Each singleton has the other copy in its closure. -/
theorem noClosedPoint : ¬HasClosedPoint Space := by
  rintro ⟨⟨x, hx⟩⟩
  obtain ⟨y, hy, -, h⟩ := other_copy x
  exact hy (h.mem_closed hx rfl)

/-- Every open neighbourhood contains the other copy of its centre. -/
theorem noIsolated : ¬HasIsolatedPoint Space := by
  rintro ⟨⟨x, hx⟩⟩
  obtain ⟨y, hy, h, -⟩ := other_copy x
  exact hy (h.mem_open hx rfl)

end TopologyByExample.DoubleStar
