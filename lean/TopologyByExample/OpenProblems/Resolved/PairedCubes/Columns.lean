/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Diamond
public import Mathlib.LinearAlgebra.Finsupp.LinearCombination
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Data.ZMod.Basic

/-!
# Two systems of columns on the countable ordinals

A triangular family of marker columns permits successive corrections to
a column without changing its initial segment. The other columns will be
coherent up to corrections that preserve convergence on the markers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.PairedCubes

/-- The row indices. -/
abbrev I := OrdinalCombinatorics.OmegaOne

/-- The coefficient field. -/
abbrev K := ZMod 2

/-- A column records one value per generating row. -/
abbrev Col := I → K

/-- Finite linear combinations of the generating rows. -/
abbrev Word := I →₀ K

/-- Two coordinates per stage. -/
abbrev Coord := I × Bool

/-- The ambient product group. -/
abbrev Cube := Coord → K

/-- Prescriptions for the early entries of the rows. -/
abbrev Seeds := I → Cube

/-- Which row combinations lie below a given stage. -/
def Below (a : I) (v : Word) : Prop := ∀ i ∈ v.support, i < a

/-- Evaluation of a finite combination against one column. -/
def test (x : Col) := Finsupp.linearCombination K x

variable {v : Word} {x y : Col} {a b : I}

/-- Only entries in the support matter for a test. -/
theorem test_eq (h : ∀ i ∈ v.support, x i = y i) : test x v = test y v := by
  unfold test
  rw [Finsupp.linearCombination_apply, Finsupp.linearCombination_apply]
  exact Finset.sum_congr rfl fun i hi ↦ congrArg (v i • ·) (h i hi)

/-- Tests respect addition of columns. -/
theorem test_add (x y : Col) (v : Word) :
    test (x + y) v = test x v + test y v := by
  simp [test, Finsupp.linearCombination_apply, Finsupp.sum, mul_add, Finset.sum_add_distrib]

/-- Tests respect subtraction of columns. -/
theorem test_sub (x y : Col) (v : Word) :
    test (x - y) v = test x v - test y v := by
  simp [test, Finsupp.linearCombination_apply, Finsupp.sum, mul_sub, Finset.sum_sub_distrib]

/-- The triangular marker column. -/
def mark (R : Seeds) (j : I) : Col := fun i ↦
  if i < j then 0 else if i = j then 1 else R i (j, false)

/-- Value at the last nonzero term. -/
theorem test_mark (R : Seeds) (i : I) (hi : i ∈ v.support)
    (ht : ∀ j ∈ v.support, j ≤ i) : test (mark R i) v = 1 := by
  rw [test, Finsupp.linearCombination_apply, Finsupp.sum, Finset.sum_eq_single_of_mem i hi]
  · have h : ∀ a : K, a ≠ 0 → a = 1 := by decide
    simp [mark, h _ (Finsupp.mem_support_iff.mp hi)]
  · intro j hj hji
    simp [mark, lt_of_le_of_ne (ht j hj) hji]

/-- The two sides differ by the constant one on the old rows. -/
def signed (s : Bool) (x : Col) : Col := x + if s then 1 else 0

/-- The full column family for one side. -/
def column (R : Seeds) (A : I → Col) (s : Bool) (p : Coord) : Col :=
  if p.2 then fun i ↦ if i < p.1 then signed s (A p.1) i else R i p
  else mark R p.1

/-- The homomorphism reading all columns. -/
def read (R : Seeds) (A : I → Col) (s : Bool) : Word →+ Cube where
  toFun v p := test (column R A s p) v
  map_zero' := funext fun _ ↦ map_zero _
  map_add' v w := funext fun _ ↦ map_add _ v w

/-- The nonmarker column on a combination of earlier rows. -/
theorem read_below (R : Seeds) (A : I → Col) (s : Bool) (hv : Below a v) :
    read R A s v (a, true) = test (signed s (A a)) v := by
  exact test_eq (x := column R A s (a, true)) fun i hi ↦ by simp [column, hv i hi]

/-- A column correction which does not affect sequences converging on every marker. -/
def Correction (R : Seeds) (x : Col) : Prop :=
  ∀ u : ℕ → Word, (∀ j, ∀ᶠ n in atTop, test (mark R j) (u n) = 0) →
    ∀ᶠ n in atTop, test x (u n) = 0

variable {R : Seeds}

/-- The zero correction. -/
theorem correction_zero (R : Seeds) : Correction R 0 := by
  intro u _
  exact Eventually.of_forall fun n ↦ by
    simp [test]

/-- Sums of corrections are corrections. -/
theorem Correction.add (hx : Correction R x) (hy : Correction R y) : Correction R (x + y) := by
  intro u hu
  filter_upwards [hx u hu, hy u hu] with n hn hn'
  rw [test_add, hn, hn', zero_add]

/-- Differences of corrections are corrections. -/
theorem Correction.sub (hx : Correction R x) (hy : Correction R y) : Correction R (x - y) := by
  intro u hu
  filter_upwards [hx u hu, hy u hu] with n hn hn'
  rw [test_sub, hn, hn', sub_zero]

/-- Every marker can be used for correction. -/
theorem correction_mark (R : Seeds) (i : I) : Correction R (mark R i) :=
  fun _ h ↦ h i

/-- Agreement on an initial segment up to a correction. -/
def Agrees (R : Seeds) (a : I) (x y : Col) : Prop :=
  ∃ z, Correction R z ∧ ∀ i < a, x i = y i + z i

/-- Reflexivity of agreement. -/
theorem agrees_self (R : Seeds) (a : I) (x : Col) : Agrees R a x x :=
  ⟨0, correction_zero R, by simp⟩

/-- Convergence transfers from an earlier column to any later column agreeing with it. -/
theorem Agrees.transfer (h : Agrees R a x y) (s : Bool) (u : ℕ → Word)
    (hb : ∀ n, Below a (u n))
    (hm : ∀ j, ∀ᶠ n in atTop, test (mark R j) (u n) = 0)
    (hy : ∀ᶠ n in atTop, test (signed s y) (u n) = 0) :
    ∀ᶠ n in atTop, test (signed s x) (u n) = 0 := by
  obtain ⟨z, hz, he⟩ := h
  filter_upwards [hz u hm, hy] with n hn hny
  rw [test_eq (y := signed s y + z) ?_, test_add, hny, hn, zero_add]
  intro i hi
  simp only [signed, Pi.add_apply, he i (hb n i hi)]
  rw [add_right_comm]

end TopologyByExample.OpenProblems.Resolved.PairedCubes
