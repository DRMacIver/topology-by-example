/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.List.OfFn
public import Mathlib.Order.BooleanAlgebra.Defs
public import Mathlib.Topology.Category.TopCat.Basic
public import Mathlib.Topology.Constructions.SumProd

/-!
# Slices of properties of topological spaces: rows, realisation and witness expressions

A *slice* is a finite, ordered family of properties of topological spaces `P : Fin n → _`. A
*row* is a true/false assignment to the slice's properties, and a space *realises* a row when
each property holds of it exactly when the row says so.

This file sets up the parts of the theory that do not depend on any particular set of
implications between the properties:

* `TopologyByExample.Slices.SpaceProperty`: a property of topological spaces in a fixed universe;
* `TopologyByExample.Slices.SpaceProperty.SumConjunctive`: the property holds of a disjoint sum
  `X ⊕ Y` exactly when it holds of both `X` and `Y`;
* `TopologyByExample.Slices.Row n`: the rows `Fin n → Bool`, ordered and met pointwise;
* `TopologyByExample.Slices.Realises P X r`: the space `X` realises the row `r`;
* `TopologyByExample.Slices.Expr ι`: expressions built from base spaces (indexed by `ι`) and the
  disjoint sum, their interpretation `Expr.eval` as a bundled topological space (`TopCat`), and
  their combinatorial row `Expr.row`;
* `TopologyByExample.Slices.Expr.realises_eval`: if every base space realises its row and every
  property is sum-conjunctive, then an expression realises its combinatorial row.

`Expr` is designed to grow: a further operator (such as the binary product) is a further
constructor, with a clause in `Expr.eval`, a clause in `Expr.row` given by the operator's
transfer theorems, and a case in `Expr.realises_eval`.

The Horn theory of a slice and the decision algorithm are in `TopologyByExample.Slices.Horn`.

## Universes

A `SpaceProperty.{u}` speaks about spaces in `Type u`. A concrete slice is defined universe
polymorphically, so its refutations hold for spaces in every universe; its witnesses are built
in whichever universe the base spaces live in (usually `Type`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.Slices

universe u

/-- A property of topological spaces whose carrier lives in `Type u`. -/
structure SpaceProperty : Type (u + 1) where
  /-- The property holds of the space `X`. -/
  Holds : (X : Type u) → [TopologicalSpace X] → Prop

namespace SpaceProperty

/-- A property is *sum-conjunctive* if it holds of a binary disjoint sum exactly when it holds of
both summands. -/
def SumConjunctive (P : SpaceProperty.{u}) : Prop :=
  ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y],
    P.Holds (X ⊕ Y) ↔ P.Holds X ∧ P.Holds Y

end SpaceProperty

/-- A row over `n` properties: a true/false value for each. Rows are ordered and met pointwise
(`Bool` is ordered by `false < true`, and `⊓` is `&&`). -/
abbrev Row (n : ℕ) : Type := Fin n → Bool

namespace Row

variable {n : ℕ}

/-- The values of a row, as a list in property order. -/
def toList (r : Row n) : List Bool := List.ofFn r

theorem toList_injective : Function.Injective (toList (n := n)) := List.ofFn_injective

@[simp]
theorem toList_inj {r s : Row n} : r.toList = s.toList ↔ r = s := toList_injective.eq_iff

@[simp]
theorem inf_apply_eq_true {r s : Row n} {i : Fin n} :
    (r ⊓ s) i = true ↔ r i = true ∧ s i = true := by
  rw [Pi.inf_apply]
  cases r i <;> cases s i <;> decide

/-- `r ≤ s` as a boolean, by checking every property; used by the decision algorithm. -/
def leB (r s : Row n) : Bool := (List.finRange n).all fun i ↦ !r i || s i

@[simp]
theorem leB_eq_true {r s : Row n} : r.leB s = true ↔ ∀ i, r i = true → s i = true := by
  simp only [leB, List.all_eq_true, List.mem_finRange, Bool.or_eq_true, Bool.not_eq_eq_eq_not,
    Bool.not_true, true_imp_iff]
  exact forall_congr' fun i ↦ by cases r i <;> simp

