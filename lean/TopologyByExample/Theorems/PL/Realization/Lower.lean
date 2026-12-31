/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Realization.BoundaryMove
public import TopologyByExample.Theorems.PL.Realization.Splitting
public import TopologyByExample.Theorems.PL.Bistellar.Homeomorphism
public import TopologyByExample.Theorems.PL.Motion.Tube

/-!
# The two splittings along a cover of simplicial faces

The lower splitting uses a single stellar subdivision in the boundary
of the larger face. For the upper splitting it suffices to have conical
vertex deletions in the link of the smaller face.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Set Directions

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- Vertex deletions in a simplex boundary are cones on their links. -/
theorem simplexBoundary_hasConicalDeletions (s : Finset V) :
    HasConicalDeletions (simplexBoundary s) := by
  intro v hv
  obtain ⟨f, hf⟩ := (simplexBoundary_bistellar hv).realization
  exact isCone_deletion_of_homeomorph f fun x ↦ hf _ x.support_mem

variable {K : PreAbstractSimplicialComplex V} [Fintype K.faces] {p q : K.faces}

omit [Fintype V] [DecidableEq V] in
/-- Deleting a facet direction among the proper subfaces always leaves
a cone on the directions strictly below that facet. -/
theorem isCone_lower [Finite V] (h : p ⋖ q) :
    IsCone (part (Iio q \ {p}) (Iio p)) := by
  classical
  let := Fintype.ofFinite V
  exact isCone_lower_of_boundary h (simplexBoundary_hasConicalDeletions q.val)

omit [Fintype V] [DecidableEq V] in
/-- The signed coordinate below the upper end of a cover exists in every
finite simplicial complex. -/
theorem lowerSplit [Finite V] (h : p ⋖ q) : Nonempty (Split (Iio q) p (Iio p)) := by
  classical
  let := Fintype.ofFinite V
  exact lowerSplit_of_boundary h (simplexBoundary_hasConicalDeletions q.val)

/-- Conical vertex deletions in the link give both splittings along a cover. -/
theorem chart_of_conical_link (h : p ⋖ q) (hc : HasConicalDeletions (link K p.val)) :
    Nonempty (Edge.Chart p q) := by
  obtain ⟨e⟩ := lowerSplit h
  obtain ⟨f⟩ := upperSplit_of_link h hc
  exact ⟨h, e, f⟩

end TopologyByExample.PL
