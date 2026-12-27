/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.PassRetract
public import TopologyByExample.Theorems.CellLike.AttachedPass
public import TopologyByExample.Theorems.CellLike.CylinderExhaustion

/-!
# Testing a map on subcomplex pairs

The subcomplex in the domain need only map into its partner.
If the map passes on two pairs and their intersection it
passes on the union pair.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open SSet.Subcomplex

variable {E B Z : SSet.{0}} {f : E ⟶ B}

/-- The restriction of a map to two compatible subcomplexes. -/
def restrictPair (A : E.Subcomplex) (C : B.Subcomplex) (h : A ≤ C.preimage f) :
    (A : SSet.{0}) ⟶ (C : SSet.{0}) where
  app n := ↾fun x ↦ ⟨f.app n x.val, h n x.property⟩
  naturality _ _ d := ConcreteCategory.hom_ext _ _ fun x ↦
    Subtype.ext (congr_hom (f.naturality d) x.val)

/-- Compatibility and passage of the map on a pair of subcomplexes. -/
def PassesOn (Z : SSet.{0}) (f : E ⟶ B) (A : E.Subcomplex) (C : B.Subcomplex) : Prop :=
  ∃ h : A ≤ C.preimage f, Passes Z (restrictPair A C h)

namespace PassesOn

variable {A A' : E.Subcomplex} {C C' : B.Subcomplex}

theorem of_square (g : (A : SSet.{0}) ⟶ (C : SSet.{0}))
    (he : g ≫ C.ι = A.ι ≫ f) (hg : Passes Z g) : PassesOn Z f A C := by
  have h : A ≤ C.preimage f := by
    intro n x hx
    change f.app n x ∈ C.obj n
    let y : (A : SSet.{0}).obj n := ⟨x, hx⟩
    have eq : (g.app n y).val = f.app n x := congrArg (fun z ↦ z.app n y) he
    rw [← eq]
    exact (g.app _ _).property
  refine ⟨h, ?_⟩
  have eq : restrictPair A C h = g := (cancel_mono C.ι).mp he.symm
  rwa [eq]

theorem bot : PassesOn Z f ⊥ ⊥ :=
  ⟨bot_le, Passes.of_empty (fun _ ↦ ⟨fun x ↦ x.property⟩)⟩

theorem top (h : PassesOn Z f ⊤ ⊤) : Passes Z f :=
  h.choose_spec.of_iso (topIso E).symm (topIso B).symm rfl

/-- Attach the first subcomplex along its intersection with the second. -/
def attach (A A' : E.Subcomplex) :
    Attachment (homOfLE (show A ⊓ A' ≤ A from inf_le_left))
      (homOfLE (show A' ≤ A ⊔ A' from le_sup_right)) Unit :=
  singleAttachment _ _ (homOfLE inf_le_right) (homOfLE le_sup_left) rfl (by
    rintro n ⟨x, h | h⟩
    · exact Or.inr ⟨⟨x, h⟩, rfl⟩
    · exact Or.inl ⟨⟨x, h⟩, rfl⟩) (by
      rintro n ⟨x, hx⟩ ⟨y, hy⟩ h
      have e : x = y := congrArg Subtype.val h
      subst y
      exact ⟨⟨x, hx, hy⟩, rfl⟩)

theorem union (hz : Moves Z) (h : PassesOn Z f A C) (h' : PassesOn Z f A' C')
    (hi : PassesOn Z f (A ⊓ A') (C ⊓ C')) : PassesOn Z f (A ⊔ A') (C ⊔ C') := by
  obtain ⟨ha, h⟩ := h
  obtain ⟨ha', h'⟩ := h'
  obtain ⟨hai, hi⟩ := hi
  have he : A ⊔ A' ≤ (C ⊔ C').preimage f :=
    fun n _ hx ↦ Or.imp (fun x ↦ ha n x) (fun x ↦ ha' n x) hx
  have H : Aligned (attach A A') (attach C C')
      (restrictPair _ _ hai) (restrictPair _ _ ha) (restrictPair _ _ ha')
        (restrictPair _ _ he) := ⟨rfl, rfl, fun _ ↦ rfl, fun _ ↦ rfl⟩
  exact ⟨he, H.passes hz hi h h'⟩

end PassesOn

end TopologyByExample.CellLike
