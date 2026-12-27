/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CylinderMap
public import TopologyByExample.Theorems.CellLike.Attachment

/-!
# Simultaneous attachment in the domain and codomain

If two attachment steps correspond under a map, their mapping
cylinders are related by attachment of the cell cylinders
along the boundary cylinders.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {A A' B B' C C' E E' : SSet.{0}} {I : Type}
  {i : A ⟶ A'} {j : C ⟶ C'} {e : E ⟶ E'} {b : B ⟶ B'}

/-- Two attachment diagrams with corresponding cells. -/
structure Aligned (D : Attachment i e I) (F' : Attachment j b I)
    (a : A ⟶ C) (a' : A' ⟶ C') (f : E ⟶ B) (f' : E' ⟶ B') : Prop where
  boundary : i ≫ a' = a ≫ j
  square : e ≫ f' = f ≫ b
  face : ∀ n, D.face n ≫ f = a ≫ F'.face n
  cell : ∀ n, D.cell n ≫ f' = a' ≫ F'.cell n

namespace Aligned

variable {D : Attachment i e I} {F' : Attachment j b I} {a : A ⟶ C} {a' : A' ⟶ C'}
  {f : E ⟶ B} {f' : E' ⟶ B'} (H : Aligned D F' a a' f f')

/-- Each new cell contributes one cylinder. -/
def attach : Attachment (Cyl.map i j H.boundary) (Cyl.map e b H.square) I where
  face n := Cyl.map _ _ (H.face n)
  cell n := Cyl.map _ _ (H.cell n)
  comm n := by
    apply NatTrans.ext
    funext k
    apply ConcreteCategory.hom_ext
    rintro (y | ⟨t, x⟩)
    · exact congrArg Sum.inl (congr_hom (NatTrans.congr_app (F'.comm n) k) y)
    · exact congrArg (fun z ↦ Sum.inr (t, z)) (congr_hom (NatTrans.congr_app (D.comm n) k) x)
  cover := by
    rintro k (y | ⟨t, x⟩)
    · rcases F'.cover y with ⟨z, rfl⟩ | ⟨n, z, rfl⟩
      · exact Or.inl ⟨.inl z, rfl⟩
      · exact Or.inr ⟨n, .inl z, rfl⟩
    · rcases D.cover x with ⟨z, rfl⟩ | ⟨n, z, rfl⟩
      · exact Or.inl ⟨.inr (t, z), rfl⟩
      · exact Or.inr ⟨n, .inr (t, z), rfl⟩
  meets := by
    rintro k n (x | ⟨t, x⟩) (y | ⟨s, y⟩) h
    · obtain ⟨z, rfl⟩ := F'.meets n x y (Sum.inl.inj h)
      exact ⟨.inl z, rfl⟩
    · contradiction
    · contradiction
    · obtain ⟨z, rfl⟩ := D.meets n x y (Prod.mk.inj (Sum.inr.inj h)).2
      exact ⟨.inr (t, z), rfl⟩
  single := by
    rintro k n m (x | ⟨t, x⟩) (y | ⟨s, y⟩) ho h
    · obtain ⟨rfl, rfl⟩ := F'.single n m x y (by
        rintro ⟨z, rfl⟩
        exact ho ⟨.inl z, rfl⟩) (Sum.inl.inj h)
      exact ⟨rfl, rfl⟩
    · contradiction
    · contradiction
    · obtain ⟨ht, hx⟩ := Prod.mk.inj (Sum.inr.inj h)
      obtain ⟨rfl, rfl⟩ := D.single n m x y (by
        rintro ⟨z, rfl⟩
        exact ho ⟨.inr (t, z), rfl⟩) hx
      exact ⟨rfl, congrArg (fun r ↦ Sum.inr (r, x)) ht⟩

end Aligned

end TopologyByExample.CellLike
