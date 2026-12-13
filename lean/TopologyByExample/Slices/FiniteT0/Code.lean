/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Nat.Bitwise
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Topology.Order.UpperLowerSetTopology

/-!
# Codes for finite posets

A *poset code* lists, for each point `i` of a finite poset whose points are labelled
`0, …, n - 1`, the bit mask `down i` of the points below it: bit `j` of `down i` is set exactly
when `j ≤ i`. The labels must form a linear extension (`j ≤ i` implies `j ≤ i` as numbers).
This is the representation `Order` of the finite-poset search.

The space of a code carries the topology of upper sets, so the order is the specialization
order in which closed points are minimal and open points are maximal; this is the convention of
`TopologyByExample.FiniteT0` and of the finite-space study.

The checks are written as structural recursions over the list of masks, so that every test on a
code runs by `decide +kernel`, using the kernel's arithmetic on numerals for the masks.

## Main definitions

* `TopologyByExample.FinitePoset.rowsWF`: the Boolean well-formedness check of a list of masks
  (reflexive, labelled along a linear extension, transitive).
* `TopologyByExample.FinitePoset.Code`: a list of masks together with a proof that it is
  well formed.
* `TopologyByExample.FinitePoset.Code.Space`: the points of a code, a finite partial order with
  the upper set topology; it is a finite T₀ space.
* `TopologyByExample.FinitePoset.allIdx`, `anyIdx`, `orIdx`: indexed traversals of a list of
  masks, with their specifications.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Set Topology

/-! ### Indexed traversals of lists of masks -/

/-- `allIdx f l k` checks `f (k + i) l[i]` for every index `i` of `l`. It is written with the
recursor, which the kernel reduces faster than a compiled structural recursion. -/
def allIdx (f : ℕ → ℕ → Bool) (l : List ℕ) : ℕ → Bool :=
  l.rec (fun _ ↦ true) fun a _ ih k ↦ f k a && ih (k + 1)

/-- `anyIdx f l k` checks `f (k + i) l[i]` for some index `i` of `l`. -/
def anyIdx (f : ℕ → ℕ → Bool) (l : List ℕ) : ℕ → Bool :=
  l.rec (fun _ ↦ false) fun a _ ih k ↦ f k a || ih (k + 1)

/-- `orIdx f l k` is the bitwise disjunction of `f (k + i) l[i]` over the indices of `l`. -/
def orIdx (f : ℕ → ℕ → ℕ) (l : List ℕ) : ℕ → ℕ :=
  l.rec (fun _ ↦ 0) fun a _ ih k ↦ f k a ||| ih (k + 1)

/-- `allIdx` on the empty list. -/
@[simp] theorem allIdx_nil (f : ℕ → ℕ → Bool) (k : ℕ) : allIdx f [] k = true := rfl

/-- `allIdx` on a cons. -/
@[simp] theorem allIdx_cons (f : ℕ → ℕ → Bool) (a : ℕ) (l : List ℕ) (k : ℕ) :
    allIdx f (a :: l) k = (f k a && allIdx f l (k + 1)) := rfl

/-- `anyIdx` on the empty list. -/
@[simp] theorem anyIdx_nil (f : ℕ → ℕ → Bool) (k : ℕ) : anyIdx f [] k = false := rfl

/-- `anyIdx` on a cons. -/
@[simp] theorem anyIdx_cons (f : ℕ → ℕ → Bool) (a : ℕ) (l : List ℕ) (k : ℕ) :
    anyIdx f (a :: l) k = (f k a || anyIdx f l (k + 1)) := rfl

/-- `orIdx` on the empty list. -/
@[simp] theorem orIdx_nil (f : ℕ → ℕ → ℕ) (k : ℕ) : orIdx f [] k = 0 := rfl

/-- `orIdx` on a cons. -/
@[simp] theorem orIdx_cons (f : ℕ → ℕ → ℕ) (a : ℕ) (l : List ℕ) (k : ℕ) :
    orIdx f (a :: l) k = (f k a ||| orIdx f l (k + 1)) := rfl

