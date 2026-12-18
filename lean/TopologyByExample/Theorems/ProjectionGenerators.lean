/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionCount
public import Mathlib.Data.Finset.Prod

/-!
# Counting distinct unions in the 32-property construction

The property labels in the lists are one-based, as in the construction argument.
Use two independent blocks of 24 and 5 variable coordinates. A set is a union of
generators precisely when each of its elements belongs to a generator contained in it.
The proof checks this criterion simultaneously at every point of each cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Finset
namespace TopologyByExample.IndependentProjection
namespace Generators

/-- The larger block of interacting coordinate labels. -/
def mainAxes : List ℕ := [1,2,3,4,5,6,7,8,9,10,12,14,15,16,17,19,20,21,22,23,26,27,29,31]

/-- The remaining independent block includes the Euler and fixed-point choices. -/
def sideAxes : List ℕ := [13,25,28,30,32]

/-- The changes used on the larger block without any cardinal arithmetic hypotheses. -/
def basic : List (List ℕ) :=
  [[14], [9], [22], [2], [2,31], [4], [4,20], [2,20], [3,22], [3,9], [19],
   [6,7,26], [3,4,20,21], [4,8,21,27], [16,26], [15,16,17,26],
   [12], [12,16,17,26], [23], [15,17,23], [23,27], [1,10,27], [1,10,16,23,27],
   [23,29], [8,29], [8], [8,19,21], [5], [5,7], [5,27], [5,7,10], [5,31], [5,15],
   [5,6,7,10,31], [1,2,5,6,10,16,27], [5,14,17], [5,17,23], [4,5,14,21], [4,5,21,23],
   [5,12,14,17], [5,12,17,23], [5,14,15,17], [5,15,17,23]]

/-- Two additional changes in the presence of the cardinal hypothesis. -/
def extended : List (List ℕ) := [26] :: [26,29] :: basic

/-- All changes on the smaller block. -/
def side : List (List ℕ) := [[13], [28], [25], [13,30], [25,30], [32]]

/-- A packed universal quantifier over a list. -/
def every {α : Type} (n : ℕ) (l : List α) (f : α → ℕ) : ℕ :=
  l.foldr (fun a z ↦ f a &&& z) (Table.full n)

/-- A packed existential quantifier over a list. -/
def someBit {α : Type} (l : List α) (f : α → ℕ) : ℕ :=
  l.foldr (fun a z ↦ f a ||| z) 0

/-- The bit labelled by a coordinate in its own block. -/
def col (axes : List ℕ) (i : ℕ) : ℕ :=
  Table.column axes.length (axes.idxOf i)

/-- All sets in the block that are unions of generators. -/
def covered (axes : List ℕ) (ts : List (List ℕ)) : ℕ :=
  every axes.length axes fun i ↦
    (Table.full axes.length ^^^ col axes i) |||
      someBit (ts.filter fun t ↦ i ∈ t) fun t ↦ every axes.length t (col axes)

/-- Admissible codes for one block. -/
def codes (axes : List ℕ) (ts : List (List ℕ)) : Finset ℕ :=
  (range (2 ^ axes.length)).filter fun j ↦ (covered axes ts).testBit j

/-- The smaller factor in both counts. -/
theorem card_side : (codes sideAxes side).card = 28 := by
  rw [codes, show 2 ^ sideAxes.length = 32 * 2 ^ 0 by decide, ← Table.count_eq (by decide)]
  decide +kernel

set_option maxRecDepth 8192 in
set_option shiftLeft.threshold 16777216 in
/-- Size of the larger block with all the changes available. -/
theorem card_extended : (codes mainAxes extended).card = 1615252 := by
  rw [codes, show 2 ^ mainAxes.length = 32 * 2 ^ 19 by decide, ← Table.count_eq (by decide)]
  decide +kernel

set_option maxRecDepth 8192 in
set_option shiftLeft.threshold 16777216 in
/-- Size of the larger block after omitting the two extra changes. -/
theorem card_basic : (codes mainAxes basic).card = 1209184 := by
  rw [codes, show 2 ^ mainAxes.length = 32 * 2 ^ 19 by decide, ← Table.count_eq (by decide)]
  decide +kernel

private theorem bit_every {α : Type} {j n : ℕ} (hj : j < 2 ^ n) (l : List α) (f : α → ℕ) :
    (every n l f).testBit j = true ↔ ∀ i ∈ l, (f i).testBit j = true := by
  induction l with
  | nil => simp [every, Table.bit_full, hj]
  | cons a t ih =>
    unfold every at *
    simp only [List.foldr_cons, Nat.testBit_and, Bool.and_eq_true, ih, List.forall_mem_cons]

