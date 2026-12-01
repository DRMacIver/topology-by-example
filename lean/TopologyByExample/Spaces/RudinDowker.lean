/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.Bases

/-!
# The coordinate system and topology of Rudin's Dowker space

Rudin's positive-integer coordinate `n` is represented here by the natural-number
coordinate `n - 1`. Thus coordinate `n : ℕ` is bounded by the initial ordinal
`ω_(n+1)`. Every coordinate has uncountable cofinality, and all cofinalities of a
single point are strictly below one finite aleph. The finite bound is allowed to
depend on the point.

The small ordinal interval representation keeps both the ambient product and the
space in `Type`. Its neighbourhoods are exactly the coordinatewise half-open
boxes in Section I of Rudin's paper, *A normal space X for which X × I is not
normal*, Fundamenta Mathematicae 73 (1971), 179–186.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- The closed ordinal interval through the `(n + 1)`st initial ordinal, in `Type`. -/
abbrev Coordinate (n : ℕ) : Type := (Order.succ (Ordinal.omega (n + 1))).ToType

/-- Coordinate functions with their ordinal bounds built into their types. -/
abbrev Ambient : Type := ∀ n : ℕ, Coordinate n

/-- The ordinal represented by a coordinate. -/
def ordinal {n : ℕ} (a : Coordinate n) : Ordinal.{0} := a.toOrd

/-- A coordinate is at most its prescribed initial ordinal. -/
theorem ordinal_le {n : ℕ} (a : Coordinate n) : ordinal a ≤ Ordinal.omega (n + 1) :=
  Order.lt_succ_iff.mp a.toOrd.property

/-- Make a coordinate from an ordinal satisfying its prescribed bound. -/
def coordinate (n : ℕ) (a : Ordinal.{0}) (ha : a ≤ Ordinal.omega (n + 1)) : Coordinate n :=
  Ordinal.ToType.mk ⟨a, Order.lt_succ_iff.mpr ha⟩

@[simp]
theorem ordinal_coordinate (n : ℕ) (a : Ordinal.{0}) (ha : a ≤ Ordinal.omega (n + 1)) :
    ordinal (coordinate n a ha) = a := by
  simp [ordinal, coordinate, Ordinal.ToType.toOrd]

/-- The ordinal representation preserves and reflects strict order. -/
theorem ordinal_lt_ordinal {n : ℕ} {a b : Coordinate n} : ordinal a < ordinal b ↔ a < b :=
  Ordinal.ToType.mk.symm.lt_iff_lt

/-- The ordinal representation preserves and reflects order. -/
theorem ordinal_le_ordinal {n : ℕ} {a b : Coordinate n} : ordinal a ≤ ordinal b ↔ a ≤ b :=
  Ordinal.ToType.mk.symm.le_iff_le

/-- The bottom ambient function. -/
def zero : Ambient := fun n ↦ coordinate n 0 (by exact bot_le)

/-- The top ambient function; it is not a point of Rudin's space. -/
def top : Ambient := fun n ↦ coordinate n (Ordinal.omega (n + 1)) le_rfl

/-- Rudin's original Dowker space, with a finite uniform bound on each point's
coordinate cofinalities. -/
@[ext] structure Space where
  /-- The bounded coordinate function. -/
  coord : Ambient
  /-- All coordinate cofinalities are uncountable and below a single finite aleph. -/
  cofinalities : ∃ i : ℕ, ∀ n : ℕ,
    ℵ₀ < (ordinal (coord n)).cof ∧ (ordinal (coord n)).cof < Cardinal.aleph i

/-- Every coordinate of a point has uncountable cofinality. -/
theorem uncountable_cofinality (x : Space) (n : ℕ) : ℵ₀ < (ordinal (x.coord n)).cof :=
  (x.cofinalities.choose_spec n).1

/-- Every coordinate of a point is strictly positive. -/
theorem zero_lt_coord (x : Space) (n : ℕ) : zero n < x.coord n := by
  rw [← ordinal_lt_ordinal, zero, ordinal_coordinate]
  apply pos_iff_ne_zero.2
  intro h
  have hc := uncountable_cofinality x n
  simp [h] at hc

/-- The basic half-open box with coordinatewise lower and upper bounds. -/
def box (lower upper : Ambient) : Set Space :=
  {x | ∀ n, lower n < x.coord n ∧ x.coord n ≤ upper n}

/-- The family of Rudin's basic half-open boxes. -/
def boxes : Set (Set Space) := {U | ∃ lower upper, U = box lower upper}

instance : TopologicalSpace Space := generateFrom boxes

/-- Basic half-open boxes are open in Rudin's topology. -/
theorem isOpen_box (lower upper : Ambient) : IsOpen (box lower upper) :=
  isOpen_generateFrom_of_mem ⟨lower, upper, rfl⟩

/-- A point lies in the box bounded below by zero and above by itself. -/
theorem mem_box_zero_self (x : Space) : x ∈ box zero x.coord :=
  fun n ↦ ⟨zero_lt_coord x n, le_rfl⟩

/-- The full space is one of the basic boxes. -/
theorem univ_mem_boxes : univ ∈ boxes := by
  refine ⟨zero, top, ?_⟩
  ext x
  simp only [mem_univ, true_iff, box, mem_ofPred_eq]
  intro n
  refine ⟨zero_lt_coord x n, ?_⟩
  rw [← ordinal_le_ordinal, top, ordinal_coordinate]
  exact ordinal_le _

/-- Intersections of basic boxes are again basic boxes. -/
theorem inter_mem_boxes {U V : Set Space} (hU : U ∈ boxes) (hV : V ∈ boxes) :
    U ∩ V ∈ boxes := by
  obtain ⟨l, u, rfl⟩ := hU
  obtain ⟨l', u', rfl⟩ := hV
  refine ⟨fun n ↦ max (l n) (l' n), fun n ↦ min (u n) (u' n), ?_⟩
  ext x
  simp only [box, mem_inter_iff, mem_ofPred_eq, max_lt_iff, le_min_iff]
  constructor
  · rintro ⟨h, h'⟩ n
    exact ⟨⟨(h n).1, (h' n).1⟩, (h n).2, (h' n).2⟩
  · intro h
    exact ⟨fun n ↦ ⟨(h n).1.1, (h n).2.1⟩, fun n ↦ ⟨(h n).1.2, (h n).2.2⟩⟩

/-- Rudin's half-open boxes form a topological basis. -/
theorem basis : IsTopologicalBasis boxes := by
  simpa only [insert_eq_of_mem univ_mem_boxes] using
    isTopologicalBasis_of_subbasis_of_inter (r := boxes) rfl
      (fun _ hU _ hV ↦ inter_mem_boxes hU hV)

/-- Every open neighbourhood contains a basic box with the point as its upper bound. -/
theorem exists_box_self_subset {x : Space} {U : Set Space} (hU : IsOpen U) (hx : x ∈ U) :
    ∃ lower : Ambient, x ∈ box lower x.coord ∧ box lower x.coord ⊆ U := by
  obtain ⟨V, ⟨l, u, rfl⟩, hxV, hVU⟩ := basis.exists_subset_of_mem_open hx hU
  refine ⟨l, fun n ↦ ⟨(hxV n).1, le_rfl⟩, ?_⟩
  intro y hy
  exact hVU (fun n ↦ ⟨(hy n).1, (hy n).2.trans (hxV n).2⟩)

end TopologyByExample.RudinDowker