/-- Specification of `allIdx`. -/
theorem allIdx_eq_true {f : ℕ → ℕ → Bool} {l : List ℕ} {k : ℕ} :
    allIdx f l k = true ↔ ∀ i (h : i < l.length), f (k + i) l[i] = true := by
  induction l generalizing k with
  | nil => simp
  | cons a l ih =>
    simp only [allIdx_cons, Bool.and_eq_true, ih, List.length_cons]
    constructor
    · rintro ⟨h0, h⟩ i hi
      cases i with
      | zero => simpa using h0
      | succ i =>
        have := h i (by omega)
        simpa [Nat.add_assoc, Nat.add_comm 1 i] using this
    · intro h
      refine ⟨by simpa using h 0 (by omega), fun i hi ↦ ?_⟩
      have := h (i + 1) (by omega)
      simpa [Nat.add_assoc, Nat.add_comm 1 i] using this

/-- Specification of `anyIdx`. -/
theorem anyIdx_eq_true {f : ℕ → ℕ → Bool} {l : List ℕ} {k : ℕ} :
    anyIdx f l k = true ↔ ∃ i, ∃ h : i < l.length, f (k + i) l[i] = true := by
  induction l generalizing k with
  | nil => simp
  | cons a l ih =>
    simp only [anyIdx_cons, Bool.or_eq_true, ih, List.length_cons]
    constructor
    · rintro (h0 | ⟨i, hi, h⟩)
      · exact ⟨0, by omega, by simpa using h0⟩
      · exact ⟨i + 1, by omega, by simpa [Nat.add_assoc, Nat.add_comm 1 i] using h⟩
    · rintro ⟨i, hi, h⟩
      cases i with
      | zero => exact Or.inl (by simpa using h)
      | succ i =>
        exact Or.inr ⟨i, by omega, by simpa [Nat.add_assoc, Nat.add_comm 1 i] using h⟩

/-- Specification of `orIdx`. -/
theorem testBit_orIdx {f : ℕ → ℕ → ℕ} {l : List ℕ} {k j : ℕ} :
    (orIdx f l k).testBit j = true ↔
      ∃ i, ∃ h : i < l.length, (f (k + i) l[i]).testBit j = true := by
  induction l generalizing k with
  | nil => simp
  | cons a l ih =>
    simp only [orIdx_cons, Nat.testBit_lor, Bool.or_eq_true, ih, List.length_cons]
    constructor
    · rintro (h0 | ⟨i, hi, h⟩)
      · exact ⟨0, by omega, by simpa using h0⟩
      · exact ⟨i + 1, by omega, by simpa [Nat.add_assoc, Nat.add_comm 1 i] using h⟩
    · rintro ⟨i, hi, h⟩
      cases i with
      | zero => exact Or.inl (by simpa using h)
      | succ i =>
        exact Or.inr ⟨i, by omega, by simpa [Nat.add_assoc, Nat.add_comm 1 i] using h⟩

/-! ### Bit tests and bit counting -/

/-- Bit `j` of `m`, written with operations that the kernel evaluates on numerals. -/
def bit (m j : ℕ) : Bool := Nat.beq (Nat.land (Nat.shiftRight m j) 1) 1

/-- `bit` is `Nat.testBit`. -/
@[simp] theorem bit_eq_testBit (m j : ℕ) : bit m j = m.testBit j := by
  change Nat.beq ((m >>> j) &&& 1) 1 = _
  rw [Nat.testBit, Nat.and_comm 1, Nat.and_one_is_mod]
  rcases Nat.mod_two_eq_zero_or_one (m >>> j) with h | h
  · simp [h]; rfl
  · simp [h]

/-- Clearing the low bit removes exactly one element of the support. -/
private theorem clear_low_bit (m : ℕ) (hm : m ≠ 0) :
    ∃ j, m.testBit j = true ∧ ∀ i,
      (m &&& (m - 1)).testBit i = true ↔ i ≠ j ∧ m.testBit i = true := by
  by_cases odd : m % 2 = 1
  · refine ⟨0, Nat.mod_two_eq_one_iff_testBit_zero.mp odd, ?_⟩
    intro i
    rw [Nat.testBit_and, Bool.and_eq_true]
    cases i with
    | zero =>
      have h : (m - 1).testBit 0 ≠ true := fun h ↦ by
        have := Nat.mod_two_eq_one_iff_testBit_zero.mpr h
        omega
      simp [h]
    | succ i =>
      rw [Nat.testBit_succ, Nat.testBit_succ, show (m - 1) / 2 = m / 2 by omega]
      simp
  · obtain ⟨j, hj, he⟩ := clear_low_bit (m / 2) (by omega)
    refine ⟨j + 1, by rwa [Nat.testBit_succ], ?_⟩
    rintro (_ | i)
    · simp [odd]
    · rw [Nat.testBit_and, Nat.testBit_succ, Nat.testBit_succ,
        show (m - 1) / 2 = m / 2 - 1 by omega, ← Nat.testBit_and, he]
      simp
