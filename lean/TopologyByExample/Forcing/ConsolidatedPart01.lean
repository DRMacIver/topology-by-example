/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Nat.Basic
public import Mathlib.SetTheory.ZFC.Ordinal

/-!
# `TopologyByExample.Forcing.ConsolidatedPart01`

Consolidated from 6 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Forcing.Syntax
section _Consolidated_001

/-!
# Syntax of first-order set theory

This file defines a minimal inductive syntax `ZFFormula` for first-order logic in the language
of set theory (`∈` and `=`) using de Bruijn indices, together with derived connectives,
bounded quantifiers, variable reindexing, and a syntactic predicate `IsDelta0Formula` for
bounded-quantifier formulas.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.Forcing

/-- First-order formulas in the language of set theory, with variables represented by de Bruijn
indices (`0` is the innermost bound variable or first free variable). -/
inductive ZFFormula : Type
  /-- Membership: `v_i ∈ v_j`. -/
  | mem (i j : ℕ)
  /-- Equality: `v_i = v_j`. -/
  | eq (i j : ℕ)
  /-- Negation: `¬ φ`. -/
  | not (φ : ZFFormula)
  /-- Conjunction: `φ ∧ ψ`. -/
  | and (φ ψ : ZFFormula)
  /-- Existential quantification: `∃ v_0, φ` (outer free variables shift up by `1`). -/
  | ex (φ : ZFFormula)
  deriving DecidableEq, Repr

namespace ZFFormula

/-- Logical truth `v_0 = v_0`. -/
def top : ZFFormula := .eq 0 0

/-- Logical falsehood `¬ (v_0 = v_0)`. -/
def bot : ZFFormula := .not top

/-- Disjunction `φ ∨ ψ`. -/
def or (φ ψ : ZFFormula) : ZFFormula := .not (.and (.not φ) (.not ψ))

/-- Implication `φ → ψ`. -/
def imp (φ ψ : ZFFormula) : ZFFormula := .not (.and φ (.not ψ))

/-- Bi-implication `φ ↔ ψ`. -/
def iff (φ ψ : ZFFormula) : ZFFormula := .and (φ.imp ψ) (ψ.imp φ)

/-- Universal quantification `∀ v_0, φ`. -/
def all (φ : ZFFormula) : ZFFormula := .not (.ex (.not φ))

/-- Bounded existential quantification `∃ v_0 ∈ v_k, φ`.
Inside `φ`, index `0` is the bound variable and outer variable `j` sits at `j + 1`, so the
bounding variable `k` sits at `k + 1`. -/
def bex (k : ℕ) (φ : ZFFormula) : ZFFormula :=
  .ex (.and (.mem 0 (k + 1)) φ)

/-- Bounded universal quantification `∀ v_0 ∈ v_k, φ`. -/
def ball (k : ℕ) (φ : ZFFormula) : ZFFormula :=
  .not (bex k (.not φ))

