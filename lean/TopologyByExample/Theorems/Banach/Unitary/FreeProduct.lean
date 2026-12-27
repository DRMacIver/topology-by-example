/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.Leaf
public import Mathlib.Analysis.InnerProductSpace.LinearMap

/-!
# Contractions along a free group tree

Choose one contraction for each letter and use its adjoint in the
reverse direction. Along a reduced word, compose the corresponding
contractions without inserting any inverse cancellation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter
open scoped ComplexConjugate InnerProductSpace

namespace TopologyByExample.Banach

universe u v w z

open FreeGroup
open scoped ComplexOrder

variable {ι : Type u} {E : Type v} [NormedAddCommGroup E] [InnerProductSpace ℂ E]

/-- A system of contractions with adjoint values on opposite letters. -/
structure FreeContractions (ι : Type u) (E : Type v) [NormedAddCommGroup E]
    [InnerProductSpace ℂ E] where
  /-- The operator carried by an oriented edge. -/
  edge : ι × Bool → (E →L[ℂ] E)
  norm_le : ∀ a x, ‖edge a x‖ ≤ ‖x‖
  reverse : ∀ a x y, ⟪x, edge (a.1, !a.2) y⟫_ℂ = ⟪edge a x, y⟫_ℂ

namespace FreeContractions

variable (A : FreeContractions ι E)

/-- Product along any list of letters, in their given order. -/
def along : List (ι × Bool) → E →L[ℂ] E
  | [] => ContinuousLinearMap.id ℂ E
  | a :: l => (A.edge a).comp (along l)

@[simp] theorem along_nil (x : E) : A.along [] x = x := rfl

@[simp] theorem along_cons (a : ι × Bool) (l : List (ι × Bool)) (x : E) :
    A.along (a :: l) x = A.edge a (A.along l x) := rfl

theorem along_append (l r : List (ι × Bool)) (x : E) :
    A.along (l ++ r) x = A.along l (A.along r x) := by
  induction l with
  | nil => rfl
  | cons a l ih => simp only [List.cons_append, along_cons, ih]

theorem norm_along (l : List (ι × Bool)) (x : E) : ‖A.along l x‖ ≤ ‖x‖ := by
  induction l with
  | nil => exact le_rfl
  | cons a l ih => exact (A.norm_le _ _).trans ih

theorem along_reverse (l : List (ι × Bool)) (x y : E) :
    ⟪x, A.along (invRev l) y⟫_ℂ = ⟪A.along l x, y⟫_ℂ := by
  induction l generalizing y with
  | nil => rfl
  | cons a l ih =>
    rw [invRev_cons, along_append, ih]
    exact A.reverse a _ _

variable [DecidableEq ι]

/-- Product along the reduced word representing a group element. -/
def reduced (g : FreeGroup ι) : E →L[ℂ] E := A.along g.toWord

@[simp] theorem reduced_one (x : E) : A.reduced 1 x = x := by simp [reduced]

theorem reduced_mk {l : List (ι × Bool)} (hl : IsReduced l) :
    A.reduced (FreeGroup.mk l) = A.along l := by
  rw [reduced, toWord_mk, hl.reduce_eq]

theorem reduced_inverse (g : FreeGroup ι) (x y : E) :
    ⟪x, A.reduced g⁻¹ y⟫_ℂ = ⟪A.reduced g x, y⟫_ℂ := by
  rw [reduced, toWord_inv, along_reverse]
  rfl

/-- A pairing between vectors placed at arbitrary vertices of the tree. -/
def pairing (g h : FreeGroup ι) (x y : E) : ℂ := ⟪x, A.reduced (g⁻¹ * h) y⟫_ℂ

@[simp] theorem pairing_self (g : FreeGroup ι) (x y : E) :
    A.pairing g g x y = ⟪x, y⟫_ℂ := by simp [pairing]

theorem pairing_reverse (g h : FreeGroup ι) (x y : E) :
    conj (A.pairing g h x y) = A.pairing h g y x := by
  rw [pairing, inner_conj_symm, ← reduced_inverse, mul_inv_rev, inv_inv]
  rfl

/-- Moving a leaf vector to its parent does not change off-diagonal pairings. -/
theorem pairing_leaf {g h : FreeGroup ι} {p : List (ι × Bool)} {a : ι × Bool}
    (hg : g.toWord = p ++ [a]) (hlen : h.toWord.length ≤ g.toWord.length)
    (hne : h ≠ g) (x y : E) :
    A.pairing h g x y = A.pairing h (FreeGroup.mk p) x (A.edge a y) := by
  rw [pairing, reduced, FreeTree.terminal hg hlen hne, along_append]
  rfl

end FreeContractions

end TopologyByExample.Banach
