/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Lift
public import TopologyByExample.Theorems.TriangleGroups.Pairs
public import TopologyByExample.Theorems.TriangleGroups.FibrePerfect
import Mathlib.Tactic.FinCases

/-!
# The two quotients of triangle groups and their fibre product

The two label maps are faithful on every vertex stabilizer. The
common quotient and the involutory lift make the fibre product perfect.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv Subgroup

namespace TopologyByExample.TriangleGroups

namespace Letters

open Signature

variable {t : Signature}

/-- The two generator images and their product have the exact
rotation orders. -/
structure Realizes (t : Signature) (x y : Perm (Fin 17)) : Prop where
  /-- First rotation order. -/
  x_order : orderOf x = t.n 0
  /-- Second rotation order. -/
  y_order : orderOf y = t.n 1
  /-- Third rotation order. -/
  xy_order : orderOf (x * y) = t.n 2

variable {x y : Perm (Fin 17)}

theorem first_realizes : Realizes first a b := ⟨order_a, order_b, order_ab⟩

theorem second_realizes : Realizes second c d := ⟨order_c, order_d, order_cd⟩

private theorem exists_labels (h : Realizes t x y) :
    ∃ f : t.D →* Perm (Fin 17), f (t.rot 0) = x ∧ f (t.rot 1) = y :=
  t.exists_hom x y (by rw [← h.x_order, pow_orderOf_eq_one])
    (by rw [← h.y_order, pow_orderOf_eq_one]) (by rw [← h.xy_order, pow_orderOf_eq_one])

/-- The label map for a prescribed pair. -/
def Realizes.hom (h : Realizes t x y) := (exists_labels h).choose

@[simp] theorem Realizes.left (h : Realizes t x y) : h.hom (t.rot 0) = x :=
  (exists_labels h).choose_spec.1

@[simp] theorem Realizes.right (h : Realizes t x y) : h.hom (t.rot 1) = y :=
  (exists_labels h).choose_spec.2

theorem Realizes.order (h : Realizes t x y) (i : Fin 3) :
    orderOf (h.hom (t.rot i)) = t.n i := by
  fin_cases i
  · exact (congrArg orderOf h.left).trans h.x_order
  · exact (congrArg orderOf h.right).trans h.y_order
  · change orderOf (h.hom (t.rot 2)) = t.n 2
    rw [rot_two, map_inv, map_mul, h.left, h.right, orderOf_inv, h.xy_order]

theorem Realizes.exact_order (h : Realizes t x y) (i : Fin 3) :
    orderOf (t.rot i) = t.n i := by
  refine Nat.dvd_antisymm (orderOf_dvd_of_pow_eq_one (t.rot_pow _)) ?_
  rw [← h.order]
  exact orderOf_map_dvd h.hom _

private theorem Realizes.into (h : Realizes t x y) (hx : x ∈ G) (hy : y ∈ G) :
    h.hom.range ≤ G := by
  have he : G.comap h.hom = ⊤ := t.generated (by rw [mem_comap, h.left]; exact hx)
    (by rw [mem_comap, h.right]; exact hy)
  rintro _ ⟨z, rfl⟩
  exact (show z ∈ G.comap h.hom by rw [he]; exact mem_top _)

theorem range_first : first_realizes.hom.range = G :=
  le_antisymm (first_realizes.into a_mem b_mem)
    (first_generates ⟨_, first_realizes.left⟩ ⟨_, first_realizes.right⟩)

theorem range_second : second_realizes.hom.range = G :=
  le_antisymm (second_realizes.into c_mem d_mem)
    (second_generates ⟨_, second_realizes.left⟩ ⟨_, second_realizes.right⟩)

/-- The two triangle groups with equal permutation labels. -/
abbrev Gamma := fibre first_realizes.hom second_realizes.hom

instance gamma_perfect : Group.IsPerfect Gamma :=
  perfect range_first range_second (first.rot 0) first_realizes.left (first.rot_pow 0)

end Letters

end TopologyByExample.TriangleGroups
