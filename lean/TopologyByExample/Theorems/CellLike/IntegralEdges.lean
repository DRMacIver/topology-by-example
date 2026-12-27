/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Point
import Mathlib.Tactic.Abel

/-!
# Edge cocycles with arbitrary abelian coefficients

On the vertices of a simplex keep an additive transition
function on all ordered pairs. This is equivalent to assigning
potentials at the vertices up to a common translation.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

/-- The vertex set of an ordinal. -/
abbrev Vtx (k : SimplexCategoryᵒᵖ) := Fin (k.unop.len + 1)

/-- The transition function of a potential. -/
structure EdgeCycle (G V : Type) [AddCommGroup G] where
  /-- Value on an ordered pair. -/
  val : V → V → G
  add : ∀ i j k, val i j + val j k = val i k

variable {G H' L V W : Type} [AddCommGroup G] [AddCommGroup H'] [AddCommGroup L]

namespace EdgeCycle

theorem ext {a b : EdgeCycle G V} (h : ∀ i j, a.val i j = b.val i j) : a = b := by
  cases a
  cases b
  congr 1
  exact funext fun i ↦ funext (h i)

theorem diag (a : EdgeCycle G V) (i : V) : a.val i i = 0 := by
  exact add_left_cancel ((a.add i i i).trans (add_zero _).symm)

theorem diff (a : EdgeCycle G V) (o i j : V) :
    a.val o j - a.val o i = a.val i j := by
  rw [← a.add o i j, add_sub_cancel_left]

/-- The differences of the specified potential. -/
def of (x : V → G) : EdgeCycle G V where
  val i j := x j - x i
  add _ _ _ := by abel

/-- Reindex by any vertex function. -/
def read (a : EdgeCycle G V) (f : W → V) : EdgeCycle G W where
  val i j := a.val (f i) (f j)
  add _ _ _ := a.add _ _ _

/-- Apply a homomorphism to the values. -/
def change (a : EdgeCycle G V) (f : G →+ H') : EdgeCycle H' V where
  val i j := f (a.val i j)
  add _ _ _ := by rw [← map_add, a.add]

end EdgeCycle

/-- The simplicial object of edge cocycles. -/
def KOne (G : Type) [AddCommGroup G] : SSet.{0} where
  obj k := EdgeCycle G (Vtx k)
  map θ := ↾fun x ↦ x.read θ.unop.toOrderHom
  map_id _ := rfl
  map_comp _ _ := rfl

namespace KOne

/-- Morphism induced by the coefficient map. -/
def map (f : G →+ H') : KOne G ⟶ KOne H' where
  app _ := ↾fun x ↦ x.change f
  naturality _ _ _ := rfl

theorem map_comp (f : G →+ H') (g : H' →+ L) :
    map f ≫ map g = map (g.comp f) := rfl

theorem mono {f : G →+ H'} (h : Injective f) : Mono (map f) := by
  rw [NatTrans.mono_iff_mono_app]
  intro n
  rw [mono_iff_injective]
  intro x y he
  exact EdgeCycle.ext fun i j ↦ h (congrArg (fun a : EdgeCycle H' (Vtx n) ↦ a.val i j) he)

/-- Zero edges define the canonical point. -/
def pt (G : Type) [AddCommGroup G] : Simplex 0 ⟶ KOne G where
  app _ := ↾fun _ ↦ ⟨fun _ _ ↦ 0, fun _ _ _ ↦ zero_add _⟩
  naturality _ _ _ := rfl

theorem unique (p : Simplex 0 ⟶ KOne G) : p = pt G := by
  apply SSet.yonedaEquiv.injective
  apply EdgeCycle.ext
  intro i j
  rw [show j = i from @Subsingleton.elim (Fin 1) inferInstance _ _]
  exact (EdgeCycle.diag _ _).trans (EdgeCycle.diag _ _).symm

end KOne

end TopologyByExample.CellLike
