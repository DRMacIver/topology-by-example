/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.IntegralTriangles
import Mathlib.Tactic.Abel

/-!
# A triangle with a primitive modulo a subgroup

On each simplex choose a normalized edge primitive of the
projected triangle data. The different choices are freely
and transitively permuted by the edge cocycles.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {G H' L V W : Type} [AddCommGroup G] [AddCommGroup H'] [AddCommGroup L]

/-- A triangle cocycle equipped with a primitive after applying q. -/
structure Linked (q : H' →+ L) (V : Type) where
  /-- The original cocycle. -/
  x : TriangleCycle H' V
  /-- Its primitive over the new coefficients. -/
  z : V → V → L
  diag : ∀ i, z i i = 0
  diff : ∀ i j k, z j k - z i k + z i j = q (x.val i j k)

namespace Linked

variable {q : H' →+ L}

theorem ext {a b : Linked q V} (hx : a.x = b.x) (hz : ∀ i j, a.z i j = b.z i j) :
    a = b := by
  cases a
  cases b
  congr 1
  exact funext fun i ↦ funext (hz i)

/-- Reindex the cocycle and its primitive. -/
def read (a : Linked q V) (f : W → V) : Linked q W where
  x := a.x.read f
  z i j := a.z (f i) (f j)
  diag _ := a.diag _
  diff _ _ _ := a.diff _ _ _

/-- Cone from the chosen vertex to find a primitive. -/
def cone (q : H' →+ L) (o : V) (x : TriangleCycle H' V) : Linked q V where
  x := x
  z i j := q (x.val o i j)
  diag i := by rw [x.right, map_zero]
  diff i j k := by
    rw [← map_sub, ← map_add, ← x.boundary o i j k]
    congr 1
    abel

/-- Translation by a cocycle. -/
def translate (a : Linked q V) (b : EdgeCycle L V) : Linked q V where
  x := a.x
  z i j := a.z i j + b.val i j
  diag i := by rw [a.diag, b.diag, add_zero]
  diff i j k := by
    rw [← a.diff, ← b.add i j k]
    abel

theorem unique (a y : Linked q V) (h : y.x = a.x) :
    ∃! b, a.translate b = y := by
  let f (i j : V) := y.z i j - a.z i j
  have hf (i j k : V) : f i j + f j k = f i k := by
    have he := y.diff i j k
    rw [h, ← a.diff] at he
    apply sub_eq_zero.mp
    calc
      _ = (y.z j k - y.z i k + y.z i j) - (a.z j k - a.z i k + a.z i j) := by
        unfold f
        abel
      _ = 0 := sub_eq_zero.mpr he
  refine ⟨⟨f, hf⟩, ext h.symm ?_, ?_⟩
  · intro i j
    exact add_sub_cancel _ _
  · intro b hb
    apply EdgeCycle.ext
    intro i j
    have h' : a.z i j + b.val i j = y.z i j := congrArg (fun t ↦ Linked.z t i j) hb
    change _ = y.z i j - a.z i j
    rw [← h', add_sub_cancel_left]

end Linked

/-- The total space of the auxiliary bundle. -/
def WithPrimitive (q : H' →+ L) : SSet.{0} where
  obj k := Linked q (Vtx k)
  map θ := ↾fun a ↦ a.read θ.unop.toOrderHom
  map_id _ := rfl
  map_comp _ _ := rfl

/-- Forget the chosen primitive over the new coefficients. -/
def forgetPrimitive (q : H' →+ L) : WithPrimitive q ⟶ KTwo H' where
  app _ := ↾fun a ↦ a.x
  naturality _ _ _ := rfl

end TopologyByExample.CellLike
