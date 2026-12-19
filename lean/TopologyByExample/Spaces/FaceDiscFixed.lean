/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FaceDiscTrace
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Fixed points in the face space of the attached disc

From a fixed-point-free order map one could select a simplicial vertex
map carrying no simplex onto itself. The integer trace calculation from
the triangulation excludes this possibility.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.FaceDisc

private theorem ascending {f : Space → Space} (hf : Monotone f) (s : Space)
    (hs : s ≤ f s) : ∃ t, f t = t := by
  induction s using WellFoundedGT.induction with
  | ind s ih =>
    rcases hs.eq_or_lt with h | h
    · exact ⟨s, h.symm⟩
    · exact ih (f s) h (hf hs)

/-- Every continuous self-map of the face space fixes a point. -/
theorem fixedPoint : FixedPointProperty Space := by
  refine ⟨fun f hf ↦ ?_⟩
  have hm := Topology.IsUpperSet.monotone_iff_continuous.mpr hf
  choose g hg using fun a ↦ (f (vertex a)).property.1
  have hs (s : Finset V) (h : Face s) : s.image g ⊆ (f ⟨s, h⟩).val := by
    intro u hu
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hu
    exact le_iff.mp (hm (vertex_le.mpr ha)) (hg a)
  by_contra hn
  apply Moving.false (g := g)
  constructor
  · intro s h
    obtain ⟨t, ht⟩ := (f ⟨s, h⟩).property.2
    exact ⟨h.1.image _, t, (hs s h).trans ht⟩
  · intro s h h'
    exact hn (ascending hm ⟨s, h⟩ (le_iff.mpr (h'.trans (hs s h))))

end TopologyByExample.FaceDisc