termination_by m

/-- Count set bits by clearing one per step, up to the given fuel. -/
def countBits (k : ℕ) : ℕ → ℕ :=
  k.rec (fun _ ↦ 0) fun _ ih m ↦ bif Nat.beq m 0 then 0 else
    Nat.succ (ih (Nat.land m (Nat.sub m 1)))

private theorem countBits_eq {s : Finset ℕ} {k m : ℕ} (hk : s.card ≤ k)
    (hs : ∀ i, i ∈ s ↔ m.testBit i = true) : countBits k m = s.card := by
  induction k generalizing s m with
  | zero => exact (Nat.eq_zero_of_le_zero hk).symm
  | succ k ih =>
    change (bif Nat.beq m 0 then 0 else Nat.succ (countBits k (m &&& (m - 1)))) = _
    by_cases h : m = 0
    · have : s = ∅ := by ext i; simp [hs, h]
      simp [this, h]
    rw [Bool.eq_false_iff.mpr (mt Nat.beq_eq.mp h), Bool.cond_false]
    obtain ⟨j, hj, he⟩ := clear_low_bit m h
    have hc := Finset.card_erase_add_one ((hs j).mpr hj)
    rw [ih (s := s.erase j) (by omega)]
    · exact hc
    intro i
    rw [Finset.mem_erase, he, hs]

/-- The number of bits set in the low `k` positions of `m`. -/
def popc (k m : ℕ) : ℕ := countBits k (Nat.land m (Nat.sub (Nat.pow 2 k) 1))

/-- `popc k m` counts the set bits below `k`. -/
theorem popc_eq_card (k m : ℕ) :
    popc k m = ((Finset.range k).filter fun i ↦ m.testBit i = true).card := by
  apply countBits_eq
  · exact (Finset.card_filter_le _ _).trans (Finset.card_range k).le
  intro i
  change _ ↔ (m &&& (2 ^ k - 1)).testBit i = true
  simp

/-! ### Mask lemmas -/

/-- `a ||| b = b` exactly when every bit of `a` is a bit of `b`. -/
theorem lor_eq_right_iff {a b : ℕ} :
    a ||| b = b ↔ ∀ j, a.testBit j = true → b.testBit j = true := by
  constructor
  · intro h j hj
    rw [← h, Nat.testBit_lor, hj, Bool.true_or]
  · intro h
    refine Nat.eq_of_testBit_eq fun j ↦ ?_
    rw [Nat.testBit_lor]
    cases ha : a.testBit j
    · rfl
    · rw [h j ha]; rfl

/-- The bits of a number below `2 ^ k` are below `k`. -/
theorem lt_of_testBit_of_lt_two_pow {a k j : ℕ} (ha : a < 2 ^ k) (h : a.testBit j = true) :
    j < k := by
  by_contra hj
  have : a < 2 ^ j := ha.trans_le (Nat.pow_le_pow_right (by decide) (by omega))
  rw [Nat.testBit_lt_two_pow this] at h
  exact Bool.false_ne_true h

/-! ### Codes -/

/-- Well-formedness of a list of down masks: each point lies below itself, all points below
`i` carry labels at most `i`, and the relation is transitive. -/
def rowsWF (rows : List ℕ) : Bool :=
  allIdx (fun i r ↦ bit r i && Nat.blt r (2 ^ (i + 1)) &&
    allIdx (fun j s ↦ !bit r j || Nat.beq (s ||| r) r) rows 0) rows 0

/-- A code for a finite poset labelled along a linear extension: bit `j` of the `i`th mask is
set exactly when `j ≤ i`. -/
structure Code where
  /-- The down mask of each point. -/
  rows : List ℕ
  /-- The masks describe a partial order labelled along a linear extension. -/
  wf : rowsWF rows = true

namespace Code

variable (c : Code)

/-- The number of points. -/
def n : ℕ := c.rows.length

/-- The down mask of the point labelled `i` (zero out of range). -/
def row (i : ℕ) : ℕ := c.rows.getD i 0

