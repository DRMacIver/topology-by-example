/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.DeckLast

/-!
# Lifting a flag from its top member

Given a lift of the simplex in the top member, pull it back
along the unique colour embeddings to lift all earlier members.
This is the only possible lift.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Deck

variable {X Y : SSet.{0}} {k : SimplexCategoryᵒᵖ}

/-- Replace the simplex at the top, propagating to the entire flag. -/
def replace (x : Vtx k →o Shade X) (a : Y _⦋(tip x).dim⦌) : Vtx k →o Shade Y where
  toFun i := (x i).replace (Y.map (Shade.index (le_tip x i)).op a)
  monotone' := by
    intro i j hij
    have e := Shade.index_comp (x.monotone hij) (le_tip x j)
    dsimp only
    rw [← e, op_comp, Y.map_comp]
    exact Shade.replace_le (x.monotone hij) (Y.map (Shade.index (le_tip x j)).op a)

theorem tip_replace (x : Vtx k →o Shade X) (a : Y _⦋(tip x).dim⦌) :
    tip (replace x a) = (tip x).replace a := by
  change (tip x).replace (Y.map (Shade.index (le_refl (tip x))).op a) = _
  rw [Shade.index_self, op_id, Y.map_id]
  rfl

theorem replace_map (g : Y ⟶ X) (x : Vtx k →o Shade X) (a : Y _⦋(tip x).dim⦌)
    (ha : g.app _ a = (tip x).value) : (map g).app k (replace x a) = x := by
  apply OrderHom.ext
  funext i
  change (x i).replace (g.app _ (Y.map (Shade.index (le_tip x i)).op a)) = x i
  rw [NatTrans.naturality_apply, ha, Shade.index_value, Shade.replace_self]

theorem tip_map (g : X ⟶ Y) (x : Vtx k →o Shade X) :
    tip ((map g).app k x) = Shade.map g (tip x) := rfl

theorem in_image (g : Y ⟶ X) (x : Vtx k →o Shade X) :
    (∃ y, (map g).app k y = x) ↔ ∃ a, g.app _ a = (tip x).value := by
  constructor
  · rintro ⟨y, rfl⟩
    exact ⟨(tip y).value, rfl⟩
  · rintro ⟨a, ha⟩
    exact ⟨replace x a, replace_map g x a ha⟩

theorem unique (g : X ⟶ Y) (x y : Vtx k →o Shade X) (ht : tip x = tip y)
    (he : (map g).app k x = (map g).app k y) : x = y := by
  apply OrderHom.ext
  funext i
  exact Shade.face_injective g (le_tip x i) ((le_tip y i).trans ht.symm.le)
    (congrArg (fun z : Vtx k →o Shade Y ↦ z i) he)

end Deck

end TopologyByExample.CellLike
