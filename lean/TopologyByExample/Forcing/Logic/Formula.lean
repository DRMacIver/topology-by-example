/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

/-!
# Formulas of the language of set theory

The formulas of the first-order language with one binary relation `∈`, with de Bruijn indices for
the variables. The file defines the usual connectives and quantifiers, bounded quantifiers, renaming
of variables, a bound for the free variables, sentences and the syntactic class of `Δ₀` formulas.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
The dependency on mathlib was removed by Codex (OpenAI's AI model) working under
his direction.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

/-- First-order formulas in the language of set theory, with variables represented by de Bruijn
indices (`0` is the innermost bound variable or first free variable). -/
inductive ZFFormula : Type
  /-- Membership: `v_i ∈ v_j`. -/
  | mem (i j : Nat)
  /-- Equality: `v_i = v_j`. -/
  | eq (i j : Nat)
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
def bex (k : Nat) (φ : ZFFormula) : ZFFormula :=
  .ex (.and (.mem 0 (k + 1)) φ)

/-- Bounded universal quantification `∀ v_0 ∈ v_k, φ`. -/
def ball (k : Nat) (φ : ZFFormula) : ZFFormula :=
  .not (bex k (.not φ))

/-- Lift a variable renaming under one binder: `0 ↦ 0` and `n + 1 ↦ f n + 1`. -/
def liftMap (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => f n + 1

@[simp]
theorem liftMap_zero (f : Nat → Nat) : liftMap f 0 = 0 := rfl

@[simp]
theorem liftMap_succ (f : Nat → Nat) (n : Nat) : liftMap f (n + 1) = f n + 1 := rfl

@[simp]
theorem liftMap_id : liftMap id = id := by
  funext n
  cases n <;> rfl

theorem liftMap_comp (g f : Nat → Nat) : liftMap (g ∘ f) = liftMap g ∘ liftMap f := by
  funext n
  cases n <;> rfl

/-- Rename the free variables of a formula along `f : Nat → Nat`. -/
def reindex (f : Nat → Nat) : ZFFormula → ZFFormula
  | .mem i j => .mem (f i) (f j)
  | .eq i j => .eq (f i) (f j)
  | .not φ => .not (φ.reindex f)
  | .and φ ψ => .and (φ.reindex f) (ψ.reindex f)
  | .ex φ => .ex (φ.reindex (liftMap f))

/-- Shift all free variables up by `k`. -/
def shift (k : Nat) (φ : ZFFormula) : ZFFormula :=
  φ.reindex (· + k)

@[simp]
theorem reindex_id (φ : ZFFormula) : φ.reindex id = φ := by
  induction φ with
  | mem i j => rfl
  | eq i j => rfl
  | not φ ih => simp [reindex, ih]
  | and φ ψ ih₁ ih₂ => simp [reindex, ih₁, ih₂]
  | ex φ ih => simp [reindex, liftMap_id, ih]

theorem reindex_comp (g f : Nat → Nat) (φ : ZFFormula) :
    (φ.reindex f).reindex g = φ.reindex (g ∘ f) := by
  induction φ generalizing f g with
  | mem i j => rfl
  | eq i j => rfl
  | not φ ih => simp [reindex, ih]
  | and φ ψ ih₁ ih₂ => simp [reindex, ih₁, ih₂]
  | ex φ ih => simp [reindex, liftMap_comp, ih]

@[simp]
theorem reindex_or (f : Nat → Nat) (φ ψ : ZFFormula) :
    (φ.or ψ).reindex f = (φ.reindex f).or (ψ.reindex f) := rfl

@[simp]
theorem reindex_imp (f : Nat → Nat) (φ ψ : ZFFormula) :
    (φ.imp ψ).reindex f = (φ.reindex f).imp (ψ.reindex f) := rfl

@[simp]
theorem reindex_iff (f : Nat → Nat) (φ ψ : ZFFormula) :
    (φ.iff ψ).reindex f = (φ.reindex f).iff (ψ.reindex f) := rfl

@[simp]
theorem reindex_all (f : Nat → Nat) (φ : ZFFormula) :
    (φ.all).reindex f = (φ.reindex (liftMap f)).all := rfl

@[simp]
theorem reindex_bex (f : Nat → Nat) (k : Nat) (φ : ZFFormula) :
    (bex k φ).reindex f = bex (f k) (φ.reindex (liftMap f)) := rfl

@[simp]
theorem reindex_ball (f : Nat → Nat) (k : Nat) (φ : ZFFormula) :
    (ball k φ).reindex f = ball (f k) (φ.reindex (liftMap f)) := rfl

/-- An upper bound on the free de Bruijn indices occurring in a formula: every free variable
occurring in `φ` is strictly less than `φ.freeBound`. -/
def freeBound : ZFFormula → Nat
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
  | mem (i j : Nat) : IsDelta0Formula (.mem i j)
  | eq (i j : Nat) : IsDelta0Formula (.eq i j)
  | not {φ : ZFFormula} : IsDelta0Formula φ → IsDelta0Formula (.not φ)
  | and {φ ψ : ZFFormula} : IsDelta0Formula φ → IsDelta0Formula ψ → IsDelta0Formula (.and φ ψ)
  | bex (k : Nat) {φ : ZFFormula} : IsDelta0Formula φ → IsDelta0Formula (bex k φ)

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

theorem IsDelta0Formula.ball (k : Nat) {φ : ZFFormula} (hφ : IsDelta0Formula φ) :
    IsDelta0Formula (ball k φ) :=
  .not (.bex k (.not hφ))

theorem IsDelta0Formula.reindex {φ : ZFFormula} (hφ : IsDelta0Formula φ) (f : Nat → Nat) :
    IsDelta0Formula (φ.reindex f) := by
  induction hφ generalizing f with
  | mem i j => exact .mem _ _
  | eq i j => exact .eq _ _
  | not _ ih => exact .not (ih f)
  | and _ _ ih₁ ih₂ => exact .and (ih₁ f) (ih₂ f)
  | bex k _ ih => exact .bex (f k) (ih (liftMap f))

end ZFFormula

end TopologyByExample.Forcing