/-- The down mask of a point given by its label in `Fin c.n`. -/
def down (i : Fin c.n) : ℕ := c.row i

/-- The row of a label in range is the corresponding mask. -/
theorem row_eq_getElem {i : ℕ} (h : i < c.rows.length) : c.row i = c.rows[i] := by
  simp [row, List.getElem?_eq_getElem h]

/-- The well-formedness conditions, for the labels of a code. -/
theorem wf_spec {i : ℕ} (hi : i < c.n) :
    (c.row i).testBit i = true ∧ c.row i < 2 ^ (i + 1) ∧
      ∀ j < c.n, (c.row i).testBit j = true → c.row j ||| c.row i = c.row i := by
  have h := allIdx_eq_true.mp c.wf i hi
  simp only [Nat.zero_add, Bool.and_eq_true, bit_eq_testBit, Nat.blt_eq] at h
  obtain ⟨⟨h1, h2⟩, h3⟩ := h
  rw [← c.row_eq_getElem hi] at h1 h2
  refine ⟨h1, h2, fun j hj hb ↦ ?_⟩
  have := allIdx_eq_true.mp h3 j hj
  simp only [Nat.zero_add, Bool.or_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true,
    Nat.beq_eq] at this
  rw [c.row_eq_getElem hj, c.row_eq_getElem hi]
  rw [c.row_eq_getElem hi] at hb
  rcases this with h | h
  · rw [h] at hb; exact absurd hb Bool.false_ne_true
  · exact h

/-- The bits of a row are labels of points at most the row's label. -/
theorem le_of_testBit_row {i j : ℕ} (hi : i < c.n) (h : (c.row i).testBit j = true) : j ≤ i :=
  Nat.lt_add_one_iff.mp (lt_of_testBit_of_lt_two_pow (c.wf_spec hi).2.1 h)

/-- The row of an out-of-range label is empty. -/
theorem row_of_le {i : ℕ} (hi : c.n ≤ i) : c.row i = 0 := by
  simp [row, List.getElem?_eq_none (show c.rows.length ≤ i from hi)]

/-- The bits of any row are labels of points. -/
theorem lt_of_testBit_row {i j : ℕ} (h : (c.row i).testBit j = true) : j < c.n := by
  by_cases hi : i < c.n
  · exact (c.le_of_testBit_row hi h).trans_lt hi
  · rw [c.row_of_le (not_lt.mp hi), Nat.zero_testBit] at h
    exact absurd h Bool.false_ne_true

/-- The points of a code. -/
@[ext]
structure Space (c : Code) : Type where
  /-- The label of the point. -/
  val : ℕ
  /-- The label is in range. -/
  lt : val < c.n
  deriving DecidableEq

variable {c}

/-- The points of a code are its labels. -/
def equivFin : c.Space ≃ Fin c.n where
  toFun x := ⟨x.val, x.lt⟩
  invFun i := ⟨i.val, i.isLt⟩
  left_inv _ := rfl
  right_inv _ := rfl

/-- The points of a code form a finite type. -/
instance : Fintype c.Space := Fintype.ofEquiv _ equivFin.symm

/-- The points of a code form a finite type. -/
instance : Finite c.Space := Finite.of_fintype _

/-- The number of points of the space of a code. -/
theorem card_space : Fintype.card c.Space = c.n := by
  rw [Fintype.card_congr equivFin, Fintype.card_fin]

/-- The number of points of the space of a code. -/
theorem natCard_space : Nat.card c.Space = c.n := by
  rw [Nat.card_eq_fintype_card, card_space]

/-- The order of a code: `x ≤ y` when bit `x` of the down mask of `y` is set. -/
instance : PartialOrder c.Space where
  le x y := (c.row y.val).testBit x.val = true
  le_refl x := (c.wf_spec x.lt).1
  le_trans x y z hxy hyz := by
    have h := (c.wf_spec z.lt).2.2 y.val y.lt hyz
    rw [← h, Nat.testBit_lor, hxy, Bool.true_or]
  le_antisymm x y hxy hyx := Space.ext <| le_antisymm (c.le_of_testBit_row y.lt hxy)
    (c.le_of_testBit_row x.lt hyx)

/-- The order of a code is read off the down masks. -/
theorem le_iff_testBit {x y : c.Space} : x ≤ y ↔ (c.row y.val).testBit x.val = true :=
  Iff.rfl

