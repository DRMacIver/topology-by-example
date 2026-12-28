/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.FaceTest

/-!
# Recovering vertex maps

A simplicial map of order complexes is induced by a monotone
function. Edges detect monotonicity and restriction to vertices
determines the image of every longer flag.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Flags

variable {P Q : Type} [PartialOrder P] [PartialOrder Q] {k : SimplexCategoryᵒᵖ}

/-- The image of an individual vertex. -/
def atVertex (f : Flags P ⟶ Flags Q) (p : P) : Q :=
  list (f.app (Opposite.op ⦋0⦌) (OrderHom.const _ p)) 0

theorem list_at (f : Flags P ⟶ Flags Q) (x : Vtx k →o P) (i : Vtx k) :
    list (f.app k x) i = atVertex f (x i) := by
  let d := SimplexCategory.const ⦋0⦌ k.unop i
  have he := congr_hom (f.naturality d.op) x
  exact congrArg (fun v : Fin 1 →o Q ↦ v 0) he.symm

/-- A one-simplex of the order complex. -/
def pair (p q : P) (h : p ≤ q) : Fin 2 →o P where
  toFun i := if i = 0 then p else q
  monotone' := by
    intro i j hij
    dsimp only
    split <;> split
    · exact le_rfl
    · exact h
    · omega
    · exact le_rfl

/-- The monotone map corresponding to a simplicial map of order complexes. -/
def asOrder (f : Flags P ⟶ Flags Q) : P →o Q where
  toFun := atVertex f
  monotone' := by
    intro p q h
    let x := pair p q h
    have he := (list (f.app (Opposite.op ⦋1⦌) x)).monotone (show (0 : Fin 2) ≤ 1 by decide)
    rw [list_at, list_at] at he
    exact he

theorem map_asOrder (f : Flags P ⟶ Flags Q) : map (asOrder f) = f := by
  apply NatTrans.ext
  funext n
  apply ConcreteCategory.hom_ext
  intro x
  exact OrderHom.ext _ _ <| funext fun i ↦ (list_at f x i).symm

end Flags

end TopologyByExample.CellLike
