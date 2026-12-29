/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Extension.Count
public import TopologyByExample.Theorems.TriangleGroups.Dual.Rows
public import TopologyByExample.Spaces.Trifold.Orbits
public import TopologyByExample.Theorems.TriangleGroups.Infinite

/-!
# Resolution of the triple triangle group

The horizontal part is the product resolution of the reflected
base. Adjoining one triangle plane yields a free resolution in
degrees zero to six with finitely many orbits in each degree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Trifold

open OrbitLefschetz Signature TriangleGroups.Dual Extension
open Reflected (Deck left right σ)

attribute [local instance] Signature.infinite

/-- The horizontal pair of projections. -/
def diagram : Diagram first second Deck where
  a := left
  b := right
  free _ := by
    rintro ⟨_, h⟩ ⟨_, k⟩
    exact Reflected.no_vertex h k

/-- The resolution along the base. -/
abbrev row := diagram.rows

theorem finite_row (n) : Finite (Orbits Deck (row.B n)) := by
  apply diagram.finite_cells Letters.first_realizes.hom.ker σ.ker
  intro x y
  exact ⟨⟨(x.val, y.val), (MonoidHom.mem_ker.mp x.property).trans
    (MonoidHom.mem_ker.mp y.property).symm⟩, rfl, rfl⟩

theorem K_corner (x : second.D) (hx : x ∈ K) (hc : AtCorner x) : x = 1 := by
  obtain ⟨_, h⟩ := hc
  exact realizes.detect h (MonoidHom.mem_ker.mp hx)

theorem fibreData : Fibre base three K where
  onto := base_onto
  mem _ h := MonoidHom.mem_ker.mpr (last_trivial h)
  lift k := ⟨⟨(k.val, 1), (MonoidHom.mem_ker.mp k.property).trans (map_one ρ).symm⟩, rfl, rfl⟩

theorem no_corner (g : Total) (h : base g = 1) (hc : AtCorner (three g)) : g = 1 := by
  exact fibre.ext ((K_corner _ (fibreData.mem g h) hc).trans (map_one three).symm)
    (h.trans (map_one base).symm)

/-- The full six-dimensional resolution. -/
abbrev model : Resolution Total := total row base three no_corner

theorem finite_model (n) : Finite (model.C n) := finite_total row fibreData finite_row no_corner n

theorem empty_model (n) (h : 6 < n) : IsEmpty (model.C n) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' (show 7 ≤ n from h)
  constructor
  intro x
  have y : Extension.B row second (k + 7) := x.out
  rcases y with y | y | y <;> exact Empty.elim y.1

end TopologyByExample.TriangleGroups.Trifold