private theorem bit_someBit {α : Type} (j : ℕ) (l : List α) (f : α → ℕ) :
    (someBit l f).testBit j = true ↔ ∃ i ∈ l, (f i).testBit j = true := by
  induction l with
  | nil => simp [someBit]
  | cons a t ih =>
    unfold someBit at *
    simp only [List.foldr_cons, Nat.testBit_or, Bool.or_eq_true, ih, List.mem_cons,
      or_and_right, exists_or, exists_eq_left]

/-- The part of a profile encoded by one block. -/
def decoded (axes : List ℕ) (j : ℕ) (i : Fin 32) : Prop :=
  i.val + 1 ∈ axes ∧ j.testBit (axes.idxOf (i.val + 1))

/-- Interpret a list of one-based labels as its set of coordinates. -/
def changes (t : List ℕ) (i : Fin 32) : Prop := i.val + 1 ∈ t

private theorem bit_col {axes : List ℕ} {j i : ℕ} (hj : j < 2 ^ axes.length) (hi : i ∈ axes) :
    (col axes i).testBit j = j.testBit (axes.idxOf i) := by
  apply Bool.eq_iff_iff.mpr
  simp [col, Table.bit_column (List.idxOf_lt_length_of_mem hi), hj]

/-- Every selected coordinate is covered by a generator inside the selected set. -/
theorem covered_by {axes : List ℕ} {ts : List (List ℕ)} {j : ℕ}
    (ht : ∀ t ∈ ts, ∀ i ∈ t, i ∈ axes) (hj : j ∈ codes axes ts)
    (i : Fin 32) (hi : decoded axes j i) :
    ∃ t ∈ ts, changes t i ∧ ∀ b, changes t b → decoded axes j b := by
  obtain ⟨hj, hv⟩ := mem_filter.mp hj
  replace hj := mem_range.mp hj
  obtain ⟨hi, hb⟩ := hi
  have h := (bit_every hj _ _).mp hv (i.val + 1) hi
  simp only [Nat.testBit_or, Nat.testBit_xor, bit_col hj hi, Table.bit_full, hj,
    decide_true, hb, Bool.xor_self, Bool.false_or, bit_someBit] at h
  obtain ⟨t, ht', hu⟩ := h
  simp only [List.mem_filter, decide_eq_true_eq] at ht'
  refine ⟨t, ht'.1, ht'.2, fun b he ↦ ?_⟩
  have hmem := ht t ht'.1 _ he
  exact ⟨hmem, (bit_col hj hmem).symm.trans ((bit_every hj _ _).mp hu _ he)⟩

/-- The full code varies over a Cartesian product. -/
def pairs (ts : List (List ℕ)) : Finset (ℕ × ℕ) :=
  codes mainAxes ts ×ˢ codes sideAxes side

/-- Changes to the default signs specified by the two code words. -/
def deviations (z : ℕ × ℕ) (i : Fin 32) : Prop :=
  decoded mainAxes z.1 i ∨ decoded sideAxes z.2 i

/-- The three coordinates controlled by the distinguished component never vary. -/
theorem fixed (z : ℕ × ℕ) :
    ¬ deviations z 10 ∧ ¬ deviations z 17 ∧ ¬ deviations z 23 := by
  have h : ∀ i ∈ ([10,17,23] : List (Fin 32)), i.val + 1 ∉ mainAxes ∧
      i.val + 1 ∉ sideAxes := by decide
  simp only [List.forall_mem_cons, List.not_mem_nil, false_implies, forall_const, and_true] at h
  simp [deviations, decoded, h.1.1, h.1.2, h.2.1.1, h.2.1.2, h.2.2.1, h.2.2.2]

/-- The number of pairs with and without the extra generators. -/
theorem card_pairs : (pairs extended).card = 45227056 ∧ (pairs basic).card = 33857152 := by
  simp [pairs, card_product, card_extended, card_basic, card_side]

private theorem code_ext {axes : List ℕ} {ts : List (List ℕ)} {x y : ℕ}
    (hx : x ∈ codes axes ts) (hy : y ∈ codes axes ts)
    (eq : ∀ j : Fin axes.length, x.testBit j.val = y.testBit j.val) : x = y := by
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases h : i < axes.length
  · exact eq ⟨i, h⟩
  have hp : (2 : ℕ) ^ axes.length ≤ 2 ^ i := Nat.pow_le_pow_right (by decide) (by omega)
  rw [Nat.testBit_lt_two_pow (lt_of_lt_of_le (mem_range.mp (mem_filter.mp hx).1) hp),
      Nat.testBit_lt_two_pow (lt_of_lt_of_le (mem_range.mp (mem_filter.mp hy).1) hp)]

