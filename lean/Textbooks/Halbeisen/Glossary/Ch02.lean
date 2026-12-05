/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib
import Halbeisen.Glossary.Basic

/-!
# Halbeisen glossary, Chapter 2: first-order logic in a nutshell

Conventions fixed by the chapter (they apply to every later statement that uses these notions):

* A signature (the book's non-logical symbols, the "language" of a theory) is Mathlib's
  `FirstOrder.Language`: `L.Functions n` are the `n`-ary function symbols, `L.Constants` the
  constant symbols (the nullary ones) and `L.Relations n` the `n`-ary relation symbols.
* Terms are Mathlib's `L.Term V`, where `V` is the type of variables.
* Formulae are not Mathlib's `BoundedFormula`: the book's quantifiers bind named variables, so
  `Halbeisen.Formula L V` is a separate inductive type whose quantifiers carry a variable name.
* The logical operators are the constructors `neg`, `conj`, `disj`, `impl`, `ex`, `all`, `eq` and
  `rel`. The book's biconditional and inequality are abbreviations (2.D.iff_neq), defined as
  `Halbeisen.Formula.iff` and `Halbeisen.Formula.neq`. The book's `x R y` is
  `Halbeisen.Formula.binRel R x y` and `x ∉ y` is `Halbeisen.Formula.notBinRel`.
* A variable occurrence is free unless it lies in the scope of a quantifier on the same variable.
  `Halbeisen.Formula.free φ` is the book's set free(φ). A sentence is a formula with no free
  variables. A theory is a set of sentences.
* Substitution `φ(ν/τ)` replaces the free occurrences of `ν` by `τ` and is defined for every
  formula. Admissibility is the separate predicate `Halbeisen.Formula.IsAdmissibleSubst`, as in the
  book.
* The group-theory language `Halbeisen.gtLanguage` has one constant symbol `e` and one binary
  function symbol `∘`. Its sentences GT₀, GT₁, GT₂ and the theory GT are stated over the variables
  `ℕ`, with x = 0, y = 1, z = 2.
* "Neutral element" means a two-sided neutral element for a binary operation (`IsNeutral`); the
  book's remark that a left-neutral element of a group is right-neutral is not proved here.
* A structure for L_GT is a type `α` with a binary operation `op` and an element `e`; it is a
  model of GT (the book's group) when `Halbeisen.IsGTModel op e` holds, the three sentences GT₀–GT₂
  read in it. Every Mathlib `Group` gives one (`Halbeisen.isGTModel_of_group`). General
  satisfaction is not defined.
* Propositional formulae and satisfiability (used by the propositional Compactness Theorem of this
  chapter) are the Chapter 6 glossary's `Halbeisen.PropFormula` and `Halbeisen.Satisfiable`.
* Generalisations of the book's signature recorded in `ch02.dropped.json`: the variables form an
  arbitrary type `V` (the book has an infinite supply), Mathlib allows nullary relation symbols, and
  `Formula.boundVars` records variables, not occurrences.
* Numbers are `ℕ`, as in Basic.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

universe u v w

namespace Halbeisen

-- Halbeisen 2.D.alphabet: the variables are the elements of a type `V`, the logical symbols are the
-- constructors of `Halbeisen.Formula`, the equality symbol is `Halbeisen.Formula.eq`, and the
-- non-logical symbols are the data of a `FirstOrder.Language` (mathlib, with the constant symbols
-- `L.Constants` and arities the natural-number indices of `L.Functions` and `L.Relations`).

-- Halbeisen 2.D.logical_nonlogical_symbols: mathlib for the signature `FirstOrder.Language`; the
-- language of a theory is the signature it is stated in; an L-formula is a `Halbeisen.Formula L V`.

-- Halbeisen 2.D.term: mathlib. Terms are `FirstOrder.Language.Term L V`: the constructor `var`
-- gives the variables (T0), a constant symbol `c` is `FirstOrder.Language.Constants.term c`
-- (T1), and `func f ts` applies a function symbol to terms (T2).

-- Halbeisen 2.D.function_application_notation: mathlib. The application `F(τ₁, …, τₙ)` is
-- `FirstOrder.Language.Term.func F ![τ₁, …, τₙ]`; the unary and binary cases are
-- `FirstOrder.Language.Functions.apply₁` and `FirstOrder.Language.Functions.apply₂`.

/-- Halbeisen 2.D.bound_free (variables of a term). The set of variables that occur in a term.
Variant of Mathlib's `FirstOrder.Language.Term.varFinset`, which is the same set as a `Finset`;
bridge: `termVars_eq_coe_varFinset`. -/
def termVars {L : FirstOrder.Language.{u, v}} {V : Type w} : L.Term V → Set V
  | .var x => {x}
  | .func _ ts => ⋃ i, termVars (ts i)

/-- Halbeisen 2.D.bound_free (bridge for `termVars`). The variable set of a term is the coercion of
Mathlib's `Finset` of variables. Variant bridge for `Halbeisen.termVars`. -/
theorem termVars_eq_coe_varFinset {L : FirstOrder.Language.{u, v}} {V : Type w} [DecidableEq V]
    (t : L.Term V) : termVars t = ↑t.varFinset := by
  induction t with
  | var x => simp [termVars]
  | func f ts ih =>
    ext x
    simp [termVars, FirstOrder.Language.Term.varFinset, ih]

/-- Halbeisen 2.D.formula. The first-order formulae over the signature `L` with variables in `V`.
Atomic formulae are the equations `eq` (F0) and the relations `rel` (F1). The connectives `neg`,
`conj`, `disj`, `impl` (F2, F3) and the quantifiers `ex`, `all` over a named variable (F4) are the
other constructors. The biconditional is not a constructor: it is the abbreviation `Formula.iff`.
New: Mathlib's formulae bind de Bruijn indices, not named variables. -/
inductive Formula (L : FirstOrder.Language.{u, v}) (V : Type w) : Type (max u v w)
  /-- Halbeisen 2.D.formula (F0). The equation between two terms. -/
  | eq (t s : L.Term V) : Formula L V
  /-- Halbeisen 2.D.formula (F1). An `n`-ary relation symbol applied to `n` terms. -/
  | rel {n : ℕ} (R : L.Relations n) (ts : Fin n → L.Term V) : Formula L V
  /-- Halbeisen 2.D.formula (F2). The negation of a formula. -/
  | neg (φ : Formula L V) : Formula L V
  /-- Halbeisen 2.D.formula (F3). The conjunction of two formulae. -/
  | conj (φ ψ : Formula L V) : Formula L V
  /-- Halbeisen 2.D.formula (F3). The disjunction of two formulae. -/
  | disj (φ ψ : Formula L V) : Formula L V
  /-- Halbeisen 2.D.formula (F3). The implication between two formulae. -/
  | impl (φ ψ : Formula L V) : Formula L V
  /-- Halbeisen 2.D.formula (F4). The existential quantification of a formula over `x`. -/
  | ex (x : V) (φ : Formula L V) : Formula L V
  /-- Halbeisen 2.D.formula (F4). The universal quantification of a formula over `x`. -/
  | all (x : V) (φ : Formula L V) : Formula L V

/-- Halbeisen 2.D.free_variables_notation (the set of variables occurring in a formula, free or
bound). Helper for `Formula.free` and `Formula.boundVars`. New. -/
def Formula.vars {L : FirstOrder.Language.{u, v}} {V : Type w} : Formula L V → Set V
  | .eq t s => termVars t ∪ termVars s
  | .rel _ ts => ⋃ i, termVars (ts i)
  | .neg φ => Formula.vars φ
  | .conj φ ψ => Formula.vars φ ∪ Formula.vars ψ
  | .disj φ ψ => Formula.vars φ ∪ Formula.vars ψ
  | .impl φ ψ => Formula.vars φ ∪ Formula.vars ψ
  | .ex _ φ => Formula.vars φ
  | .all _ φ => Formula.vars φ

/-- Halbeisen 2.D.bound_free (free variables). The set free(φ) of variables occurring free in φ:
an occurrence is free unless a quantifier on the same variable lies above it. New; the book's
free(φ) is `Halbeisen.Formula.free φ`. -/
def Formula.free {L : FirstOrder.Language.{u, v}} {V : Type w} : Formula L V → Set V
  | .eq t s => termVars t ∪ termVars s
  | .rel _ ts => ⋃ i, termVars (ts i)
  | .neg φ => Formula.free φ
  | .conj φ ψ => Formula.free φ ∪ Formula.free ψ
  | .disj φ ψ => Formula.free φ ∪ Formula.free ψ
  | .impl φ ψ => Formula.free φ ∪ Formula.free ψ
  | .ex x φ => Formula.free φ \ {x}
  | .all x φ => Formula.free φ \ {x}

/-- Halbeisen 2.D.bound_free (bound variables). The set of variables having at least one bound
occurrence in a formula: a variable of a quantifier `∃x` or `∀x` is bound in its scope whenever it
occurs there. New. -/
def Formula.boundVars {L : FirstOrder.Language.{u, v}} {V : Type w} : Formula L V → Set V
  | .eq _ _ => ∅
  | .rel _ _ => ∅
  | .neg φ => Formula.boundVars φ
  | .conj φ ψ => Formula.boundVars φ ∪ Formula.boundVars ψ
  | .disj φ ψ => Formula.boundVars φ ∪ Formula.boundVars ψ
  | .impl φ ψ => Formula.boundVars φ ∪ Formula.boundVars ψ
  | .ex x φ => Formula.boundVars φ ∪ ({x} ∩ Formula.vars φ)
  | .all x φ => Formula.boundVars φ ∪ ({x} ∩ Formula.vars φ)

/-- Halbeisen 2.D.bound_free (sentences). A formula is a sentence when it has no free variables.
New. -/
def Formula.IsSentence {L : FirstOrder.Language.{u, v}} {V : Type w} (φ : Formula L V) : Prop :=
  Formula.free φ = ∅

/-- Halbeisen 2.D.bound_free (sentence, closed formula). The sentences over `L` and `V`, as the
formulae with no free variables. New. -/
def Sentence (L : FirstOrder.Language.{u, v}) (V : Type w) : Type (max u v w) :=
  {φ : Formula L V // Formula.IsSentence φ}

/-- Halbeisen 2.D.theory. A theory is a set of sentences. New: Mathlib's
`FirstOrder.Language.Theory` is a set of Mathlib sentences, which have a different syntax. -/
abbrev Theory (L : FirstOrder.Language.{u, v}) (V : Type w) : Type (max u v w) :=
  Set (Sentence L V)

/-- Halbeisen 2.D.free_variables_notation. The formula `φ(x₁, …, xₙ)` indicates that the variables
of the given set occur free in `φ`: `S ⊆ free(φ)`. New (notation). -/
def Formula.HasFreeVars {L : FirstOrder.Language.{u, v}} {V : Type w} (φ : Formula L V)
    (S : Set V) : Prop :=
  S ⊆ Formula.free φ

/-- Halbeisen 2.D.free_variables_notation (unfolded). A formula has the free variables `S` exactly
when each member of `S` occurs free. New. -/
theorem Formula.hasFreeVars_iff {L : FirstOrder.Language.{u, v}} {V : Type w} (φ : Formula L V)
    (S : Set V) : φ.HasFreeVars S ↔ ∀ x ∈ S, x ∈ Formula.free φ :=
  Iff.rfl

/-- Halbeisen 2.D.infix_notation. The formula `x R y` for a binary relation symbol `R`, that is
`R(x, y)`. New (notation). -/
def Formula.binRel {L : FirstOrder.Language.{u, v}} {V : Type w} (R : L.Relations 2)
    (s t : L.Term V) : Formula L V :=
  .rel R ![s, t]

/-- Halbeisen 2.D.infix_notation. The formula `x ∉ y` for a binary relation symbol, that is
`¬(x R y)`. New (notation). -/
def Formula.notBinRel {L : FirstOrder.Language.{u, v}} {V : Type w} (R : L.Relations 2)
    (s t : L.Term V) : Formula L V :=
  .neg (Formula.binRel R s t)

/-- Halbeisen 2.D.iff_neq (the biconditional). The formula `φ ↔ ψ`, abbreviating
`(φ → ψ) ∧ (ψ → φ)`. New (abbreviation). -/
def Formula.iff {L : FirstOrder.Language.{u, v}} {V : Type w} (φ ψ : Formula L V) : Formula L V :=
  .conj (.impl φ ψ) (.impl ψ φ)

/-- Halbeisen 2.D.iff_neq (inequality of terms). The formula `τ₁ ≠ τ₂`, abbreviating `¬(τ₁ = τ₂)`.
New (abbreviation). -/
def Formula.neq {L : FirstOrder.Language.{u, v}} {V : Type w} (t s : L.Term V) : Formula L V :=
  .neg (.eq t s)

/-- Halbeisen 2.D.substitution (substitution in a term). Replace the variable `ν` by the term `τ`
throughout a term. New: a helper for `Formula.subst`, built from Mathlib's
`FirstOrder.Language.Term.subst`. -/
def termSubst {L : FirstOrder.Language.{u, v}} {V : Type w} [DecidableEq V] (ν : V) (τ : L.Term V)
    (t : L.Term V) : L.Term V :=
  t.subst fun x => if x = ν then τ else FirstOrder.Language.Term.var x

/-- Halbeisen 2.D.substitution. The formula `φ(ν/τ)`: replace every free occurrence of the variable
`ν` in `φ` by the term `τ`. The replacement is made for all formulae; a replacement that captures a
variable of `τ` is still defined here and is excluded by `Formula.IsAdmissibleSubst`. New. -/
def Formula.subst {L : FirstOrder.Language.{u, v}} {V : Type w} [DecidableEq V] :
    Formula L V → V → L.Term V → Formula L V
  | .eq t s, ν, τ => .eq (termSubst ν τ t) (termSubst ν τ s)
  | .rel R ts, ν, τ => .rel R fun i => termSubst ν τ (ts i)
  | .neg φ, ν, τ => .neg (Formula.subst φ ν τ)
  | .conj φ ψ, ν, τ => .conj (Formula.subst φ ν τ) (Formula.subst ψ ν τ)
  | .disj φ ψ, ν, τ => .disj (Formula.subst φ ν τ) (Formula.subst ψ ν τ)
  | .impl φ ψ, ν, τ => .impl (Formula.subst φ ν τ) (Formula.subst ψ ν τ)
  | .ex x φ, ν, τ => if x = ν then .ex x φ else .ex x (Formula.subst φ ν τ)
  | .all x φ, ν, τ => if x = ν then .all x φ else .all x (Formula.subst φ ν τ)

/-- Halbeisen 2.D.substitution (admissibility). The substitution `φ(ν/τ)` is admissible when no free
occurrence of `ν` in `φ` lies in the scope of a quantifier on a variable occurring in `τ`. The
recursion stops at a quantifier on `ν` itself, where `ν` has no free occurrence below. New. -/
def Formula.IsAdmissibleSubst {L : FirstOrder.Language.{u, v}} {V : Type w} [DecidableEq V] :
    Formula L V → V → L.Term V → Prop
  | .eq _ _, _, _ => True
  | .rel _ _, _, _ => True
  | .neg φ, ν, τ => Formula.IsAdmissibleSubst φ ν τ
  | .conj φ ψ, ν, τ => Formula.IsAdmissibleSubst φ ν τ ∧ Formula.IsAdmissibleSubst ψ ν τ
  | .disj φ ψ, ν, τ => Formula.IsAdmissibleSubst φ ν τ ∧ Formula.IsAdmissibleSubst ψ ν τ
  | .impl φ ψ, ν, τ => Formula.IsAdmissibleSubst φ ν τ ∧ Formula.IsAdmissibleSubst ψ ν τ
  | .ex x φ, ν, τ =>
      x = ν ∨ ((x ∈ termVars τ → ν ∉ Formula.free φ) ∧ Formula.IsAdmissibleSubst φ ν τ)
  | .all x φ, ν, τ =>
      x = ν ∨ ((x ∈ termVars τ → ν ∉ Formula.free φ) ∧ Formula.IsAdmissibleSubst φ ν τ)

/-- Halbeisen 2.D.substitution (vacuous substitution). If `ν` is not free in `φ`, the substitution
`φ(ν/τ)` does nothing: it returns `φ`. New. -/
theorem termSubst_eq_self {L : FirstOrder.Language.{u, v}} {V : Type w} [DecidableEq V] (ν : V)
    (τ : L.Term V) (t : L.Term V) (h : ν ∉ termVars t) : termSubst ν τ t = t := by
  induction t with
  | var x =>
    have hx : x ≠ ν := fun e => h (by simp [termVars, e])
    simp [termSubst, FirstOrder.Language.Term.subst, hx]
  | func f ts ih =>
    simp only [termSubst, FirstOrder.Language.Term.subst]
    congr 1
    funext i
    exact ih i (fun hi => h (by simp only [termVars, Set.mem_iUnion]; exact ⟨i, hi⟩))

/-- Halbeisen 2.D.substitution (vacuous substitution). If `ν` does not occur free in `φ`, then
`φ(ν/τ)` is `φ`. New. -/
theorem Formula.subst_eq_self_of_notMem_free {L : FirstOrder.Language.{u, v}} {V : Type w}
    [DecidableEq V] (ν : V) (τ : L.Term V) (φ : Formula L V) (h : ν ∉ Formula.free φ) :
    Formula.subst φ ν τ = φ := by
  induction φ with
  | eq t s =>
    simp only [Formula.free, Set.mem_union, not_or] at h
    simp only [Formula.subst, termSubst_eq_self ν τ t h.1, termSubst_eq_self ν τ s h.2]
  | rel R ts =>
    simp only [Formula.free, Set.mem_iUnion, not_exists] at h
    simp only [Formula.subst]
    congr 1
    funext i
    exact termSubst_eq_self ν τ (ts i) (h i)
  | neg φ ih => exact congrArg Formula.neg (ih h)
  | conj φ ψ ih₁ ih₂ =>
    simp only [Formula.free, Set.mem_union, not_or] at h
    exact congrArg₂ Formula.conj (ih₁ h.1) (ih₂ h.2)
  | disj φ ψ ih₁ ih₂ =>
    simp only [Formula.free, Set.mem_union, not_or] at h
    exact congrArg₂ Formula.disj (ih₁ h.1) (ih₂ h.2)
  | impl φ ψ ih₁ ih₂ =>
    simp only [Formula.free, Set.mem_union, not_or] at h
    exact congrArg₂ Formula.impl (ih₁ h.1) (ih₂ h.2)
  | ex x φ ih =>
    by_cases hxν : x = ν
    · simp [Formula.subst, hxν]
    · have hφ : ν ∉ Formula.free φ := fun hm => h ⟨hm, fun e => hxν e.symm⟩
      simp [Formula.subst, hxν, ih hφ]
  | all x φ ih =>
    by_cases hxν : x = ν
    · simp [Formula.subst, hxν]
    · have hφ : ν ∉ Formula.free φ := fun hm => h ⟨hm, fun e => hxν e.symm⟩
      simp [Formula.subst, hxν, ih hφ]

/-- Halbeisen 2.D.substitution (vacuous substitution is admissible). If `ν` does not occur free in
`φ`, then the substitution `φ(ν/τ)` is admissible. New. -/
theorem Formula.isAdmissibleSubst_of_notMem_free {L : FirstOrder.Language.{u, v}} {V : Type w}
    [DecidableEq V] (ν : V) (τ : L.Term V) (φ : Formula L V) (h : ν ∉ Formula.free φ) :
    Formula.IsAdmissibleSubst φ ν τ := by
  induction φ with
  | eq _ _ => trivial
  | rel _ _ => trivial
  | neg φ ih => exact ih h
  | conj φ ψ ih₁ ih₂ =>
    simp only [Formula.free, Set.mem_union, not_or] at h
    exact ⟨ih₁ h.1, ih₂ h.2⟩
  | disj φ ψ ih₁ ih₂ =>
    simp only [Formula.free, Set.mem_union, not_or] at h
    exact ⟨ih₁ h.1, ih₂ h.2⟩
  | impl φ ψ ih₁ ih₂ =>
    simp only [Formula.free, Set.mem_union, not_or] at h
    exact ⟨ih₁ h.1, ih₂ h.2⟩
  | ex x φ ih =>
    by_cases hxν : x = ν
    · exact Or.inl hxν
    · have hφ : ν ∉ Formula.free φ := fun hm => h ⟨hm, fun e => hxν e.symm⟩
      exact Or.inr ⟨fun _ => hφ, ih hφ⟩
  | all x φ ih =>
    by_cases hxν : x = ν
    · exact Or.inl hxν
    · have hφ : ν ∉ Formula.free φ := fun hm => h ⟨hm, fun e => hxν e.symm⟩
      exact Or.inr ⟨fun _ => hφ, ih hφ⟩

/-- Halbeisen 2.D.group_theory_axioms (the language L_GT = {e, ∘}). A signature with one constant
symbol and one binary function symbol, and no relation symbols. New: Mathlib has no signature of
exactly this shape. -/
def gtLanguage : FirstOrder.Language.{0, 0} where
  Functions n := match n with
    | 0 => PUnit.{1}
    | 2 => PUnit.{1}
    | _ => PEmpty.{1}
  Relations _ := PEmpty.{1}

/-- Halbeisen 2.D.group_theory_axioms (the constant symbol `e` of L_GT). New. -/
def gtE : gtLanguage.Constants := PUnit.unit

/-- Halbeisen 2.D.group_theory_axioms (the binary function symbol `∘` of L_GT). New. -/
def gtOp : gtLanguage.Functions 2 := PUnit.unit

/-- Halbeisen 2.D.group_theory_axioms (helper). The term `s ∘ t` of L_GT. New. -/
def gtMul {V : Type w} (s t : gtLanguage.Term V) : gtLanguage.Term V :=
  FirstOrder.Language.Functions.apply₂ gtOp s t

/-- Halbeisen 2.D.group_theory_axioms (helper). The variable with index `n`, over the variables
`ℕ`. New. -/
def gtVar (n : ℕ) : gtLanguage.Term ℕ :=
  FirstOrder.Language.Term.var n

/-- Halbeisen 2.D.group_theory_axioms (helper). The constant `e` as a term of L_GT. New. -/
def gtConst {V : Type w} : gtLanguage.Term V :=
  FirstOrder.Language.Constants.term gtE

/-- Halbeisen 2.D.group_theory_axioms (formula of GT₀). The formula
`∀x ∀y ∀z (x ∘ (y ∘ z) = (x ∘ y) ∘ z)`, stating associativity. New. -/
def gtAssocFormula : Formula gtLanguage ℕ :=
  .all 0 (.all 1 (.all 2 (.eq (gtMul (gtVar 0) (gtMul (gtVar 1) (gtVar 2)))
    (gtMul (gtMul (gtVar 0) (gtVar 1)) (gtVar 2)))))

/-- Halbeisen 2.D.group_theory_axioms (formula of GT₁). The formula `∀x (e ∘ x = x)`, stating that
`e` is left-neutral. New. -/
def gtLeftNeutralFormula : Formula gtLanguage ℕ :=
  .all 0 (.eq (gtMul gtConst (gtVar 0)) (gtVar 0))

/-- Halbeisen 2.D.group_theory_axioms (formula of GT₂). The formula `∀x ∃y (y ∘ x = e)`, stating
that every element has a left-inverse. New. -/
def gtLeftInverseFormula : Formula gtLanguage ℕ :=
  .all 0 (.ex 1 (.eq (gtMul (gtVar 1) (gtVar 0)) gtConst))

/-- Halbeisen 2.D.group_theory_axioms (free variables of GT₀ are empty). New. -/
theorem gtAssocFormula_isSentence : Formula.IsSentence gtAssocFormula := by
  unfold Formula.IsSentence
  ext x
  simp [gtAssocFormula, Formula.free, gtMul, gtVar, termVars,
    FirstOrder.Language.Functions.apply₂]
  omega

/-- Halbeisen 2.D.group_theory_axioms (free variables of GT₁ are empty). New. -/
theorem gtLeftNeutralFormula_isSentence : Formula.IsSentence gtLeftNeutralFormula := by
  unfold Formula.IsSentence
  ext x
  simp [gtLeftNeutralFormula, Formula.free, gtMul, gtVar, gtConst, termVars,
    FirstOrder.Language.Functions.apply₂, FirstOrder.Language.Constants.term]

/-- Halbeisen 2.D.group_theory_axioms (free variables of GT₂ are empty). New. -/
theorem gtLeftInverseFormula_isSentence : Formula.IsSentence gtLeftInverseFormula := by
  unfold Formula.IsSentence
  ext x
  simp [gtLeftInverseFormula, Formula.free, gtMul, gtVar, gtConst, termVars,
    FirstOrder.Language.Functions.apply₂, FirstOrder.Language.Constants.term]
  omega

/-- Halbeisen 2.D.group_theory_axioms (GT₀). The sentence `∀x ∀y ∀z (x ∘ (y ∘ z) = (x ∘ y) ∘ z)`:
the operation is associative. New. -/
def gtAssoc : Sentence gtLanguage ℕ := ⟨gtAssocFormula, gtAssocFormula_isSentence⟩

/-- Halbeisen 2.D.group_theory_axioms (GT₁). The sentence `∀x (e ∘ x = x)`: `e` is left-neutral.
New. -/
def gtLeftNeutral : Sentence gtLanguage ℕ := ⟨gtLeftNeutralFormula, gtLeftNeutralFormula_isSentence⟩

/-- Halbeisen 2.D.group_theory_axioms (GT₂). The sentence `∀x ∃y (y ∘ x = e)`: every element has a
left-inverse. New. -/
def gtLeftInverse : Sentence gtLanguage ℕ := ⟨gtLeftInverseFormula, gtLeftInverseFormula_isSentence⟩

/-- Halbeisen 2.D.group_theory_axioms (the theory GT). The set of the three sentences GT₀, GT₁, GT₂
over L_GT. New. -/
def gtTheory : Theory gtLanguage ℕ := {gtAssoc, gtLeftNeutral, gtLeftInverse}

/-- Halbeisen 2.S.commutativity_independent_of_gt (the sentence `∀x ∀y (x ∘ y = y ∘ x)`, which the
book uses as an example of a sentence independent of GT). New: a named object of the chapter. -/
def gtCommutative : Sentence gtLanguage ℕ :=
  ⟨.all 0 (.all 1 (.eq (gtMul (gtVar 0) (gtVar 1)) (gtMul (gtVar 1) (gtVar 0)))), by
    unfold Formula.IsSentence
    ext x
    simp [Formula.free, gtMul, gtVar, termVars, FirstOrder.Language.Functions.apply₂]
    omega⟩

/-- Halbeisen 2.D.neutral_element (left-neutral). The element `e` is left-neutral for the binary
operation `op` when `e · x = x` for every `x`. New. -/
def IsLeftNeutral {α : Type u} (op : α → α → α) (e : α) : Prop :=
  ∀ x, op e x = x

/-- Halbeisen 2.D.neutral_element (right-neutral). The element `e` is right-neutral for the binary
operation `op` when `x · e = x` for every `x`. New. -/
def IsRightNeutral {α : Type u} (op : α → α → α) (e : α) : Prop :=
  ∀ x, op x e = x

/-- Halbeisen 2.D.neutral_element (neutral element). An element is neutral when it is both
left-neutral and right-neutral. New. -/
def IsNeutral {α : Type u} (op : α → α → α) (e : α) : Prop :=
  IsLeftNeutral op e ∧ IsRightNeutral op e

/-- Halbeisen 2.D.neutral_element (unfolding). An element is neutral exactly when it is
left-neutral and right-neutral. New. -/
theorem isNeutral_iff {α : Type u} (op : α → α → α) (e : α) :
    IsNeutral op e ↔ (∀ x, op e x = x) ∧ ∀ x, op x e = x :=
  Iff.rfl

/-- Halbeisen 2.D.group_theory_axioms (models of GT). The structure for L_GT given by the operation
`op` (interpreting `∘`) and the element `e` (interpreting the constant `e`) satisfies GT₀, GT₁ and
GT₂: the operation is associative, `e` is left-neutral, and every element has a left-inverse. This
is the book's `M ⊨ GT` for these three sentences, read directly in the structure. New. -/
def IsGTModel {α : Type u} (op : α → α → α) (e : α) : Prop :=
  (∀ x y z, op x (op y z) = op (op x y) z) ∧ IsLeftNeutral op e ∧ ∀ x, ∃ y, op y x = e

/-- Halbeisen 2.D.group_theory_axioms (models of GT, bridge). A group of Mathlib, with its
multiplication and its unit, is a model of GT. New. -/
theorem isGTModel_of_group (G : Type u) [Group G] : IsGTModel (fun x y : G => x * y) 1 :=
  ⟨fun x y z => (mul_assoc x y z).symm, fun x => one_mul x, fun x => ⟨x⁻¹, inv_mul_cancel x⟩⟩

end Halbeisen
