/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.ShadeMap

/-!
# Last vertices of decorated flags

Read the final colour of each member in the largest member of
a flag. The resulting list is monotone. Restricting that largest
simplex along the list gives a natural simplicial map from the
decorated subdivision.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Deck

variable {X Y : SSet.{0}} {k l : SimplexCategoryᵒᵖ} (x : Vtx k →o Shade X)

/-- The last member of a flag. -/
abbrev tip : Shade X := x (Fin.last _)

theorem le_tip (i : Vtx k) : x i ≤ tip x := x.monotone (Fin.le_last _)

/-- Final vertices, viewed in the indexing ordinal of the last member. -/
def read : k.unop ⟶ ⦋(tip x).dim⦌ :=
  SimplexCategory.mkHom
    ⟨fun i ↦ (Shade.index (le_tip x i)).toOrderHom (Fin.last _), by
      intro i j hij
      apply (tip x).strict.le_iff_le.mp
      dsimp only
      rw [Shade.index_color, Shade.index_color]
      exact Shade.last_mono (x.monotone hij)⟩

theorem read_color (i : Vtx k) :
    (tip x).color ((read x).toOrderHom i) = (x i).last :=
  Shade.index_color _ _

theorem read_map (f : X ⟶ Y) : read ((Shade.map f).comp x) = read x := by
  ext i : 3
  apply (tip x).strict.injective
  exact (read_color ((Shade.map f).comp x) i).trans (read_color x i).symm

theorem tip_le (d : k ⟶ l) : tip (x.comp d.unop.toOrderHom) ≤ tip x :=
  le_tip x _

theorem read_comp (d : k ⟶ l) :
    read (x.comp d.unop.toOrderHom) ≫ Shade.index (tip_le x d) = d.unop ≫ read x := by
  ext i : 3
  apply (tip x).strict.injective
  exact ((Shade.index_color (tip_le x d) _).trans
    (read_color (x.comp d.unop.toOrderHom) i)).trans (read_color x _).symm

/-- Send a decorated flag to the simplex selected by its final vertices. -/
def last (X : SSet.{0}) : Deck X ⟶ X where
  app _ := ↾fun x ↦ X.map (read x).op (tip x).value
  naturality k l d := by
    apply ConcreteCategory.hom_ext
    intro x
    change Vtx k →o Shade X at x
    change X.map (read (x.comp d.unop.toOrderHom)).op (tip (x.comp d.unop.toOrderHom)).value =
      X.map d (X.map (read x).op (tip x).value)
    rw [← Shade.index_value (tip_le x d)]
    have he := congrArg (fun u ↦ X.map u.op (tip x).value) (read_comp x d)
    dsimp only at he
    rw [op_comp, op_comp, X.map_comp, X.map_comp] at he
    exact he

theorem natural (f : X ⟶ Y) : map f ≫ last Y = last X ≫ f := by
  apply NatTrans.ext
  funext k
  apply ConcreteCategory.hom_ext
  intro x
  change Vtx k →o Shade X at x
  change Y.map (read ((Shade.map f).comp x)).op (f.app _ (tip x).value) =
    f.app _ (X.map (read x).op (tip x).value)
  rw [NatTrans.naturality_apply]
  exact congrArg (fun d : k.unop ⟶ ⦋(tip x).dim⦌ ↦
    Y.map d.op (f.app _ (tip x).value)) (read_map x f)

theorem last_mem (A : X.Subcomplex) (h : (tip x).value ∈ A.obj _) :
    (last X).app _ x ∈ A.obj _ := A.map (read x).op h

end Deck

end TopologyByExample.CellLike
