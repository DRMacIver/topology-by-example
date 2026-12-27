/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.Group.Finset.Pi
public import Mathlib.Data.Fintype.Prod

/-!
# Finite integral arrays

We use free abelian groups in coordinates. Homomorphisms
out of such arrays are determined by their values on the
coordinate vectors, and support conditions pass to linear
combinations.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.CellLike

namespace IntegerArray

variable {I J G : Type} [AddCommGroup G]

open Classical in
/-- The integral coordinate vector. -/
def atom (i : I) : I → ℤ := fun j ↦ if i = j then 1 else 0

/-- All nonzero entries have the indicated property. -/
def Within (r : I → Prop) (x : I → ℤ) : Prop := ∀ i, x i ≠ 0 → r i

theorem within_atom {r : I → Prop} {i : I} (hi : r i) : Within r (atom i) := by
  intro j hj
  by_cases h : i = j
  · exact h ▸ hi
  · exact (hj (ite_eq_right h)).elim

theorem Within.mono {r s : I → Prop} {x : I → ℤ} (h : Within r x)
    (he : ∀ i, r i → s i) : Within s x := fun i hi ↦ he i (h i hi)

theorem Within.sub {r : I → Prop} {x y : I → ℤ} (h : Within r x) (k : Within r y) :
    Within r (x - y) := by
  intro i hi
  by_contra hn
  exact hi (by rw [Pi.sub_apply, not_ne_iff.mp (mt (h i) hn),
    not_ne_iff.mp (mt (k i) hn), sub_zero])

theorem Within.add {r : I → Prop} {x y : I → ℤ} (h : Within r x) (k : Within r y) :
    Within r (x + y) := by
  intro i hi
  by_contra hn
  exact hi (by rw [Pi.add_apply, not_ne_iff.mp (mt (h i) hn),
    not_ne_iff.mp (mt (k i) hn), add_zero])

open Classical in
/-- Erase the coordinates outside a prescribed set. -/
def cut (r : I → Prop) : (I → ℤ) →+ (I → ℤ) where
  toFun x i := if r i then x i else 0
  map_zero' := by ext i; simp
  map_add' x y := by ext i; by_cases h : r i <;> simp [h]

theorem within_cut (r : I → Prop) (x : I → ℤ) : Within r (cut r x) :=
  fun _ h ↦ by_contra fun hn ↦ h (ite_eq_right hn)

theorem Within.cut_eq {r : I → Prop} {x : I → ℤ} (h : Within r x) : cut r x = x := by
  funext i
  by_cases hi : r i
  · exact ite_eq_left hi
  · exact (show cut r x i = 0 from ite_eq_right hi).trans (not_ne_iff.mp (mt (h i) hi)).symm

section

variable [Fintype I]

/-- Extend prescribed generator values additively. -/
def extend (a : I → G) : (I → ℤ) →+ G where
  toFun x := ∑ i, x i • a i
  map_zero' := by simp
  map_add' x y := by simp [add_smul, Finset.sum_add_distrib]

theorem extend_atom (a : I → G) (i : I) : extend a (atom i) = a i := by
  classical
  change ∑ j, atom i j • a j = a i
  simp [atom, ite_smul]

theorem expansion (x : I → ℤ) : ∑ i, x i • atom i = x := by
  classical
  funext j
  simp [Finset.sum_apply, atom]

end

variable [Finite I]

theorem ext {a b : (I → ℤ) →+ G} (h : ∀ i, a (atom i) = b (atom i)) : a = b := by
  let _ := Fintype.ofFinite I
  apply AddMonoidHom.ext
  intro x
  rw [← expansion x, map_sum, map_sum]
  exact Finset.sum_congr rfl fun i _ ↦ by rw [map_zsmul, map_zsmul, h]

theorem Within.map {r : I → Prop} {s : J → Prop} {x : I → ℤ} (hx : Within r x)
    (f : (I → ℤ) →+ (J → ℤ)) (h : ∀ i, r i → Within s (f (atom i))) : Within s (f x) := by
  let _ := Fintype.ofFinite I
  intro j hj
  by_contra hn
  apply hj
  rw [← expansion x, map_sum, Finset.sum_apply]
  refine Finset.sum_eq_zero fun i _ ↦ ?_
  by_cases hi : x i = 0
  · simp [hi]
  · rw [map_zsmul, Pi.smul_apply, not_ne_iff.mp (mt (h i (hx i hi) j) hn), smul_zero]

end IntegerArray

end TopologyByExample.CellLike
