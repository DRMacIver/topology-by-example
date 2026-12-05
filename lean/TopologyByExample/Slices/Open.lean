/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Fintype.Pi
public import Mathlib.Data.Set.Card
public import TopologyByExample.Slices.Horn

/-!
# Slices with open rows

Some slices have consistent rows whose realisability is not known: no clause of the slice rules
them out, and no space realising them is known. A row of this kind cannot be the meet of the
rows of base spaces (otherwise the sum of those spaces would realise it), so the completeness
argument of `TopologyByExample.Slices.Horn` does not apply to it. This file extends the
decision algorithm to slices that *set aside* a list `O` of such rows, and proves it correct on
every row and complete on every row outside `O`.

## Main definitions

* `TopologyByExample.Slices.OpenOutcome n m`: the outcomes of the extended algorithm: a violated
  clause, a witness expression, or `open`.
* `TopologyByExample.Slices.SliceData.solveExcept`: the extended algorithm. It runs
  `SliceData.solve` and answers `open` instead of a witness when the row is set aside.
* `TopologyByExample.Slices.SliceData.CoversExcept`: the finite fact that makes the algorithm
  complete outside `O`: every consistent row not in `O` is the row of its witness expression.
  It is decidable, so for a concrete slice `by decide` proves it.
* `TopologyByExample.Slices.OpenOutcome.Correct`: what a correct outcome is. An `open` answer is
  correct when the row is set aside and consistent: it claims nothing either way.
* `TopologyByExample.Slices.SliceData.ConsistentExtensions`: `O` lists exactly the consistent
  rows that extend a partial assignment `cells`. This ties the set-aside rows to the open
  problem they come from, stated as a partial assignment of properties (decidable).
* `TopologyByExample.Slices.OutcomeCode` and `TopologyByExample.Slices.OpenOutcome.code`: a
  compact summary of an outcome (the index of the clause, or the indices of the summands, or
  `open`), for comparing the algorithm with another implementation over many rows.

## Main statements

* `TopologyByExample.Slices.SliceData.solveExcept_correct`: correctness on every row.
* `TopologyByExample.Slices.SliceData.exists_realises_iff_consistent_of_not_mem`: completeness on
  every row that is not set aside.
* `TopologyByExample.Slices.SliceData.exists_realises_iff_consistent_of_open`: completeness on
  every row, given spaces realising the set-aside rows (as, for example, under an extra axiom).
* `TopologyByExample.Slices.SliceData.exists_mem_realises_iff`: some set-aside row is realised if
  and only if some space has the partial assignment the set-aside rows extend.
* `TopologyByExample.Slices.SliceData.ncard_mem_Icc`: the number of realisable rows lies between
  the number of consistent rows outside `O` and the number of consistent rows.
* `TopologyByExample.Slices.SliceData.ncard_setOf_realises_by`,
  `TopologyByExample.Slices.SliceData.ncard_setOf_realises_prod`: for a slice with no open rows,
  the number of realised rows is the number of consistent rows, with witnesses read through any
  combinator, or as products.
* `TopologyByExample.Slices.Row.card_filter_eq_length`: counting rows with a property, as a
  `Finset` cardinality, is the same as counting them in the list `Row.all n`, which kernel
  evaluation does quickly.

## Performance

The boolean checks enumerate the rows as the binary digits of the numbers below `2 ^ n`
(`Row.ofNat`) and read the consistent ones off a set of rows held as a bit mask
(`SliceData.consistentBits`), so that for a slice with eleven properties (2048 rows) kernel
evaluation proves `CoversExcept`, `ConsistentExtensions` or a count of consistent rows
(`SliceData.length_filter_consistent`) in well under a second. `Row.all_eq_map_ofNat` and
`SliceData.map_code_solveExcept_all` bring the same representation to checks over
`Row.all n`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.Slices

universe u

variable {n m : ℕ}

/-! ### Rows -/

namespace Row

/-- Whether `r` is one of the rows `O`, as a boolean computed through `Row.toList` (fast under
kernel evaluation). -/
def memB (O : List (Row n)) (r : Row n) : Bool := O.any fun s ↦ s.toList == r.toList

@[simp]
theorem memB_eq_true {O : List (Row n)} {r : Row n} : memB O r = true ↔ r ∈ O := by
  simp only [memB, List.any_eq_true, beq_iff_eq, Row.toList_inj]
  exact ⟨fun ⟨s, hs, h⟩ ↦ h ▸ hs, fun h ↦ ⟨r, h, rfl⟩⟩