/-- The order of a code is decided by a bit test. -/
instance : DecidableLE c.Space := fun x y ↦
  decidable_of_iff ((c.row y.val).testBit x.val = true) le_iff_testBit.symm

/-- The labels form a linear extension of the order. -/
theorem val_le_of_le {x y : c.Space} (h : x ≤ y) : x.val ≤ y.val :=
  c.le_of_testBit_row y.lt h

/-- The topology of a code: the open sets are the upper sets. -/
instance : TopologicalSpace c.Space := Topology.upperSet c.Space

/-- The open sets of a code are its upper sets. -/
instance : Topology.IsUpperSet c.Space := ⟨rfl⟩

/-- The space of a code is T₀. -/
instance : T0Space c.Space := by
  refine t0Space_iff_inseparable _ |>.mpr fun x y h ↦ le_antisymm ?_ ?_
  · exact Topology.IsUpperSet.specializes_iff_le.mp h.specializes'
  · exact Topology.IsUpperSet.specializes_iff_le.mp h.specializes

/-- Membership of a label in a down mask, for a point of the space. -/
theorem testBit_row_iff {x : c.Space} {j : ℕ} :
    (c.row x.val).testBit j = true ↔ ∃ h : j < c.n, (⟨j, h⟩ : c.Space) ≤ x := by
  constructor
  · intro h
    exact ⟨c.lt_of_testBit_row h, h⟩
  · rintro ⟨_, h⟩
    exact h

variable (c)

/-- The up mask of the point labelled `i`. -/
def up (i : ℕ) : ℕ := orIdx (fun j r ↦ if bit r i then 2 ^ j else 0) c.rows 0

variable {c}

/-- Membership of a label in an up mask, for a point of the space. -/
theorem testBit_up_iff {x : c.Space} {j : ℕ} :
    (c.up x.val).testBit j = true ↔ ∃ h : j < c.n, x ≤ (⟨j, h⟩ : c.Space) := by
  rw [up, testBit_orIdx]
  simp only [bit_eq_testBit]
  constructor
  · rintro ⟨i, hi, h⟩
    rw [Nat.zero_add] at h
    split_ifs at h with hb
    · rw [Nat.testBit_two_pow, decide_eq_true_eq] at h
      subst h
      exact ⟨hi, by rw [le_iff_testBit]; simpa [c.row_eq_getElem hi] using hb⟩
    · simp at h
  · rintro ⟨h, hx⟩
    refine ⟨j, h, ?_⟩
    rw [le_iff_testBit, c.row_eq_getElem h] at hx
    split_ifs with h'
    · simp
    · exact absurd hx h'

/-- Membership of a point in an up mask. -/
theorem testBit_up_iff_le {x y : c.Space} : (c.up x.val).testBit y.val = true ↔ x ≤ y :=
  testBit_up_iff.trans ⟨fun ⟨_, h⟩ ↦ h, fun h ↦ ⟨y.lt, h⟩⟩

/-- A statement about all bits of a down mask is a statement about the points below. -/
theorem forall_testBit_row {y : c.Space} {Q : ℕ → Prop} :
    (∀ j, (c.row y.val).testBit j = true → Q j) ↔ ∀ x : c.Space, x ≤ y → Q x.val :=
  ⟨fun h x hx ↦ h x.val hx, fun h j hj ↦ h ⟨j, c.lt_of_testBit_row hj⟩ hj⟩

/-- Universal quantification over the points of a code is quantification over labels. -/
theorem forall_space {P : c.Space → Prop} :
    (∀ x, P x) ↔ ∀ i (h : i < c.rows.length), P ⟨i, h⟩ :=
  ⟨fun h _ _ ↦ h _, fun h x ↦ h x.val x.lt⟩

/-- Existential quantification over the points of a code is quantification over labels. -/
theorem exists_space {P : c.Space → Prop} :
    (∃ x, P x) ↔ ∃ i, ∃ h : i < c.rows.length, P ⟨i, h⟩ :=
  ⟨fun ⟨x, hx⟩ ↦ ⟨x.val, x.lt, hx⟩, fun ⟨_, _, h⟩ ↦ ⟨_, h⟩⟩

