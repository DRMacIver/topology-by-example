/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Basic

/-!
# Horn slices and the decision algorithm

A slice whose properties are all sum-conjunctive has a set of realised rows that is closed under
meets (a sum realises the meet of the rows of its summands). Its theory is therefore given by
Horn clauses `p₁ ∧ ⋯ ∧ pₖ → q` and `p₁ ∧ ⋯ ∧ pₖ → False`, and every realised row is the meet of
the rows of a few *base spaces*: those realising the meet-irreducible rows.

This file makes that precise and proves the decision algorithm correct.

## Main definitions

* `TopologyByExample.Slices.Clause n`: a Horn clause over `n` properties, with its boolean
  evaluation on rows `Clause.eval` and its meaning for spaces `Clause.Valid`.
* `TopologyByExample.Slices.SliceData n m`: the combinatorial data of a slice with `n`
  properties and `m` base spaces: a list of clauses, in priority order, the base rows and the
  index of the *top* base space, whose row is all true.
* `TopologyByExample.Slices.SliceData.Consistent`: a row satisfies every clause (decidable).
* `TopologyByExample.Slices.SliceData.solve`: the algorithm. It returns the first clause the row
  violates (`Outcome.refuted`), or else a witness expression (`Outcome.witness`): the top base
  space for the all-true row, and otherwise the left-nested tree (`Expr.nodeList`) of the base
  spaces other than the top space whose rows lie above the row, in index order, read as their
  disjoint sum or, for a slice witnessed by products, as their product.
* `TopologyByExample.Slices.SliceData.Covers`: the finite combinatorial fact that makes the
  algorithm complete: for every consistent row, the witness expression has exactly that row.
  It is decidable, so for a concrete slice `by decide` proves it by kernel evaluation.
* `TopologyByExample.Slices.SliceData.Library`: base spaces realising the base rows.
* `TopologyByExample.Slices.Outcome.CorrectBy`: correctness of an outcome of the algorithm, with
  witnesses read through a combinator. For the sum it is `Outcome.Correct`
  (`Outcome.correctBy_sum_iff`).

## Main statements

* `TopologyByExample.Slices.SliceData.not_realises_of_solve_eq_refuted`: a refutation is sound:
  no space realises the row.
* `TopologyByExample.Slices.SliceData.realises_of_solve_eq_witness`: a witness is correct: the
  space the expression denotes realises the row.
* `TopologyByExample.Slices.SliceData.solve_correct`: both at once, for every row.
* `TopologyByExample.Slices.SliceData.exists_realises_iff_consistent`: completeness: a row is
  realised by some space if and only if it is consistent.
* `TopologyByExample.Slices.SliceData.realises_of_solve_eq_witness_by`,
  `TopologyByExample.Slices.SliceData.solve_correct_by`,
  `TopologyByExample.Slices.SliceData.exists_realises_iff_consistent_by`: the same three for
  witnesses read through any combinator, given that the base spaces are admissible for it; for
  the sum they are the three statements above.
* `TopologyByExample.Slices.SliceData.realises_of_solve_eq_witness_prod`,
  `TopologyByExample.Slices.SliceData.solve_correct_prod`,
  `TopologyByExample.Slices.SliceData.exists_realises_iff_consistent_prod`: their instances for
  products, for a slice of product-conjunctive properties with nonempty base spaces.
  Refutations do not depend on the combinator: `SliceData.not_realises_of_solve_eq_refuted`
  applies as it stands.
* `TopologyByExample.Slices.SliceData.Consistent.inf`: consistent rows (models of a Horn
  theory) are closed under meets.
* `TopologyByExample.Slices.SliceData.realises_of_determines`: a space realises a row as soon as
  it has a few of the row's values that, together with the clauses, determine the rest. This
  is how a base space's full row is obtained from the facts proved about it.

## The top row

The empty selection of base spaces (the all-true row) is handled by a designated top base
space, rather than by the empty space, to match the content's slice algorithm
(`top_space` in `content/slices/`). The empty space would also work for the slice S1, since it
has all six S1 properties and is a unit for the disjoint sum, but a designated top space works
for any slice, including those with properties the empty space lacks.

A slice witnessed by products uses the same designated top space. Like every base space of such
a slice it must be nonempty; a one-point space is the natural choice, since it has every
product-conjunctive property that holds of some nonempty space and is a unit for the product up
to homeomorphism. (The empty space, a unit for sums, is absorbing for products and is never a
factor.) Nonemptiness is a hypothesis on the base library (`∀ b, Nonempty (L.space b)`) and
passes to every product expression (`Expr.nonempty_evalBy_prod`); refutations still hold for
every space, empty or not, since `SliceData.Valid` quantifies over all spaces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.Slices

universe u

variable {n m : ℕ}

/-- A Horn clause over `n` properties: the hypotheses `hyps` (all positive) imply the
conclusion `concl`, a property, or `False` when `concl = none`. -/
structure Clause (n : ℕ) : Type where
  /-- The properties assumed. -/
  hyps : List (Fin n)
  /-- The property concluded, or `none` for `False`. -/
  concl : Option (Fin n)
  deriving DecidableEq, Repr

namespace Clause

/-- Whether a row satisfies the clause. -/
def eval (c : Clause n) (r : Row n) : Bool := !c.hyps.all r || c.concl.elim false r

theorem eval_eq_true_iff {c : Clause n} {r : Row n} :
    c.eval r = true ↔ ((∀ i ∈ c.hyps, r i = true) → c.concl.elim False fun j ↦ r j = true) := by
  rcases c with ⟨hyps, _ | j⟩ <;> simp [eval, imp_iff_not_or]

