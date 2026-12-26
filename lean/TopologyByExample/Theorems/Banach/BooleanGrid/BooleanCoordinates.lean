/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.BooleanGrid.GridIncidence
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Algebra.BigOperators.Finsupp.Basic
import Mathlib.Data.Finsupp.Encodable

/-!
# A Boolean group on a sequence of grids

The group has one distinguished generator and one generator at each
grid point. A marked pattern represents the distinguished generator
plus the sum of its grid generators. An unmarked pattern represents
just the latter sum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Banach.BooleanGrid

/-- A countable Boolean group with a distinguished generator. -/
def Carrier := ZMod 2 × ((ℕ × ℕ × ℕ) →₀ ZMod 2)

instance : AddCommGroup Carrier :=
  inferInstanceAs (AddCommGroup (ZMod 2 × ((ℕ × ℕ × ℕ) →₀ ZMod 2)))

instance : Countable Carrier :=
  inferInstanceAs (Countable (ZMod 2 × ((ℕ × ℕ × ℕ) →₀ ZMod 2)))

/-- Every element has order dividing two. -/
theorem neg_eq (x : Carrier) : -x = x := by
  refine Prod.ext (ZMod.neg_eq_self_mod_two _) (Finsupp.ext fun p ↦ ?_)
  exact ZMod.neg_eq_self_mod_two _

/-- The distinguished generator. -/
def marker : Carrier := (1, 0)

/-- The coordinate of the distinguished generator. -/
def flag : Carrier →+ ZMod 2 := AddMonoidHom.fst _ _

@[simp] theorem flag_marker : flag marker = 1 := rfl

theorem marker_ne_zero : marker ≠ 0 := fun h ↦ one_ne_zero
  ((congrArg flag h).trans (map_zero flag))

/-- The generator at a specified grid point. -/
def atom (m : ℕ) (p : ℕ × ℕ) : Carrier := (0, Finsupp.single (m, p) 1)

@[simp] theorem flag_atom (m : ℕ) (p : ℕ × ℕ) : flag (atom m p) = 0 := rfl

/-- The group element represented by a pattern. -/
def value (w : Pattern) : Carrier :=
  (if w.marked then marker else 0) + ∑ p ∈ w.points, atom w.level p

@[simp] theorem flag_value (w : Pattern) : flag (value w) = if w.marked then 1 else 0 := by
  simp [value, apply_ite flag]

/-- Evaluation of a grid coordinate, ignoring the flag. -/
def coordinate (p : ℕ × ℕ × ℕ) : Carrier →+ ZMod 2 :=
  (Finsupp.applyAddHom p).comp (AddMonoidHom.snd _ _)

@[simp] theorem coordinate_marker (p : ℕ × ℕ × ℕ) : coordinate p marker = 0 := rfl

theorem coordinate_value_other {w : Pattern} {p : ℕ × ℕ × ℕ} (hp : w.level ≠ p.1) :
    coordinate p (value w) = 0 := by
  have h (q : ℕ × ℕ) : coordinate p (atom w.level q) = 0 :=
    Finsupp.single_eq_of_ne (fun he ↦ hp (congrArg Prod.fst he).symm)
  simp [value, apply_ite (coordinate p), h]

/-- A grid test sums a selected set of coordinates. It is well defined
even for an infinite set, since group elements have finite support. -/
def test (S : Set (ℕ × ℕ × ℕ)) : Carrier →+ ZMod 2 := by
  classical
  exact (Finsupp.liftAddHom (fun p ↦ if p ∈ S then AddMonoidHom.id (ZMod 2) else 0)).comp
    (AddMonoidHom.snd _ _)

open Classical in
theorem test_apply (S : Set (ℕ × ℕ × ℕ)) (x : Carrier) :
    test S x = Finsupp.liftAddHom
      (fun p ↦ if p ∈ S then AddMonoidHom.id (ZMod 2) else 0) x.2 := rfl

theorem test_eq_zero (S : Set (ℕ × ℕ × ℕ)) {x : Carrier} (hx : x.2 = 0) :
    test S x = 0 := by rw [test_apply, hx, map_zero]

@[simp] theorem test_marker (S : Set (ℕ × ℕ × ℕ)) : test S marker = 0 :=
  test_eq_zero S rfl

open Classical in
theorem test_atom (S : Set (ℕ × ℕ × ℕ)) (m : ℕ) (p : ℕ × ℕ) :
    test S (atom m p) = if (m, p) ∈ S then 1 else 0 := by
  rw [test_apply, show (atom m p).2 = Finsupp.single (m, p) 1 from rfl,
    Finsupp.liftAddHom_apply_single]
  by_cases h : (m, p) ∈ S <;> simp [h]

open Classical in
theorem test_value (S : Set (ℕ × ℕ × ℕ)) (w : Pattern) :
    test S (value w) = ∑ p ∈ w.points, if (w.level, p) ∈ S then 1 else 0 := by
  simp [value, apply_ite (test S), test_atom]

end TopologyByExample.Banach.BooleanGrid