theorem memB_eq_false {O : List (Row n)} {r : Row n} : memB O r = false ↔ r ∉ O := by
  simp [← memB_eq_true]

/-- The row `r` extends the partial assignment `cells` (pairs of a property and its value). -/
def Extends (r : Row n) (cells : List (Fin n × Bool)) : Prop := ∀ l ∈ cells, r l.1 = l.2

instance (r : Row n) (cells : List (Fin n × Bool)) : Decidable (r.Extends cells) :=
  inferInstanceAs (Decidable (∀ _ ∈ _, _))

theorem nodup_all : ∀ n, (all n).Nodup
  | 0 => List.nodup_singleton _
  | n + 1 => by
    rw [all, List.nodup_flatMap]
    refine ⟨fun r _ ↦ ?_, (nodup_all n).pairwise_of_forall_ne fun r _ s _ hne ↦ ?_⟩
    · simp only [List.nodup_cons, List.mem_singleton, List.not_mem_nil, not_false_eq_true,
        List.nodup_nil, and_true]
      exact fun h ↦ by simpa using congrFun h 0
    · have h (a b : Bool) : Fin.cons a r ≠ (Fin.cons b s : Row (n + 1)) := fun h ↦
        hne (Fin.cons_injective2 h).2
      simp only [Function.onFun, List.disjoint_cons_left, List.mem_cons, List.not_mem_nil,
        or_false, List.disjoint_nil_left, and_true]
      exact ⟨not_or.2 ⟨h _ _, h _ _⟩, not_or.2 ⟨h _ _, h _ _⟩⟩

/-- The number of rows with a property, as the length of a filter of `Row.all n`. Kernel
evaluation computes the right-hand side much faster than the cardinality of a `Finset` of
functions. -/
theorem card_filter_eq_length (p : Row n → Prop) [DecidablePred p] :
    (Finset.univ.filter p).card = ((all n).filter fun r ↦ decide (p r)).length := by
  have : Finset.univ.filter p = ((all n).filter fun r ↦ decide (p r)).toFinset := by
    ext r
    simp [mem_all]
  rw [this, List.toFinset_card_of_nodup ((nodup_all n).filter _)]

/-- The number of rows with a property, counted over the numbers below `2 ^ n`, read as bit masks
(`Row.ofNat`): kernel evaluation computes the right-hand side much faster than the left. -/
theorem length_filter_all (p : Row n → Bool) :
    ((all n).filter p).length = countBelowNat (2 ^ n) fun s ↦ p (ofNat n s) := by
  have h := card_filter_eq_length fun r ↦ p r = true
  simp only [Bool.decide_eq_true] at h
  rw [← h, countBelowNat_eq_card]
  symm
  refine Finset.card_bij (fun s _ ↦ ofNat n s) (fun s hs ↦ ?_) (fun s hs t ht hst ↦ ?_)
    (fun r hr ↦ ?_)
  · simpa using (Finset.mem_filter.1 hs).2
  · rw [← toNat_ofNat (Finset.mem_range.1 (Finset.mem_filter.1 hs).1),
      ← toNat_ofNat (Finset.mem_range.1 (Finset.mem_filter.1 ht).1), hst]
  · exact ⟨r.toNat, by simpa using ⟨r.toNat_lt, (Finset.mem_filter.1 hr).2⟩, ofNat_toNat r⟩

/-- `Fin.cons` of a value and the row of the binary digits of `s` is the row of the binary
digits of `Nat.bit b s`. -/
theorem cons_ofNat (b : Bool) (s : ℕ) :
    (Fin.cons b (ofNat n s) : Row (n + 1)) = ofNat (n + 1) (Nat.bit b s) := by
  funext i
  refine Fin.cases ?_ (fun j ↦ ?_) i
  · simp [ofNat]
  · simp [ofNat, Nat.testBit_bit_succ]

/-- The numbers below `2 * k`, listed as the pairs `2 * s`, `2 * s + 1` for `s < k`. -/
private theorem range_two_mul (k : ℕ) :
    List.range (2 * k) = (List.range k).flatMap fun s ↦ [Nat.bit false s, Nat.bit true s] := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [show 2 * (k + 1) = 2 * k + 1 + 1 by omega, List.range_succ, List.range_succ, ih,
      List.range_succ, List.flatMap_append, List.append_assoc]
    simp [Nat.bit_val]

