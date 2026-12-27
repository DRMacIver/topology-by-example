/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.PosetFaces
public import TopologyByExample.Theorems.CellLike.FlagAcyclic

/-!
# The tower test on individual faces

The order complex of a finite nonempty face is acyclic.
Identify it with the corresponding full subcomplex.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Flags

variable {P : Type} [PartialOrder P] {s : Finset P}

/-- Read a simplex as an increasing list. -/
abbrev list {k : SimplexCategoryᵒᵖ} (x : (Flags P).obj k) : Vtx k →o P := x

/-- Regard a flag in a finite subset as a flag of the entire poset. -/
def smallIso (s : Finset P) : Flags s ≅ (small s : SSet.{0}) where
  hom :=
    { app _ := ↾fun x ↦ ⟨(includeOrder s).comp x, fun i ↦ (list x i).property⟩
      naturality _ _ _ := rfl }
  inv :=
    { app _ := ↾fun x ↦ ⟨fun i ↦ ⟨list x.val i, x.property i⟩, fun _ _ h ↦ (list x.val).monotone h⟩
      naturality _ _ _ := rfl }
  hom_inv_id := rfl
  inv_hom_id := rfl

theorem Face.acyclic (h : Face s) (hs : s.Nonempty) : Acyclic (Flags s) := by
  obtain ⟨a, ha, htop⟩ := h.largest hs
  let _ : Top s := ⟨⟨a, ha⟩⟩
  let _ : OrderTop s := ⟨fun x ↦ htop _ x.property⟩
  exact acyclic_of_top s

theorem Face.good {m : ℕ} (h : Face s) (hs : s.Nonempty)
    (T : Adams.Tower m) (hm : 2 ≤ m) (p : Simplex 0 ⟶ (small s : SSet.{0})) :
    Good T.target p :=
  (T.point_acyclic hm (h.acyclic hs) (p ≫ (smallIso s).inv)).retract _
    (smallIso s).inv_hom_id

theorem small_empty (k : SimplexCategoryᵒᵖ) :
    IsEmpty (((small (∅ : Finset P)) : SSet.{0}).obj k) :=
  ⟨fun x ↦ Finset.notMem_empty _ (x.property 0)⟩

end Flags

end TopologyByExample.CellLike
