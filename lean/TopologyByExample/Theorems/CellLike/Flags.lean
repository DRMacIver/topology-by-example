/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.IntegralEdges
public import TopologyByExample.Theorems.CellLike.Track

/-!
# Ordered simplices of a partially ordered set

A simplex is a weakly increasing list. Comparable monotone maps
induce homotopic simplicial maps by interpolation at the vertices
of the interval.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

/-- The order complex, as a simplicial set. -/
def Flags (P : Type) [PartialOrder P] : SSet.{0} where
  obj n := Vtx n →o P
  map d := ↾fun x ↦ x.comp d.unop.toOrderHom
  map_id _ := rfl
  map_comp _ _ := rfl

namespace Flags

variable {P Q R : Type} [PartialOrder P] [PartialOrder Q] [PartialOrder R]
  {k : SimplexCategoryᵒᵖ}

/-- A flag is carried forward by a monotone map. -/
def map (f : P →o Q) : Flags P ⟶ Flags Q where
  app _ := ↾fun x ↦ f.comp x
  naturality _ _ _ := rfl

theorem map_comp (f : P →o Q) (g : Q →o R) : map f ≫ map g = map (g.comp f) := rfl

theorem map_id : map (OrderHom.id : P →o P) = 𝟙 _ := rfl

theorem mono {f : P →o Q} (h : Injective f) : Mono (map f) := by
  rw [NatTrans.mono_iff_mono_app]
  intro k
  rw [mono_iff_injective]
  intro x y he
  exact OrderHom.ext _ _ <| funext fun i ↦ h (congrArg (fun z : Vtx k →o Q ↦ z i) he)

/-- The point of the order complex corresponding to a vertex. -/
def pt (x : P) : Simplex 0 ⟶ Flags P where
  app _ := ↾fun _ ↦ OrderHom.const _ x
  naturality _ _ _ := rfl

theorem pt_map (p : P) (f : P →o Q) : pt p ≫ map f = pt (f p) := rfl

theorem map_const (p : P) : map (OrderHom.const Q p) = toPoint _ ≫ pt p := rfl

/-- Choose between comparable vertices according to time. -/
def interpolate (f g : P →o Q) (h : f ≤ g) (t : Vtx k →o Fin 2) (x : Vtx k →o P) :
    Vtx k →o Q where
  toFun i := if t i = 0 then f (x i) else g (x i)
  monotone' := by
    intro i j hij
    have ht := t.monotone hij
    dsimp only
    split <;> split
    · exact f.monotone (x.monotone hij)
    · exact le_trans (h _) (g.monotone (x.monotone hij))
    · omega
    · exact g.monotone (x.monotone hij)

/-- Pointwise order induces a simplicial homotopy. -/
def compare (f g : P →o Q) (h : f ≤ g) : Track (map f) (map g) where
  hom :=
    { app _ := ↾fun z ↦ interpolate f g h (SSet.stdSimplex.objEquiv z.1).toOrderHom z.2
      naturality _ _ _ := rfl }
  start := rfl
  finish := rfl

end Flags

end TopologyByExample.CellLike