/-- The clause holds of the space `X`. -/
def Models (c : Clause n) (P : Fin n → SpaceProperty.{u}) (X : Type u) [TopologicalSpace X] :
    Prop :=
  (∀ i ∈ c.hyps, (P i).Holds X) → c.concl.elim False fun j ↦ (P j).Holds X

/-- The clause is a theorem: it holds of every space in `Type u`. -/
def Valid (c : Clause n) (P : Fin n → SpaceProperty.{u}) : Prop :=
  ∀ (X : Type u) [TopologicalSpace X], c.Models P X

theorem _root_.TopologyByExample.Slices.Realises.models_iff {P : Fin n → SpaceProperty.{u}}
    {X : Type u} [TopologicalSpace X] {r : Row n} (h : Realises P X r) (c : Clause n) :
    c.Models P X ↔ c.eval r = true := by
  rw [eval_eq_true_iff]
  rcases c with ⟨hyps, _ | j⟩ <;> simp [Models, h _]

/-- Horn clauses are preserved by meets of rows. -/
theorem eval_inf {c : Clause n} {r s : Row n} (hr : c.eval r = true) (hs : c.eval s = true) :
    c.eval (r ⊓ s) = true := by
  rw [eval_eq_true_iff] at *
  intro h
  have h₁ := hr fun i hi ↦ (Row.inf_apply_eq_true.1 (h i hi)).1
  have h₂ := hs fun i hi ↦ (Row.inf_apply_eq_true.1 (h i hi)).2
  rcases c with ⟨hyps, _ | j⟩
  · exact h₁
  · exact Row.inf_apply_eq_true.2 ⟨h₁, h₂⟩

end Clause

/-! ### Rows as bit masks

Kernel evaluation decides a statement about every row much faster when a row is held as a natural
number, the bits of which are its values, than as a function: the kernel evaluates bit operations
on numerals natively. -/

/-- `allBelowNat k f` checks `f` at every natural number below `k`. -/
def allBelowNat (k : ℕ) (f : ℕ → Bool) : Bool :=
  match k with
  | 0 => true
  | k + 1 => f k && allBelowNat k f

/-- `allBelowNat k f` holds exactly when `f` holds at every natural number below `k`. -/
theorem allBelowNat_eq_true {k : ℕ} {f : ℕ → Bool} :
    allBelowNat k f = true ↔ ∀ s < k, f s = true := by
  induction k with
  | zero => simp [allBelowNat]
  | succ k ih =>
    simp only [allBelowNat, Bool.and_eq_true, ih]
    exact ⟨fun h s hs ↦ (Nat.lt_succ_iff_lt_or_eq.mp hs).elim (h.2 s) (· ▸ h.1),
      fun h ↦ ⟨h k k.lt_succ_self, fun s hs ↦ h s (Nat.lt_succ_of_lt hs)⟩⟩

/-- `countBelowNat k f` counts the natural numbers below `k` at which `f` holds. -/
def countBelowNat (k : ℕ) (f : ℕ → Bool) : ℕ :=
  match k with
  | 0 => 0
  | k + 1 => countBelowNat k f + (f k).toNat

theorem countBelowNat_eq_card (k : ℕ) (f : ℕ → Bool) :
    countBelowNat k f = ((Finset.range k).filter fun s ↦ f s = true).card := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [countBelowNat, ih, Finset.range_add_one, Finset.filter_insert]
    cases hk : f k
    · simp
    · simp [Finset.card_insert_of_notMem]

theorem countBelowNat_congr {k : ℕ} {f g : ℕ → Bool} (h : ∀ s < k, f s = g s) :
    countBelowNat k f = countBelowNat k g := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [countBelowNat, countBelowNat, ih fun s hs ↦ h s (Nat.lt_succ_of_lt hs),
      h k k.lt_succ_self]

namespace Row

/-- The row whose values are the binary digits of `s`, least significant first. -/
def ofNat (n s : ℕ) : Row n := fun i ↦ s.testBit i

/-- The number whose binary digits, least significant first, are the given values. -/
def ofBits : List Bool → ℕ
  | [] => 0
  | b :: bs => Nat.bit b (ofBits bs)

/-- The binary digits of `ofBits l` are the entries of `l`, then zeros. -/
theorem testBit_ofBits : ∀ (l : List Bool) (i : ℕ), (ofBits l).testBit i = l.getD i false
  | [], i => by simp [ofBits]
  | b :: bs, 0 => by simp [ofBits]
  | b :: bs, i + 1 => by simp [ofBits, Nat.testBit_bit_succ, testBit_ofBits bs i]

/-- `ofBits l` has at most as many binary digits as `l` has entries. -/
theorem ofBits_lt : ∀ l : List Bool, ofBits l < 2 ^ l.length
  | [] => by simp [ofBits]
  | b :: bs => by simpa [ofBits] using ofBits_lt bs

/-- Every row over `n` properties is the row of the binary digits of a number below `2 ^ n`. -/
theorem exists_lt_ofNat_eq (r : Row n) : ∃ s < 2 ^ n, ofNat n s = r :=
  ⟨ofBits (List.ofFn r), by simpa using ofBits_lt (List.ofFn r),
    funext fun i ↦ by simp [ofNat, testBit_ofBits]⟩

/-- The mask of a list of properties: its bit `i` is set when `i` is in the list. -/
def mask (l : List (Fin n)) : ℕ := l.foldr (fun i acc ↦ acc ||| 1 <<< i.val) 0

/-- The bits set in `mask l` are those of the properties in `l`. -/
theorem testBit_mask (l : List (Fin n)) (j : ℕ) :
    (mask l).testBit j = true ↔ ∃ i ∈ l, i.val = j := by
  induction l with
  | nil => simp [mask]
  | cons a l ih =>
    simp only [mask, List.foldr_cons] at ih ⊢
    rw [Nat.testBit_or, Bool.or_eq_true, ih, Nat.one_shiftLeft, Nat.testBit_two_pow,
      decide_eq_true_eq]
    simp [or_comm]

