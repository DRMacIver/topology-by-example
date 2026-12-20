/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Theorems.CutPoints

/-!
# The cut point of a wedge

Removing the glued point of a wedge separates the two punctured summands.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace WedgeAt

/-- Removing the glued point disconnects a wedge of two nontrivial spaces at closed points. -/
theorem not_isPreconnected_compl_glue {x₀ : X} {y₀ : Y} [Nontrivial X] [Nontrivial Y]
    (hx₀ : IsClosed ({x₀} : Set X)) (hy₀ : IsClosed ({y₀} : Set Y)) :
    ¬IsPreconnected ({glue}ᶜ : Set (WedgeAt X Y x₀ y₀)) := by
  have hU : IsOpen (inl (x₀ := x₀) (y₀ := y₀) '' ({x₀}ᶜ : Set X)) :=
    isOpen_image_inl_of_notMem hx₀.isOpen_compl (by simp)
  have hV : IsOpen (inr (x₀ := x₀) (y₀ := y₀) '' ({y₀}ᶜ : Set Y)) :=
    isOpen_image_inr_of_notMem hy₀.isOpen_compl (by simp)
  obtain ⟨x, hx⟩ := exists_ne x₀
  obtain ⟨y, hy⟩ := exists_ne y₀
  intro h
  obtain ⟨_, _, ⟨a, ha, rfl⟩, ⟨_, _, he⟩⟩ :=
    h _ _ hU hV (by
      rintro (_ | a | b) hz
      · exact (hz rfl).elim
      · exact Or.inl ⟨a, a.property, inl_of_ne a.property⟩
      · exact Or.inr ⟨b, b.property, inr_of_ne b.property⟩)
      ⟨left ⟨x, hx⟩, by simp, x, hx, inl_of_ne hx⟩
      ⟨right ⟨y, hy⟩, by simp, y, hy, inr_of_ne hy⟩
  exact ha (inl_eq_inr_iff.mp he.symm).1

end WedgeAt

/-- A wedge of two connected nonsingleton spaces with closed points has a cut point. -/
theorem ClosedPointWedge.hasCutPoint [hX : HasClosedPoint X] [hY : HasClosedPoint Y]
    [PreconnectedSpace X] [PreconnectedSpace Y] (hx : ¬Subsingleton X) (hy : ¬Subsingleton Y) :
    HasCutPoint (ClosedPointWedge X Y) := by
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp hx
  have : Nontrivial Y := not_subsingleton_iff_nontrivial.mp hy
  apply (Homeomorph.hasCutPoint_iff ClosedPointWedge.equivWedgeAt).mpr
  exact
    { toPreconnectedSpace := WedgeAt.preconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩
      exists_point := ⟨WedgeAt.glue, WedgeAt.not_isPreconnected_compl_glue
        (ClosedPointWedge.isClosed_canonicalBasepoint hX)
        (ClosedPointWedge.isClosed_canonicalBasepoint hY)⟩ }

end TopologyByExample
