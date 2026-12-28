/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.AttachmentProduct

/-!
# A layer between two subcomplexes

Cells given in the ambient space can be regarded as an
attachment to the preceding subcomplex. Boundary membership
is tested on simplices of the parameter space of a cell.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open SSet.Subcomplex

variable {A D X : SSet.{0}} {I : Type} {U V : X.Subcomplex} {j : D ⟶ A}

/-- Cells between U and V given by characteristic maps into X. -/
structure CellLayer (U V : X.Subcomplex) (j : D ⟶ A) (I : Type) where
  le : U ≤ V
  /-- Characteristic maps in the ambient space. -/
  map : I → (A ⟶ X)
  inside : ∀ {n : ℕ} (i : I) (x : A _⦋n⦌), (map i).app _ x ∈ V.obj _
  cover : ∀ {n : ℕ} (x : X _⦋n⦌), x ∈ V.obj _ →
    x ∈ U.obj _ ∨ ∃ i y, (map i).app _ y = x
  boundary : ∀ {n : ℕ} (i : I) (x : A _⦋n⦌),
    (map i).app _ x ∈ U.obj _ ↔ ∃ y, j.app _ y = x
  unique : ∀ {n : ℕ} (i k : I) (x y : A _⦋n⦌),
    (map i).app _ x ∉ U.obj _ → (map i).app _ x = (map k).app _ y →
    i = k ∧ x = y

namespace CellLayer

variable (L : CellLayer U V j I)

/-- Attach the cells inside the larger subcomplex. -/
def attach : Attachment j (homOfLE L.le) I where
  face i := SSet.Subcomplex.lift (j ≫ L.map i) (by
    rintro ⟨⟨n⟩⟩ _ ⟨x, rfl⟩
    exact (L.boundary i _).mpr ⟨x, rfl⟩)
  cell i := SSet.Subcomplex.lift (L.map i) (by
    rintro ⟨⟨n⟩⟩ _ ⟨x, rfl⟩
    exact L.inside i x)
  comm _ := rfl
  cover := by
    rintro ⟨⟨n⟩⟩ ⟨x, hx⟩
    rcases L.cover x hx with h | ⟨i, y, rfl⟩
    · exact Or.inl ⟨⟨x, h⟩, rfl⟩
    · exact Or.inr ⟨i, y, rfl⟩
  meets := by
    rintro ⟨⟨n⟩⟩ i x ⟨y, hy⟩ e
    have he : (L.map i).app _ x = y := congrArg Subtype.val e
    exact (L.boundary i x).mp (he.symm ▸ hy)
  single := by
    rintro ⟨⟨n⟩⟩ i k x y hx e
    exact L.unique i k x y (fun h ↦ hx ((L.boundary i x).mp h)) (congrArg Subtype.val e)

theorem face_ι (i : I) : L.attach.face i ≫ U.ι = j ≫ L.map i := rfl

theorem cell_ι (i : I) : L.attach.cell i ≫ V.ι = L.map i := rfl

end CellLayer

end TopologyByExample.CellLike
