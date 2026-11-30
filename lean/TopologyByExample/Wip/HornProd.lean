/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Open

/-!
# Horn slices witnessed by products

The decision algorithm of `TopologyByExample.Slices.Horn` combines base spaces by the disjoint
sum. Some properties are destroyed by sums (no disjoint sum of two nonempty spaces is connected),
but are *product-conjunctive*: for nonempty `X` and `Y`, the product `X × Y` has the property
exactly when both factors do. For a slice of such properties the realised rows are again closed
under meets (a product of nonempty spaces realises the meet of the rows of its factors), so the
same clauses, the same base rows, the same algorithm `SliceData.solve` and the same decidable
side condition `SliceData.Covers` apply, with the binary node of a witness expression read as a
product instead of a sum.

This file makes that precise for any *combinator* (the operation that interprets the binary node
of an expression), and specialises it to products.

## Main definitions

* `TopologyByExample.Slices.SpaceProperty.ProdConjunctive`: the property holds of `X × Y`, for
  nonempty `X` and `Y`, exactly when it holds of both.
* `TopologyByExample.Slices.Combinator`: the operations that combine base spaces, the disjoint
  sum and the binary product; `Combinator.apply` applies one to two spaces,
  `Combinator.Admissible` says which spaces it may be applied to (any space for the sum, nonempty
  spaces for the product) and `SpaceProperty.Conjunctive` says that a property is conjunctive for
  it.
* `TopologyByExample.Slices.Expr.evalBy`: the space an expression denotes when its binary node is
  read as a given combinator. Reading it as the sum gives `Expr.eval` (`Expr.evalBy_sum`).
* `TopologyByExample.Slices.Outcome.CorrectBy`: correctness of an outcome of the algorithm, with
  witnesses read through a combinator. For the sum it is `Outcome.Correct`
  (`Outcome.correctBy_sum_iff`).

## Main statements

* `TopologyByExample.Slices.Realises.prod`: a product of nonempty spaces realises the meet of the
  rows of its factors, if every property is product-conjunctive.
* `TopologyByExample.Slices.Expr.nonempty_evalBy_prod`: a product of nonempty base spaces is
  nonempty.
* `TopologyByExample.Slices.Expr.realises_evalBy`: if every property is conjunctive for the
  combinator and every base space is admissible and realises its base row, an expression denotes
  a space realising the row the transfer theorems give it.
* `TopologyByExample.Slices.SliceData.realises_of_solve_eq_witness_prod`,
  `TopologyByExample.Slices.SliceData.solve_correct_prod`,
  `TopologyByExample.Slices.SliceData.exists_realises_iff_consistent_prod`,
  `TopologyByExample.Slices.SliceData.ncard_setOf_realises_prod`: correctness of witnesses,
  correctness of the algorithm, completeness and the number of realised rows, for a slice of
  product-conjunctive properties with nonempty base spaces. Each is the instance for the product
  of the corresponding `…_by` theorem for any combinator, whose instance for the sum is the
  theorem of the same name, without suffix, in `TopologyByExample.Slices.Horn`.
  Refutations do not depend on the combinator: `SliceData.not_realises_of_solve_eq_refuted`
  applies as it stands.

## The top row and nonemptiness

The all-true row is witnessed, as in `TopologyByExample.Slices.Horn`, by the designated top base
space `SliceData.top`, not by an empty combination: the algorithm and `SliceData.Covers` are
unchanged. For products the top space must be nonempty like every other base space; a one-point
space is the natural choice, since it has every product-conjunctive property that holds of some
nonempty space and is a unit for the product up to homeomorphism. (The empty space, a unit for
sums, is absorbing for products and is never a factor.)

Nonemptiness is a hypothesis on the base library (`∀ b, Nonempty (L.space b)`), and passes to
every product expression (`Expr.nonempty_evalBy_prod`). Refutations still hold for every space,
empty or not: `SliceData.Valid` quantifies over all spaces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.Slices

universe u

variable {n m : ℕ}

namespace SpaceProperty

/-- A property is *product-conjunctive* if it holds of a product of two nonempty spaces exactly
when it holds of both factors. -/
def ProdConjunctive (P : SpaceProperty.{u}) : Prop :=
  ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y],
    P.Holds (X × Y) ↔ P.Holds X ∧ P.Holds Y

end SpaceProperty

/-- If every property is product-conjunctive, a product of two nonempty spaces realises the meet
of the rows of its factors. -/
theorem Realises.prod {P : Fin n → SpaceProperty.{u}} (hP : ∀ i, (P i).ProdConjunctive)
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y]
    {r s : Row n} (hX : Realises P X r) (hY : Realises P Y s) : Realises P (X × Y) (r ⊓ s) :=
  fun i ↦ by rw [hP i, hX i, hY i, Row.inf_apply_eq_true]

/-! ### Combinators -/

/-- The binary operations by which a slice's witness expressions combine base spaces. -/
inductive Combinator : Type where
  /-- The disjoint sum `X ⊕ Y`. -/
  | sum : Combinator
  /-- The binary product `X × Y`. -/
  | prod : Combinator
  deriving DecidableEq, Repr

namespace Combinator

/-- The space obtained by combining two spaces. -/
def apply : Combinator → TopCat.{u} → TopCat.{u} → TopCat.{u}
  | sum, X, Y => TopCat.of (X ⊕ Y)
  | prod, X, Y => TopCat.of (X × Y)

/-- The spaces a combinator may take as arguments: every space for the disjoint sum, nonempty
spaces for the product. -/
def Admissible : Combinator → Type u → Prop
  | sum, _ => True
  | prod, X => Nonempty X