/-- Every row over `n` properties, as an explicit list (of length `2 ^ n`). Used to decide
statements about all rows by kernel evaluation. -/
def all : (n : ℕ) → List (Row n)
  | 0 => [Fin.elim0]
  | n + 1 => (all n).flatMap fun r ↦ [Fin.cons false r, Fin.cons true r]

theorem mem_all : ∀ {n : ℕ} (r : Row n), r ∈ all n
  | 0, r => by simp only [all, List.mem_singleton]; exact funext fun i ↦ i.elim0
  | n + 1, r => by
    simp only [all, List.mem_flatMap, List.mem_cons, List.not_mem_nil, or_false]
    refine ⟨Fin.tail r, mem_all _, ?_⟩
    rcases h : r 0 with _ | _
    · exact .inl (by rw [← h, Fin.cons_self_tail])
    · exact .inr (by rw [← h, Fin.cons_self_tail])

end Row

variable {n : ℕ}

/-- The space `X` *realises* the row `r` for the properties `P`: each property holds of `X`
exactly when `r` says it does. -/
def Realises (P : Fin n → SpaceProperty.{u}) (X : Type u) [TopologicalSpace X] (r : Row n) :
    Prop :=
  ∀ i, (P i).Holds X ↔ r i = true

/-- A space realises at most one row. -/
theorem Realises.unique {P : Fin n → SpaceProperty.{u}} {X : Type u} [TopologicalSpace X]
    {r s : Row n} (hr : Realises P X r) (hs : Realises P X s) : r = s :=
  funext fun i ↦ Bool.eq_iff_iff.2 ((hr i).symm.trans (hs i))

/-- Every space realises the row of the properties it has. -/
theorem realises_rowOf (P : Fin n → SpaceProperty.{u}) (X : Type u) [TopologicalSpace X] :
    Realises P X (fun i ↦ open Classical in decide ((P i).Holds X)) := fun i ↦ by simp

/-- If every property is sum-conjunctive, a disjoint sum realises the meet of the rows of the
summands. -/
theorem Realises.sum {P : Fin n → SpaceProperty.{u}} (hP : ∀ i, (P i).SumConjunctive)
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {r s : Row n}
    (hX : Realises P X r) (hY : Realises P Y s) : Realises P (X ⊕ Y) (r ⊓ s) := fun i ↦ by
  rw [hP i, hX i, hY i, Row.inf_apply_eq_true]

/-- Expressions for spaces built from a library of base spaces, indexed by `ι`, by the binary
disjoint sum. Further operators are added as further constructors. -/
inductive Expr (ι : Type) : Type where
  /-- The base space with index `i`. -/
  | base (i : ι) : Expr ι
  /-- The disjoint sum of two spaces. -/
  | sum (e f : Expr ι) : Expr ι
  deriving DecidableEq, Repr

namespace Expr

variable {ι : Type}

/-- The space an expression denotes, given the base spaces. -/
def eval (B : ι → TopCat.{u}) : Expr ι → TopCat.{u}
  | base i => B i
  | sum e f => TopCat.of (eval B e ⊕ eval B f)

/-- The row an expression has according to the transfer theorems, given the base rows: a base
space has its base row and a disjoint sum has the meet of the rows of its summands. -/
def row (R : ι → Row n) : Expr ι → Row n
  | base i => R i
  | sum e f => row R e ⊓ row R f

/-- The left-nested disjoint sum `((i₀ ⊕ i₁) ⊕ i₂) ⊕ ⋯` of a non-empty list of base spaces
`i₀ :: is`. -/
def sumList (i₀ : ι) (is : List ι) : Expr ι :=
  is.foldl (fun e i ↦ sum e (base i)) (base i₀)

/-- **Correctness of evaluation.** If every property is sum-conjunctive and every base space
realises its base row, then the space an expression denotes realises the row the transfer
theorems give it. -/
theorem realises_eval {P : Fin n → SpaceProperty.{u}} (hP : ∀ i, (P i).SumConjunctive)
    {B : ι → TopCat.{u}} {R : ι → Row n} (hB : ∀ i, Realises P (B i) (R i)) :
    ∀ e : Expr ι, Realises P (e.eval B) (e.row R)
  | base i => hB i
  | sum e f => (realises_eval hP hB e).sum hP (realises_eval hP hB f)

end Expr

end TopologyByExample.Slices
