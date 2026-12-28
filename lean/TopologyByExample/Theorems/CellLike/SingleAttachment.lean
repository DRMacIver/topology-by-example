/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Attachment

/-!
# Attaching a single subcomplex

Give the attachment structure directly from a pair of inclusions
covering the codomain, together with the intersection condition.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {A A' B B' : SSet.{0}} (j : A ⟶ A') (e : B ⟶ B')
  (u : A ⟶ B) (v : A' ⟶ B')

/-- A square whose two outgoing inclusions express a union. -/
def singleAttachment [Mono v] (h : u ≫ e = j ≫ v)
    (hc : ∀ {k} (x : B'.obj k), (∃ y, e.app _ y = x) ∨ ∃ y, v.app _ y = x)
    (hm : ∀ {k} (x : A'.obj k) (y : B.obj k), v.app _ x = e.app _ y → ∃ z, j.app _ z = x) :
    Attachment j e Unit where
  face _ := u
  cell _ := v
  comm _ := h
  cover x := (hc x).imp_right fun hh ↦ ⟨(), hh⟩
  meets _ := hm
  single _ _ _ _ _ he :=
    ⟨rfl, (mono_iff_injective (v.app _)).mp inferInstance he⟩

namespace Join

open SSet.Subcomplex

variable (e : B ⟶ B') (v : A' ⟶ B')

/-- The union inside the common codomain. -/
abbrev piece : B'.Subcomplex := SSet.Subcomplex.range e ⊔ SSet.Subcomplex.range v

/-- The first inclusion in the union. -/
abbrev left : B ⟶ (piece e v : SSet.{0}) := SSet.Subcomplex.lift e le_sup_left

/-- The second inclusion in the union. -/
abbrev right : A' ⟶ (piece e v : SSet.{0}) := SSet.Subcomplex.lift v le_sup_right

theorem left_ι : left e v ≫ (piece e v).ι = e := rfl

theorem right_ι : right e v ≫ (piece e v).ι = v := rfl

instance [Mono e] : Mono (left e v) := mono_of_mono_fac (left_ι e v)

instance [Mono v] : Mono (right e v) := mono_of_mono_fac (right_ι e v)

/-- Inclusions exhibiting their intersection give an attachment. -/
def attach [Mono v] (j : A ⟶ A') (u : A ⟶ B) (h : u ≫ e = j ≫ v)
    (hm : ∀ {k} (x : A'.obj k) (y : B.obj k), v.app _ x = e.app _ y → ∃ z, j.app _ z = x) :
    Attachment j (left e v) Unit :=
  singleAttachment j _ u (right e v) (by
    apply (cancel_mono (piece e v).ι).mp
    rw [Category.assoc, Category.assoc, left_ι, right_ι, h]) (by
      rintro k ⟨x, hx⟩
      rcases hx with ⟨y, rfl⟩ | ⟨y, rfl⟩
      · exact Or.inl ⟨y, rfl⟩
      · exact Or.inr ⟨y, rfl⟩) (fun x y he ↦ hm x y (congrArg Subtype.val he))

end Join

end TopologyByExample.CellLike
