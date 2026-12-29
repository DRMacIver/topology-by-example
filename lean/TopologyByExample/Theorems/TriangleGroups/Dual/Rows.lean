/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.ProductLabels
public import TopologyByExample.Theorems.TriangleGroups.Dual.Model
public import TopologyByExample.Theorems.OrbitLefschetz.Resolution

/-!
# Horizontal resolution and finite horizontal orbits

The product of the label kernels already acts with finitely many
orbits. Its representatives suffice for the larger group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Diagram

open OrbitLefschetz Product

variable {t u : Signature} {G : Type} [Group G] (A : Diagram t u G)

/-- The resolution of a free diagonal action on two tilings. -/
def rows [Infinite t.W] [Infinite u.W] : Resolution G where
  B := Cells t u
  act := A.act
  free := A.free_action
  base := (origin t, origin u)
  d := boundary t u
  dd := boundary_squared t u
  equiv := A.translate_boundary
  exact₀ := by
    rw [augmentation_eq]
    exact boundary_zero t u
  exactS := boundary_exact t u
  C := A.QuotientCells
  π n := letI := A.act n; Projection.canonical G _

theorem finite_cells (K : Subgroup t.D) (J : Subgroup u.D) [K.FiniteIndex] [J.FiniteIndex]
    (h : ∀ x : K, ∀ y : J, ∃ g, A.a g = x.val ∧ A.b g = y.val) (n) :
    Finite (A.QuotientCells n) := by
  let _ := A.act n
  let P := productLabels K J n
  apply finite_orbits G
  refine ⟨_, Set.finite_range P.rep, fun w ↦ ⟨P.rep (P.π w), ⟨_, rfl⟩, ?_⟩⟩
  obtain ⟨⟨x, y⟩, he⟩ := (P.eq w (P.rep (P.π w))).mp (P.section_eq _).symm
  obtain ⟨g, ha, hb⟩ := h x y
  refine ⟨g, ?_⟩
  change move (A.a g) (A.b g) n _ = _
  rw [ha, hb]
  exact he

theorem empty_cells (n) (h : 4 < n) : IsEmpty (A.QuotientCells n) := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' (show 5 ≤ n from h)
  exact ⟨fun w ↦ Empty.elim w.out⟩

end TopologyByExample.TriangleGroups.Dual.Diagram
