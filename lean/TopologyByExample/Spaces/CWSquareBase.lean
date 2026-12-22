/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWHigmanDouble

/-!
# Identifying the axes of a product of aspherical homology spheres

Let `B` be the finite order modelling an aspherical homology two-sphere.
Join both axes of `B × B` by cylinders to one more copy of `B`. The two
cylinders over the basepoint make a circle, a retract of this space.
Attach an acyclic Higman complex along that circle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWSquare

open FinitePoset FinitePoset.Pi1Cert.Examples FinitePoset.DoubleCylinder
open FinitePoset.HigmanAspherical.FreeSeam

/-- The aspherical homology two-sphere in the finite order model. -/
abbrev B := CWHigmanDouble.Model

local instance : PathConnectedSpace circle4Code.Space := circle4_pathConnectedSpace

instance : PathConnectedSpace B := connected _ _
instance : T0Space B := t0Space_of_isUpperSet
instance : Fintype B := Fintype.ofFinite _

/-- A basepoint on the attaching circle. -/
def b : B := mid ⟨0, by decide⟩

/-- The corresponding vertex of the order complex. -/
def b' : CWHigmanDouble.Space := McCord.Realization.vertex b

/-- Two copies of the sphere, one for each axis. -/
abbrev E := B ⊕ B

/-- First coordinate axis. -/
def axis₁ : B →o B × B := ⟨fun x ↦ (x, b), fun _ _ h ↦ ⟨h, le_rfl⟩⟩

/-- Second coordinate axis. -/
def axis₂ : B →o B × B := ⟨fun x ↦ (b, x), fun _ _ h ↦ ⟨le_rfl, h⟩⟩

/-- Map each copy to its axis. -/
def f : E →o B × B where
  toFun := Sum.elim axis₁ axis₂
  monotone' := by
    rintro (x | x) (y | y) h
    · exact axis₁.monotone (Sum.inl_le_inl_iff.mp h)
    · exact (Sum.not_inl_le_inr h).elim
    · exact (Sum.not_inr_le_inl h).elim
    · exact axis₂.monotone (Sum.inr_le_inr_iff.mp h)

/-- Send both copies identically to the sphere. -/
def g : E →o B where
  toFun := Sum.elim id id
  monotone' := by
    rintro (x | x) (y | y) h
    · exact Sum.inl_le_inl_iff.mp h
    · exact (Sum.not_inl_le_inr h).elim
    · exact (Sum.not_inr_le_inl h).elim
    · exact Sum.inr_le_inr_iff.mp h

/-- The two cylinders identifying the axes up to homotopy. -/
abbrev T := DoubleCylinder f g

instance : PathConnectedSpace T := connected _ _
instance : T0Space T := t0Space_of_isUpperSet

private def p₀ : circle4Code.Space := ⟨0, by decide⟩
private def p₁ : circle4Code.Space := ⟨1, by decide⟩
private def p₂ : circle4Code.Space := ⟨2, by decide⟩
private def p₃ : circle4Code.Space := ⟨3, by decide⟩

private theorem four : ∀ x : circle4Code.Space, x = p₀ ∨ x = p₁ ∨ x = p₂ ∨ x = p₃ := by
  decide +kernel

/-- The section consisting of the two cylinders over the basepoint. -/
def stable : circle4Code.Space →o T where
  toFun x := if x.val = 0 then left (b, b) else if x.val = 1 then right b
    else if x.val = 2 then mid (.inl b) else mid (.inr b)
  monotone' := by
    intro x y h
    rcases four x with rfl | rfl | rfl | rfl <;>
      rcases four y with rfl | rfl | rfl | rfl <;>
      first | exact le_rfl | exfalso; revert h; decide +kernel | exact le_refl b |
        exact le_refl (b, b)

/-- Collapse each target and each component of the intersection to a point. -/
def proj : T →o circle4Code.Space where
  toFun
    | left _ => ⟨0, by decide⟩
    | right _ => ⟨1, by decide⟩
    | mid (.inl _) => ⟨2, by decide⟩
    | mid (.inr _) => ⟨3, by decide⟩
  monotone' := by
    rintro (x | x | (x | x)) (y | y | (y | y)) h <;>
      first | exact False.elim h | exact (Sum.not_inl_le_inr h).elim |
        exact (Sum.not_inr_le_inl h).elim | dsimp only; decide +kernel

/-- The circle is a retract. -/
theorem proj_stable (x : circle4Code.Space) : proj (stable x) = x := by
  rcases four x with rfl | rfl | rfl | rfl <;> rfl

/-- Kill the homology of the circle using an acyclic Higman order. -/
abbrev D := DoubleCylinder stable attachment

instance : PathConnectedSpace D := connected _ _
instance : T0Space D := t0Space_of_isUpperSet
instance : Fintype D := Fintype.ofFinite _

/-- Include the product through both double cylinders. -/
def incl : B × B →o D := ⟨fun x ↦ left (left x), fun _ _ h ↦ h⟩

/-- The geometric realisation of the resulting finite order. -/
abbrev Space := McCord.Realization D

end TopologyByExample.CWSquare
