/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.IntegralEdges
import Mathlib.Tactic.Abel

/-!
# Triangle cocycles with arbitrary abelian coefficients

An array on all ordered triples vanishes when adjacent entries
coincide and satisfies the cocycle equation on every quadruple.
Using all triples permits normalized edge primitives to be
lifted along any pointed set section of a coefficient quotient.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

/-- Normalized triangle data. -/
structure TriangleCycle (G V : Type) [AddCommGroup G] where
  /-- Value on an ordered triple. -/
  val : V → V → V → G
  left : ∀ i j, val i i j = 0
  right : ∀ i j, val i j j = 0
  boundary : ∀ i j k l, val j k l - val i k l + val i j l = val i j k

variable {G H' L V W : Type} [AddCommGroup G] [AddCommGroup H'] [AddCommGroup L]

namespace TriangleCycle

theorem ext {a b : TriangleCycle G V} (h : ∀ i j k, a.val i j k = b.val i j k) :
    a = b := by
  cases a
  cases b
  congr 1
  exact funext fun i ↦ funext fun j ↦ funext (h i j)

/-- Read along a vertex function. -/
def read (a : TriangleCycle G V) (f : W → V) : TriangleCycle G W where
  val i j k := a.val (f i) (f j) (f k)
  left _ _ := a.left _ _
  right _ _ := a.right _ _
  boundary _ _ _ _ := a.boundary _ _ _ _

/-- Apply a coefficient homomorphism. -/
def change (a : TriangleCycle G V) (f : G →+ H') : TriangleCycle H' V where
  val i j k := f (a.val i j k)
  left _ _ := by rw [a.left, map_zero]
  right _ _ := by rw [a.right, map_zero]
  boundary _ _ _ _ := by rw [← map_sub, ← map_add, a.boundary]

instance : Zero (TriangleCycle G V) where
  zero := ⟨fun _ _ _ ↦ 0, fun _ _ ↦ rfl, fun _ _ ↦ rfl, fun _ _ _ _ ↦ by simp⟩

instance : Add (TriangleCycle G V) where
  add a b := {
    val := fun i j k ↦ a.val i j k + b.val i j k
    left := fun i j ↦ by rw [a.left, b.left, add_zero]
    right := fun i j ↦ by rw [a.right, b.right, add_zero]
    boundary := fun i j k l ↦ by rw [← a.boundary i j k l, ← b.boundary i j k l]; abel }

instance : Sub (TriangleCycle G V) where
  sub a b := {
    val := fun i j k ↦ a.val i j k - b.val i j k
    left := fun i j ↦ by rw [a.left, b.left, sub_self]
    right := fun i j ↦ by rw [a.right, b.right, sub_self]
    boundary := fun i j k l ↦ by rw [← a.boundary i j k l, ← b.boundary i j k l]; abel }

/-- The differential of a normalized edge array. -/
def diff (b : V → V → G) (h : ∀ i, b i i = 0) : TriangleCycle G V where
  val i j k := b j k - b i k + b i j
  left i j := by rw [sub_self, h, add_zero]
  right i j := by rw [h, zero_sub, neg_add_cancel]
  boundary _ _ _ _ := by abel

theorem primitive (a : TriangleCycle G V) (o : V) :
    diff (a.val o) (a.right o) = a := by
  apply ext
  intro i j k
  change a.val o j k - a.val o i k + a.val o i j = _
  rw [← a.boundary o i j k]
  abel

end TriangleCycle

/-- The simplicial object of triangle cocycles. -/
def KTwo (G : Type) [AddCommGroup G] : SSet.{0} where
  obj k := TriangleCycle G (Vtx k)
  map θ := ↾fun x ↦ x.read θ.unop.toOrderHom
  map_id _ := rfl
  map_comp _ _ := rfl

namespace KTwo

/-- A coefficient map on triangle cocycles. -/
def map (f : G →+ H') : KTwo G ⟶ KTwo H' where
  app _ := ↾fun x ↦ x.change f
  naturality _ _ _ := rfl

/-- The canonical point of the triangle classifier. -/
def pt (G : Type) [AddCommGroup G] : Simplex 0 ⟶ KTwo G where
  app _ := ↾fun _ ↦ (0 : TriangleCycle G _)
  naturality _ _ _ := rfl

theorem unique (p : Simplex 0 ⟶ KTwo G) : p = pt G := by
  apply SSet.yonedaEquiv.injective
  apply TriangleCycle.ext
  intro i j k
  rw [show j = i from @Subsingleton.elim (Fin 1) inferInstance _ _]
  exact (TriangleCycle.left _ _ _).trans (TriangleCycle.left _ _ _).symm

end KTwo

end TopologyByExample.CellLike