private theorem mem_pairs {ts : List (List ℕ)} {z : ℕ × ℕ} :
    z ∈ pairs ts ↔ z.1 ∈ codes mainAxes ts ∧ z.2 ∈ codes sideAxes side := by
  simp only [pairs, mem_product]

attribute [local irreducible] codes pairs

set_option maxRecDepth 4096 in
/-- Distinct admissible codes give distinct requests for changes. -/
theorem deviations_injOn {ts : List (List ℕ)} : Set.InjOn deviations ↑(pairs ts) := by
  intro z hz w hw he
  change z ∈ pairs ts at hz
  change w ∈ pairs ts at hw
  have a := (mem_pairs (ts := ts) (z := z)).mp hz
  have b := (mem_pairs (ts := ts) (z := w)).mp hw
  apply Prod.ext
  · refine code_ext (axes := mainAxes) (ts := ts) a.1 b.1 ?_
    have labels : ∀ j : Fin mainAxes.length, ∃ i : Fin 32, i.val + 1 ∈ mainAxes ∧
        i.val + 1 ∉ sideAxes ∧ mainAxes.idxOf (i.val + 1) = j.val := by decide +kernel
    intro j
    obtain ⟨i, hi, hn, hj⟩ := labels j
    apply Bool.eq_iff_iff.mpr
    simpa only [deviations, decoded, hi, hn, hj, true_and, false_and, or_false] using
      Iff.of_eq (congrFun he i)
  · refine code_ext (axes := sideAxes) (ts := side) a.2 b.2 ?_
    have labels : ∀ j : Fin sideAxes.length, ∃ i : Fin 32, i.val + 1 ∈ sideAxes ∧
        i.val + 1 ∉ mainAxes ∧ sideAxes.idxOf (i.val + 1) = j.val := by decide +kernel
    intro j
    obtain ⟨i, hi, hn, hj⟩ := labels j
    apply Bool.eq_iff_iff.mpr
    simpa only [deviations, decoded, hi, hn, hj, true_and, false_and, false_or] using
      Iff.of_eq (congrFun he i)

variable {P : (Fin 32 → Prop) → Prop}

private theorem generate (empty : P (fun _ ↦ False))
    (union : ∀ {p q}, P p → P q → P (fun i ↦ p i ∨ q i))
    {axes : List ℕ} {ts : List (List ℕ)} {j : ℕ}
    (ht : ∀ t ∈ ts, ∀ i ∈ t, i ∈ axes) (hj : j ∈ codes axes ts)
    (hp : ∀ t ∈ ts, P (changes t)) : P (decoded axes j) := by
  classical
  have combine (l : List (List ℕ)) (hl : ∀ t ∈ l, P (changes t)) :
      P (fun i ↦ ∃ t ∈ l, changes t i) := by
    induction l with
    | nil => simpa using empty
    | cons a l ih =>
      simp only [List.forall_mem_cons] at hl
      simpa only [List.mem_cons, or_and_right, exists_or, exists_eq_left] using
        union hl.1 (ih hl.2)
  let l := ts.filter fun t ↦ decide (∀ i, changes t i → decoded axes j i)
  have eq : decoded axes j = fun i ↦ ∃ t ∈ l, changes t i := by
    funext i
    apply propext
    simp only [l, List.mem_filter, decide_eq_true_eq]
    constructor
    · intro hi
      obtain ⟨t, ht', hi', h⟩ := covered_by ht hj i hi
      exact ⟨t, ⟨ht', h⟩, hi'⟩
    · rintro ⟨t, ⟨_, h⟩, hi⟩
      exact h i hi
  rw [eq]
  exact combine l fun t h ↦ hp t (List.mem_filter.mp h).1

/-- A property of requests closed under union and true of the empty request
holds for every pair of codes as soon as it holds for each generator. -/
theorem generate_pairs (empty : P (fun _ ↦ False))
    (union : ∀ {p q}, P p → P q → P (fun i ↦ p i ∨ q i))
    {ts : List (List ℕ)} (ht : ∀ t ∈ ts, ∀ i ∈ t, i ∈ mainAxes)
    (hp : ∀ t ∈ ts, P (changes t)) (hs : ∀ t ∈ side, P (changes t))
    {z : ℕ × ℕ} (hz : z ∈ pairs ts) : P (deviations z) := by
  have h := (mem_pairs (ts := ts) (z := z)).mp hz
  exact union (generate empty union ht h.1 hp) (generate empty union (by decide) h.2 hs)

end Generators
end TopologyByExample.IndependentProjection