/-- `Row.all n` lists the rows of the binary digits of the numbers below `2 ^ n`, in order. -/
theorem all_eq_map_ofNat : ∀ n, all n = (List.range (2 ^ n)).map (ofNat n)
  | 0 => by
    simp only [all, pow_zero, List.range_one, List.map_cons, List.map_nil, List.cons.injEq,
      and_true]
    exact funext fun i ↦ i.elim0
  | n + 1 => by
    rw [all, all_eq_map_ofNat n, pow_succ', range_two_mul, List.flatMap_map, List.map_flatMap]
    simp [cons_ofNat]

/-- A list of pairs whose first components are the rows of `Row.all n`, compared through the
numbers of the rows. -/
theorem map_toList_fst_eq_map_toList_all {α : Type} {l : List (Row n × α)}
    (h : l.map (·.1.toNat) = List.range (2 ^ n)) :
    l.map (·.1.toList) = (all n).map toList := by
  have : l.map (·.1) = all n := by
    rw [all_eq_map_ofNat]
    apply List.map_injective_iff.2 toNat_injective
    rw [List.map_map, List.map_map]
    refine h.trans ?_
    rw [List.map_congr_left (f := toNat ∘ ofNat n) (g := id)
      fun s hs ↦ toNat_ofNat (List.mem_range.1 hs), List.map_id]
  rw [← this, List.map_map]
  rfl

end Row

namespace SliceData

variable (D : SliceData n m)

/-- The number of consistent rows, read off `D.consistentBits`. -/
theorem length_filter_consistent :
    ((Row.all n).filter fun r ↦ decide (D.Consistent r)).length =
      countBelowNat (2 ^ n) D.consistentBits.testBit := by
  rw [Row.length_filter_all]
  exact countBelowNat_congr fun s hs ↦ by simp [testBit_consistentBits, hs]

/-- The number of consistent rows that are not in `O`, read off `D.consistentBits`. -/
theorem length_filter_consistent_not_memB (O : List (Row n)) :
    ((Row.all n).filter fun r ↦ decide (D.Consistent r) && !Row.memB O r).length =
      countBelowNat (2 ^ n) fun s ↦ D.consistentBits.testBit s && !Row.memB O (Row.ofNat n s) := by
  rw [Row.length_filter_all]
  exact countBelowNat_congr fun s hs ↦ by simp [testBit_consistentBits, hs]

end SliceData

/-! ### Outcomes -/

/-- The outcome of the decision algorithm on a row, when some rows are set aside as open: a
violated clause, an expression for a space built from the base spaces, or `open`. -/
inductive OpenOutcome (n m : ℕ) : Type where
  /-- The row violates this clause. -/
  | refuted (c : Clause n) : OpenOutcome n m
  /-- The row is realised by the space this expression denotes. -/
  | witness (e : Expr (Fin m)) : OpenOutcome n m
  /-- The row is set aside: whether some space realises it is not settled. -/
  | «open» : OpenOutcome n m
  deriving DecidableEq, Repr

/-- An outcome of `SliceData.solve`, as an outcome with set-aside rows. -/
def Outcome.toOpen : Outcome n m → OpenOutcome n m
  | .refuted c => .refuted c
  | .witness e => .witness e

/-- The leaves of an expression: its base spaces, from left to right. -/
def Expr.leaves {ι : Type} : Expr ι → List ι
  | .base i => [i]
  | .node e f => e.leaves ++ f.leaves

/-- A compact summary of an outcome: the index of the refuting clause, the indices of the base
spaces of the witness (from left to right), or `open`. Used to compare the algorithm with another
implementation on many rows with a small table. -/
inductive OutcomeCode : Type where
  /-- Refuted by the clause with this index (in priority order). -/
  | refuted (i : ℕ) : OutcomeCode
  /-- Witnessed by the combination (sum or product) of the base spaces with these indices, from
  left to right. -/
  | witness (bs : List ℕ) : OutcomeCode
  /-- Set aside as open. -/
  | «open» : OutcomeCode
  deriving DecidableEq, Repr

/-- The summary of an outcome, with refuting clauses numbered by their position in
`D.clauses`. -/
def OpenOutcome.code (D : SliceData n m) : OpenOutcome n m → OutcomeCode
  | .refuted c => .refuted (D.clauses.idxOf c)
  | .witness e => .witness (e.leaves.map Fin.val)
  | .open => .open

namespace SliceData

variable (D : SliceData n m)

/-! ### The algorithm -/

/-- **The decision algorithm with set-aside rows.** The first violated clause, if there is one;
otherwise `open` if the row is one of `O`, and the witness expression if it is not. -/
def solveExcept (O : List (Row n)) (r : Row n) : OpenOutcome n m :=
  match D.solve r with
  | .refuted c => .refuted c
  | .witness e => if Row.memB O r then .open else .witness e

/-- `D.solve` on the row of the binary digits of `s`, with clauses checked against masks and the
witness expression computed by `D.witnessExprNat`. -/
def solveNat (s : ℕ) : Outcome n m :=
  match D.clauses.find? fun c ↦ !c.evalNat s with
  | some c => .refuted c
  | none => .witness (D.witnessExprNat s)

theorem solveNat_eq {s : ℕ} (hs : s < 2 ^ n) : D.solveNat s = D.solve (Row.ofNat n s) := by
  simp only [solveNat, solve, firstViolated, Clause.evalNat_eq, D.witnessExprNat_eq hs]
  rfl

/-- `D.solveExcept O` on the row of the binary digits of `s`, through `D.solveNat`. -/
def solveExceptNat (O : List (Row n)) (s : ℕ) : OpenOutcome n m :=
  match D.solveNat s with
  | .refuted c => .refuted c
  | .witness e => if Row.memB O (Row.ofNat n s) then .open else .witness e

theorem solveExceptNat_eq {O : List (Row n)} {s : ℕ} (hs : s < 2 ^ n) :
    D.solveExceptNat O s = D.solveExcept O (Row.ofNat n s) := by
  rw [solveExceptNat, solveExcept, D.solveNat_eq hs]

/-- The codes of the outcomes of `D.solveExcept O` on every row, computed through
`D.solveExceptNat`: kernel evaluation computes the right-hand side much faster. -/
theorem map_code_solveExcept_all (O : List (Row n)) :
    (Row.all n).map (fun r ↦ (D.solveExcept O r).code D) =
      (List.range (2 ^ n)).map fun s ↦ (D.solveExceptNat O s).code D := by
  rw [Row.all_eq_map_ofNat, List.map_map]
  exact List.map_congr_left fun s hs ↦ by
    simp [D.solveExceptNat_eq (List.mem_range.1 hs)]

/-- The combinatorial fact behind completeness outside `O`: every consistent row that is not set
aside is the row of its witness expression. -/
def CoversExcept (O : List (Row n)) : Prop :=
  ∀ r : Row n, D.Consistent r → r ∉ O → (D.witnessExpr r).row D.baseRow = r

/-- A boolean check of `D.CoversExcept O`, by enumerating every row, as `SliceData.coversB`
does. -/
def coversExceptB (O : List (Row n)) : Bool :=
  allBelowNat (2 ^ n) fun s ↦ !D.consistentBits.testBit s || D.witnessCoversNat s ||
    Row.memB O (Row.ofNat n s)

theorem coversExceptB_eq_true_iff {O : List (Row n)} :
    D.coversExceptB O = true ↔ D.CoversExcept O := by
  simp only [coversExceptB, allBelowNat_eq_true, Bool.or_eq_true, Bool.not_eq_eq_eq_not,
    Bool.not_true, testBit_consistentBits, Row.memB_eq_true, CoversExcept]
  constructor
  · intro h r hr hO
    obtain ⟨s, hs, rfl⟩ := Row.exists_lt_ofNat_eq r
    rcases h s hs with (h | h) | h
    · simp [hs, hr] at h
    · exact (D.witnessCoversNat_eq_true_iff hs).1 h
    · exact absurd h hO
  · intro h s hs
    by_cases hr : D.Consistent (Row.ofNat n s)
    · by_cases hO : Row.ofNat n s ∈ O
      exacts [.inr hO, .inl (.inr ((D.witnessCoversNat_eq_true_iff hs).2 (h _ hr hO)))]
    · exact .inl (.inl (by simp [hr]))

instance (O : List (Row n)) : Decidable (D.CoversExcept O) :=
  decidable_of_iff _ D.coversExceptB_eq_true_iff

/-- With no rows set aside, `CoversExcept` is `Covers`. -/
theorem coversExcept_nil_iff : D.CoversExcept [] ↔ D.Covers := by
  simp [CoversExcept, Covers]

/-- `O` lists exactly the consistent rows that extend the partial assignment `cells`. -/
def ConsistentExtensions (cells : List (Fin n × Bool)) (O : List (Row n)) : Prop :=
  ∀ r : Row n, r ∈ O ↔ D.Consistent r ∧ r.Extends cells

/-- A boolean check of `D.ConsistentExtensions cells O`: every row of `O` is consistent and
extends `cells`, and every row that is consistent and extends `cells`, enumerated as the numbers
below `2 ^ n` and read off a set of rows held as a bit mask (`SliceData.consistentBits`,
`Row.bitsCells`), is in `O`. -/
def consistentExtensionsB (cells : List (Fin n × Bool)) (O : List (Row n)) : Bool :=
  O.all (fun r ↦ decide (D.Consistent r) && decide (r.Extends cells)) &&
    allBelowNat (2 ^ n) fun s ↦
      !(D.consistentBits &&& Row.bitsCells cells).testBit s || Row.memB O (Row.ofNat n s)

theorem consistentExtensionsB_eq_true_iff {cells : List (Fin n × Bool)} {O : List (Row n)} :
    D.consistentExtensionsB cells O = true ↔ D.ConsistentExtensions cells O := by
  have key (s : ℕ) : (D.consistentBits &&& Row.bitsCells cells).testBit s = true ↔
      s < 2 ^ n ∧ D.Consistent (Row.ofNat n s) ∧ (Row.ofNat n s).Extends cells := by
    rw [Nat.testBit_and, testBit_consistentBits, Row.testBit_bitsCells]
    simp only [Bool.and_eq_true, decide_eq_true_eq, Row.Extends]
    tauto
  simp only [consistentExtensionsB, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq,
    allBelowNat_eq_true, Bool.or_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true,
    Row.memB_eq_true, ConsistentExtensions]
  constructor
  · rintro ⟨h₁, h₂⟩ r
    refine ⟨h₁ r, fun ⟨hc, he⟩ ↦ ?_⟩
    obtain ⟨s, hs, rfl⟩ := Row.exists_lt_ofNat_eq r
    refine (h₂ s hs).resolve_left fun h ↦ ?_
    simpa [h] using (key s).2 ⟨hs, hc, he⟩
  · intro h
    refine ⟨fun r hr ↦ (h r).1 hr, fun s hs ↦ ?_⟩
    by_cases hb : (D.consistentBits &&& Row.bitsCells cells).testBit s = true
    · obtain ⟨-, hc, he⟩ := (key s).1 hb
      exact .inr ((h _).2 ⟨hc, he⟩)
    · exact .inl (by simpa using hb)

instance (cells : List (Fin n × Bool)) (O : List (Row n)) :
    Decidable (D.ConsistentExtensions cells O) :=
  decidable_of_iff _ D.consistentExtensionsB_eq_true_iff

/-- What it means for an outcome of the algorithm with set-aside rows `O` on the row `r` to be
correct: a refutation cites a clause of the slice that `r` violates, and no space realises `r`;
a witness expression denotes a space realising `r`; and `open` is returned only for a consistent
row that is set aside. -/
def _root_.TopologyByExample.Slices.OpenOutcome.Correct (D : SliceData n m) (O : List (Row n))
    (P : Fin n → SpaceProperty.{u}) (B : Fin m → TopCat.{u}) (r : Row n) :
    OpenOutcome n m → Prop
  | .refuted c => c ∈ D.clauses ∧ c.eval r = false ∧
      ∀ (X : Type u) [TopologicalSpace X], ¬Realises P X r
  | .witness e => Realises P (e.eval B) r
  | .open => r ∈ O ∧ D.Consistent r

variable {D}

/-! ### Characterising the outcomes -/

theorem solveExcept_eq_refuted_iff {O : List (Row n)} {r : Row n} {c : Clause n} :
    D.solveExcept O r = .refuted c ↔ D.solve r = .refuted c := by
  unfold solveExcept
  rcases D.solve r with c' | e
  · simp
  · cases Row.memB O r <;> simp

theorem solveExcept_eq_witness_iff {O : List (Row n)} {r : Row n} {e : Expr (Fin m)} :
    D.solveExcept O r = .witness e ↔ D.solve r = .witness e ∧ r ∉ O := by
  unfold solveExcept
  rcases D.solve r with c | e'
  · simp
  · rcases h : Row.memB O r
    · simp [Row.memB_eq_false.1 h]
    · simp [Row.memB_eq_true.1 h]

theorem solveExcept_eq_open_iff {O : List (Row n)} {r : Row n} :
    D.solveExcept O r = .open ↔ r ∈ O ∧ D.Consistent r := by
  unfold solveExcept
  rcases h : D.solve r with c | e
  · obtain ⟨c', hc'⟩ : ∃ c', D.solve r = .refuted c' := ⟨c, h⟩
    have := mem_clauses_of_solve_eq_refuted hc'
    simp only [reduceCtorEq, false_iff, not_and]
    exact fun _ hr ↦ by simp [hr c' this.1] at this
  · have hr := (solve_eq_witness_iff.1 h).1
    rcases hO : Row.memB O r
    · simp [Row.memB_eq_false.1 hO]
    · simp [Row.memB_eq_true.1 hO, hr]

/-- On a row that is not set aside, the algorithm agrees with `SliceData.solve`. -/
theorem solveExcept_of_not_mem {O : List (Row n)} {r : Row n} (hr : r ∉ O) :
    D.solveExcept O r = (D.solve r).toOpen := by
  unfold solveExcept
  rcases D.solve r with c | e
  · rfl
  · simp [Row.memB_eq_false.2 hr, Outcome.toOpen]

/-- With no rows set aside, the algorithm is `SliceData.solve`. -/
theorem solveExcept_nil (r : Row n) : D.solveExcept [] r = (D.solve r).toOpen :=
  solveExcept_of_not_mem List.not_mem_nil

/-! ### Correctness and completeness -/

/-- **Soundness of refutations.** If every clause of the slice is a theorem, then no space
realises a row the algorithm refutes. -/
theorem not_realises_of_solveExcept_eq_refuted {P : Fin n → SpaceProperty.{u}} (hD : D.Valid P)
    {O : List (Row n)} {r : Row n} {c : Clause n} (h : D.solveExcept O r = .refuted c)
    (X : Type u) [TopologicalSpace X] : ¬Realises P X r :=
  not_realises_of_solve_eq_refuted hD (solveExcept_eq_refuted_iff.1 h) X

/-- A refutation cites a clause of the slice that the row violates. -/
theorem mem_clauses_of_solveExcept_eq_refuted {O : List (Row n)} {r : Row n} {c : Clause n}
    (h : D.solveExcept O r = .refuted c) : c ∈ D.clauses ∧ c.eval r = false :=
  mem_clauses_of_solve_eq_refuted (solveExcept_eq_refuted_iff.1 h)

/-- **Correctness of witnesses.** If every property is sum-conjunctive, the base spaces realise
the base rows and `D.CoversExcept O` holds, then the space a witness expression denotes realises
the row. -/
theorem realises_of_solveExcept_eq_witness {P : Fin n → SpaceProperty.{u}}
    (hP : ∀ i, (P i).SumConjunctive) (L : D.Library P) {O : List (Row n)}
    (hC : D.CoversExcept O) {r : Row n} {e : Expr (Fin m)}
    (h : D.solveExcept O r = .witness e) : Realises P (e.eval L.space) r := by
  obtain ⟨hs, hO⟩ := solveExcept_eq_witness_iff.1 h
  obtain ⟨hr, rfl⟩ := solve_eq_witness_iff.1 hs
  simpa only [hC r hr hO] using Expr.realises_eval hP L.realises (D.witnessExpr r)

/-- **Correctness of the decision algorithm with set-aside rows.** If every clause of the slice
is a theorem, every property is sum-conjunctive, the base spaces realise the base rows and
`D.CoversExcept O` holds, then the algorithm's outcome on every row is correct. -/
theorem solveExcept_correct {P : Fin n → SpaceProperty.{u}} (hD : D.Valid P)
    (hP : ∀ i, (P i).SumConjunctive) (L : D.Library P) {O : List (Row n)}
    (hC : D.CoversExcept O) (r : Row n) : (D.solveExcept O r).Correct D O P L.space r := by
  rcases h : D.solveExcept O r with c | e | _
  · exact ⟨(mem_clauses_of_solveExcept_eq_refuted h).1,
      (mem_clauses_of_solveExcept_eq_refuted h).2, not_realises_of_solveExcept_eq_refuted hD h⟩
  · exact realises_of_solveExcept_eq_witness hP L hC h
  · exact solveExcept_eq_open_iff.1 h

/-- **Completeness outside the set-aside rows.** Under the hypotheses of `solveExcept_correct`, a
row that is not set aside is realised by some space in `Type u` if and only if it satisfies
every clause of the slice. -/
theorem exists_realises_iff_consistent_of_not_mem {P : Fin n → SpaceProperty.{u}}
    (hD : D.Valid P) (hP : ∀ i, (P i).SumConjunctive) (L : D.Library P) {O : List (Row n)}
    (hC : D.CoversExcept O) {r : Row n} (hr : r ∉ O) :
    (∃ X : TopCat.{u}, Realises P X r) ↔ D.Consistent r := by
  refine ⟨fun ⟨X, hX⟩ ↦ hD.consistent hX, fun hc ↦ ?_⟩
  exact ⟨_, realises_of_solveExcept_eq_witness hP L hC
    (solveExcept_eq_witness_iff.2 ⟨solve_eq_witness_iff.2 ⟨hc, rfl⟩, hr⟩)⟩

/-- **Completeness, given the set-aside rows.** If, besides the hypotheses of
`solveExcept_correct`, every set-aside row is realised by some space, then a row is realised by
some space if and only if it satisfies every clause of the slice. -/
theorem exists_realises_iff_consistent_of_open {P : Fin n → SpaceProperty.{u}}
    (hD : D.Valid P) (hP : ∀ i, (P i).SumConjunctive) (L : D.Library P) {O : List (Row n)}
    (hC : D.CoversExcept O) (hO : ∀ r ∈ O, ∃ X : TopCat.{u}, Realises P X r) (r : Row n) :
    (∃ X : TopCat.{u}, Realises P X r) ↔ D.Consistent r := by
  by_cases hr : r ∈ O
  · exact ⟨fun ⟨X, hX⟩ ↦ hD.consistent hX, fun _ ↦ hO r hr⟩
  · exact exists_realises_iff_consistent_of_not_mem hD hP L hC hr

/-- A space has the partial assignment `cells` exactly when its row extends `cells`. -/
theorem _root_.TopologyByExample.Slices.Realises.extends_iff {P : Fin n → SpaceProperty.{u}}
    {X : Type u} [TopologicalSpace X] {r : Row n} (h : Realises P X r)
    (cells : List (Fin n × Bool)) :
    r.Extends cells ↔ cells.Forall fun l ↦ (P l.1).Holds X ↔ l.2 = true := by
  rw [List.forall_iff_forall_mem]
  refine forall₂_congr fun l _ ↦ ?_
  rw [h l.1]
  cases r l.1 <;> cases l.2 <;> simp

/-- **The set-aside rows as a question about spaces.** If the clauses are theorems and `O` lists
exactly the consistent rows extending the partial assignment `cells`, then some set-aside row is
realised by a space if and only if some space has the values `cells`. -/
theorem exists_mem_realises_iff {P : Fin n → SpaceProperty.{u}} (hD : D.Valid P)
    {cells : List (Fin n × Bool)} {O : List (Row n)} (hO : D.ConsistentExtensions cells O) :
    (∃ r ∈ O, ∃ X : TopCat.{u}, Realises P X r) ↔
      ∃ X : TopCat.{u}, cells.Forall fun l ↦ (P l.1).Holds X ↔ l.2 = true := by
  constructor
  · rintro ⟨r, hr, X, hX⟩
    exact ⟨X, (hX.extends_iff cells).1 ((hO r).1 hr).2⟩
  · rintro ⟨X, hX⟩
    have hs := realises_rowOf P X
    exact ⟨_, (hO _).2 ⟨hD.consistent hs, (hs.extends_iff cells).2 hX⟩, X, hs⟩

/-! ### Counting realisable rows -/

/-- If a set `S` of rows contains every consistent row outside `O` and only consistent rows (as
the set of rows realised by spaces does, by completeness outside `O` and validity), then its
size lies between the number of consistent rows outside `O` and the number of consistent rows,
both counted in `Row.all n`. -/
theorem ncard_mem_Icc {O : List (Row n)} {S : Set (Row n)}
    (h₁ : ∀ r, D.Consistent r → r ∉ O → r ∈ S) (h₂ : ∀ r ∈ S, D.Consistent r) :
    S.ncard ∈ Set.Icc ((Row.all n).filter fun r ↦ decide (D.Consistent r) && !Row.memB O r).length
      ((Row.all n).filter fun r ↦ decide (D.Consistent r)).length := by
  have e₁ : ((Row.all n).filter fun r ↦ decide (D.Consistent r) && !Row.memB O r).length =
      (Finset.univ.filter fun r ↦ D.Consistent r ∧ r ∉ O).card := by
    rw [Row.card_filter_eq_length]
    congr 1
    exact List.filter_congr fun r _ ↦ by
      by_cases h : r ∈ O <;> simp [h, Row.memB_eq_false.2, Row.memB_eq_true.2]
  have e₂ : ((Row.all n).filter fun r ↦ decide (D.Consistent r)).length =
      (Finset.univ.filter fun r ↦ D.Consistent r).card := (Row.card_filter_eq_length _).symm
  rw [e₁, e₂, ← Set.ncard_coe_finset, ← Set.ncard_coe_finset]
  simp only [Finset.coe_filter, Finset.mem_univ, true_and]
  exact ⟨Set.ncard_le_ncard (fun r ⟨hr, hO⟩ ↦ h₁ r hr hO) (Set.toFinite S),
    Set.ncard_le_ncard (fun r hr ↦ h₂ r hr) (Set.toFinite _)⟩

/-- The number of rows realised by spaces in `Type u` lies between the number of consistent rows
outside `O` and the number of consistent rows, under the hypotheses of `solveExcept_correct`. -/
theorem ncard_setOf_realises_mem_Icc {P : Fin n → SpaceProperty.{u}} (hD : D.Valid P)
    (hP : ∀ i, (P i).SumConjunctive) (L : D.Library P) {O : List (Row n)}
    (hC : D.CoversExcept O) :
    {r : Row n | ∃ X : TopCat.{u}, Realises P X r}.ncard ∈
      Set.Icc ((Row.all n).filter fun r ↦ decide (D.Consistent r) && !Row.memB O r).length
        ((Row.all n).filter fun r ↦ decide (D.Consistent r)).length :=
  ncard_mem_Icc (fun _ hr hO ↦ (exists_realises_iff_consistent_of_not_mem hD hP L hC hO).2 hr)
    fun _ ⟨_, hX⟩ ↦ hD.consistent hX

/-- **The number of realised rows**, through a combinator. Under the hypotheses of
`solve_correct_by`, the number of rows realised by spaces in `Type u` is the number of
consistent rows, counted in `Row.all n` (which kernel evaluation computes quickly). -/
theorem ncard_setOf_realises_by {P : Fin n → SpaceProperty.{u}} {c : Combinator}
    (hD : D.Valid P) (hP : ∀ i, (P i).Conjunctive c) (L : D.Library P)
    (hA : ∀ b, c.Admissible (L.space b)) (hC : D.Covers) :
    {r : Row n | ∃ X : TopCat.{u}, Realises P X r}.ncard =
      ((Row.all n).filter fun r ↦ decide (D.Consistent r)).length := by
  have : {r : Row n | ∃ X : TopCat.{u}, Realises P X r} =
      ↑(Finset.univ.filter fun r : Row n ↦ D.Consistent r) := by
    ext r
    simp [exists_realises_iff_consistent_by hD hP L hA hC]
  rw [this, Set.ncard_coe_finset, Row.card_filter_eq_length]

/-- **The number of realised rows, with product witnesses.** Under the hypotheses of
`solve_correct_prod`, the number of rows realised by spaces in `Type u` is the number of
consistent rows. -/
theorem ncard_setOf_realises_prod {P : Fin n → SpaceProperty.{u}} (hD : D.Valid P)
    (hP : ∀ i, (P i).ProdConjunctive) (L : D.Library P) (hne : ∀ b, Nonempty (L.space b))
    (hC : D.Covers) :
    {r : Row n | ∃ X : TopCat.{u}, Realises P X r}.ncard =
      ((Row.all n).filter fun r ↦ decide (D.Consistent r)).length :=
  ncard_setOf_realises_by (c := .prod) hD hP L hne hC

end SliceData

end TopologyByExample.Slices
