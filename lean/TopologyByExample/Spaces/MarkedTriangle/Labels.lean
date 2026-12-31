/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.TraceForms
public import TopologyByExample.Spaces.MarkedTriangle.Diagram
public import TopologyByExample.Spaces.MarkedTriangle.Symmetry

/-!
# The two alternating-group covers of the cell sets

Both label maps are surjective, and their kernels have trivial
vertex stabilizers. They therefore give free actions in every
degree of the triangle complex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Marked

open TriangleGroups.Dual Signature

attribute [local instance] act₀ act₁ act₂

/-- The first surface action, with the labels restricted to the alternating group. -/
def firstCover : OrbitCover K H Letters.G where
  inc := inc
  label := markedLabels.codRestrict Letters.G fun x ↦
    range_marked ▸ (show markedLabels x ∈ markedLabels.range from ⟨x, rfl⟩)
  onto := by
    intro a
    obtain ⟨x, hx⟩ := (show a.val ∈ markedLabels.range by rw [range_marked]; exact a.property)
    exact ⟨x, Subtype.ext hx⟩
  kernel x := by
    constructor
    · intro h
      have he : markedLabels x = 1 := congrArg (fun a : Letters.G ↦ a.val) h
      exact ⟨⟨x.val, x.property, he⟩, rfl⟩
    · rintro ⟨k, rfl⟩
      exact Subtype.ext (inc_labels k)

theorem first_labels (A : Symmetry) (x : H) :
    firstCover.label (A.aut x) = firstCover.label x := Subtype.ext (A.preserves x)

/-- The second surface action, with the labels restricted to the alternating group. -/
def secondCover : OrbitCover J second.D Letters.G where
  inc := J.subtype
  label := secondLabels.codRestrict Letters.G fun x ↦
    Letters.range_second ▸ (show secondLabels x ∈ secondLabels.range from ⟨x, rfl⟩)
  onto := by
    intro a
    obtain ⟨x, hx⟩ := (show a.val ∈ secondLabels.range by
      rw [Letters.range_second]; exact a.property)
    exact ⟨x, Subtype.ext hx⟩
  kernel x := by
    constructor
    · intro h
      exact ⟨⟨x, congrArg (fun a : Letters.G ↦ a.val) h⟩, rfl⟩
    · rintro ⟨k, rfl⟩
      exact Subtype.ext k.property

theorem vertex_free {t : Signature} (U : Subgroup t.D)
    (hc : ∀ x ∈ U, AtCorner x → x = 1) : IsCancelSMul U (Vertex t) := by
  apply isCancelSMul_iff_eq_one_of_smul_eq.mpr
  intro g x h
  exact Subtype.ext (hc g.val g.property (tr₀_fixed (d := g.val) (x := x) h))

end TopologyByExample.TriangleGroups.Marked