/-- `s` has every bit of `mask l` set exactly when it has the bits of the properties in `l`. -/
theorem and_mask_eq_mask_iff {s : ℕ} {l : List (Fin n)} :
    s &&& mask l = mask l ↔ ∀ i ∈ l, s.testBit i = true := by
  refine ⟨fun h i hi ↦ ?_, fun h ↦ Nat.eq_of_testBit_eq fun j ↦ ?_⟩
  · have := congrArg (Nat.testBit · i) h
    simp only [Nat.testBit_and, (testBit_mask l i).2 ⟨i, hi, rfl⟩, Bool.and_true] at this
    exact this
  · rw [Nat.testBit_and]
    cases hm : (mask l).testBit j
    · simp
    · obtain ⟨i, hi, rfl⟩ := (testBit_mask l j).1 hm
      simp [h i hi]

/-- `s` has no bit of `mask l` set exactly when it has none of the bits of the properties
in `l`. -/
theorem and_mask_eq_zero_iff {s : ℕ} {l : List (Fin n)} :
    s &&& mask l = 0 ↔ ∀ i ∈ l, s.testBit i = false := by
  refine ⟨fun h i hi ↦ ?_, fun h ↦ Nat.eq_of_testBit_eq fun j ↦ ?_⟩
  · have := congrArg (Nat.testBit · i) h
    simpa [Nat.testBit_and, (testBit_mask l i).2 ⟨i, hi, rfl⟩] using this
  · rw [Nat.testBit_and, Nat.zero_testBit]
    cases hm : (mask l).testBit j
    · simp
    · obtain ⟨i, hi, rfl⟩ := (testBit_mask l j).1 hm
      simp [h i hi]

end Row

/-- `Clause.eval` on the row of the binary digits of `s`, with the hypotheses checked against
their mask. -/
def Clause.evalNat (c : Clause n) (s : ℕ) : Bool :=
  s &&& Row.mask c.hyps != Row.mask c.hyps || c.concl.elim false fun j ↦ s.testBit j

/-- `Clause.evalNat` agrees with `Clause.eval` on the row of the binary digits. -/
theorem Clause.evalNat_eq (c : Clause n) (s : ℕ) : c.evalNat s = c.eval (Row.ofNat n s) := by
  have : (s &&& Row.mask c.hyps == Row.mask c.hyps) = c.hyps.all (Row.ofNat n s) := by
    rw [Bool.eq_iff_iff, List.all_eq_true, beq_iff_eq, Row.and_mask_eq_mask_iff]
    rfl
  simp only [evalNat, eval, bne, this]
  rfl

namespace Row

/-- The number whose binary digits, least significant first, are the values of the row. -/
def toNat (r : Row n) : ℕ := ofBits (List.ofFn r)

theorem testBit_toNat (r : Row n) (j : ℕ) :
    r.toNat.testBit j = if h : j < n then r ⟨j, h⟩ else false := by
  rw [toNat, testBit_ofBits]
  split_ifs with h <;> simp [h]

theorem toNat_lt (r : Row n) : r.toNat < 2 ^ n := by
  simpa [toNat] using ofBits_lt (List.ofFn r)

@[simp]
theorem ofNat_toNat (r : Row n) : ofNat n r.toNat = r :=
  funext fun i ↦ by simp [ofNat, testBit_toNat]

theorem toNat_ofNat {s : ℕ} (hs : s < 2 ^ n) : (ofNat n s).toNat = s :=
  Nat.eq_of_testBit_eq fun j ↦ by
    rw [testBit_toNat]
    split_ifs with h
    · rfl
    · exact (Nat.testBit_lt_two_pow
        (hs.trans_le (Nat.pow_le_pow_right Nat.two_pos (not_lt.1 h)))).symm

theorem toNat_injective : Function.Injective (toNat (n := n)) := fun r s h ↦ by
  rw [← ofNat_toNat r, h, ofNat_toNat]

theorem toNat_inf (r s : Row n) : (r ⊓ s).toNat = r.toNat &&& s.toNat :=
  Nat.eq_of_testBit_eq fun j ↦ by
    simp only [testBit_toNat, Nat.testBit_and, Pi.inf_apply]
    split_ifs <;> rfl

/-- `r ≤ t`, read on the numbers of the rows: the bits of `s` are among those of `t`. -/
theorem leB_ofNat {s : ℕ} (hs : s < 2 ^ n) (t : Row n) :
    (ofNat n s).leB t = (s &&& t.toNat == s) := by
  rw [Bool.eq_iff_iff, leB_eq_true, beq_iff_eq]
  constructor
  · intro h
    refine Nat.eq_of_testBit_eq fun j ↦ ?_
    rw [Nat.testBit_and, testBit_toNat]
    split_ifs with hj
    · cases hsj : s.testBit j
      · rfl
      · simpa using h ⟨j, hj⟩ hsj
    · simp [Nat.testBit_lt_two_pow (hs.trans_le (Nat.pow_le_pow_right Nat.two_pos (not_lt.1 hj)))]
  · intro h i hi
    have := congrArg (Nat.testBit · i) h
    simp only [Nat.testBit_and, testBit_toNat, i.isLt, dite_true] at this
    simp only [ofNat] at hi
    simpa [hi] using this

end Row

/-! ### Sets of rows as bit masks

A set of rows over `n` properties is held as a number below `2 ^ 2 ^ n`, the bit `s` of which
is set when the row `Row.ofNat n s` is in the set. Kernel evaluation computes the set of the rows
that satisfy every clause of a slice with a few operations on such numbers, much faster than it
checks the clauses row by row. -/