/-- A mask contains every label exactly when its conjunction with the full mask is full. -/
theorem land_full_eq_full_iff {m : ℕ} :
    Nat.beq (m &&& (2 ^ c.n - 1)) (2 ^ c.n - 1) = true ↔
      ∀ x : c.Space, m.testBit x.val = true := by
  rw [Nat.beq_eq]
  constructor
  · intro h x
    have := congrArg (fun k ↦ k.testBit x.val) h
    simp only [Nat.testBit_land, Nat.testBit_two_pow_sub_one, x.lt, decide_true,
      Bool.and_true] at this
    exact this
  · intro h
    refine Nat.eq_of_testBit_eq fun j ↦ ?_
    rw [Nat.testBit_land, Nat.testBit_two_pow_sub_one]
    by_cases hj : j < c.n
    · simp [hj, h ⟨j, hj⟩]
    · simp [hj]

/-- `allIdx` over the masks of a code checks a condition at every point. -/
theorem allIdx_points {f : ℕ → ℕ → Bool} {P : c.Space → Prop}
    (h : ∀ x : c.Space, f x.val (c.row x.val) = true ↔ P x) :
    allIdx f c.rows 0 = true ↔ ∀ x, P x := by
  rw [allIdx_eq_true, forall_space]
  refine forall₂_congr fun i hi ↦ ?_
  rw [Nat.zero_add, ← c.row_eq_getElem hi]
  exact h ⟨i, hi⟩

/-- `anyIdx` over the masks of a code checks a condition at some point. -/
theorem anyIdx_points {f : ℕ → ℕ → Bool} {P : c.Space → Prop}
    (h : ∀ x : c.Space, f x.val (c.row x.val) = true ↔ P x) :
    anyIdx f c.rows 0 = true ↔ ∃ x, P x := by
  rw [anyIdx_eq_true, exists_space]
  refine exists₂_congr fun i hi ↦ ?_
  rw [Nat.zero_add, ← c.row_eq_getElem hi]
  exact h ⟨i, hi⟩

/-- `orIdx` over the masks of a code collects bits contributed by the points. -/
theorem testBit_orIdx_points {f : ℕ → ℕ → ℕ} {j : ℕ} :
    (orIdx f c.rows 0).testBit j = true ↔
      ∃ x : c.Space, (f x.val (c.row x.val)).testBit j = true := by
  rw [testBit_orIdx, exists_space]
  refine exists₂_congr fun i hi ↦ ?_
  rw [Nat.zero_add, ← c.row_eq_getElem hi]

/-- Counting the points of a code satisfying a predicate by a mask of their labels. -/
theorem popc_eq_card_filter {P : c.Space → Prop} [DecidablePred P] {m : ℕ}
    (hm : ∀ x : c.Space, m.testBit x.val = true ↔ P x) :
    popc c.n m = (Finset.univ.filter P).card := by
  rw [popc_eq_card]
  refine Finset.card_bij' (fun i hi ↦ ⟨i, by simpa using (Finset.mem_filter.mp hi).1⟩)
    (fun x _ ↦ x.val) (fun i hi ↦ ?_) (fun x hx ↦ ?_) (fun _ _ ↦ rfl) (fun _ _ ↦ rfl)
  · simp only [Finset.mem_filter, Finset.mem_range] at hi
    simpa using (hm _).mp hi.2
  · simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hx
    simpa using ⟨x.lt, (hm x).mpr hx⟩

end Code

/-! ### Examples -/

/-- The two-point Sierpiński space: `0 < 1`. -/
def sierpinskiCode : Code := ⟨[1, 3], by decide +kernel⟩

/-- The pseudocircle: two minimal points below two maximal points. -/
def pseudocircleCode : Code := ⟨[1, 2, 7, 11], by decide +kernel⟩

/-- A three-point discrete space. -/
def discrete3Code : Code := ⟨[1, 2, 4], by decide +kernel⟩

/-- A fourteen-point finite model of the circle (`circle_model` in the finite-space study's
constructions). -/
def circleModelCode : Code :=
  ⟨[1, 2, 4, 8, 19, 38, 76, 137, 383, 735, 1029, 2058, 7263, 11439], by decide +kernel⟩

example : rowsWF [1, 3, 2] = false := by decide +kernel
example : rowsWF [3, 3] = false := by decide +kernel

example : (⟨0, by decide⟩ : pseudocircleCode.Space) ≤ ⟨3, by decide⟩ := by decide
example : ¬ (⟨2, by decide⟩ : pseudocircleCode.Space) ≤ ⟨3, by decide⟩ := by decide

end TopologyByExample.FinitePoset