/-- Combining admissible spaces gives an admissible space. -/
theorem admissible_apply (c : Combinator) {X Y : TopCat.{u}} (hX : c.Admissible X)
    (hY : c.Admissible Y) : c.Admissible (c.apply X Y) := by
  cases c
  · trivial
  · exact ⟨(hX.some, hY.some)⟩

end Combinator

/-- A property is *conjunctive* for a combinator if it holds of the combination of two
admissible spaces exactly when it holds of both: sum-conjunctive for the disjoint sum,
product-conjunctive for the product. -/
def SpaceProperty.Conjunctive (P : SpaceProperty.{u}) : Combinator → Prop
  | .sum => P.SumConjunctive
  | .prod => P.ProdConjunctive

/-- If every property is conjunctive for a combinator, combining two admissible spaces realises
the meet of their rows. -/
theorem Realises.apply {P : Fin n → SpaceProperty.{u}} {c : Combinator}
    (hP : ∀ i, (P i).Conjunctive c) {X Y : TopCat.{u}} (hXa : c.Admissible X)
    (hYa : c.Admissible Y) {r s : Row n} (hX : Realises P X r) (hY : Realises P Y s) :
    Realises P (c.apply X Y) (r ⊓ s) := by
  cases c
  · exact hX.sum hP hY
  · have : Nonempty X := hXa
    have : Nonempty Y := hYa
    exact hX.prod hP hY

/-! ### Evaluating expressions through a combinator -/

namespace Expr

variable {ι : Type}

/-- The space an expression denotes, given the base spaces, when its binary node is read as the
combinator `c`. -/
def evalBy (c : Combinator) (B : ι → TopCat.{u}) : Expr ι → TopCat.{u}
  | base i => B i
  | sum e f => c.apply (evalBy c B e) (evalBy c B f)

/-- Read as the disjoint sum, an expression denotes the space `Expr.eval` gives. -/
@[simp]
theorem evalBy_sum (B : ι → TopCat.{u}) : ∀ e : Expr ι, e.evalBy .sum B = e.eval B
  | base _ => rfl
  | sum e f => by rw [evalBy, evalBy_sum B e, evalBy_sum B f]; rfl

/-- An expression over admissible base spaces denotes an admissible space. -/
theorem admissible_evalBy {c : Combinator} {B : ι → TopCat.{u}} (hB : ∀ i, c.Admissible (B i)) :
    ∀ e : Expr ι, c.Admissible (e.evalBy c B)
  | base i => hB i
  | sum e f => c.admissible_apply (admissible_evalBy hB e) (admissible_evalBy hB f)

/-- A product of nonempty base spaces is nonempty. -/
theorem nonempty_evalBy_prod {B : ι → TopCat.{u}} (hB : ∀ i, Nonempty (B i)) (e : Expr ι) :
    Nonempty (e.evalBy .prod B) :=
  admissible_evalBy (c := .prod) hB e

/-- **Correctness of evaluation through a combinator.** If every property is conjunctive for the
combinator and every base space is admissible and realises its base row, then the space an
expression denotes realises the row the transfer theorems give it. -/
theorem realises_evalBy {P : Fin n → SpaceProperty.{u}} {c : Combinator}
    (hP : ∀ i, (P i).Conjunctive c) {B : ι → TopCat.{u}} {R : ι → Row n}
    (hA : ∀ i, c.Admissible (B i)) (hB : ∀ i, Realises P (B i) (R i)) :
    ∀ e : Expr ι, Realises P (e.evalBy c B) (e.row R)
  | base i => hB i
  | sum e f => (realises_evalBy hP hA hB e).apply hP (admissible_evalBy hA e)
      (admissible_evalBy hA f) (realises_evalBy hP hA hB f)

/-- **Correctness of evaluation as a product.** If every property is product-conjunctive and
every base space is nonempty and realises its base row, then the product an expression denotes
realises the row the transfer theorems give it. -/
theorem realises_evalBy_prod {P : Fin n → SpaceProperty.{u}} (hP : ∀ i, (P i).ProdConjunctive)
    {B : ι → TopCat.{u}} {R : ι → Row n} (hne : ∀ i, Nonempty (B i))
    (hB : ∀ i, Realises P (B i) (R i)) (e : Expr ι) : Realises P (e.evalBy .prod B) (e.row R) :=
  realises_evalBy (c := .prod) hP hne hB e

end Expr

/-! ### Correctness of the algorithm through a combinator -/

/-- What it means for an outcome of the algorithm on the row `r` to be correct when witnesses
are read through the combinator `c`: a refutation cites a clause of the slice that `r` violates,
and no space realises `r`; a witness expression denotes, through `c`, a space realising `r`. -/
def Outcome.CorrectBy (c : Combinator) (D : SliceData n m) (P : Fin n → SpaceProperty.{u})
    (B : Fin m → TopCat.{u}) (r : Row n) : Outcome n m → Prop
  | .refuted c' => c' ∈ D.clauses ∧ c'.eval r = false ∧
      ∀ (X : Type u) [TopologicalSpace X], ¬Realises P X r
  | .witness e => Realises P (e.evalBy c B) r

/-- Read through the disjoint sum, correctness is `Outcome.Correct`. -/
theorem Outcome.correctBy_sum_iff {D : SliceData n m} {P : Fin n → SpaceProperty.{u}}
    {B : Fin m → TopCat.{u}} {r : Row n} {o : Outcome n m} :
    o.CorrectBy .sum D P B r ↔ o.Correct D P B r := by
  cases o
  · rfl
  · simp only [Outcome.CorrectBy, Outcome.Correct]
    rw [Expr.evalBy_sum]

namespace SliceData

variable {D : SliceData n m}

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