namespace Row

/-- The set of every row over `n` properties. -/
def bitsUniv (n : ℕ) : ℕ := 2 ^ 2 ^ n - 1

theorem testBit_bitsUniv (n s : ℕ) : (bitsUniv n).testBit s = decide (s < 2 ^ n) :=
  Nat.testBit_two_pow_sub_one _ _

/-- The set of the rows over `n` properties whose value at the property `i` is true. -/
def bitsTrue : ℕ → ℕ → ℕ
  | 0, _ => 0
  | n + 1, i => if i = n then bitsUniv n <<< 2 ^ n else bitsTrue n i ||| bitsTrue n i <<< 2 ^ n

theorem testBit_bitsTrue {n i : ℕ} (hi : i < n) (s : ℕ) :
    (bitsTrue n i).testBit s = (decide (s < 2 ^ n) && s.testBit i) := by
  induction n generalizing s with
  | zero => exact absurd hi (Nat.not_lt_zero i)
  | succ n ih =>
    rw [bitsTrue]
    split_ifs with h
    · subst h
      rw [Nat.testBit_shiftLeft, testBit_bitsUniv]
      by_cases hs : 2 ^ i ≤ s
      · obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le hs
        by_cases ht : t < 2 ^ i
        · have : 2 ^ i + t < 2 ^ i * 2 := by omega
          simp [ht, Nat.pow_succ, Nat.testBit_two_pow_add_eq, Nat.testBit_lt_two_pow ht, this]
        · have : ¬2 ^ i + t < 2 ^ i * 2 := by omega
          simp [Nat.pow_succ, ht, this]
      · have hs' : s < 2 ^ i := not_le.1 hs
        simp [hs, Nat.testBit_lt_two_pow hs']
    · have hi' : i < n := lt_of_le_of_ne (Nat.lt_succ_iff.1 hi) h
      rw [Nat.testBit_or, Nat.testBit_shiftLeft, ih hi', ih hi']
      by_cases hs : 2 ^ n ≤ s
      · obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le hs
        have : 2 ^ n + t < 2 ^ n * 2 ↔ t < 2 ^ n := by omega
        simp [Nat.testBit_two_pow_add_gt hi', Nat.pow_succ, this]
      · have hs' : s < 2 ^ n := not_le.1 hs
        have : s < 2 ^ n * 2 := by omega
        simp [hs, hs', Nat.pow_succ, this]

/-- The set of the rows that have every property of the list `l`. -/
def bitsAll (l : List (Fin n)) : ℕ :=
  l.foldr (fun (i : Fin n) acc ↦ acc &&& bitsTrue n i) (bitsUniv n)

theorem testBit_bitsAll (l : List (Fin n)) (s : ℕ) :
    (bitsAll l).testBit s = (decide (s < 2 ^ n) && l.all (ofNat n s)) := by
  induction l with
  | nil => simp [bitsAll, testBit_bitsUniv]
  | cons i l ih =>
    simp only [bitsAll, List.foldr_cons] at ih ⊢
    rw [Nat.testBit_and, ih, testBit_bitsTrue i.isLt, List.all_cons, ofNat]
    cases decide (s < 2 ^ n) <;> simp [Bool.and_comm]

/-- The set of the rows that have the values `cells` (pairs of a property and its value). -/
def bitsCells (cells : List (Fin n × Bool)) : ℕ :=
  cells.foldr (fun l acc ↦ acc &&& if l.2 then bitsTrue n l.1 else bitsUniv n ^^^ bitsTrue n l.1)
    (bitsUniv n)

theorem testBit_bitsCells (cells : List (Fin n × Bool)) (s : ℕ) :
    (bitsCells cells).testBit s =
      (decide (s < 2 ^ n) && decide (∀ l ∈ cells, ofNat n s l.1 = l.2)) := by
  induction cells with
  | nil => simp [bitsCells, testBit_bitsUniv]
  | cons l cells ih =>
    simp only [bitsCells, List.foldr_cons] at ih ⊢
    rw [Nat.testBit_and, ih]
    obtain ⟨i, b⟩ := l
    cases hs : decide (s < 2 ^ n)
    · simp
    · cases b <;>
        simp [testBit_bitsTrue i.isLt, Nat.testBit_xor, testBit_bitsUniv, hs, ofNat,
          Bool.and_comm]

end Row

/-- The set of the rows that satisfy the clause. -/
def Clause.bits (c : Clause n) : ℕ :=
  (Row.bitsUniv n ^^^ Row.bitsAll c.hyps) ||| c.concl.elim 0 fun j ↦ Row.bitsTrue n j

theorem Clause.testBit_bits (c : Clause n) (s : ℕ) :
    c.bits.testBit s = (decide (s < 2 ^ n) && c.eval (Row.ofNat n s)) := by
  rw [bits, Nat.testBit_or, Nat.testBit_xor, Row.testBit_bitsUniv, Row.testBit_bitsAll, eval]
  rcases c with ⟨hyps, _ | j⟩
  · cases decide (s < 2 ^ n) <;> simp
  · cases hs : decide (s < 2 ^ n) <;>
      simp [Row.testBit_bitsTrue j.isLt, hs, Row.ofNat]

/-- `Expr.row` on the numbers of the rows: a node has the bitwise and of its arguments'
numbers. -/
def Expr.rowNat {ι : Type} (R : ι → ℕ) : Expr ι → ℕ
  | .base i => R i
  | .node e f => rowNat R e &&& rowNat R f

theorem Expr.toNat_row {ι : Type} (R : ι → Row n) :
    ∀ e : Expr ι, (e.row R).toNat = e.rowNat fun i ↦ (R i).toNat
  | .base _ => rfl
  | .node e f => by rw [row, Row.toNat_inf, toNat_row R e, toNat_row R f, rowNat]

/-- The combinatorial data of a slice with `n` properties and `m` base spaces. -/
structure SliceData (n m : ℕ) : Type where
  /-- The theory of the slice, in priority order: a refutation cites the first clause the row
  violates. -/
  clauses : List (Clause n)
  /-- The row of each base space. -/
  baseRow : Fin m → Row n
  /-- The base space used for the all-true row. -/
  top : Fin m

/-- The outcome of the decision algorithm on a row: a violated clause, or an expression for a
space built from the base spaces. -/
inductive Outcome (n m : ℕ) : Type where
  /-- The row violates this clause. -/
  | refuted (c : Clause n) : Outcome n m
  /-- The row is realised by the space this expression denotes. -/
  | witness (e : Expr (Fin m)) : Outcome n m
  deriving DecidableEq, Repr

namespace SliceData

variable (D : SliceData n m)

/-- The row satisfies every clause of the slice. -/
def Consistent (r : Row n) : Prop := ∀ c ∈ D.clauses, c.eval r = true

instance (r : Row n) : Decidable (D.Consistent r) := inferInstanceAs (Decidable (∀ _ ∈ _, _))

/-- The set of the consistent rows, as a bit mask (see `Row.bitsUniv`). -/
def consistentBits : ℕ := D.clauses.foldr (fun c acc ↦ acc &&& c.bits) (Row.bitsUniv n)

theorem testBit_consistentBits (s : ℕ) :
    D.consistentBits.testBit s = (decide (s < 2 ^ n) && decide (D.Consistent (Row.ofNat n s))) := by
  have key : ∀ l : List (Clause n), (l.foldr (fun c acc ↦ acc &&& c.bits)
      (Row.bitsUniv n)).testBit s = true ↔ s < 2 ^ n ∧ ∀ c ∈ l, c.eval (Row.ofNat n s) = true := by
    intro l
    induction l with
    | nil => simp [Row.testBit_bitsUniv]
    | cons c cs ih =>
      rw [List.foldr_cons, Nat.testBit_and, Bool.and_eq_true, ih, Clause.testBit_bits]
      simp only [Bool.and_eq_true, decide_eq_true_eq, List.forall_mem_cons]
      tauto
  rw [Bool.eq_iff_iff, consistentBits, key, Bool.and_eq_true, decide_eq_true_eq,
    decide_eq_true_eq, Consistent]

/-- Every clause of the slice is a theorem about spaces in `Type u`. -/
def Valid (P : Fin n → SpaceProperty.{u}) : Prop := ∀ c ∈ D.clauses, c.Valid P

/-- The first clause, in priority order, that the row violates. -/
def firstViolated (r : Row n) : Option (Clause n) := D.clauses.find? fun c ↦ !c.eval r

/-- The base spaces, other than the top one, whose rows lie above `r`, in index order. -/
def above (r : Row n) : List (Fin m) :=
  (List.finRange m).filter fun b ↦ b != D.top && r.leB (D.baseRow b)

/-- The witness expression for a row: the top base space for the all-true row; otherwise the
left-nested tree (a disjoint sum, or a product, according to the evaluation) of `D.above r`
(or the top space, if that list is empty, which for a consistent row cannot happen when
`D.Covers`). -/
def witnessExpr (r : Row n) : Expr (Fin m) :=
  if (List.finRange n).all r then .base D.top
  else match D.above r with
    | [] => .base D.top
    | b :: bs => .nodeList b bs

/-- **The decision algorithm.** The first violated clause, if there is one, and otherwise the
witness expression. -/
def solve (r : Row n) : Outcome n m :=
  match D.firstViolated r with
  | some c => .refuted c
  | none => .witness (D.witnessExpr r)

/-- The combinatorial fact behind completeness: every consistent row is the row of its witness
expression, which is the meet of the base rows above it (or the top row). -/
def Covers : Prop := ∀ r : Row n, D.Consistent r → (D.witnessExpr r).row D.baseRow = r

/-- `D.above` on the row of the binary digits of `s`, with the base rows compared as numbers. -/
def aboveNat (s : ℕ) : List (Fin m) :=
  (List.finRange m).filter fun b ↦ b != D.top && s &&& (D.baseRow b).toNat == s

/-- `D.witnessExpr` on the row of the binary digits of `s`, through `D.aboveNat`. -/
def witnessExprNat (s : ℕ) : Expr (Fin m) :=
  if (List.finRange n).all (Row.ofNat n s) then .base D.top
  else match D.aboveNat s with
    | [] => .base D.top
    | b :: bs => .nodeList b bs

theorem witnessExprNat_eq {s : ℕ} (hs : s < 2 ^ n) :
    D.witnessExprNat s = D.witnessExpr (Row.ofNat n s) := by
  have : D.aboveNat s = D.above (Row.ofNat n s) := by
    simp only [aboveNat, above, Row.leB_ofNat hs]
  rw [witnessExprNat, witnessExpr, this]

/-- Whether the row of the witness expression of `Row.ofNat n s` is that row, computed on the
numbers of the rows. -/
def witnessCoversNat (s : ℕ) : Bool :=
  (D.witnessExprNat s).rowNat (fun b ↦ (D.baseRow b).toNat) == s

theorem witnessCoversNat_eq_true_iff {s : ℕ} (hs : s < 2 ^ n) :
    D.witnessCoversNat s = true ↔
      (D.witnessExpr (Row.ofNat n s)).row D.baseRow = Row.ofNat n s := by
  rw [witnessCoversNat, witnessExprNat_eq D hs, ← Expr.toNat_row, beq_iff_eq,
    ← Row.toNat_injective.eq_iff, Row.toNat_ofNat hs]

/-- A boolean check of `D.Covers`, by enumerating every row. Rows are enumerated as the numbers
below `2 ^ n` (`Row.ofNat`); the consistent ones are read off `D.consistentBits`, and their
witness expressions are checked on the numbers of the base rows, so that kernel evaluation is
fast. -/
def coversB : Bool :=
  allBelowNat (2 ^ n) fun s ↦ !D.consistentBits.testBit s || D.witnessCoversNat s

theorem coversB_eq_true_iff : D.coversB = true ↔ D.Covers := by
  simp only [coversB, allBelowNat_eq_true, Bool.or_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true,
    testBit_consistentBits, Covers]
  constructor
  · intro h r hr
    obtain ⟨s, hs, rfl⟩ := Row.exists_lt_ofNat_eq r
    refine (h s hs).elim (fun h' ↦ ?_) (witnessCoversNat_eq_true_iff D hs).1
    simp [hs, hr] at h'
  · intro h s hs
    by_cases hr : D.Consistent (Row.ofNat n s)
    · exact .inr ((witnessCoversNat_eq_true_iff D hs).2 (h _ hr))
    · simp [hr]

instance : Decidable D.Covers := decidable_of_iff _ D.coversB_eq_true_iff

/-- Base spaces in `Type u` realising the base rows. -/
structure Library (P : Fin n → SpaceProperty.{u}) : Type (u + 1) where
  /-- The base space with each index. -/
  space : Fin m → TopCat.{u}
  /-- Each base space realises its base row. -/
  realises : ∀ b, Realises P (space b) (D.baseRow b)

variable {D}

/-- Consistent rows are closed under meets: the models of a Horn theory form a meet
semilattice. -/
theorem Consistent.inf {r s : Row n} (hr : D.Consistent r) (hs : D.Consistent s) :
    D.Consistent (r ⊓ s) := fun c hc ↦ Clause.eval_inf (hr c hc) (hs c hc)

theorem Valid.consistent {P : Fin n → SpaceProperty.{u}} (hD : D.Valid P) {X : Type u}
    [TopologicalSpace X] {r : Row n} (h : Realises P X r) : D.Consistent r := fun c hc ↦
  (h.models_iff c).1 (hD c hc X)

theorem solve_eq_refuted_iff {r : Row n} {c : Clause n} :
    D.solve r = .refuted c ↔ D.firstViolated r = some c := by
  unfold solve
  cases D.firstViolated r <;> simp

theorem solve_eq_witness_iff {r : Row n} {e : Expr (Fin m)} :
    D.solve r = .witness e ↔ D.Consistent r ∧ D.witnessExpr r = e := by
  unfold solve
  rcases h : D.firstViolated r with _ | c
  · simp only [firstViolated, List.find?_eq_none, Bool.not_eq_true', Bool.not_eq_false] at h
    simp only [Outcome.witness.injEq, iff_and_self]
    exact fun _ c hc ↦ by simpa using h c hc
  · simp only [reduceCtorEq, false_iff, not_and]
    intro hr
    have := List.find?_some h
    simp [hr c (List.mem_of_find?_eq_some h)] at this

/-- The refutation cites the first clause, in priority order, that the row violates. -/
theorem solve_eq_refuted_iff_append {r : Row n} {c : Clause n} :
    D.solve r = .refuted c ↔ c.eval r = false ∧
      ∃ l₁ l₂, D.clauses = l₁ ++ c :: l₂ ∧ ∀ c' ∈ l₁, c'.eval r = true := by
  simp [solve_eq_refuted_iff, firstViolated, List.find?_eq_some_iff_append]

theorem solve_eq_refuted_of_not_consistent {r : Row n} (h : ¬D.Consistent r) :
    ∃ c, D.solve r = .refuted c := by
  rcases hs : D.solve r with c | e
  · exact ⟨c, rfl⟩
  · exact absurd (solve_eq_witness_iff.1 hs).1 h

/-- The clause a refutation cites is a clause of the slice that the row violates. -/
theorem mem_clauses_of_solve_eq_refuted {r : Row n} {c : Clause n}
    (h : D.solve r = .refuted c) : c ∈ D.clauses ∧ c.eval r = false :=
  (solve_eq_refuted_iff.1 h) |> fun h ↦ ⟨List.mem_of_find?_eq_some h, by
    simpa using List.find?_some h⟩

/-- **Soundness of refutations.** If every clause of the slice is a theorem, then no space
realises a row the algorithm refutes. -/
theorem not_realises_of_solve_eq_refuted {P : Fin n → SpaceProperty.{u}} (hD : D.Valid P)
    {r : Row n} {c : Clause n} (h : D.solve r = .refuted c) (X : Type u) [TopologicalSpace X] :
    ¬Realises P X r := fun hX ↦ by
  have := mem_clauses_of_solve_eq_refuted h
  simp [hD.consistent hX c this.1] at this

/-- **Correctness of witnesses.** If every property is sum-conjunctive, the base spaces realise
the base rows and `D.Covers` holds, then the space a witness expression denotes realises the
row. -/
theorem realises_of_solve_eq_witness {P : Fin n → SpaceProperty.{u}}
    (hP : ∀ i, (P i).SumConjunctive) (L : D.Library P) (hC : D.Covers) {r : Row n}
    {e : Expr (Fin m)} (h : D.solve r = .witness e) : Realises P (e.eval L.space) r := by
  obtain ⟨hr, rfl⟩ := solve_eq_witness_iff.1 h
  simpa only [hC r hr] using Expr.realises_eval hP L.realises (D.witnessExpr r)

/-- What it means for an outcome of the algorithm on the row `r` to be correct: a refutation
cites a clause of the slice that `r` violates, and no space realises `r`; a witness expression
denotes a space realising `r`. -/
def _root_.TopologyByExample.Slices.Outcome.Correct (D : SliceData n m)
    (P : Fin n → SpaceProperty.{u}) (B : Fin m → TopCat.{u}) (r : Row n) : Outcome n m → Prop
  | .refuted c => c ∈ D.clauses ∧ c.eval r = false ∧
      ∀ (X : Type u) [TopologicalSpace X], ¬Realises P X r
  | .witness e => Realises P (e.eval B) r

/-- **Correctness of the decision algorithm.** If every clause of the slice is a theorem, every
property is sum-conjunctive, the base spaces realise the base rows and `D.Covers` holds, then
the algorithm's outcome on every row is correct. -/
theorem solve_correct {P : Fin n → SpaceProperty.{u}} (hD : D.Valid P)
    (hP : ∀ i, (P i).SumConjunctive) (L : D.Library P) (hC : D.Covers) (r : Row n) :
    (D.solve r).Correct D P L.space r := by
  rcases h : D.solve r with c | e
  · exact ⟨(mem_clauses_of_solve_eq_refuted h).1, (mem_clauses_of_solve_eq_refuted h).2,
      not_realises_of_solve_eq_refuted hD h⟩
  · exact realises_of_solve_eq_witness hP L hC h

/-- **Completeness.** Under the hypotheses of `solve_correct`, a row is realised by some space
in `Type u` if and only if it satisfies every clause of the slice. -/
theorem exists_realises_iff_consistent {P : Fin n → SpaceProperty.{u}} (hD : D.Valid P)
    (hP : ∀ i, (P i).SumConjunctive) (L : D.Library P) (hC : D.Covers) (r : Row n) :
    (∃ X : TopCat.{u}, Realises P X r) ↔ D.Consistent r := by
  refine ⟨fun ⟨X, hX⟩ ↦ hD.consistent hX, fun hr ↦ ?_⟩
  exact ⟨_, realises_of_solve_eq_witness hP L hC (solve_eq_witness_iff.2 ⟨hr, rfl⟩)⟩

/-! ### Witnesses read through a combinator -/

/-- What it means for an outcome of the algorithm on the row `r` to be correct when witnesses
are read through the combinator `c`: a refutation cites a clause of the slice that `r` violates,
and no space realises `r`; a witness expression denotes, through `c`, a space realising `r`. -/
def _root_.TopologyByExample.Slices.Outcome.CorrectBy (c : Combinator) (D : SliceData n m)
    (P : Fin n → SpaceProperty.{u}) (B : Fin m → TopCat.{u}) (r : Row n) : Outcome n m → Prop
  | .refuted c' => c' ∈ D.clauses ∧ c'.eval r = false ∧
      ∀ (X : Type u) [TopologicalSpace X], ¬Realises P X r
  | .witness e => Realises P (e.evalBy c B) r

/-- Read through the disjoint sum, correctness is `Outcome.Correct`. -/
theorem _root_.TopologyByExample.Slices.Outcome.correctBy_sum_iff {D : SliceData n m}
    {P : Fin n → SpaceProperty.{u}} {B : Fin m → TopCat.{u}} {r : Row n} {o : Outcome n m} :
    o.CorrectBy .sum D P B r ↔ o.Correct D P B r := by
  cases o
  · rfl
  · simp only [Outcome.CorrectBy, Outcome.Correct]
    rw [Expr.evalBy_sum]

/-- **Correctness of witnesses**, through a combinator. If every property is conjunctive for the
combinator, the base spaces are admissible and realise the base rows and `D.Covers` holds, then
the space a witness expression denotes realises the row. -/
theorem realises_of_solve_eq_witness_by {P : Fin n → SpaceProperty.{u}} {c : Combinator}
    (hP : ∀ i, (P i).Conjunctive c) (L : D.Library P) (hA : ∀ b, c.Admissible (L.space b))
    (hC : D.Covers) {r : Row n} {e : Expr (Fin m)} (h : D.solve r = .witness e) :
    Realises P (e.evalBy c L.space) r := by
  obtain ⟨hr, rfl⟩ := solve_eq_witness_iff.1 h
  simpa only [hC r hr] using Expr.realises_evalBy hP hA L.realises (D.witnessExpr r)

/-- **Correctness of the decision algorithm**, through a combinator. If every clause of the
slice is a theorem, every property is conjunctive for the combinator, the base spaces are
admissible and realise the base rows and `D.Covers` holds, then the algorithm's outcome on every
row is correct. -/
theorem solve_correct_by {P : Fin n → SpaceProperty.{u}} {c : Combinator} (hD : D.Valid P)
    (hP : ∀ i, (P i).Conjunctive c) (L : D.Library P) (hA : ∀ b, c.Admissible (L.space b))
    (hC : D.Covers) (r : Row n) : (D.solve r).CorrectBy c D P L.space r := by
  rcases h : D.solve r with c' | e
  · exact ⟨(mem_clauses_of_solve_eq_refuted h).1, (mem_clauses_of_solve_eq_refuted h).2,
      not_realises_of_solve_eq_refuted hD h⟩
  · exact realises_of_solve_eq_witness_by hP L hA hC h

/-- **Completeness**, through a combinator. Under the hypotheses of `solve_correct_by`, a row is
realised by some space in `Type u` if and only if it satisfies every clause of the slice. -/
theorem exists_realises_iff_consistent_by {P : Fin n → SpaceProperty.{u}} {c : Combinator}
    (hD : D.Valid P) (hP : ∀ i, (P i).Conjunctive c) (L : D.Library P)
    (hA : ∀ b, c.Admissible (L.space b)) (hC : D.Covers) (r : Row n) :
    (∃ X : TopCat.{u}, Realises P X r) ↔ D.Consistent r := by
  refine ⟨fun ⟨X, hX⟩ ↦ hD.consistent hX, fun hr ↦ ?_⟩
  exact ⟨_, realises_of_solve_eq_witness_by hP L hA hC (solve_eq_witness_iff.2 ⟨hr, rfl⟩)⟩

/-! ### Products -/

/-- **Correctness of product witnesses.** If every property is product-conjunctive, the base
spaces are nonempty and realise the base rows and `D.Covers` holds, then the product a witness
expression denotes realises the row. -/
theorem realises_of_solve_eq_witness_prod {P : Fin n → SpaceProperty.{u}}
    (hP : ∀ i, (P i).ProdConjunctive) (L : D.Library P) (hne : ∀ b, Nonempty (L.space b))
    (hC : D.Covers) {r : Row n} {e : Expr (Fin m)} (h : D.solve r = .witness e) :
    Realises P (e.evalBy .prod L.space) r :=
  realises_of_solve_eq_witness_by (c := .prod) hP L hne hC h

/-- **Correctness of the decision algorithm with product witnesses.** If every clause of the
slice is a theorem, every property is product-conjunctive, the base spaces are nonempty and
realise the base rows and `D.Covers` holds, then the algorithm's outcome on every row is correct,
with witness expressions read as products. -/
theorem solve_correct_prod {P : Fin n → SpaceProperty.{u}} (hD : D.Valid P)
    (hP : ∀ i, (P i).ProdConjunctive) (L : D.Library P) (hne : ∀ b, Nonempty (L.space b))
    (hC : D.Covers) (r : Row n) : (D.solve r).CorrectBy .prod D P L.space r :=
  solve_correct_by (c := .prod) hD hP L hne hC r

/-- **Completeness with product witnesses.** Under the hypotheses of `solve_correct_prod`, a row
is realised by some space in `Type u` if and only if it satisfies every clause of the slice. -/
theorem exists_realises_iff_consistent_prod {P : Fin n → SpaceProperty.{u}} (hD : D.Valid P)
    (hP : ∀ i, (P i).ProdConjunctive) (L : D.Library P) (hne : ∀ b, Nonempty (L.space b))
    (hC : D.Covers) (r : Row n) : (∃ X : TopCat.{u}, Realises P X r) ↔ D.Consistent r :=
  exists_realises_iff_consistent_by (c := .prod) hD hP L hne hC r

/-! ### Completing a row from a few of its values -/

variable (D) in
/-- The values `cells` (pairs of a property and its value) determine the row `r`: `r` is the
only consistent row with these values. -/
def Determines (cells : List (Fin n × Bool)) (r : Row n) : Prop :=
  ∀ s : Row n, D.Consistent s → (∀ l ∈ cells, s l.1 = l.2) → s = r

variable (D) in
/-- A boolean check of `D.Determines cells r`. The consistent rows with the values `cells` are
computed as a set of rows held as a bit mask (`D.consistentBits`, `Row.bitsCells`), which must
have no element other than `r`, so that kernel evaluation is fast. -/
def determinesB (cells : List (Fin n × Bool)) (r : Row n) : Bool :=
  D.consistentBits &&& Row.bitsCells cells ||| 1 <<< r.toNat == 1 <<< r.toNat

theorem determinesB_eq_true_iff {cells : List (Fin n × Bool)} {r : Row n} :
    D.determinesB cells r = true ↔ D.Determines cells r := by
  have key (s : ℕ) : (D.consistentBits &&& Row.bitsCells cells).testBit s = true ↔
      s < 2 ^ n ∧ D.Consistent (Row.ofNat n s) ∧ ∀ l ∈ cells, Row.ofNat n s l.1 = l.2 := by
    rw [Nat.testBit_and, testBit_consistentBits, Row.testBit_bitsCells]
    simp only [Bool.and_eq_true, decide_eq_true_eq]
    tauto
  rw [determinesB, beq_iff_eq]
  constructor
  · intro h t ht hl
    have := congrArg (Nat.testBit · t.toNat) h
    simp only [Nat.testBit_or, Nat.one_shiftLeft, Nat.testBit_two_pow] at this
    by_contra hne
    have hb := (key t.toNat).2 ⟨t.toNat_lt, by simpa using ht, by simpa using hl⟩
    simp only [hb, Bool.true_or, Bool.true_eq, decide_eq_true_eq] at this
    exact hne (Row.toNat_injective this.symm)
  · intro h
    refine Nat.eq_of_testBit_eq fun j ↦ ?_
    rw [Nat.testBit_or]
    cases hj : (D.consistentBits &&& Row.bitsCells cells).testBit j
    · rfl
    · obtain ⟨hs, hc, hl⟩ := (key j).1 hj
      rw [← Row.toNat_ofNat hs, h _ hc hl]
      simp

instance (cells : List (Fin n × Bool)) (r : Row n) : Decidable (D.Determines cells r) :=
  decidable_of_iff _ determinesB_eq_true_iff

/-- A space realises the row `r` if it has the values `cells`, these determine `r` and the
clauses of the slice are theorems. -/
theorem realises_of_determines {P : Fin n → SpaceProperty.{u}} (hD : D.Valid P)
    {X : Type u} [TopologicalSpace X] {cells : List (Fin n × Bool)} {r : Row n}
    (hX : cells.Forall fun l ↦ (P l.1).Holds X ↔ l.2 = true) (hr : D.Determines cells r) :
    Realises P X r := by
  have hs := realises_rowOf P X
  refine hr _ (hD.consistent hs) (fun l hl ↦ ?_) ▸ hs
  rw [Bool.eq_iff_iff, ← hs, List.forall_iff_forall_mem.1 hX l hl]

end SliceData

end TopologyByExample.Slices
