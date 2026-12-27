/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Shade

/-!
# Maps of decorated simplices

A map of simplicial sets leaves every list of colours fixed.
In particular it is injective on the faces of any one
decorated simplex.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Shade

variable {X Y Z : SSet.{0}} (f : X ⟶ Y)

/-- Change the simplex, retaining its colours. -/
abbrev replace (x : Shade X) (a : Y _⦋x.dim⦌) : Shade Y := ⟨x.dim, x.color, x.strict, a⟩

theorem replace_self (x : Shade X) : replace x x.value = x := rfl

/-- Change the simplicial set, retaining the colours. -/
def map : Shade X →o Shade Y where
  toFun x := x.replace (f.app _ x.value)
  monotone' := by
    intro x y h
    refine ⟨index (x := x) (y := y) h, index_color (x := x) (y := y) h, ?_⟩
    change Y.map (index h).op (f.app _ y.value) = f.app _ x.value
    rw [← NatTrans.naturality_apply, index_value]

theorem map_comp (g : Y ⟶ Z) : (map g).comp (map f) = map (f ≫ g) := rfl

theorem index_map {x y : Shade X} (h : x ≤ y) :
    index ((map f).monotone h) = index h :=
  index_unique _ _ (index_color h)

theorem last_map (x : Shade X) : (map f x).last = x.last := rfl

theorem value_eq {x : Shade X} {y : Shade Y} (he : map f x = y) :
    ∃ a : X _⦋y.dim⦌, f.app _ a = y.value ∧ y.replace a = x := by
  subst y
  exact ⟨x.value, rfl, rfl⟩

theorem matching {W : SSet.{0}} (g : W ⟶ Y) (x : Shade X) (y : Shade W)
    (he : map f x = map g y) :
    ∃ b : W _⦋x.dim⦌, g.app _ b = f.app _ x.value ∧ x.replace b = y :=
  value_eq g he.symm

theorem injective [Mono f] : Injective (map f) := by
  intro x y he
  obtain ⟨a, ha, rfl⟩ := matching f f x y he
  rw [(mono_iff_injective (f.app _)).mp inferInstance ha, replace_self]

theorem face_injective {x y z : Shade X} (hx : x ≤ z) (hy : y ≤ z)
    (he : map f x = map f y) : x = y := by
  obtain ⟨a, _, rfl⟩ := matching f f x y he
  have eq : index hy = index hx := index_unique _ _ (index_color hx)
  have h := index_value hy
  rw [eq, index_value] at h
  change x.value = a at h
  subst a
  rfl

theorem replace_le {x y : Shade X} (h : x ≤ y) (a : Y _⦋y.dim⦌) :
    replace x (Y.map (index h).op a) ≤ replace y a :=
  ⟨index (x := x) (y := y) h, index_color (x := x) (y := y) h, rfl⟩

end Shade

/-- Decorated subdivision by all flags of decorated simplices. -/
abbrev Deck (X : SSet.{0}) := Flags (Shade X)

namespace Deck

variable {X Y Z : SSet.{0}} (f : X ⟶ Y)

/-- Functoriality of decorated subdivision. -/
def map : Deck X ⟶ Deck Y := Flags.map (Shade.map f)

theorem map_comp (g : Y ⟶ Z) : map f ≫ map g = map (f ≫ g) := rfl

instance [Mono f] : Mono (map f) := Flags.mono (Shade.injective f)

end Deck

end TopologyByExample.CellLike