/-- Lift a variable renaming under one binder: `0 ↦ 0` and `n + 1 ↦ f n + 1`. -/
def liftMap (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | n + 1 => f n + 1

@[simp]
theorem liftMap_zero (f : ℕ → ℕ) : liftMap f 0 = 0 := rfl

@[simp]
theorem liftMap_succ (f : ℕ → ℕ) (n : ℕ) : liftMap f (n + 1) = f n + 1 := rfl

@[simp]
theorem liftMap_id : liftMap id = id := by
  funext n
  cases n <;> rfl

theorem liftMap_comp (g f : ℕ → ℕ) : liftMap (g ∘ f) = liftMap g ∘ liftMap f := by
  funext n
  cases n <;> rfl

/-- Rename the free variables of a formula along `f : ℕ → ℕ`. -/
def reindex (f : ℕ → ℕ) : ZFFormula → ZFFormula
  | .mem i j => .mem (f i) (f j)
  | .eq i j => .eq (f i) (f j)
  | .not φ => .not (φ.reindex f)
  | .and φ ψ => .and (φ.reindex f) (ψ.reindex f)
  | .ex φ => .ex (φ.reindex (liftMap f))

/-- Shift all free variables up by `k`. -/
def shift (k : ℕ) (φ : ZFFormula) : ZFFormula :=
  φ.reindex (· + k)

@[simp]
theorem reindex_id (φ : ZFFormula) : φ.reindex id = φ := by
  induction φ with
  | mem i j => rfl
  | eq i j => rfl
  | not φ ih => simp [reindex, ih]
  | and φ ψ ih₁ ih₂ => simp [reindex, ih₁, ih₂]
  | ex φ ih => simp [reindex, liftMap_id, ih]

theorem reindex_comp (g f : ℕ → ℕ) (φ : ZFFormula) :
    (φ.reindex f).reindex g = φ.reindex (g ∘ f) := by
  induction φ generalizing f g with
  | mem i j => rfl
  | eq i j => rfl
  | not φ ih => simp [reindex, ih]
  | and φ ψ ih₁ ih₂ => simp [reindex, ih₁, ih₂]
  | ex φ ih => simp [reindex, liftMap_comp, ih]

@[simp]
theorem reindex_or (f : ℕ → ℕ) (φ ψ : ZFFormula) :
    (φ.or ψ).reindex f = (φ.reindex f).or (ψ.reindex f) := rfl

@[simp]
theorem reindex_imp (f : ℕ → ℕ) (φ ψ : ZFFormula) :
    (φ.imp ψ).reindex f = (φ.reindex f).imp (ψ.reindex f) := rfl

@[simp]
theorem reindex_iff (f : ℕ → ℕ) (φ ψ : ZFFormula) :
    (φ.iff ψ).reindex f = (φ.reindex f).iff (ψ.reindex f) := rfl

@[simp]
theorem reindex_all (f : ℕ → ℕ) (φ : ZFFormula) :
    (φ.all).reindex f = (φ.reindex (liftMap f)).all := rfl

@[simp]
theorem reindex_bex (f : ℕ → ℕ) (k : ℕ) (φ : ZFFormula) :
    (bex k φ).reindex f = bex (f k) (φ.reindex (liftMap f)) := rfl

@[simp]
theorem reindex_ball (f : ℕ → ℕ) (k : ℕ) (φ : ZFFormula) :
    (ball k φ).reindex f = ball (f k) (φ.reindex (liftMap f)) := rfl

/-- An upper bound on the free de Bruijn indices occurring in a formula: every free variable
occurring in `φ` is strictly less than `φ.freeBound`. -/
def freeBound : ZFFormula → ℕ
  | .mem i j => max (i + 1) (j + 1)
  | .eq i j => max (i + 1) (j + 1)
  | .not φ => φ.freeBound
  | .and φ ψ => max φ.freeBound ψ.freeBound
  | .ex φ => φ.freeBound - 1

/-- A sentence is a formula with no free variables (`freeBound = 0`). -/
def IsSentence (φ : ZFFormula) : Prop := φ.freeBound = 0

/-- Syntactic predicate characterizing bounded-quantifier (`Δ₀`) formulas: built from atomic
formulas (`mem`, `eq`) using boolean connectives and bounded quantifiers `bex`. -/
inductive IsDelta0Formula : ZFFormula → Prop
  | mem (i j : ℕ) : IsDelta0Formula (.mem i j)
  | eq (i j : ℕ) : IsDelta0Formula (.eq i j)
  | not {φ : ZFFormula} : IsDelta0Formula φ → IsDelta0Formula (.not φ)
  | and {φ ψ : ZFFormula} : IsDelta0Formula φ → IsDelta0Formula ψ → IsDelta0Formula (.and φ ψ)
  | bex (k : ℕ) {φ : ZFFormula} : IsDelta0Formula φ → IsDelta0Formula (bex k φ)

theorem IsDelta0Formula.top : IsDelta0Formula top := .eq 0 0

theorem IsDelta0Formula.bot : IsDelta0Formula bot := .not .top

theorem IsDelta0Formula.or {φ ψ : ZFFormula} (hφ : IsDelta0Formula φ) (hψ : IsDelta0Formula ψ) :
    IsDelta0Formula (φ.or ψ) :=
  .not (.and (.not hφ) (.not hψ))

theorem IsDelta0Formula.imp {φ ψ : ZFFormula} (hφ : IsDelta0Formula φ) (hψ : IsDelta0Formula ψ) :
    IsDelta0Formula (φ.imp ψ) :=
  .not (.and hφ (.not hψ))

theorem IsDelta0Formula.iff {φ ψ : ZFFormula} (hφ : IsDelta0Formula φ) (hψ : IsDelta0Formula ψ) :
    IsDelta0Formula (φ.iff ψ) :=
  .and (hφ.imp hψ) (hψ.imp hφ)

theorem IsDelta0Formula.ball (k : ℕ) {φ : ZFFormula} (hφ : IsDelta0Formula φ) :
    IsDelta0Formula (ball k φ) :=
  .not (.bex k (.not hφ))

theorem IsDelta0Formula.reindex {φ : ZFFormula} (hφ : IsDelta0Formula φ) (f : ℕ → ℕ) :
    IsDelta0Formula (φ.reindex f) := by
  induction hφ generalizing f with
  | mem i j => exact .mem _ _
  | eq i j => exact .eq _ _
  | not _ ih => exact .not (ih f)
  | and _ _ ih₁ ih₂ => exact .and (ih₁ f) (ih₂ f)
  | bex k _ ih => exact .bex (f k) (ih (liftMap f))

end ZFFormula

end TopologyByExample.Forcing

end

end _Consolidated_001

-- Source: TopologyByExample.Forcing.Semantics
section _Consolidated_002

/-!
# Semantics of first-order set theory and transitive models of ZFC

This file defines Tarski satisfaction `Realize M φ ρ` of `ZFFormula` in a subclass
`M : Set ZFSet.{u}`, together with the core model abstractions:

* `TransitiveModel M`: a transitive subclass of `ZFSet.{u}` satisfying all ZFC axioms.
* `TransitiveSubmodel M N`: an inclusion `M ⊆ N` between two transitive models.
* `CTM`: a bundled countable transitive model of ZFC.

Representing transitive models as subclasses of `ZFSet.{u}` means every element of `M`, `M[G]`,
and `ZFSet.{u}` has the same Lean type `ZFSet.{u}`, avoiding coercion maps between models while
inheriting extensionality and foundation automatically.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- Prepend a value `x` to a variable assignment `ρ : ℕ → ZFSet.{u}` at de Bruijn index `0`,
shifting existing indices up by `1`. -/
def envCons (x : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => x
  | n + 1 => ρ n

@[simp]
theorem envCons_zero (x : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : envCons x ρ 0 = x := rfl

@[simp]
theorem envCons_succ (x : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) (n : ℕ) :
    envCons x ρ (n + 1) = ρ n := rfl

theorem envCons_comp_liftMap (x : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) (f : ℕ → ℕ) :
    envCons x ρ ∘ liftMap f = envCons x (ρ ∘ f) := by
  funext n
  cases n <;> rfl

/-- Convert a list of sets into a total assignment, padding unused indices with `∅`. -/
def envOfList (l : List ZFSet.{u}) : ℕ → ZFSet.{u} :=
  fun i => l.getD i ∅

@[simp]
theorem envOfList_cons (x : ZFSet.{u}) (l : List ZFSet.{u}) :
    envOfList (x :: l) = envCons x (envOfList l) := by
  funext n
  cases n <;> rfl

/-- Tarski satisfaction of a `ZFFormula` in a class `M : Set ZFSet.{u}` under assignment `ρ`. -/
def Realize (M : Set ZFSet.{u}) : ZFFormula → (ℕ → ZFSet.{u}) → Prop
  | .mem i j, ρ => ρ i ∈ ρ j
  | .eq i j, ρ => ρ i = ρ j
  | .not φ, ρ => ¬ Realize M φ ρ
  | .and φ ψ, ρ => Realize M φ ρ ∧ Realize M ψ ρ
  | .ex φ, ρ => ∃ x ∈ M, Realize M φ (envCons x ρ)

/-- Satisfaction of a sentence (or formula with empty assignment) in `M`. -/
def Satisfies (M : Set ZFSet.{u}) (φ : ZFFormula) : Prop :=
  Realize M φ (fun _ => ∅)

@[simp]
theorem realize_mem (M : Set ZFSet.{u}) (i j : ℕ) (ρ : ℕ → ZFSet.{u}) :
    Realize M (.mem i j) ρ ↔ ρ i ∈ ρ j := Iff.rfl

@[simp]
theorem realize_eq (M : Set ZFSet.{u}) (i j : ℕ) (ρ : ℕ → ZFSet.{u}) :
    Realize M (.eq i j) ρ ↔ ρ i = ρ j := Iff.rfl

@[simp]
theorem realize_not (M : Set ZFSet.{u}) (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M (.not φ) ρ ↔ ¬ Realize M φ ρ := Iff.rfl

@[simp]
theorem realize_and (M : Set ZFSet.{u}) (φ ψ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M (.and φ ψ) ρ ↔ Realize M φ ρ ∧ Realize M ψ ρ := Iff.rfl

@[simp]
theorem realize_ex (M : Set ZFSet.{u}) (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M (.ex φ) ρ ↔ ∃ x ∈ M, Realize M φ (envCons x ρ) := Iff.rfl

theorem realize_top (M : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) :
    Realize M top ρ := rfl

theorem realize_bot (M : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) :
    ¬ Realize M bot ρ := fun h => h rfl

@[simp]
theorem realize_or (M : Set ZFSet.{u}) (φ ψ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M (φ.or ψ) ρ ↔ Realize M φ ρ ∨ Realize M ψ ρ := by
  simp only [ZFFormula.or, realize_not, realize_and]
  tauto

@[simp]
theorem realize_imp (M : Set ZFSet.{u}) (φ ψ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M (φ.imp ψ) ρ ↔ (Realize M φ ρ → Realize M ψ ρ) := by
  simp only [ZFFormula.imp, realize_not, realize_and]
  tauto

@[simp]
theorem realize_iff (M : Set ZFSet.{u}) (φ ψ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M (φ.iff ψ) ρ ↔ (Realize M φ ρ ↔ Realize M ψ ρ) := by
  simp only [ZFFormula.iff, realize_and, realize_imp]
  tauto

@[simp]
theorem realize_all (M : Set ZFSet.{u}) (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M φ.all ρ ↔ ∀ x ∈ M, Realize M φ (envCons x ρ) := by
  simp only [ZFFormula.all, realize_not, realize_ex, not_exists, not_and, not_not]

theorem realize_bex (M : Set ZFSet.{u}) (k : ℕ) (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M (bex k φ) ρ ↔ ∃ x ∈ M, x ∈ ρ k ∧ Realize M φ (envCons x ρ) := by
  simp [bex]

theorem realize_ball (M : Set ZFSet.{u}) (k : ℕ) (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M (ball k φ) ρ ↔ ∀ x ∈ M, x ∈ ρ k → Realize M φ (envCons x ρ) := by
  simp [ball, bex]

/-- Reindexing a formula corresponds to precomposing the assignment. -/
@[simp]
theorem realize_reindex (M : Set ZFSet.{u}) (f : ℕ → ℕ) (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M (φ.reindex f) ρ ↔ Realize M φ (ρ ∘ f) := by
  induction φ generalizing f ρ with
  | mem i j => rfl
  | eq i j => rfl
  | not φ ih => simp [reindex, ih]
  | and φ ψ ih₁ ih₂ => simp [reindex, ih₁, ih₂]
  | ex φ ih =>
    simp only [reindex, realize_ex]
    refine exists_congr fun x => and_congr_right fun _ => ?_
    rw [ih, envCons_comp_liftMap]

/-- Satisfaction depends only on the assignment at free variables strictly below `φ.freeBound`. -/
theorem realize_congr {M : Set ZFSet.{u}} {φ : ZFFormula} {ρ₁ ρ₂ : ℕ → ZFSet.{u}}
    (h : ∀ i < φ.freeBound, ρ₁ i = ρ₂ i) :
    Realize M φ ρ₁ ↔ Realize M φ ρ₂ := by
  induction φ generalizing ρ₁ ρ₂ with
  | mem i j =>
    have hi := h i (lt_of_lt_of_le (Nat.lt_succ_self i) (le_max_left _ _))
    have hj := h j (lt_of_lt_of_le (Nat.lt_succ_self j) (le_max_right _ _))
    simp [hi, hj]
  | eq i j =>
    have hi := h i (lt_of_lt_of_le (Nat.lt_succ_self i) (le_max_left _ _))
    have hj := h j (lt_of_lt_of_le (Nat.lt_succ_self j) (le_max_right _ _))
    simp [hi, hj]
  | not φ ih =>
    exact not_congr (ih h)
  | and φ ψ ih₁ ih₂ =>
    refine and_congr ?_ ?_
    · exact ih₁ fun i hi => h i (lt_of_lt_of_le hi (le_max_left _ _))
    · exact ih₂ fun i hi => h i (lt_of_lt_of_le hi (le_max_right _ _))
  | ex φ ih =>
    refine exists_congr fun x => and_congr_right fun _ => ih fun i hi => ?_
    cases i with
    | zero => rfl
    | succ i =>
      exact h i (Nat.lt_sub_of_add_lt hi)

/-- A sentence has the same truth value under every assignment. -/
theorem realize_of_isSentence {M : Set ZFSet.{u}} {φ : ZFFormula} (hφ : φ.IsSentence)
    (ρ : ℕ → ZFSet.{u}) : Realize M φ ρ ↔ Satisfies M φ :=
  realize_congr fun _ hi => (Nat.not_lt_zero _ (hφ ▸ hi)).elim

/-- A class `M : Set ZFSet.{u}` is transitive if every element of an element of `M` lies in `M`. -/
def IsTransitiveClass (M : Set ZFSet.{u}) : Prop :=
  ∀ ⦃x y : ZFSet.{u}⦄, x ∈ M → y ∈ x → y ∈ M

theorem realize_bex_of_transitive {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {k : ℕ} {φ : ZFFormula} {ρ : ℕ → ZFSet.{u}} (hk : ρ k ∈ M) :
    Realize M (bex k φ) ρ ↔ ∃ x ∈ ρ k, Realize M φ (envCons x ρ) := by
  rw [realize_bex]
  exact ⟨fun ⟨x, _, hx, hφ⟩ => ⟨x, hx, hφ⟩, fun ⟨x, hx, hφ⟩ => ⟨x, hM hk hx, hx, hφ⟩⟩

theorem realize_ball_of_transitive {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {k : ℕ} {φ : ZFFormula} {ρ : ℕ → ZFSet.{u}} (hk : ρ k ∈ M) :
    Realize M (ball k φ) ρ ↔ ∀ x ∈ ρ k, Realize M φ (envCons x ρ) := by
  rw [realize_ball]
  exact ⟨fun h x hx => h x (hM hk hx) hx, fun h x _ hx => h x hx⟩

/-- A transitive subclass `M ⊆ ZFSet.{u}` satisfying all axioms of first-order ZFC.
Extensionality and Foundation are inherited automatically from `ZFSet.{u}`. -/
class TransitiveModel (M : Set ZFSet.{u}) : Prop where
  /-- Transitivity: `x ∈ M` and `y ∈ x` imply `y ∈ M`. -/
  trans : IsTransitiveClass M
  /-- Nonemptiness (ensures `∅ ∈ M`). -/
  nonempty : M.Nonempty
  /-- Pairing: for `x, y ∈ M`, the unordered pair `{x, y}` lies in `M`. -/
  upair_mem : ∀ ⦃x y : ZFSet.{u}⦄, x ∈ M → y ∈ M → ({x, y} : ZFSet.{u}) ∈ M
  /-- Union: for `x ∈ M`, `⋃₀ x` lies in `M`. -/
  sUnion_mem : ∀ ⦃x : ZFSet.{u}⦄, x ∈ M → ZFSet.sUnion x ∈ M
  /-- Infinity: the von Neumann ordinal `ω` lies in `M`. -/
  omega_mem : ZFSet.omega ∈ M
  /-- Powerset: for `x ∈ M`, the set `{y ∈ M | y ⊆ x}` lies in `M`. -/
  powerset : ∀ ⦃x : ZFSet.{u}⦄, x ∈ M → ∃ p ∈ M, ∀ y : ZFSet.{u}, y ∈ p ↔ y ∈ M ∧ y ⊆ x
  /-- Separation schema for all first-order formulas with parameters in `M`. -/
  separation : ∀ (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ M) → ∀ a ∈ M,
    ∃ b ∈ M, ∀ x : ZFSet.{u}, x ∈ b ↔ x ∈ a ∧ Realize M φ (envCons x ρ)
  /-- Collection schema for all first-order formulas with parameters in `M`. -/
  collection : ∀ (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ M) → ∀ a ∈ M,
    (∀ x ∈ a, ∃ y ∈ M, Realize M φ (envCons x (envCons y ρ))) →
    ∃ b ∈ M, ∀ x ∈ a, ∃ y ∈ b, Realize M φ (envCons x (envCons y ρ))
  /-- Choice: every set `a ∈ M` is the surjective image inside `M` of some ordinal `α ∈ M`. -/
  choice : ∀ ⦃a : ZFSet.{u}⦄, a ∈ M →
    ∃ α ∈ M, ZFSet.IsOrdinal α ∧ ∃ f ∈ M, ZFSet.IsFunc α a f ∧
      ∀ y ∈ a, ∃ ξ ∈ α, ZFSet.pair ξ y ∈ f

namespace TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Every transitive model of ZFC contains `∅`. -/
theorem empty_mem (M : Set ZFSet.{u}) [TransitiveModel M] : (∅ : ZFSet.{u}) ∈ M :=
  TransitiveModel.trans (M := M) (TransitiveModel.omega_mem (M := M)) ZFSet.omega_zero

/-- Singletons of elements of `M` belong to `M`. -/
theorem singleton_mem {x : ZFSet.{u}} (hx : x ∈ M) : ({x} : ZFSet.{u}) ∈ M := by
  simpa using TransitiveModel.upair_mem hx hx

/-- Kuratowski ordered pairs of elements of `M` belong to `M`. -/
theorem pair_mem {x y : ZFSet.{u}} (hx : x ∈ M) (hy : y ∈ M) : ZFSet.pair x y ∈ M :=
  TransitiveModel.upair_mem (singleton_mem hx) (TransitiveModel.upair_mem hx hy)

/-- Binary unions of elements of `M` belong to `M`. -/
theorem union_mem {x y : ZFSet.{u}} (hx : x ∈ M) (hy : y ∈ M) : x ∪ y ∈ M :=
  TransitiveModel.sUnion_mem (TransitiveModel.upair_mem hx hy)

/-- Insertion of an element of `M` into an element of `M` stays in `M`. -/
theorem insert_mem {x y : ZFSet.{u}} (hx : x ∈ M) (hy : y ∈ M) : insert x y ∈ M := by
  rw [ZFSet.insert_eq]
  exact union_mem (singleton_mem hx) hy

open scoped Classical in
/-- Relative powerset of `x ∈ M` inside `M`: the unique `p ∈ M` whose members are all
subsets of `x` belonging to `M`. -/
def powersetIn (M : Set ZFSet.{u}) [TransitiveModel M] (x : ZFSet.{u}) : ZFSet.{u} :=
  if hx : x ∈ M then Classical.choose (TransitiveModel.powerset hx) else ∅

theorem powersetIn_mem {x : ZFSet.{u}} (hx : x ∈ M) : powersetIn M x ∈ M := by
  simp only [powersetIn, hx, ↓reduceDIte]
  exact (Classical.choose_spec (TransitiveModel.powerset hx)).1

theorem mem_powersetIn {x y : ZFSet.{u}} (hx : x ∈ M) :
    y ∈ powersetIn M x ↔ y ∈ M ∧ y ⊆ x := by
  simp only [powersetIn, hx, ↓reduceDIte]
  exact (Classical.choose_spec (TransitiveModel.powerset hx)).2 y

/-- The separation of `a ∈ M` by a formula `φ` with parameters `ρ` in `M`, as a set in `M`. -/
theorem sep_mem {φ : ZFFormula} {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ M) {a : ZFSet.{u}}
    (ha : a ∈ M) : ZFSet.sep (fun x => Realize M φ (envCons x ρ)) a ∈ M := by
  obtain ⟨b, hbM, hb⟩ := TransitiveModel.separation φ ρ hρ a ha
  have heq : ZFSet.sep (fun x => Realize M φ (envCons x ρ)) a = b := by
    ext x
    rw [ZFSet.mem_sep, hb]
  exact heq ▸ hbM

/-- Functional Replacement derived from Collection and Separation. -/
theorem replacement {φ : ZFFormula} {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ M) {a : ZFSet.{u}}
    (ha : a ∈ M)
    (hfun : ∀ x ∈ a, ∃! y, y ∈ M ∧ Realize M φ (envCons x (envCons y ρ))) :
    ∃ b ∈ M, ∀ y : ZFSet.{u},
      y ∈ b ↔ y ∈ M ∧ ∃ x ∈ a, Realize M φ (envCons x (envCons y ρ)) := by
  have hex : ∀ x ∈ a, ∃ y ∈ M, Realize M φ (envCons x (envCons y ρ)) := fun x hx =>
    let ⟨y, hy, _⟩ := hfun x hx
    ⟨y, hy⟩
  obtain ⟨c, hcM, hc⟩ := TransitiveModel.collection φ ρ hρ a ha hex
  let ψ : ZFFormula :=
    bex 1 (φ.reindex (fun | 0 => 0 | 1 => 1 | n + 2 => n + 3))
  have hρ' : ∀ i, envCons a ρ i ∈ M := fun i => by
    cases i with
    | zero => exact ha
    | succ i => exact hρ i
  obtain ⟨b, hbM, hb⟩ := TransitiveModel.separation ψ (envCons a ρ) hρ' c hcM
  refine ⟨b, hbM, fun y => ?_⟩
  rw [hb]
  have hψ : Realize M ψ (envCons y (envCons a ρ)) ↔
      ∃ x ∈ a, Realize M φ (envCons x (envCons y ρ)) := by
    rw [realize_bex_of_transitive TransitiveModel.trans (by simp [ha])]
    refine exists_congr fun x => and_congr_right fun _ => ?_
    rw [realize_reindex]
    refine realize_congr fun i _ => ?_
    rcases i with _ | _ | i <;> rfl
  rw [hψ]
  refine ⟨fun ⟨hyc, h⟩ => ⟨TransitiveModel.trans hcM hyc, h⟩,
    fun ⟨hyM, x, hx, hxy⟩ => ⟨?_, x, hx, hxy⟩⟩
  obtain ⟨y', hy'c, hxy'⟩ := hc x hx
  have hy'M : y' ∈ M := TransitiveModel.trans hcM hy'c
  obtain ⟨z, _, hzuniq⟩ := hfun x hx
  have hyz : y = z := hzuniq y ⟨hyM, hxy⟩
  have hy'z : y' = z := hzuniq y' ⟨hy'M, hxy'⟩
  exact hyz.symm ▸ hy'z ▸ hy'c

end TransitiveModel

/-- An inclusion `M ⊆ N` between two transitive models of ZFC. -/
class TransitiveSubmodel (M N : Set ZFSet.{u}) [TransitiveModel M] [TransitiveModel N] : Prop where
  /-- Every set in `M` belongs to `N`. -/
  subset : M ⊆ N

/-- A bundled countable transitive model of ZFC. -/
structure CTM : Type (u + 1) where
  /-- The underlying transitive class of sets. -/
  carrier : Set ZFSet.{u}
  /-- Proof that `carrier` is a transitive model of ZFC. -/
  [model : TransitiveModel carrier]
  /-- Countability of the model. -/
  countable : carrier.Countable

attribute [instance] CTM.model

/-- The ambient universe `Set.univ : Set ZFSet.{u}` is itself a transitive model of ZFC. -/
instance instTransitiveModelUniv : TransitiveModel (Set.univ : Set ZFSet.{u}) where
  trans _ _ _ _ := trivial
  nonempty := ⟨∅, trivial⟩
  upair_mem _ _ _ _ := trivial
  sUnion_mem _ _ := trivial
  omega_mem := trivial
  powerset x _ := ⟨x.powerset, trivial, fun y => by simp⟩
  separation φ ρ _ a _ := ⟨ZFSet.sep (fun x => Realize Set.univ φ (envCons x ρ)) a, trivial,
    fun x => by simp⟩
  collection φ ρ _ a _ hex := by
    let f : a → ZFSet.{u} := fun x => Classical.choose (hex x.val x.property)
    refine ⟨ZFSet.range f, trivial, fun x hx => ?_⟩
    refine ⟨f ⟨x, hx⟩, ZFSet.mem_range_self (⟨x, hx⟩ : a), ?_⟩
    exact (Classical.choose_spec (hex x hx)).2
  choice a _ := by
    let α := Shrink.{u} a
    let r : α → α → Prop := WellOrderingRel
    let o : Ordinal.{u} := Ordinal.type r
    refine ⟨o.toZFSet, trivial, ZFSet.isOrdinal_toZFSet o, ?_⟩
    let toElem : Set.Iio o ≃ a := (Ordinal.enum r).toEquiv.trans (equivShrink a).symm
    open Classical in
    let g : ZFSet.{u} → ZFSet.{u} := fun ξ =>
      if h : ξ ∈ o.toZFSet then
        (toElem ⟨ξ.rank, (Ordinal.toZFSet_mem_toZFSet_iff).mp (by
          rwa [((ZFSet.isOrdinal_toZFSet o).mem h).toZFSet_rank_eq])⟩).val
      else ∅
    have : ZFSet.Definable₁ g := Classical.allZFSetDefinable _
    refine ⟨ZFSet.map g o.toZFSet, trivial, ?_, ?_⟩
    · rw [ZFSet.map_isFunc]
      intro z hz
      simp only [g, hz, ↓reduceDIte]
      exact (toElem _).property
    · intro y hy
      let idx : Set.Iio o := toElem.symm ⟨y, hy⟩
      have hidx_mem : idx.val.toZFSet ∈ o.toZFSet :=
        Ordinal.toZFSet_mem_toZFSet_iff.mpr idx.property
      refine ⟨idx.val.toZFSet, hidx_mem, ?_⟩
      rw [ZFSet.mem_map]
      refine ⟨idx.val.toZFSet, hidx_mem, ?_⟩
      simp only [ZFSet.pair_inj, true_and, g, hidx_mem, ↓reduceDIte]
      have hidx : (⟨idx.val.toZFSet.rank, (Ordinal.toZFSet_mem_toZFSet_iff).mp (by
          rwa [((ZFSet.isOrdinal_toZFSet o).mem hidx_mem).toZFSet_rank_eq])⟩ : Set.Iio o) =
          idx := by
        ext
        simp
      rw [hidx]
      simp [idx]

/-- Every transitive model is a transitive submodel of `Set.univ : Set ZFSet.{u}`. -/
instance instTransitiveSubmodelUniv (M : Set ZFSet.{u}) [TransitiveModel M] :
    TransitiveSubmodel M Set.univ where
  subset := Set.subset_univ M

end TopologyByExample.Forcing

end

end _Consolidated_002

-- Source: TopologyByExample.Forcing.Absoluteness
section _Consolidated_003

/-!
# Absoluteness and Definability Automation

This file proves the master `Δ₀`-absoluteness theorem for transitive classes and develops a
compositional, parameter-friendly definability API (`DefinablePred`, `Delta0Pred`, `Definable1`,
`Definable2`, `Definable3`) together with closure lemmas and Separation / Collection / Replacement
corollaries.

The key implementation trick is interleaving variable slots `ρ` at even indices with parameter
slots `σ` at odd indices (`interleave ρ σ`). This makes `DefinablePred` and `Delta0Pred` closed
under all boolean connectives, quantifiers, reindexing, and parameter specialization without any
list-length or arity-offset bookkeeping.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-! ### `Δ₀` absoluteness -/

/-- Every `Δ₀` formula is absolute between nested transitive classes `M ⊆ N` on assignments
taking values in `M`. -/
theorem realize_delta0_iff {M N : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    (hN : IsTransitiveClass N) (hMN : M ⊆ N) {φ : ZFFormula} (hφ : IsDelta0Formula φ)
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ M) :
    Realize M φ ρ ↔ Realize N φ ρ := by
  induction hφ generalizing ρ with
  | mem i j => rfl
  | eq i j => rfl
  | not _ ih => exact not_congr (ih hρ)
  | and _ _ ih₁ ih₂ => exact and_congr (ih₁ hρ) (ih₂ hρ)
  | bex k _ ih =>
    rw [realize_bex_of_transitive hM (hρ k), realize_bex_of_transitive hN (hMN (hρ k))]
    refine exists_congr fun x => and_congr_right fun hx => ih fun i => ?_
    cases i with
    | zero => exact hM (hρ k) hx
    | succ i => exact hρ i

/-- Every `Δ₀` formula is absolute between a transitive class `M` and the full universe
`Set.univ : Set ZFSet.{u}` on assignments in `M`. -/
theorem realize_delta0_univ {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {φ : ZFFormula} (hφ : IsDelta0Formula φ) {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ M) :
    Realize M φ ρ ↔ Realize Set.univ φ ρ :=
  realize_delta0_iff hM (fun _ _ _ _ => trivial) (Set.subset_univ M) hφ hρ

/-- `Δ₀` absoluteness phrased directly for `TransitiveSubmodel M N`. -/
theorem realize_delta0_submodel {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    [TransitiveSubmodel M N] {φ : ZFFormula} (hφ : IsDelta0Formula φ)
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ M) :
    Realize M φ ρ ↔ Realize N φ ρ :=
  realize_delta0_iff TransitiveModel.trans TransitiveModel.trans TransitiveSubmodel.subset hφ hρ

/-! ### Even/odd assignment interleaving -/

/-- Interleave variable values `ρ` (at even indices `2k`) with parameter values `σ`
(at odd indices `2k + 1`). -/
def interleave (ρ σ : ℕ → ZFSet.{u}) : ℕ → ZFSet.{u} :=
  fun n => if n % 2 = 0 then ρ (n / 2) else σ (n / 2)

@[simp]
theorem interleave_even (ρ σ : ℕ → ZFSet.{u}) (k : ℕ) :
    interleave ρ σ (2 * k) = ρ k := by
  simp [interleave]

@[simp]
theorem interleave_odd (ρ σ : ℕ → ZFSet.{u}) (k : ℕ) :
    interleave ρ σ (2 * k + 1) = σ k := by
  unfold interleave
  have h2 : (2 * k + 1) / 2 = k := by omega
  simp [h2]

theorem interleave_mem {M : Set ZFSet.{u}} {ρ σ : ℕ → ZFSet.{u}}
    (hρ : ∀ i, ρ i ∈ M) (hσ : ∀ i, σ i ∈ M) (n : ℕ) :
    interleave ρ σ n ∈ M := by
  unfold interleave
  split_ifs
  · exact hρ _
  · exact hσ _

/-- Index map pulling back `interleave ρ (interleave σ₁ σ₂)` to `interleave ρ σ₁`. -/
def leftParamMap : ℕ → ℕ :=
  fun n => if n % 2 = 0 then n else 2 * (2 * (n / 2)) + 1

/-- Index map pulling back `interleave ρ (interleave σ₁ σ₂)` to `interleave ρ σ₂`. -/
def rightParamMap : ℕ → ℕ :=
  fun n => if n % 2 = 0 then n else 2 * (2 * (n / 2) + 1) + 1

theorem interleave_comp_leftParamMap (ρ σ₁ σ₂ : ℕ → ZFSet.{u}) :
    interleave ρ (interleave σ₁ σ₂) ∘ leftParamMap = interleave ρ σ₁ := by
  funext n
  simp only [Function.comp_apply, leftParamMap, interleave]
  by_cases h : n % 2 = 0
  · simp [h]
  · have h1 : (2 * (2 * (n / 2)) + 1) % 2 = 1 := by omega
    have h2 : (2 * (2 * (n / 2)) + 1) / 2 = 2 * (n / 2) := by omega
    simp [h, h1, h2]

theorem interleave_comp_rightParamMap (ρ σ₁ σ₂ : ℕ → ZFSet.{u}) :
    interleave ρ (interleave σ₁ σ₂) ∘ rightParamMap = interleave ρ σ₂ := by
  funext n
  simp only [Function.comp_apply, rightParamMap, interleave]
  by_cases h : n % 2 = 0
  · simp [h]
  · have h1 : (2 * (2 * (n / 2) + 1) + 1) % 2 = 1 := by omega
    have h2 : (2 * (2 * (n / 2) + 1) + 1) / 2 = 2 * (n / 2) + 1 := by omega
    have h3 : (2 * (n / 2) + 1) % 2 = 1 := by omega
    have h4 : (2 * (n / 2) + 1) / 2 = n / 2 := by omega
    simp [h, h1, h2, h3, h4]

/-- Index map pulling back `envCons x (interleave ρ σ)` to `interleave (envCons x ρ) σ`. -/
def consInterleaveMap : ℕ → ℕ
  | 0 => 0
  | n + 1 => if (n + 1) % 2 = 0 then 2 * ((n + 1) / 2 - 1) + 1 else 2 * ((n + 1) / 2) + 2

theorem envCons_interleave_comp (x : ZFSet.{u}) (ρ σ : ℕ → ZFSet.{u}) :
    envCons x (interleave ρ σ) ∘ consInterleaveMap = interleave (envCons x ρ) σ := by
  funext n
  cases n with
  | zero => simp [consInterleaveMap, interleave]
  | succ m =>
    simp only [Function.comp_apply, consInterleaveMap, interleave]
    by_cases h : (m + 1) % 2 = 0
    · have hk : (m + 1) / 2 = ((m + 1) / 2 - 1) + 1 := by omega
      simp only [h, ↓reduceIte, envCons_succ, interleave_even]
      conv_rhs => rw [hk]
      rfl
    · simp only [h, ↓reduceIte]
      change envCons x (interleave ρ σ) ((2 * ((m + 1) / 2) + 1) + 1) = σ ((m + 1) / 2)
      rw [envCons_succ, interleave_odd]

/-- Index map pulling back `interleave ρ σ` to `interleave (ρ ∘ f) σ`. -/
def reindexInterleaveMap (f : ℕ → ℕ) : ℕ → ℕ :=
  fun n => if n % 2 = 0 then 2 * f (n / 2) else n

theorem interleave_comp_reindexInterleaveMap (f : ℕ → ℕ) (ρ σ : ℕ → ZFSet.{u}) :
    interleave ρ σ ∘ reindexInterleaveMap f = interleave (ρ ∘ f) σ := by
  funext n
  simp only [Function.comp_apply, reindexInterleaveMap, interleave]
  by_cases h : n % 2 = 0
  · simp [h]
  · simp [h]

/-- Index map pulling back `interleave ρ (envCons c σ)` to `interleave (envCons c ρ) σ`. -/
def specParamMap : ℕ → ℕ
  | 0 => 1
  | n + 1 => if (n + 1) % 2 = 0 then 2 * ((n + 1) / 2 - 1) else 2 * ((n + 1) / 2 + 1) + 1

theorem interleave_comp_specParamMap (c : ZFSet.{u}) (ρ σ : ℕ → ZFSet.{u}) :
    interleave ρ (envCons c σ) ∘ specParamMap = interleave (envCons c ρ) σ := by
  funext n
  cases n with
  | zero => simp [specParamMap, interleave]
  | succ m =>
    simp only [Function.comp_apply, specParamMap, interleave]
    by_cases h : (m + 1) % 2 = 0
    · have hk : (m + 1) / 2 = ((m + 1) / 2 - 1) + 1 := by omega
      have hev : (2 * ((m + 1) / 2 - 1)) % 2 = 0 := by omega
      have hdiv : (2 * ((m + 1) / 2 - 1)) / 2 = (m + 1) / 2 - 1 := by omega
      simp only [h, ↓reduceIte, hev, hdiv]
      conv_rhs => rw [hk]
      rfl
    · have hodd : (2 * ((m + 1) / 2 + 1) + 1) % 2 = 1 := by omega
      have hdiv : (2 * ((m + 1) / 2 + 1) + 1) / 2 = (m + 1) / 2 + 1 := by omega
      simp [h, hodd, hdiv]

/-! ### Parameterized Definability and `Δ₀` Definability -/

/-- `DefinablePred M P` holds if `P` is definable in `M` by some `ZFFormula` with parameters
from `M`. -/
def DefinablePred (M : Set ZFSet.{u}) (P : (ℕ → ZFSet.{u}) → Prop) : Prop :=
  ∃ (φ : ZFFormula) (σ : ℕ → ZFSet.{u}),
    (∀ i, σ i ∈ M) ∧ ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ M) → (P ρ ↔ Realize M φ (interleave ρ σ))

/-- `Delta0Pred M P` holds if `P` is definable in `M` by a `Δ₀` formula with parameters in `M`. -/
def Delta0Pred (M : Set ZFSet.{u}) (P : (ℕ → ZFSet.{u}) → Prop) : Prop :=
  ∃ (φ : ZFFormula) (σ : ℕ → ZFSet.{u}),
    IsDelta0Formula φ ∧ (∀ i, σ i ∈ M) ∧
    ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ M) → (P ρ ↔ Realize M φ (interleave ρ σ))

theorem Delta0Pred.toDefinable {M : Set ZFSet.{u}} {P : (ℕ → ZFSet.{u}) → Prop}
    (h : Delta0Pred M P) : DefinablePred M P :=
  let ⟨φ, σ, _, hσ, hP⟩ := h
  ⟨φ, σ, hσ, hP⟩

/-- A `Δ₀`-definable predicate is preserved across any transitive extension `M ⊆ N`
(when evaluated by the same formula on `M`). -/
theorem Delta0Pred.iff_realize_univ {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {P : (ℕ → ZFSet.{u}) → Prop} (h : Delta0Pred M P) :
    ∃ (φ : ZFFormula) (σ : ℕ → ZFSet.{u}),
      IsDelta0Formula φ ∧ (∀ i, σ i ∈ M) ∧
      ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ M) → (P ρ ↔ Realize Set.univ φ (interleave ρ σ)) := by
  obtain ⟨φ, σ, hΔ, hσ, hP⟩ := h
  refine ⟨φ, σ, hΔ, hσ, fun ρ hρ => ?_⟩
  rw [hP ρ hρ, realize_delta0_univ hM hΔ (interleave_mem hρ hσ)]

namespace Delta0Pred

variable {M : Set ZFSet.{u}}

theorem of_iff {P Q : (ℕ → ZFSet.{u}) → Prop} (hP : Delta0Pred M P)
    (hiff : ∀ ρ, (∀ i, ρ i ∈ M) → (P ρ ↔ Q ρ)) : Delta0Pred M Q := by
  obtain ⟨φ, σ, hΔ, hσ, h⟩ := hP
  exact ⟨φ, σ, hΔ, hσ, fun ρ hρ => (hiff ρ hρ).symm.trans (h ρ hρ)⟩

theorem mem (hM : M.Nonempty) (i j : ℕ) : Delta0Pred M (fun ρ => ρ i ∈ ρ j) := by
  obtain ⟨c, hc⟩ := hM
  refine ⟨.mem (2 * i) (2 * j), fun _ => c, .mem _ _, fun _ => hc, fun ρ _ => ?_⟩
  simp

theorem eq (hM : M.Nonempty) (i j : ℕ) : Delta0Pred M (fun ρ => ρ i = ρ j) := by
  obtain ⟨c, hc⟩ := hM
  refine ⟨.eq (2 * i) (2 * j), fun _ => c, .eq _ _, fun _ => hc, fun ρ _ => ?_⟩
  simp

theorem top (hM : M.Nonempty) : Delta0Pred M (fun _ => True) := by
  obtain ⟨c, hc⟩ := hM
  refine ⟨ZFFormula.top, fun _ => c, .top, fun _ => hc, fun _ _ => ?_⟩
  simp [realize_top]

theorem bot (hM : M.Nonempty) : Delta0Pred M (fun _ => False) := by
  obtain ⟨c, hc⟩ := hM
  refine ⟨ZFFormula.bot, fun _ => c, .bot, fun _ => hc, fun _ _ => ?_⟩
  simp [realize_bot]

theorem eq_const {c : ZFSet.{u}} (hc : c ∈ M) (i : ℕ) :
    Delta0Pred M (fun ρ => ρ i = c) := by
  refine ⟨.eq (2 * i) 1, fun _ => c, .eq _ _, fun _ => hc, fun ρ _ => ?_⟩
  change ρ i = c ↔ interleave ρ (fun _ => c) (2 * i) = interleave ρ (fun _ => c) (2 * 0 + 1)
  rw [interleave_even, interleave_odd]

theorem mem_const {c : ZFSet.{u}} (hc : c ∈ M) (i : ℕ) :
    Delta0Pred M (fun ρ => ρ i ∈ c) := by
  refine ⟨.mem (2 * i) 1, fun _ => c, .mem _ _, fun _ => hc, fun ρ _ => ?_⟩
  change ρ i ∈ c ↔ interleave ρ (fun _ => c) (2 * i) ∈ interleave ρ (fun _ => c) (2 * 0 + 1)
  rw [interleave_even, interleave_odd]

theorem const_mem {c : ZFSet.{u}} (hc : c ∈ M) (i : ℕ) :
    Delta0Pred M (fun ρ => c ∈ ρ i) := by
  refine ⟨.mem 1 (2 * i), fun _ => c, .mem _ _, fun _ => hc, fun ρ _ => ?_⟩
  change c ∈ ρ i ↔ interleave ρ (fun _ => c) (2 * 0 + 1) ∈ interleave ρ (fun _ => c) (2 * i)
  rw [interleave_even, interleave_odd]

theorem not {P : (ℕ → ZFSet.{u}) → Prop} (hP : Delta0Pred M P) :
    Delta0Pred M (fun ρ => ¬ P ρ) := by
  obtain ⟨φ, σ, hΔ, hσ, h⟩ := hP
  exact ⟨.not φ, σ, .not hΔ, hσ, fun ρ hρ => not_congr (h ρ hρ)⟩

theorem and {P Q : (ℕ → ZFSet.{u}) → Prop} (hP : Delta0Pred M P) (hQ : Delta0Pred M Q) :
    Delta0Pred M (fun ρ => P ρ ∧ Q ρ) := by
  obtain ⟨φ₁, σ₁, hΔ₁, hσ₁, h₁⟩ := hP
  obtain ⟨φ₂, σ₂, hΔ₂, hσ₂, h₂⟩ := hQ
  refine ⟨.and (φ₁.reindex leftParamMap) (φ₂.reindex rightParamMap), interleave σ₁ σ₂,
    .and (hΔ₁.reindex _) (hΔ₂.reindex _), interleave_mem hσ₁ hσ₂, fun ρ hρ => ?_⟩
  simp only [realize_and, realize_reindex, interleave_comp_leftParamMap,
    interleave_comp_rightParamMap]
  exact and_congr (h₁ ρ hρ) (h₂ ρ hρ)

theorem or {P Q : (ℕ → ZFSet.{u}) → Prop} (hP : Delta0Pred M P) (hQ : Delta0Pred M Q) :
    Delta0Pred M (fun ρ => P ρ ∨ Q ρ) :=
  (hP.not.and hQ.not).not.of_iff fun _ _ => by tauto

theorem imp {P Q : (ℕ → ZFSet.{u}) → Prop} (hP : Delta0Pred M P) (hQ : Delta0Pred M Q) :
    Delta0Pred M (fun ρ => P ρ → Q ρ) :=
  (hP.and hQ.not).not.of_iff fun _ _ => by tauto

theorem iff {P Q : (ℕ → ZFSet.{u}) → Prop} (hP : Delta0Pred M P) (hQ : Delta0Pred M Q) :
    Delta0Pred M (fun ρ => P ρ ↔ Q ρ) :=
  ((hP.imp hQ).and (hQ.imp hP)).of_iff fun _ _ => by tauto

theorem reindex {P : (ℕ → ZFSet.{u}) → Prop} (hP : Delta0Pred M P) (f : ℕ → ℕ) :
    Delta0Pred M (fun ρ => P (ρ ∘ f)) := by
  obtain ⟨φ, σ, hΔ, hσ, h⟩ := hP
  refine ⟨φ.reindex (reindexInterleaveMap f), σ, hΔ.reindex _, hσ, fun ρ hρ => ?_⟩
  rw [realize_reindex, interleave_comp_reindexInterleaveMap]
  exact h (ρ ∘ f) (fun i => hρ (f i))

theorem spec {P : (ℕ → ZFSet.{u}) → Prop} (hP : Delta0Pred M P) {c : ZFSet.{u}} (hc : c ∈ M) :
    Delta0Pred M (fun ρ => P (envCons c ρ)) := by
  obtain ⟨φ, σ, hΔ, hσ, h⟩ := hP
  refine ⟨φ.reindex specParamMap, envCons c σ, hΔ.reindex _,
    fun i => by cases i with | zero => exact hc | succ i => exact hσ i, fun ρ hρ => ?_⟩
  rw [realize_reindex, interleave_comp_specParamMap]
  exact h (envCons c ρ) (fun i => by cases i with | zero => exact hc | succ i => exact hρ i)

theorem bex (hM : IsTransitiveClass M) (k : ℕ) {P : (ℕ → ZFSet.{u}) → Prop}
    (hP : Delta0Pred M P) :
    Delta0Pred M (fun ρ => ∃ x ∈ ρ k, P (envCons x ρ)) := by
  obtain ⟨φ, σ, hΔ, hσ, h⟩ := hP
  refine ⟨ZFFormula.bex (2 * k) (φ.reindex consInterleaveMap), σ,
    .bex (2 * k) (hΔ.reindex _), hσ, fun ρ hρ => ?_⟩
  rw [realize_bex_of_transitive hM (by simpa using hρ k)]
  simp only [interleave_even, realize_reindex, envCons_interleave_comp]
  refine exists_congr fun x => and_congr_right fun hx => ?_
  exact h (envCons x ρ) fun i => by
    cases i with | zero => exact hM (hρ k) hx | succ i => exact hρ i

theorem ball (hM : IsTransitiveClass M) (k : ℕ) {P : (ℕ → ZFSet.{u}) → Prop}
    (hP : Delta0Pred M P) :
    Delta0Pred M (fun ρ => ∀ x ∈ ρ k, P (envCons x ρ)) :=
  (bex hM k hP.not).not.of_iff fun _ _ => by simp

theorem bex_const (hM : IsTransitiveClass M) {c : ZFSet.{u}} (hc : c ∈ M)
    {P : (ℕ → ZFSet.{u}) → Prop} (hP : Delta0Pred M P) :
    Delta0Pred M (fun ρ => ∃ x ∈ c, P (envCons x ρ)) := by
  have h1 := hP.reindex (fun | 0 => 0 | n + 1 => n + 2)
  have h2 := (bex hM 0 h1).spec hc
  refine h2.of_iff fun ρ _ => ?_
  refine exists_congr fun x => and_congr_right fun _ => ?_
  have heq : (envCons x (envCons c ρ) ∘ fun | 0 => 0 | n + 1 => n + 2) = envCons x ρ := by
    funext i
    cases i <;> rfl
  rw [heq]

theorem ball_const (hM : IsTransitiveClass M) {c : ZFSet.{u}} (hc : c ∈ M)
    {P : (ℕ → ZFSet.{u}) → Prop} (hP : Delta0Pred M P) :
    Delta0Pred M (fun ρ => ∀ x ∈ c, P (envCons x ρ)) :=
  (bex_const hM hc hP.not).not.of_iff fun _ _ => by simp

end Delta0Pred

namespace DefinablePred

variable {M : Set ZFSet.{u}}

theorem of_iff {P Q : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P)
    (hiff : ∀ ρ, (∀ i, ρ i ∈ M) → (P ρ ↔ Q ρ)) : DefinablePred M Q := by
  obtain ⟨φ, σ, hσ, h⟩ := hP
  exact ⟨φ, σ, hσ, fun ρ hρ => (hiff ρ hρ).symm.trans (h ρ hρ)⟩

theorem mem (hM : M.Nonempty) (i j : ℕ) : DefinablePred M (fun ρ => ρ i ∈ ρ j) :=
  (Delta0Pred.mem hM i j).toDefinable

theorem eq (hM : M.Nonempty) (i j : ℕ) : DefinablePred M (fun ρ => ρ i = ρ j) :=
  (Delta0Pred.eq hM i j).toDefinable

theorem top (hM : M.Nonempty) : DefinablePred M (fun _ => True) :=
  (Delta0Pred.top hM).toDefinable

theorem bot (hM : M.Nonempty) : DefinablePred M (fun _ => False) :=
  (Delta0Pred.bot hM).toDefinable

theorem eq_const {c : ZFSet.{u}} (hc : c ∈ M) (i : ℕ) :
    DefinablePred M (fun ρ => ρ i = c) :=
  (Delta0Pred.eq_const hc i).toDefinable

theorem mem_const {c : ZFSet.{u}} (hc : c ∈ M) (i : ℕ) :
    DefinablePred M (fun ρ => ρ i ∈ c) :=
  (Delta0Pred.mem_const hc i).toDefinable

theorem const_mem {c : ZFSet.{u}} (hc : c ∈ M) (i : ℕ) :
    DefinablePred M (fun ρ => c ∈ ρ i) :=
  (Delta0Pred.const_mem hc i).toDefinable

theorem not {P : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) :
    DefinablePred M (fun ρ => ¬ P ρ) := by
  obtain ⟨φ, σ, hσ, h⟩ := hP
  exact ⟨.not φ, σ, hσ, fun ρ hρ => not_congr (h ρ hρ)⟩

theorem and {P Q : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) (hQ : DefinablePred M Q) :
    DefinablePred M (fun ρ => P ρ ∧ Q ρ) := by
  obtain ⟨φ₁, σ₁, hσ₁, h₁⟩ := hP
  obtain ⟨φ₂, σ₂, hσ₂, h₂⟩ := hQ
  refine ⟨.and (φ₁.reindex leftParamMap) (φ₂.reindex rightParamMap), interleave σ₁ σ₂,
    interleave_mem hσ₁ hσ₂, fun ρ hρ => ?_⟩
  simp only [realize_and, realize_reindex, interleave_comp_leftParamMap,
    interleave_comp_rightParamMap]
  exact and_congr (h₁ ρ hρ) (h₂ ρ hρ)

theorem or {P Q : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) (hQ : DefinablePred M Q) :
    DefinablePred M (fun ρ => P ρ ∨ Q ρ) :=
  (hP.not.and hQ.not).not.of_iff fun _ _ => by tauto

theorem imp {P Q : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) (hQ : DefinablePred M Q) :
    DefinablePred M (fun ρ => P ρ → Q ρ) :=
  (hP.and hQ.not).not.of_iff fun _ _ => by tauto

theorem iff {P Q : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) (hQ : DefinablePred M Q) :
    DefinablePred M (fun ρ => P ρ ↔ Q ρ) :=
  ((hP.imp hQ).and (hQ.imp hP)).of_iff fun _ _ => by tauto

theorem reindex {P : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) (f : ℕ → ℕ) :
    DefinablePred M (fun ρ => P (ρ ∘ f)) := by
  obtain ⟨φ, σ, hσ, h⟩ := hP
  refine ⟨φ.reindex (reindexInterleaveMap f), σ, hσ, fun ρ hρ => ?_⟩
  rw [realize_reindex, interleave_comp_reindexInterleaveMap]
  exact h (ρ ∘ f) (fun i => hρ (f i))

theorem spec {P : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) {c : ZFSet.{u}} (hc : c ∈ M) :
    DefinablePred M (fun ρ => P (envCons c ρ)) := by
  obtain ⟨φ, σ, hσ, h⟩ := hP
  refine ⟨φ.reindex specParamMap, envCons c σ,
    fun i => by cases i with | zero => exact hc | succ i => exact hσ i, fun ρ hρ => ?_⟩
  rw [realize_reindex, interleave_comp_specParamMap]
  exact h (envCons c ρ) (fun i => by cases i with | zero => exact hc | succ i => exact hρ i)

theorem ex {P : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) :
    DefinablePred M (fun ρ => ∃ x ∈ M, P (envCons x ρ)) := by
  obtain ⟨φ, σ, hσ, h⟩ := hP
  refine ⟨.ex (φ.reindex consInterleaveMap), σ, hσ, fun ρ hρ => ?_⟩
  simp only [realize_ex, realize_reindex, envCons_interleave_comp]
  refine exists_congr fun x => and_congr_right fun hx => ?_
  exact h (envCons x ρ) (fun i => by cases i with | zero => exact hx | succ i => exact hρ i)

theorem all {P : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) :
    DefinablePred M (fun ρ => ∀ x ∈ M, P (envCons x ρ)) :=
  (ex hP.not).not.of_iff fun _ _ => by simp

theorem bex (hM : IsTransitiveClass M) (k : ℕ) {P : (ℕ → ZFSet.{u}) → Prop}
    (hP : DefinablePred M P) :
    DefinablePred M (fun ρ => ∃ x ∈ ρ k, P (envCons x ρ)) := by
  obtain ⟨φ, σ, hσ, h⟩ := hP
  refine ⟨ZFFormula.bex (2 * k) (φ.reindex consInterleaveMap), σ, hσ, fun ρ hρ => ?_⟩
  rw [realize_bex_of_transitive hM (by simpa using hρ k)]
  simp only [interleave_even, realize_reindex, envCons_interleave_comp]
  refine exists_congr fun x => and_congr_right fun hx => ?_
  exact h (envCons x ρ) fun i => by
    cases i with | zero => exact hM (hρ k) hx | succ i => exact hρ i

theorem ball (hM : IsTransitiveClass M) (k : ℕ) {P : (ℕ → ZFSet.{u}) → Prop}
    (hP : DefinablePred M P) :
    DefinablePred M (fun ρ => ∀ x ∈ ρ k, P (envCons x ρ)) :=
  (bex hM k hP.not).not.of_iff fun _ _ => by simp

theorem bex_const (hM : IsTransitiveClass M) {c : ZFSet.{u}} (hc : c ∈ M)
    {P : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) :
    DefinablePred M (fun ρ => ∃ x ∈ c, P (envCons x ρ)) := by
  have h1 := hP.reindex (fun | 0 => 0 | n + 1 => n + 2)
  have h2 := (bex hM 0 h1).spec hc
  refine h2.of_iff fun ρ _ => ?_
  refine exists_congr fun x => and_congr_right fun _ => ?_
  have heq : (envCons x (envCons c ρ) ∘ fun | 0 => 0 | n + 1 => n + 2) = envCons x ρ := by
    funext i
    cases i <;> rfl
  rw [heq]

theorem ball_const (hM : IsTransitiveClass M) {c : ZFSet.{u}} (hc : c ∈ M)
    {P : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) :
    DefinablePred M (fun ρ => ∀ x ∈ c, P (envCons x ρ)) :=
  (bex_const hM hc hP.not).not.of_iff fun _ _ => by simp

end DefinablePred

/-! ### Arity-specialized definability and ZFC schema corollaries -/

/-- A unary predicate `P : ZFSet.{u} → Prop` is definable in `M` (with parameters). -/
def Definable1 (M : Set ZFSet.{u}) (P : ZFSet.{u} → Prop) : Prop :=
  DefinablePred M (fun ρ => P (ρ 0))

/-- A binary relation `P : ZFSet.{u} → ZFSet.{u} → Prop` is definable in `M` (with parameters). -/
def Definable2 (M : Set ZFSet.{u}) (P : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  DefinablePred M (fun ρ => P (ρ 0) (ρ 1))

/-- A ternary relation `P` is definable in `M` (with parameters). -/
def Definable3 (M : Set ZFSet.{u}) (P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  DefinablePred M (fun ρ => P (ρ 0) (ρ 1) (ρ 2))

namespace TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Separation in `M` for any `Definable1 M` predicate `P`. -/
theorem sep_mem_of_definable {P : ZFSet.{u} → Prop} (hP : Definable1 M P)
    {a : ZFSet.{u}} (ha : a ∈ M) : ZFSet.sep P a ∈ M := by
  obtain ⟨φ, σ, hσ, h⟩ := hP
  let ρ0 : ℕ → ZFSet.{u} := fun _ => ∅
  have hρ0 : ∀ i, ρ0 i ∈ M := fun _ => TransitiveModel.empty_mem M
  let ψ : ZFFormula := φ.reindex consInterleaveMap
  have hmem := TransitiveModel.sep_mem (M := M) (φ := ψ) (ρ := interleave ρ0 σ)
    (interleave_mem hρ0 hσ) ha
  have heq : ZFSet.sep P a = ZFSet.sep (fun x => Realize M ψ (envCons x (interleave ρ0 σ))) a := by
    ext x
    simp only [ZFSet.mem_sep, ψ, realize_reindex, envCons_interleave_comp]
    refine and_congr_right fun hx => ?_
    have hxM : x ∈ M := TransitiveModel.trans ha hx
    exact h (envCons x ρ0) (fun i => by cases i with | zero => exact hxM | succ i => exact hρ0 i)
  exact heq ▸ hmem

/-- Collection in `M` for any `Definable2 M` relation `P`. -/
theorem collection_of_definable {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 M P)
    {a : ZFSet.{u}} (ha : a ∈ M) (hex : ∀ x ∈ a, ∃ y ∈ M, P x y) :
    ∃ b ∈ M, ∀ x ∈ a, ∃ y ∈ b, P x y := by
  obtain ⟨φ, σ, hσ, h⟩ := hP
  let ρ0 : ℕ → ZFSet.{u} := fun _ => ∅
  have hρ0 : ∀ i, ρ0 i ∈ M := fun _ => TransitiveModel.empty_mem M
  -- Pull back `envCons x (envCons y (interleave ρ0 σ))`
  -- to `interleave (envCons x (envCons y ρ0)) σ`.
  let f2 : ℕ → ℕ := fun n =>
    match n with
    | 0 => 0
    | 2 => 1
    | n => if n % 2 = 0 then 2 * (n / 2 - 2) + 2 else 2 * (n / 2) + 3
  have hf2 : ∀ x y, envCons x (envCons y (interleave ρ0 σ)) ∘ f2 =
      interleave (envCons x (envCons y ρ0)) σ := by
    intro x y
    funext n
    rcases n with _ | _ | _ | m
    · simp [f2, interleave]
    · simp [f2, interleave]
    · simp [f2, interleave]
    · simp only [Function.comp_apply, f2, interleave]
      by_cases hpar : (m + 3) % 2 = 0
      · have hk : (m + 3) / 2 = ((m + 3) / 2 - 2) + 2 := by omega
        simp only [hpar, ↓reduceIte]
        change envCons x (envCons y (interleave ρ0 σ)) ((2 * ((m + 3) / 2 - 2) + 1) + 1) = _
        rw [envCons_succ, envCons_succ, interleave_even, hk, envCons_succ, envCons_succ]
      · simp only [hpar, ↓reduceIte]
        change envCons x (envCons y (interleave ρ0 σ)) (((2 * ((m + 3) / 2) + 1) + 1) + 1) = _
        rw [envCons_succ, envCons_succ, interleave_odd]
  let ψ : ZFFormula := φ.reindex f2
  have hiff : ∀ x ∈ M, ∀ y ∈ M,
      P x y ↔ Realize M ψ (envCons x (envCons y (interleave ρ0 σ))) := by
    intro x hx y hy
    simp only [ψ, realize_reindex, hf2]
    exact h (envCons x (envCons y ρ0)) (fun i => by
      rcases i with _ | _ | i
      · exact hx
      · exact hy
      · exact hρ0 i)
  have hex' : ∀ x ∈ a, ∃ y ∈ M, Realize M ψ (envCons x (envCons y (interleave ρ0 σ))) := by
    intro x hx
    obtain ⟨y, hyM, hxy⟩ := hex x hx
    exact ⟨y, hyM, (hiff x (TransitiveModel.trans ha hx) y hyM).mp hxy⟩
  obtain ⟨b, hbM, hb⟩ := TransitiveModel.collection ψ (interleave ρ0 σ)
    (interleave_mem hρ0 hσ) a ha hex'
  refine ⟨b, hbM, fun x hx => ?_⟩
  obtain ⟨y, hyb, hxy⟩ := hb x hx
  exact ⟨y, hyb, (hiff x (TransitiveModel.trans ha hx) y (TransitiveModel.trans hbM hyb)).mpr hxy⟩

/-- Replacement in `M` for any `Definable2 M` functional relation `P`. -/
theorem replacement_of_definable {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 M P)
    {a : ZFSet.{u}} (ha : a ∈ M) (hfun : ∀ x ∈ a, ∃! y, y ∈ M ∧ P x y) :
    ∃ b ∈ M, ∀ y : ZFSet.{u}, y ∈ b ↔ y ∈ M ∧ ∃ x ∈ a, P x y := by
  have hex : ∀ x ∈ a, ∃ y ∈ M, P x y := fun x hx =>
    let ⟨y, hy, _⟩ := hfun x hx
    ⟨y, hy⟩
  obtain ⟨c, hcM, hc⟩ := collection_of_definable hP ha hex
  have hQ : Definable1 M (fun y => ∃ x ∈ a, P x y) := by
    have hP' : DefinablePred M (fun ρ => P (ρ 0) (ρ 1)) := hP
    exact DefinablePred.bex_const TransitiveModel.trans ha hP'
  refine ⟨ZFSet.sep (fun y => ∃ x ∈ a, P x y) c, sep_mem_of_definable hQ hcM, fun y => ?_⟩
  rw [ZFSet.mem_sep]
  refine ⟨fun ⟨hyc, h⟩ => ⟨TransitiveModel.trans hcM hyc, h⟩,
    fun ⟨hyM, x, hx, hxy⟩ => ⟨?_, x, hx, hxy⟩⟩
  obtain ⟨y', hy'c, hxy'⟩ := hc x hx
  have hy'M : y' ∈ M := TransitiveModel.trans hcM hy'c
  obtain ⟨z, _, hzuniq⟩ := hfun x hx
  have hyz : y = z := hzuniq y ⟨hyM, hxy⟩
  have hy'z : y' = z := hzuniq y' ⟨hy'M, hxy'⟩
  exact hyz.symm ▸ hy'z ▸ hy'c

end TransitiveModel

/-! ### Concrete `Δ₀` Formulas for Basic Set-Theoretic Predicates -/

namespace ZFFormula

/-- `v_i ⊆ v_j`, i.e. `∀ x ∈ v_i, x ∈ v_j`. -/
def subset (i j : ℕ) : ZFFormula :=
  ball i (.mem 0 (j + 1))

theorem isDelta0_subset (i j : ℕ) : IsDelta0Formula (subset i j) :=
  .ball i (.mem 0 (j + 1))

theorem realize_subset {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {i j : ℕ} {ρ : ℕ → ZFSet.{u}} (hi : ρ i ∈ M) :
    Realize M (subset i j) ρ ↔ ρ i ⊆ ρ j := by
  rw [subset, realize_ball_of_transitive hM hi]
  rfl

/-- `v_i = ∅`, i.e. `∀ x ∈ v_i, ⊥`. -/
def isEmpty (i : ℕ) : ZFFormula :=
  ball i bot

theorem isDelta0_isEmpty (i : ℕ) : IsDelta0Formula (isEmpty i) :=
  .ball i .bot

theorem realize_isEmpty {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {i : ℕ} {ρ : ℕ → ZFSet.{u}} (hi : ρ i ∈ M) :
    Realize M (isEmpty i) ρ ↔ ρ i = ∅ := by
  rw [isEmpty, realize_ball_of_transitive hM hi]
  simp [realize_bot, ZFSet.eq_empty]

/-- `v_u = {v_x, v_y}`. -/
def isUPair (x y u : ℕ) : ZFFormula :=
  .and (.and (.mem x u) (.mem y u))
    (ball u ((ZFFormula.eq 0 (x + 1)).or (ZFFormula.eq 0 (y + 1))))

theorem isDelta0_isUPair (x y u : ℕ) : IsDelta0Formula (isUPair x y u) :=
  .and (.and (.mem x u) (.mem y u)) (.ball u (.or (.eq 0 (x + 1)) (.eq 0 (y + 1))))

theorem realize_isUPair {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {x y u : ℕ} {ρ : ℕ → ZFSet.{u}} (hu : ρ u ∈ M) :
    Realize M (isUPair x y u) ρ ↔ ρ u = ({ρ x, ρ y} : ZFSet.{u}) := by
  rw [isUPair, realize_and, realize_and, realize_mem, realize_mem,
    realize_ball_of_transitive hM hu]
  simp only [realize_or, realize_eq, envCons_zero, envCons_succ]
  constructor
  · rintro ⟨⟨hx, hy⟩, hall⟩
    ext z
    rw [ZFSet.mem_pair]
    exact ⟨hall z, by rintro (rfl | rfl) <;> assumption⟩
  · intro h
    rw [ZFSet.ext_iff] at h
    exact ⟨⟨(h _).mpr (ZFSet.mem_pair.mpr (Or.inl rfl)),
      (h _).mpr (ZFSet.mem_pair.mpr (Or.inr rfl))⟩,
      fun z hz => ZFSet.mem_pair.mp ((h z).mp hz)⟩

/-- `v_s = {v_x}`. -/
def isSingleton (x s : ℕ) : ZFFormula :=
  isUPair x x s

theorem isDelta0_isSingleton (x s : ℕ) : IsDelta0Formula (isSingleton x s) :=
  isDelta0_isUPair x x s

theorem realize_isSingleton {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {x s : ℕ} {ρ : ℕ → ZFSet.{u}} (hs : ρ s ∈ M) :
    Realize M (isSingleton x s) ρ ↔ ρ s = ({ρ x} : ZFSet.{u}) := by
  rw [isSingleton, realize_isUPair hM hs, ZFSet.pair_eq_singleton]

/-- `v_p = ZFSet.pair v_x v_y = { {v_x}, {v_x, v_y} }`. -/
def isPair (x y p : ℕ) : ZFFormula :=
  .and
    (bex p (isSingleton (x + 1) 0))
    (.and
      (bex p (isUPair (x + 1) (y + 1) 0))
      (ball p ((isSingleton (x + 1) 0).or (isUPair (x + 1) (y + 1) 0))))

theorem isDelta0_isPair (x y p : ℕ) : IsDelta0Formula (isPair x y p) :=
  .and (.bex p (isDelta0_isSingleton _ _))
    (.and (.bex p (isDelta0_isUPair _ _ _))
      (.ball p (.or (isDelta0_isSingleton _ _) (isDelta0_isUPair _ _ _))))

theorem realize_isPair {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {x y p : ℕ} {ρ : ℕ → ZFSet.{u}} (hp : ρ p ∈ M) :
    Realize M (isPair x y p) ρ ↔ ρ p = ZFSet.pair (ρ x) (ρ y) := by
  rw [isPair, realize_and, realize_and, realize_bex_of_transitive hM hp,
    realize_bex_of_transitive hM hp, realize_ball_of_transitive hM hp]
  have h1 : ∀ z ∈ ρ p, Realize M (isSingleton (x + 1) 0) (envCons z ρ) ↔ z = {ρ x} :=
    fun z hz => realize_isSingleton hM (hM hp hz)
  have h2 : ∀ z ∈ ρ p, Realize M (isUPair (x + 1) (y + 1) 0) (envCons z ρ) ↔ z = {ρ x, ρ y} :=
    fun z hz => realize_isUPair hM (hM hp hz)
  constructor
  · rintro ⟨⟨a, ha, ha'⟩, ⟨b, hb, hb'⟩, hall⟩
    rw [h1 a ha] at ha'
    rw [h2 b hb] at hb'
    ext z
    simp only [ZFSet.pair, ZFSet.mem_pair]
    constructor
    · intro hz
      have h' := hall z hz
      rw [realize_or, h1 z hz, h2 z hz] at h'
      exact h'
    · rintro (rfl | rfl)
      · exact ha' ▸ ha
      · exact hb' ▸ hb
  · intro heq
    refine ⟨⟨{ρ x}, ?_, ?_⟩, ⟨{ρ x, ρ y}, ?_, ?_⟩, ?_⟩
    · rw [heq, ZFSet.pair]; exact ZFSet.mem_pair.mpr (Or.inl rfl)
    · rw [h1 _ (by rw [heq, ZFSet.pair]; exact ZFSet.mem_pair.mpr (Or.inl rfl))]
    · rw [heq, ZFSet.pair]; exact ZFSet.mem_pair.mpr (Or.inr rfl)
    · rw [h2 _ (by rw [heq, ZFSet.pair]; exact ZFSet.mem_pair.mpr (Or.inr rfl))]
    · intro z hz
      rw [realize_or, h1 z hz, h2 z hz]
      rw [heq, ZFSet.pair, ZFSet.mem_pair] at hz
      exact hz

/-- `v_y = insert v_x v_x` (ordinal successor). -/
def isSucc (x y : ℕ) : ZFFormula :=
  .and (.mem x y)
    (.and (subset x y)
      (ball y ((ZFFormula.eq 0 (x + 1)).or (ZFFormula.mem 0 (x + 1)))))

theorem isDelta0_isSucc (x y : ℕ) : IsDelta0Formula (isSucc x y) :=
  .and (.mem x y) (.and (isDelta0_subset x y) (.ball y (.or (.eq 0 (x + 1)) (.mem 0 (x + 1)))))

theorem realize_isSucc {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {x y : ℕ} {ρ : ℕ → ZFSet.{u}} (hx : ρ x ∈ M) (hy : ρ y ∈ M) :
    Realize M (isSucc x y) ρ ↔ ρ y = insert (ρ x) (ρ x) := by
  rw [isSucc, realize_and, realize_and, realize_mem, realize_subset hM hx,
    realize_ball_of_transitive hM hy]
  simp only [realize_or, realize_eq, realize_mem, envCons_zero, envCons_succ]
  constructor
  · rintro ⟨hxy, hsub, hall⟩
    ext z
    rw [ZFSet.mem_insert_iff]
    exact ⟨hall z, fun h => h.elim (fun h => h ▸ hxy) (fun h => hsub h)⟩
  · intro h
    rw [ZFSet.ext_iff] at h
    exact ⟨(h _).mpr (ZFSet.mem_insert_iff.mpr (Or.inl rfl)),
      fun z hz => (h z).mpr (ZFSet.mem_insert_iff.mpr (Or.inr hz)),
      fun z hz => ZFSet.mem_insert_iff.mp ((h z).mp hz)⟩

/-- `ZFSet.IsTransitive v_x`: every element of `v_x` is a subset of `v_x`. -/
def isTransitive (x : ℕ) : ZFFormula :=
  ball x (subset 0 (x + 1))

theorem isDelta0_isTransitive (x : ℕ) : IsDelta0Formula (isTransitive x) :=
  .ball x (isDelta0_subset 0 (x + 1))

theorem realize_isTransitive {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {x : ℕ} {ρ : ℕ → ZFSet.{u}} (hx : ρ x ∈ M) :
    Realize M (isTransitive x) ρ ↔ ZFSet.IsTransitive (ρ x) := by
  rw [isTransitive, realize_ball_of_transitive hM hx]
  refine forall_congr' fun y => imp_congr_right fun hy => ?_
  exact realize_subset hM (hM hx hy)

/-- `ZFSet.IsOrdinal v_x`: transitive set of transitive sets. -/
def isOrdinal (x : ℕ) : ZFFormula :=
  .and (isTransitive x) (ball x (isTransitive 0))

theorem isDelta0_isOrdinal (x : ℕ) : IsDelta0Formula (isOrdinal x) :=
  .and (isDelta0_isTransitive x) (.ball x (isDelta0_isTransitive 0))

theorem realize_isOrdinal {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {x : ℕ} {ρ : ℕ → ZFSet.{u}} (hx : ρ x ∈ M) :
    Realize M (isOrdinal x) ρ ↔ ZFSet.IsOrdinal (ρ x) := by
  rw [isOrdinal, realize_and, realize_isTransitive hM hx, realize_ball_of_transitive hM hx,
    ZFSet.isOrdinal_iff_forall_mem_isTransitive]
  refine and_congr_right fun _ => forall_congr' fun y => imp_congr_right fun hy => ?_
  exact realize_isTransitive hM (hM hx hy)

/-- `ZFSet.IsFunc v_a v_b v_f`: `v_f` is a ZFC function from `v_a` to `v_b`. -/
def isFunc (a b f : ℕ) : ZFFormula :=
  .and
    (ball f (bex (a + 1) (bex (b + 2) (isPair 1 0 2))))
    (ball a
      (bex (b + 1)
        (.and
          (bex (f + 2) (isPair 2 1 0))
          (ball (b + 2)
            ((bex (f + 3) (isPair 3 1 0)).imp (.eq 0 1))))))

theorem isDelta0_isFunc (a b f : ℕ) : IsDelta0Formula (isFunc a b f) :=
  .and
    (.ball f (.bex _ (.bex _ (isDelta0_isPair _ _ _))))
    (.ball a (.bex _ (.and (.bex _ (isDelta0_isPair _ _ _))
      (.ball _ (.imp (.bex _ (isDelta0_isPair _ _ _)) (.eq 0 1))))))

theorem realize_isFunc {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {a b f : ℕ} {ρ : ℕ → ZFSet.{u}} (ha : ρ a ∈ M) (hb : ρ b ∈ M) (hf : ρ f ∈ M) :
    Realize M (isFunc a b f) ρ ↔ ZFSet.IsFunc (ρ a) (ρ b) (ρ f) := by
  rw [isFunc, realize_and, realize_ball_of_transitive hM hf, realize_ball_of_transitive hM ha]
  unfold ZFSet.IsFunc
  have hsub : (∀ z ∈ ρ f, Realize M (bex (a + 1) (bex (b + 2) (isPair 1 0 2))) (envCons z ρ)) ↔
      ρ f ⊆ ZFSet.prod (ρ a) (ρ b) := by
    refine forall_congr' fun z => imp_congr_right fun hz => ?_
    rw [realize_bex_of_transitive hM (by simpa using ha), ZFSet.mem_prod]
    refine exists_congr fun x => and_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hM (by simpa using hb)]
    refine exists_congr fun y => and_congr_right fun _ => ?_
    exact realize_isPair hM (hM hf hz)
  rw [hsub]
  refine and_congr_right fun hfp => forall_congr' fun x => imp_congr_right fun hx => ?_
  rw [realize_bex_of_transitive hM (by simpa using hb)]
  constructor
  · rintro ⟨w, _, hconj⟩
    rw [realize_and, realize_bex_of_transitive hM (by simpa using hf),
      realize_ball_of_transitive hM (by simpa using hb)] at hconj
    obtain ⟨⟨p, hpf, hp⟩, huniq⟩ := hconj
    rw [realize_isPair hM (hM hf hpf)] at hp
    simp only [envCons_zero, envCons_succ] at hp
    have hxw : ZFSet.pair x w ∈ ρ f := hp ▸ hpf
    refine ⟨w, hxw, fun w' hxw' => ?_⟩
    have hw'b : w' ∈ ρ b := (ZFSet.pair_mem_prod.mp (hfp hxw')).2
    have h' := huniq w' hw'b
    rw [realize_imp, realize_bex_of_transitive hM (by simpa using hf), realize_eq] at h'
    exact h' ⟨ZFSet.pair x w', hxw', (realize_isPair hM (hM hf hxw')).mpr rfl⟩
  · rintro ⟨w, hxw, huniq⟩
    have hwb : w ∈ ρ b := (ZFSet.pair_mem_prod.mp (hfp hxw)).2
    refine ⟨w, hwb, ?_⟩
    rw [realize_and, realize_bex_of_transitive hM (by simpa using hf),
      realize_ball_of_transitive hM (by simpa using hb)]
    refine ⟨⟨ZFSet.pair x w, hxw, (realize_isPair hM (hM hf hxw)).mpr rfl⟩, fun w' _ => ?_⟩
    rw [realize_imp, realize_bex_of_transitive hM (by simpa using hf), realize_eq]
    rintro ⟨p, hpf, hp⟩
    rw [realize_isPair hM (hM hf hpf)] at hp
    simp only [envCons_zero, envCons_succ] at hp
    rw [hp] at hpf
    exact huniq w' hpf

end ZFFormula

end TopologyByExample.Forcing

end

end _Consolidated_003

-- Source: TopologyByExample.Forcing.Internal.Basic
section _Consolidated_004

/-!
# Basic Set Operations, Relations, and Functions inside Transitive Models

This file develops basic ZFC operations parametrically over any `[TransitiveModel M]`:

* `Delta0Pred` / `DefinablePred` wrappers for subset, ordered pairs, ordinals, and functions.
* Closure of `M` under `∩`, `\`, `⋂₀`, Cartesian products `ZFSet.prod`, `ZFSet.pairSep`,
  and relative function spaces `funsIn M x y`.
* Domain `dom`, range `ran`, function predicate `IsFunction`, evaluation `apply`,
  restriction `restrict`, and definable function construction `mkFuncIn`, all proved closed in `M`
  and `Δ₀`-definable.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-! ### `Delta0Pred` and `DefinablePred` Combinators for Concrete Predicates -/

namespace Delta0Pred

variable {M : Set ZFSet.{u}}

theorem subset (hM : IsTransitiveClass M) (hne : M.Nonempty) (i j : ℕ) :
    Delta0Pred M (fun ρ => ρ i ⊆ ρ j) := by
  obtain ⟨c, hc⟩ := hne
  refine ⟨ZFFormula.subset (2 * i) (2 * j), fun _ => c, isDelta0_subset _ _, fun _ => hc,
    fun ρ hρ => ?_⟩
  rw [realize_subset hM (by simpa using hρ i)]
  simp

theorem isEmpty (hM : IsTransitiveClass M) (hne : M.Nonempty) (i : ℕ) :
    Delta0Pred M (fun ρ => ρ i = ∅) := by
  obtain ⟨c, hc⟩ := hne
  refine ⟨ZFFormula.isEmpty (2 * i), fun _ => c, isDelta0_isEmpty _, fun _ => hc, fun ρ hρ => ?_⟩
  rw [realize_isEmpty hM (by simpa using hρ i)]
  simp

theorem isUPair (hM : IsTransitiveClass M) (hne : M.Nonempty) (x y u : ℕ) :
    Delta0Pred M (fun ρ => ρ u = ({ρ x, ρ y} : ZFSet.{u})) := by
  obtain ⟨c, hc⟩ := hne
  refine ⟨ZFFormula.isUPair (2 * x) (2 * y) (2 * u), fun _ => c, isDelta0_isUPair _ _ _,
    fun _ => hc, fun ρ hρ => ?_⟩
  rw [realize_isUPair hM (by simpa using hρ u)]
  simp

theorem isPair (hM : IsTransitiveClass M) (hne : M.Nonempty) (x y p : ℕ) :
    Delta0Pred M (fun ρ => ρ p = ZFSet.pair (ρ x) (ρ y)) := by
  obtain ⟨c, hc⟩ := hne
  refine ⟨ZFFormula.isPair (2 * x) (2 * y) (2 * p), fun _ => c, isDelta0_isPair _ _ _,
    fun _ => hc, fun ρ hρ => ?_⟩
  rw [realize_isPair hM (by simpa using hρ p)]
  simp

theorem isSucc (hM : IsTransitiveClass M) (hne : M.Nonempty) (x y : ℕ) :
    Delta0Pred M (fun ρ => ρ y = insert (ρ x) (ρ x)) := by
  obtain ⟨c, hc⟩ := hne
  refine ⟨ZFFormula.isSucc (2 * x) (2 * y), fun _ => c, isDelta0_isSucc _ _, fun _ => hc,
    fun ρ hρ => ?_⟩
  rw [realize_isSucc hM (by simpa using hρ x) (by simpa using hρ y)]
  simp

theorem isTransitive (hM : IsTransitiveClass M) (hne : M.Nonempty) (x : ℕ) :
    Delta0Pred M (fun ρ => ZFSet.IsTransitive (ρ x)) := by
  obtain ⟨c, hc⟩ := hne
  refine ⟨ZFFormula.isTransitive (2 * x), fun _ => c, isDelta0_isTransitive _, fun _ => hc,
    fun ρ hρ => ?_⟩
  rw [realize_isTransitive hM (by simpa using hρ x)]
  simp

theorem isOrdinal (hM : IsTransitiveClass M) (hne : M.Nonempty) (x : ℕ) :
    Delta0Pred M (fun ρ => ZFSet.IsOrdinal (ρ x)) := by
  obtain ⟨c, hc⟩ := hne
  refine ⟨ZFFormula.isOrdinal (2 * x), fun _ => c, isDelta0_isOrdinal _, fun _ => hc,
    fun ρ hρ => ?_⟩
  rw [realize_isOrdinal hM (by simpa using hρ x)]
  simp

theorem isFunc (hM : IsTransitiveClass M) (hne : M.Nonempty) (a b f : ℕ) :
    Delta0Pred M (fun ρ => ZFSet.IsFunc (ρ a) (ρ b) (ρ f)) := by
  obtain ⟨c, hc⟩ := hne
  refine ⟨ZFFormula.isFunc (2 * a) (2 * b) (2 * f), fun _ => c, isDelta0_isFunc _ _ _,
    fun _ => hc, fun ρ hρ => ?_⟩
  rw [realize_isFunc hM (by simpa using hρ a) (by simpa using hρ b) (by simpa using hρ f)]
  simp

/-- `ZFSet.pair (ρ x) (ρ y) ∈ ρ r` is `Δ₀`. -/
theorem pair_mem (hM : IsTransitiveClass M) (hne : M.Nonempty) (x y r : ℕ) :
    Delta0Pred M (fun ρ => ZFSet.pair (ρ x) (ρ y) ∈ ρ r) := by
  have h : Delta0Pred M (fun ρ => ∃ p ∈ ρ r, p = ZFSet.pair (ρ x) (ρ y)) :=
    bex hM r (isPair hM hne (x + 1) (y + 1) 0)
  exact h.of_iff fun ρ _ => ⟨fun ⟨p, hp, hpeq⟩ => hpeq ▸ hp, fun hp => ⟨_, hp, rfl⟩⟩

/-- `ZFSet.pair (ρ x) (ρ y) ∈ c` for a fixed constant `c ∈ M` is `Δ₀`. -/
theorem pair_mem_const (hM : IsTransitiveClass M) (hne : M.Nonempty) {c : ZFSet.{u}}
    (hc : c ∈ M) (x y : ℕ) :
    Delta0Pred M (fun ρ => ZFSet.pair (ρ x) (ρ y) ∈ c) := by
  have h : Delta0Pred M (fun ρ => ∃ p ∈ c, p = ZFSet.pair (ρ x) (ρ y)) :=
    bex_const hM hc (isPair hM hne (x + 1) (y + 1) 0)
  exact h.of_iff fun ρ _ => ⟨fun ⟨p, hp, hpeq⟩ => hpeq ▸ hp, fun hp => ⟨_, hp, rfl⟩⟩

end Delta0Pred

/-! ### Closure of Basic Set Operations in `TransitiveModel M` -/

namespace TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem inter_mem {x y : ZFSet.{u}} (hx : x ∈ M) (hy : y ∈ M) : x ∩ y ∈ M := by
  rw [← ZFSet.sep_mem]
  exact sep_mem_of_definable (DefinablePred.mem_const hy 0) hx

theorem sdiff_mem {x y : ZFSet.{u}} (hx : x ∈ M) (hy : y ∈ M) : x \ y ∈ M := by
  rw [← ZFSet.sep_notMem]
  have hP : Definable1 M (fun z => z ∉ y) := (DefinablePred.mem_const hy 0).not
  exact sep_mem_of_definable hP hx

theorem sInter_mem {x : ZFSet.{u}} (hx : x ∈ M) : ZFSet.sInter x ∈ M := by
  unfold ZFSet.sInter
  have hP : Definable1 M (fun y => ∀ z ∈ x, y ∈ z) :=
    DefinablePred.ball_const TransitiveModel.trans hx
      (DefinablePred.mem TransitiveModel.nonempty 1 0)
  exact sep_mem_of_definable hP (TransitiveModel.sUnion_mem hx)

/-- Cartesian product `ZFSet.prod x y` lies in `M` whenever `x, y ∈ M`. -/
theorem prod_mem {x y : ZFSet.{u}} (hx : x ∈ M) (hy : y ∈ M) : ZFSet.prod x y ∈ M := by
  let U := powersetIn M (powersetIn M (x ∪ y))
  have hU : U ∈ M := powersetIn_mem (powersetIn_mem (union_mem hx hy))
  have hP : Definable1 M (fun z => ∃ a ∈ x, ∃ b ∈ y, z = ZFSet.pair a b) :=
    (Delta0Pred.bex_const TransitiveModel.trans hx
      (Delta0Pred.bex_const TransitiveModel.trans hy
        (Delta0Pred.isPair TransitiveModel.trans TransitiveModel.nonempty 1 0 2))).toDefinable
  have hsep : ZFSet.sep (fun z => ∃ a ∈ x, ∃ b ∈ y, z = ZFSet.pair a b) U ∈ M :=
    sep_mem_of_definable hP hU
  have heq : ZFSet.prod x y = ZFSet.sep (fun z => ∃ a ∈ x, ∃ b ∈ y, z = ZFSet.pair a b) U := by
    ext z
    rw [ZFSet.mem_prod, ZFSet.mem_sep]
    refine ⟨fun h => ⟨?_, h⟩, And.right⟩
    obtain ⟨a, hax, b, hby, rfl⟩ := h
    have haM : a ∈ M := TransitiveModel.trans hx hax
    have hbM : b ∈ M := TransitiveModel.trans hy hby
    rw [mem_powersetIn (powersetIn_mem (union_mem hx hy))]
    refine ⟨pair_mem haM hbM, fun w hw => ?_⟩
    rw [mem_powersetIn (union_mem hx hy)]
    rw [ZFSet.pair, ZFSet.mem_pair] at hw
    rcases hw with rfl | rfl
    · refine ⟨singleton_mem haM, fun t ht => ?_⟩
      rw [ZFSet.mem_singleton] at ht
      exact ZFSet.mem_union.mpr (Or.inl (ht ▸ hax))
    · refine ⟨TransitiveModel.upair_mem haM hbM, fun t ht => ?_⟩
      rw [ZFSet.mem_pair] at ht
      exact ZFSet.mem_union.mpr (ht.elim (fun h => Or.inl (h ▸ hax)) (fun h => Or.inr (h ▸ hby)))
  exact heq ▸ hsep

/-- `ZFSet.pairSep P x y` lies in `M` for any `Definable2 M` relation `P` and `x, y ∈ M`. -/
theorem pairSep_mem {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 M P)
    {x y : ZFSet.{u}} (hx : x ∈ M) (hy : y ∈ M) : ZFSet.pairSep P x y ∈ M := by
  have hQ : Definable1 M (fun z => ∃ a ∈ x, ∃ b ∈ y, z = ZFSet.pair a b ∧ P a b) := by
    have h1 : DefinablePred M (fun ρ => ρ 2 = ZFSet.pair (ρ 1) (ρ 0) ∧ P (ρ 1) (ρ 0)) :=
      (Delta0Pred.isPair TransitiveModel.trans TransitiveModel.nonempty 1 0 2).toDefinable.and
        (hP.reindex (fun | 0 => 1 | 1 => 0 | n => n))
    exact DefinablePred.bex_const TransitiveModel.trans hx
      (DefinablePred.bex_const TransitiveModel.trans hy h1)
  have hsep : ZFSet.sep (fun z => ∃ a ∈ x, ∃ b ∈ y, z = ZFSet.pair a b ∧ P a b)
      (ZFSet.prod x y) ∈ M :=
    sep_mem_of_definable hQ (prod_mem hx hy)
  have heq : ZFSet.pairSep P x y =
      ZFSet.sep (fun z => ∃ a ∈ x, ∃ b ∈ y, z = ZFSet.pair a b ∧ P a b) (ZFSet.prod x y) := by
    ext z
    rw [ZFSet.mem_pairSep, ZFSet.mem_sep, ZFSet.mem_prod]
    exact ⟨fun ⟨a, ha, b, hb, hz, hp⟩ => ⟨⟨a, ha, b, hb, hz⟩, a, ha, b, hb, hz, hp⟩, And.right⟩
  exact heq ▸ hsep

/-- The set of ZFC functions `x → y` belonging to `M`. -/
def funsIn (M : Set ZFSet.{u}) [TransitiveModel M] (x y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (ZFSet.IsFunc x y) (powersetIn M (ZFSet.prod x y))

theorem funsIn_mem {x y : ZFSet.{u}} (hx : x ∈ M) (hy : y ∈ M) : funsIn M x y ∈ M := by
  unfold funsIn
  have hP : Definable1 M (fun f => ZFSet.IsFunc x y f) := by
    have h0 := (Delta0Pred.isFunc (M := M) TransitiveModel.trans TransitiveModel.nonempty
      0 1 2).toDefinable
    exact ((h0.spec hx).spec hy)
  exact sep_mem_of_definable hP (powersetIn_mem (prod_mem hx hy))

theorem mem_funsIn {x y f : ZFSet.{u}} (hx : x ∈ M) (hy : y ∈ M) :
    f ∈ funsIn M x y ↔ f ∈ M ∧ ZFSet.IsFunc x y f := by
  unfold funsIn
  rw [ZFSet.mem_sep, mem_powersetIn (prod_mem hx hy)]
  exact ⟨fun ⟨⟨hfM, _⟩, hfunc⟩ => ⟨hfM, hfunc⟩, fun ⟨hfM, hfunc⟩ => ⟨⟨hfM, hfunc.1⟩, hfunc⟩⟩

end TransitiveModel

/-! ### Domain, Range, Functions, Evaluation, and Restriction -/

/-- Domain of a ZFC relation `r`: `{a | ∃ b, pair a b ∈ r}`. -/
def dom (r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun a => ∃ b ∈ ZFSet.sUnion (ZFSet.sUnion r), ZFSet.pair a b ∈ r)
    (ZFSet.sUnion (ZFSet.sUnion r))

/-- Range of a ZFC relation `r`: `{b | ∃ a, pair a b ∈ r}`. -/
def ran (r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun b => ∃ a ∈ ZFSet.sUnion (ZFSet.sUnion r), ZFSet.pair a b ∈ r)
    (ZFSet.sUnion (ZFSet.sUnion r))

theorem fst_mem_sUnion_sUnion {a b r : ZFSet.{u}} (h : ZFSet.pair a b ∈ r) :
    a ∈ ZFSet.sUnion (ZFSet.sUnion r) := by
  rw [ZFSet.mem_sUnion]
  refine ⟨{a}, ?_, ZFSet.mem_singleton.mpr rfl⟩
  rw [ZFSet.mem_sUnion]
  exact ⟨ZFSet.pair a b, h, ZFSet.mem_pair.mpr (Or.inl rfl)⟩

theorem snd_mem_sUnion_sUnion {a b r : ZFSet.{u}} (h : ZFSet.pair a b ∈ r) :
    b ∈ ZFSet.sUnion (ZFSet.sUnion r) := by
  rw [ZFSet.mem_sUnion]
  refine ⟨{a, b}, ?_, ZFSet.mem_pair.mpr (Or.inr rfl)⟩
  rw [ZFSet.mem_sUnion]
  exact ⟨ZFSet.pair a b, h, ZFSet.mem_pair.mpr (Or.inr rfl)⟩

@[simp]
theorem mem_dom {a r : ZFSet.{u}} : a ∈ dom r ↔ ∃ b, ZFSet.pair a b ∈ r := by
  unfold dom
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨_, b, _, h⟩
    exact ⟨b, h⟩
  · rintro ⟨b, h⟩
    exact ⟨fst_mem_sUnion_sUnion h, b, snd_mem_sUnion_sUnion h, h⟩

@[simp]
theorem mem_ran {b r : ZFSet.{u}} : b ∈ ran r ↔ ∃ a, ZFSet.pair a b ∈ r := by
  unfold ran
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨_, a, _, h⟩
    exact ⟨a, h⟩
  · rintro ⟨a, h⟩
    exact ⟨snd_mem_sUnion_sUnion h, a, fst_mem_sUnion_sUnion h, h⟩

theorem dom_mem {M : Set ZFSet.{u}} [TransitiveModel M] {r : ZFSet.{u}} (hr : r ∈ M) :
    dom r ∈ M := by
  unfold dom
  have huu : ZFSet.sUnion (ZFSet.sUnion r) ∈ M :=
    TransitiveModel.sUnion_mem (TransitiveModel.sUnion_mem hr)
  have hP : Definable1 M (fun a => ∃ b ∈ ZFSet.sUnion (ZFSet.sUnion r), ZFSet.pair a b ∈ r) :=
    (Delta0Pred.bex_const TransitiveModel.trans huu
      (Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty hr 1 0)).toDefinable
  exact TransitiveModel.sep_mem_of_definable hP huu

theorem ran_mem {M : Set ZFSet.{u}} [TransitiveModel M] {r : ZFSet.{u}} (hr : r ∈ M) :
    ran r ∈ M := by
  unfold ran
  have huu : ZFSet.sUnion (ZFSet.sUnion r) ∈ M :=
    TransitiveModel.sUnion_mem (TransitiveModel.sUnion_mem hr)
  have hP : Definable1 M (fun b => ∃ a ∈ ZFSet.sUnion (ZFSet.sUnion r), ZFSet.pair a b ∈ r) :=
    (Delta0Pred.bex_const TransitiveModel.trans huu
      (Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty hr 0 1)).toDefinable
  exact TransitiveModel.sep_mem_of_definable hP huu

/-- A ZFC set `f` is a function (untyped: a set of ordered pairs with unique values). -/
def IsFunction (f : ZFSet.{u}) : Prop :=
  (∀ p ∈ f, ∃ a b, p = ZFSet.pair a b) ∧
  ∀ a b₁ b₂, ZFSet.pair a b₁ ∈ f → ZFSet.pair a b₂ ∈ f → b₁ = b₂

theorem IsFunction.isFunc_dom_ran {f : ZFSet.{u}} (hf : IsFunction f) :
    ZFSet.IsFunc (dom f) (ran f) f := by
  refine ⟨fun p hp => ?_, fun a ha => ?_⟩
  · obtain ⟨a, b, rfl⟩ := hf.1 p hp
    exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨b, hp⟩, mem_ran.mpr ⟨a, hp⟩⟩
  · obtain ⟨b, hb⟩ := mem_dom.mp ha
    exact ⟨b, hb, fun b' hb' => hf.2 a b' b hb' hb⟩

theorem isFunction_of_isFunc {x y f : ZFSet.{u}} (hf : ZFSet.IsFunc x y f) : IsFunction f := by
  refine ⟨fun p hp => ?_, fun a b₁ b₂ h₁ h₂ => ?_⟩
  · obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
    exact ⟨a, b, rfl⟩
  · have ha : a ∈ x := (ZFSet.pair_mem_prod.mp (hf.1 h₁)).1
    obtain ⟨w, _, huniq⟩ := hf.2 a ha
    exact (huniq b₁ h₁).trans (huniq b₂ h₂).symm

theorem dom_eq_of_isFunc {x y f : ZFSet.{u}} (hf : ZFSet.IsFunc x y f) : dom f = x := by
  ext a
  rw [mem_dom]
  constructor
  · rintro ⟨b, h⟩
    exact (ZFSet.pair_mem_prod.mp (hf.1 h)).1
  · intro ha
    obtain ⟨b, hb, _⟩ := hf.2 a ha
    exact ⟨b, hb⟩

/-- Function application `apply f a`: the unique `b` with `pair a b ∈ f`, or `∅` if `a ∉ dom f`. -/
def apply (f a : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sUnion (ZFSet.sep (fun b => ZFSet.pair a b ∈ f) (ran f))

theorem apply_eq_of_mem {f a b : ZFSet.{u}} (hf : IsFunction f) (h : ZFSet.pair a b ∈ f) :
    apply f a = b := by
  unfold apply
  have heq : ZFSet.sep (fun w => ZFSet.pair a w ∈ f) (ran f) = {b} := by
    ext w
    rw [ZFSet.mem_sep, ZFSet.mem_singleton]
    exact ⟨fun ⟨_, hw⟩ => hf.2 a w b hw h, fun hw => ⟨mem_ran.mpr ⟨a, hw ▸ h⟩, hw ▸ h⟩⟩
  rw [heq, ZFSet.sUnion_singleton]

theorem apply_eq_empty_of_notMem_dom {f a : ZFSet.{u}} (h : a ∉ dom f) :
    apply f a = ∅ := by
  unfold apply
  have heq : ZFSet.sep (fun w => ZFSet.pair a w ∈ f) (ran f) = ∅ := by
    ext w
    simp only [ZFSet.mem_sep, ZFSet.notMem_empty, iff_false, not_and]
    intro _ hw
    exact h (mem_dom.mpr ⟨w, hw⟩)
  rw [heq, ZFSet.sUnion_empty]

theorem pair_apply_mem {f a : ZFSet.{u}} (hf : IsFunction f) (ha : a ∈ dom f) :
    ZFSet.pair a (apply f a) ∈ f := by
  obtain ⟨b, hb⟩ := mem_dom.mp ha
  rwa [apply_eq_of_mem hf hb]

theorem apply_mem {M : Set ZFSet.{u}} [TransitiveModel M] {f a : ZFSet.{u}}
    (hf : f ∈ M) (ha : a ∈ M) : apply f a ∈ M := by
  unfold apply
  have hP : Definable1 M (fun b => ZFSet.pair a b ∈ f) :=
    ((Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty hf 0 1).spec
      ha).toDefinable
  exact TransitiveModel.sUnion_mem (TransitiveModel.sep_mem_of_definable hP (ran_mem hf))

/-- Restriction of a ZFC relation/function `f` to a domain `a`. -/
def restrict (f a : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p => ∃ x ∈ a, ∃ y ∈ ran f, p = ZFSet.pair x y) f

theorem mem_restrict {f a p : ZFSet.{u}} :
    p ∈ restrict f a ↔ p ∈ f ∧ ∃ x ∈ a, ∃ y, p = ZFSet.pair x y := by
  unfold restrict
  rw [ZFSet.mem_sep]
  refine and_congr_right fun hp => ?_
  refine exists_congr fun x => and_congr_right fun _ => ?_
  exact ⟨fun ⟨y, _, hy⟩ => ⟨y, hy⟩, fun ⟨y, hy⟩ => ⟨y, mem_ran.mpr ⟨x, hy ▸ hp⟩, hy⟩⟩

theorem pair_mem_restrict {f a x y : ZFSet.{u}} :
    ZFSet.pair x y ∈ restrict f a ↔ ZFSet.pair x y ∈ f ∧ x ∈ a := by
  rw [mem_restrict]
  refine and_congr_right fun _ => ?_
  constructor
  · rintro ⟨x', hx', y', hpair⟩
    have ⟨hx, _⟩ := ZFSet.pair_inj.mp hpair
    exact hx ▸ hx'
  · intro hx
    exact ⟨x, hx, y, rfl⟩

theorem restrict_mem {M : Set ZFSet.{u}} [TransitiveModel M] {f a : ZFSet.{u}}
    (hf : f ∈ M) (ha : a ∈ M) : restrict f a ∈ M := by
  unfold restrict
  have hP : Definable1 M (fun p => ∃ x ∈ a, ∃ y ∈ ran f, p = ZFSet.pair x y) :=
    (Delta0Pred.bex_const TransitiveModel.trans ha
      (Delta0Pred.bex_const TransitiveModel.trans (ran_mem hf)
        (Delta0Pred.isPair TransitiveModel.trans TransitiveModel.nonempty 1 0 2))).toDefinable
  exact TransitiveModel.sep_mem_of_definable hP hf

theorem isFunction_restrict {f a : ZFSet.{u}} (hf : IsFunction f) :
    IsFunction (restrict f a) := by
  refine ⟨fun p hp => hf.1 p (mem_restrict.mp hp).1, fun x b₁ b₂ h₁ h₂ =>
    hf.2 x b₁ b₂ (pair_mem_restrict.mp h₁).1 (pair_mem_restrict.mp h₂).1⟩

theorem dom_restrict {f a : ZFSet.{u}} : dom (restrict f a) = dom f ∩ a := by
  ext x
  simp [mem_dom, pair_mem_restrict]

theorem apply_restrict {f a x : ZFSet.{u}} (hf : IsFunction f) (hx : x ∈ dom f) (hxa : x ∈ a) :
    apply (restrict f a) x = apply f x :=
  apply_eq_of_mem (isFunction_restrict hf)
    (pair_mem_restrict.mpr ⟨pair_apply_mem hf hx, hxa⟩)

/-! ### `Δ₀` Definability of `dom`, `IsFunction`, `apply`, and `restrict` -/

namespace Delta0Pred

variable {M : Set ZFSet.{u}}

/-- `ρ a ∈ dom (ρ r)` is `Δ₀` (quantifying over `p ∈ ρ r` and `v ∈ p`, `b ∈ v`). -/
theorem mem_dom (hM : IsTransitiveClass M) (hne : M.Nonempty) (a r : ℕ) :
    Delta0Pred M (fun ρ => ρ a ∈ dom (ρ r)) := by
  have h : Delta0Pred M (fun ρ =>
      ∃ p ∈ ρ r, ∃ v ∈ p, ∃ b ∈ v, p = ZFSet.pair (ρ a) b) :=
    bex hM r (bex hM 0 (bex hM 0 (isPair hM hne (a + 3) 0 2)))
  refine h.of_iff fun ρ _ => ?_
  rw [Forcing.mem_dom]
  constructor
  · rintro ⟨p, hpr, _, _, b, _, rfl⟩
    exact ⟨b, hpr⟩
  · rintro ⟨b, hpr⟩
    exact ⟨ZFSet.pair (ρ a) b, hpr, {ρ a, b}, ZFSet.mem_pair.mpr (Or.inr rfl), b,
      ZFSet.mem_pair.mpr (Or.inr rfl), rfl⟩

/-- `ρ d = dom (ρ r)` is `Δ₀`. -/
theorem isDom (hM : IsTransitiveClass M) (hne : M.Nonempty) (r d : ℕ) :
    Delta0Pred M (fun ρ => ρ d = dom (ρ r)) := by
  have h1 : Delta0Pred M (fun ρ => ∀ a ∈ ρ d, a ∈ dom (ρ r)) :=
    ball hM d (mem_dom hM hne 0 (r + 1))
  have h2 : Delta0Pred M (fun ρ =>
      ∀ p ∈ ρ r, ∀ u ∈ p, ∀ a ∈ u, ∀ v ∈ p, ∀ b ∈ v, p = ZFSet.pair a b → a ∈ ρ d) :=
    ball hM r (ball hM 0 (ball hM 0 (ball hM 2 (ball hM 0
      ((isPair hM hne 2 0 4).imp (mem hne 2 (d + 5)))))))
  refine (h1.and h2).of_iff fun ρ _ => ?_
  constructor
  · rintro ⟨hsub, hsup⟩
    ext a
    refine ⟨hsub a, fun ha => ?_⟩
    obtain ⟨b, hab⟩ := Forcing.mem_dom.mp ha
    exact hsup (ZFSet.pair a b) hab {a} (ZFSet.mem_pair.mpr (Or.inl rfl)) a
      (ZFSet.mem_singleton.mpr rfl) {a, b} (ZFSet.mem_pair.mpr (Or.inr rfl)) b
      (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl
  · intro heq
    refine ⟨fun a ha => heq ▸ ha, fun p hp _ _ a _ _ _ b _ hpeq => ?_⟩
    rw [heq, Forcing.mem_dom]
    exact ⟨b, hpeq ▸ hp⟩

/-- `IsFunction (ρ f)` is `Δ₀`. -/
theorem isFunction (hM : IsTransitiveClass M) (hne : M.Nonempty) (f : ℕ) :
    Delta0Pred M (fun ρ => IsFunction (ρ f)) := by
  have h1 : Delta0Pred M (fun ρ =>
      ∀ p ∈ ρ f, ∃ u ∈ p, ∃ a ∈ u, ∃ v ∈ p, ∃ b ∈ v, p = ZFSet.pair a b) :=
    ball hM f (bex hM 0 (bex hM 0 (bex hM 2 (bex hM 0 (isPair hM hne 2 0 4)))))
  have h2 : Delta0Pred M (fun ρ =>
      ∀ p₁ ∈ ρ f, ∀ u₁ ∈ p₁, ∀ a ∈ u₁, ∀ v₁ ∈ p₁, ∀ b₁ ∈ v₁,
        p₁ = ZFSet.pair a b₁ →
        ∀ p₂ ∈ ρ f, ∀ v₂ ∈ p₂, ∀ b₂ ∈ v₂, p₂ = ZFSet.pair a b₂ → b₁ = b₂) :=
    ball hM f (ball hM 0 (ball hM 0 (ball hM 2 (ball hM 0
      ((isPair hM hne 2 0 4).imp
        (ball hM (f + 5) (ball hM 0 (ball hM 0
          ((isPair hM hne 5 0 2).imp (eq hne 3 0))))))))))
  refine (h1.and h2).of_iff fun ρ _ => ?_
  unfold IsFunction
  refine and_congr ?_ ?_
  · refine forall_congr' fun p => imp_congr_right fun _ => ?_
    constructor
    · rintro ⟨_, _, a, _, _, _, b, _, h⟩; exact ⟨a, b, h⟩
    · rintro ⟨a, b, rfl⟩
      exact ⟨{a}, ZFSet.mem_pair.mpr (Or.inl rfl), a, ZFSet.mem_singleton.mpr rfl,
        {a, b}, ZFSet.mem_pair.mpr (Or.inr rfl), b, ZFSet.mem_pair.mpr (Or.inr rfl), rfl⟩
  · constructor
    · intro h a b₁ b₂ hp₁ hp₂
      exact h (ZFSet.pair a b₁) hp₁ {a} (ZFSet.mem_pair.mpr (Or.inl rfl)) a
        (ZFSet.mem_singleton.mpr rfl) {a, b₁} (ZFSet.mem_pair.mpr (Or.inr rfl)) b₁
        (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl (ZFSet.pair a b₂) hp₂
        {a, b₂} (ZFSet.mem_pair.mpr (Or.inr rfl)) b₂ (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl
    · intro h p₁ hp₁ _ _ a _ _ _ b₁ _ heq₁ p₂ hp₂ _ _ b₂ _ heq₂
      exact h a b₁ b₂ (heq₁ ▸ hp₁) (heq₂ ▸ hp₂)

/-- `ρ g = restrict (ρ f) (ρ a)` is `Δ₀`. -/
theorem isRestrict (hM : IsTransitiveClass M) (hne : M.Nonempty) (f a g : ℕ) :
    Delta0Pred M (fun ρ => ρ g = restrict (ρ f) (ρ a)) := by
  have h1 : Delta0Pred M (fun ρ =>
      ∀ p ∈ ρ g, p ∈ ρ f ∧ ∃ x ∈ ρ a, ∃ v ∈ p, ∃ y ∈ v, p = ZFSet.pair x y) :=
    ball hM g ((mem hne 0 (f + 1)).and
      (bex hM (a + 1) (bex hM 1 (bex hM 0 (isPair hM hne 2 0 3)))))
  have h2 : Delta0Pred M (fun ρ =>
      ∀ p ∈ ρ f, (∃ x ∈ ρ a, ∃ v ∈ p, ∃ y ∈ v, p = ZFSet.pair x y) → p ∈ ρ g) :=
    ball hM f ((bex hM (a + 1) (bex hM 1 (bex hM 0 (isPair hM hne 2 0 3)))).imp
      (mem hne 0 (g + 1)))
  refine (h1.and h2).of_iff fun ρ _ => ?_
  have haux : ∀ p, (∃ x ∈ ρ a, ∃ v ∈ p, ∃ y ∈ v, p = ZFSet.pair x y) ↔
      ∃ x ∈ ρ a, ∃ y, p = ZFSet.pair x y := by
    intro p
    refine exists_congr fun x => and_congr_right fun _ => ?_
    exact ⟨fun ⟨_, _, y, _, h⟩ => ⟨y, h⟩, fun ⟨y, h⟩ =>
      ⟨{x, y}, h ▸ ZFSet.mem_pair.mpr (Or.inr rfl), y, ZFSet.mem_pair.mpr (Or.inr rfl), h⟩⟩
  constructor
  · rintro ⟨hfwd, hbwd⟩
    ext p
    rw [mem_restrict, ← haux]
    exact ⟨hfwd p, fun ⟨hpf, hx⟩ => hbwd p hpf hx⟩
  · intro heq
    refine ⟨fun p hp => ?_, fun p hpf hx => ?_⟩
    · rw [heq, mem_restrict] at hp
      exact ⟨hp.1, (haux p).mpr hp.2⟩
    · rw [heq, mem_restrict]
      exact ⟨hpf, (haux p).mp hx⟩

end Delta0Pred

/-! ### Constructing Functions in `M` by Definable Replacement -/

/-- Given a domain `a ∈ M` and a definable class function `F` mapping `a` into `M`,
the graph `{(x, F x) | x ∈ a}` belongs to `M`. -/
theorem mkFuncIn_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {a : ZFSet.{u}} (ha : a ∈ M) {F : ZFSet.{u} → ZFSet.{u}}
    (hFM : ∀ x ∈ a, F x ∈ M)
    (hDef : Definable2 M (fun x y => y = F x)) :
    ∃ f ∈ M, IsFunction f ∧ dom f = a ∧ ∀ x ∈ a, apply f x = F x := by
  let Q : ZFSet.{u} → ZFSet.{u} → Prop :=
    fun x p => ∃ y ∈ M, p = ZFSet.pair x y ∧ y = F x
  have hQDef : Definable2 M Q := by
    have h1 : DefinablePred M (fun ρ =>
        ρ 2 = ZFSet.pair (ρ 1) (ρ 0) ∧ ρ 0 = F (ρ 1)) :=
      (Delta0Pred.isPair TransitiveModel.trans TransitiveModel.nonempty 1 0 2).toDefinable.and
        (hDef.reindex (fun | 0 => 1 | 1 => 0 | n => n))
    exact DefinablePred.ex h1
  have hfun : ∀ x ∈ a, ∃! p, p ∈ M ∧ Q x p := by
    intro x hx
    refine ⟨ZFSet.pair x (F x), ⟨TransitiveModel.pair_mem (TransitiveModel.trans ha hx) (hFM x hx),
      F x, hFM x hx, rfl, rfl⟩, ?_⟩
    rintro p ⟨_, y, _, rfl, rfl⟩
    rfl
  obtain ⟨f, hfM, hf⟩ := TransitiveModel.replacement_of_definable hQDef ha hfun
  have hmem : ∀ p, p ∈ f ↔ ∃ x ∈ a, p = ZFSet.pair x (F x) := by
    intro p
    rw [hf]
    constructor
    · rintro ⟨_, x, hx, y, _, rfl, rfl⟩
      exact ⟨x, hx, rfl⟩
    · rintro ⟨x, hx, rfl⟩
      exact ⟨TransitiveModel.pair_mem (TransitiveModel.trans ha hx) (hFM x hx),
        x, hx, F x, hFM x hx, rfl, rfl⟩
  have hIsFunc : IsFunction f := by
    refine ⟨fun p hp => ?_, fun x b₁ b₂ h₁ h₂ => ?_⟩
    · obtain ⟨x, _, rfl⟩ := (hmem p).mp hp
      exact ⟨x, F x, rfl⟩
    · obtain ⟨x₁, _, h1⟩ := (hmem _).mp h₁
      obtain ⟨x₂, _, h2⟩ := (hmem _).mp h₂
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      rfl
  refine ⟨f, hfM, hIsFunc, ?_, fun x hx => apply_eq_of_mem hIsFunc ((hmem _).mpr ⟨x, hx, rfl⟩)⟩
  ext x
  rw [mem_dom]
  constructor
  · rintro ⟨b, hb⟩
    obtain ⟨x', hx', hpair⟩ := (hmem _).mp hb
    obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpair
    exact hx'
  · intro hx
    exact ⟨F x, (hmem _).mpr ⟨x, hx, rfl⟩⟩

end TopologyByExample.Forcing

end

end _Consolidated_004

-- Source: TopologyByExample.Forcing.Internal.Ordinals
section _Consolidated_005

/-!
# Ordinals, Well-Founded `∈`-Recursion, and Rank inside Transitive Models

This file develops the core recursion infrastructure over any `[TransitiveModel M]`:

* Basic ordinal closure properties inside `M` (`IsLimitOrdinal`, suprema `sUnion` of ordinals).
* The **Well-Founded `∈`-Recursion Theorem** inside `M`: for any definable class operation
  `G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}` preserving `M`, the recursive function `wfRec G`
  preserves `M` (`wfRec_mem`) and has a `Definable2 M` graph (`wfRec_definable`).
* Immediate applications: **transitive closure** `tc x ∈ M` and **ordinal rank**
  `x.rank.toZFSet ∈ M` (both proved definable inside `M`).

This theorem is the main engine behind Milestone 2: `IsName`, check names `check x`, and the
mutual rank recursion for atomic weak forcing (`p ⊩* σ = τ`, `p ⊩* σ ∈ τ`) all instantiate
`wfRec` directly.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-! ### Ordinals in `TransitiveModel M` -/

/-- A von Neumann ordinal `α` is a limit ordinal if it is nonempty and closed under successor. -/
def IsLimitOrdinal (α : ZFSet.{u}) : Prop :=
  ZFSet.IsOrdinal α ∧ α ≠ ∅ ∧ ∀ β ∈ α, insert β β ∈ α

/-- The union (supremum) of a set of von Neumann ordinals is a von Neumann ordinal. -/
theorem isOrdinal_sUnion {a : ZFSet.{u}} (ha : ∀ x ∈ a, ZFSet.IsOrdinal x) :
    ZFSet.IsOrdinal (ZFSet.sUnion a) := by
  rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
  refine ⟨ZFSet.IsTransitive.sUnion' fun x hx => (ha x hx).isTransitive, fun y hy => ?_⟩
  obtain ⟨x, hxa, hyx⟩ := ZFSet.mem_sUnion.mp hy
  exact (ha x hxa).mem hyx

/-- Every ordinal of a transitive model `M` has its successor in `M`, and every set of ordinals
in `M` has its supremum in `M`. -/
theorem succ_ordinal_mem {M : Set ZFSet.{u}} [TransitiveModel M] {α : ZFSet.{u}} (hα : α ∈ M) :
    insert α α ∈ M :=
  TransitiveModel.insert_mem hα hα

/-! ### Well-Founded `∈`-Recursion inside `TransitiveModel M` -/

/-- External well-founded `∈`-recursion on `ZFSet.{u}`:
`wfRec G x = G x { (y, wfRec G y) | y ∈ x }`. -/
def wfRec (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (x : ZFSet.{u}) : ZFSet.{u} :=
  G x (ZFSet.range (fun y : x => ZFSet.pair y.val (wfRec G y.val)))
termination_by x
decreasing_by exact y.property

/-- The graph of `wfRec G` restricted to `x`. -/
def wfRecGraph (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (x : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range (fun y : x => ZFSet.pair y.val (wfRec G y.val))

theorem wfRec_eq (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (x : ZFSet.{u}) :
    wfRec G x = G x (wfRecGraph G x) := by
  rw [wfRec, wfRecGraph]

theorem mem_wfRecGraph {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}} {x p : ZFSet.{u}} :
    p ∈ wfRecGraph G x ↔ ∃ y ∈ x, p = ZFSet.pair y (wfRec G y) := by
  unfold wfRecGraph
  rw [ZFSet.mem_range]
  constructor
  · rintro ⟨⟨y, hy⟩, rfl⟩
    exact ⟨y, hy, rfl⟩
  · rintro ⟨y, hy, rfl⟩
    exact ⟨⟨y, hy⟩, rfl⟩

/-- `IsWfRecApprox G f` means `f` is a function on a transitive domain satisfying the recursive
equation `f(z) = G z (f ↾ z)` at every `z ∈ dom f`. -/
def IsWfRecApprox (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (f : ZFSet.{u}) : Prop :=
  IsFunction f ∧ (dom f).IsTransitive ∧ ∀ z ∈ dom f, apply f z = G z (restrict f z)

/-- Uniqueness of well-founded recursion approximations: any `IsWfRecApprox G f` agrees with
`wfRec G` everywhere on its domain. -/
theorem IsWfRecApprox.apply_eq {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}} {f : ZFSet.{u}}
    (hf : IsWfRecApprox G f) {z : ZFSet.{u}} (hz : z ∈ dom f) :
    apply f z = wfRec G z := by
  induction z using ZFSet.inductionOn with
  | h z ih =>
    rw [hf.2.2 z hz, wfRec_eq]
    congr 1
    ext p
    rw [mem_restrict, mem_wfRecGraph]
    constructor
    · rintro ⟨hpf, y, hyz, w, rfl⟩
      have hy_dom : y ∈ dom f := hf.2.1.mem_trans hyz hz
      have hw : w = apply f y := (apply_eq_of_mem hf.1 hpf).symm
      rw [hw, ih y hyz hy_dom]
      exact ⟨y, hyz, rfl⟩
    · rintro ⟨y, hyz, rfl⟩
      have hy_dom : y ∈ dom f := hf.2.1.mem_trans hyz hz
      have hpair : ZFSet.pair y (wfRec G y) ∈ f := by
        rw [← ih y hyz hy_dom]
        exact pair_apply_mem hf.1 hy_dom
      exact ⟨hpair, y, hyz, wfRec G y, rfl⟩

/-- Two `IsWfRecApprox G` functions agree on every element of the intersection of their domains. -/
theorem IsWfRecApprox.agree {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}} {f₁ f₂ : ZFSet.{u}}
    (hf₁ : IsWfRecApprox G f₁) (hf₂ : IsWfRecApprox G f₂) {z : ZFSet.{u}}
    (h₁ : z ∈ dom f₁) (h₂ : z ∈ dom f₂) : apply f₁ z = apply f₂ z :=
  (hf₁.apply_eq h₁).trans (hf₂.apply_eq h₂).symm

/-- Definability of `IsWfRecApprox G` inside `M` whenever `G` is definable. -/
theorem definable1_isWfRecApprox {M : Set ZFSet.{u}} [TransitiveModel M]
    {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hGDef : Definable3 M (fun x r y => y = G x r)) :
    Definable1 M (IsWfRecApprox G) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  -- For `f ∈ M`, `IsWfRecApprox G f` is equivalent to:
  -- `IsFunction f ∧ ∃ d ∈ M, d = dom f ∧ d.IsTransitive ∧
  --   ∀ z ∈ d, ∃ r ∈ M, r = restrict f z ∧ ∃ y ∈ M, pair z y ∈ f ∧ y = G z r`
  have hInner : DefinablePred M (fun ρ =>
      ρ 0 = restrict (ρ 3) (ρ 1) ∧
      ∃ y ∈ M, ZFSet.pair (ρ 1) y ∈ ρ 3 ∧ y = G (ρ 1) (ρ 0)) := by
    have hR : DefinablePred M (fun ρ => ρ 0 = restrict (ρ 3) (ρ 1)) :=
      (Delta0Pred.isRestrict hTrans hNe 3 1 0).toDefinable
    have hY : DefinablePred M (fun ρ =>
        ZFSet.pair (ρ 2) (ρ 0) ∈ ρ 4 ∧ ρ 0 = G (ρ 2) (ρ 1)) :=
      (Delta0Pred.pair_mem hTrans hNe 2 0 4).toDefinable.and
        (hGDef.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n))
    exact hR.and (DefinablePred.ex hY)
  have hStep : DefinablePred M (fun ρ =>
      ρ 0 = dom (ρ 1) ∧ (ρ 0).IsTransitive ∧
      ∀ z ∈ ρ 0, ∃ r ∈ M, r = restrict (ρ 1) z ∧
        ∃ y ∈ M, ZFSet.pair z y ∈ ρ 1 ∧ y = G z r) :=
    (Delta0Pred.isDom hTrans hNe 1 0).toDefinable.and
      ((Delta0Pred.isTransitive hTrans hNe 0).toDefinable.and
        (DefinablePred.ball hTrans 0 (DefinablePred.ex hInner)))
  have hFull : DefinablePred M (fun ρ =>
      IsFunction (ρ 0) ∧
      ∃ d ∈ M, d = dom (ρ 0) ∧ d.IsTransitive ∧
        ∀ z ∈ d, ∃ r ∈ M, r = restrict (ρ 0) z ∧
          ∃ y ∈ M, ZFSet.pair z y ∈ ρ 0 ∧ y = G z r) :=
    (Delta0Pred.isFunction hTrans hNe 0).toDefinable.and (DefinablePred.ex hStep)
  refine hFull.of_iff fun ρ hρ => ?_
  have hfM : ρ 0 ∈ M := hρ 0
  unfold IsWfRecApprox
  refine and_congr_right fun hfunc => ?_
  constructor
  · rintro ⟨d, _, rfl, hdTrans, hball⟩
    refine ⟨hdTrans, fun z hz => ?_⟩
    obtain ⟨r, _, rfl, y, _, hyf, hyG⟩ := hball z hz
    rw [apply_eq_of_mem hfunc hyf, hyG]
  · rintro ⟨hdTrans, hball⟩
    refine ⟨dom (ρ 0), dom_mem hfM, rfl, hdTrans, fun z hz => ?_⟩
    have hzM : z ∈ M := hTrans (dom_mem hfM) hz
    have hrM : restrict (ρ 0) z ∈ M := restrict_mem hfM hzM
    refine ⟨restrict (ρ 0) z, hrM, rfl, apply (ρ 0) z, apply_mem hfM hzM,
      pair_apply_mem hfunc hz, hball z hz⟩

/-- Every `x ∈ M` lies in the domain of an `IsWfRecApprox G` function in `M`. -/
theorem exists_wfRecApprox_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hGM : ∀ x ∈ M, ∀ r ∈ M, G x r ∈ M)
    (hGDef : Definable3 M (fun x r y => y = G x r))
    {x : ZFSet.{u}} (hx : x ∈ M) :
    ∃ f ∈ M, IsWfRecApprox G f ∧ x ∈ dom f := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hApproxDef : Definable1 M (IsWfRecApprox G) := definable1_isWfRecApprox hGDef
  induction x using ZFSet.inductionOn with
  | h x ih =>
    have hPDef : Definable2 M (fun y f => IsWfRecApprox G f ∧ y ∈ dom f) :=
      (hApproxDef.reindex (fun | 0 => 1 | n => n)).and
        (Delta0Pred.mem_dom hTrans hNe 0 1).toDefinable
    have hex : ∀ y ∈ x, ∃ f ∈ M, IsWfRecApprox G f ∧ y ∈ dom f :=
      fun y hy => ih y hy (hTrans hx hy)
    obtain ⟨B, hBM, hB⟩ := TransitiveModel.collection_of_definable hPDef hx hex
    let B' := ZFSet.sep (IsWfRecApprox G) B
    have hB'M : B' ∈ M := TransitiveModel.sep_mem_of_definable hApproxDef hBM
    let f₀ := ZFSet.sUnion B'
    have hf₀M : f₀ ∈ M := TransitiveModel.sUnion_mem hB'M
    have hf₀_func : IsFunction f₀ := by
      refine ⟨fun p hp => ?_, fun a b₁ b₂ h₁ h₂ => ?_⟩
      · obtain ⟨f, hfB', hpf⟩ := ZFSet.mem_sUnion.mp hp
        exact (ZFSet.mem_sep.mp hfB').2.1.1 p hpf
      · obtain ⟨f₁, hf₁B', hp₁⟩ := ZFSet.mem_sUnion.mp h₁
        obtain ⟨f₂, hf₂B', hp₂⟩ := ZFSet.mem_sUnion.mp h₂
        have ha₁ := (ZFSet.mem_sep.mp hf₁B').2
        have ha₂ := (ZFSet.mem_sep.mp hf₂B').2
        have hdom₁ : a ∈ dom f₁ := mem_dom.mpr ⟨b₁, hp₁⟩
        have hdom₂ : a ∈ dom f₂ := mem_dom.mpr ⟨b₂, hp₂⟩
        rw [← apply_eq_of_mem ha₁.1 hp₁, ← apply_eq_of_mem ha₂.1 hp₂]
        exact ha₁.agree ha₂ hdom₁ hdom₂
    have hdom_f₀ : ∀ z, z ∈ dom f₀ ↔ ∃ f ∈ B', z ∈ dom f := by
      intro z
      simp only [mem_dom, f₀, ZFSet.mem_sUnion]
      exact ⟨fun ⟨b, f, hfB', hbf⟩ => ⟨f, hfB', b, hbf⟩,
        fun ⟨f, hfB', b, hbf⟩ => ⟨b, f, hfB', hbf⟩⟩
    have hf₀_approx : IsWfRecApprox G f₀ := by
      refine ⟨hf₀_func, fun z hz w hwz => ?_, fun z hz => ?_⟩
      · obtain ⟨f, hfB', hzf⟩ := (hdom_f₀ z).mp hz
        exact (hdom_f₀ w).mpr ⟨f, hfB', (ZFSet.mem_sep.mp hfB').2.2.1.mem_trans hwz hzf⟩
      · obtain ⟨f, hfB', hzf⟩ := (hdom_f₀ z).mp hz
        have haf : IsWfRecApprox G f := (ZFSet.mem_sep.mp hfB').2
        have hf_sub : f ⊆ f₀ := fun p hp => ZFSet.mem_sUnion.mpr ⟨f, hfB', hp⟩
        have happ : apply f₀ z = apply f z :=
          apply_eq_of_mem hf₀_func (hf_sub (pair_apply_mem haf.1 hzf))
        have hrest : restrict f₀ z = restrict f z := by
          ext p
          rw [mem_restrict, mem_restrict]
          constructor
          · rintro ⟨hpf₀, y, hyz, w, rfl⟩
            have hyf : y ∈ dom f := haf.2.1.mem_trans hyz hzf
            have hw : w = apply f₀ y := (apply_eq_of_mem hf₀_func hpf₀).symm
            have hwy : apply f₀ y = apply f y :=
              apply_eq_of_mem hf₀_func (hf_sub (pair_apply_mem haf.1 hyf))
            rw [hw, hwy]
            exact ⟨pair_apply_mem haf.1 hyf, y, hyz, apply f y, rfl⟩
          · rintro ⟨hpf, h⟩
            exact ⟨hf_sub hpf, h⟩
        rw [happ, hrest, haf.2.2 z hzf]
    have hx_sub : x ⊆ dom f₀ := by
      intro y hyx
      obtain ⟨f, hfB, haf, hyf⟩ := hB y hyx
      exact (hdom_f₀ y).mpr ⟨f, ZFSet.mem_sep.mpr ⟨hfB, haf⟩, hyf⟩
    by_cases hxdom : x ∈ dom f₀
    · exact ⟨f₀, hf₀M, hf₀_approx, hxdom⟩
    · let valx := G x (restrict f₀ x)
      have hvalxM : valx ∈ M := hGM x hx (restrict f₀ x) (restrict_mem hf₀M hx)
      let f₁ := insert (ZFSet.pair x valx) f₀
      have hf₁M : f₁ ∈ M := TransitiveModel.insert_mem (TransitiveModel.pair_mem hx hvalxM) hf₀M
      have hf₁_func : IsFunction f₁ := by
        refine ⟨fun p hp => ?_, fun a b₁ b₂ h₁ h₂ => ?_⟩
        · rcases ZFSet.mem_insert_iff.mp hp with rfl | hp₀
          · exact ⟨x, valx, rfl⟩
          · exact hf₀_func.1 p hp₀
        · rcases ZFSet.mem_insert_iff.mp h₁ with h1 | h1 <;>
            rcases ZFSet.mem_insert_iff.mp h₂ with h2 | h2
          · exact (ZFSet.pair_inj.mp (h1.trans h2.symm)).2
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1
            exact (hxdom (mem_dom.mpr ⟨b₂, h2⟩)).elim
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2
            exact (hxdom (mem_dom.mpr ⟨b₁, h1⟩)).elim
          · exact hf₀_func.2 a b₁ b₂ h1 h2
      have hdom_f₁ : dom f₁ = insert x (dom f₀) := by
        ext z
        simp only [mem_dom, f₁, ZFSet.mem_insert_iff, ZFSet.pair_inj]
        constructor
        · rintro ⟨b, ⟨rfl, _⟩ | hb⟩
          · exact Or.inl rfl
          · exact Or.inr ⟨b, hb⟩
        · rintro (rfl | ⟨b, hb⟩)
          · exact ⟨valx, Or.inl ⟨rfl, rfl⟩⟩
          · exact ⟨b, Or.inr hb⟩
      have hf₁_approx : IsWfRecApprox G f₁ := by
        refine ⟨hf₁_func, fun z hz w hwz => ?_, fun z hz => ?_⟩
        · rw [hdom_f₁] at hz ⊢
          rcases ZFSet.mem_insert_iff.mp hz with rfl | hz₀
          · exact ZFSet.mem_insert_iff.mpr (Or.inr (hx_sub hwz))
          · exact ZFSet.mem_insert_iff.mpr (Or.inr (hf₀_approx.2.1.mem_trans hwz hz₀))
        · rw [hdom_f₁] at hz
          rcases ZFSet.mem_insert_iff.mp hz with hzx | hz₀
          · rw [hzx]
            have happ : apply f₁ x = valx :=
              apply_eq_of_mem hf₁_func (ZFSet.mem_insert _ _)
            have hrest : restrict f₁ x = restrict f₀ x := by
              ext p
              rw [mem_restrict, mem_restrict]
              constructor
              · rintro ⟨hp₁, y, hyx, w, rfl⟩
                rcases ZFSet.mem_insert_iff.mp hp₁ with heq | hp₀
                · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp heq
                  exact (ZFSet.mem_irrefl y hyx).elim
                · exact ⟨hp₀, y, hyx, w, rfl⟩
              · rintro ⟨hp₀, h⟩
                exact ⟨ZFSet.mem_insert_of_mem _ hp₀, h⟩
            rw [happ, hrest]
          · have happ : apply f₁ z = apply f₀ z :=
              apply_eq_of_mem hf₁_func
                (ZFSet.mem_insert_of_mem _ (pair_apply_mem hf₀_func hz₀))
            have hrest : restrict f₁ z = restrict f₀ z := by
              ext p
              rw [mem_restrict, mem_restrict]
              constructor
              · rintro ⟨hp₁, y, hyz, w, rfl⟩
                rcases ZFSet.mem_insert_iff.mp hp₁ with heq | hp₀
                · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp heq
                  exact (hxdom (hf₀_approx.2.1.mem_trans hyz hz₀)).elim
                · exact ⟨hp₀, y, hyz, w, rfl⟩
              · rintro ⟨hp₀, h⟩
                exact ⟨ZFSet.mem_insert_of_mem _ hp₀, h⟩
            rw [happ, hrest, hf₀_approx.2.2 z hz₀]
      exact ⟨f₁, hf₁M, hf₁_approx, hdom_f₁ ▸ ZFSet.mem_insert x (dom f₀)⟩

/-- **Well-Founded `∈`-Recursion Closure:** `wfRec G` maps `M` into `M`. -/
theorem wfRec_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hGM : ∀ x ∈ M, ∀ r ∈ M, G x r ∈ M)
    (hGDef : Definable3 M (fun x r y => y = G x r))
    {x : ZFSet.{u}} (hx : x ∈ M) : wfRec G x ∈ M := by
  obtain ⟨f, hfM, haf, hxd⟩ := exists_wfRecApprox_mem hGM hGDef hx
  rw [← haf.apply_eq hxd]
  exact apply_mem hfM hx

/-- **Well-Founded `∈`-Recursion Definability:** the graph of `wfRec G` is `Definable2 M`. -/
theorem wfRec_definable {M : Set ZFSet.{u}} [TransitiveModel M]
    {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hGM : ∀ x ∈ M, ∀ r ∈ M, G x r ∈ M)
    (hGDef : Definable3 M (fun x r y => y = G x r)) :
    Definable2 M (fun x y => y = wfRec G x) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hApproxDef : Definable1 M (IsWfRecApprox G) := definable1_isWfRecApprox hGDef
  have hEx : DefinablePred M (fun ρ =>
      ∃ f ∈ M, IsWfRecApprox G f ∧ ZFSet.pair (ρ 0) (ρ 1) ∈ f) :=
    DefinablePred.ex (hApproxDef.and (Delta0Pred.pair_mem hTrans hNe 1 2 0).toDefinable)
  refine hEx.of_iff fun ρ hρ => ?_
  constructor
  · rintro ⟨f, _, haf, hpf⟩
    have hdom : ρ 0 ∈ dom f := mem_dom.mpr ⟨ρ 1, hpf⟩
    rw [← haf.apply_eq hdom, apply_eq_of_mem haf.1 hpf]
  · intro heq
    obtain ⟨f, hfM, haf, hxd⟩ := exists_wfRecApprox_mem hGM hGDef (hρ 0)
    refine ⟨f, hfM, haf, ?_⟩
    rw [heq, ← haf.apply_eq hxd]
    exact pair_apply_mem haf.1 hxd

/-! ### Transitive Closure `tc x` and Rank `x.rank.toZFSet` inside `M` -/

/-- Transitive closure of `x`: `tc x = x ∪ ⋃_{y ∈ x} tc y` (defined via `wfRec`). -/
def tc (x : ZFSet.{u}) : ZFSet.{u} :=
  wfRec (fun x r => x ∪ ZFSet.sUnion (ran r)) x

theorem tc_eq (x : ZFSet.{u}) :
    tc x = x ∪ ZFSet.sUnion (ran (wfRecGraph (fun x r => x ∪ ZFSet.sUnion (ran r)) x)) :=
  wfRec_eq _ x

theorem mem_tc_iff {x z : ZFSet.{u}} : z ∈ tc x ↔ z ∈ x ∨ ∃ y ∈ x, z ∈ tc y := by
  rw [tc_eq, ZFSet.mem_union, ZFSet.mem_sUnion]
  refine or_congr_right ?_
  constructor
  · rintro ⟨t, ht, hzt⟩
    obtain ⟨y, hy⟩ := mem_ran.mp ht
    obtain ⟨y', hy'x, hpair⟩ := mem_wfRecGraph.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    exact ⟨y, hy'x, hzt⟩
  · rintro ⟨y, hyx, hzy⟩
    refine ⟨tc y, mem_ran.mpr ⟨y, mem_wfRecGraph.mpr ⟨y, hyx, rfl⟩⟩, hzy⟩

theorem subset_tc (x : ZFSet.{u}) : x ⊆ tc x :=
  fun _ hz => mem_tc_iff.mpr (Or.inl hz)

theorem isTransitive_tc (x : ZFSet.{u}) : (tc x).IsTransitive := by
  induction x using ZFSet.inductionOn with
  | h x ih =>
    intro z hz w hwz
    rcases mem_tc_iff.mp hz with hzx | ⟨y, hyx, hzy⟩
    · exact mem_tc_iff.mpr (Or.inr ⟨z, hzx, subset_tc z hwz⟩)
    · exact mem_tc_iff.mpr (Or.inr ⟨y, hyx, (ih y hyx).mem_trans hwz hzy⟩)

theorem tc_subset_of_isTransitive {x t : ZFSet.{u}} (hxt : x ⊆ t) (ht : t.IsTransitive) :
    tc x ⊆ t := by
  induction x using ZFSet.inductionOn with
  | h x ih =>
    intro z hz
    rcases mem_tc_iff.mp hz with hzx | ⟨y, hyx, hzy⟩
    · exact hxt hzx
    · exact ih y hyx (ht.subset_of_mem (hxt hyx)) hzy

private theorem definable3_tcStep {M : Set ZFSet.{u}} [TransitiveModel M] :
    Definable3 M (fun x r y => y = x ∪ ZFSet.sUnion (ran r)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  -- `y = x ∪ ⋃₀ (ran r)` ↔
  --   `(∀ z ∈ y, z ∈ x ∨ ∃ p ∈ r, ∃ v ∈ p, ∃ t ∈ v, (∃ u ∈ p, ∃ a ∈ u, p = pair a t) ∧ z ∈ t)`
  --   `∧ x ⊆ y ∧ ∀ p ∈ r, ∀ u ∈ p, ∀ a ∈ u, ∀ v ∈ p, ∀ t ∈ v, p = pair a t → t ⊆ y`
  have h1 : DefinablePred M (fun ρ =>
      ∀ z ∈ ρ 2, z ∈ ρ 0 ∨
        ∃ p ∈ ρ 1, ∃ u ∈ p, ∃ a ∈ u, ∃ v ∈ p, ∃ t ∈ v, p = ZFSet.pair a t ∧ z ∈ t) :=
    (Delta0Pred.ball hTrans 2
      ((Delta0Pred.mem hNe 0 1).or
        (Delta0Pred.bex hTrans 2
          (Delta0Pred.bex hTrans 0
            (Delta0Pred.bex hTrans 0
              (Delta0Pred.bex hTrans 2
                (Delta0Pred.bex hTrans 0
                  ((Delta0Pred.isPair hTrans hNe 2 0 4).and
                    (Delta0Pred.mem hNe 5 0))))))))).toDefinable
  have h2 : DefinablePred M (fun ρ => ρ 0 ⊆ ρ 2) :=
    (Delta0Pred.subset hTrans hNe 0 2).toDefinable
  have h3 : DefinablePred M (fun ρ =>
      ∀ p ∈ ρ 1, ∀ u ∈ p, ∀ a ∈ u, ∀ v ∈ p, ∀ t ∈ v, p = ZFSet.pair a t → t ⊆ ρ 2) :=
    (Delta0Pred.ball hTrans 1
      (Delta0Pred.ball hTrans 0
        (Delta0Pred.ball hTrans 0
          (Delta0Pred.ball hTrans 2
            (Delta0Pred.ball hTrans 0
              ((Delta0Pred.isPair hTrans hNe 2 0 4).imp
                (Delta0Pred.subset hTrans hNe 0 7))))))).toDefinable
  refine (h1.and (h2.and h3)).of_iff fun ρ _ => ?_
  constructor
  · rintro ⟨hfwd, hsubx, hsubr⟩
    ext z
    rw [ZFSet.mem_union, ZFSet.mem_sUnion]
    constructor
    · intro hzy
      rcases hfwd z hzy with hzx | ⟨p, hpr, _, _, a, _, _, _, t, _, hpeq, hzt⟩
      · exact Or.inl hzx
      · exact Or.inr ⟨t, mem_ran.mpr ⟨a, hpeq ▸ hpr⟩, hzt⟩
    · rintro (hzx | ⟨t, htr, hzt⟩)
      · exact hsubx hzx
      · obtain ⟨a, ha⟩ := mem_ran.mp htr
        exact hsubr (ZFSet.pair a t) ha {a} (ZFSet.mem_pair.mpr (Or.inl rfl)) a
          (ZFSet.mem_singleton.mpr rfl) {a, t} (ZFSet.mem_pair.mpr (Or.inr rfl)) t
          (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl hzt
  · intro heq
    refine ⟨fun z hzy => ?_, fun z hzx => heq ▸ ZFSet.mem_union.mpr (Or.inl hzx),
      fun p hpr _ _ a _ _ _ t _ hpeq z hzt => ?_⟩
    · rw [heq, ZFSet.mem_union, ZFSet.mem_sUnion] at hzy
      rcases hzy with hzx | ⟨t, htr, hzt⟩
      · exact Or.inl hzx
      · obtain ⟨a, ha⟩ := mem_ran.mp htr
        exact Or.inr ⟨ZFSet.pair a t, ha, {a}, ZFSet.mem_pair.mpr (Or.inl rfl), a,
          ZFSet.mem_singleton.mpr rfl, {a, t}, ZFSet.mem_pair.mpr (Or.inr rfl), t,
          ZFSet.mem_pair.mpr (Or.inr rfl), rfl, hzt⟩
    · rw [heq, ZFSet.mem_union, ZFSet.mem_sUnion]
      exact Or.inr ⟨t, mem_ran.mpr ⟨a, hpeq ▸ hpr⟩, hzt⟩

/-- The transitive closure of any `x ∈ M` belongs to `M`. -/
theorem tc_mem {M : Set ZFSet.{u}} [TransitiveModel M] {x : ZFSet.{u}} (hx : x ∈ M) :
    tc x ∈ M :=
  wfRec_mem (fun _ ha _ hr =>
    TransitiveModel.union_mem ha (TransitiveModel.sUnion_mem (ran_mem hr)))
    definable3_tcStep hx

/-- The rank step operation: `⋃_{t ∈ ran r} insert t t`. -/
private def rankStep (_x r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sUnion (ran r) ∪ ran r

private theorem wfRec_rankStep_eq (x : ZFSet.{u}) :
    wfRec rankStep x = x.rank.toZFSet := by
  induction x using ZFSet.inductionOn with
  | h x ih =>
    rw [wfRec_eq, rankStep]
    ext z
    rw [ZFSet.mem_union, ZFSet.mem_sUnion, Ordinal.mem_toZFSet_iff]
    constructor
    · rintro (⟨t, htr, hzt⟩ | hzr)
      · obtain ⟨y, hy⟩ := mem_ran.mp htr
        obtain ⟨y', hy'x, hpair⟩ := mem_wfRecGraph.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
        rw [ih y hy'x] at hzt
        obtain ⟨a, ha, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hzt
        exact ⟨a, ha.trans (ZFSet.rank_lt_of_mem hy'x), rfl⟩
      · obtain ⟨y, hy⟩ := mem_ran.mp hzr
        obtain ⟨y', hy'x, hpair⟩ := mem_wfRecGraph.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
        exact ⟨y.rank, ZFSet.rank_lt_of_mem hy'x, (ih y hy'x).symm⟩
    · rintro ⟨a, ha, rfl⟩
      obtain ⟨y, hyx, hay⟩ := ZFSet.lt_rank_iff.mp ha
      rcases hay.eq_or_lt with rfl | hlt
      · right
        rw [← ih y hyx]
        exact mem_ran.mpr ⟨y, mem_wfRecGraph.mpr ⟨y, hyx, rfl⟩⟩
      · left
        refine ⟨wfRec rankStep y, mem_ran.mpr ⟨y, mem_wfRecGraph.mpr ⟨y, hyx, rfl⟩⟩, ?_⟩
        rw [ih y hyx]
        exact Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt

private theorem definable3_rankStep {M : Set ZFSet.{u}} [TransitiveModel M] :
    Definable3 M (fun x r y => y = rankStep x r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  -- `y = ⋃₀ (ran r) ∪ ran r` ↔
  --   `(∀ z ∈ y, ∃ p ∈ r, ∃ u ∈ p, ∃ a ∈ u, ∃ v ∈ p, ∃ t ∈ v, p = pair a t ∧ (z ∈ t ∨ z = t))`
  --   `∧ ∀ p ∈ r, ∀ u ∈ p, ∀ a ∈ u, ∀ v ∈ p, ∀ t ∈ v, p = pair a t → (t ⊆ y ∧ t ∈ y)`
  have h1 : DefinablePred M (fun ρ =>
      ∀ z ∈ ρ 2, ∃ p ∈ ρ 1, ∃ u ∈ p, ∃ a ∈ u, ∃ v ∈ p, ∃ t ∈ v,
        p = ZFSet.pair a t ∧ (z ∈ t ∨ z = t)) :=
    (Delta0Pred.ball hTrans 2
      (Delta0Pred.bex hTrans 2
        (Delta0Pred.bex hTrans 0
          (Delta0Pred.bex hTrans 0
            (Delta0Pred.bex hTrans 2
              (Delta0Pred.bex hTrans 0
                ((Delta0Pred.isPair hTrans hNe 2 0 4).and
                  ((Delta0Pred.mem hNe 5 0).or (Delta0Pred.eq hNe 5 0))))))))).toDefinable
  have h2 : DefinablePred M (fun ρ =>
      ∀ p ∈ ρ 1, ∀ u ∈ p, ∀ a ∈ u, ∀ v ∈ p, ∀ t ∈ v,
        p = ZFSet.pair a t → (t ⊆ ρ 2 ∧ t ∈ ρ 2)) :=
    (Delta0Pred.ball hTrans 1
      (Delta0Pred.ball hTrans 0
        (Delta0Pred.ball hTrans 0
          (Delta0Pred.ball hTrans 2
            (Delta0Pred.ball hTrans 0
              ((Delta0Pred.isPair hTrans hNe 2 0 4).imp
                ((Delta0Pred.subset hTrans hNe 0 7).and (Delta0Pred.mem hNe 0 7)))))))).toDefinable
  refine (h1.and h2).of_iff fun ρ _ => ?_
  unfold rankStep
  constructor
  · rintro ⟨hfwd, hbwd⟩
    ext z
    rw [ZFSet.mem_union, ZFSet.mem_sUnion]
    constructor
    · intro hzy
      obtain ⟨p, hpr, _, _, a, _, _, _, t, _, hpeq, hzt | rfl⟩ := hfwd z hzy
      · exact Or.inl ⟨t, mem_ran.mpr ⟨a, hpeq ▸ hpr⟩, hzt⟩
      · exact Or.inr (mem_ran.mpr ⟨a, hpeq ▸ hpr⟩)
    · rintro (⟨t, htr, hzt⟩ | hzr)
      · obtain ⟨a, ha⟩ := mem_ran.mp htr
        exact (hbwd (ZFSet.pair a t) ha {a} (ZFSet.mem_pair.mpr (Or.inl rfl)) a
          (ZFSet.mem_singleton.mpr rfl) {a, t} (ZFSet.mem_pair.mpr (Or.inr rfl)) t
          (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl).1 hzt
      · obtain ⟨a, ha⟩ := mem_ran.mp hzr
        exact (hbwd (ZFSet.pair a z) ha {a} (ZFSet.mem_pair.mpr (Or.inl rfl)) a
          (ZFSet.mem_singleton.mpr rfl) {a, z} (ZFSet.mem_pair.mpr (Or.inr rfl)) z
          (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl).2
  · intro heq
    refine ⟨fun z hzy => ?_, fun p hpr _ _ a _ _ _ t _ hpeq => ?_⟩
    · rw [heq, ZFSet.mem_union, ZFSet.mem_sUnion] at hzy
      rcases hzy with ⟨t, htr, hzt⟩ | hzr
      · obtain ⟨a, ha⟩ := mem_ran.mp htr
        exact ⟨ZFSet.pair a t, ha, {a}, ZFSet.mem_pair.mpr (Or.inl rfl), a,
          ZFSet.mem_singleton.mpr rfl, {a, t}, ZFSet.mem_pair.mpr (Or.inr rfl), t,
          ZFSet.mem_pair.mpr (Or.inr rfl), rfl, Or.inl hzt⟩
      · obtain ⟨a, ha⟩ := mem_ran.mp hzr
        exact ⟨ZFSet.pair a z, ha, {a}, ZFSet.mem_pair.mpr (Or.inl rfl), a,
          ZFSet.mem_singleton.mpr rfl, {a, z}, ZFSet.mem_pair.mpr (Or.inr rfl), z,
          ZFSet.mem_pair.mpr (Or.inr rfl), rfl, Or.inr rfl⟩
    · have htr : t ∈ ran (ρ 1) := mem_ran.mpr ⟨a, hpeq ▸ hpr⟩
      rw [heq]
      exact ⟨fun z hzt => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_sUnion.mpr ⟨t, htr, hzt⟩)),
        ZFSet.mem_union.mpr (Or.inr htr)⟩

/-- The von Neumann ordinal rank `x.rank.toZFSet` of any `x ∈ M` belongs to `M`. -/
theorem rank_toZFSet_mem {M : Set ZFSet.{u}} [TransitiveModel M] {x : ZFSet.{u}} (hx : x ∈ M) :
    x.rank.toZFSet ∈ M := by
  rw [← wfRec_rankStep_eq]
  exact wfRec_mem (fun _ _ r hr => TransitiveModel.union_mem
    (TransitiveModel.sUnion_mem (ran_mem hr)) (ran_mem hr)) definable3_rankStep hx

/-- The rank relation `α = x.rank.toZFSet` is definable in `M`. -/
theorem definable2_rank {M : Set ZFSet.{u}} [TransitiveModel M] :
    Definable2 M (fun x α => α = x.rank.toZFSet) := by
  have h := wfRec_definable (M := M) (G := rankStep)
    (fun _ _ _ hr => TransitiveModel.union_mem
      (TransitiveModel.sUnion_mem (ran_mem hr)) (ran_mem hr))
    definable3_rankStep
  exact h.of_iff fun ρ _ => by dsimp only; rw [wfRec_rankStep_eq]

end TopologyByExample.Forcing

end

end _Consolidated_005

-- Source: TopologyByExample.Forcing.Internal.Cardinals
section _Consolidated_006

/-!
# Internal Cardinal Arithmetic and the `Δ`-System Lemma inside Transitive Models

This file develops internal cardinal theory parametrically over any `[TransitiveModel M]`:

* Injections, surjections, bijections, and their `In M` existence predicates
  (`HasInjectionIn`, `HasSurjectionIn`, `HasBijectionIn`), with `Δ₀` definability.
* Internal ordinal addition `ordAdd` via `wfRec`, Cantor pairing on `ω`, and the injection
  `λ × ω ↪ λ` for every limit ordinal `λ ∈ M`.
* Cardinals inside `M` (`IsCardinalIn`, `cardIn`, `cardSuccIn`), `IsCountableIn`, `IsFiniteIn`,
  `aleph1In`, `aleph2In`, and the Continuum Hypothesis `CHIn M` together with its standard
  equivalences.
* Countable unions of countable sets in `M`, `ω₁^M`-unions of countable sets in `M`,
  finite/countable partial function spaces (`finSubsetsIn`, `finPartialFunsIn`,
  `cntPartialFunsIn`), and the **`Δ`-system lemma** inside `M`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-! ### Injections, Surjections, and Bijections -/

/-- `f` is an injection from `a` into `b`. -/
def IsInjection (a b f : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc a b f ∧
    ∀ x₁ ∈ a, ∀ x₂ ∈ a, ∀ y ∈ b, ZFSet.pair x₁ y ∈ f → ZFSet.pair x₂ y ∈ f → x₁ = x₂

/-- `f` is a surjection from `a` onto `b`. -/
def IsSurjection (a b f : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc a b f ∧ ∀ y ∈ b, ∃ x ∈ a, ZFSet.pair x y ∈ f

/-- `f` is a bijection from `a` onto `b`. -/
def IsBijection (a b f : ZFSet.{u}) : Prop :=
  IsInjection a b f ∧ IsSurjection a b f

/-- There exists an injection from `a` into `b` belonging to `M`. -/
def HasInjectionIn (M : Set ZFSet.{u}) (a b : ZFSet.{u}) : Prop :=
  ∃ f ∈ M, IsInjection a b f

/-- There exists a surjection from `a` onto `b` belonging to `M`. -/
def HasSurjectionIn (M : Set ZFSet.{u}) (a b : ZFSet.{u}) : Prop :=
  ∃ f ∈ M, IsSurjection a b f

/-- There exists a bijection from `a` onto `b` belonging to `M`. -/
def HasBijectionIn (M : Set ZFSet.{u}) (a b : ZFSet.{u}) : Prop :=
  ∃ f ∈ M, IsBijection a b f

theorem IsInjection.apply_inj {a b f : ZFSet.{u}} (hf : IsInjection a b f)
    {x₁ x₂ : ZFSet.{u}} (hx₁ : x₁ ∈ a) (hx₂ : x₂ ∈ a)
    (heq : apply f x₁ = apply f x₂) : x₁ = x₂ := by
  have hfn := isFunction_of_isFunc hf.1
  have hdom := dom_eq_of_isFunc hf.1
  have hp₁ : ZFSet.pair x₁ (apply f x₁) ∈ f := pair_apply_mem hfn (hdom ▸ hx₁)
  have hp₂ : ZFSet.pair x₂ (apply f x₁) ∈ f := heq ▸ pair_apply_mem hfn (hdom ▸ hx₂)
  have hyb : apply f x₁ ∈ b := (ZFSet.pair_mem_prod.mp (hf.1.1 hp₁)).2
  exact hf.2 x₁ hx₁ x₂ hx₂ (apply f x₁) hyb hp₁ hp₂

theorem isInjection_of_apply_inj {a b f : ZFSet.{u}} (hf : ZFSet.IsFunc a b f)
    (hinj : ∀ x₁ ∈ a, ∀ x₂ ∈ a, apply f x₁ = apply f x₂ → x₁ = x₂) :
    IsInjection a b f := by
  refine ⟨hf, fun x₁ hx₁ x₂ hx₂ y _ h₁ h₂ => ?_⟩
  have hfn := isFunction_of_isFunc hf
  exact hinj x₁ hx₁ x₂ hx₂ ((apply_eq_of_mem hfn h₁).trans (apply_eq_of_mem hfn h₂).symm)

theorem apply_mem_codomain {a b f x : ZFSet.{u}} (hf : ZFSet.IsFunc a b f) (hx : x ∈ a) :
    apply f x ∈ b := by
  have hfn := isFunction_of_isFunc hf
  have hp : ZFSet.pair x (apply f x) ∈ f := pair_apply_mem hfn ((dom_eq_of_isFunc hf).symm ▸ hx)
  exact (ZFSet.pair_mem_prod.mp (hf.1 hp)).2

/-! ### `Δ₀` Definability of `IsInjection`, `IsSurjection`, `IsBijection` -/

namespace Delta0Pred

variable {M : Set ZFSet.{u}}

theorem isInjection (hM : IsTransitiveClass M) (hne : M.Nonempty) (a b f : ℕ) :
    Delta0Pred M (fun ρ => IsInjection (ρ a) (ρ b) (ρ f)) := by
  have h2 : Delta0Pred M (fun ρ =>
      ∀ x₁ ∈ ρ a, ∀ x₂ ∈ ρ a, ∀ y ∈ ρ b,
        ZFSet.pair x₁ y ∈ ρ f → ZFSet.pair x₂ y ∈ ρ f → x₁ = x₂) :=
    ball hM a (ball hM (a + 1) (ball hM (b + 2)
      ((pair_mem hM hne 2 0 (f + 3)).imp
        ((pair_mem hM hne 1 0 (f + 3)).imp (eq hne 2 1)))))
  exact (isFunc hM hne a b f).and h2

theorem isSurjection (hM : IsTransitiveClass M) (hne : M.Nonempty) (a b f : ℕ) :
    Delta0Pred M (fun ρ => IsSurjection (ρ a) (ρ b) (ρ f)) := by
  have h2 : Delta0Pred M (fun ρ => ∀ y ∈ ρ b, ∃ x ∈ ρ a, ZFSet.pair x y ∈ ρ f) :=
    ball hM b (bex hM (a + 1) (pair_mem hM hne 0 1 (f + 2)))
  exact (isFunc hM hne a b f).and h2

theorem isBijection (hM : IsTransitiveClass M) (hne : M.Nonempty) (a b f : ℕ) :
    Delta0Pred M (fun ρ => IsBijection (ρ a) (ρ b) (ρ f)) :=
  (isInjection hM hne a b f).and (isSurjection hM hne a b f)

end Delta0Pred

/-! ### Basic Operations on Functions in `TransitiveModel M` -/

section FunctionOps

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The identity function on `a` (as a set of pairs). -/
def idFunc (a : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p => ∃ x ∈ a, p = ZFSet.pair x x) (ZFSet.prod a a)

theorem pair_mem_idFunc {a x y : ZFSet.{u}} :
    ZFSet.pair x y ∈ idFunc a ↔ x ∈ a ∧ x = y := by
  unfold idFunc
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hx, _⟩, z, _, hpair⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    exact ⟨hx, rfl⟩
  · rintro ⟨hx, rfl⟩
    exact ⟨⟨hx, hx⟩, x, hx, rfl⟩

theorem idFunc_mem {a : ZFSet.{u}} (ha : a ∈ M) : idFunc a ∈ M := by
  unfold idFunc
  have hP : Definable1 M (fun p => ∃ x ∈ a, p = ZFSet.pair x x) :=
    (Delta0Pred.bex_const TransitiveModel.trans ha
      (Delta0Pred.isPair TransitiveModel.trans TransitiveModel.nonempty 0 0 1)).toDefinable
  exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem ha ha)

theorem isBijection_idFunc (a : ZFSet.{u}) : IsBijection a a (idFunc a) := by
  have hfunc : ZFSet.IsFunc a a (idFunc a) := by
    refine ⟨ZFSet.sep_subset, fun x hx => ⟨x, pair_mem_idFunc.mpr ⟨hx, rfl⟩, fun y hy => ?_⟩⟩
    exact (pair_mem_idFunc.mp hy).2.symm
  refine ⟨⟨hfunc, fun x₁ _ x₂ _ y _ h₁ h₂ => ?_⟩, hfunc, fun y hy => ⟨y, hy, ?_⟩⟩
  · exact (pair_mem_idFunc.mp h₁).2.trans (pair_mem_idFunc.mp h₂).2.symm
  · exact pair_mem_idFunc.mpr ⟨hy, rfl⟩

/-- Inclusion function of a subset `a ⊆ b` into `b`. -/
theorem hasInjectionIn_of_subset {a b : ZFSet.{u}} (ha : a ∈ M) (hsub : a ⊆ b) :
    HasInjectionIn M a b := by
  refine ⟨idFunc a, idFunc_mem ha, ?_⟩
  have hfunc : ZFSet.IsFunc a b (idFunc a) := by
    refine ⟨fun p hp => ?_, fun x hx => ⟨x, pair_mem_idFunc.mpr ⟨hx, rfl⟩, fun y hy => ?_⟩⟩
    · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hsub hy⟩
    · exact (pair_mem_idFunc.mp hy).2.symm
  exact ⟨hfunc, fun x₁ _ x₂ _ y _ h₁ h₂ =>
    (pair_mem_idFunc.mp h₁).2.trans (pair_mem_idFunc.mp h₂).2.symm⟩

theorem hasBijectionIn_refl {a : ZFSet.{u}} (ha : a ∈ M) : HasBijectionIn M a a :=
  ⟨idFunc a, idFunc_mem ha, isBijection_idFunc a⟩

theorem hasInjectionIn_refl {a : ZFSet.{u}} (ha : a ∈ M) : HasInjectionIn M a a :=
  ⟨idFunc a, idFunc_mem ha, (isBijection_idFunc a).1⟩

theorem hasSurjectionIn_refl {a : ZFSet.{u}} (ha : a ∈ M) : HasSurjectionIn M a a :=
  ⟨idFunc a, idFunc_mem ha, (isBijection_idFunc a).2⟩

/-- Composition `g ∘ f` of two relations/functions `f : a → b` and `g : b → c`. -/
def compFunc (a b c f g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p => ∃ x ∈ a, ∃ y ∈ b, ∃ z ∈ c,
    p = ZFSet.pair x z ∧ ZFSet.pair x y ∈ f ∧ ZFSet.pair y z ∈ g) (ZFSet.prod a c)

theorem pair_mem_compFunc {a b c f g x z : ZFSet.{u}} :
    ZFSet.pair x z ∈ compFunc a b c f g ↔
      x ∈ a ∧ z ∈ c ∧ ∃ y ∈ b, ZFSet.pair x y ∈ f ∧ ZFSet.pair y z ∈ g := by
  unfold compFunc
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hx, hz⟩, x', _, y, hy, z', _, hpair, hxy, hyz⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    exact ⟨hx, hz, y, hy, hxy, hyz⟩
  · rintro ⟨hx, hz, y, hy, hxy, hyz⟩
    exact ⟨⟨hx, hz⟩, x, hx, y, hy, z, hz, rfl, hxy, hyz⟩

theorem compFunc_mem {a b c f g : ZFSet.{u}}
    (ha : a ∈ M) (hb : b ∈ M) (hc : c ∈ M) (hf : f ∈ M) (hg : g ∈ M) :
    compFunc a b c f g ∈ M := by
  unfold compFunc
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hP : Definable1 M (fun p => ∃ x ∈ a, ∃ y ∈ b, ∃ z ∈ c,
      p = ZFSet.pair x z ∧ ZFSet.pair x y ∈ f ∧ ZFSet.pair y z ∈ g) :=
    (Delta0Pred.bex_const hTrans ha
      (Delta0Pred.bex_const hTrans hb
        (Delta0Pred.bex_const hTrans hc
          ((Delta0Pred.isPair hTrans hNe 2 0 3).and
            ((Delta0Pred.pair_mem_const hTrans hNe hf 2 1).and
              (Delta0Pred.pair_mem_const hTrans hNe hg 1 0)))))).toDefinable
  exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem ha hc)

theorem isFunc_compFunc {a b c f g : ZFSet.{u}}
    (hf : ZFSet.IsFunc a b f) (hg : ZFSet.IsFunc b c g) :
    ZFSet.IsFunc a c (compFunc a b c f g) := by
  refine ⟨ZFSet.sep_subset, fun x hx => ?_⟩
  obtain ⟨y, hxy, hyuniq⟩ := hf.2 x hx
  have hyb : y ∈ b := (ZFSet.pair_mem_prod.mp (hf.1 hxy)).2
  obtain ⟨z, hyz, hzuniq⟩ := hg.2 y hyb
  have hzc : z ∈ c := (ZFSet.pair_mem_prod.mp (hg.1 hyz)).2
  refine ⟨z, pair_mem_compFunc.mpr ⟨hx, hzc, y, hyb, hxy, hyz⟩, fun z' hz' => ?_⟩
  obtain ⟨_, _, y', _, hxy', hy'z'⟩ := pair_mem_compFunc.mp hz'
  rw [hyuniq y' hxy'] at hy'z'
  exact hzuniq z' hy'z'

theorem hasInjectionIn_trans {a b c : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) (hc : c ∈ M)
    (h₁ : HasInjectionIn M a b) (h₂ : HasInjectionIn M b c) :
    HasInjectionIn M a c := by
  obtain ⟨f, hfM, hf⟩ := h₁
  obtain ⟨g, hgM, hg⟩ := h₂
  refine ⟨compFunc a b c f g, compFunc_mem ha hb hc hfM hgM, isFunc_compFunc hf.1 hg.1, ?_⟩
  intro x₁ hx₁ x₂ hx₂ z hzc h₁' h₂'
  obtain ⟨_, _, y₁, hy₁, hxy₁, hyz₁⟩ := pair_mem_compFunc.mp h₁'
  obtain ⟨_, _, y₂, hy₂, hxy₂, hyz₂⟩ := pair_mem_compFunc.mp h₂'
  have hy : y₁ = y₂ := hg.2 y₁ hy₁ y₂ hy₂ z hzc hyz₁ hyz₂
  exact hf.2 x₁ hx₁ x₂ hx₂ y₁ hy₁ hxy₁ (hy ▸ hxy₂)

theorem hasSurjectionIn_trans {a b c : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) (hc : c ∈ M)
    (h₁ : HasSurjectionIn M a b) (h₂ : HasSurjectionIn M b c) :
    HasSurjectionIn M a c := by
  obtain ⟨f, hfM, hf⟩ := h₁
  obtain ⟨g, hgM, hg⟩ := h₂
  refine ⟨compFunc a b c f g, compFunc_mem ha hb hc hfM hgM, isFunc_compFunc hf.1 hg.1, ?_⟩
  intro z hzc
  obtain ⟨y, hyb, hyz⟩ := hg.2 z hzc
  obtain ⟨x, hxa, hxy⟩ := hf.2 y hyb
  exact ⟨x, hxa, pair_mem_compFunc.mpr ⟨hxa, hzc, y, hyb, hxy, hyz⟩⟩

theorem hasBijectionIn_trans {a b c : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) (hc : c ∈ M)
    (h₁ : HasBijectionIn M a b) (h₂ : HasBijectionIn M b c) :
    HasBijectionIn M a c := by
  obtain ⟨f, hfM, hfI, hfS⟩ := h₁
  obtain ⟨g, hgM, hgI, hgS⟩ := h₂
  refine ⟨compFunc a b c f g, compFunc_mem ha hb hc hfM hgM, ?_, ?_⟩
  · refine ⟨isFunc_compFunc hfI.1 hgI.1, fun x₁ hx₁ x₂ hx₂ z hzc h₁' h₂' => ?_⟩
    obtain ⟨_, _, y₁, hy₁, hxy₁, hyz₁⟩ := pair_mem_compFunc.mp h₁'
    obtain ⟨_, _, y₂, hy₂, hxy₂, hyz₂⟩ := pair_mem_compFunc.mp h₂'
    have hy : y₁ = y₂ := hgI.2 y₁ hy₁ y₂ hy₂ z hzc hyz₁ hyz₂
    exact hfI.2 x₁ hx₁ x₂ hx₂ y₁ hy₁ hxy₁ (hy ▸ hxy₂)
  · refine ⟨isFunc_compFunc hfI.1 hgI.1, fun z hzc => ?_⟩
    obtain ⟨y, hyb, hyz⟩ := hgS.2 z hzc
    obtain ⟨x, hxa, hxy⟩ := hfS.2 y hyb
    exact ⟨x, hxa, pair_mem_compFunc.mpr ⟨hxa, hzc, y, hyb, hxy, hyz⟩⟩

/-- Converse relation `f⁻¹ = { (y, x) | (x, y) ∈ f }`. -/
def invFunc (a b f : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p => ∃ x ∈ a, ∃ y ∈ b, p = ZFSet.pair y x ∧ ZFSet.pair x y ∈ f)
    (ZFSet.prod b a)

theorem pair_mem_invFunc {a b f y x : ZFSet.{u}} :
    ZFSet.pair y x ∈ invFunc a b f ↔ x ∈ a ∧ y ∈ b ∧ ZFSet.pair x y ∈ f := by
  unfold invFunc
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hy, hx⟩, x', _, y', _, hpair, hxy⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    exact ⟨hx, hy, hxy⟩
  · rintro ⟨hx, hy, hxy⟩
    exact ⟨⟨hy, hx⟩, x, hx, y, hy, rfl, hxy⟩

theorem invFunc_mem {a b f : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) (hf : f ∈ M) :
    invFunc a b f ∈ M := by
  unfold invFunc
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hP : Definable1 M (fun p =>
      ∃ x ∈ a, ∃ y ∈ b, p = ZFSet.pair y x ∧ ZFSet.pair x y ∈ f) :=
    (Delta0Pred.bex_const hTrans ha
      (Delta0Pred.bex_const hTrans hb
        ((Delta0Pred.isPair hTrans hNe 0 1 2).and
          (Delta0Pred.pair_mem_const hTrans hNe hf 1 0)))).toDefinable
  exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hb ha)

theorem hasBijectionIn_symm {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (h : HasBijectionIn M a b) : HasBijectionIn M b a := by
  obtain ⟨f, hfM, hfI, hfS⟩ := h
  refine ⟨invFunc a b f, invFunc_mem ha hb hfM, ?_, ?_⟩
  · have hfunc : ZFSet.IsFunc b a (invFunc a b f) := by
      refine ⟨ZFSet.sep_subset, fun y hy => ?_⟩
      obtain ⟨x, hx, hxy⟩ := hfS.2 y hy
      refine ⟨x, pair_mem_invFunc.mpr ⟨hx, hy, hxy⟩, fun x' hx' => ?_⟩
      obtain ⟨hx', _, hx'y⟩ := pair_mem_invFunc.mp hx'
      exact hfI.2 x' hx' x hx y hy hx'y hxy
    refine ⟨hfunc, fun y₁ hy₁ y₂ hy₂ x hx h₁ h₂ => ?_⟩
    have h1 := (pair_mem_invFunc.mp h₁).2.2
    have h2 := (pair_mem_invFunc.mp h₂).2.2
    have hfn := isFunction_of_isFunc hfI.1
    exact hfn.2 x y₁ y₂ h1 h2
  · have hfunc : ZFSet.IsFunc b a (invFunc a b f) := by
      refine ⟨ZFSet.sep_subset, fun y hy => ?_⟩
      obtain ⟨x, hx, hxy⟩ := hfS.2 y hy
      refine ⟨x, pair_mem_invFunc.mpr ⟨hx, hy, hxy⟩, fun x' hx' => ?_⟩
      obtain ⟨hx', _, hx'y⟩ := pair_mem_invFunc.mp hx'
      exact hfI.2 x' hx' x hx y hy hx'y hxy
    refine ⟨hfunc, fun x hx => ?_⟩
    obtain ⟨y, hxy, _⟩ := hfI.1.2 x hx
    have hyb : y ∈ b := (ZFSet.pair_mem_prod.mp (hfI.1.1 hxy)).2
    exact ⟨y, hyb, pair_mem_invFunc.mpr ⟨hx, hyb, hxy⟩⟩

/-- From an injection `a ↪ b` in `M` with `a` nonempty, build a surjection `b ↠ a` in `M`. -/
theorem hasSurjectionIn_of_hasInjectionIn {a b : ZFSet.{u}}
    (ha : a ∈ M) (hb : b ∈ M) {a₀ : ZFSet.{u}} (ha₀ : a₀ ∈ a)
    (hinj : HasInjectionIn M a b) : HasSurjectionIn M b a := by
  obtain ⟨f, hfM, hf⟩ := hinj
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have ha₀M : a₀ ∈ M := hTrans ha ha₀
  let g := ZFSet.sep (fun p => ∃ y ∈ b, ∃ x ∈ a, p = ZFSet.pair y x ∧
      (ZFSet.pair x y ∈ f ∨ ((∀ x' ∈ a, ZFSet.pair x' y ∉ f) ∧ x = a₀))) (ZFSet.prod b a)
  have hgM : g ∈ M := by
    have hP : Definable1 M (fun p => ∃ y ∈ b, ∃ x ∈ a, p = ZFSet.pair y x ∧
        (ZFSet.pair x y ∈ f ∨ ((∀ x' ∈ a, ZFSet.pair x' y ∉ f) ∧ x = a₀))) :=
      (Delta0Pred.bex_const hTrans hb
        (Delta0Pred.bex_const hTrans ha
          ((Delta0Pred.isPair hTrans hNe 1 0 2).and
            ((Delta0Pred.pair_mem_const hTrans hNe hfM 0 1).or
              ((Delta0Pred.ball_const hTrans ha
                (Delta0Pred.pair_mem_const hTrans hNe hfM 0 2).not).and
                ((Delta0Pred.eq hNe 1 0).spec ha₀M)))))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hb ha)
  have hmem : ∀ y x, ZFSet.pair y x ∈ g ↔ y ∈ b ∧ x ∈ a ∧
      (ZFSet.pair x y ∈ f ∨ ((∀ x' ∈ a, ZFSet.pair x' y ∉ f) ∧ x = a₀)) := by
    intro y x
    simp only [g, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨hy, hx⟩, y', _, x', _, hpair, hor⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      exact ⟨hy, hx, hor⟩
    · rintro ⟨hy, hx, hor⟩
      exact ⟨⟨hy, hx⟩, y, hy, x, hx, rfl, hor⟩
  refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun y hy => ?_⟩, fun x hx => ?_⟩
  · by_cases hex : ∃ x ∈ a, ZFSet.pair x y ∈ f
    · obtain ⟨x, hx, hxy⟩ := hex
      refine ⟨x, (hmem y x).mpr ⟨hy, hx, Or.inl hxy⟩, fun x' hx' => ?_⟩
      obtain ⟨_, hx'a, hxy' | ⟨hno, _⟩⟩ := (hmem y x').mp hx'
      · exact hf.2 x' hx'a x hx y hy hxy' hxy
      · exact (hno x hx hxy).elim
    · push Not at hex
      refine ⟨a₀, (hmem y a₀).mpr ⟨hy, ha₀, Or.inr ⟨hex, rfl⟩⟩, fun x' hx' => ?_⟩
      obtain ⟨_, hx'a, hxy' | ⟨_, rfl⟩⟩ := (hmem y x').mp hx'
      · exact (hex x' hx'a hxy').elim
      · rfl
  · obtain ⟨y, hxy, _⟩ := hf.1.2 x hx
    have hyb : y ∈ b := (ZFSet.pair_mem_prod.mp (hf.1.1 hxy)).2
    exact ⟨y, hyb, (hmem y x).mpr ⟨hyb, hx, Or.inl hxy⟩⟩

/-- From a surjection `b ↠ a` in `M`, build an injection `a ↪ b` in `M` using Choice in `M`. -/
theorem hasInjectionIn_of_hasSurjectionIn {a b : ZFSet.{u}}
    (ha : a ∈ M) (hb : b ∈ M) (hsurj : HasSurjectionIn M b a) :
    HasInjectionIn M a b := by
  obtain ⟨f, hfM, hf⟩ := hsurj
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hb
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  -- For each `x ∈ a`, let `g(x) = e(ξ)` for the least `ξ ∈ γ` with `pair (e ξ) x ∈ f`.
  let g := ZFSet.sep (fun p => ∃ x ∈ a, ∃ y ∈ b, p = ZFSet.pair x y ∧
      ∃ ξ ∈ γ, ZFSet.pair ξ y ∈ e ∧ ZFSet.pair y x ∈ f ∧
        ∀ η ∈ ξ, ∀ y' ∈ b, ZFSet.pair η y' ∈ e → ZFSet.pair y' x ∉ f) (ZFSet.prod a b)
  have hgM : g ∈ M := by
    have hP : Definable1 M (fun p => ∃ x ∈ a, ∃ y ∈ b, p = ZFSet.pair x y ∧
        ∃ ξ ∈ γ, ZFSet.pair ξ y ∈ e ∧ ZFSet.pair y x ∈ f ∧
          ∀ η ∈ ξ, ∀ y' ∈ b, ZFSet.pair η y' ∈ e → ZFSet.pair y' x ∉ f) :=
      (Delta0Pred.bex_const hTrans ha
        (Delta0Pred.bex_const hTrans hb
          ((Delta0Pred.isPair hTrans hNe 1 0 2).and
            (Delta0Pred.bex_const hTrans hγM
              ((Delta0Pred.pair_mem_const hTrans hNe heM 0 1).and
                ((Delta0Pred.pair_mem_const hTrans hNe hfM 1 2).and
                  (Delta0Pred.ball hTrans 0
                    (Delta0Pred.ball_const hTrans hb
                      ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).imp
                        (Delta0Pred.pair_mem_const hTrans hNe hfM 0 4).not))))))))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem ha hb)
  have hmem : ∀ x y, ZFSet.pair x y ∈ g ↔ x ∈ a ∧ y ∈ b ∧
      ∃ ξ ∈ γ, ZFSet.pair ξ y ∈ e ∧ ZFSet.pair y x ∈ f ∧
        ∀ η ∈ ξ, ∀ y' ∈ b, ZFSet.pair η y' ∈ e → ZFSet.pair y' x ∉ f := by
    intro x y
    simp only [g, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨hx, hy⟩, x', _, y', _, hpair, hrest⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      exact ⟨hx, hy, hrest⟩
    · rintro ⟨hx, hy, hrest⟩
      exact ⟨⟨hx, hy⟩, x, hx, y, hy, rfl, hrest⟩
  have hfunc : ZFSet.IsFunc a b g := by
    refine ⟨ZFSet.sep_subset, fun x hx => ?_⟩
    -- Find the least `ξ ∈ γ` such that `∃ y ∈ b, pair ξ y ∈ e ∧ pair y x ∈ f`.
    let S : Set Ordinal.{u} :=
      { α | ∃ ξ ∈ γ, α = ξ.rank ∧ ∃ y ∈ b, ZFSet.pair ξ y ∈ e ∧ ZFSet.pair y x ∈ f }
    have hSne : S.Nonempty := by
      obtain ⟨y, hyb, hyx⟩ := hf.2 x hx
      obtain ⟨ξ, hξγ, hξy⟩ := heSurj y hyb
      exact ⟨ξ.rank, ξ, hξγ, rfl, y, hyb, hξy, hyx⟩
    let α₀ := WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hα₀ : α₀ ∈ S := WellFounded.min_mem _ S hSne
    obtain ⟨ξ₀, hξ₀γ, hξ₀r, y₀, hy₀b, hξ₀y₀, hy₀x⟩ := hα₀
    have hmin : ∀ η ∈ ξ₀, ∀ y' ∈ b, ZFSet.pair η y' ∈ e → ZFSet.pair y' x ∉ f := by
      intro η hη y' hy'b hηy' hy'x
      have hηγ : η ∈ γ := hγOrd.isTransitive.mem_trans hη hξ₀γ
      have hlt : η.rank < α₀ := hξ₀r ▸ ZFSet.rank_lt_of_mem hη
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨η, hηγ, rfl, y', hy'b, hηy', hy'x⟩ hlt
    refine ⟨y₀, (hmem x y₀).mpr ⟨hx, hy₀b, ξ₀, hξ₀γ, hξ₀y₀, hy₀x, hmin⟩, fun y₁ hy₁ => ?_⟩
    obtain ⟨_, hy₁b, ξ₁, hξ₁γ, hξ₁y₁, hy₁x, hmin₁⟩ := (hmem x y₁).mp hy₁
    have hξeq : ξ₁ = ξ₀ := by
      have hξ₁Ord := hγOrd.mem hξ₁γ
      have hξ₀Ord := hγOrd.mem hξ₀γ
      rcases ZFSet.IsOrdinal.mem_trichotomous hξ₁Ord hξ₀Ord with hlt | heq | hgt
      · exact (hmin ξ₁ hlt y₁ hy₁b hξ₁y₁ hy₁x).elim
      · exact heq
      · exact (hmin₁ ξ₀ hgt y₀ hy₀b hξ₀y₀ hy₀x).elim
    subst hξeq
    exact (isFunction_of_isFunc heFunc).2 ξ₁ y₁ y₀ hξ₁y₁ hξ₀y₀
  refine ⟨g, hgM, hfunc, fun x₁ _ x₂ _ y _ h₁ h₂ => ?_⟩
  obtain ⟨_, _, _, _, _, hyx₁, _⟩ := (hmem x₁ y).mp h₁
  obtain ⟨_, _, _, _, _, hyx₂, _⟩ := (hmem x₂ y).mp h₂
  exact (isFunction_of_isFunc hf.1).2 y x₁ x₂ hyx₁ hyx₂

/-- **Cantor's Theorem inside `M`**: there is no surjection in `M` from `a` onto `𝒫^M(a)`. -/
theorem not_hasSurjectionIn_powersetIn {a : ZFSet.{u}} (ha : a ∈ M) :
    ¬ HasSurjectionIn M a (TransitiveModel.powersetIn M a) := by
  rintro ⟨f, hfM, hfFunc, hfSurj⟩
  let d := ZFSet.sep
    (fun x => ∀ y ∈ TransitiveModel.powersetIn M a, ZFSet.pair x y ∈ f → x ∉ y) a
  have hPM : TransitiveModel.powersetIn M a ∈ M := TransitiveModel.powersetIn_mem ha
  have hdM : d ∈ M := by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hP : Definable1 M
        (fun x => ∀ y ∈ TransitiveModel.powersetIn M a, ZFSet.pair x y ∈ f → x ∉ y) :=
      (Delta0Pred.ball_const hTrans hPM
        ((Delta0Pred.pair_mem_const hTrans hNe hfM 1 0).imp
          (Delta0Pred.mem hNe 1 0).not)).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP ha
  have hdP : d ∈ TransitiveModel.powersetIn M a :=
    (TransitiveModel.mem_powersetIn ha).mpr ⟨hdM, ZFSet.sep_subset⟩
  obtain ⟨x, hxa, hxd⟩ := hfSurj d hdP
  have hfn := isFunction_of_isFunc hfFunc
  by_cases h : x ∈ d
  · exact (ZFSet.mem_sep.mp h).2 d hdP hxd h
  · apply h
    refine ZFSet.mem_sep.mpr ⟨hxa, fun y _ hxy => ?_⟩
    rw [hfn.2 x y d hxy hxd]
    exact h

end FunctionOps

/-! ### Ordinal Addition and Cantor Pairing inside `TransitiveModel M` -/

/-- Step function for internal ordinal addition `ordAdd α`:
`ordAddStep α _ r = α ∪ ⋃₀ (ran r) ∪ ran r`. -/
def ordAddStep (α _ r : ZFSet.{u}) : ZFSet.{u} :=
  α ∪ ZFSet.sUnion (ran r) ∪ ran r

/-- Internal ordinal addition `ordAdd α β`, defined by well-founded `∈`-recursion on `β`. -/
def ordAdd (α β : ZFSet.{u}) : ZFSet.{u} :=
  wfRec (ordAddStep α) β

/-- `(Order.succ a).toZFSet = insert a.toZFSet a.toZFSet`. -/
theorem toZFSet_succ (a : Ordinal.{u}) :
    (Order.succ a).toZFSet = insert a.toZFSet a.toZFSet := by
  ext z
  rw [ZFSet.mem_insert_iff, Ordinal.mem_toZFSet_iff, Ordinal.mem_toZFSet_iff]
  constructor
  · rintro ⟨c, hc, rfl⟩
    rcases (Order.lt_succ_iff.mp hc).eq_or_lt with rfl | hlt
    · exact Or.inl rfl
    · exact Or.inr ⟨c, hlt, rfl⟩
  · rintro (rfl | ⟨c, hlt, rfl⟩)
    · exact ⟨a, Order.lt_succ a, rfl⟩
    · exact ⟨c, Order.lt_succ_iff.mpr (le_of_lt hlt), rfl⟩

/-- The finite von Neumann ordinal `n` inside `ZFSet.{u}`. -/
def zfNat : ℕ → ZFSet.{u}
  | 0 => ∅
  | n + 1 => insert (zfNat n) (zfNat n)

private theorem zfNat_eq_ofNat (n : ℕ) : zfNat.{u} n = ZFSet.mk (PSet.ofNat n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [zfNat, ih, PSet.ofNat]
    rfl

theorem mem_omega_iff {x : ZFSet.{u}} : x ∈ ZFSet.omega ↔ ∃ n : ℕ, x = zfNat.{u} n := by
  induction x using Quotient.inductionOn with
  | _ x =>
    constructor
    · rintro ⟨⟨n⟩, h⟩
      exact ⟨n, (ZFSet.sound h).trans (zfNat_eq_ofNat n).symm⟩
    · rintro ⟨n, h⟩
      rw [h, zfNat_eq_ofNat]
      exact ⟨⟨n⟩, PSet.Equiv.rfl⟩

theorem zfNat_eq_toZFSet (n : ℕ) : zfNat.{u} n = (n : Ordinal.{u}).toZFSet := by
  induction n with
  | zero =>
    simp [zfNat]
  | succ n ih =>
    rw [zfNat, ih, Nat.cast_succ, ← Order.succ_eq_add_one, toZFSet_succ]

theorem isOrdinal_zfNat (n : ℕ) : (zfNat.{u} n).IsOrdinal := by
  rw [zfNat_eq_toZFSet]
  exact ZFSet.isOrdinal_toZFSet _

theorem rank_zfNat (n : ℕ) : (zfNat.{u} n).rank = (n : Ordinal.{u}) := by
  rw [zfNat_eq_toZFSet, Ordinal.rank_toZFSet]

theorem zfNat_mem_omega (n : ℕ) : zfNat.{u} n ∈ ZFSet.omega :=
  mem_omega_iff.mpr ⟨n, rfl⟩

theorem zfNat_mem_iff {m n : ℕ} : zfNat.{u} m ∈ zfNat.{u} n ↔ m < n := by
  rw [zfNat_eq_toZFSet, zfNat_eq_toZFSet, Ordinal.toZFSet_mem_toZFSet_iff, Nat.cast_lt]

theorem zfNat_subset_iff {m n : ℕ} : zfNat.{u} m ⊆ zfNat.{u} n ↔ m ≤ n := by
  constructor
  · intro hsub
    by_contra h
    have hlt : n < m := by omega
    exact ZFSet.mem_irrefl _ (hsub (zfNat_mem_iff.mpr hlt))
  · intro hle z hz
    rw [zfNat_eq_toZFSet, Ordinal.mem_toZFSet_iff] at hz ⊢
    obtain ⟨c, hc, rfl⟩ := hz
    exact ⟨c, lt_of_lt_of_le hc (Nat.cast_le.mpr hle), rfl⟩

theorem zfNat_injective : Function.Injective (zfNat.{u}) := by
  intro m n h
  have := congrArg ZFSet.rank h
  rw [rank_zfNat, rank_zfNat] at this
  exact Nat.cast_injective this

/-- `ZFSet.omega` is a von Neumann ordinal. -/
theorem isOrdinal_omega : ZFSet.IsOrdinal ZFSet.omega.{u} := by
  rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
  refine ⟨fun y hy => ?_, fun y hy => ?_⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
    clear hy
    induction n with
    | zero => exact ZFSet.empty_subset _
    | succ n ih =>
      intro z hz
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hzn
      · exact zfNat_mem_omega n
      · exact ih hzn
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
    exact isOrdinal_zfNat n

/-- `ZFSet.omega` is a limit ordinal. -/
theorem isLimitOrdinal_omega : IsLimitOrdinal ZFSet.omega.{u} :=
  ⟨isOrdinal_omega, fun h => ZFSet.notMem_empty _ (h ▸ ZFSet.omega_zero),
    fun _ h => ZFSet.omega_succ h⟩

/-- On von Neumann ordinals, `ordAdd α β` equals `(α.rank + β.rank).toZFSet`. -/
theorem ordAdd_eq_toZFSet {α β : ZFSet.{u}} (hα : ZFSet.IsOrdinal α) (hβ : ZFSet.IsOrdinal β) :
    ordAdd α β = (α.rank + β.rank).toZFSet := by
  induction β using ZFSet.inductionOn with
  | h β ih =>
    unfold ordAdd
    rw [wfRec_eq, ordAddStep]
    ext z
    rw [ZFSet.mem_union, ZFSet.mem_union, ZFSet.mem_sUnion, Ordinal.mem_toZFSet_iff]
    constructor
    · rintro ((hzα | ⟨t, htr, hzt⟩) | hzr)
      · rw [← hα.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff] at hzα
        obtain ⟨c, hc, rfl⟩ := hzα
        have hle : α.rank ≤ α.rank + β.rank := by
          have := (add_le_add_iff_left α.rank).mpr (zero_le : (0 : Ordinal.{u}) ≤ β.rank)
          rwa [add_zero] at this
        exact ⟨c, lt_of_lt_of_le hc hle, rfl⟩
      · obtain ⟨γ, hγ⟩ := mem_ran.mp htr
        obtain ⟨γ', hγ'β, hpair⟩ := mem_wfRecGraph.mp hγ
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
        have hγOrd := hβ.mem hγ'β
        rw [show wfRec (ordAddStep α) γ = ordAdd α γ from rfl, ih γ hγ'β hγOrd,
          Ordinal.mem_toZFSet_iff] at hzt
        obtain ⟨c, hc, rfl⟩ := hzt
        exact ⟨c, hc.trans ((add_lt_add_iff_left α.rank).mpr (ZFSet.rank_lt_of_mem hγ'β)), rfl⟩
      · obtain ⟨γ, hγ⟩ := mem_ran.mp hzr
        obtain ⟨γ', hγ'β, hpair⟩ := mem_wfRecGraph.mp hγ
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
        have hγOrd := hβ.mem hγ'β
        refine ⟨α.rank + γ.rank,
          (add_lt_add_iff_left α.rank).mpr (ZFSet.rank_lt_of_mem hγ'β), ?_⟩
        exact (ih γ hγ'β hγOrd).symm
    · rintro ⟨c, hc, rfl⟩
      by_cases hca : c < α.rank
      · left; left
        rw [← hα.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]
        exact ⟨c, hca, rfl⟩
      · have hac : α.rank ≤ c := le_of_not_gt hca
        let d := c - α.rank
        have hcd : α.rank + d = c := Ordinal.add_sub_cancel_of_le hac
        have hdb : d < β.rank := by
          by_contra h
          have hbd : β.rank ≤ d := le_of_not_gt h
          exact not_lt_of_ge (hcd ▸ (add_le_add_iff_left α.rank).mpr hbd) hc
        have hdβ : d.toZFSet ∈ β := by
          rw [← hβ.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]
          exact ⟨d, hdb, rfl⟩
        have hdOrd : ZFSet.IsOrdinal d.toZFSet := hβ.mem hdβ
        right
        have heq : wfRec (ordAddStep α) d.toZFSet = c.toZFSet := by
          change ordAdd α d.toZFSet = c.toZFSet
          rw [ih d.toZFSet hdβ hdOrd, Ordinal.rank_toZFSet, hcd]
        rw [← heq]
        exact mem_ran.mpr ⟨d.toZFSet, mem_wfRecGraph.mpr ⟨d.toZFSet, hdβ, rfl⟩⟩

theorem isOrdinal_ordAdd {α β : ZFSet.{u}} (hα : ZFSet.IsOrdinal α) (hβ : ZFSet.IsOrdinal β) :
    ZFSet.IsOrdinal (ordAdd α β) := by
  rw [ordAdd_eq_toZFSet hα hβ]
  exact ZFSet.isOrdinal_toZFSet _

theorem ordAdd_empty {α : ZFSet.{u}} (hα : ZFSet.IsOrdinal α) : ordAdd α ∅ = α := by
  rw [ordAdd_eq_toZFSet hα ZFSet.isOrdinal_empty, ZFSet.rank_empty, add_zero, hα.toZFSet_rank_eq]

theorem ordAdd_succ {α β : ZFSet.{u}} (hα : ZFSet.IsOrdinal α) (hβ : ZFSet.IsOrdinal β) :
    ordAdd α (insert β β) = insert (ordAdd α β) (ordAdd α β) := by
  have hβs : ZFSet.IsOrdinal (insert β β) := ZFSet.isOrdinal_succ hβ
  rw [ordAdd_eq_toZFSet hα hβs, ordAdd_eq_toZFSet hα hβ]
  have hr : (insert β β).rank = Order.succ β.rank := by
    rw [ZFSet.rank_insert, max_eq_left (Order.le_succ β.rank)]
  rw [hr, Order.succ_eq_add_one, ← add_assoc, ← Order.succ_eq_add_one, toZFSet_succ]

theorem ordAdd_zfNat (m n : ℕ) :
    ordAdd (zfNat.{u} m) (zfNat.{u} n) = zfNat.{u} (m + n) := by
  induction n with
  | zero => exact ordAdd_empty (isOrdinal_zfNat m)
  | succ n ih =>
    rw [zfNat, ordAdd_succ (isOrdinal_zfNat m) (isOrdinal_zfNat n), ih, Nat.add_succ, zfNat]

theorem ordAdd_mem_of_isLimitOrdinal {lam α n : ZFSet.{u}}
    (hlam : IsLimitOrdinal lam) (hα : α ∈ lam) (hn : n ∈ ZFSet.omega) :
    ordAdd α n ∈ lam := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  clear hn
  induction k with
  | zero => rwa [zfNat, ordAdd_empty (hlam.1.mem hα)]
  | succ k ih =>
    rw [zfNat, ordAdd_succ (hlam.1.mem hα) (isOrdinal_zfNat k)]
    exact hlam.2.2 _ ih

theorem ordAdd_right_inj {α β₁ β₂ : ZFSet.{u}} (hα : ZFSet.IsOrdinal α)
    (hβ₁ : ZFSet.IsOrdinal β₁) (hβ₂ : ZFSet.IsOrdinal β₂)
    (heq : ordAdd α β₁ = ordAdd α β₂) : β₁ = β₂ := by
  rw [ordAdd_eq_toZFSet hα hβ₁, ordAdd_eq_toZFSet hα hβ₂] at heq
  have hr : α.rank + β₁.rank = α.rank + β₂.rank := Ordinal.toZFSet_injective heq
  have hβr : β₁.rank = β₂.rank := add_left_cancel hr
  rw [← hβ₁.toZFSet_rank_eq, ← hβ₂.toZFSet_rank_eq, hβr]

section OrdAddDefinable

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem definable4_ordAddStep :
    DefinablePred M (fun ρ => ρ 3 = ordAddStep (ρ 0) (ρ 1) (ρ 2)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h1 : DefinablePred M (fun ρ =>
      ∀ z ∈ ρ 3, z ∈ ρ 0 ∨
        ∃ p ∈ ρ 2, ∃ u ∈ p, ∃ a ∈ u, ∃ v ∈ p, ∃ t ∈ v,
          p = ZFSet.pair a t ∧ (z ∈ t ∨ z = t)) :=
    (Delta0Pred.ball hTrans 3
      ((Delta0Pred.mem hNe 0 1).or
        (Delta0Pred.bex hTrans 3
          (Delta0Pred.bex hTrans 0
            (Delta0Pred.bex hTrans 0
              (Delta0Pred.bex hTrans 2
                (Delta0Pred.bex hTrans 0
                  ((Delta0Pred.isPair hTrans hNe 2 0 4).and
                    ((Delta0Pred.mem hNe 5 0).or (Delta0Pred.eq hNe 5 0)))))))))).toDefinable
  have h2 : DefinablePred M (fun ρ =>
      ρ 0 ⊆ ρ 3 ∧
        ∀ p ∈ ρ 2, ∀ u ∈ p, ∀ a ∈ u, ∀ v ∈ p, ∀ t ∈ v,
          p = ZFSet.pair a t → (t ⊆ ρ 3 ∧ t ∈ ρ 3)) :=
    ((Delta0Pred.subset hTrans hNe 0 3).and
      (Delta0Pred.ball hTrans 2
        (Delta0Pred.ball hTrans 0
          (Delta0Pred.ball hTrans 0
            (Delta0Pred.ball hTrans 2
              (Delta0Pred.ball hTrans 0
                ((Delta0Pred.isPair hTrans hNe 2 0 4).imp
                  ((Delta0Pred.subset hTrans hNe 0 8).and
                    (Delta0Pred.mem hNe 0 8))))))))).toDefinable
  refine (h1.and h2).of_iff fun ρ _ => ?_
  unfold ordAddStep
  constructor
  · rintro ⟨hfwd, hsub, hbwd⟩
    ext z
    rw [ZFSet.mem_union, ZFSet.mem_union, ZFSet.mem_sUnion]
    constructor
    · intro hzy
      rcases hfwd z hzy with hz0 | ⟨p, hpr, _, _, a, _, _, _, t, _, hpeq, hzt | rfl⟩
      · exact Or.inl (Or.inl hz0)
      · exact Or.inl (Or.inr ⟨t, mem_ran.mpr ⟨a, hpeq ▸ hpr⟩, hzt⟩)
      · exact Or.inr (mem_ran.mpr ⟨a, hpeq ▸ hpr⟩)
    · rintro ((hz0 | ⟨t, htr, hzt⟩) | hzr)
      · exact hsub hz0
      · obtain ⟨a, ha⟩ := mem_ran.mp htr
        exact (hbwd (ZFSet.pair a t) ha {a} (ZFSet.mem_pair.mpr (Or.inl rfl)) a
          (ZFSet.mem_singleton.mpr rfl) {a, t} (ZFSet.mem_pair.mpr (Or.inr rfl)) t
          (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl).1 hzt
      · obtain ⟨a, ha⟩ := mem_ran.mp hzr
        exact (hbwd (ZFSet.pair a z) ha {a} (ZFSet.mem_pair.mpr (Or.inl rfl)) a
          (ZFSet.mem_singleton.mpr rfl) {a, z} (ZFSet.mem_pair.mpr (Or.inr rfl)) z
          (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl).2
  · intro heq
    refine ⟨fun z hzy => ?_,
      fun z hz0 => heq ▸ ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hz0))),
      fun p hpr _ _ a _ _ _ t _ hpeq => ?_⟩
    · rw [heq, ZFSet.mem_union, ZFSet.mem_union, ZFSet.mem_sUnion] at hzy
      rcases hzy with (hz0 | ⟨t, htr, hzt⟩) | hzr
      · exact Or.inl hz0
      · obtain ⟨a, ha⟩ := mem_ran.mp htr
        exact Or.inr ⟨ZFSet.pair a t, ha, {a}, ZFSet.mem_pair.mpr (Or.inl rfl), a,
          ZFSet.mem_singleton.mpr rfl, {a, t}, ZFSet.mem_pair.mpr (Or.inr rfl), t,
          ZFSet.mem_pair.mpr (Or.inr rfl), rfl, Or.inl hzt⟩
      · obtain ⟨a, ha⟩ := mem_ran.mp hzr
        exact Or.inr ⟨ZFSet.pair a z, ha, {a}, ZFSet.mem_pair.mpr (Or.inl rfl), a,
          ZFSet.mem_singleton.mpr rfl, {a, z}, ZFSet.mem_pair.mpr (Or.inr rfl), z,
          ZFSet.mem_pair.mpr (Or.inr rfl), rfl, Or.inr rfl⟩
    · have htr : t ∈ ran (ρ 2) := mem_ran.mpr ⟨a, hpeq ▸ hpr⟩
      rw [heq]
      exact ⟨fun z hzt => ZFSet.mem_union.mpr
          (Or.inl (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sUnion.mpr ⟨t, htr, hzt⟩)))),
        ZFSet.mem_union.mpr (Or.inr htr)⟩

theorem ordAdd_mem {α β : ZFSet.{u}} (hα : α ∈ M) (hβ : β ∈ M) : ordAdd α β ∈ M := by
  have hStep : Definable3 M (fun x r y => y = ordAddStep α x r) :=
    (definable4_ordAddStep (M := M)).spec hα
  exact wfRec_mem (fun _ _ r hr => TransitiveModel.union_mem
    (TransitiveModel.union_mem hα (TransitiveModel.sUnion_mem (ran_mem hr))) (ran_mem hr))
    hStep hβ

/-- `ordAdd α β` is jointly definable in `(α, β, z)` inside `M`. -/
theorem definable3_ordAdd : Definable3 M (fun α β z => z = ordAdd α β) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  -- `IsWfRecApprox (ordAddStep α) f` is jointly `Definable2 M (fun α f => ...)`
  have hApprox : Definable2 M (fun α f => IsWfRecApprox (ordAddStep α) f) := by
    have hInner : DefinablePred M (fun ρ =>
        ρ 0 = restrict (ρ 4) (ρ 1) ∧
        ∃ y ∈ M, ZFSet.pair (ρ 1) y ∈ ρ 4 ∧ y = ordAddStep (ρ 3) (ρ 1) (ρ 0)) :=
      (Delta0Pred.isRestrict hTrans hNe 4 1 0).toDefinable.and
        (DefinablePred.ex
          ((Delta0Pred.pair_mem hTrans hNe 2 0 5).toDefinable.and
            ((definable4_ordAddStep (M := M)).reindex
              (fun | 0 => 4 | 1 => 2 | 2 => 1 | 3 => 0 | n => n))))
    have hStep : DefinablePred M (fun ρ =>
        ρ 0 = dom (ρ 2) ∧ (ρ 0).IsTransitive ∧
        ∀ z ∈ ρ 0, ∃ r ∈ M, r = restrict (ρ 2) z ∧
          ∃ y ∈ M, ZFSet.pair z y ∈ ρ 2 ∧ y = ordAddStep (ρ 1) z r) :=
      (Delta0Pred.isDom hTrans hNe 2 0).toDefinable.and
        ((Delta0Pred.isTransitive hTrans hNe 0).toDefinable.and
          (DefinablePred.ball hTrans 0 (DefinablePred.ex hInner)))
    have hFull : DefinablePred M (fun ρ =>
        IsFunction (ρ 1) ∧
        ∃ d ∈ M, d = dom (ρ 1) ∧ d.IsTransitive ∧
          ∀ z ∈ d, ∃ r ∈ M, r = restrict (ρ 1) z ∧
            ∃ y ∈ M, ZFSet.pair z y ∈ ρ 1 ∧ y = ordAddStep (ρ 0) z r) :=
      (Delta0Pred.isFunction hTrans hNe 1).toDefinable.and (DefinablePred.ex hStep)
    refine hFull.of_iff fun ρ hρ => ?_
    unfold IsWfRecApprox
    refine and_congr_right fun hfunc => ?_
    constructor
    · rintro ⟨d, _, rfl, hdT, hb⟩
      refine ⟨hdT, fun z hz => ?_⟩
      obtain ⟨r, _, rfl, y, _, hyf, hyG⟩ := hb z hz
      rw [apply_eq_of_mem hfunc hyf, hyG]
    · rintro ⟨hdT, hb⟩
      refine ⟨dom (ρ 1), dom_mem (hρ 1), rfl, hdT, fun z hz => ?_⟩
      have hzM := hTrans (dom_mem (hρ 1)) hz
      exact ⟨restrict (ρ 1) z, restrict_mem (hρ 1) hzM, rfl,
        apply (ρ 1) z, apply_mem (hρ 1) hzM, pair_apply_mem hfunc hz, hb z hz⟩
  -- `z = ordAdd α β ↔ ∃ f ∈ M, IsWfRecApprox (ordAddStep α) f ∧ pair β z ∈ f`
  have hDef : DefinablePred M (fun ρ =>
      ∃ f ∈ M, IsWfRecApprox (ordAddStep (ρ 0)) f ∧ ZFSet.pair (ρ 1) (ρ 2) ∈ f) :=
    DefinablePred.ex
      ((hApprox.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
        (Delta0Pred.pair_mem hTrans hNe 2 3 0).toDefinable)
  refine hDef.of_iff fun ρ hρ => ?_
  have hStep : Definable3 M (fun x r y => y = ordAddStep (ρ 0) x r) :=
    (definable4_ordAddStep (M := M)).spec (hρ 0)
  have hClosed : ∀ x ∈ M, ∀ r ∈ M, ordAddStep (ρ 0) x r ∈ M := fun _ _ r hr =>
    TransitiveModel.union_mem
      (TransitiveModel.union_mem (hρ 0) (TransitiveModel.sUnion_mem (ran_mem hr))) (ran_mem hr)
  constructor
  · rintro ⟨f, _, hf, hp⟩
    rw [← apply_eq_of_mem hf.1 hp, hf.apply_eq (mem_dom.mpr ⟨ρ 2, hp⟩)]
    rfl
  · intro heq
    obtain ⟨f, hfM, hf, hmem⟩ := exists_wfRecApprox_mem hClosed hStep (hρ 1)
    refine ⟨f, hfM, hf, ?_⟩
    rw [heq]
    have hpair := pair_apply_mem hf.1 hmem
    rwa [hf.apply_eq hmem] at hpair

/-- Step function for triangular numbers `tri(n) = n * (n + 1) / 2` on `ω`. -/
def triStep (_ r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sUnion (ZFSet.range fun k : dom r => ordAdd (apply r k.val) (insert k.val k.val))

/-- Triangular numbers `tri(n) = n * (n + 1) / 2` on `ω`, via `wfRec`. -/
def tri (n : ZFSet.{u}) : ZFSet.{u} :=
  wfRec triStep n

theorem mem_triStep {x r w : ZFSet.{u}} (hr : IsFunction r) :
    w ∈ triStep x r ↔ ∃ k y, ZFSet.pair k y ∈ r ∧ w ∈ ordAdd y (insert k k) := by
  unfold triStep
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨t, ht, hwt⟩
    obtain ⟨⟨k, hk⟩, rfl⟩ := ZFSet.mem_range.mp ht
    exact ⟨k, apply r k, pair_apply_mem hr hk, hwt⟩
  · rintro ⟨k, y, hky, hw⟩
    refine ⟨ordAdd y (insert k k), ZFSet.mem_range.mpr ⟨⟨k, mem_dom.mpr ⟨y, hky⟩⟩, ?_⟩, hw⟩
    rw [apply_eq_of_mem hr hky]

theorem tri_zfNat (n : ℕ) : tri (zfNat.{u} n) = zfNat.{u} (n * (n + 1) / 2) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    unfold tri
    rw [wfRec_eq]
    have hfn : IsFunction (wfRecGraph triStep (zfNat.{u} n)) := by
      refine ⟨fun p hp => ?_, fun a b₁ b₂ h₁ h₂ => ?_⟩
      · obtain ⟨y, _, rfl⟩ := mem_wfRecGraph.mp hp; exact ⟨y, wfRec triStep y, rfl⟩
      · obtain ⟨y₁, _, h1⟩ := mem_wfRecGraph.mp h₁
        obtain ⟨y₂, _, h2⟩ := mem_wfRecGraph.mp h₂
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
        rfl
    cases n with
    | zero =>
      ext w
      rw [mem_triStep hfn]
      simp only [Nat.zero_mul, Nat.zero_div, zfNat, ZFSet.notMem_empty, iff_false,
        not_exists, not_and]
      intro k y hky
      obtain ⟨z, hz, _⟩ := mem_wfRecGraph.mp hky
      exact (ZFSet.notMem_empty _ hz).elim
    | succ n =>
      have htri_le : ∀ k ≤ n, k * (k + 1) / 2 + (k + 1) ≤ n * (n + 1) / 2 + (n + 1) := by
        intro k hk
        have hmul : k * (k + 1) ≤ n * (n + 1) := Nat.mul_le_mul hk (Nat.succ_le_succ hk)
        have hdiv : k * (k + 1) / 2 ≤ n * (n + 1) / 2 := Nat.div_le_div_right hmul
        omega
      have hstep : (n + 1) * (n + 1 + 1) / 2 = n * (n + 1) / 2 + (n + 1) := by
        have h1 : (n + 1) * (n + 1 + 1) = n * (n + 1) + 2 * (n + 1) := by
          rw [Nat.mul_add, Nat.add_mul, Nat.one_mul, Nat.mul_one]
          omega
        omega
      ext w
      rw [mem_triStep hfn, hstep]
      constructor
      · rintro ⟨k, y, hky, hw⟩
        obtain ⟨k', hk', hpair⟩ := mem_wfRecGraph.mp hky
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
        have hkn : k ∈ ZFSet.omega :=
          isOrdinal_omega.isTransitive.mem_trans hk' (zfNat_mem_omega (n + 1))
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp hkn
        have hjn : j < n + 1 := zfNat_mem_iff.mp hk'
        have hj_ih : wfRec triStep (zfNat.{u} j) = zfNat.{u} (j * (j + 1) / 2) := ih j hjn
        rw [hj_ih] at hw
        change w ∈ ordAdd (zfNat.{u} (j * (j + 1) / 2)) (zfNat.{u} (j + 1)) at hw
        rw [ordAdd_zfNat] at hw
        exact (zfNat_subset_iff.mpr (htri_le j (by omega))) hw
      · intro hw
        have hn_mem : zfNat.{u} n ∈ zfNat.{u} (n + 1) := zfNat_mem_iff.mpr (Nat.lt_succ_self n)
        refine ⟨zfNat.{u} n, wfRec triStep (zfNat.{u} n),
          mem_wfRecGraph.mpr ⟨zfNat.{u} n, hn_mem, rfl⟩, ?_⟩
        change w ∈ ordAdd (tri (zfNat.{u} n)) (zfNat.{u} (n + 1))
        rw [ih n (Nat.lt_succ_self n), ordAdd_zfNat]
        exact hw

private theorem triStep_mem {x r : ZFSet.{u}} (_hx : x ∈ M) (hr : r ∈ M) :
    triStep x r ∈ M := by
  unfold triStep
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hOA := definable3_ordAdd (M := M)
  -- Use replacement on `dom r` sending `k ↦ ordAdd (apply r k) (insert k k)`.
  let Q : ZFSet.{u} → ZFSet.{u} → Prop :=
    fun k z => ∃ y ∈ M, y = apply r k ∧ ∃ s ∈ M, s = insert k k ∧ z = ordAdd y s
  have hApp : Definable2 M (fun k y => y = apply r k) := by
    have h1 : DefinablePred M (fun ρ =>
        (∃ b ∈ ran r, ZFSet.pair (ρ 0) b ∈ r ∧ ρ 1 = b) ∨
        ((∀ b ∈ ran r, ZFSet.pair (ρ 0) b ∉ r) ∧ ρ 1 = ∅)) :=
      ((Delta0Pred.bex_const hTrans (ran_mem hr)
        ((Delta0Pred.pair_mem_const hTrans hNe hr 1 0).and (Delta0Pred.eq hNe 2 0))).or
        ((Delta0Pred.ball_const hTrans (ran_mem hr)
          (Delta0Pred.pair_mem_const hTrans hNe hr 1 0).not).and
          (Delta0Pred.isEmpty hTrans hNe 1))).toDefinable
    -- Note: `apply r k = sUnion { b ∈ ran r | pair k b ∈ r }`; when `r` is arbitrary, just build
    -- `apply r k` directly by `sUnion`:
    have h2 : DefinablePred M (fun ρ =>
        (∀ z ∈ ρ 1, ∃ b ∈ ran r, ZFSet.pair (ρ 0) b ∈ r ∧ z ∈ b) ∧
        (∀ b ∈ ran r, ZFSet.pair (ρ 0) b ∈ r → b ⊆ ρ 1)) :=
      ((Delta0Pred.ball hTrans 1
        (Delta0Pred.bex_const hTrans (ran_mem hr)
          ((Delta0Pred.pair_mem_const hTrans hNe hr 2 0).and (Delta0Pred.mem hNe 1 0)))).and
        (Delta0Pred.ball_const hTrans (ran_mem hr)
          ((Delta0Pred.pair_mem_const hTrans hNe hr 1 0).imp
            (Delta0Pred.subset hTrans hNe 0 2)))).toDefinable
    refine h2.of_iff fun ρ _ => ?_
    unfold apply
    constructor
    · rintro ⟨hfwd, hbwd⟩
      ext z
      rw [ZFSet.mem_sUnion]
      constructor
      · intro hz
        obtain ⟨b, hbr, hkb, hzb⟩ := hfwd z hz
        exact ⟨b, ZFSet.mem_sep.mpr ⟨hbr, hkb⟩, hzb⟩
      · rintro ⟨b, hb, hzb⟩
        obtain ⟨hbr, hkb⟩ := ZFSet.mem_sep.mp hb
        exact hbwd b hbr hkb hzb
    · intro heq
      refine ⟨fun z hz => ?_, fun b hbr hkb z hzb => ?_⟩
      · rw [heq, ZFSet.mem_sUnion] at hz
        obtain ⟨b, hb, hzb⟩ := hz
        obtain ⟨hbr, hkb⟩ := ZFSet.mem_sep.mp hb
        exact ⟨b, hbr, hkb, hzb⟩
      · rw [heq, ZFSet.mem_sUnion]
        exact ⟨b, ZFSet.mem_sep.mpr ⟨hbr, hkb⟩, hzb⟩
  have hQDef : Definable2 M Q :=
    DefinablePred.ex
      ((hApp.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
        (DefinablePred.ex
          ((Delta0Pred.isSucc hTrans hNe 2 0).toDefinable.and
            (hOA.reindex (fun | 0 => 1 | 1 => 0 | 2 => 3 | n => n)))))
  have hfun : ∀ k ∈ dom r, ∃! z, z ∈ M ∧ Q k z := by
    intro k hk
    have hkM := hTrans (dom_mem hr) hk
    have hyM := apply_mem hr hkM
    have hsM := TransitiveModel.insert_mem hkM hkM
    refine ⟨ordAdd (apply r k) (insert k k),
      ⟨ordAdd_mem hyM hsM, apply r k, hyM, rfl, insert k k, hsM, rfl, rfl⟩, ?_⟩
    rintro z ⟨_, y, _, rfl, s, _, rfl, rfl⟩
    rfl
  obtain ⟨B, hBM, hB⟩ := TransitiveModel.replacement_of_definable hQDef (dom_mem hr) hfun
  have heq : (ZFSet.range fun k : dom r => ordAdd (apply r k.val) (insert k.val k.val)) = B := by
    ext z
    rw [ZFSet.mem_range, hB]
    constructor
    · rintro ⟨⟨k, hk⟩, rfl⟩
      have hkM := hTrans (dom_mem hr) hk
      have hyM := apply_mem hr hkM
      have hsM := TransitiveModel.insert_mem hkM hkM
      exact ⟨ordAdd_mem hyM hsM, k, hk, apply r k, hyM, rfl, insert k k, hsM, rfl, rfl⟩
    · rintro ⟨_, k, hk, y, _, rfl, s, _, rfl, rfl⟩
      exact ⟨⟨k, hk⟩, rfl⟩
  rw [heq]
  exact TransitiveModel.sUnion_mem hBM

private theorem definable3_triStep :
    Definable3 M (fun x r z => z = triStep x r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hOA := definable3_ordAdd (M := M)
  -- `z = triStep x r` via `y = apply r k` jointly definable in `(r, k, y)`.
  have hApp3 : Definable3 M (fun r k y => y = apply r k) := by
    have h1 : DefinablePred M (fun ρ =>
        (∀ z ∈ ρ 2, ∃ p ∈ ρ 0, ∃ u ∈ p, ∃ a ∈ u, ∃ v ∈ p, ∃ b ∈ v,
          p = ZFSet.pair a b ∧ a = ρ 1 ∧ z ∈ b) ∧
        (∀ p ∈ ρ 0, ∀ u ∈ p, ∀ a ∈ u, ∀ v ∈ p, ∀ b ∈ v,
          p = ZFSet.pair a b → a = ρ 1 → b ⊆ ρ 2)) :=
      ((Delta0Pred.ball hTrans 2
        (Delta0Pred.bex hTrans 1
          (Delta0Pred.bex hTrans 0
            (Delta0Pred.bex hTrans 0
              (Delta0Pred.bex hTrans 2
                (Delta0Pred.bex hTrans 0
                  ((Delta0Pred.isPair hTrans hNe 2 0 4).and
                    ((Delta0Pred.eq hNe 2 7).and (Delta0Pred.mem hNe 5 0))))))))).and
        (Delta0Pred.ball hTrans 0
          (Delta0Pred.ball hTrans 0
            (Delta0Pred.ball hTrans 0
              (Delta0Pred.ball hTrans 2
                (Delta0Pred.ball hTrans 0
                  ((Delta0Pred.isPair hTrans hNe 2 0 4).imp
                    ((Delta0Pred.eq hNe 2 6).imp
                      (Delta0Pred.subset hTrans hNe 0 7))))))))).toDefinable
    refine h1.of_iff fun ρ _ => ?_
    unfold apply
    constructor
    · rintro ⟨hfwd, hbwd⟩
      ext z
      rw [ZFSet.mem_sUnion]
      constructor
      · intro hz
        obtain ⟨p, hpr, _, _, a, _, _, _, b, _, hpeq, rfl, hzb⟩ := hfwd z hz
        exact ⟨b, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨ρ 1, hpeq ▸ hpr⟩, hpeq ▸ hpr⟩, hzb⟩
      · rintro ⟨b, hb, hzb⟩
        obtain ⟨_, hkb⟩ := ZFSet.mem_sep.mp hb
        exact hbwd (ZFSet.pair (ρ 1) b) hkb {ρ 1} (ZFSet.mem_pair.mpr (Or.inl rfl)) (ρ 1)
          (ZFSet.mem_singleton.mpr rfl) {ρ 1, b} (ZFSet.mem_pair.mpr (Or.inr rfl)) b
          (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl rfl hzb
    · intro heq
      refine ⟨fun z hz => ?_, fun p hpr _ _ a _ _ _ b _ hpeq haeq z hzb => ?_⟩
      · rw [heq, ZFSet.mem_sUnion] at hz
        obtain ⟨b, hb, hzb⟩ := hz
        obtain ⟨_, hkb⟩ := ZFSet.mem_sep.mp hb
        exact ⟨ZFSet.pair (ρ 1) b, hkb, {ρ 1}, ZFSet.mem_pair.mpr (Or.inl rfl), ρ 1,
          ZFSet.mem_singleton.mpr rfl, {ρ 1, b}, ZFSet.mem_pair.mpr (Or.inr rfl), b,
          ZFSet.mem_pair.mpr (Or.inr rfl), rfl, rfl, hzb⟩
      · rw [heq, ZFSet.mem_sUnion]
        have hkb : ZFSet.pair (ρ 1) b ∈ ρ 0 := haeq ▸ hpeq ▸ hpr
        exact ⟨b, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨ρ 1, hkb⟩, hkb⟩, hzb⟩
  -- `∃ d ∈ M, d = dom r ∧ (∀ w ∈ z, ∃ k ∈ d, ∃ y ∈ M, y = apply r k ∧ ∃ s ∈ M, s = insert k k ∧
  --   ∃ a ∈ M, a = ordAdd y s ∧ w ∈ a) ∧ (∀ k ∈ d, ∀ y ∈ M, y = apply r k → ... → a ⊆ z)`
  have hPart1 : DefinablePred M (fun ρ =>
      ∀ w ∈ ρ 3, ∃ k ∈ ρ 0, ∃ y ∈ M, y = apply (ρ 2) k ∧
        ∃ s ∈ M, s = insert k k ∧ ∃ a ∈ M, a = ordAdd y s ∧ w ∈ a) :=
    (DefinablePred.ball hTrans 3
      (DefinablePred.bex hTrans 1
        (DefinablePred.ex
          ((hApp3.reindex (fun | 0 => 5 | 1 => 1 | 2 => 0 | n => n)).and
            (DefinablePred.ex
              ((Delta0Pred.isSucc hTrans hNe 2 0).toDefinable.and
                (DefinablePred.ex
                  ((hOA.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)).and
                    (Delta0Pred.mem hNe 4 0).toDefinable)))))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hPart2 : DefinablePred M (fun ρ =>
      ∀ k ∈ ρ 0, ∀ y ∈ M, y = apply (ρ 2) k →
        ∀ s ∈ M, s = insert k k → ∀ a ∈ M, a = ordAdd y s → a ⊆ ρ 3) :=
    (DefinablePred.ball hTrans 0
      (DefinablePred.all
        ((hApp3.reindex (fun | 0 => 4 | 1 => 1 | 2 => 0 | n => n)).imp
          (DefinablePred.all
            ((Delta0Pred.isSucc hTrans hNe 2 0).toDefinable.imp
              (DefinablePred.all
                ((hOA.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)).imp
                  (Delta0Pred.subset hTrans hNe 0 7).toDefinable))))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hFull : DefinablePred M (fun ρ =>
      ∃ d ∈ M, d = dom (ρ 1) ∧
        (∀ w ∈ ρ 2, ∃ k ∈ d, ∃ y ∈ M, y = apply (ρ 1) k ∧
          ∃ s ∈ M, s = insert k k ∧ ∃ a ∈ M, a = ordAdd y s ∧ w ∈ a) ∧
        (∀ k ∈ d, ∀ y ∈ M, y = apply (ρ 1) k →
          ∀ s ∈ M, s = insert k k → ∀ a ∈ M, a = ordAdd y s → a ⊆ ρ 2)) :=
    DefinablePred.ex
      ((Delta0Pred.isDom hTrans hNe 2 0).toDefinable.and (hPart1.and hPart2))
  refine hFull.of_iff fun ρ hρ => ?_
  unfold triStep
  constructor
  · rintro ⟨d, _, rfl, hfwd, hbwd⟩
    ext w
    rw [ZFSet.mem_sUnion]
    constructor
    · intro hw
      obtain ⟨k, hk, y, _, rfl, s, _, rfl, a, _, rfl, hwa⟩ := hfwd w hw
      exact ⟨ordAdd (apply (ρ 1) k) (insert k k), ZFSet.mem_range.mpr ⟨⟨k, hk⟩, rfl⟩, hwa⟩
    · rintro ⟨t, ht, hwt⟩
      obtain ⟨⟨k, hk⟩, rfl⟩ := ZFSet.mem_range.mp ht
      have hkM := hTrans (dom_mem (hρ 1)) hk
      have hyM := apply_mem (hρ 1) hkM
      have hsM := TransitiveModel.insert_mem hkM hkM
      exact hbwd k hk _ hyM rfl _ hsM rfl _ (ordAdd_mem hyM hsM) rfl hwt
  · intro heq
    refine ⟨dom (ρ 1), dom_mem (hρ 1), rfl, fun w hw => ?_,
      fun k hk y _ hy s _ hs a _ ha w hwa => ?_⟩
    · rw [heq, ZFSet.mem_sUnion] at hw
      obtain ⟨t, ht, hwt⟩ := hw
      obtain ⟨⟨k, hk⟩, rfl⟩ := ZFSet.mem_range.mp ht
      have hkM := hTrans (dom_mem (hρ 1)) hk
      have hyM := apply_mem (hρ 1) hkM
      have hsM := TransitiveModel.insert_mem hkM hkM
      exact ⟨k, hk, _, hyM, rfl, _, hsM, rfl, _, ordAdd_mem hyM hsM, rfl, hwt⟩
    · rw [heq, ZFSet.mem_sUnion]
      refine ⟨a, ZFSet.mem_range.mpr ⟨⟨k, hk⟩, ?_⟩, hwa⟩
      rw [ha, hy, hs]

theorem tri_mem {n : ZFSet.{u}} (hn : n ∈ M) : tri n ∈ M :=
  wfRec_mem (fun _ hx _ hr => triStep_mem hx hr) definable3_triStep hn

theorem definable2_tri : Definable2 M (fun n y => y = tri n) :=
  wfRec_definable (fun _ hx _ hr => triStep_mem hx hr) definable3_triStep

/-- Cantor pairing function `pairNat m n = tri(m + n) + m` on `ω`. -/
def pairNat (m n : ZFSet.{u}) : ZFSet.{u} :=
  ordAdd (tri (ordAdd m n)) m

theorem pairNat_zfNat (m n : ℕ) :
    pairNat (zfNat.{u} m) (zfNat.{u} n) = zfNat.{u} ((m + n) * (m + n + 1) / 2 + m) := by
  unfold pairNat
  rw [ordAdd_zfNat, tri_zfNat, ordAdd_zfNat]

theorem pairNat_mem {m n : ZFSet.{u}} (hm : m ∈ M) (hn : n ∈ M) : pairNat m n ∈ M :=
  ordAdd_mem (tri_mem (ordAdd_mem hm hn)) hm

theorem pairNat_mem_omega {m n : ZFSet.{u}} (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) :
    pairNat m n ∈ ZFSet.omega := by
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hn
  rw [pairNat_zfNat]
  exact zfNat_mem_omega _

theorem pairNat_inj {m₁ n₁ m₂ n₂ : ZFSet.{u}}
    (hm₁ : m₁ ∈ ZFSet.omega) (hn₁ : n₁ ∈ ZFSet.omega)
    (hm₂ : m₂ ∈ ZFSet.omega) (hn₂ : n₂ ∈ ZFSet.omega)
    (heq : pairNat m₁ n₁ = pairNat m₂ n₂) : m₁ = m₂ ∧ n₁ = n₂ := by
  obtain ⟨a₁, rfl⟩ := mem_omega_iff.mp hm₁
  obtain ⟨b₁, rfl⟩ := mem_omega_iff.mp hn₁
  obtain ⟨a₂, rfl⟩ := mem_omega_iff.mp hm₂
  obtain ⟨b₂, rfl⟩ := mem_omega_iff.mp hn₂
  rw [pairNat_zfNat, pairNat_zfNat] at heq
  have hnat := zfNat_injective heq
  have hsum : a₁ + b₁ = a₂ + b₂ := by
    by_contra hne
    have hlt_or : a₁ + b₁ < a₂ + b₂ ∨ a₂ + b₂ < a₁ + b₁ := by omega
    have hbound : ∀ s t, s < t → s * (s + 1) / 2 + s < t * (t + 1) / 2 := by
      intro s t hst
      have hs1 : (s + 1) * (s + 2) / 2 = s * (s + 1) / 2 + (s + 1) := by
        have : (s + 1) * (s + 2) = s * (s + 1) + 2 * (s + 1) := by
          simp only [Nat.mul_add, Nat.add_mul, Nat.one_mul, Nat.mul_one]; omega
        omega
      have hle : (s + 1) * (s + 2) ≤ t * (t + 1) :=
        Nat.mul_le_mul (by omega) (by omega)
      have hdiv : (s + 1) * (s + 2) / 2 ≤ t * (t + 1) / 2 := Nat.div_le_div_right hle
      omega
    rcases hlt_or with h | h
    · have := hbound (a₁ + b₁) (a₂ + b₂) h; omega
    · have := hbound (a₂ + b₂) (a₁ + b₁) h; omega
  have ha : a₁ = a₂ := by rw [hsum] at hnat; omega
  have hb : b₁ = b₂ := by omega
  exact ⟨congrArg zfNat ha, congrArg zfNat hb⟩

theorem definable3_pairNat : Definable3 M (fun m n z => z = pairNat m n) := by
  have hOA := definable3_ordAdd (M := M)
  have hT := definable2_tri (M := M)
  have hDef : DefinablePred M (fun ρ =>
      ∃ s ∈ M, s = ordAdd (ρ 0) (ρ 1) ∧
      ∃ t ∈ M, t = tri s ∧ ρ 2 = ordAdd t (ρ 0)) :=
    DefinablePred.ex
      ((hOA.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).and
        (DefinablePred.ex
          ((hT.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
            (hOA.reindex (fun | 0 => 0 | 1 => 2 | 2 => 4 | n => n)))))
  refine hDef.of_iff fun ρ hρ => ?_
  unfold pairNat
  constructor
  · rintro ⟨s, _, rfl, t, _, rfl, hz⟩
    exact hz
  · intro hz
    have hsM := ordAdd_mem (hρ 0) (hρ 1)
    exact ⟨_, hsM, rfl, _, tri_mem hsM, rfl, hz⟩

/-- `ω × ω` injects into `ω` inside `M`. -/
theorem hasInjectionIn_omega_prod_omega :
    HasInjectionIn M (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPN := definable3_pairNat (M := M)
  let f := ZFSet.sep (fun p => ∃ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
      p = ZFSet.pair (ZFSet.pair m n) (pairNat m n))
    (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega)
  have hfM : f ∈ M := by
    have hP : Definable1 M (fun p => ∃ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
        ∃ u ∈ M, u = ZFSet.pair m n ∧ ∃ z ∈ M, z = pairNat m n ∧ p = ZFSet.pair u z) :=
      DefinablePred.bex_const hTrans hW
        (DefinablePred.bex_const hTrans hW
          (DefinablePred.ex
            ((Delta0Pred.isPair hTrans hNe 2 1 0).toDefinable.and
              (DefinablePred.ex
                ((hPN.reindex (fun | 0 => 3 | 1 => 2 | 2 => 0 | n => n)).and
                  (Delta0Pred.isPair hTrans hNe 1 0 4).toDefinable)))))
    have hP' : Definable1 M (fun p => ∃ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
        p = ZFSet.pair (ZFSet.pair m n) (pairNat m n)) := by
      refine hP.of_iff fun ρ _ => ?_
      refine exists_congr fun m => and_congr_right fun hm =>
        exists_congr fun n => and_congr_right fun hn => ?_
      have hmM := hTrans hW hm
      have hnM := hTrans hW hn
      constructor
      · rintro ⟨u, _, rfl, z, _, rfl, hp⟩; exact hp
      · intro hp
        exact ⟨_, TransitiveModel.pair_mem hmM hnM, rfl, _, pairNat_mem hmM hnM, rfl, hp⟩
    exact TransitiveModel.sep_mem_of_definable hP'
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem hW hW) hW)
  have hmem : ∀ p, p ∈ f ↔ ∃ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
      p = ZFSet.pair (ZFSet.pair m n) (pairNat m n) := by
    intro p
    simp only [f, ZFSet.mem_sep, and_iff_right_iff_imp]
    rintro ⟨m, hm, n, hn, rfl⟩
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hm, hn⟩, pairNat_mem_omega hm hn⟩
  have hfunc : ZFSet.IsFunc (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega f := by
    refine ⟨ZFSet.sep_subset, fun x hx => ?_⟩
    obtain ⟨m, hm, n, hn, rfl⟩ := ZFSet.mem_prod.mp hx
    refine ⟨pairNat m n, (hmem _).mpr ⟨m, hm, n, hn, rfl⟩, fun y hy => ?_⟩
    obtain ⟨m', _, n', _, hpair⟩ := (hmem _).mp hy
    obtain ⟨hmn, rfl⟩ := ZFSet.pair_inj.mp hpair
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hmn
    rfl
  refine ⟨f, hfM, hfunc, fun x₁ _ x₂ _ y _ h₁ h₂ => ?_⟩
  obtain ⟨m₁, hm₁, n₁, hn₁, hp₁⟩ := (hmem _).mp h₁
  obtain ⟨m₂, hm₂, n₂, hn₂, hp₂⟩ := (hmem _).mp h₂
  obtain ⟨rfl, hy₁⟩ := ZFSet.pair_inj.mp hp₁
  obtain ⟨rfl, hy₂⟩ := ZFSet.pair_inj.mp hp₂
  obtain ⟨rfl, rfl⟩ := pairNat_inj hm₁ hn₁ hm₂ hn₂ (hy₁.symm.trans hy₂)
  rfl

/-! ### Limit + Finite Decomposition and `α × ω ↪ α` for Infinite Ordinals -/

/-- An ordinal is zero or a limit ordinal. -/
def IsZeroOrLimit (μ : ZFSet.{u}) : Prop :=
  μ = ∅ ∨ IsLimitOrdinal μ

theorem IsZeroOrLimit.isOrdinal {μ : ZFSet.{u}} (h : IsZeroOrLimit μ) : μ.IsOrdinal := by
  rcases h with rfl | h
  · exact ZFSet.isOrdinal_empty
  · exact h.1

/-- Every von Neumann ordinal `γ` can be written as `ordAdd μ n` with `μ` zero or a limit ordinal
and `n ∈ ω`. -/
theorem exists_limit_add_finite {γ : ZFSet.{u}} (hγ : ZFSet.IsOrdinal γ) :
    ∃ μ, IsZeroOrLimit μ ∧ (μ ∈ γ ∨ μ = γ) ∧ ∃ n ∈ ZFSet.omega, γ = ordAdd μ n := by
  induction γ using ZFSet.inductionOn with
  | h γ ih =>
    by_cases h0 : γ = ∅
    · subst h0
      exact ⟨∅, Or.inl rfl, Or.inr rfl, ∅, ZFSet.omega_zero,
        (ordAdd_empty ZFSet.isOrdinal_empty).symm⟩
    · by_cases hlim : ∀ δ ∈ γ, insert δ δ ∈ γ
      · exact ⟨γ, Or.inr ⟨hγ, h0, hlim⟩, Or.inr rfl, ∅, ZFSet.omega_zero, (ordAdd_empty hγ).symm⟩
      · push Not at hlim
        obtain ⟨δ, hδγ, hδsucc⟩ := hlim
        have hδOrd : δ.IsOrdinal := hγ.mem hδγ
        have hγeq : γ = insert δ δ := by
          have hsOrd := ZFSet.isOrdinal_succ hδOrd
          rcases ZFSet.IsOrdinal.mem_trichotomous hsOrd hγ with hlt | heq | hgt
          · exact (hδsucc hlt).elim
          · exact heq.symm
          · exfalso
            rcases ZFSet.mem_insert_iff.mp hgt with rfl | hγδ
            · exact ZFSet.mem_irrefl _ hδγ
            · exact ZFSet.mem_irrefl _ (hγ.isTransitive.mem_trans hγδ hδγ)
        obtain ⟨μ, hμ, hμδ, n, hn, hδeq⟩ := ih δ hδγ hδOrd
        refine ⟨μ, hμ, Or.inl ?_, insert n n, ZFSet.omega_succ hn, ?_⟩
        · rcases hμδ with h | rfl
          · exact hγ.isTransitive.mem_trans h hδγ
          · exact hδγ
        · rw [hγeq, hδeq, ordAdd_succ hμ.isOrdinal (isOrdinal_omega.mem hn)]

/-- Uniqueness of the `limit + finite` decomposition of an ordinal. -/
theorem limit_add_finite_unique {μ₁ μ₂ n₁ n₂ : ZFSet.{u}}
    (hμ₁ : IsZeroOrLimit μ₁) (hμ₂ : IsZeroOrLimit μ₂)
    (hn₁ : n₁ ∈ ZFSet.omega) (hn₂ : n₂ ∈ ZFSet.omega)
    (heq : ordAdd μ₁ n₁ = ordAdd μ₂ n₂) : μ₁ = μ₂ ∧ n₁ = n₂ := by
  have hμeq : μ₁ = μ₂ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hμ₁.isOrdinal hμ₂.isOrdinal with hlt | h | hgt
    · exfalso
      have hlim₂ : IsLimitOrdinal μ₂ := by
        rcases hμ₂ with rfl | h
        · exact (ZFSet.notMem_empty _ hlt).elim
        · exact h
      have h1 : ordAdd μ₁ n₁ ∈ μ₂ := ordAdd_mem_of_isLimitOrdinal hlim₂ hlt hn₁
      have hsub : μ₂ ⊆ ordAdd μ₂ n₂ := by
        intro z hz
        rw [ordAdd_eq_toZFSet hμ₂.isOrdinal (isOrdinal_omega.mem hn₂), Ordinal.mem_toZFSet_iff]
        rw [← hμ₂.isOrdinal.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff] at hz
        obtain ⟨c, hc, rfl⟩ := hz
        have hle : μ₂.rank ≤ μ₂.rank + n₂.rank := by
          have := (add_le_add_iff_left μ₂.rank).mpr (zero_le : (0 : Ordinal.{u}) ≤ n₂.rank)
          rwa [add_zero] at this
        exact ⟨c, lt_of_lt_of_le hc hle, rfl⟩
      exact ZFSet.mem_irrefl _ (hsub (heq ▸ h1))
    · exact h
    · exfalso
      have hlim₁ : IsLimitOrdinal μ₁ := by
        rcases hμ₁ with rfl | h
        · exact (ZFSet.notMem_empty _ hgt).elim
        · exact h
      have h2 : ordAdd μ₂ n₂ ∈ μ₁ := ordAdd_mem_of_isLimitOrdinal hlim₁ hgt hn₂
      have hsub : μ₁ ⊆ ordAdd μ₁ n₁ := by
        intro z hz
        rw [ordAdd_eq_toZFSet hμ₁.isOrdinal (isOrdinal_omega.mem hn₁), Ordinal.mem_toZFSet_iff]
        rw [← hμ₁.isOrdinal.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff] at hz
        obtain ⟨c, hc, rfl⟩ := hz
        have hle : μ₁.rank ≤ μ₁.rank + n₁.rank := by
          have := (add_le_add_iff_left μ₁.rank).mpr (zero_le : (0 : Ordinal.{u}) ≤ n₁.rank)
          rwa [add_zero] at this
        exact ⟨c, lt_of_lt_of_le hc hle, rfl⟩
      exact ZFSet.mem_irrefl _ (hsub (heq.symm ▸ h2))
  subst hμeq
  exact ⟨rfl,
    ordAdd_right_inj hμ₁.isOrdinal (isOrdinal_omega.mem hn₁) (isOrdinal_omega.mem hn₂) heq⟩

/-- For any limit ordinal `lam ∈ M`, `lam × ω` injects into `lam` inside `M`. -/
theorem hasInjectionIn_limit_prod_omega {lam : ZFSet.{u}}
    (hlamM : lam ∈ M) (hlam : IsLimitOrdinal lam) :
    HasInjectionIn M (ZFSet.prod lam ZFSet.omega) lam := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hOA := definable3_ordAdd (M := M)
  have hPN := definable3_pairNat (M := M)
  -- `IsZeroOrLimit μ` is `Δ₀`!
  have hZL : Delta0Pred M (fun ρ => IsZeroOrLimit (ρ 0)) := by
    have hLim : Delta0Pred M (fun ρ =>
        (ρ 0).IsOrdinal ∧ ρ 0 ≠ ∅ ∧ ∀ β ∈ ρ 0, ∃ s ∈ ρ 0, s = insert β β) :=
      (Delta0Pred.isOrdinal hTrans hNe 0).and
        ((Delta0Pred.isEmpty hTrans hNe 0).not.and
          (Delta0Pred.ball hTrans 0 (Delta0Pred.bex hTrans 1 (Delta0Pred.isSucc hTrans hNe 1 0))))
    refine ((Delta0Pred.isEmpty hTrans hNe 0).or hLim).of_iff fun ρ _ => ?_
    unfold IsZeroOrLimit IsLimitOrdinal
    refine or_congr_right (and_congr_right fun _ => and_congr_right fun _ => ?_)
    refine forall_congr' fun β => imp_congr_right fun _ => ?_
    exact ⟨fun ⟨s, hs, hseq⟩ => hseq ▸ hs, fun hs => ⟨insert β β, hs, rfl⟩⟩
  let f := ZFSet.sep (fun p => ∃ γ ∈ lam, ∃ n ∈ ZFSet.omega, ∃ μ ∈ lam, IsZeroOrLimit μ ∧
      ∃ m ∈ ZFSet.omega, γ = ordAdd μ m ∧
        p = ZFSet.pair (ZFSet.pair γ n) (ordAdd μ (pairNat m n)))
    (ZFSet.prod (ZFSet.prod lam ZFSet.omega) lam)
  have hfM : f ∈ M := by
    have hInner : DefinablePred M (fun ρ =>
        ρ 3 = ordAdd (ρ 1) (ρ 0) ∧
        ∃ u ∈ M, u = ZFSet.pair (ρ 3) (ρ 2) ∧
        ∃ k ∈ M, k = pairNat (ρ 0) (ρ 2) ∧
        ∃ z ∈ M, z = ordAdd (ρ 1) k ∧ ρ 4 = ZFSet.pair u z) :=
      (hOA.reindex (fun | 0 => 1 | 1 => 0 | 2 => 3 | n => n)).and
        (DefinablePred.ex
          ((Delta0Pred.isPair hTrans hNe 4 3 0).toDefinable.and
            (DefinablePred.ex
              ((hPN.reindex (fun | 0 => 2 | 1 => 4 | 2 => 0 | n => n)).and
                (DefinablePred.ex
                  ((hOA.reindex (fun | 0 => 4 | 1 => 1 | 2 => 0 | n => n)).and
                    (Delta0Pred.isPair hTrans hNe 2 0 7).toDefinable))))))
    have hP : Definable1 M (fun p => ∃ γ ∈ lam, ∃ n ∈ ZFSet.omega, ∃ μ ∈ lam, IsZeroOrLimit μ ∧
        ∃ m ∈ ZFSet.omega, γ = ordAdd μ m ∧
          ∃ u ∈ M, u = ZFSet.pair γ n ∧ ∃ k ∈ M, k = pairNat m n ∧
          ∃ z ∈ M, z = ordAdd μ k ∧ p = ZFSet.pair u z) :=
      DefinablePred.bex_const hTrans hlamM
        (DefinablePred.bex_const hTrans hW
          (DefinablePred.bex_const hTrans hlamM
            ((hZL.toDefinable).and (DefinablePred.bex_const hTrans hW hInner))))
    have hP' : Definable1 M (fun p => ∃ γ ∈ lam, ∃ n ∈ ZFSet.omega, ∃ μ ∈ lam, IsZeroOrLimit μ ∧
        ∃ m ∈ ZFSet.omega, γ = ordAdd μ m ∧
          p = ZFSet.pair (ZFSet.pair γ n) (ordAdd μ (pairNat m n))) := by
      refine hP.of_iff fun ρ _ => ?_
      refine exists_congr fun γ => and_congr_right fun hγ =>
        exists_congr fun n => and_congr_right fun hn =>
        exists_congr fun μ => and_congr_right fun hμ =>
        and_congr_right fun _ =>
        exists_congr fun m => and_congr_right fun hm =>
        and_congr_right fun _ => ?_
      have hγM := hTrans hlamM hγ
      have hnM := hTrans hW hn
      have hμM := hTrans hlamM hμ
      have hmM := hTrans hW hm
      constructor
      · rintro ⟨u, _, rfl, k, _, rfl, z, _, rfl, hp⟩; exact hp
      · intro hp
        exact ⟨_, TransitiveModel.pair_mem hγM hnM, rfl, _, pairNat_mem hmM hnM, rfl,
          _, ordAdd_mem hμM (pairNat_mem hmM hnM), rfl, hp⟩
    exact TransitiveModel.sep_mem_of_definable hP'
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem hlamM hW) hlamM)
  have hmem : ∀ p, p ∈ f ↔ ∃ γ ∈ lam, ∃ n ∈ ZFSet.omega, ∃ μ ∈ lam, IsZeroOrLimit μ ∧
      ∃ m ∈ ZFSet.omega, γ = ordAdd μ m ∧
        p = ZFSet.pair (ZFSet.pair γ n) (ordAdd μ (pairNat m n)) := by
    intro p
    simp only [f, ZFSet.mem_sep, and_iff_right_iff_imp]
    rintro ⟨γ, hγ, n, hn, μ, hμ, _, m, hm, _, rfl⟩
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hn⟩,
      ordAdd_mem_of_isLimitOrdinal hlam hμ (pairNat_mem_omega hm hn)⟩
  have hfunc : ZFSet.IsFunc (ZFSet.prod lam ZFSet.omega) lam f := by
    refine ⟨ZFSet.sep_subset, fun x hx => ?_⟩
    obtain ⟨γ, hγ, n, hn, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨μ, hμ, hμγ, m, hm, hγeq⟩ := exists_limit_add_finite (hlam.1.mem hγ)
    have hμlam : μ ∈ lam := by
      rcases hμγ with h | rfl
      · exact hlam.1.isTransitive.mem_trans h hγ
      · exact hγ
    refine ⟨ordAdd μ (pairNat m n), (hmem _).mpr ⟨γ, hγ, n, hn, μ, hμlam, hμ, m, hm, hγeq, rfl⟩,
      fun y hy => ?_⟩
    obtain ⟨γ', _, n', _, μ', _, hμ', m', hm', hγ'eq, hpair⟩ := (hmem _).mp hy
    obtain ⟨hgn, rfl⟩ := ZFSet.pair_inj.mp hpair
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hgn
    obtain ⟨rfl, rfl⟩ := limit_add_finite_unique hμ' hμ hm' hm (hγ'eq.symm.trans hγeq)
    rfl
  refine ⟨f, hfM, hfunc, fun x₁ _ x₂ _ y _ h₁ h₂ => ?_⟩
  obtain ⟨γ₁, _, n₁, hn₁, μ₁, _, hμ₁, m₁, hm₁, hγ₁, hp₁⟩ := (hmem _).mp h₁
  obtain ⟨γ₂, _, n₂, hn₂, μ₂, _, hμ₂, m₂, hm₂, hγ₂, hp₂⟩ := (hmem _).mp h₂
  obtain ⟨rfl, hy₁⟩ := ZFSet.pair_inj.mp hp₁
  obtain ⟨rfl, hy₂⟩ := ZFSet.pair_inj.mp hp₂
  obtain ⟨rfl, hpn⟩ := limit_add_finite_unique hμ₁ hμ₂
    (pairNat_mem_omega hm₁ hn₁) (pairNat_mem_omega hm₂ hn₂) (hy₁.symm.trans hy₂)
  obtain ⟨rfl, rfl⟩ := pairNat_inj hm₁ hn₁ hm₂ hn₂ hpn
  rw [hγ₁, hγ₂]

/-- If `a` injects into `b` inside `M`, then `a × c` injects into `b × c` inside `M`. -/
theorem hasInjectionIn_prod_right {a b c : ZFSet.{u}}
    (ha : a ∈ M) (hb : b ∈ M) (hc : c ∈ M) (hinj : HasInjectionIn M a b) :
    HasInjectionIn M (ZFSet.prod a c) (ZFSet.prod b c) := by
  obtain ⟨g, hgM, hgj⟩ := hinj
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let h := ZFSet.sep (fun p => ∃ x ∈ a, ∃ n ∈ c, ∃ y ∈ b,
      ZFSet.pair x y ∈ g ∧ p = ZFSet.pair (ZFSet.pair x n) (ZFSet.pair y n))
    (ZFSet.prod (ZFSet.prod a c) (ZFSet.prod b c))
  have hhM : h ∈ M := by
    have hP : Definable1 M (fun p => ∃ x ∈ a, ∃ n ∈ c, ∃ y ∈ b,
        ZFSet.pair x y ∈ g ∧ ∃ u ∈ M, u = ZFSet.pair x n ∧
        ∃ v ∈ M, v = ZFSet.pair y n ∧ p = ZFSet.pair u v) :=
      DefinablePred.bex_const hTrans ha
        (DefinablePred.bex_const hTrans hc
          (DefinablePred.bex_const hTrans hb
            ((Delta0Pred.pair_mem_const hTrans hNe hgM 2 0).toDefinable.and
              (DefinablePred.ex
                ((Delta0Pred.isPair hTrans hNe 3 2 0).toDefinable.and
                  (DefinablePred.ex
                    ((Delta0Pred.isPair hTrans hNe 2 3 0).toDefinable.and
                      (Delta0Pred.isPair hTrans hNe 1 0 5).toDefinable)))))))
    have hP' : Definable1 M (fun p => ∃ x ∈ a, ∃ n ∈ c, ∃ y ∈ b,
        ZFSet.pair x y ∈ g ∧ p = ZFSet.pair (ZFSet.pair x n) (ZFSet.pair y n)) := by
      refine hP.of_iff fun ρ _ => ?_
      refine exists_congr fun x => and_congr_right fun hx =>
        exists_congr fun n => and_congr_right fun hn =>
        exists_congr fun y => and_congr_right fun hy =>
        and_congr_right fun _ => ?_
      constructor
      · rintro ⟨u, _, rfl, v, _, rfl, hp⟩; exact hp
      · intro hp
        exact ⟨_, TransitiveModel.pair_mem (hTrans ha hx) (hTrans hc hn), rfl,
          _, TransitiveModel.pair_mem (hTrans hb hy) (hTrans hc hn), rfl, hp⟩
    exact TransitiveModel.sep_mem_of_definable hP'
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem ha hc) (TransitiveModel.prod_mem hb hc))
  have hhmem : ∀ p, p ∈ h ↔ ∃ x ∈ a, ∃ n ∈ c, ∃ y ∈ b,
      ZFSet.pair x y ∈ g ∧ p = ZFSet.pair (ZFSet.pair x n) (ZFSet.pair y n) := by
    intro p
    simp only [h, ZFSet.mem_sep, and_iff_right_iff_imp]
    rintro ⟨x, hx, n, hn, y, hy, _, rfl⟩
    exact ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hn⟩, ZFSet.pair_mem_prod.mpr ⟨hy, hn⟩⟩
  refine ⟨h, hhM, ⟨ZFSet.sep_subset, fun z hz => ?_⟩, fun z₁ _ z₂ _ w _ h₁ h₂ => ?_⟩
  · obtain ⟨x, hx, n, hn, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨y, hxy, hyuniq⟩ := hgj.1.2 x hx
    have hyb : y ∈ b := (ZFSet.pair_mem_prod.mp (hgj.1.1 hxy)).2
    refine ⟨ZFSet.pair y n, (hhmem _).mpr ⟨x, hx, n, hn, y, hyb, hxy, rfl⟩, fun w hw => ?_⟩
    obtain ⟨x', _, n', _, y', _, hx'y', hp⟩ := (hhmem _).mp hw
    obtain ⟨hxn, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hxn
    rw [hyuniq y' hx'y']
  · obtain ⟨x₁, hx₁, n₁, _, y₁, hy₁, hg₁, hp₁⟩ := (hhmem _).mp h₁
    obtain ⟨x₂, hx₂, n₂, _, y₂, _, hg₂, hp₂⟩ := (hhmem _).mp h₂
    obtain ⟨rfl, hw₁⟩ := ZFSet.pair_inj.mp hp₁
    obtain ⟨rfl, hw₂⟩ := ZFSet.pair_inj.mp hp₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hw₁.symm.trans hw₂)
    rw [hgj.2 x₁ hx₁ x₂ hx₂ y₁ hy₁ hg₁ hg₂]

/-- Every infinite ordinal `α ∈ M` (`ω ⊆ α`) has a bijection with a limit ordinal `lam ∈ M`
(obtained by absorbing its finite tail into `ω`), hence satisfies `HasInjectionIn M (α × ω) α`. -/
theorem hasInjectionIn_infinite_ord_prod_omega {α : ZFSet.{u}}
    (hαM : α ∈ M) (hαOrd : ZFSet.IsOrdinal α) (hinf : ZFSet.omega ⊆ α) :
    HasInjectionIn M (ZFSet.prod α ZFSet.omega) α := by
  obtain ⟨lam, hlamZL, hlamα, k, hk, hαeq⟩ := exists_limit_add_finite hαOrd
  have hlamLim : IsLimitOrdinal lam := by
    rcases hlamZL with rfl | h
    · exfalso
      have hkeq : ordAdd ∅ k = k := by
        rw [ordAdd_eq_toZFSet ZFSet.isOrdinal_empty (isOrdinal_omega.mem hk),
          ZFSet.rank_empty, zero_add, (isOrdinal_omega.mem hk).toZFSet_rank_eq]
      have hka : k ∈ α := hinf hk
      rw [hkeq] at hαeq
      exact ZFSet.mem_irrefl k (hαeq ▸ hka)
    · exact h
  have hlamM : lam ∈ M := by
    rcases hlamα with h | rfl
    · exact TransitiveModel.trans hαM h
    · exact hαM
  have hlamSub : lam ⊆ α := by
    rcases hlamα with h | rfl
    · exact hαOrd.isTransitive _ h
    · exact fun _ hx => hx
  -- If `k = ∅`, then `α = lam` and we are done immediately!
  rcases eq_or_ne k ∅ with rfl | hk0
  · rw [ordAdd_empty hlamLim.1] at hαeq
    rw [hαeq]
    exact hasInjectionIn_limit_prod_omega hlamM hlamLim
  · -- Otherwise build a bijection `α ↔ lam` (or just an injection `α ↪ lam` and `lam ⊆ α`)!
    -- Wait: we only need an injection `α ↪ lam`! Then `α × ω ↪ lam × ω ↪ lam ⊆ α`!
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    have hOA := definable3_ordAdd (M := M)
    have hkM : k ∈ M := hTrans hW hk
    have hWSub : ZFSet.omega ⊆ lam := by
      -- Since `lam` is a limit ordinal, `ω ⊆ lam`!
      intro x hx
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
      clear hx
      induction n with
      | zero =>
        rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hlamLim.1 with h | h | h
        · exact h
        · exact (hlamLim.2.1 h.symm).elim
        · exact (ZFSet.notMem_empty _ h).elim
      | succ n ih => exact hlamLim.2.2 _ ih
    -- Map `x ∈ α` into `lam`:
    --   if `x ∈ ω`, send `x ↦ ordAdd k x ∈ ω ⊆ lam`
    --   if `x ∈ lam \ ω`, send `x ↦ x ∈ lam`
    --   if `x = ordAdd lam j` for `j ∈ k`, send `x ↦ j ∈ ω ⊆ lam`!
    let g := ZFSet.sep (fun p => ∃ x ∈ α, ∃ y ∈ lam, p = ZFSet.pair x y ∧
        ((x ∈ ZFSet.omega ∧ y = ordAdd k x) ∨
         (x ∈ lam ∧ x ∉ ZFSet.omega ∧ y = x) ∨
         (x ∉ lam ∧ y ∈ k ∧ x = ordAdd lam y))) (ZFSet.prod α lam)
    have hgM : g ∈ M := by
      have hP : Definable1 M (fun p => ∃ x ∈ α, ∃ y ∈ lam, p = ZFSet.pair x y ∧
          ((x ∈ ZFSet.omega ∧ y = ordAdd k x) ∨
           (x ∈ lam ∧ x ∉ ZFSet.omega ∧ y = x) ∨
           (x ∉ lam ∧ y ∈ k ∧ x = ordAdd lam y))) :=
        (DefinablePred.bex_const hTrans hαM
          (DefinablePred.bex_const hTrans hlamM
            ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
              (((Delta0Pred.mem_const hW 1).toDefinable.and
                ((hOA.spec hkM).reindex (fun | 0 => 1 | 1 => 0 | n => n))).or
                ((((Delta0Pred.mem_const hlamM 1).and
                    (Delta0Pred.mem_const hW 1).not).and
                    (Delta0Pred.eq hNe 0 1)).toDefinable.or
                  (((Delta0Pred.mem_const hlamM 1).not.and
                    (Delta0Pred.mem_const hkM 0)).toDefinable.and
                    ((hOA.spec hlamM).reindex (fun | 0 => 0 | 1 => 1 | n => n)))))))).of_iff
          fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ, and_assoc]
      exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hαM hlamM)
    have hmem : ∀ x y, ZFSet.pair x y ∈ g ↔ x ∈ α ∧ y ∈ lam ∧
        ((x ∈ ZFSet.omega ∧ y = ordAdd k x) ∨
         (x ∈ lam ∧ x ∉ ZFSet.omega ∧ y = x) ∨
         (x ∉ lam ∧ y ∈ k ∧ x = ordAdd lam y)) := by
      intro x y
      simp only [g, ZFSet.mem_sep, ZFSet.pair_mem_prod]
      constructor
      · rintro ⟨⟨hx, hy⟩, x', _, y', _, hpair, h⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
        exact ⟨hx, hy, h⟩
      · rintro ⟨hx, hy, h⟩
        exact ⟨⟨hx, hy⟩, x, hx, y, hy, rfl, h⟩
    have hgj : IsInjection α lam g := by
      have hfunc : ZFSet.IsFunc α lam g := by
        refine ⟨ZFSet.sep_subset, fun x hx => ?_⟩
        by_cases hxw : x ∈ ZFSet.omega
        · have hyw : ordAdd k x ∈ ZFSet.omega := by
            obtain ⟨a, rfl⟩ := mem_omega_iff.mp hk
            obtain ⟨b, rfl⟩ := mem_omega_iff.mp hxw
            rw [ordAdd_zfNat]; exact zfNat_mem_omega _
          refine ⟨ordAdd k x, (hmem _ _).mpr ⟨hx, hWSub hyw, Or.inl ⟨hxw, rfl⟩⟩, fun y hy => ?_⟩
          obtain ⟨_, _, ⟨_, rfl⟩ | ⟨_, hnw, _⟩ | ⟨hnl, _, _⟩⟩ := (hmem _ _).mp hy
          · rfl
          · exact (hnw hxw).elim
          · exact (hnl (hWSub hxw)).elim
        · by_cases hxl : x ∈ lam
          · refine ⟨x, (hmem _ _).mpr ⟨hx, hxl, Or.inr (Or.inl ⟨hxl, hxw, rfl⟩)⟩, fun y hy => ?_⟩
            obtain ⟨_, _, ⟨hw, _⟩ | ⟨_, _, rfl⟩ | ⟨hnl, _, _⟩⟩ := (hmem _ _).mp hy
            · exact (hxw hw).elim
            · rfl
            · exact (hnl hxl).elim
          · -- `x ∈ α = ordAdd lam k` and `x ∉ lam`, so `x = ordAdd lam j` for a unique `j ∈ k`!
            have hxOrd := hαOrd.mem hx
            have hle : lam.rank ≤ x.rank := by
              rcases ZFSet.IsOrdinal.mem_trichotomous hxOrd hlamLim.1 with h | rfl | h
              · exact (hxl h).elim
              · exact le_rfl
              · exact le_of_lt (ZFSet.rank_lt_of_mem h)
            let d := x.rank - lam.rank
            have hxd : lam.rank + d = x.rank := Ordinal.add_sub_cancel_of_le hle
            have hdk : d < k.rank := by
              have hxlt : x.rank < lam.rank + k.rank := by
                have := ZFSet.rank_lt_of_mem (hαeq ▸ hx)
                rwa [ordAdd_eq_toZFSet hlamLim.1 (isOrdinal_omega.mem hk),
                  Ordinal.rank_toZFSet] at this
              by_contra h
              exact not_lt_of_ge (hxd ▸ (add_le_add_iff_left lam.rank).mpr (le_of_not_gt h)) hxlt
            have hjk : d.toZFSet ∈ k := by
              rw [← (isOrdinal_omega.mem hk).toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]
              exact ⟨d, hdk, rfl⟩
            have hjw : d.toZFSet ∈ ZFSet.omega := isOrdinal_omega.isTransitive.mem_trans hjk hk
            have hxeq : x = ordAdd lam d.toZFSet := by
              rw [ordAdd_eq_toZFSet hlamLim.1 (isOrdinal_omega.mem hjw),
                Ordinal.rank_toZFSet, hxd, hxOrd.toZFSet_rank_eq]
            refine ⟨d.toZFSet, (hmem _ _).mpr ⟨hx, hWSub hjw, Or.inr (Or.inr ⟨hxl, hjk, hxeq⟩)⟩,
              fun y hy => ?_⟩
            obtain ⟨_, _, ⟨hw, _⟩ | ⟨hl, _, _⟩ | ⟨_, hyk, hyeq⟩⟩ := (hmem _ _).mp hy
            · exact (hxw hw).elim
            · exact (hxl hl).elim
            · exact ordAdd_right_inj hlamLim.1
                (isOrdinal_omega.mem (isOrdinal_omega.isTransitive.mem_trans hyk hk))
                (isOrdinal_omega.mem hjw) (hyeq.symm.trans hxeq)
      refine ⟨hfunc, fun x₁ _ x₂ _ y _ h₁ h₂ => ?_⟩
      obtain ⟨_, _, ⟨hw₁, rfl⟩ | ⟨hl₁, hnw₁, rfl⟩ | ⟨hnl₁, hyk₁, hx₁⟩⟩ := (hmem _ _).mp h₁ <;>
        obtain ⟨_, _, ⟨hw₂, hy₂⟩ | ⟨hl₂, hnw₂, hy₂⟩ | ⟨hnl₂, hyk₂, hx₂⟩⟩ := (hmem _ _).mp h₂
      · exact ordAdd_right_inj (isOrdinal_omega.mem hk)
          (isOrdinal_omega.mem hw₁) (isOrdinal_omega.mem hw₂) hy₂
      · exfalso
        obtain ⟨a, rfl⟩ := mem_omega_iff.mp hk
        obtain ⟨b, rfl⟩ := mem_omega_iff.mp hw₁
        rw [ordAdd_zfNat] at hy₂
        exact hnw₂ (hy₂ ▸ zfNat_mem_omega _)
      · exfalso
        obtain ⟨a, rfl⟩ := mem_omega_iff.mp hk
        obtain ⟨b, rfl⟩ := mem_omega_iff.mp hw₁
        rw [ordAdd_zfNat] at hyk₂
        have := zfNat_mem_iff.mp hyk₂; omega
      · exfalso
        obtain ⟨a, rfl⟩ := mem_omega_iff.mp hk
        obtain ⟨b, rfl⟩ := mem_omega_iff.mp hw₂
        rw [ordAdd_zfNat] at hy₂
        exact hnw₁ (hy₂.symm ▸ zfNat_mem_omega _)
      · exact hy₂
      · exact (hnw₁ (isOrdinal_omega.isTransitive.mem_trans hyk₂ hk)).elim
      · exfalso
        obtain ⟨a, rfl⟩ := mem_omega_iff.mp hk
        obtain ⟨b, rfl⟩ := mem_omega_iff.mp hw₂
        rw [ordAdd_zfNat] at hy₂
        have := zfNat_mem_iff.mp (hy₂ ▸ hyk₁); omega
      · exact (hnw₂ (hy₂.symm ▸ isOrdinal_omega.isTransitive.mem_trans hyk₁ hk)).elim
      · rw [hx₁, hx₂]
    -- Now compose `α × ω ↪ lam × ω ↪ lam ↪ α`!
    exact hasInjectionIn_trans (TransitiveModel.prod_mem hαM hW)
      (TransitiveModel.prod_mem hlamM hW) hαM
      (hasInjectionIn_prod_right hαM hlamM hW ⟨g, hgM, hgj⟩)
      (hasInjectionIn_trans (TransitiveModel.prod_mem hlamM hW) hlamM hαM
        (hasInjectionIn_limit_prod_omega hlamM hlamLim)
        (hasInjectionIn_of_subset hlamM hlamSub))

end OrdAddDefinable

/-! ### Cardinals, Countability, `ω₁^M`, `ω₂^M`, and `CHIn M` -/

section Cardinals

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A set `a` is countable inside `M` if there is an injection `a ↪ ω` in `M`. -/
def IsCountableIn (M : Set ZFSet.{u}) (a : ZFSet.{u}) : Prop :=
  HasInjectionIn M a ZFSet.omega

/-- A set `a` is finite inside `M` if there is a bijection `n ↔ a` in `M` for some `n ∈ ω`. -/
def IsFiniteIn (M : Set ZFSet.{u}) (a : ZFSet.{u}) : Prop :=
  ∃ n : ℕ, HasBijectionIn M (zfNat.{u} n) a

/-- An ordinal `κ` is a cardinal inside `M` if `κ` does not inject into any smaller ordinal `α ∈ κ`
inside `M`. -/
def IsCardinalIn (M : Set ZFSet.{u}) (κ : ZFSet.{u}) : Prop :=
  ZFSet.IsOrdinal κ ∧ ∀ α ∈ κ, ¬ HasInjectionIn M κ α

theorem isCountableIn_empty : IsCountableIn M ∅ :=
  hasInjectionIn_of_subset (TransitiveModel.empty_mem M) (ZFSet.empty_subset _)

theorem isCountableIn_omega : IsCountableIn M ZFSet.omega :=
  hasInjectionIn_refl TransitiveModel.omega_mem

theorem isCountableIn_of_subset {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hsub : a ⊆ b) (hcb : IsCountableIn M b) : IsCountableIn M a :=
  hasInjectionIn_trans ha hb TransitiveModel.omega_mem (hasInjectionIn_of_subset ha hsub) hcb

theorem isCountableIn_of_hasInjectionIn {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hinj : HasInjectionIn M a b) (hcb : IsCountableIn M b) : IsCountableIn M a :=
  hasInjectionIn_trans ha hb TransitiveModel.omega_mem hinj hcb

theorem isCountableIn_of_hasSurjectionIn {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hsurj : HasSurjectionIn M b a) (hcb : IsCountableIn M b) : IsCountableIn M a :=
  isCountableIn_of_hasInjectionIn ha hb (hasInjectionIn_of_hasSurjectionIn ha hb hsurj) hcb

theorem isCountableIn_of_isFiniteIn {a : ZFSet.{u}} (ha : a ∈ M) (hfin : IsFiniteIn M a) :
    IsCountableIn M a := by
  obtain ⟨n, hbij⟩ := hfin
  have hnM : zfNat.{u} n ∈ M := TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega n)
  have hba := hasBijectionIn_symm hnM ha hbij
  exact hasInjectionIn_trans ha hnM TransitiveModel.omega_mem ⟨hba.choose, hba.choose_spec.1,
    hba.choose_spec.2.1⟩ (hasInjectionIn_of_subset hnM
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n)))

theorem isCountableIn_iff_empty_or_surj {a : ZFSet.{u}} (ha : a ∈ M) :
    IsCountableIn M a ↔ a = ∅ ∨ HasSurjectionIn M ZFSet.omega a := by
  constructor
  · intro hc
    rcases ZFSet.eq_empty_or_nonempty a with rfl | ⟨x, hx⟩
    · exact Or.inl rfl
    · exact Or.inr (hasSurjectionIn_of_hasInjectionIn ha TransitiveModel.omega_mem hx hc)
  · rintro (rfl | hsurj)
    · exact isCountableIn_empty
    · exact hasInjectionIn_of_hasSurjectionIn ha TransitiveModel.omega_mem hsurj

theorem not_isCountableIn_powersetIn_omega :
    ¬ IsCountableIn M (TransitiveModel.powersetIn M ZFSet.omega) := by
  intro hc
  have hPM := TransitiveModel.powersetIn_mem (M := M) TransitiveModel.omega_mem
  have hne : (∅ : ZFSet.{u}) ∈ TransitiveModel.powersetIn M ZFSet.omega :=
    (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mpr
      ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _⟩
  exact not_hasSurjectionIn_powersetIn TransitiveModel.omega_mem
    (hasSurjectionIn_of_hasInjectionIn hPM TransitiveModel.omega_mem hne hc)

/-- Existence of an ordinal `γ ∈ M` that does not inject into `a ∈ M` inside `M`. -/
theorem exists_ordinal_not_hasInjectionIn {a : ZFSet.{u}} (ha : a ∈ M) :
    ∃ γ ∈ M, ZFSet.IsOrdinal γ ∧ ¬ HasInjectionIn M γ a := by
  have hPM := TransitiveModel.powersetIn_mem (M := M) ha
  obtain ⟨γ, hγM, hγOrd, g, hgM, hgFunc, hgSurj⟩ := TransitiveModel.choice hPM
  rcases ZFSet.eq_empty_or_nonempty γ with h0 | ⟨ξ₀, hξ₀⟩
  · exfalso
    have hEmptyP : (∅ : ZFSet.{u}) ∈ TransitiveModel.powersetIn M a :=
      (TransitiveModel.mem_powersetIn ha).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _⟩
    obtain ⟨ξ, hξ, _⟩ := hgSurj ∅ hEmptyP
    exact ZFSet.notMem_empty _ (h0 ▸ hξ)
  · refine ⟨γ, hγM, hγOrd, fun hinj => ?_⟩
    exact not_hasSurjectionIn_powersetIn ha
      (hasSurjectionIn_trans ha hγM hPM
        (hasSurjectionIn_of_hasInjectionIn hγM ha hξ₀ hinj) ⟨g, hgM, hgFunc, hgSurj⟩)

/-- Auxiliary set of ordinals in `M` that do not inject into `a` inside `M`. -/
def cardSuccSet (M : Set ZFSet.{u}) (a : ZFSet.{u}) : Set Ordinal.{u} :=
  { α | α.toZFSet ∈ M ∧ ¬ HasInjectionIn M α.toZFSet a }

theorem cardSuccSet_nonempty {a : ZFSet.{u}} (ha : a ∈ M) :
    (cardSuccSet M a).Nonempty := by
  obtain ⟨γ, hγM, hγOrd, hno⟩ := exists_ordinal_not_hasInjectionIn (M := M) ha
  exact ⟨γ.rank, hγOrd.toZFSet_rank_eq.symm ▸ hγM, hγOrd.toZFSet_rank_eq.symm ▸ hno⟩

open scoped Classical in
/-- The cardinal successor `a⁺` inside `M`: the least ordinal `κ ∈ M` such that there is no
injection in `M` from `κ` into `a`. -/
def cardSuccIn (M : Set ZFSet.{u}) [TransitiveModel M] (a : ZFSet.{u}) : ZFSet.{u} :=
  if ha : a ∈ M then
    (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) (cardSuccSet M a)
      (cardSuccSet_nonempty ha)).toZFSet
  else ∅

theorem cardSuccIn_mem {a : ZFSet.{u}} (ha : a ∈ M) : cardSuccIn M a ∈ M := by
  simp only [cardSuccIn, ha, ↓reduceDIte]
  exact (WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) (cardSuccSet M a)
    (cardSuccSet_nonempty ha)).1

theorem isOrdinal_cardSuccIn {a : ZFSet.{u}} (ha : a ∈ M) :
    ZFSet.IsOrdinal (cardSuccIn M a) := by
  simp only [cardSuccIn, ha, ↓reduceDIte]
  exact ZFSet.isOrdinal_toZFSet _

theorem not_hasInjectionIn_cardSuccIn {a : ZFSet.{u}} (ha : a ∈ M) :
    ¬ HasInjectionIn M (cardSuccIn M a) a := by
  simp only [cardSuccIn, ha, ↓reduceDIte]
  exact (WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) (cardSuccSet M a)
    (cardSuccSet_nonempty ha)).2

theorem hasInjectionIn_of_mem_cardSuccIn {a α : ZFSet.{u}} (ha : a ∈ M)
    (hα : α ∈ cardSuccIn M a) : HasInjectionIn M α a := by
  by_contra hno
  have hκM := cardSuccIn_mem (M := M) ha
  have hκOrd := isOrdinal_cardSuccIn (M := M) ha
  have hαM : α ∈ M := TransitiveModel.trans hκM hα
  have hαOrd : α.IsOrdinal := hκOrd.mem hα
  simp only [cardSuccIn, ha, ↓reduceDIte] at hα
  have hlt : α.rank < WellFounded.min (wellFounded_lt (α := Ordinal.{u}))
      (cardSuccSet M a) (cardSuccSet_nonempty ha) := by
    have := ZFSet.rank_lt_of_mem hα
    rwa [Ordinal.rank_toZFSet] at this
  exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) (cardSuccSet M a)
    (show α.rank ∈ cardSuccSet M a from
      ⟨hαOrd.toZFSet_rank_eq.symm ▸ hαM, hαOrd.toZFSet_rank_eq.symm ▸ hno⟩) hlt

theorem isCardinalIn_cardSuccIn {a : ZFSet.{u}} (ha : a ∈ M) :
    IsCardinalIn M (cardSuccIn M a) := by
  refine ⟨isOrdinal_cardSuccIn ha, fun α hα hinj => ?_⟩
  have hκM := cardSuccIn_mem (M := M) ha
  have hαM := TransitiveModel.trans hκM hα
  exact not_hasInjectionIn_cardSuccIn ha
    (hasInjectionIn_trans hκM hαM ha hinj (hasInjectionIn_of_mem_cardSuccIn ha hα))

theorem mem_cardSuccIn_of_isOrdinal {α : ZFSet.{u}} (hαM : α ∈ M) (hαOrd : ZFSet.IsOrdinal α) :
    α ∈ cardSuccIn M α := by
  have hκOrd := isOrdinal_cardSuccIn (M := M) hαM
  rcases ZFSet.IsOrdinal.mem_trichotomous hαOrd hκOrd with h | heq | hgt
  · exact h
  · exact (not_hasInjectionIn_cardSuccIn hαM (heq ▸ hasInjectionIn_refl hαM)).elim
  · exact (not_hasInjectionIn_cardSuccIn hαM
      (hasInjectionIn_of_subset (cardSuccIn_mem hαM) (hαOrd.isTransitive _ hgt))).elim

/-- Every infinite cardinal `κ ∈ M` (`ω ⊆ κ`) is a limit ordinal. -/
theorem isLimitOrdinal_of_isCardinalIn {κ : ZFSet.{u}} (hκM : κ ∈ M)
    (hκ : IsCardinalIn M κ) (hinf : ZFSet.omega ⊆ κ) : IsLimitOrdinal κ := by
  refine ⟨hκ.1, fun h0 => ZFSet.notMem_empty _ (h0 ▸ hinf ZFSet.omega_zero), fun β hβ => ?_⟩
  have hβOrd := hκ.1.mem hβ
  have hsOrd := ZFSet.isOrdinal_succ hβOrd
  rcases ZFSet.IsOrdinal.mem_trichotomous hsOrd hκ.1 with hlt | heq | hgt
  · exact hlt
  · exfalso
    -- `κ = insert β β`, so `β` is an infinite ordinal and `κ` injects into `β` by shifting `ω`!
    have hβM : β ∈ M := TransitiveModel.trans hκM hβ
    have hWsub : ZFSet.omega ⊆ β := by
      intro x hx
      have hxs : insert x x ∈ ZFSet.omega := ZFSet.omega_succ hx
      have hxsk : insert x x ∈ insert β β := heq ▸ hinf hxs
      rcases ZFSet.mem_insert_iff.mp hxsk with hEq | hlt'
      · exact hEq ▸ ZFSet.mem_insert x x
      · exact hβOrd.isTransitive.mem_trans (ZFSet.mem_insert x x) hlt'
    -- Injection `insert β β ↪ β`: `β ↦ ∅`, `n ∈ ω ↦ insert n n`, `x ∈ β \ ω ↦ x`!
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    let f := ZFSet.sep (fun p => ∃ x ∈ insert β β, ∃ y ∈ β, p = ZFSet.pair x y ∧
        ((x = β ∧ y = ∅) ∨
         (x ∈ ZFSet.omega ∧ y = insert x x) ∨
         (x ∈ β ∧ x ∉ ZFSet.omega ∧ y = x))) (ZFSet.prod (insert β β) β)
    have hfM : f ∈ M := by
      have hP : Definable1 M (fun p => ∃ x ∈ insert β β, ∃ y ∈ β, p = ZFSet.pair x y ∧
          ((x = β ∧ y = ∅) ∨
           (x ∈ ZFSet.omega ∧ y = insert x x) ∨
           (x ∈ β ∧ x ∉ ZFSet.omega ∧ y = x))) :=
        ((Delta0Pred.bex_const hTrans (TransitiveModel.insert_mem hβM hβM)
          (Delta0Pred.bex_const hTrans hβM
            ((Delta0Pred.isPair hTrans hNe 1 0 2).and
              ((((Delta0Pred.eq hNe 2 0).spec hβM).and (Delta0Pred.isEmpty hTrans hNe 0)).or
                (((Delta0Pred.mem_const hW 1).and (Delta0Pred.isSucc hTrans hNe 1 0)).or
                  (((Delta0Pred.mem_const hβM 1).and (Delta0Pred.mem_const hW 1).not).and
                    (Delta0Pred.eq hNe 0 1))))))).toDefinable).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, and_assoc]
      exact TransitiveModel.sep_mem_of_definable hP
        (TransitiveModel.prod_mem (TransitiveModel.insert_mem hβM hβM) hβM)
    have hmem : ∀ x y, ZFSet.pair x y ∈ f ↔ x ∈ insert β β ∧ y ∈ β ∧
        ((x = β ∧ y = ∅) ∨
         (x ∈ ZFSet.omega ∧ y = insert x x) ∨
         (x ∈ β ∧ x ∉ ZFSet.omega ∧ y = x)) := by
      intro x y
      simp only [f, ZFSet.mem_sep, ZFSet.pair_mem_prod]
      constructor
      · rintro ⟨⟨hx, hy⟩, x', _, y', _, hp, h⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨hx, hy, h⟩
      · rintro ⟨hx, hy, h⟩; exact ⟨⟨hx, hy⟩, x, hx, y, hy, rfl, h⟩
    have hβnw : β ∉ ZFSet.omega := fun h => ZFSet.mem_irrefl β (hWsub h)
    have h0β : (∅ : ZFSet.{u}) ∈ β := hWsub ZFSet.omega_zero
    have hinj : IsInjection (insert β β) β f := by
      refine ⟨⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun x₁ _ x₂ _ y _ h₁ h₂ => ?_⟩
      · rcases ZFSet.mem_insert_iff.mp hx with rfl | hxβ
        · refine ⟨∅, (hmem _ _).mpr ⟨hx, h0β, Or.inl ⟨rfl, rfl⟩⟩, fun y hy => ?_⟩
          obtain ⟨_, _, ⟨_, rfl⟩ | ⟨hw, _⟩ | ⟨hself, _, _⟩⟩ := (hmem _ _).mp hy
          · rfl
          · exact (hβnw hw).elim
          · exact (ZFSet.mem_irrefl _ hself).elim
        · by_cases hxw : x ∈ ZFSet.omega
          · refine ⟨insert x x, (hmem _ _).mpr ⟨hx, hWsub (ZFSet.omega_succ hxw),
              Or.inr (Or.inl ⟨hxw, rfl⟩)⟩, fun y hy => ?_⟩
            obtain ⟨_, _, ⟨rfl, _⟩ | ⟨_, rfl⟩ | ⟨_, hnw, _⟩⟩ := (hmem _ _).mp hy
            · exact (ZFSet.mem_irrefl _ hxβ).elim
            · rfl
            · exact (hnw hxw).elim
          · refine ⟨x, (hmem _ _).mpr ⟨hx, hxβ, Or.inr (Or.inr ⟨hxβ, hxw, rfl⟩)⟩, fun y hy => ?_⟩
            obtain ⟨_, _, ⟨rfl, _⟩ | ⟨hw, _⟩ | ⟨_, _, rfl⟩⟩ := (hmem _ _).mp hy
            · exact (ZFSet.mem_irrefl _ hxβ).elim
            · exact (hxw hw).elim
            · rfl
      · obtain ⟨_, _, ⟨rfl, rfl⟩ | ⟨hw₁, rfl⟩ | ⟨hβ₁, hnw₁, rfl⟩⟩ := (hmem _ _).mp h₁ <;>
          obtain ⟨_, _, ⟨rfl, hy₂⟩ | ⟨hw₂, hy₂⟩ | ⟨hβ₂, hnw₂, hy₂⟩⟩ := (hmem _ _).mp h₂
        · rfl
        · exact (ZFSet.notMem_empty _ (hy₂ ▸ ZFSet.mem_insert x₂ x₂)).elim
        · exact (hnw₂ (hy₂ ▸ ZFSet.omega_zero)).elim
        · exact (ZFSet.notMem_empty _ (hy₂.symm ▸ ZFSet.mem_insert x₁ x₁)).elim
        · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hw₁
          obtain ⟨n, rfl⟩ := mem_omega_iff.mp hw₂
          have := zfNat_injective (show zfNat (m + 1) = zfNat (n + 1) from hy₂)
          exact congrArg zfNat (Nat.succ.inj this)
        · exact (hnw₂ (hy₂ ▸ ZFSet.omega_succ hw₁)).elim
        · exact (hnw₁ (hy₂.symm ▸ ZFSet.omega_zero)).elim
        · exact (hnw₁ (hy₂.symm ▸ ZFSet.omega_succ hw₂)).elim
        · exact hy₂
    exact hκ.2 β hβ (heq ▸ ⟨f, hfM, hinj⟩)
  · exfalso
    rcases ZFSet.mem_insert_iff.mp hgt with rfl | hκβ
    · exact ZFSet.mem_irrefl _ hβ
    · exact ZFSet.mem_irrefl _ (hκ.1.isTransitive.mem_trans hκβ hβ)

/-- `ω₁^M`: the first uncountable cardinal inside `M`. -/
def aleph1In (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  cardSuccIn M ZFSet.omega

/-- `ω₂^M`: the cardinal successor of `ω₁^M` inside `M`. -/
def aleph2In (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  cardSuccIn M (aleph1In M)

theorem aleph1In_mem : aleph1In M ∈ M := cardSuccIn_mem TransitiveModel.omega_mem

theorem isOrdinal_aleph1In : ZFSet.IsOrdinal (aleph1In M) :=
  isOrdinal_cardSuccIn TransitiveModel.omega_mem

theorem isCardinalIn_aleph1In : IsCardinalIn M (aleph1In M) :=
  isCardinalIn_cardSuccIn TransitiveModel.omega_mem

theorem not_isCountableIn_aleph1In : ¬ IsCountableIn M (aleph1In M) :=
  not_hasInjectionIn_cardSuccIn TransitiveModel.omega_mem

theorem isCountableIn_of_mem_aleph1In {α : ZFSet.{u}} (hα : α ∈ aleph1In M) :
    IsCountableIn M α :=
  hasInjectionIn_of_mem_cardSuccIn TransitiveModel.omega_mem hα

theorem omega_mem_aleph1In : ZFSet.omega.{u} ∈ aleph1In M :=
  mem_cardSuccIn_of_isOrdinal TransitiveModel.omega_mem isOrdinal_omega

theorem omega_subset_aleph1In : ZFSet.omega.{u} ⊆ aleph1In M :=
  (isOrdinal_aleph1In (M := M)).isTransitive _ omega_mem_aleph1In

theorem isLimitOrdinal_aleph1In : IsLimitOrdinal (aleph1In M) :=
  isLimitOrdinal_of_isCardinalIn aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In

/-- Uniqueness characterization of `ω₁^M`: the unique uncountable ordinal in `M` whose every
element is countable in `M`. -/
theorem eq_aleph1In_of_char {κ : ZFSet.{u}} (_hκM : κ ∈ M) (hκOrd : ZFSet.IsOrdinal κ)
    (hunc : ¬ IsCountableIn M κ) (hmem : ∀ α ∈ κ, IsCountableIn M α) :
    κ = aleph1In M := by
  rcases ZFSet.IsOrdinal.mem_trichotomous hκOrd (isOrdinal_aleph1In (M := M)) with hlt | heq | hgt
  · exact (hunc (isCountableIn_of_mem_aleph1In hlt)).elim
  · exact heq
  · exact (not_isCountableIn_aleph1In (hmem _ hgt)).elim

theorem aleph2In_mem : aleph2In M ∈ M := cardSuccIn_mem aleph1In_mem

theorem isOrdinal_aleph2In : ZFSet.IsOrdinal (aleph2In M) := isOrdinal_cardSuccIn aleph1In_mem

theorem isCardinalIn_aleph2In : IsCardinalIn M (aleph2In M) := isCardinalIn_cardSuccIn aleph1In_mem

theorem not_hasInjectionIn_aleph2In_aleph1In : ¬ HasInjectionIn M (aleph2In M) (aleph1In M) :=
  not_hasInjectionIn_cardSuccIn aleph1In_mem

theorem aleph1In_mem_aleph2In : aleph1In M ∈ aleph2In M :=
  mem_cardSuccIn_of_isOrdinal aleph1In_mem isOrdinal_aleph1In

theorem isLimitOrdinal_aleph2In : IsLimitOrdinal (aleph2In M) :=
  isLimitOrdinal_of_isCardinalIn aleph2In_mem isCardinalIn_aleph2In
    (fun _ hx => (isOrdinal_aleph2In (M := M)).isTransitive _ aleph1In_mem_aleph2In
      (omega_subset_aleph1In hx))

/-- The Continuum Hypothesis inside `M`: `𝒫^M(ω)` injects into `ω₁^M` inside `M`
(equivalently, `ω₁^M` surjects onto `𝒫^M(ω)` inside `M`). -/
def CHIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) (aleph1In M)

theorem chIn_iff_hasSurjectionIn :
    CHIn M ↔ HasSurjectionIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) := by
  have hPM := TransitiveModel.powersetIn_mem (M := M) TransitiveModel.omega_mem
  have hEmptyP : (∅ : ZFSet.{u}) ∈ TransitiveModel.powersetIn M ZFSet.omega :=
    (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mpr
      ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _⟩
  exact ⟨hasSurjectionIn_of_hasInjectionIn hPM aleph1In_mem hEmptyP,
    hasInjectionIn_of_hasSurjectionIn hPM aleph1In_mem⟩

end Cardinals

end TopologyByExample.Forcing

end

end _Consolidated_006
