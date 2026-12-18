/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import InfinitaryLogic.Core.All
public import Mathlib.Data.Set.Basic
public import Mathlib.Logic.Encodable.Basic
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.SetTheory.Ordinal.Family
public import PalomarProof.Infinitary.All

/-!
# `InfinitaryLogic.Lomega1omega.All`

Consolidated from 11 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: InfinitaryLogic.Lomega1omega.Syntax
section _Consolidated_001

/-!
# Lω₁ω Syntax — compatibility facade over the fixed-carrier syntax

`PalomarProof.Infinitary.Syntax` defines `BoundedFormulaω`, `Formulaω` and `Sentenceω`.
In particular, `BoundedFormulaω L α n` abbreviates `BoundedFormulaInf L ℕ α n`.
This file re-exports that syntax and provides the compatibility declarations listed below.

## Why an abbrev and not a `def`

The specialization must stay *definitional*, not merely propositional. Since Lean 4.34 a goal has
to be type-correct at `implicit` transparency before `rw`/`simp` will act on it, so a semireducible
wrapper around `BoundedFormulaInf ℕ` would silently break rewriting across the whole ω consumer
surface. The probes at the end of this file certify the identification with no `change`, rewrite,
or explicit cast — their *absence* is the certification.

## What this file still owns

- the qualified `BoundedFormulaω.*` constructor surface, for consumers that name constructors
  explicitly rather than through dot-notation (dot-notation resolves through the head symbol
  `BoundedFormulaInf` and needs no help);
- the derived connectives Mathlib does not define: `and`, `or`, `iff`, with their `Min`/`Max`
  instances;
- the `Encodable`-indexed connectives `einf`/`esup` and their explicit-encoding forms
  `einfWith`/`esupWith`;
- the scoped notation.

`Bot`, `Top`, `Inhabited`, `not` and `ex` now come from Mathlib and are deliberately **not**
redeclared. `BoundedFormulaInf.verum` plays the role of the old `top` and is definitionally equal
to it
(`not falsum` reduces to `imp falsum falsum`).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v u'

namespace FirstOrder

namespace Language

variable {L : Language.{u, v}} {α : Type u'} {n : ℕ}

namespace BoundedFormulaω

/-! ### Qualified constructor surface

The constructors live in the `BoundedFormulaInf` namespace. Dot-notation on a
`BoundedFormulaω` already resolves there, but consumers naming a constructor explicitly as
`BoundedFormulaω.falsum` need these. Each is an `abbrev`, so it unfolds by `rfl`, and each is
`@[match_pattern]`, so it may still be used in pattern position. -/

@[match_pattern] abbrev falsum : L.BoundedFormulaω α n := BoundedFormulaInf.falsum

@[match_pattern] abbrev equal (t₁ t₂ : L.Term (α ⊕ Fin n)) : L.BoundedFormulaω α n :=
  BoundedFormulaInf.equal t₁ t₂

@[match_pattern] abbrev rel {l : ℕ} (R : L.Relations l) (ts : Fin l → L.Term (α ⊕ Fin n)) :
    L.BoundedFormulaω α n :=
  BoundedFormulaInf.rel R ts

@[match_pattern] abbrev imp (φ ψ : L.BoundedFormulaω α n) : L.BoundedFormulaω α n :=
  BoundedFormulaInf.imp φ ψ

@[match_pattern] abbrev all (φ : L.BoundedFormulaω α (n + 1)) : L.BoundedFormulaω α n :=
  BoundedFormulaInf.all φ

@[match_pattern] abbrev iSup (φs : ℕ → L.BoundedFormulaω α n) : L.BoundedFormulaω α n :=
  BoundedFormulaInf.iSup φs

@[match_pattern] abbrev iInf (φs : ℕ → L.BoundedFormulaω α n) : L.BoundedFormulaω α n :=
  BoundedFormulaInf.iInf φs

/-- Negation, as a qualified name. `BoundedFormulaInf.not` is the definition. -/
@[match_pattern] protected abbrev not (φ : L.BoundedFormulaω α n) : L.BoundedFormulaω α n :=
  BoundedFormulaInf.not φ

/-- Existential quantification, as a qualified name. -/
@[match_pattern] protected abbrev ex (φ : L.BoundedFormulaω α (n + 1)) : L.BoundedFormulaω α n :=
  BoundedFormulaInf.ex φ

/-- The true formula. Mathlib calls it `verum`; this is the project's historical name for it, and
the two are definitionally equal (`not falsum` reduces to `imp falsum falsum`). -/
protected abbrev top : L.BoundedFormulaω α n := BoundedFormulaInf.verum

/-! Production's `not` and `ex` were `@[match_pattern]`; Mathlib's are not, and the attribute
**cannot** be added downstream ("cannot add attribute to a declaration in an imported module").
The qualified `BoundedFormulaω.not`/`.ex` above are declared here and so do carry it, which covers
consumers that name them explicitly; dot-notation *patterns* (`| .not φ => …`) resolve through the
head symbol to `BoundedFormulaInf.not` and are therefore not available. If a consumer needs them,
the fix belongs upstream on the fork, not here. -/

/-! ### Derived connectives Mathlib does not provide -/

/-- Conjunction of two formulas, defined via De Morgan. -/
@[match_pattern]
protected def and (φ ψ : L.BoundedFormulaω α n) : L.BoundedFormulaω α n :=
  (φ.imp ψ.not).not

instance : Min (L.BoundedFormulaω α n) := ⟨BoundedFormulaω.and⟩

/-- Disjunction of two formulas. -/
@[match_pattern]
protected def or (φ ψ : L.BoundedFormulaω α n) : L.BoundedFormulaω α n :=
  φ.not.imp ψ

instance : Max (L.BoundedFormulaω α n) := ⟨BoundedFormulaω.or⟩

/-- Biconditional between formulas. -/
protected def iff (φ ψ : L.BoundedFormulaω α n) : L.BoundedFormulaω α n :=
  (φ.imp ψ) ⊓ (ψ.imp φ)

/-- Indexed conjunction over any `Encodable` type. This extends `iInf` from ℕ-indexed
to general countable indices by encoding. -/
def einf {ι : Type*} [Encodable ι] (φs : ι → L.BoundedFormulaω α n) :
    L.BoundedFormulaω α n :=
  iInf fun k => match Encodable.decode (α := ι) k with
    | some i => φs i
    | none => ⊤

/-- Indexed disjunction over any `Encodable` type. This extends `iSup` from ℕ-indexed
to general countable indices by encoding. -/
def esup {ι : Type*} [Encodable ι] (φs : ι → L.BoundedFormulaω α n) :
    L.BoundedFormulaω α n :=
  iSup fun k => match Encodable.decode (α := ι) k with
    | some i => φs i
    | none => ⊥

/-! ### Explicit-encoding forms

`einf`/`esup` take their encoding by instance search.  A consumer that must use a *specific*
enumeration — one supplied as data rather than found — is otherwise forced into a local `letI`,
which is fragile and makes the resulting syntax look instance-dependent when it is not.

These are **thin wrappers**, deliberately: `einf`/`esup` are *not* redefined in terms of them.
Reversing that dependency would disturb definitional reductions across many existing consumers. -/

/-- `einf` along an explicitly supplied encoding. -/
def einfWith {ι : Type*} (e : Encodable ι) (φs : ι → L.BoundedFormulaω α n) :
    L.BoundedFormulaω α n :=
  @einf L α n ι e φs

/-- `esup` along an explicitly supplied encoding. -/
def esupWith {ι : Type*} (e : Encodable ι) (φs : ι → L.BoundedFormulaω α n) :
    L.BoundedFormulaω α n :=
  @esup L α n ι e φs

@[simp] theorem einfWith_eq {ι : Type*} (e : Encodable ι) (φs : ι → L.BoundedFormulaω α n) :
    einfWith e φs = @einf L α n ι e φs := rfl

@[simp] theorem esupWith_eq {ι : Type*} (e : Encodable ι) (φs : ι → L.BoundedFormulaω α n) :
    esupWith e φs = @esup L α n ι e φs := rfl

end BoundedFormulaω

-- Notation
scoped[Lomega1omega] infixr:62 " ⟹ω " => FirstOrder.Language.BoundedFormulaω.imp

scoped[Lomega1omega] prefix:110 "∀'ω " => FirstOrder.Language.BoundedFormulaω.all

scoped[Lomega1omega] prefix:arg "∼ω" => FirstOrder.Language.BoundedFormulaω.not

scoped[Lomega1omega] prefix:110 "∃'ω " => FirstOrder.Language.BoundedFormulaω.ex

scoped[Lomega1omega] infixl:61 " ⇔ω " => FirstOrder.Language.BoundedFormulaω.iff

/-! ## Facade transparency gates

These must elaborate with **no** `change`, rewrite, or explicit cast. That is precisely what
certifies that the ω names remain a definitional specialization — the property Lean 4.34's
`implicit`-transparency requirement makes load-bearing for every `rw`/`simp` in the ω tower. -/

section Gates

example (L : Language.{u, v}) (α : Type u') (n : ℕ) :
    L.BoundedFormulaω α n = L.BoundedFormulaInf ℕ α n := rfl

example (φ : L.BoundedFormulaω α n) : L.BoundedFormulaInf ℕ α n := φ

example (φ : L.BoundedFormulaInf ℕ α n) : L.BoundedFormulaω α n := φ

/-- Exact universe ascription: the ω syntax must land in `Type max u v u'`, with no `uι` bump. -/
example (L : Language.{u, v}) (α : Type u') (n : ℕ) : Type max u v u' := L.BoundedFormulaω α n

example (L : Language.{u, v}) (α : Type u') : L.Formulaω α = L.BoundedFormulaω α 0 := rfl

example (L : Language.{u, v}) : L.Sentenceω = L.Formulaω Empty := rfl

/-- The qualified ω aliases remain usable in **pattern** position. This is what the lost
`@[match_pattern]` on `BoundedFormulaInf.not`/`.ex` does *not* cost us: the aliases
declared in this file carry the attribute themselves. -/
example (φ : L.BoundedFormulaω α n) : Bool :=
  match φ with
  | BoundedFormulaω.falsum => false
  | BoundedFormulaω.equal _ _ => true
  | BoundedFormulaω.rel _ _ => true
  | BoundedFormulaω.imp _ _ => true
  | BoundedFormulaω.all _ => true
  | BoundedFormulaω.iSup _ => true
  | BoundedFormulaω.iInf _ => true

/-- Induction through the abbreviation: the recursor is reachable and its case names are the ones
the ω consumers already write. -/
example (φ : L.BoundedFormulaω α n) : True := by
  induction φ with
  | falsum => trivial
  | equal _ _ => trivial
  | rel _ _ => trivial
  | imp _ _ _ _ => trivial
  | all _ _ => trivial
  | iSup _ _ => trivial
  | iInf _ _ => trivial

end Gates

end Language

end FirstOrder

end

end _Consolidated_001

-- Source: InfinitaryLogic.Lomega1omega.Semantics
section _Consolidated_002

/-!
# Lω₁ω Semantics — compatibility facade over the fixed-carrier semantics

The three realization *definitions* are no longer given here. They come from
`Mathlib.ModelTheory.Infinitary.Semantics`, whose `BoundedFormulaInf.Realize` is the single
structural recursion serving every index carrier. This file re-exports that semantics under the
qualified names the project already uses, and keeps only what Mathlib does not provide.

## Why the definitions had to be adopted, not merely paralleled

`Lomega1omega/Syntax.lean` already identifies `BoundedFormulaω` with `BoundedFormulaInf ℕ`
definitionally. Keeping a *separate* recursive `Realize` here would leave two definitionally
distinct semantics for one and the same formula type: dot-notation `φ.Realize` resolves through
the head symbol to `BoundedFormulaInf.Realize`, while the qualified `BoundedFormulaω.Realize`
would name the other one. Every later operation would then have to pick, and would pick wrong.

## What this file still owns

- the qualified `Realize` names, as **reducible aliases** — 100-odd files name
  `BoundedFormulaω.Realize` / `Formulaω.Realize` / `Sentenceω.Realize` explicitly, many in
  `@`-applied form, so the aliases reproduce Mathlib's semantics at the project's historical
  argument order;
- compatibility wrappers carrying the project's realization theorem names, with the project's
  **explicit** argument convention (Mathlib states these with implicit arguments);
- realization for the connectives Mathlib does not define: `and`/`or`/`iff` and the
  `Encodable`-indexed `einf`/`esup` with their explicit-encoding forms;
- the `⊨ω` notation;
- the atomic cases of transport along an embedding (`Embedding.realize_equal_comp`,
  `Embedding.realize_rel_comp`), shared by every induction that moves realization along one;
- isomorphism invariance of realization (`BoundedFormulaω.realize_equiv`), the induction built on
  those atomic cases.

The gates at the end certify by `Iff.rfl` — no rewriting, no casts — that each alias *is* the
Mathlib semantics, and that the historical `Fin.elim0` spellings of the arity-0 cases still
agree with Mathlib's `default`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v w w' u'

namespace FirstOrder

namespace Language

variable {L : Language.{u, v}}
variable {M : Type w} [L.Structure M]
variable {α : Type u'} {n : ℕ}

open FirstOrder Structure Fin

namespace BoundedFormulaω

/-- Realization of a bounded Lω₁ω formula, as a qualified name.
`Mathlib`'s `BoundedFormulaInf.Realize` is the definition; this alias is `@[reducible]` and
reproduces the project's historical argument order `L M inst α n φ v xs`. -/
abbrev Realize (φ : L.BoundedFormulaω α n) (v : α → M) (xs : Fin n → M) : Prop :=
  BoundedFormulaInf.Realize φ v xs

variable {v : α → M} {xs : Fin n → M}

/-! ### Primitive connectives

Mathlib states each of these with implicit arguments; the project's consumers supply them
explicitly (`realize_rel R ts`, `realize_imp φ ψ`, …), so the wrappers keep that convention. -/

@[simp]
theorem realize_falsum : (falsum : L.BoundedFormulaω α n).Realize v xs ↔ False :=
  BoundedFormulaInf.realize_falsum

@[simp]
theorem realize_bot : (⊥ : L.BoundedFormulaω α n).Realize v xs ↔ False :=
  BoundedFormulaInf.realize_bot

@[simp]
theorem realize_equal (t₁ t₂ : L.Term (α ⊕ Fin n)) :
    (equal t₁ t₂ : L.BoundedFormulaω α n).Realize v xs ↔
      t₁.realize (Sum.elim v xs) = t₂.realize (Sum.elim v xs) :=
  BoundedFormulaInf.realize_equal

@[simp]
theorem realize_rel {l : ℕ} (R : L.Relations l) (ts : Fin l → L.Term (α ⊕ Fin n)) :
    (rel R ts : L.BoundedFormulaω α n).Realize v xs ↔
      RelMap R fun i => (ts i).realize (Sum.elim v xs) :=
  BoundedFormulaInf.realize_rel

@[simp]
theorem realize_imp (φ ψ : L.BoundedFormulaω α n) :
    (imp φ ψ).Realize v xs ↔ (φ.Realize v xs → ψ.Realize v xs) :=
  BoundedFormulaInf.realize_imp

@[simp]
theorem realize_all (φ : L.BoundedFormulaω α (n + 1)) :
    (all φ).Realize v xs ↔ ∀ x : M, φ.Realize v (snoc xs x) :=
  BoundedFormulaInf.realize_all

@[simp]
theorem realize_iSup (φs : ℕ → L.BoundedFormulaω α n) :
    (iSup φs).Realize v xs ↔ ∃ i, (φs i).Realize v xs :=
  BoundedFormulaInf.realize_iSup

@[simp]
theorem realize_iInf (φs : ℕ → L.BoundedFormulaω α n) :
    (iInf φs).Realize v xs ↔ ∀ i, (φs i).Realize v xs :=
  BoundedFormulaInf.realize_iInf

@[simp]
theorem realize_top : (⊤ : L.BoundedFormulaω α n).Realize v xs ↔ True :=
  BoundedFormulaInf.realize_top

@[simp]
theorem realize_not (φ : L.BoundedFormulaω α n) :
    φ.not.Realize v xs ↔ ¬φ.Realize v xs :=
  BoundedFormulaInf.realize_not

@[simp]
theorem realize_ex (φ : L.BoundedFormulaω α (n + 1)) :
    φ.ex.Realize v xs ↔ ∃ x : M, φ.Realize v (snoc xs x) :=
  BoundedFormulaInf.realize_ex

/-! ### Connectives the project owns -/

@[simp]
theorem realize_and (φ ψ : L.BoundedFormulaω α n) :
    (φ.and ψ).Realize v xs ↔ φ.Realize v xs ∧ ψ.Realize v xs := by
  simp only [BoundedFormulaω.and, realize_not, realize_imp]
  tauto

@[simp]
theorem realize_inf (φ ψ : L.BoundedFormulaω α n) :
    (φ ⊓ ψ).Realize v xs ↔ φ.Realize v xs ∧ ψ.Realize v xs :=
  realize_and φ ψ

@[simp]
theorem realize_or (φ ψ : L.BoundedFormulaω α n) :
    (φ.or ψ).Realize v xs ↔ φ.Realize v xs ∨ ψ.Realize v xs := by
  simp only [BoundedFormulaω.or, realize_not, realize_imp]
  tauto

@[simp]
theorem realize_sup (φ ψ : L.BoundedFormulaω α n) :
    (φ ⊔ ψ).Realize v xs ↔ φ.Realize v xs ∨ ψ.Realize v xs :=
  realize_or φ ψ

@[simp]
theorem realize_iff (φ ψ : L.BoundedFormulaω α n) :
    (φ.iff ψ).Realize v xs ↔ (φ.Realize v xs ↔ ψ.Realize v xs) := by
  simp only [BoundedFormulaω.iff, realize_inf, realize_imp, iff_def]

@[simp]
theorem realize_einf {ι : Type*} [Encodable ι] (φs : ι → L.BoundedFormulaω α n) :
    (einf φs).Realize v xs ↔ ∀ i, (φs i).Realize v xs := by
  simp only [einf, realize_iInf]
  constructor
  · intro h i
    simpa only [Encodable.encodek] using h (Encodable.encode i)
  · intro h k
    cases hd : Encodable.decode (α := ι) k with
    | none => simp only [realize_top]
    | some i => exact h i

@[simp]
theorem realize_esup {ι : Type*} [Encodable ι] (φs : ι → L.BoundedFormulaω α n) :
    (esup φs).Realize v xs ↔ ∃ i, (φs i).Realize v xs := by
  simp only [esup, realize_iSup]
  constructor
  · rintro ⟨k, hk⟩
    cases hd : Encodable.decode (α := ι) k with
    | none => simp only [hd, realize_bot] at hk
    | some i =>
      exact ⟨i, by simpa only [hd] using hk⟩
  · rintro ⟨i, hi⟩
    use Encodable.encode i
    simp only [Encodable.encodek, hi]

/-- Realization of `einfWith`: the supplied encoding does not affect the semantics. -/
@[simp] theorem realize_einfWith {ι : Type*} (e : Encodable ι) (φs : ι → L.BoundedFormulaω α n) :
    (einfWith e φs).Realize v xs ↔ ∀ i, (φs i).Realize v xs :=
  @realize_einf L M _ α n v xs ι e φs

/-- Realization of `esupWith`. -/
@[simp] theorem realize_esupWith {ι : Type*} (e : Encodable ι) (φs : ι → L.BoundedFormulaω α n) :
    (esupWith e φs).Realize v xs ↔ ∃ i, (φs i).Realize v xs :=
  @realize_esup L M _ α n v xs ι e φs

end BoundedFormulaω

/-! ### Atomic formulas along embeddings

An embedding preserves and reflects atomic formulas: realizing one at the image valuations
`⇑f ∘ v`, `⇑f ∘ xs` is the same as realizing it at `v`, `xs`. These are the base cases of every
induction that transports realization along an embedding. -/

namespace Embedding

variable {N : Type w'} [L.Structure N] (f : M ↪[L] N) {v : α → M} {xs : Fin n → M}

/-- An embedding preserves and reflects the atomic formula `t₁ = t₂`. -/
theorem realize_equal_comp (t₁ t₂ : L.Term (α ⊕ Fin n)) :
    (BoundedFormulaω.equal t₁ t₂).Realize (⇑f ∘ v) (⇑f ∘ xs) ↔
      (BoundedFormulaω.equal t₁ t₂).Realize v xs := by
  simp only [BoundedFormulaω.realize_equal, ← Sum.comp_elim, HomClass.realize_term]
  exact f.injective.eq_iff

/-- An embedding preserves and reflects the atomic formula `R ts`. -/
theorem realize_rel_comp {l : ℕ} (R : L.Relations l) (ts : Fin l → L.Term (α ⊕ Fin n)) :
    (BoundedFormulaω.rel R ts).Realize (⇑f ∘ v) (⇑f ∘ xs) ↔
      (BoundedFormulaω.rel R ts).Realize v xs := by
  simp only [BoundedFormulaω.realize_rel, ← Sum.comp_elim, HomClass.realize_term]
  exact f.map_rel R _

end Embedding

/-! ### Isomorphism invariance of realization -/

-- The explicit list `.{u_1}`, with `u, v, w` declared at the top of this file, pins the universe
-- parameters to `[u, v, w, u_1]`: the order this theorem had in `Lomega1omega/Theory.lean`.
/-- Realization of Lω₁ω formulas is preserved by language isomorphisms.

Given an isomorphism `e : M ≃[L] N`, a formula realized in M with variable assignments
`v` and `xs` is also realized in N with the transported assignments `e ∘ v` and `e ∘ xs`. -/
theorem BoundedFormulaω.realize_equiv.{u_1} {M N : Type w} [L.Structure M] [L.Structure N]
    (e : M ≃[L] N) {α : Type u_1} {n : ℕ} (φ : L.BoundedFormulaω α n)
    (v : α → M) (xs : Fin n → M) :
    φ.Realize v xs ↔ φ.Realize (e ∘ v) (e ∘ xs) := by
  induction φ with
  | falsum => simp only [BoundedFormulaInf.realize_falsum]
  | equal t₁ t₂ => exact (e.toEmbedding.realize_equal_comp t₁ t₂).symm
  | rel R ts => exact (e.toEmbedding.realize_rel_comp R ts).symm
  | imp φ ψ ihφ ihψ =>
    simp only [BoundedFormulaInf.Realize]
    exact Iff.imp (ihφ xs) (ihψ xs)
  | all φ ih =>
    simp only [BoundedFormulaInf.Realize]
    constructor
    · intro h y
      have h1 := (ih (Fin.snoc xs (e.symm y))).mp (h (e.symm y))
      rwa [Fin.comp_snoc, e.apply_symm_apply] at h1
    · intro h x
      have h1 := h (e x)
      rw [← Fin.comp_snoc] at h1
      exact (ih (Fin.snoc xs x)).mpr h1
  | iSup φs ih =>
    simp only [BoundedFormulaInf.Realize]
    exact exists_congr fun i => ih i xs
  | iInf φs ih =>
    simp only [BoundedFormulaInf.Realize]
    exact forall_congr' fun i => ih i xs

namespace Formulaω

/-- Realization of an Lω₁ω formula, as a qualified name. Mathlib's `FormulaInf.Realize` is the
definition; it fills the arity-0 valuation with `default`, which is definitionally the project's
historical `Fin.elim0` (gated below). -/
abbrev Realize (φ : L.Formulaω α) (v : α → M) : Prop :=
  FormulaInf.Realize φ v

variable {φ : L.Formulaω α} {v : α → M}

/-- The level-crossing lemma: formula realization *is* bounded-formula realization at the empty
tuple.

`FormulaInf.Realize` is a plain definition upstream, not a reducible abbreviation (matching the
finitary `Formula.Realize`), so neither `rw` nor `simp` can see a `BoundedFormulaω` realization
lemma through it. Supply this lemma explicitly — `simp only [Formulaω.realize_def, realize_not]` —
in place of unfolding `Formulaω.Realize`, which lands on the opaque `FormulaInf.Realize` and makes
every bounded-formula lemma inapplicable. Deliberately not `@[simp]`: the formula-level lemmas
below are the normal interface, and this escape hatch should be visible where it is used. -/
theorem realize_def (φ : L.Formulaω α) (v : α → M) :
    Realize φ v ↔ BoundedFormulaω.Realize φ v Fin.elim0 := Iff.rfl

@[simp]
theorem realize_not : Realize φ.not v ↔ ¬Realize φ v := BoundedFormulaω.realize_not φ

@[simp]
theorem realize_bot : Realize (⊥ : L.Formulaω α) v ↔ False := BoundedFormulaω.realize_bot

@[simp]
theorem realize_top : Realize (⊤ : L.Formulaω α) v ↔ True := BoundedFormulaω.realize_top

@[simp]
theorem realize_imp (φ ψ : L.Formulaω α) :
    Realize (φ.imp ψ) v ↔ (Realize φ v → Realize ψ v) := BoundedFormulaω.realize_imp φ ψ

@[simp]
theorem realize_inf (φ ψ : L.Formulaω α) :
    Realize (φ ⊓ ψ) v ↔ Realize φ v ∧ Realize ψ v := BoundedFormulaω.realize_inf φ ψ

@[simp]
theorem realize_sup (φ ψ : L.Formulaω α) :
    Realize (φ ⊔ ψ) v ↔ Realize φ v ∨ Realize ψ v := BoundedFormulaω.realize_sup φ ψ

@[simp]
theorem realize_einf {ι : Type*} [Encodable ι] (φs : ι → L.Formulaω α) :
    Realize (BoundedFormulaω.einf φs) v ↔ ∀ i, Realize (φs i) v := BoundedFormulaω.realize_einf φs

@[simp]
theorem realize_esup {ι : Type*} [Encodable ι] (φs : ι → L.Formulaω α) :
    Realize (BoundedFormulaω.esup φs) v ↔ ∃ i, Realize (φs i) v := BoundedFormulaω.realize_esup φs

end Formulaω

namespace Sentenceω

/-- Truth of an Lω₁ω sentence in a structure, as a qualified name. Mathlib's
`SentenceInf.Realize` is the definition. -/
abbrev Realize (φ : L.Sentenceω) (M : Type w) [L.Structure M] : Prop :=
  SentenceInf.Realize φ M

/-- The level-crossing lemma: sentence truth *is* bounded-formula realization at the empty
valuation and the empty tuple. See `Formulaω.realize_def` for why this is needed and why it is
not a `simp` lemma. -/
theorem realize_def (φ : L.Sentenceω) (M : Type w) [L.Structure M] :
    Realize φ M ↔ BoundedFormulaω.Realize φ (Empty.elim : Empty → M) Fin.elim0 := Iff.rfl

/-- Notation for a structure satisfying a sentence. -/
scoped notation:51 M " ⊨ω " φ:51 => Sentenceω.Realize φ M

end Sentenceω

/-! ## Facade semantics gates

Each must close by `Iff.rfl` — no `change`, no rewriting, no explicit cast. That is what
certifies that the qualified ω names *are* Mathlib's semantics rather than a parallel copy of
it, and that the arity-0 spellings the project has used throughout (`Fin.elim0`, `Empty.elim`)
still agree with Mathlib's `default`. -/

section Gates

variable {v : α → M} {xs : Fin n → M}

/-- The bounded alias is Mathlib's realization. -/
example (φ : L.BoundedFormulaω α n) :
    BoundedFormulaω.Realize φ v xs ↔ BoundedFormulaInf.Realize φ v xs := Iff.rfl

/-- The formula alias is Mathlib's realization. -/
example (φ : L.Formulaω α) : Formulaω.Realize φ v ↔ FormulaInf.Realize φ v := Iff.rfl

/-- The sentence alias is Mathlib's realization. -/
example (φ : L.Sentenceω) : Sentenceω.Realize φ M ↔ SentenceInf.Realize φ M := Iff.rfl

/-- Dot-notation, which resolves through the head symbol `BoundedFormulaInf`, agrees with the
qualified alias. -/
example (φ : L.BoundedFormulaω α n) : φ.Realize v xs ↔ BoundedFormulaω.Realize φ v xs := Iff.rfl

/-- The historical arity-0 spelling: Mathlib's `default : Fin 0 → M` is `Fin.elim0`. -/
example (φ : L.Formulaω α) :
    Formulaω.Realize φ v ↔ BoundedFormulaω.Realize φ v Fin.elim0 := Iff.rfl

/-- The historical sentence spelling, on which many `show` steps in the tower depend. -/
example (φ : L.Sentenceω) :
    Sentenceω.Realize φ M ↔
      BoundedFormulaω.Realize φ (Empty.elim : Empty → M) Fin.elim0 := Iff.rfl

/-- The `@`-applied argument order used by 40-odd consumer sites is unchanged:
`L`, `M`, the instance, `α`, `n`, then the formula and both valuations. -/
example (inst : L.Structure M) (φ : L.BoundedFormulaω α n) (v : α → M) (xs : Fin n → M) :
    @BoundedFormulaω.Realize L M inst α n φ v xs ↔
      @BoundedFormulaInf.Realize L ℕ α M inst n φ v xs := Iff.rfl

end Gates

end Language

end FirstOrder

end

end _Consolidated_002

-- Source: InfinitaryLogic.Lomega1omega.FiniteQuantification
section _Consolidated_003

/-!
# Finite quantifier blocks for Lω₁ω formulas

Finite blocks of existential and universal quantifiers over the last `k` bound variables,
with their realization semantics in `Fin.append` form.

## Main Definitions

- `FirstOrder.Language.BoundedFormulaω.existsBlock`: quantify the last `k` bound variables
  existentially, by iterating `ex`.
- `FirstOrder.Language.BoundedFormulaω.forallBlock`: the universal analogue, iterating `all`.

## Main Results

- `realize_existsBlock`: `(existsBlock φ).Realize v xs ↔ ∃ ys : Fin k → M,
  φ.Realize v (Fin.append xs ys)` — the first `n` coordinates remain the ambient bound
  environment and the last `k` coordinates are the block's witnesses.
- `realize_forallBlock`: the universal analogue.

## Implementation Notes

The environment in the realization lemmas is the plain `Fin.append xs ys` (well-typed since
`Fin (n + k)` is the formula's bound-variable index); the successor step is the standard
`Fin.snoc (Fin.append xs ys) y = Fin.append xs (Fin.snoc ys y)` exchange. This is reusable
syntax infrastructure independent of any particular application.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v w u'

namespace FirstOrder

namespace Language

variable {L : Language.{u, v}}
variable {M : Type w} [L.Structure M]
variable {α : Type u'} {n : ℕ}

namespace BoundedFormulaω

/-- Existentially quantify the last `k` bound variables of a formula, by iterating `ex`. -/
def existsBlock : ∀ {k : ℕ}, L.BoundedFormulaω α (n + k) → L.BoundedFormulaω α n
  | 0, φ => φ
  | _ + 1, φ => existsBlock φ.ex

/-- Universally quantify the last `k` bound variables of a formula, by iterating `all`. -/
def forallBlock : ∀ {k : ℕ}, L.BoundedFormulaω α (n + k) → L.BoundedFormulaω α n
  | 0, φ => φ
  | _ + 1, φ => forallBlock φ.all

/-- Appending an empty tuple is the identity. -/
private theorem append_fin_zero {γ : Type*} (xs : Fin n → γ) (ys : Fin 0 → γ) :
    Fin.append xs ys = xs :=
  funext fun i => Fin.append_left xs ys i

/-- `Fin.snoc` distributes into `Fin.append` on the right component. -/
private theorem snoc_append_eq_append_snoc {γ : Type*} {k : ℕ}
    (xs : Fin n → γ) (ys : Fin k → γ) (y : γ) :
    Fin.snoc (Fin.append xs ys) y = Fin.append xs (Fin.snoc ys y) :=
  (Fin.append_snoc xs ys y).symm

variable {v : α → M} {xs : Fin n → M}

/-- Realization of a finite existential block: witnesses for the last `k` bound variables,
in `Fin.append` form. -/
theorem realize_existsBlock :
    ∀ {k : ℕ} (φ : L.BoundedFormulaω α (n + k)),
      (existsBlock φ).Realize v xs ↔ ∃ ys : Fin k → M, φ.Realize v (Fin.append xs ys)
  | 0, φ => by
    show φ.Realize v xs ↔ _
    constructor
    · exact fun h => ⟨Fin.elim0, by rwa [append_fin_zero]⟩
    · rintro ⟨ys, hy⟩
      rwa [append_fin_zero] at hy
  | k + 1, φ => by
    show (existsBlock φ.ex).Realize v xs ↔ _
    rw [realize_existsBlock φ.ex]
    constructor
    · rintro ⟨ys, hy⟩
      rw [realize_ex] at hy
      obtain ⟨y, hy⟩ := hy
      rw [snoc_append_eq_append_snoc] at hy
      exact ⟨Fin.snoc ys y, hy⟩
    · rintro ⟨zs, hz⟩
      refine ⟨Fin.init zs, (realize_ex _).mpr ⟨zs (Fin.last k), ?_⟩⟩
      rwa [snoc_append_eq_append_snoc, Fin.snoc_init_self]

/-- Realization of a finite universal block: all values of the last `k` bound variables,
in `Fin.append` form. -/
theorem realize_forallBlock :
    ∀ {k : ℕ} (φ : L.BoundedFormulaω α (n + k)),
      (forallBlock φ).Realize v xs ↔ ∀ ys : Fin k → M, φ.Realize v (Fin.append xs ys)
  | 0, φ => by
    show φ.Realize v xs ↔ _
    constructor
    · intro h ys
      rwa [append_fin_zero]
    · intro h
      have := h Fin.elim0
      rwa [append_fin_zero] at this
  | k + 1, φ => by
    show (forallBlock φ.all).Realize v xs ↔ _
    rw [realize_forallBlock φ.all]
    constructor
    · intro h zs
      have hz := (realize_all φ).mp (h (Fin.init zs)) (zs (Fin.last k))
      rwa [snoc_append_eq_append_snoc, Fin.snoc_init_self] at hz
    · intro h ys
      rw [realize_all]
      intro y
      rw [snoc_append_eq_append_snoc]
      exact h (Fin.snoc ys y)

end BoundedFormulaω

end Language

end FirstOrder

end

end _Consolidated_003

-- Source: InfinitaryLogic.Lomega1omega.Fragment
section _Consolidated_004

/-!
# Fragments of `L_{ω₁ω}`

The foundational fragment interface of issue #13, per the frozen audit
(`docs/fragments-audit.md`): a fragment is an arity-indexed set of formulas over `Empty` free
variables (parameters enter semantically, through tuples), closed under CONSTRUCTOR COMPONENTS
only — the direction every induction (A-elementarity, Tarski–Vaught, Löwenheim–Skolem, chain
unions) consumes. Deliberately absent, per the audit: atomic-formula membership (would force
countable fragments to have countable languages), formation closure under countable
connectives (destroys countability), syntactic substitution closure (subsumed by semantic
parameters), and formal-negation closure (an NNF concern, #14).

This is therefore **not** a fragment in the sense of Gao, *Invariant Descriptive Set Theory*
(CRC Press, 2009), Definition 11.2.3, which contains the first-order formulas and is closed
under Boolean operations, quantification and changes of variables.  Results stated for such
fragments — the fragment logic topology of Gao's Theorem 11.4.1, for instance — do not apply
to a component-closed `Fragment` unless those closure hypotheses are supplied separately.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder

namespace Language

variable {L : Language.{u, v}}

/-- **A fragment**: an arity-indexed set of `L_{ω₁ω}`-formulas closed under constructor
components. -/
structure Fragment (L : Language.{u, v}) where
  /-- The member formulas, tagged by arity. -/
  toSet : Set (Σ n, L.BoundedFormulaω Empty n)
  /-- Component closure: the antecedent of a member implication. -/
  imp_left_mem : ∀ {n : ℕ} {φ ψ : L.BoundedFormulaω Empty n},
    (⟨n, φ.imp ψ⟩ : Σ n, L.BoundedFormulaω Empty n) ∈ toSet → ⟨n, φ⟩ ∈ toSet
  /-- Component closure: the consequent of a member implication. -/
  imp_right_mem : ∀ {n : ℕ} {φ ψ : L.BoundedFormulaω Empty n},
    (⟨n, φ.imp ψ⟩ : Σ n, L.BoundedFormulaω Empty n) ∈ toSet → ⟨n, ψ⟩ ∈ toSet
  /-- Component closure: the body of a member universal. -/
  all_mem : ∀ {n : ℕ} {φ : L.BoundedFormulaω Empty (n + 1)},
    (⟨n, φ.all⟩ : Σ n, L.BoundedFormulaω Empty n) ∈ toSet → ⟨n + 1, φ⟩ ∈ toSet
  /-- Component closure: every component of a member countable conjunction. -/
  iInf_mem : ∀ {n : ℕ} {φs : ℕ → L.BoundedFormulaω Empty n},
    (⟨n, BoundedFormulaω.iInf φs⟩ : Σ n, L.BoundedFormulaω Empty n) ∈ toSet →
      ∀ k, ⟨n, φs k⟩ ∈ toSet
  /-- Component closure: every component of a member countable disjunction. -/
  iSup_mem : ∀ {n : ℕ} {φs : ℕ → L.BoundedFormulaω Empty n},
    (⟨n, BoundedFormulaω.iSup φs⟩ : Σ n, L.BoundedFormulaω Empty n) ∈ toSet →
      ∀ k, ⟨n, φs k⟩ ∈ toSet

namespace Fragment

instance : Membership (Σ n, L.BoundedFormulaω Empty n) (Fragment L) :=
  ⟨fun A p => p ∈ A.toSet⟩

theorem mem_def {A : Fragment L} {p : Σ n, L.BoundedFormulaω Empty n} :
    p ∈ A ↔ p ∈ A.toSet :=
  Iff.rfl

/-- The full fragment: every formula. -/
def top : Fragment L where
  toSet := Set.univ
  imp_left_mem _ := Set.mem_univ _
  imp_right_mem _ := Set.mem_univ _
  all_mem _ := Set.mem_univ _
  iInf_mem _ _ := Set.mem_univ _
  iSup_mem _ _ := Set.mem_univ _

/-- Fragments are closed under intersection. -/
def inter (A B : Fragment L) : Fragment L where
  toSet := A.toSet ∩ B.toSet
  imp_left_mem h := ⟨A.imp_left_mem h.1, B.imp_left_mem h.2⟩
  imp_right_mem h := ⟨A.imp_right_mem h.1, B.imp_right_mem h.2⟩
  all_mem h := ⟨A.all_mem h.1, B.all_mem h.2⟩
  iInf_mem h k := ⟨A.iInf_mem h.1 k, B.iInf_mem h.2 k⟩
  iSup_mem h k := ⟨A.iSup_mem h.1 k, B.iSup_mem h.2 k⟩

/-! ## Generated fragments -/

/-- The component-closure of a set of formulas, as an inductive reachability predicate. -/
inductive GeneratedFrom (S : Set (Σ n, L.BoundedFormulaω Empty n)) :
    (Σ n, L.BoundedFormulaω Empty n) → Prop
  | base {p} (h : p ∈ S) : GeneratedFrom S p
  | imp_left {n : ℕ} {φ ψ : L.BoundedFormulaω Empty n} :
      GeneratedFrom S ⟨n, φ.imp ψ⟩ → GeneratedFrom S ⟨n, φ⟩
  | imp_right {n : ℕ} {φ ψ : L.BoundedFormulaω Empty n} :
      GeneratedFrom S ⟨n, φ.imp ψ⟩ → GeneratedFrom S ⟨n, ψ⟩
  | all_body {n : ℕ} {φ : L.BoundedFormulaω Empty (n + 1)} :
      GeneratedFrom S ⟨n, φ.all⟩ → GeneratedFrom S ⟨n + 1, φ⟩
  | iInf_comp {n : ℕ} {φs : ℕ → L.BoundedFormulaω Empty n} (k : ℕ) :
      GeneratedFrom S ⟨n, BoundedFormulaω.iInf φs⟩ → GeneratedFrom S ⟨n, φs k⟩
  | iSup_comp {n : ℕ} {φs : ℕ → L.BoundedFormulaω Empty n} (k : ℕ) :
      GeneratedFrom S ⟨n, BoundedFormulaω.iSup φs⟩ → GeneratedFrom S ⟨n, φs k⟩

/-- **The generated fragment**: the smallest fragment containing `S`. -/
def generated (S : Set (Σ n, L.BoundedFormulaω Empty n)) : Fragment L where
  toSet := {p | GeneratedFrom S p}
  imp_left_mem h := .imp_left h
  imp_right_mem h := .imp_right h
  all_mem h := .all_body h
  iInf_mem h k := .iInf_comp k h
  iSup_mem h k := .iSup_comp k h

theorem subset_generated (S : Set (Σ n, L.BoundedFormulaω Empty n)) :
    S ⊆ (generated S).toSet := fun _ h => .base h

/-! ### Set and order API

Minimal by design: `SetLike`, extensionality, and the order the `generated`/`inter`/`top`
constructions already induce.  **Not** a complete lattice — no consumer needs arbitrary suprema, and
a speculative one would have to justify closure of unions, which fails. -/

instance : SetLike (Fragment L) (Σ n, L.BoundedFormulaω Empty n) where
  coe A := A.toSet
  coe_injective := by
    rintro ⟨s, _, _, _, _, _⟩ ⟨t, _, _, _, _, _⟩ h
    congr

@[ext] theorem ext {A B : Fragment L} (h : ∀ p, p ∈ A ↔ p ∈ B) : A = B := SetLike.ext h

@[simp] theorem coe_toSet (A : Fragment L) : ((A
    : Set (Σ n, L.BoundedFormulaω Empty n))) = A.toSet :=
  rfl

instance : LE (Fragment L) := ⟨fun A B => A.toSet ⊆ B.toSet⟩

theorem le_def {A B : Fragment L} : A ≤ B ↔ ∀ p, p ∈ A → p ∈ B := Iff.rfl

instance : Top (Fragment L) := ⟨top⟩

@[simp] theorem mem_top (p : Σ n, L.BoundedFormulaω Empty n) : p ∈ (⊤ : Fragment L) :=
  Set.mem_univ p

instance : Min (Fragment L) := ⟨inter⟩

@[simp] theorem mem_inf {A B : Fragment L} {p : Σ n, L.BoundedFormulaω Empty n} :
    p ∈ A ⊓ B ↔ p ∈ A ∧ p ∈ B := Iff.rfl

/-- The generated fragment is the smallest one containing `S`. -/
theorem generated_le {S : Set (Σ n, L.BoundedFormulaω Empty n)} {A : Fragment L}
    (hSA : S ⊆ A.toSet) : (generated S).toSet ⊆ A.toSet := by
  intro p hp
  induction hp with
  | base h => exact hSA h
  | imp_left _ ih => exact A.imp_left_mem ih
  | imp_right _ ih => exact A.imp_right_mem ih
  | all_body _ ih => exact A.all_mem ih
  | iInf_comp k _ ih => exact A.iInf_mem ih k
  | iSup_comp k _ ih => exact A.iSup_mem ih k

/-- **The Galois-style characterization**: `generated` is left adjoint to the forgetful map to sets.
This is the form consumers want — it replaces `subset_generated`/`generated_le` pairs at call
sites. -/
theorem generated_le_iff {S : Set (Σ n, L.BoundedFormulaω Empty n)} {A : Fragment L} :
    generated S ≤ A ↔ S ⊆ A :=
  ⟨fun h _ hp => h (subset_generated S hp), fun h _ hp => generated_le h hp⟩

/-! ### Countability of generated fragments: the component-path encoding -/

/-- One component step, coded by a pair (tag, index). -/
def componentStep : (Σ n, L.BoundedFormulaω Empty n) → ℕ × ℕ →
    Option (Σ n, L.BoundedFormulaω Empty n)
  | ⟨n, .imp φ _⟩, (0, _) => some ⟨n, φ⟩
  | ⟨n, .imp _ ψ⟩, (1, _) => some ⟨n, ψ⟩
  | ⟨n, .all φ⟩, (2, _) => some ⟨n + 1, φ⟩
  | ⟨n, .iInf φs⟩, (3, k) => some ⟨n, φs k⟩
  | ⟨n, .iSup φs⟩, (4, k) => some ⟨n, φs k⟩
  | _, _ => none

/-- Iterated component steps along a list of codes. -/
def componentPath (p : Σ n, L.BoundedFormulaω Empty n) :
    List (ℕ × ℕ) → Option (Σ n, L.BoundedFormulaω Empty n)
  | [] => some p
  | c :: l => (componentStep p c).bind (componentPath · l)

theorem componentPath_append (p : Σ n, L.BoundedFormulaω Empty n) (l₁ l₂ : List (ℕ × ℕ)) :
    componentPath p (l₁ ++ l₂) = (componentPath p l₁).bind (componentPath · l₂) := by
  induction l₁ generalizing p with
  | nil => rfl
  | cons c l ih =>
    show (componentStep p c).bind (componentPath · (l ++ l₂))
      = ((componentStep p c).bind (componentPath · l)).bind (componentPath · l₂)
    cases componentStep p c with
    | none => rfl
    | some q => exact ih q

/-- A single step lands inside the generated set. -/
theorem GeneratedFrom.of_componentStep {S : Set (Σ n, L.BoundedFormulaω Empty n)}
    {q p : Σ n, L.BoundedFormulaω Empty n} {c : ℕ × ℕ}
    (hq : GeneratedFrom S q) (h : componentStep q c = some p) : GeneratedFrom S p := by
  unfold componentStep at h
  split at h
  · exact Option.some_injective _ h ▸ hq.imp_left
  · exact Option.some_injective _ h ▸ hq.imp_right
  · exact Option.some_injective _ h ▸ hq.all_body
  · exact Option.some_injective _ h ▸ hq.iInf_comp _
  · exact Option.some_injective _ h ▸ hq.iSup_comp _
  · simp only [reduceCtorEq] at h

/-- **The path characterization**: the generated fragment is exactly what is reachable from
`S` by finitely many coded component steps. -/
theorem generatedFrom_iff_path {S : Set (Σ n, L.BoundedFormulaω Empty n)}
    {p : Σ n, L.BoundedFormulaω Empty n} :
    GeneratedFrom S p ↔ ∃ s ∈ S, ∃ l : List (ℕ × ℕ), componentPath s l = some p := by
  constructor
  · intro hp
    induction hp with
    | base h => exact ⟨_, h, [], rfl⟩
    | @imp_left n φ ψ _ ih =>
      obtain ⟨s, hs, l, hl⟩ := ih
      exact ⟨s, hs, l ++ [(0, 0)], by rw [componentPath_append, hl]; rfl⟩
    | @imp_right n φ ψ _ ih =>
      obtain ⟨s, hs, l, hl⟩ := ih
      exact ⟨s, hs, l ++ [(1, 0)], by rw [componentPath_append, hl]; rfl⟩
    | @all_body n φ _ ih =>
      obtain ⟨s, hs, l, hl⟩ := ih
      exact ⟨s, hs, l ++ [(2, 0)], by rw [componentPath_append, hl]; rfl⟩
    | @iInf_comp n φs k _ ih =>
      obtain ⟨s, hs, l, hl⟩ := ih
      exact ⟨s, hs, l ++ [(3, k)], by rw [componentPath_append, hl]; rfl⟩
    | @iSup_comp n φs k _ ih =>
      obtain ⟨s, hs, l, hl⟩ := ih
      exact ⟨s, hs, l ++ [(4, k)], by rw [componentPath_append, hl]; rfl⟩
  · rintro ⟨s, hs, l, hl⟩
    have hgen : ∀ (l : List (ℕ × ℕ)) (q : Σ n, L.BoundedFormulaω Empty n),
        GeneratedFrom S q → componentPath q l = some p → GeneratedFrom S p := by
      intro l
      induction l with
      | nil => exact fun q hq hl => Option.some_injective _ hl ▸ hq
      | cons c l ih =>
        intro q hq hl
        show GeneratedFrom S p
        rw [show componentPath q (c :: l) = (componentStep q c).bind (componentPath · l)
          from rfl] at hl
        cases hstep : componentStep q c with
        | none => rw [hstep] at hl; exact absurd hl (by simp)
        | some r =>
          rw [hstep] at hl
          exact ih r (hq.of_componentStep hstep) hl
    exact hgen l s (.base hs) hl

/-- **Countability**: the fragment generated by a countable set is countable. -/
theorem generated_countable {S : Set (Σ n, L.BoundedFormulaω Empty n)}
    (hS : S.Countable) : (generated S).toSet.Countable := by
  have hchar : (generated S).toSet
      = ⋃ s ∈ S, Option.some ⁻¹' Set.range (fun l : List (ℕ × ℕ) => componentPath s l) := by
    ext p
    simp only [Set.mem_iUnion, Set.mem_preimage, Set.mem_range]
    exact generatedFrom_iff_path.trans (by
      constructor
      · rintro ⟨s, hs, l, hl⟩; exact ⟨s, hs, l, hl⟩
      · rintro ⟨s, hs, l, hl⟩; exact ⟨s, hs, l, hl⟩)
  rw [hchar]
  exact Set.Countable.biUnion hS fun s _ =>
    (Set.countable_range _).preimage (Option.some_injective _)

/-- The generated fragment of a single sentence — countable, no hypotheses. -/
def generatedSentence (φ : L.Sentenceω) : Fragment L :=
  generated {⟨0, φ⟩}

theorem generatedSentence_countable (φ : L.Sentenceω) :
    (generatedSentence φ).toSet.Countable :=
  generated_countable (Set.countable_singleton _)

theorem mem_generatedSentence (φ : L.Sentenceω) :
    (⟨0, φ⟩ : Σ n, L.BoundedFormulaω Empty n) ∈ (generatedSentence φ).toSet :=
  subset_generated _ rfl

/-- The generated fragment of a COUNTABLE theory (the sentence case is automatic; theory
countability is an assumption, per the audit). -/
def generatedTheory (T : Set L.Sentenceω) : Fragment L :=
  generated ((fun φ => (⟨0, φ⟩ : Σ n, L.BoundedFormulaω Empty n)) '' T)

theorem generatedTheory_countable {T : Set L.Sentenceω} (hT : T.Countable) :
    (generatedTheory T).toSet.Countable :=
  generated_countable (hT.image _)

theorem mem_generatedTheory {T : Set L.Sentenceω} {φ : L.Sentenceω} (h : φ ∈ T) :
    (⟨0, φ⟩ : Σ n, L.BoundedFormulaω Empty n) ∈ (generatedTheory T).toSet :=
  subset_generated _ ⟨φ, h, rfl⟩

end Fragment

end Language

end FirstOrder

end

end _Consolidated_004

-- Source: InfinitaryLogic.Lomega1omega.Operations
section _Consolidated_005

/-!
# Operations on Lω₁ω Formulas

This file defines operations on Lω₁ω formulas including relabeling, casting, and substitution.

## Main Definitions

- `BoundedFormulaω.relabel`: Relabels free variables.
- `BoundedFormulaω.castLE`: Increases the number of bound variables.
- `BoundedFormulaω.subst`: Substitutes terms for free variables.
- `BoundedFormula.toLω`: Embeds first-order formulas into Lω₁ω.

## Implementation Notes

These are the ω-facing operations, defined over `BoundedFormulaInf ℕ`. An operation that makes
sense at an arbitrary branching carrier belongs upstream on `BoundedFormulaInf`; `IndexCoding`
handles transport between carriers.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v u'

namespace FirstOrder

namespace Language

variable {L : Language.{u, v}}
variable {α β : Type u'} {n m : ℕ}

open FirstOrder Structure Fin

/-- Maps the last variable of `Fin (n+1)` to a bound variable position,
keeping the first `n` as free variables. Used for quantifying over the last position.

This function is used by `openBounds` (for the `all` case) and by `existsLastVar`/`forallLastVar`
in `Scott/Formula.lean`. -/
def insertLastBound {n : ℕ} : Fin (n + 1) → Fin n ⊕ Fin 1 :=
  fun i => if h : i.val < n then Sum.inl ⟨i.val, h⟩ else Sum.inr 0

namespace BoundedFormulaω

/-- Casts a bounded formula to one with more bound variables. -/
@[simp]
def castLE : ∀ {m n : ℕ} (_h : m ≤ n), L.BoundedFormulaω α m → L.BoundedFormulaω α n
  | _, _, _, falsum => falsum
  | _, _, h, equal t₁ t₂ =>
    equal (t₁.relabel (Sum.map id (Fin.castLE h))) (t₂.relabel (Sum.map id (Fin.castLE h)))
  | _, _, h, rel R ts => rel R (fun i => (ts i).relabel (Sum.map id (Fin.castLE h)))
  | _, _, h, imp φ ψ => (φ.castLE h).imp (ψ.castLE h)
  | _, _, h, all φ => (φ.castLE (Nat.succ_le_succ h)).all
  | _, _, h, iSup φs => iSup fun i => (φs i).castLE h
  | _, _, h, iInf φs => iInf fun i => (φs i).castLE h

/-- `castLE (le_refl n)` is the identity on formulas. -/
theorem castLE_refl : (φ : L.BoundedFormulaω α n) → φ.castLE (le_refl n) = φ := by
  intro φ
  induction φ with
  | falsum => rfl
  | @equal m t₁ t₂ =>
    simp only [castLE]
    congr 1 <;> {
      have h : Sum.map id (Fin.castLE (le_refl m)) = (id : α ⊕ Fin m → α ⊕ Fin m) := by
        funext x; cases x <;> rfl
      rw [h, Term.relabel_id]
    }
  | @rel m l R ts =>
    simp only [castLE]
    congr 1
    funext i
    have h : Sum.map id (Fin.castLE (le_refl m)) = (id : α ⊕ Fin m → α ⊕ Fin m) := by
      funext x; cases x <;> rfl
    rw [h, Term.relabel_id]
  | imp φ ψ ih_φ ih_ψ =>
    simp only [castLE, ih_φ, ih_ψ]
  | all φ ih =>
    simp only [castLE, ih]
  | iSup φs ih =>
    simp only [castLE]
    congr 1
    funext i
    exact ih i
  | iInf φs ih =>
    simp only [castLE]
    congr 1
    funext i
    exact ih i

variable {M : Type*} [L.Structure M]

/-- `castLE` over a proof of `m ≤ m` preserves semantics.
This is more general than matching on `le_refl` directly, as it works for any
proof `h : m ≤ m` regardless of how it was constructed. -/
theorem realize_castLE_of_eq {m n : ℕ} (φ : L.BoundedFormulaω α m) (h : m ≤ n) (heq : m = n)
    (v : α → M) (xs : Fin n → M) :
    (φ.castLE h).Realize v xs ↔ φ.Realize v (xs ∘ Fin.cast heq) := by
  subst heq
  have hcast : Fin.cast (Eq.refl m) = id := funext (fun i => rfl)
  simp only [hcast, Function.comp_id]
  have : h = le_refl m := rfl
  rw [this, castLE_refl]

/-- `castLE (le_refl n)` preserves semantics. -/
theorem realize_castLE_refl {n : ℕ} (φ : L.BoundedFormulaω α n)
    (v : α → M) (xs : Fin n → M) :
    (φ.castLE (le_refl n)).Realize v xs ↔ φ.Realize v xs := by
  rw [castLE_refl]

/-- `castLE` over any proof `h : n ≤ n` preserves semantics.
This handles the case where the proof term is not definitionally `le_refl`
(e.g., constructed via rewriting or other means). -/
theorem realize_castLE_self {n : ℕ} (φ : L.BoundedFormulaω α n) (h : n ≤ n)
    (v : α → M) (xs : Fin n → M) :
    (φ.castLE h).Realize v xs ↔ φ.Realize v xs :=
  realize_castLE_of_eq φ h rfl v xs

/-- A function to help relabel the variables in bounded formulas. -/
def relabelAux (g : α → β ⊕ Fin n) (k : ℕ) : α ⊕ Fin k → β ⊕ Fin (n + k) :=
  Sum.map id finSumFinEquiv ∘ Equiv.sumAssoc _ _ _ ∘ Sum.map g id

/-- Relabels a bounded formula's free variables. -/
def relabel (g : α → β ⊕ Fin n) : ∀ {k}, L.BoundedFormulaω α k → L.BoundedFormulaω β (n + k)
  | _, falsum => falsum
  | _, equal t₁ t₂ => equal (t₁.relabel (relabelAux g _)) (t₂.relabel (relabelAux g _))
  | _, rel R ts => rel R fun i => (ts i).relabel (relabelAux g _)
  | _, imp φ ψ => (φ.relabel g).imp (ψ.relabel g)
  | k, all φ => (φ.relabel g).castLE (Nat.add_right_comm n k 1 ▸ le_refl _) |>.all
  | _, iSup φs => iSup fun i => (φs i).relabel g
  | _, iInf φs => iInf fun i => (φs i).relabel g

-- Note: The general realize_relabel lemma is complex due to castLE in the all case.
-- For Scott formulas, we only need specific lemmas for existsLastVar and forallLastVar,
-- which are proved directly in Scott/Formula.lean using a more targeted approach.
-- Below we prove realize_relabel for the specific case g = Sum.inr, needed for the C7 axioms.

/-- Helper: `Sum.elim Empty.elim xs ∘ relabelAux Sum.inr k` maps free variables to the
first bound positions and shifts existing bound variables.

Concretely, for `g = Sum.inr : Fin n → Empty ⊕ Fin n`:
- `Sum.inl (i : Fin n)` maps to `xs (Fin.castAdd k i)` (free var → first n bound positions)
- `Sum.inr (j : Fin k)` maps to `xs (Fin.natAdd n j)` (bound var → shifted positions) -/
private lemma sum_elim_relabelAux_sumInr {n k : ℕ} (xs : Fin (n + k) → M) :
    Sum.elim (Empty.elim : Empty → M) xs ∘ relabelAux (Sum.inr : Fin n → Empty ⊕ Fin n) k =
    Sum.elim (xs ∘ Fin.castAdd k) (xs ∘ Fin.natAdd n) := by
  funext x
  cases x with
  | inl i =>
    simp only [Function.comp_apply, relabelAux, Sum.map_inl, Sum.elim_inl]
    simp only [Equiv.sumAssoc_apply_inl_inr, Sum.map_inr, Sum.elim_inr]
    rfl
  | inr j =>
    simp only [Function.comp_apply, relabelAux, Sum.map_inr, Sum.elim_inr]
    simp only [Equiv.sumAssoc_apply_inr, Sum.map_inr, Sum.elim_inr]
    rfl

/-- Helper: snoc distributes over castAdd/natAdd for the all case. -/
private lemma snoc_comp_castAdd_natAdd {n k : ℕ} (xs : Fin (n + k) → M) (y : M) :
    (Fin.snoc xs y ∘ Fin.castAdd (k + 1)) = (xs ∘ Fin.castAdd k) := by
  funext i
  simp only [Function.comp_apply, Fin.snoc]
  -- For i : Fin n, castAdd (k+1) i has value i.val < n ≤ n + k
  have hlt : (Fin.castAdd (k + 1) i).val < n + k := by
    have hi : i.val < n := i.is_lt
    have cast_val : (Fin.castAdd (k + 1) i).val = i.val := rfl
    simp only [cast_val]
    omega
  -- Both sides apply xs to elements with the same value
  have eq_cast : (Fin.castAdd (k + 1) i).castLT hlt = Fin.castAdd k i := by
    ext
    simp only [Fin.castAdd]
    rfl
  simp only [hlt, dite_true, eq_cast]
  rfl

private lemma snoc_comp_natAdd_succ {n k : ℕ} (xs : Fin (n + k) → M) (y : M) :
    (Fin.snoc xs y ∘ Fin.natAdd n) = Fin.snoc (xs ∘ Fin.natAdd n) y := by
  funext j
  simp only [Function.comp_apply, Fin.snoc]
  by_cases hj : j.val = k
  · -- j is the last element, so natAdd n j has value n + k
    have hj_last : j = Fin.last k := by ext; exact hj
    subst hj_last
    simp only [Fin.natAdd, Fin.last]
    -- Both sides have condition that is false (can't have n+k < n+k or k < k) so return y
    have h1_false : ¬ n + k < n + k := by omega
    have h2_false : ¬ k < k := by omega
    simp only [h1_false, h2_false, dite_false]
  · -- j is not the last element, so natAdd n j has value n + j.val < n + k
    have hjlt : j.val < k := by omega
    have h1_lt : (Fin.natAdd n j).val < n + k := by
      simp only [Fin.natAdd]
      omega
    have h2_lt : j.val < k := hjlt
    simp only [h1_lt, h2_lt, dite_true]
    rfl

/-- Realize commutes with `relabel Sum.inr`: relabeling free variables `Fin n` into
bound positions via `Sum.inr` shifts them into the first `n` bound variable slots.

For `φ : L.BoundedFormulaω (Fin n) k`:
- The relabeled formula `φ.relabel Sum.inr` has type `L.BoundedFormulaω Empty (n + k)`
- Realizing with `Empty.elim` and `xs : Fin (n + k) → M` is equivalent to
  realizing the original formula with `xs ∘ Fin.castAdd k` for free variables
  and `xs ∘ Fin.natAdd n` for bound variables. -/
theorem realize_relabel_sumInr {n : ℕ} :
    ∀ {k : ℕ} (φ : L.BoundedFormulaω (Fin n) k) (xs : Fin (n + k) → M),
    (φ.relabel (Sum.inr : Fin n → Empty ⊕ Fin n)).Realize (Empty.elim : Empty → M) xs ↔
    φ.Realize (xs ∘ Fin.castAdd k) (xs ∘ Fin.natAdd n) := by
  intro k φ
  induction φ with
  | falsum => intro xs; simp only [Realize, relabel, BoundedFormulaInf.realize_falsum]
  | equal t₁ t₂ =>
    intro xs
    simp only [relabel, realize_equal, Term.realize_relabel, sum_elim_relabelAux_sumInr]
  | rel R ts =>
    intro xs
    simp only [relabel, realize_rel]
    constructor <;> intro h <;> convert h using 1 <;> ext i <;>
      simp [Term.realize_relabel, sum_elim_relabelAux_sumInr]
  | imp φ ψ ih_φ ih_ψ =>
    intro xs; simp only [relabel, realize_imp]; exact Iff.imp (ih_φ xs) (ih_ψ xs)
  | all φ ih =>
    intro xs; simp only [relabel, realize_all]
    constructor <;> intro hall y
    · specialize hall y
      rw [realize_castLE_self] at hall
      rw [ih (Fin.snoc xs y)] at hall
      rw [snoc_comp_castAdd_natAdd, snoc_comp_natAdd_succ] at hall
      exact hall
    · rw [realize_castLE_self, ih (Fin.snoc xs y), snoc_comp_castAdd_natAdd, snoc_comp_natAdd_succ]
      exact hall y
  | iSup φs ih =>
    intro xs; simp only [relabel, realize_iSup]; exact exists_congr (fun i => ih i xs)
  | iInf φs ih =>
    intro xs; simp only [relabel, realize_iInf]; exact forall_congr' (fun i => ih i xs)

/-- Specialization of `realize_relabel_sumInr` for formulas (k = 0 bound variables).

For `φ : L.Formulaω (Fin n)` (a formula with n free variables and 0 bound variables):
- `φ.relabel Sum.inr : L.BoundedFormulaω Empty n` has 0 free vars and n bound vars
- Realizing the relabeled formula with bound assignment `xs : Fin n → M` is equivalent
  to realizing the original formula with free variable assignment `xs`. -/
theorem realize_relabel_sumInr_zero {n : ℕ} (φ : L.Formulaω (Fin n)) (xs : Fin n → M) :
    (φ.relabel (Sum.inr : Fin n → Empty ⊕ Fin n)).Realize (Empty.elim : Empty → M) xs ↔
    Formulaω.Realize φ xs := by
  have h := realize_relabel_sumInr (k := 0) φ xs
  have h1 : xs ∘ Fin.castAdd 0 = xs := by funext i; simp only [castAdd, Nat.add_zero, castLE_rfl,
      Function.comp_apply, id_eq]
  have h2 : (xs ∘ Fin.natAdd n : Fin 0 → M) = Fin.elim0 := Fin.eq_elim0 _
  rw [h1, h2] at h
  exact h

/-- Substitutes the free variables in a bounded formula with terms. -/
def subst : ∀ {n : ℕ}, L.BoundedFormulaω α n → (α → L.Term β) → L.BoundedFormulaω β n
  | _, falsum, _ => falsum
  | _, equal t₁ t₂, tf =>
    equal (t₁.subst (Sum.elim (Term.relabel Sum.inl ∘ tf) (Term.var ∘ Sum.inr)))
          (t₂.subst (Sum.elim (Term.relabel Sum.inl ∘ tf) (Term.var ∘ Sum.inr)))
  | _, rel R ts, tf =>
    rel R fun i => (ts i).subst (Sum.elim (Term.relabel Sum.inl ∘ tf) (Term.var ∘ Sum.inr))
  | _, imp φ ψ, tf => (φ.subst tf).imp (ψ.subst tf)
  | _, all φ, tf => (φ.subst tf).all
  | _, iSup φs, tf => iSup fun i => (φs i).subst tf
  | _, iInf φs, tf => iInf fun i => (φs i).subst tf

/-- Renames free variables in a bounded formula using a function f : α → β.

Unlike `relabel`, which can move free variables into bound positions, `mapFreeVars`
simply renames free variables while preserving the bound variable structure. -/
def mapFreeVars (f : α → β) : ∀ {n}, L.BoundedFormulaω α n → L.BoundedFormulaω β n
  | _, .falsum => .falsum
  | _, .equal t₁ t₂ => .equal (t₁.relabel (Sum.map f id)) (t₂.relabel (Sum.map f id))
  | _, .rel R ts => .rel R (fun i => (ts i).relabel (Sum.map f id))
  | _, .imp φ ψ => .imp (φ.mapFreeVars f) (ψ.mapFreeVars f)
  | _, .all φ => .all (φ.mapFreeVars f)
  | _, .iSup φs => .iSup (fun k => (φs k).mapFreeVars f)
  | _, .iInf φs => .iInf (fun k => (φs k).mapFreeVars f)

/-- Realization commutes with free variable renaming. -/
theorem realize_mapFreeVars {M : Type*} [L.Structure M]
    (f : α → β) (φ : L.BoundedFormulaω α n) (v : β → M) (xs : Fin n → M) :
    (φ.mapFreeVars f).Realize v xs ↔ φ.Realize (v ∘ f) xs := by
  induction φ with
  | falsum => simp only [Realize, mapFreeVars, BoundedFormulaInf.realize_falsum]
  | equal t₁ t₂ =>
    simp only [mapFreeVars, realize_equal, Term.realize_relabel, Sum.elim_comp_map,
      Function.comp_id]
  | rel R ts =>
    simp only [mapFreeVars, realize_rel]
    constructor <;> intro h <;> convert h using 1 <;> ext i <;>
      simp [Term.realize_relabel, Sum.elim_comp_map]
  | imp φ ψ ihφ ihψ =>
    simp only [mapFreeVars, realize_imp, ihφ xs, ihψ xs]
  | all φ ih =>
    simp only [mapFreeVars, realize_all]
    exact forall_congr' fun x => ih (Fin.snoc xs x)
  | iSup φs ih =>
    simp only [mapFreeVars, realize_iSup]
    exact exists_congr fun k => ih k xs
  | iInf φs ih =>
    simp only [mapFreeVars, realize_iInf]
    exact forall_congr' fun k => ih k xs

/-- Renaming the free variables by the identity is the identity on formulas. -/
@[simp]
theorem mapFreeVars_id : ∀ {n} (φ : L.BoundedFormulaω α n), φ.mapFreeVars id = φ
  | _, .falsum => rfl
  | _, .equal t₁ t₂ => by simp only [mapFreeVars, Sum.map_id_id, Term.relabel_id]
  | _, .rel R ts => by simp only [mapFreeVars, Sum.map_id_id, Term.relabel_id]
  | _, .imp φ ψ => by simp only [mapFreeVars, mapFreeVars_id φ, mapFreeVars_id ψ]
  | _, .all φ => by simp only [mapFreeVars, mapFreeVars_id φ]
  | _, .iSup φs => by simp only [mapFreeVars, mapFreeVars_id]
  | _, .iInf φs => by simp only [mapFreeVars, mapFreeVars_id]

private theorem sum_elim_subst_tf {M : Type*} [L.Structure M]
    (tf : α → L.Term β) (v : β → M) (xs : Fin n → M) :
    (fun a : α ⊕ Fin n =>
      ((Sum.elim (Term.relabel Sum.inl ∘ tf) (Term.var ∘ Sum.inr) a).realize
        (Sum.elim v xs))) =
    Sum.elim (fun a => (tf a).realize v) xs := by
  funext x
  rcases x with a | j
  · simp only [Sum.elim_inl, Function.comp_apply, Term.realize_relabel, Sum.elim_comp_inl]
  · simp only [Sum.elim_inr, Function.comp_apply, Term.realize_var]

/-- Realization commutes with free variable substitution.

This is the Lω₁ω analogue of Mathlib's `BoundedFormula.realize_subst`. -/
@[simp]
theorem realize_subst {M : Type*} [L.Structure M]
    (tf : α → L.Term β) (φ : L.BoundedFormulaω α n) (v : β → M) (xs : Fin n → M) :
    (φ.subst tf).Realize v xs ↔ φ.Realize (fun a => (tf a).realize v) xs := by
  induction φ with
  | falsum => simp only [Realize, subst, BoundedFormulaInf.realize_falsum]
  | equal t₁ t₂ =>
    simp only [subst, realize_equal, Term.realize_subst, sum_elim_subst_tf]
  | rel R ts =>
    simp only [subst, realize_rel]
    constructor <;> intro h <;> convert h using 1 <;> ext i <;>
      simp [Term.realize_subst, sum_elim_subst_tf]
  | imp φ ψ ihφ ihψ =>
    simp only [subst, realize_imp, ihφ xs, ihψ xs]
  | all φ ih =>
    simp only [subst, realize_all]
    exact forall_congr' fun x => ih (Fin.snoc xs x)
  | iSup φs ih =>
    simp only [subst, realize_iSup]
    exact exists_congr fun k => ih k xs
  | iInf φs ih =>
    simp only [subst, realize_iInf]
    exact forall_congr' fun k => ih k xs

/-- Convert a `BoundedFormulaω Empty n` to a `Formulaω (Fin n)` by reinterpreting
bound variables as free variables. Since there are no free variables (`Empty`),
the bound variables `Fin n` become the only variables, now treated as free.

For the `all` case, the last free variable is re-bound using `relabel` with
`insertLastBound`. -/
def openBounds : ∀ {n : ℕ}, L.BoundedFormulaω Empty n → L.Formulaω (Fin n)
  | _, .falsum => .falsum
  | _, .equal t₁ t₂ =>
    .equal (t₁.relabel (Sum.elim Empty.elim Sum.inl))
           (t₂.relabel (Sum.elim Empty.elim Sum.inl))
  | _, .rel R ts =>
    .rel R (fun i => (ts i).relabel (Sum.elim Empty.elim Sum.inl))
  | _, .imp φ ψ => (openBounds φ).imp (openBounds ψ)
  | _, .all φ => ((openBounds φ).relabel insertLastBound).all
  | _, .iSup φs => .iSup (fun i => openBounds (φs i))
  | _, .iInf φs => .iInf (fun i => openBounds (φs i))

/-! ### Bridge: openBounds ∘ relabel Sum.inr roundtrip -/

/-- `castLE h φ = φ` for any proof `h : n ≤ n`, not just `le_refl`. -/
theorem castLE_self (φ : L.BoundedFormulaω α n) (h : n ≤ n) :
    φ.castLE h = φ := by
  have : h = le_refl n := Subsingleton.elim h _
  subst this; exact castLE_refl φ

/-- `castLE` with a proof of `m = n` is transport. -/
theorem castLE_eq_cast (φ : L.BoundedFormulaω α m) (h : m ≤ n) (heq : m = n) :
    φ.castLE h = heq ▸ φ := by
  subst heq; exact castLE_self φ h

/-- `insertLastBound` is the inverse of `finSumFinEquiv` restricted to splitting
the last element of `Fin (n+1)` into `Fin n ⊕ Fin 1`. -/
theorem insertLastBound_eq_finSumFinEquiv_symm (n : ℕ) :
    (insertLastBound : Fin (n + 1) → Fin n ⊕ Fin 1) = finSumFinEquiv.symm := by
  funext ⟨i, hi⟩
  simp only [insertLastBound, isValue, finSumFinEquiv, castAdd, addCases, natAdd, val_subNat,
      val_cast, eq_rec_constant, Equiv.symm_mk, Equiv.coe_fn_mk, castLT_mk, cast_mk, subNat_mk]
  split
  · simp only
  · next h =>
    push Not at h
    have : i = n := Nat.le_antisymm (Nat.lt_succ_iff.mp hi) h
    subst this; simp only [isValue, tsub_self, zero_eta]

/-- The composition `(Sum.elim Empty.elim Sum.inl) ∘ (relabelAux Sum.inr k)` maps
`Fin n ⊕ Fin k` to `Fin (n+k) ⊕ Fin 0` via `Sum.inl ∘ finSumFinEquiv`. -/
private theorem term_roundtrip_comp (n k : ℕ) :
    (Sum.elim Empty.elim Sum.inl : Empty ⊕ Fin (n+k) → Fin (n+k) ⊕ Fin 0) ∘
    (relabelAux (Sum.inr : Fin n → Empty ⊕ Fin n) k) =
    (Sum.inl ∘ finSumFinEquiv : Fin n ⊕ Fin k → Fin (n+k) ⊕ Fin 0) := by
  funext x
  rcases x with ⟨i, hi⟩ | ⟨j, hj⟩
  · simp only [relabelAux, finSumFinEquiv, castAdd, Equiv.coe_fn_mk, Equiv.sumAssoc,
      Function.comp_apply, Sum.map_inl, Sum.elim_inl, Sum.elim_inr, Sum.map_inr, castLE_mk]
  · simp only [relabelAux, finSumFinEquiv, castAdd, Equiv.coe_fn_mk, Equiv.sumAssoc,
      Function.comp_apply, Sum.map_inr, id_eq, Sum.elim_inr, natAdd_mk]

private theorem term_roundtrip_full (n k : ℕ) (t : L.Term (Fin n ⊕ Fin k)) :
    ((t.relabel (relabelAux (Sum.inr : Fin n → Empty ⊕ Fin n) k)).relabel
      (Sum.elim Empty.elim Sum.inl : Empty ⊕ Fin (n+k) → Fin (n+k) ⊕ Fin 0)).relabel
      (relabelAux (fun i => finSumFinEquiv.symm i : Fin (n+k) → Fin n ⊕ Fin k) 0) = t := by
  simp only [Term.relabel_relabel]
  have : (relabelAux (fun i => finSumFinEquiv.symm i : Fin (n+k) → Fin n ⊕ Fin k) 0 ∘
    Sum.elim Empty.elim Sum.inl ∘ relabelAux (Sum.inr : Fin n → Empty ⊕ Fin n) k) = id := by
    have h1 := term_roundtrip_comp n k
    funext x; simp only [Function.comp_apply, id_eq]
    rcases x with ⟨i, hi⟩ | ⟨j, hj⟩
    · -- inl case
      have h2 : (Sum.elim Empty.elim Sum.inl ∘ relabelAux Sum.inr k) (Sum.inl ⟨i, hi⟩) =
        (Sum.inl ∘ finSumFinEquiv) (Sum.inl ⟨i, hi⟩) := congr_fun h1 (Sum.inl ⟨i, hi⟩)
      simp only [Function.comp_apply] at h2
      rw [h2]
      simp only [relabelAux, Function.comp_apply, Sum.map_inl, finSumFinEquiv,
        Equiv.coe_fn_mk, Equiv.coe_fn_symm_mk, Sum.elim_inl, Fin.castAdd,
        Fin.addCases]
      split
      · rfl
      · rename_i h_false; exfalso; exact h_false (by assumption)
    · -- inr case
      have h2 : (Sum.elim Empty.elim Sum.inl ∘ relabelAux Sum.inr k) (Sum.inr ⟨j, hj⟩) =
        (Sum.inl ∘ finSumFinEquiv) (Sum.inr ⟨j, hj⟩) := congr_fun h1 (Sum.inr ⟨j, hj⟩)
      simp only [Function.comp_apply] at h2
      rw [h2]
      -- Goal: relabelAux (finSumFinEquiv.symm) 0 (Sum.inl (finSumFinEquiv (Sum.inr ⟨j,hj⟩))) = ...
      -- finSumFinEquiv (Sum.inr ⟨j,hj⟩) = Fin.natAdd n ⟨j,hj⟩ (by Sum.elim definition)
      -- finSumFinEquiv.symm (Fin.natAdd n ⟨j,hj⟩) = Sum.inr ⟨j,hj⟩ (by symm_apply_natAdd)
      -- Then relabelAux maps Sum.inr through sumAssoc to inr, and finSumFinEquiv on castAdd 0.
      show relabelAux (fun i => finSumFinEquiv.symm i) 0
        (Sum.inl (finSumFinEquiv (Sum.inr ⟨j, hj⟩))) = Sum.inr ⟨j, hj⟩
      simp only [finSumFinEquiv_apply_right, relabelAux, Function.comp_apply, Sum.map_inl,
        finSumFinEquiv_symm_apply_natAdd, Equiv.sumAssoc_apply_inl_inr,
        Sum.map_inr, finSumFinEquiv_apply_left, Fin.castAdd, Fin.castLE]
  rw [this, Term.relabel_id]

/-- Composition identity at the term level for `insertLastBound` followed by
`finSumFinEquiv.symm`: the composition through `relabelAux` equals the direct
`relabelAux finSumFinEquiv.symm` up to a `Fin.cast` on bound variables. -/
-- Helper: relabelAux applied to Sum.inl where g returns Sum.inl
private lemma relabelAux_inl_inl'.{w} {α' β' : Type w} {n' : ℕ} (g : α' → β' ⊕ Fin n') (k : ℕ)
    (a : α') (b : β') (hg : g a = Sum.inl b) :
    relabelAux g k (Sum.inl a) = Sum.inl b := by
  simp only [relabelAux, Function.comp, Equiv.sumAssoc, Sum.map_inl, hg, Equiv.coe_fn_mk,
      Sum.elim_inl, id_eq]

-- Helper: relabelAux applied to Sum.inl where g returns Sum.inr
private lemma relabelAux_inl_inr'.{w} {α' β' : Type w} {n' : ℕ} (g : α' → β' ⊕ Fin n') (k : ℕ)
    (a : α') (c : Fin n') (hg : g a = Sum.inr c) :
    relabelAux g k (Sum.inl a) = Sum.inr (Fin.castAdd k c) := by
  simp only [relabelAux, Function.comp, finSumFinEquiv, castAdd, Equiv.coe_fn_mk, Equiv.sumAssoc,
      Sum.map_inl, hg, Sum.elim, Sum.map_inr]

-- Helper: relabelAux applied to Sum.inr
private lemma relabelAux_inr'.{w} {α' β' : Type w} {n' : ℕ} (g : α' → β' ⊕ Fin n') (k : ℕ)
    (j : Fin k) :
    relabelAux g k (Sum.inr j) = Sum.inr (Fin.natAdd n' j) := by
  simp only [relabelAux, Function.comp, finSumFinEquiv, Equiv.coe_fn_mk, Equiv.sumAssoc,
      Sum.map_inr, id_eq, Sum.elim, natAdd]

private theorem relabelAux_insertLastBound_finSumFinEquiv (n k l : ℕ) (x : Fin (n+k+1) ⊕ Fin l) :
    relabelAux (fun i => finSumFinEquiv.symm i : Fin (n+k) → Fin n ⊕ Fin k) (1+l)
      (relabelAux (insertLastBound : Fin (n+k+1) → Fin (n+k) ⊕ Fin 1) l x) =
    Sum.map id (Fin.castLE (show (k + 1) + l ≤ k + (1 + l) by omega))
      (relabelAux (fun i => finSumFinEquiv.symm i : Fin (n+k+1) → Fin n ⊕ Fin (k+1)) l x) := by
  rw [insertLastBound_eq_finSumFinEquiv_symm]
  rcases x with ⟨i, hi⟩ | ⟨j, hj⟩
  · -- Free variable i : Fin (n+k+1)
    -- Unfold relabelAux, finSumFinEquiv, and addCases; use Fin.val_castLT to resolve hypotheses
    simp only [relabelAux, Function.comp_apply, Sum.map_inl,
      finSumFinEquiv, Equiv.coe_fn_mk, Equiv.coe_fn_symm_mk,
      Fin.addCases, Fin.castAdd, Fin.natAdd]
    -- Split on the insertLastBound/finSumFinEquiv.symm dite: i < n+k or i ≥ n+k
    split <;> rename_i h1
    · -- i < n+k
      simp only [Equiv.sumAssoc_apply_inl_inl, Sum.map_inl, id_eq]
      -- Split on finSumFinEquiv.symm at (n, k): i < n or n ≤ i
      split <;> rename_i h2
      · -- Inner: i maps to inl. Now split on finSumFinEquiv.symm at (n, k+1) on RHS
        split <;> rename_i h3
        · -- Both sides are inl.
          simp only [Equiv.sumAssoc_apply_inl_inl, Sum.map_inl, id_eq,
            Sum.inl.injEq, Fin.ext_iff, Fin.val_castLT]
        · -- Contradiction: h2 says castLT value < n, h3 says it's ≥ n
          exfalso; rw [Fin.val_castLT] at h2; exact h3 (by omega)
      · -- Inner: i maps to inr (natAdd side). Split on RHS
        split <;> rename_i h3
        · -- Contradiction
          exfalso; rw [Fin.val_castLT] at h2; exact h2 (by omega)
        · -- Both sides are inr. Use dsimp to definitionally reduce, then simp + omega.
          rw [Fin.val_castLT] at h2
          simp only [Fin.subNat]
          simp only [castLT_mk, cast_mk, castLT, eq_rec_constant, Equiv.sumAssoc_apply_inl_inr,
              Sum.map_inr, Sum.elim, castLE_mk]
    · -- i ≥ n+k (i.e., i = n+k)
      push Not at h1
      have h_eq : i = n + k := Nat.le_antisymm (by omega) h1
      subst h_eq
      split <;> rename_i h2
      · exfalso; omega
      · simp only [Fin.subNat]
        simp only [castLT, val_cast, eq_rec_constant, cast_mk, tsub_self, zero_eta, isValue,
            Equiv.sumAssoc_apply_inl_inr, Sum.map_inr, Sum.elim, id_eq, Equiv.sumAssoc_apply_inr,
            add_tsub_cancel_left, castLE_mk, Sum.inr.injEq]
        ext; simp only [isValue, val_natAdd, val_castLE, val_eq_zero, add_zero]
  · -- Bound variable j
    simp only [relabelAux, Function.comp_apply, Sum.map_inr,
      Equiv.sumAssoc_apply_inr, Sum.elim_inr, id_eq, Fin.castLE, Fin.natAdd,
      finSumFinEquiv, Equiv.coe_fn_mk]
    congr 1; exact Fin.ext (by simp only; omega)

/-- Composing `relabel insertLastBound` and `relabel finSumFinEquiv.symm` at the formula level. -/
theorem relabel_insertLastBound_comp_finSumFinEquiv (n k : ℕ) :
    ∀ {l : ℕ} (φ : L.BoundedFormulaω (Fin (n + k + 1)) l),
    (φ.relabel (insertLastBound : Fin (n+k+1) → Fin (n+k) ⊕ Fin 1)).relabel
      (fun i => finSumFinEquiv.symm i : Fin (n+k) → Fin n ⊕ Fin k) =
    (φ.relabel (fun i => finSumFinEquiv.symm i : Fin (n+k+1) → Fin n ⊕ Fin (k+1))).castLE
      (show (k + 1) + l ≤ k + (1 + l) by omega) := by
  intro l φ
  induction φ with
  | falsum => rfl
  | @equal m t₁ t₂ =>
    simp only [relabel, castLE, Term.relabel_relabel]
    congr 1 <;> (congr 1; funext x; exact relabelAux_insertLastBound_finSumFinEquiv n k m x)
  | @rel m rl R ts =>
    simp only [relabel, castLE, Term.relabel_relabel]
    congr 1; funext i; congr 1; funext x
    exact relabelAux_insertLastBound_finSumFinEquiv n k m x
  | imp _ _ ih₁ ih₂ => simp only [relabel, castLE, ih₁, ih₂]
  | all φ ih =>
    simp only [relabel, castLE]
    congr 1
    simp only [castLE_self]
    rw [ih]
  | iSup _ ih =>
    simp only [relabel, castLE]; congr 1; funext i; exact ih i
  | iInf _ ih =>
    simp only [relabel, castLE]; congr 1; funext i; exact ih i

/-- Generalized roundtrip: `openBounds ∘ relabel Sum.inr`, composed with
`relabel finSumFinEquiv.symm` to convert free variables back, recovers the original formula. -/
private theorem roundtrip_general :
    ∀ {k : ℕ} (φ : L.BoundedFormulaω (Fin n) k),
    (openBounds (φ.relabel (Sum.inr : Fin n → Empty ⊕ Fin n))).relabel
      (fun i => finSumFinEquiv.symm i : Fin (n + k) → Fin n ⊕ Fin k) = φ := by
  intro k φ
  induction φ with
  | falsum => rfl
  | @equal m t₁ t₂ =>
    simp only [relabel, openBounds]
    congr 1 <;> exact term_roundtrip_full n m _
  | @rel m rl R ts =>
    simp only [relabel, openBounds]
    congr 1; funext i; exact term_roundtrip_full n m _
  | imp _ _ ih₁ ih₂ => simp only [relabel, openBounds, ih₁, ih₂]
  | @all m ψ ih =>
    -- Goal: (openBounds ((all ψ).relabel Sum.inr)).relabel fsfe = all ψ
    simp only [relabel, openBounds]
    congr 1
    -- After congr 1, we have inner formulas to match.
    -- Use castLE_self, then the composition lemma, then IH.
    simp only [castLE_self]
    -- Goal: (openBounds (ψ.relabel Sum.inr)).relabel insertLastBound |>.relabel fsfe = ψ
    -- Use the composition lemma at (n, m):
    have comp := relabel_insertLastBound_comp_finSumFinEquiv n m
      (openBounds (relabel (Sum.inr : Fin n → Empty ⊕ Fin n) ψ))
    simp only [castLE_self] at comp
    rw [comp]; exact ih
  | iSup _ ih =>
    simp only [relabel, openBounds]
    congr 1; funext i; exact ih i
  | iInf _ ih =>
    simp only [relabel, openBounds]
    congr 1; funext i; exact ih i

/-- `relabel (fun i => finSumFinEquiv.symm i)` at `k = 0` is the identity,
since `finSumFinEquiv.symm : Fin n → Fin n ⊕ Fin 0` maps everything to `Sum.inl`. -/
theorem relabel_finSumFinEquiv_symm_zero (φ : L.Formulaω (Fin n)) :
    φ.relabel (fun i => finSumFinEquiv.symm i : Fin (n + 0) → Fin n ⊕ Fin 0) = φ := by
  suffices h : ∀ {k : ℕ} (φ : L.BoundedFormulaω (Fin n) k),
      φ.relabel (fun i => finSumFinEquiv.symm i : Fin (n + 0) → Fin n ⊕ Fin 0) =
      φ.castLE (show k ≤ 0 + k by omega) by
    rw [h]; exact castLE_self φ _
  intro k φ
  induction φ with
  | falsum => rfl
  | @equal m t₁ t₂ =>
    simp only [relabel, castLE]
    congr 1 <;> (congr 1; funext x; rcases x with ⟨i, hi⟩ | ⟨j, hj⟩ <;>
    simp only [Function.comp_apply, relabelAux, Sum.map_inl, Sum.map_inr,
      finSumFinEquiv, Equiv.coe_fn_mk, Equiv.coe_fn_symm_mk,
      Equiv.sumAssoc_apply_inr,
      Sum.elim_inr, Fin.addCases, Fin.castAdd, Fin.natAdd, Fin.castLE] <;>
    (try split) <;> simp_all; omega)
  | @rel m rl R ts =>
    simp only [relabel, castLE]
    congr 1; funext i; congr 1; funext x; rcases x with ⟨i, hi⟩ | ⟨j, hj⟩ <;>
    simp only [Function.comp_apply, relabelAux, Sum.map_inl, Sum.map_inr,
      finSumFinEquiv, Equiv.coe_fn_mk, Equiv.coe_fn_symm_mk,
      Equiv.sumAssoc_apply_inr,
      Sum.elim_inr, Fin.addCases, Fin.castAdd, Fin.natAdd, Fin.castLE] <;>
    (try split) <;> simp_all; omega
  | imp _ _ ih₁ ih₂ => simp only [relabel, castLE, ih₁, ih₂]
  | all _ ih => simp only [relabel, castLE, ih]; congr 1; exact castLE_self _ _
  | iSup _ ih => simp only [relabel, castLE]; congr 1; funext i; exact ih i
  | iInf _ ih => simp only [relabel, castLE]; congr 1; funext i; exact ih i

/-- **Roundtrip**: `openBounds` after `relabel Sum.inr` is the identity on `Formulaω (Fin n)`.

This bridges between the two representations of a formula with one free variable:
`BoundedFormulaω Empty 1` (free variable as bound) and `Formulaω (Fin 1)` (free variable
as free). Used to connect the proof system's `all_elim` with ConsistencyPropertyEq's C7. -/
theorem openBounds_relabel_sumInr (φ : L.Formulaω (Fin n)) :
    (φ.relabel (Sum.inr : Fin n → Empty ⊕ Fin n)).openBounds = φ := by
  have h := roundtrip_general φ
  rw [relabel_finSumFinEquiv_symm_zero] at h
  exact h

/-! ### Language Maps -/

/-- Lifts a bounded Lω₁ω formula along a language homomorphism `L →ᴸ L'`.

This maps function and relation symbols in the formula using the language homomorphism,
while preserving the variable structure. It is the Lω₁ω analogue of Mathlib's
`LHom.onBoundedFormula`. -/
def mapLanguage {L' : Language.{u, v}} (g : L →ᴸ L') :
    ∀ {n}, L.BoundedFormulaω α n → L'.BoundedFormulaω α n
  | _, falsum => falsum
  | _, equal t₁ t₂ => equal (g.onTerm t₁) (g.onTerm t₂)
  | _, rel R ts => rel (g.onRelation R) (fun i => g.onTerm (ts i))
  | _, imp φ ψ => (φ.mapLanguage g).imp (ψ.mapLanguage g)
  | _, all φ => (φ.mapLanguage g).all
  | _, iSup φs => iSup fun i => (φs i).mapLanguage g
  | _, iInf φs => iInf fun i => (φs i).mapLanguage g

/-- Realization of a formula is preserved by language homomorphisms that are expansions.

If `g : L →ᴸ L'` is an expansion on `M` (i.e., `g` maps symbols to the corresponding
symbols in `M`'s `L'`-structure), then `(φ.mapLanguage g).Realize v xs ↔ φ.Realize v xs`
where the left side uses the `L'`-structure and the right side uses the `L`-structure. -/
theorem realize_mapLanguage {L' : Language.{u, v}} (g : L →ᴸ L')
    {M : Type*} [L.Structure M] [L'.Structure M] [g.IsExpansionOn M]
    (φ : L.BoundedFormulaω α n) (v : α → M) (xs : Fin n → M) :
    (φ.mapLanguage g).Realize v xs ↔ φ.Realize v xs := by
  induction φ with
  | falsum => rfl
  | equal t₁ t₂ =>
    simp only [mapLanguage, realize_equal, LHom.realize_onTerm]
  | rel R ts =>
    simp only [mapLanguage, realize_rel, LHom.map_onRelation, LHom.realize_onTerm]
  | imp φ ψ ihφ ihψ =>
    simp only [mapLanguage, realize_imp, ihφ xs, ihψ xs]
  | all φ ih =>
    simp only [mapLanguage, realize_all]
    exact forall_congr' fun x => ih (Fin.snoc xs x)
  | iSup φs ih =>
    simp only [mapLanguage, realize_iSup]
    exact exists_congr fun k => ih k xs
  | iInf φs ih =>
    simp only [mapLanguage, realize_iInf]
    exact forall_congr' fun k => ih k xs

/-- `mapLanguage` commutes with `not`. -/
@[simp]
theorem mapLanguage_not {L' : Language.{u, v}} (g : L →ᴸ L') (φ : L.BoundedFormulaω α n) :
    (φ.not).mapLanguage g = (φ.mapLanguage g).not := by
  show (φ.imp falsum).mapLanguage g = (φ.mapLanguage g).imp falsum
  rfl

/-- `mapLanguage` commutes with `imp`. -/
@[simp]
theorem mapLanguage_imp {L' : Language.{u, v}} (g : L →ᴸ L')
    (φ ψ : L.BoundedFormulaω α n) :
    (φ.imp ψ).mapLanguage g = (φ.mapLanguage g).imp (ψ.mapLanguage g) := by
  simp only [mapLanguage]

/-- `mapLanguage` commutes with `ex`. -/
@[simp]
theorem mapLanguage_ex {L' : Language.{u, v}} (g : L →ᴸ L')
    (φ : L.BoundedFormulaω α (n + 1)) :
    (φ.ex).mapLanguage g = (φ.mapLanguage g).ex := by
  show (φ.not.all.not).mapLanguage g = (φ.mapLanguage g).not.all.not
  rw [mapLanguage_not, mapLanguage, mapLanguage_not]

/-- `LHom.onTerm` commutes with `Term.relabel`. -/
theorem LHom.onTerm_relabel {L' : Language.{u, v}} (g : L →ᴸ L')
    {γ δ : Type*} (f : γ → δ) (t : L.Term γ) :
    g.onTerm (t.relabel f) = (g.onTerm t).relabel f := by
  induction t with
  | var => simp only [Term.relabel, LHom.onTerm]
  | func fn ts ih =>
    simp only [Term.relabel, LHom.onTerm]
    congr 1; funext i; exact ih i

/-- `LHom.onTerm` commutes with `Term.subst`. -/
theorem LHom.onTerm_subst {L' : Language.{u, v}} (g : L →ᴸ L')
    {γ δ : Type*} (tf : γ → L.Term δ) (t : L.Term γ) :
    g.onTerm (t.subst tf) = (g.onTerm t).subst (fun a => g.onTerm (tf a)) := by
  induction t with
  | var => simp only [Term.subst, LHom.onTerm]
  | func fn ts ih =>
    simp only [Term.subst, LHom.onTerm]
    congr 1; funext i; exact ih i

/-- `mapLanguage` commutes with `castLE`. -/
theorem mapLanguage_castLE {L' : Language.{u, v}} (g : L →ᴸ L')
    (h : m ≤ n) (φ : L.BoundedFormulaω α m) :
    (φ.castLE h).mapLanguage g = (φ.mapLanguage g).castLE h := by
  induction φ generalizing n with
  | falsum => rfl
  | equal t₁ t₂ =>
    simp only [castLE, mapLanguage, LHom.onTerm_relabel]
  | rel R ts =>
    simp only [castLE, mapLanguage]
    congr 1; funext i; exact LHom.onTerm_relabel g _ (ts i)
  | imp _ _ ih₁ ih₂ => simp only [castLE, mapLanguage, ih₁ h, ih₂ h]
  | all _ ih =>
    simp only [castLE, mapLanguage, ih (Nat.succ_le_succ h)]
  | iSup _ ih => simp only [castLE, mapLanguage]; congr 1; funext i; exact ih i h
  | iInf _ ih => simp only [castLE, mapLanguage]; congr 1; funext i; exact ih i h

/-- `mapLanguage` commutes with `relabel`. -/
theorem mapLanguage_relabel {L' : Language.{u, v}} (g : L →ᴸ L')
    {γ : Type u'} (f : α → γ ⊕ Fin n) (φ : L.BoundedFormulaω α m) :
    (φ.relabel f).mapLanguage g = (φ.mapLanguage g).relabel f := by
  induction φ with
  | falsum => rfl
  | equal t₁ t₂ =>
    simp only [BoundedFormulaω.relabel, mapLanguage, LHom.onTerm_relabel]
  | rel R ts =>
    simp only [BoundedFormulaω.relabel, mapLanguage]
    congr 1; funext i; exact LHom.onTerm_relabel g _ (ts i)
  | imp _ _ ih₁ ih₂ => simp only [BoundedFormulaω.relabel, mapLanguage, ih₁, ih₂]
  | all _ ih =>
    simp only [BoundedFormulaω.relabel, mapLanguage]
    rw [mapLanguage_castLE, ih]
  | iSup _ ih => simp only [BoundedFormulaω.relabel, mapLanguage]; congr 1; funext i; exact ih i
  | iInf _ ih => simp only [BoundedFormulaω.relabel, mapLanguage]; congr 1; funext i; exact ih i

/-- `mapLanguage` commutes with `subst`. -/
theorem mapLanguage_subst {L' : Language.{u, v}} (g : L →ᴸ L')
    (tf : α → L.Term β) (φ : L.BoundedFormulaω α n) :
    (φ.subst tf).mapLanguage g = (φ.mapLanguage g).subst (fun a => g.onTerm (tf a)) := by
  induction φ with
  | falsum => rfl
  | equal t₁ t₂ =>
    simp only [subst, mapLanguage, LHom.onTerm_subst]
    congr 1 <;> congr 1 <;> funext x <;> cases x with
    | inl a => simp [LHom.onTerm_relabel]
    | inr j => simp [LHom.onTerm]
  | rel R ts =>
    simp only [subst, mapLanguage]
    congr 1; funext i
    rw [LHom.onTerm_subst]
    congr 1; funext x; cases x with
    | inl a => simp only [Sum.elim_inl, Function.comp_apply, LHom.onTerm_relabel]
    | inr j => simp only [Sum.elim_inr, Function.comp_apply, LHom.onTerm]
  | imp _ _ ih₁ ih₂ => simp only [subst, mapLanguage, ih₁, ih₂]
  | all _ ih => simp only [subst, mapLanguage, ih]
  | iSup _ ih => simp only [subst, mapLanguage]; congr 1; funext i; exact ih i
  | iInf _ ih => simp only [subst, mapLanguage]; congr 1; funext i; exact ih i

end BoundedFormulaω

namespace Formulaω

/-- Converts a formula with `Fin 0` free variables to a sentence (with `Empty` free variables).

Since both `Fin 0` and `Empty` are empty types, this is a purely type-theoretic conversion
that does not change the semantics of the formula. -/
def toSentenceω (φ : L.Formulaω (Fin 0)) : L.Sentenceω :=
  φ.mapFreeVars Fin.elim0

/-- `toSentenceω` preserves semantics: the sentence realizes in M iff the original
formula realizes with the `Fin.elim0` assignment. -/
theorem realize_toSentenceω {M : Type*} [L.Structure M]
    (φ : L.Formulaω (Fin 0)) :
    Sentenceω.Realize φ.toSentenceω M ↔ Formulaω.Realize φ (Fin.elim0 : Fin 0 → M) := by
  have h := BoundedFormulaω.realize_mapFreeVars (Fin.elim0 : Fin 0 → Empty) φ
    (Empty.elim : Empty → M) (Fin.elim0 : Fin 0 → M)
  rw [comp_fin_elim0] at h
  exact h

/-- Realization commutes with free-variable renaming, at the level of formulas. -/
theorem realize_mapFreeVars {M : Type*} [L.Structure M] (f : α → β) (φ : L.Formulaω α)
    (v : β → M) : Formulaω.Realize (φ.mapFreeVars f) v ↔ φ.Realize (v ∘ f) := by
  simp only [Formulaω.realize_def]
  exact BoundedFormulaω.realize_mapFreeVars f φ v _

end Formulaω

/-! ### Closed-term substitution -/

/-- Substituting a closed term into a term with no real variables reduces to the plain
relabel.  Shared by the maximal-consistency term model and the proof-theoretic consistency
family; it lives here so that neither needs to import the other. -/
theorem term_subst_empty_aux (t t' : L.Term Empty) :
    (t.relabel (Sum.inl ∘ Empty.elim : Empty → Fin 1 ⊕ Fin 0)).subst
      (Sum.elim (Term.relabel Sum.inl ∘ fun (_ : Fin 1) => t') (Term.var ∘ Sum.inr)) =
    t.relabel (Sum.inl : Empty → Empty ⊕ Fin 0) := by
  induction t with
  | var e => exact Empty.elim e
  | func f ts ih =>
    simp only [Term.relabel, Term.subst]
    congr 1; funext i; exact ih i

namespace BoundedFormula

/-- Embeds a first-order bounded formula into Lω₁ω. -/
def toLω : ∀ {n : ℕ}, L.BoundedFormula α n → L.BoundedFormulaω α n
  | _, falsum => BoundedFormulaω.falsum
  | _, equal t₁ t₂ => BoundedFormulaω.equal t₁ t₂
  | _, rel R ts => BoundedFormulaω.rel R ts
  | _, imp φ ψ => (φ.toLω).imp (ψ.toLω)
  | _, all φ => φ.toLω.all

variable {M : Type*} [L.Structure M] {v : α → M} {xs : Fin n → M}

@[simp]
theorem realize_toLω (φ : L.BoundedFormula α n) :
    φ.toLω.Realize v xs ↔ φ.Realize v xs := by
  induction φ with
  | falsum => rfl
  | equal => rfl
  | rel => rfl
  | imp _ _ ih₁ ih₂ =>
    simp only [toLω, BoundedFormulaω.realize_imp, BoundedFormula.realize_imp, ih₁, ih₂]
  | all _ ih =>
    simp only [toLω, BoundedFormulaω.realize_all, BoundedFormula.realize_all, ih]

end BoundedFormula

namespace Formula

/-- Embeds a first-order formula into Lω₁ω. -/
def toLω (φ : L.Formula α) : L.Formulaω α := BoundedFormula.toLω φ

@[simp]
theorem realize_toLω {M : Type*} [L.Structure M] {v : α → M} (φ : L.Formula α) :
    Formulaω.Realize φ.toLω v ↔ φ.Realize v :=
  BoundedFormula.realize_toLω φ

end Formula

namespace Sentence

/-- Embeds a first-order sentence into Lω₁ω. -/
def toLω (φ : L.Sentence) : L.Sentenceω := Formula.toLω φ

@[simp]
theorem realize_toLω {M : Type*} [L.Structure M] [Nonempty M] (φ : L.Sentence) :
    Sentenceω.Realize φ.toLω M ↔ M ⊨ φ := by
  -- M ⊨ φ uses `default : Empty → M`, while Sentenceω.Realize uses `Empty.elim`
  -- These are propositionally equal
  have h : (default : Empty → M) = (fun e : Empty => e.elim) := Empty.eq_elim default
  simp only [Sentenceω.realize_def, Sentence.Realize, Formula.Realize, toLω, Formula.toLω, h]
  exact BoundedFormula.realize_toLω φ

end Sentence

end Language

end FirstOrder

end

end _Consolidated_005

-- Source: InfinitaryLogic.Lomega1omega.Depth
section _Consolidated_006

/-!
# Ordinal-valued depth of `Lω₁ω` formulas

The well-founded measure for quantifier recursions over `BoundedFormulaω` (extracted from
`Methods/Henkin/Construction.lean`, where it was born as the `truthLemma` termination measure,
and re-derived privately by `Methods/Interpolation/QuotientTruthLemma.lean` — this neutral home
serves both).  `sizeOf` is inadequate: `sizeOf (φs k)` is unbounded while
`sizeOf (iSup φs) = 2`, and the `all` case recurses on `(φ.openBounds).subst t`, not a
structural subterm.  `depth` uses `Ordinal.iSup` at the countable connectives and is preserved
by `castLE`, `relabel`, `openBounds`, and `subst`, with strict decrease into every connective.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v

namespace FirstOrder

namespace Language

variable {L : Language.{u, v}}

/-! ### Ordinal-valued depth for termination of truthLemma

The standard `sizeOf` measure is inadequate for `truthLemma` because:
- `sizeOf (fun k => φs k) = 1` for function types, so `sizeOf (iSup φs) = 2`,
  yet `sizeOf (φs k)` can be arbitrarily large.
- The `all` case recurses on `(φ.openBounds).subst t`, which is not a structural subterm.

We define an `Ordinal`-valued depth that uses `iSup` for `iSup`/`iInf` cases,
then prove it is preserved by `castLE`, `relabel`, `openBounds`, and `subst`. -/

/-- Ordinal-valued depth of a bounded formula. Uses `Ordinal.iSup` at `iSup`/`iInf` nodes
to ensure each component `φs k` has strictly smaller depth. -/
noncomputable def BoundedFormulaω.depth : L.BoundedFormulaω α n → Ordinal.{0}
  | .falsum => 0
  | .equal _ _ => 0
  | .rel _ _ => 0
  | .imp φ ψ => max φ.depth ψ.depth + 1
  | .all φ => φ.depth + 1
  | .iSup φs => (⨆ k, (φs k).depth) + 1
  | .iInf φs => (⨆ k, (φs k).depth) + 1

theorem depth_lt_imp_left {φ ψ : L.BoundedFormulaω α n} :
    φ.depth < (φ.imp ψ).depth := by
  simp only [BoundedFormulaω.depth]
  exact lt_of_le_of_lt (le_max_left _ _) (Order.lt_succ _)

theorem depth_lt_imp_right {φ ψ : L.BoundedFormulaω α n} :
    ψ.depth < (φ.imp ψ).depth := by
  simp only [BoundedFormulaω.depth]
  exact lt_of_le_of_lt (le_max_right _ _) (Order.lt_succ _)

theorem depth_lt_iSup {φs : ℕ → L.BoundedFormulaω α n} (k : ℕ) :
    (φs k).depth < (BoundedFormulaω.iSup φs).depth := by
  simp only [BoundedFormulaω.depth]
  exact lt_of_le_of_lt (Ordinal.le_iSup _ k) (Order.lt_succ _)

theorem depth_lt_iInf {φs : ℕ → L.BoundedFormulaω α n} (k : ℕ) :
    (φs k).depth < (BoundedFormulaω.iInf φs).depth := by
  simp only [BoundedFormulaω.depth]
  exact lt_of_le_of_lt (Ordinal.le_iSup _ k) (Order.lt_succ _)

theorem depth_lt_all {φ : L.BoundedFormulaω α (n + 1)} :
    φ.depth < (BoundedFormulaω.all φ).depth := by
  simp only [BoundedFormulaω.depth]
  exact Order.lt_succ _

theorem depth_castLE (h : m ≤ n) (φ : L.BoundedFormulaω α m) :
    (φ.castLE h).depth = φ.depth := by
  induction φ generalizing n with
  | falsum => rfl
  | equal _ _ => rfl
  | rel _ _ => rfl
  | imp φ ψ ihφ ihψ =>
    simp only [BoundedFormulaω.castLE, BoundedFormulaω.depth, ihφ h, ihψ h]
  | all φ ih =>
    simp only [BoundedFormulaω.castLE, BoundedFormulaω.depth]
    rw [ih (Nat.succ_le_succ h)]
  | iSup φs ih =>
    simp only [BoundedFormulaω.castLE, BoundedFormulaω.depth]
    congr 1; exact iSup_congr (fun k => ih k h)
  | iInf φs ih =>
    simp only [BoundedFormulaω.castLE, BoundedFormulaω.depth]
    congr 1; exact iSup_congr (fun k => ih k h)

theorem depth_relabel (g : α → β ⊕ Fin p)
    (φ : L.BoundedFormulaω α n) : (φ.relabel g).depth = φ.depth := by
  induction φ with
  | falsum => rfl
  | equal _ _ => rfl
  | rel _ _ => rfl
  | imp φ ψ ihφ ihψ => simp only [BoundedFormulaω.relabel, BoundedFormulaω.depth, ihφ, ihψ]
  | all φ ih =>
    simp only [BoundedFormulaω.relabel, BoundedFormulaω.depth]
    rw [depth_castLE _ _, ih]
  | iSup φs ih =>
    simp only [BoundedFormulaω.relabel, BoundedFormulaω.depth]
    congr 1; exact iSup_congr (fun k => ih k)
  | iInf φs ih =>
    simp only [BoundedFormulaω.relabel, BoundedFormulaω.depth]
    congr 1; exact iSup_congr (fun k => ih k)

theorem depth_openBounds (φ : L.BoundedFormulaω Empty n) :
    φ.openBounds.depth = φ.depth := by
  induction φ with
  | falsum => rfl
  | equal _ _ => rfl
  | rel _ _ => rfl
  | imp φ ψ ihφ ihψ =>
    simp only [BoundedFormulaω.openBounds, BoundedFormulaω.depth, ihφ, ihψ]
  | all φ ih =>
    simp only [BoundedFormulaω.openBounds, BoundedFormulaω.depth]
    rw [depth_relabel]; exact congr_arg (· + 1) ih
  | iSup φs ih =>
    simp only [BoundedFormulaω.openBounds, BoundedFormulaω.depth]
    congr 1; exact iSup_congr (fun k => ih k)
  | iInf φs ih =>
    simp only [BoundedFormulaω.openBounds, BoundedFormulaω.depth]
    congr 1; exact iSup_congr (fun k => ih k)

theorem depth_subst (φ : L.BoundedFormulaω α n) (tf : α → L.Term β) :
    (φ.subst tf).depth = φ.depth := by
  induction φ with
  | falsum => rfl
  | equal _ _ => rfl
  | rel _ _ => rfl
  | imp φ ψ ihφ ihψ => simp only [BoundedFormulaω.subst, BoundedFormulaω.depth, ihφ, ihψ]
  | all φ ih => simp only [BoundedFormulaω.subst, BoundedFormulaω.depth, ih]
  | iSup φs ih =>
    simp only [BoundedFormulaω.subst, BoundedFormulaω.depth]
    congr 1; exact iSup_congr (fun k => ih k)
  | iInf φs ih =>
    simp only [BoundedFormulaω.subst, BoundedFormulaω.depth]
    congr 1; exact iSup_congr (fun k => ih k)

/-- `depth (openBounds φ).subst t < depth (all φ)` for the truthLemma termination proof. -/
theorem depth_openBounds_subst_lt
    {φ : L.BoundedFormulaω Empty (n + 1)} (tf : Fin (n + 1) → L.Term β) :
    (φ.openBounds.subst tf).depth < (BoundedFormulaω.all φ).depth := by
  rw [depth_subst, depth_openBounds]
  exact depth_lt_all

end Language

end FirstOrder

end

end _Consolidated_006

-- Source: InfinitaryLogic.Lomega1omega.OpenBoundsSemantics
section _Consolidated_007

/-!
# Semantics of `openBounds` and of relabeling by `insertLastBound`

Two semantic round-trip lemmas about the bound/free variable bookkeeping of
`Lomega1omega/Operations`, in a neutral module so that consumers below the Henkin construction and
the Scott analysis can use them without importing either:

* `realize_relabel_insertLastBound_zero` — relabeling a formula with `n + 1` free variables by
  `insertLastBound` binds the last one; evaluating with `v` and a one-element bound tuple `xs` is
  evaluating the original at `snoc v (xs 0)`;
* `realize_openBounds` — `openBounds` preserves semantics: evaluating `φ.openBounds` at a free
  assignment `xs` is evaluating `φ` with bound assignment `xs`.

Both were previously proved inside `Scott/Formula.lean` and `Methods/Henkin/Construction.lean`
respectively; the statements and names are unchanged.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v w

namespace FirstOrder

namespace Language

variable {L : Language.{u, v}} {N : Type w} [L.Structure N] {n : ℕ}

open FirstOrder Structure Fin BoundedFormulaω

/-- Maps `j : Fin k` to `⟨j.val + 1, ...⟩ : Fin (1 + k)`. Used for bound variable shifting. -/
private def finSuccShift {k : ℕ} : Fin k → Fin (1 + k) :=
  fun j => ⟨j.val + 1, by omega⟩

/-- Helper lemma: the composition of `Sum.elim v xs` with `relabelAux insertLastBound k`
equals `Sum.elim (snoc v (xs 0)) (xs ∘ finSuccShift)`. This is the key for proving
semantics of relabeling for formulas with k bound variables. -/
private lemma sum_elim_relabelAux_insertLastBound {k : ℕ} (v : Fin n → N) (xs : Fin (1 + k) → N) :
    Sum.elim v xs ∘ BoundedFormulaω.relabelAux insertLastBound k =
    Sum.elim (snoc v (xs 0)) (xs ∘ finSuccShift) := by
  funext x
  cases x with
  | inl i =>
    simp only [Function.comp_apply, BoundedFormulaω.relabelAux, Sum.map_inl, Sum.elim_inl,
      insertLastBound]
    split_ifs with h
    · simp only [Equiv.sumAssoc_apply_inl_inl, Sum.map_inl, Sum.elim_inl, snoc, h, dite_true]
      congr 1
    · simp only [Equiv.sumAssoc_apply_inl_inr, Sum.map_inr, Sum.elim_inr, finSumFinEquiv_apply_left]
      have hi : i = last n := by ext; simp only [last]; omega
      rw [hi, snoc_last]; rfl
  | inr j =>
    simp only [Function.comp_apply, BoundedFormulaω.relabelAux, Sum.map_inr, Sum.elim_inr]
    simp only [Equiv.sumAssoc_apply_inr, Sum.map_inr, Sum.elim_inr, finSumFinEquiv_apply_right,
      finSuccShift]
    congr 1; ext; simp only [Fin.natAdd, id_eq]; omega

/-- Helper: composition of snoc with succShift. -/
private lemma snoc_comp_succShift_eq {k : ℕ} (xs : Fin (1 + k) → N) (y : N) :
    snoc xs y ∘ finSuccShift = snoc (xs ∘ finSuccShift) y := by
  funext j
  simp only [Function.comp_apply]
  cases j using lastCases with
  | last =>
    simp only [snoc_last]
    have hsuc : finSuccShift (last k) = last (1 + k) := by
      ext; simp only [finSuccShift, last]; omega
    simp only [hsuc, snoc_last]
  | cast j' =>
    simp only [snoc_castSucc]; unfold snoc
    have hlt : (finSuccShift (castSucc j')).val < 1 + k := by simp [finSuccShift, castSucc]; omega
    simp only [hlt, dite_true]
    have heq : castLT (finSuccShift (castSucc j')) hlt = finSuccShift j' := by
      ext; simp [castLT, finSuccShift, castSucc]
    rw [heq]; rfl

/-- Helper: snoc xs y at position 0 equals xs at position 0. -/
private lemma snoc_zero_eq {k : ℕ} (xs : Fin (1 + k) → N) (y : N) :
    (snoc (α := fun _ => N) xs y) (0 : Fin (1 + k + 1)) = xs (0 : Fin (1 + k)) := by
  simp only [snoc]
  have h0 : (0 : Fin (1 + k + 1)).val < 1 + k := by simp only [Fin.val_zero]; omega
  simp only [h0, dite_true, castLT, cast_eq]
  have h_eq : (⟨(0 : Fin (1 + k + 1)).val, h0⟩ : Fin (1 + k)) = (0 : Fin (1 + k)) := by
    ext; simp only [Fin.val_zero]
  rw [h_eq]

/-- The general semantics lemma for relabeling with `insertLastBound`:
    For a formula with k bound variables, relabeling shifts the last free variable
    to bound position 0, while bound variables shift up by 1.

This handles all cases including `all`, which appears in Scott formulas due to
`forallLastVar` applications at earlier stages. -/
private theorem realize_relabel_insertLastBound {n : ℕ} :
    ∀ {k : ℕ} (φ : L.BoundedFormulaω (Fin (n + 1)) k) (v : Fin n → N) (xs : Fin (1 + k) → N),
    (φ.relabel insertLastBound).Realize v xs ↔ φ.Realize (snoc v (xs 0)) (xs ∘ finSuccShift) := by
  intro k φ
  induction φ with
  | falsum => intro v xs; simp only [relabel, realize_falsum]
  | equal t₁ t₂ =>
    intro v xs
    simp only [relabel, realize_equal, Term.realize_relabel, sum_elim_relabelAux_insertLastBound]
  | rel R ts =>
    intro v xs; simp only [relabel, realize_rel]
    have key := sum_elim_relabelAux_insertLastBound (k := _) v xs
    constructor <;> intro h <;> simp only [Term.realize_relabel, key] at h ⊢ <;> exact h
  | imp φ ψ ih_φ ih_ψ =>
    intro v xs; simp only [relabel, realize_imp]; exact Iff.imp (ih_φ v xs) (ih_ψ v xs)
  | all φ ih =>
    intro v xs; simp only [relabel, realize_all]
    constructor <;> intro hall y
    -- Use realize_castLE_self which handles any proof of n ≤ n, not just le_refl
    · specialize hall y
      rw [realize_castLE_self] at hall
      rw [ih v (snoc xs y)] at hall
      rw [snoc_zero_eq, snoc_comp_succShift_eq] at hall
      exact hall
    · rw [realize_castLE_self, ih v (snoc xs y), snoc_zero_eq, snoc_comp_succShift_eq]; exact hall y
  | iSup φs ih =>
    intro v xs; simp only [relabel, realize_iSup]; exact exists_congr (fun i => ih i v xs)
  | iInf φs ih =>
    intro v xs; simp only [relabel, realize_iInf]; exact forall_congr' (fun i => ih i v xs)

/-- The key semantics lemma for formulas with 0 bound variables: relabeling with `insertLastBound`
    shifts the last free variable to a bound variable position.

For `φ : L.Formulaω (Fin (n+1))` (a formula with n+1 free vars and 0 bound vars):
- `φ.relabel insertLastBound : L.BoundedFormulaω (Fin n) 1` has n free vars and 1 bound var
- When we evaluate with free var assignment `v : Fin n → N` and bound var assignment
  `xs : Fin 1 → N`, this corresponds to evaluating the original formula with
  `snoc v (xs 0) : Fin (n+1) → N` -/
theorem realize_relabel_insertLastBound_zero {n : ℕ} (φ : L.Formulaω (Fin (n + 1)))
    (v : Fin n → N) (xs : Fin 1 → N) :
    (φ.relabel insertLastBound).Realize v xs ↔ φ.Realize (snoc v (xs 0)) := by
  have h := realize_relabel_insertLastBound (k := 0) φ v xs
  rwa [show (xs ∘ finSuccShift : Fin 0 → N) = Fin.elim0 from Fin.eq_elim0 _] at h

/-- Term-level semantic roundtrip: evaluating a relabeled term with `Sum.elim xs Fin.elim0`
equals evaluating the original term with `Sum.elim Empty.elim xs`. -/
private theorem term_realize_openBounds {M : Type*} [L.Structure M]
    (t : L.Term (Empty ⊕ Fin n)) (xs : Fin n → M) :
    (t.relabel (Sum.elim Empty.elim Sum.inl)).realize (Sum.elim xs Fin.elim0) =
    t.realize (Sum.elim Empty.elim xs) := by
  simp only [Term.realize_relabel]
  congr 1
  funext x; rcases x with e | i
  · exact Empty.elim e
  · simp only [Function.comp, Sum.elim]

/-- Helper: `snoc Fin.elim0 x` evaluated at `0 : Fin 1` gives `x`. -/
lemma snoc_elim0_zero_eq {M : Type*} (x : M) :
    (Fin.snoc (α := fun _ => M) Fin.elim0 x) (0 : Fin 1) = x :=
  congrFun (Fin.snoc_elim0_eq x) 0

/-- Semantic roundtrip: `openBounds` preserves semantics.
For `φ : BoundedFormulaω Empty n`, evaluating `openBounds φ` with free variable assignment
`xs : Fin n → M` is equivalent to evaluating `φ` with bound variable assignment `xs`. -/
theorem realize_openBounds {M : Type*} [L.Structure M] :
    ∀ {n : ℕ} (φ : L.BoundedFormulaω Empty n) (xs : Fin n → M),
    Formulaω.Realize (φ.openBounds) xs ↔ φ.Realize Empty.elim xs := by
  intro n φ
  induction φ with
  | falsum => intro xs; rfl
  | equal t₁ t₂ =>
    intro xs
    show (t₁.relabel (Sum.elim Empty.elim Sum.inl)).realize (Sum.elim xs Fin.elim0) =
         (t₂.relabel (Sum.elim Empty.elim Sum.inl)).realize (Sum.elim xs Fin.elim0) ↔
         t₁.realize (Sum.elim Empty.elim xs) = t₂.realize (Sum.elim Empty.elim xs)
    rw [term_realize_openBounds, term_realize_openBounds]
  | rel R ts =>
    intro xs
    show (Structure.RelMap R fun i =>
         (Term.relabel (Sum.elim Empty.elim Sum.inl) (ts i)).realize (Sum.elim xs Fin.elim0)) ↔
         Structure.RelMap R fun i => (ts i).realize (Sum.elim Empty.elim xs)
    simp_rw [term_realize_openBounds]
  | imp φ ψ ihφ ihψ =>
    intro xs
    simp only [BoundedFormulaω.openBounds, Formulaω.realize_def, BoundedFormulaω.realize_imp]
    exact Iff.imp (ihφ xs) (ihψ xs)
  | iSup φs ih =>
    intro xs
    simp only [BoundedFormulaω.openBounds, Formulaω.realize_def, BoundedFormulaω.realize_iSup]
    exact exists_congr (fun i => ih i xs)
  | iInf φs ih =>
    intro xs
    simp only [BoundedFormulaω.openBounds, Formulaω.realize_def, BoundedFormulaω.realize_iInf]
    exact forall_congr' (fun i => ih i xs)
  | all φ ih =>
    intro xs
    -- `φ` is induction-bound, so it carries the inductive type and needs the qualified name
    show Formulaω.Realize (((BoundedFormulaω.openBounds φ).relabel insertLastBound).all) xs ↔
         (BoundedFormulaω.all φ).Realize Empty.elim xs
    -- `FormulaInf.Realize` is a plain definition upstream, not a reducible abbreviation, so a
    -- lemma stated at the bounded-formula level cannot be `rw`-keyed against this goal; both
    -- sides are `all`-quantified, so bridge the bodies by application instead
    refine forall_congr' fun x => ?_
    have hz : (Fin.snoc (α := fun _ => M) (default : Fin 0 → M) x) (0 : Fin 1) = x :=
      snoc_elim0_zero_eq x
    refine (realize_relabel_insertLastBound_zero (BoundedFormulaω.openBounds φ) xs
      (Fin.snoc default x)).trans ?_
    rw [hz]
    exact ih (Fin.snoc xs x)

end Language

end FirstOrder

end

end _Consolidated_007

-- Source: InfinitaryLogic.Lomega1omega.QuantifierClass
section _Consolidated_008

/-!
# The universal and existential quantifier classes (issue #15, Unit 0)

The `∀₁`/`∃₁` classes of Harrison-Trainor–Kretschmer §2 (their hierarchy for counting quantifier
alternations in infinitary formulas), realized as a **signed quantifier traversal** on the existing
syntax:

* atomic formulas lie in **both** classes (they have no quantifier);
* an antecedent **flips** the class — `¬φ` is universal exactly when `φ` is existential;
* countable conjunctions and disjunctions **preserve** the class and are *not* counted as
  quantifiers (the source's clause 3, which is what distinguishes `∀n`/`∃n` from `Πn`/`Σn`);
* `∀` is **universal only**: in this syntax `ex φ = (φ.not.all).not`, so an existential quantifier
  *is* an `all` occurring negatively.

One `Bool`-parameterised recursion carries both classes, so their mutual dependence through negation
is definitional rather than a second induction — the same design as `Lomega1omega/Polarity.lean`,
and, as there, **no negation-normal form is constructed anywhere**.

This module is deliberately neutral: it depends only on the syntax layer and is intended to be
reused by any preservation theorem (issue #15's interpolation and relative preservation, and issue
#16's end extensions), not to live inside the interpolation development.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

namespace BoundedFormulaω

variable {L : Language.{0, 0}} {α β : Type}

/-- **The signed quantifier class.**  `universalSigned true φ` says `φ` is *universal* (`∀₁`) and
`universalSigned false φ` says `φ` is *existential* (`∃₁`).  An antecedent flips the sign, the
countable connectives preserve it, and `all` is admissible only at the universal sign. -/
def universalSigned : ∀ {n : ℕ}, Bool → L.BoundedFormulaω α n → Prop
  | _, _, .falsum => True
  | _, _, .equal _ _ => True
  | _, _, .rel _ _ => True
  | _, s, .imp φ ψ => universalSigned (!s) φ ∧ universalSigned s ψ
  | _, s, .all φ => s = true ∧ universalSigned s φ
  | _, s, .iSup φs => ∀ i, universalSigned s (φs i)
  | _, s, .iInf φs => ∀ i, universalSigned s (φs i)

/-- `φ` is **universal** (`∀₁`): every quantifier occurrence is a positive `∀`. -/
abbrev IsUniversal {n : ℕ} (φ : L.BoundedFormulaω α n) : Prop := universalSigned true φ

/-- `φ` is **existential** (`∃₁`): no quantifier occurrence is a positive `∀`, i.e. every one is an
existential. -/
abbrev IsExistential {n : ℕ} (φ : L.BoundedFormulaω α n) : Prop := universalSigned false φ

/-! ## Constructor equations -/

@[simp] theorem universalSigned_falsum {n : ℕ} (s : Bool) :
    universalSigned s (BoundedFormulaω.falsum : L.BoundedFormulaω α n) := trivial

@[simp] theorem universalSigned_bot {n : ℕ} (s : Bool) :
    universalSigned s (⊥ : L.BoundedFormulaω α n) := trivial

@[simp] theorem universalSigned_equal {n : ℕ} (s : Bool) (t₁ t₂ : L.Term (α ⊕ Fin n)) :
    universalSigned s (BoundedFormulaω.equal t₁ t₂) := trivial

@[simp] theorem universalSigned_rel {n l : ℕ} (s : Bool) (R : L.Relations l)
    (ts : Fin l → L.Term (α ⊕ Fin n)) :
    universalSigned s (BoundedFormulaω.rel R ts) := trivial

@[simp] theorem universalSigned_imp {n : ℕ} (s : Bool) (φ ψ : L.BoundedFormulaω α n) :
    universalSigned s (φ.imp ψ) ↔ universalSigned (!s) φ ∧ universalSigned s ψ := Iff.rfl

@[simp] theorem universalSigned_all {n : ℕ} (s : Bool) (φ : L.BoundedFormulaω α (n + 1)) :
    universalSigned s φ.all ↔ s = true ∧ universalSigned s φ := Iff.rfl

@[simp] theorem universalSigned_iSup {n : ℕ} (s : Bool) (φs : ℕ → L.BoundedFormulaω α n) :
    universalSigned s (BoundedFormulaω.iSup φs) ↔ ∀ i, universalSigned s (φs i) := Iff.rfl

@[simp] theorem universalSigned_iInf {n : ℕ} (s : Bool) (φs : ℕ → L.BoundedFormulaω α n) :
    universalSigned s (BoundedFormulaω.iInf φs) ↔ ∀ i, universalSigned s (φs i) := Iff.rfl

/-! ## The acceptance equations -/

/-- Negation **exchanges** the two classes. -/
@[simp] theorem universalSigned_not {n : ℕ} (s : Bool) (φ : L.BoundedFormulaω α n) :
    universalSigned s φ.not ↔ universalSigned (!s) φ := by
  show universalSigned (!s) φ ∧ universalSigned s
    (BoundedFormulaω.falsum : L.BoundedFormulaω α n) ↔ _
  simp only [universalSigned_falsum, and_true]

theorem isUniversal_imp {n : ℕ} (φ ψ : L.BoundedFormulaω α n) :
    IsUniversal (φ.imp ψ) ↔ IsExistential φ ∧ IsUniversal ψ := Iff.rfl

theorem isExistential_imp {n : ℕ} (φ ψ : L.BoundedFormulaω α n) :
    IsExistential (φ.imp ψ) ↔ IsUniversal φ ∧ IsExistential ψ := Iff.rfl

theorem isUniversal_not {n : ℕ} (φ : L.BoundedFormulaω α n) :
    IsUniversal φ.not ↔ IsExistential φ := universalSigned_not true φ

theorem isExistential_not {n : ℕ} (φ : L.BoundedFormulaω α n) :
    IsExistential φ.not ↔ IsUniversal φ := universalSigned_not false φ

theorem isUniversal_all {n : ℕ} (φ : L.BoundedFormulaω α (n + 1)) :
    IsUniversal φ.all ↔ IsUniversal φ := by simp only [universalSigned_all, true_and]

theorem not_isExistential_all {n : ℕ} (φ : L.BoundedFormulaω α (n + 1)) :
    ¬ IsExistential φ.all := by simp only [universalSigned_all, Bool.false_eq_true, false_and,
        not_false_eq_true]

/-- Dually to `not_isExistential_all`: an existential quantifier is a *negative* `all`, so `∃x φ` is
existential exactly when `φ` is, and never universal (unless it is vacuous, which this syntax does
not distinguish). -/
theorem isExistential_ex {n : ℕ} (φ : L.BoundedFormulaω α (n + 1)) :
    IsExistential φ.ex ↔ IsExistential φ := by
  show universalSigned false (φ.not.all).not ↔ _
  simp only [universalSigned_not, Bool.not_false, universalSigned_all, Bool.not_true, true_and]

theorem not_isUniversal_ex {n : ℕ} (φ : L.BoundedFormulaω α (n + 1)) :
    ¬ IsUniversal φ.ex := by
  show ¬ universalSigned true (φ.not.all).not
  simp only [universalSigned_not, Bool.not_true, universalSigned_all, Bool.false_eq_true,
      Bool.not_false, false_and, not_false_eq_true]

/-! ## The derived connectives -/

@[simp] theorem universalSigned_top {n : ℕ} (s : Bool) :
    universalSigned s (⊤ : L.BoundedFormulaω α n) := ⟨trivial, trivial⟩

@[simp] theorem universalSigned_and {n : ℕ} (s : Bool) (φ ψ : L.BoundedFormulaω α n) :
    universalSigned s (φ.and ψ) ↔ universalSigned s φ ∧ universalSigned s ψ := by
  show universalSigned s ((φ.imp ψ.not).not) ↔ _
  simp only [universalSigned_not, universalSigned_imp, Bool.not_not]

@[simp] theorem universalSigned_or {n : ℕ} (s : Bool) (φ ψ : L.BoundedFormulaω α n) :
    universalSigned s (φ.or ψ) ↔ universalSigned s φ ∧ universalSigned s ψ := by
  show universalSigned s (φ.not.imp ψ) ↔ _
  simp only [universalSigned_imp, universalSigned_not, Bool.not_not]

theorem universalSigned_einf {ι : Type*} [Encodable ι] {n : ℕ} (s : Bool)
    (φs : ι → L.BoundedFormulaω α n) (h : ∀ i, universalSigned s (φs i)) :
    universalSigned s (BoundedFormulaω.einf φs) := by
  rw [BoundedFormulaω.einf, universalSigned_iInf]
  intro k
  cases hd : Encodable.decode (α := ι) k with
  | none => exact universalSigned_top s
  | some i => exact h i

theorem universalSigned_esup {ι : Type*} [Encodable ι] {n : ℕ} (s : Bool)
    (φs : ι → L.BoundedFormulaω α n) (h : ∀ i, universalSigned s (φs i)) :
    universalSigned s (BoundedFormulaω.esup φs) := by
  rw [BoundedFormulaω.esup, universalSigned_iSup]
  intro k
  cases hd : Encodable.decode (α := ι) k with
  | none => exact universalSigned_bot s
  | some i => exact h i

/-! ## Stability under the variable operations -/

theorem universalSigned_castLE (s : Bool) :
    ∀ {m n : ℕ} (h : m ≤ n) (φ : L.BoundedFormulaω α m),
      universalSigned s (φ.castLE h) ↔ universalSigned s φ
  | _, _, _, .falsum => Iff.rfl
  | _, _, _, .equal _ _ => Iff.rfl
  | _, _, _, .rel _ _ => Iff.rfl
  | _, _, h, .imp φ ψ => by
    show universalSigned (!s) (φ.castLE h) ∧ universalSigned s (ψ.castLE h) ↔ _
    rw [universalSigned_castLE _ h φ, universalSigned_castLE s h ψ]
    exact Iff.rfl
  | _, _, h, .all φ => by
    show s = true ∧ universalSigned s (φ.castLE (Nat.succ_le_succ h)) ↔ _
    rw [universalSigned_castLE s (Nat.succ_le_succ h) φ]
    exact Iff.rfl
  | _, _, h, .iSup φs => by
    show (∀ i, universalSigned s ((φs i).castLE h)) ↔ _
    exact forall_congr' fun i => universalSigned_castLE s h (φs i)
  | _, _, h, .iInf φs => by
    show (∀ i, universalSigned s ((φs i).castLE h)) ↔ _
    exact forall_congr' fun i => universalSigned_castLE s h (φs i)

/-- **Quantifier class is invariant under language maps.**  `mapLanguage` rewrites terms and symbol
tags only; every quantifier node is preserved, so the signed universal class is exact. -/
theorem universalSigned_mapLanguage {L' : Language.{0, 0}} (g : L →ᴸ L') (s : Bool) :
    ∀ {k : ℕ} (φ : L.BoundedFormulaω α k),
      universalSigned s (φ.mapLanguage g) ↔ universalSigned s φ := by
  intro k φ
  induction φ generalizing s with
  | falsum => exact Iff.rfl
  | equal => exact Iff.rfl
  | rel => exact Iff.rfl
  | imp φ ψ ihφ ihψ =>
    show universalSigned (!s) _ ∧ universalSigned s _ ↔ _
    exact and_congr (ihφ (!s)) (ihψ s)
  | all φ ih =>
    show s = true ∧ universalSigned s _ ↔ _
    exact and_congr_right fun _ => ih s
  | iSup φs ih =>
    show (∀ i, universalSigned s _) ↔ _
    exact forall_congr' fun i => ih i s
  | iInf φs ih =>
    show (∀ i, universalSigned s _) ↔ _
    exact forall_congr' fun i => ih i s

theorem universalSigned_relabel (s : Bool) (g : α → β ⊕ Fin n) :
    ∀ {k : ℕ} (φ : L.BoundedFormulaω α k),
      universalSigned s (φ.relabel g) ↔ universalSigned s φ := by
  intro k φ
  induction φ generalizing s with
  | falsum => exact Iff.rfl
  | equal => exact Iff.rfl
  | rel => exact Iff.rfl
  | imp φ ψ ihφ ihψ =>
    show universalSigned (!s) _ ∧ universalSigned s _ ↔ _
    exact and_congr (ihφ (!s)) (ihψ s)
  | all φ ih =>
    show s = true ∧ universalSigned s _ ↔ _
    rw [universalSigned_castLE]
    exact and_congr_right fun _ => ih s
  | iSup φs ih =>
    show (∀ i, universalSigned s _) ↔ _
    exact forall_congr' fun i => ih i s
  | iInf φs ih =>
    show (∀ i, universalSigned s _) ↔ _
    exact forall_congr' fun i => ih i s

theorem universalSigned_subst (s : Bool) :
    ∀ {n : ℕ} (φ : L.BoundedFormulaω α n) (tf : α → L.Term β),
      universalSigned s (φ.subst tf) ↔ universalSigned s φ
  | _, .falsum, _ => Iff.rfl
  | _, .equal _ _, _ => Iff.rfl
  | _, .rel _ _, _ => Iff.rfl
  | _, .imp φ ψ, tf => by
    show universalSigned (!s) (φ.subst tf) ∧ universalSigned s (ψ.subst tf) ↔ _
    rw [universalSigned_subst _ φ tf, universalSigned_subst s ψ tf]
    exact Iff.rfl
  | _, .all φ, tf => by
    show s = true ∧ universalSigned s (φ.subst tf) ↔ _
    rw [universalSigned_subst s φ tf]
    exact Iff.rfl
  | _, .iSup φs, tf => by
    show (∀ i, universalSigned s ((φs i).subst tf)) ↔ _
    exact forall_congr' fun i => universalSigned_subst s (φs i) tf
  | _, .iInf φs, tf => by
    show (∀ i, universalSigned s ((φs i).subst tf)) ↔ _
    exact forall_congr' fun i => universalSigned_subst s (φs i) tf

end BoundedFormulaω

end FirstOrder.Language

end

end _Consolidated_008

-- Source: InfinitaryLogic.Lomega1omega.QuantifierRank
section _Consolidated_009

/-!
# Lω₁ω Quantifier Rank

This file defines the quantifier rank of Lω₁ω formulas and the "agree up to rank α"
relation between structures.

## Main Definitions

- `BoundedFormulaω.qrank`: The quantifier rank of an Lω₁ω formula.
- `EquivQRω`: Two structures are equivalent up to quantifier rank α if they satisfy
  the same sentences of quantifier rank ≤ α.

## Main Results

- `EquivQRω.refl`, `EquivQRω.symm`, `EquivQRω.trans`: Equivalence relation properties.
- `EquivQRω.monotone`: Higher rank equivalence implies lower rank equivalence.
- `qrank_einf`, `qrank_esup`: Quantifier rank of encoded infinitary connectives.
- `qrank_castLE`, `BoundedFormulaω.qrank_relabel`, `BoundedFormulaω.qrank_mapFreeVars`: the
  variable operations preserve quantifier rank.
- `BoundedFormula.qrank_toLω_lt_omega0`: the `Lω₁ω` image of a first-order formula has finite
  quantifier rank.
- `BoundedFormulaω.qrank_lt_omega1`, `Sentenceω.qrank_lt_omega1`: every `Lω₁ω` formula has
  countable quantifier rank, for every language.

## References

- [Mar16]
- [KK04]

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v w w' u'

namespace FirstOrder

namespace Language

variable {L : Language.{u, v}}

open FirstOrder Structure Ordinal

/-! ### Quantifier Rank -/

/-- The quantifier rank of an Lω₁ω formula: the carrier-generic
`BoundedFormulaInf.qrank`, specialized at the branching carrier `ℕ`.

Because the rank is valued in the carrier's own ordinal universe, the `ℕ` specialization
lands in `Ordinal.{0}` exactly — no lifting, which is what Scott analysis needs.

This is an `abbrev`, so it is the upstream rank rather than a parallel copy of it (gated by
`rfl` below). The ω-facing lemmas beneath keep their historical statements: `qrank_all` and
`qrank_ex` are still stated with `+ 1` rather than `Order.succ`, so downstream sees no
proposition-level change. Only code that relied on the old definition unfolding by `rfl` is
affected.

The quantifier rank of an `Lω₁ω` formula is always a countable ordinal (`< ω₁`):
`BoundedFormulaω.qrank_lt_omega1`. -/
noncomputable abbrev BoundedFormulaω.qrank : L.BoundedFormulaω α n → Ordinal.{0} :=
  BoundedFormulaInf.qrank

/-- Quantifier rank of a formula (no bound variables). -/
noncomputable abbrev Formulaω.qrank (φ : L.Formulaω α) : Ordinal.{0} :=
  BoundedFormulaω.qrank φ

/-- Quantifier rank of a sentence. -/
noncomputable abbrev Sentenceω.qrank (φ : L.Sentenceω) : Ordinal.{0} :=
  BoundedFormulaω.qrank φ

/-! ### Gate: the ω rank IS the upstream rank

Must close by `rfl` — that is what certifies this is the carrier-generic rank specialized at `ℕ`
rather than a parallel recursive copy that happens to agree. -/

example (φ : L.BoundedFormulaω α n) :
    BoundedFormulaω.qrank φ = BoundedFormulaInf.qrank φ := rfl

/-- The `ℕ` specialization lands in `Ordinal.{0}` exactly, with no lift. -/
noncomputable example (φ : L.BoundedFormulaω α n) : Ordinal.{0} := BoundedFormulaω.qrank φ

/-! ### Quantifier Rank Lemmas -/

namespace BoundedFormulaω

variable {α : Type*} {n : ℕ}

@[simp]
theorem qrank_falsum : (falsum : L.BoundedFormulaω α n).qrank = 0 := rfl

@[simp]
theorem qrank_bot : (⊥ : L.BoundedFormulaω α n).qrank = 0 := rfl

@[simp]
theorem qrank_equal (t₁ t₂ : L.Term (α ⊕ Fin n)) : (equal t₁ t₂).qrank = 0 := rfl

@[simp]
theorem qrank_rel {l : ℕ} (R : L.Relations l) (ts : Fin l → L.Term (α ⊕ Fin n)) :
    (rel R ts).qrank = 0 := rfl

@[simp]
theorem qrank_imp (φ ψ : L.BoundedFormulaω α n) :
    (imp φ ψ).qrank = max φ.qrank ψ.qrank := rfl

/-- Universal quantification adds 1. Kept in `+ 1` form: upstream states it with
`Order.succ`, and the two agree for ordinals. -/
@[simp]
theorem qrank_all (φ : L.BoundedFormulaω α (n + 1)) :
    (all φ).qrank = φ.qrank + 1 :=
  BoundedFormulaInf.qrank_all.trans (Order.succ_eq_add_one _)

@[simp]
theorem qrank_iSup (φs : ℕ → L.BoundedFormulaω α n) :
    (iSup φs).qrank = ⨆ k, (φs k).qrank := rfl

@[simp]
theorem qrank_iInf (φs : ℕ → L.BoundedFormulaω α n) :
    (iInf φs).qrank = ⨆ k, (φs k).qrank := rfl

/-- The top formula has rank 0. -/
@[simp]
theorem qrank_top : (⊤ : L.BoundedFormulaω α n).qrank = 0 := by
  simp only [Top.top, BoundedFormulaInf.verum, BoundedFormulaInf.not, qrank_imp,
    qrank_falsum, max_self]

/-- Negation preserves quantifier rank. -/
@[simp]
theorem qrank_not (φ : L.BoundedFormulaω α n) : φ.not.qrank = φ.qrank := by
  simp only [BoundedFormulaInf.not, BoundedFormulaInf.qrank_imp, BoundedFormulaInf.qrank_falsum,
      zero_le, sup_of_le_left]

/-- Conjunction takes max of ranks. -/
theorem qrank_and (φ ψ : L.BoundedFormulaω α n) :
    (φ.and ψ).qrank = max φ.qrank ψ.qrank := by
  simp only [BoundedFormulaω.and, qrank_not, qrank_imp, max_comm φ.qrank ψ.qrank]

/-- Disjunction takes max of ranks. -/
theorem qrank_or (φ ψ : L.BoundedFormulaω α n) :
    (φ.or ψ).qrank = max φ.qrank ψ.qrank := by
  simp only [BoundedFormulaω.or, qrank_not, qrank_imp]

/-- `qrank_and` for the lattice notation `⊓`. -/
@[simp]
theorem qrank_inf (φ ψ : L.BoundedFormulaω α n) :
    (φ ⊓ ψ).qrank = max φ.qrank ψ.qrank :=
  qrank_and φ ψ

/-- `qrank_or` for the lattice notation `⊔`. -/
@[simp]
theorem qrank_sup (φ ψ : L.BoundedFormulaω α n) :
    (φ ⊔ ψ).qrank = max φ.qrank ψ.qrank :=
  qrank_or φ ψ

/-- Existential quantification adds 1 to rank. Kept in `+ 1` form, as for `qrank_all`. -/
theorem qrank_ex (φ : L.BoundedFormulaω α (n + 1)) :
    φ.ex.qrank = φ.qrank + 1 := by
  simp only [BoundedFormulaInf.ex, qrank_not, qrank_all]

/-- The quantifier rank of einf is the sup of the family's ranks.

Note: This requires careful universe handling since `einf` encodes `ι` into `ℕ`,
which changes the universe of the supremum. We need `Small.{0} ι` (from `Encodable`)
for `Ordinal.le_iSup` to work at `Ordinal.{0}`. -/
theorem qrank_einf {ι : Type*} [Encodable ι] (φs : ι → L.BoundedFormulaω α n) :
    (einf φs).qrank = ⨆ i, (φs i).qrank := by
  have : Small.{0} ι := Countable.toSmall ι
  simp only [einf, qrank_iInf]
  apply le_antisymm
  · apply Ordinal.iSup_le; intro k
    match h : Encodable.decode (α := ι) k with
    | none => simp only [BoundedFormulaInf.qrank_top, zero_le]
    | some i => exact Ordinal.le_iSup _ i
  · apply Ordinal.iSup_le; intro i
    refine le_trans ?_ (Ordinal.le_iSup
      (fun k : ℕ => (match Encodable.decode (α := ι) k with
        | some i => φs i | none => ⊤).qrank) (Encodable.encode i))
    simp only [Encodable.encodek, Std.le_refl]

/-- The quantifier rank of esup is the sup of the family's ranks. -/
theorem qrank_esup {ι : Type*} [Encodable ι] (φs : ι → L.BoundedFormulaω α n) :
    (esup φs).qrank = ⨆ i, (φs i).qrank := by
  have : Small.{0} ι := Countable.toSmall ι
  simp only [esup, qrank_iSup]
  apply le_antisymm
  · apply Ordinal.iSup_le; intro k
    match h : Encodable.decode (α := ι) k with
    | none => simp only [BoundedFormulaInf.qrank_bot, zero_le]
    | some i => exact Ordinal.le_iSup _ i
  · apply Ordinal.iSup_le; intro i
    refine le_trans ?_ (Ordinal.le_iSup
      (fun k : ℕ => (match Encodable.decode (α := ι) k with
        | some i => φs i | none => ⊥).qrank) (Encodable.encode i))
    simp only [Encodable.encodek, Std.le_refl]

/-- `castLE` preserves quantifier rank. -/
theorem qrank_castLE {m n : ℕ} (h : m ≤ n) (φ : L.BoundedFormulaω α m) :
    (φ.castLE h).qrank = φ.qrank := by
  induction φ generalizing n with
  | falsum => rfl
  | equal => rfl
  | rel => rfl
  | imp φ ψ ihφ ihψ =>
    simp only [castLE, qrank_imp, ihφ h, ihψ h]
  | all φ ih =>
    simp only [castLE, qrank_all, ih (Nat.succ_le_succ h)]
  | iSup φs ih =>
    simp only [castLE, qrank_iSup]
    congr 1; funext i; exact ih i h
  | iInf φs ih =>
    simp only [castLE, qrank_iInf]
    congr 1; funext i; exact ih i h

end BoundedFormulaω

open BoundedFormulaω in
/-- `relabel` preserves quantifier rank. -/
theorem BoundedFormulaω.qrank_relabel {α β : Type w} {p : ℕ} (g : α → β ⊕ Fin p)
    {k : ℕ} (φ : L.BoundedFormulaω α k) :
    (φ.relabel g).qrank = φ.qrank := by
  induction φ generalizing p β with
  | falsum => rfl
  | equal => rfl
  | rel => rfl
  | imp φ ψ ihφ ihψ =>
    simp only [relabel, qrank_imp, ihφ g, ihψ g]
  | all φ ih =>
    simp only [relabel, qrank_all, qrank_castLE, ih g]
  | iSup φs ih =>
    simp only [relabel, qrank_iSup]
    congr 1; funext i; exact ih i g
  | iInf φs ih =>
    simp only [relabel, qrank_iInf]
    congr 1; funext i; exact ih i g

open BoundedFormulaω in
/-- `mapFreeVars` preserves quantifier rank: it renames free variables and leaves the bound
structure, so unlike `qrank_relabel` there is no `castLE` case. -/
theorem BoundedFormulaω.qrank_mapFreeVars {α β : Type u'} (f : α → β) {n : ℕ}
    (φ : L.BoundedFormulaω α n) : (φ.mapFreeVars f).qrank = φ.qrank := by
  induction φ with
  | falsum => rfl
  | equal => rfl
  | rel => rfl
  | imp φ ψ ihφ ihψ => simp only [mapFreeVars, qrank_imp, ihφ, ihψ]
  | all φ ih => simp only [mapFreeVars, qrank_all, ih]
  | iSup φs ih => simp only [mapFreeVars, qrank_iSup, ih]
  | iInf φs ih => simp only [mapFreeVars, qrank_iInf, ih]

/-- `openBounds` preserves quantifier rank: the universal case is `qrank_relabel`. -/
theorem qrank_openBounds : ∀ {n : ℕ} (φ : L.BoundedFormulaω Empty n),
    (BoundedFormulaω.openBounds φ).qrank = φ.qrank
  | _, .falsum => rfl
  | _, .equal _ _ => rfl
  | _, .rel _ _ => rfl
  | _, .imp φ ψ => by
    simp only [BoundedFormulaω.openBounds, Formulaω.qrank, BoundedFormulaω.qrank_imp,
      qrank_openBounds φ, qrank_openBounds ψ]
  | _, .all φ => by
    simp only [BoundedFormulaω.openBounds, Formulaω.qrank, BoundedFormulaω.qrank_all,
      BoundedFormulaω.qrank_relabel, qrank_openBounds φ]
  | _, .iSup φs => by
    simp only [BoundedFormulaω.openBounds, Formulaω.qrank, BoundedFormulaω.qrank_iSup]
    exact congrArg _ (funext fun i => qrank_openBounds (φs i))
  | _, .iInf φs => by
    simp only [BoundedFormulaω.openBounds, Formulaω.qrank, BoundedFormulaω.qrank_iInf]
    exact congrArg _ (funext fun i => qrank_openBounds (φs i))

/-! ### The first-order image has finite rank -/

/-- **The `Lω₁ω` image of a first-order bounded formula has finite quantifier rank.**  Atomic
formulas have rank `0`, implication takes the maximum, and a universal quantifier adds one, which
stays below `ω`.  Any language (function symbols allowed), any free-variable type. -/
theorem BoundedFormula.qrank_toLω_lt_omega0 {ι : Type*} {k : ℕ} (φ : L.BoundedFormula ι k) :
    φ.toLω.qrank < Ordinal.omega0 := by
  induction φ with
  | falsum | equal | rel =>
    simp only [BoundedFormula.toLω, BoundedFormulaω.qrank_falsum, BoundedFormulaω.qrank_equal,
      BoundedFormulaω.qrank_rel, Ordinal.omega0_pos]
  | imp _ _ ihφ ihψ =>
    simpa only [BoundedFormula.toLω, BoundedFormulaω.qrank_imp] using max_lt ihφ ihψ
  | all _ ih =>
    simpa only [BoundedFormula.toLω, BoundedFormulaω.qrank_all, ← Order.succ_eq_add_one] using
      Ordinal.isSuccLimit_omega0.succ_lt ih

/-! ### The rank is countable -/

/-- **Every `Lω₁ω` formula has countable quantifier rank.**  Atoms have rank `0`, implication
takes the maximum, a quantifier adds one, and the countable connectives take a supremum over `ℕ`,
which stays below `ω₁` by regularity of `ℵ₁`.  No hypothesis on the language. -/
theorem BoundedFormulaω.qrank_lt_omega1 {α : Type*} :
    ∀ {n : ℕ} (φ : L.BoundedFormulaω α n), φ.qrank < Ordinal.omega 1
  | _, .falsum => Ordinal.omega_pos 1
  | _, .equal _ _ => Ordinal.omega_pos 1
  | _, .rel _ _ => Ordinal.omega_pos 1
  | _, .imp φ ψ => by
    rw [qrank_imp]
    exact max_lt (qrank_lt_omega1 φ) (qrank_lt_omega1 ψ)
  | _, .all φ => by
    rw [qrank_all]
    exact (Cardinal.isSuccLimit_omega 1).add_one_lt (qrank_lt_omega1 φ)
  | _, .iSup φs => by
    rw [qrank_iSup]
    exact Ordinal.iSup_lt_omega_one fun k ↦ qrank_lt_omega1 (φs k)
  | _, .iInf φs => by
    rw [qrank_iInf]
    exact Ordinal.iSup_lt_omega_one fun k ↦ qrank_lt_omega1 (φs k)

/-- **Every `Lω₁ω` sentence has countable quantifier rank**: `BoundedFormulaω.qrank_lt_omega1`
for sentences. -/
theorem Sentenceω.qrank_lt_omega1 (φ : L.Sentenceω) : φ.qrank < Ordinal.omega 1 :=
  BoundedFormulaω.qrank_lt_omega1 φ

/-! ### Equivalence up to Quantifier Rank -/

/-- Two structures are equivalent up to quantifier rank α if they satisfy the same
Lω₁ω sentences of quantifier rank ≤ α.

This is a semantic relation that captures agreement on formulas of bounded complexity. -/
def EquivQRω (L : Language) (α : Ordinal.{0}) (M N : Type w)
    [L.Structure M] [L.Structure N] : Prop :=
  ∀ (φ : L.Sentenceω), φ.qrank ≤ α → (Sentenceω.Realize φ M ↔ Sentenceω.Realize φ N)

namespace EquivQRω

variable {L : Language.{u, v}}
variable {M : Type w} [L.Structure M]
variable {N : Type w} [L.Structure N]
variable {P : Type w} [L.Structure P]

/-- Equivalence up to quantifier rank is reflexive. -/
theorem refl (α : Ordinal) : EquivQRω L α M M := fun _ _ => Iff.rfl

/-- Equivalence up to quantifier rank is symmetric. -/
theorem symm (h : EquivQRω L α M N) : EquivQRω L α N M :=
  fun φ hφ => (h φ hφ).symm

/-- Equivalence up to quantifier rank is transitive. -/
theorem trans (h₁ : EquivQRω L α M N) (h₂ : EquivQRω L α N P) : EquivQRω L α M P :=
  fun φ hφ => (h₁ φ hφ).trans (h₂ φ hφ)

/-- Equivalence at higher rank implies equivalence at lower rank. -/
theorem monotone {α β : Ordinal} (hαβ : α ≤ β) (h : EquivQRω L β M N) :
    EquivQRω L α M N := fun φ hφ => h φ (le_trans hφ hαβ)

/-- Equivalence at rank 0 means agreement on all quantifier-free sentences. -/
theorem zero_iff_agree_atomic : EquivQRω L 0 M N ↔
    ∀ φ : L.Sentenceω, φ.qrank = 0 →
      (Sentenceω.Realize φ M ↔ Sentenceω.Realize φ N) := by
  constructor
  · intro h φ hφ; exact h φ (le_of_eq hφ)
  · intro h φ hφ; exact h φ (nonpos_iff_eq_zero.mp hφ)

end EquivQRω

end Language

end FirstOrder

end

end _Consolidated_009

-- Source: InfinitaryLogic.Lomega1omega.Theory
section _Consolidated_010

/-!
# Lω₁ω Theories and Semantic Entailment

This file defines theories, models, semantic entailment, and elementary equivalence
in Lω₁ω (countable infinitary logic with countable conjunctions/disjunctions).

## Main Definitions

- `Theoryω`: A theory in Lω₁ω is a set of sentences.
- `Theoryω.Model`: A structure M is a model of theory T if it satisfies all sentences in T.
- `Theoryω.IsSatisfiableIn`: T has a model in a selected carrier universe.
- `LomegaEquiv`: Lω₁ω-elementary equivalence between structures.

## Main Results

- `Theoryω.Model.empty`: The empty theory has every structure as a model.
- `Theoryω.Model.mono`: Models are monotone: if T ⊆ T' and M ⊨ T', then M ⊨ T.
- `LomegaEquiv.refl`, `LomegaEquiv.symm`, `LomegaEquiv.trans`: LomegaEquiv is an equivalence
relation.
- `LomegaEquiv.of_equiv`: Isomorphic structures are Lω₁ω-equivalent.
- `Formulaω.realize_comp_equiv`: realization of a formula is invariant under isomorphisms, the
  formula-level form of `BoundedFormulaω.realize_equiv` (`Lomega1omega/Semantics.lean`).

## References

- [Mar16]
- [KK04]

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v w w'

namespace FirstOrder

namespace Language

variable {L : Language.{u, v}}

open FirstOrder Structure

/-! ### Theories -/

/-- A theory in Lω₁ω is a set of Lω₁ω sentences. -/
abbrev Theoryω (L : Language.{u, v}) := Set L.Sentenceω

namespace Theoryω

variable {T T' : L.Theoryω} {φ : L.Sentenceω}

/-- A structure M is a model of theory T if it satisfies all sentences in T. -/
def Model (T : L.Theoryω) (M : Type w) [L.Structure M] : Prop :=
  ∀ φ ∈ T, Sentenceω.Realize φ M

/-- The empty theory has every structure as a model. -/
theorem Model.empty (M : Type w) [L.Structure M] : Model (∅ : L.Theoryω) M := by
  intro φ hφ
  exact False.elim (Set.notMem_empty φ hφ)

/-- If T ⊆ T' and M ⊨ T', then M ⊨ T. -/
theorem Model.mono (h : T ⊆ T') {M : Type w} [L.Structure M] (hM : T'.Model M) : T.Model M :=
  fun φ hφ => hM φ (h hφ)

/-- **Satisfiability in a selected carrier universe.**

The final universe parameter is part of the semantic specification:
`IsSatisfiableIn.{u, v, w} T` asks for a model whose carrier lies in `Type w`, independently of the
universes `u`, `v` of the language.  Use this form when a construction chooses the model universe;
the older `IsSatisfiable` below is its universe-zero specialization. -/
def IsSatisfiableIn (T : L.Theoryω) : Prop :=
  ∃ (M : Type w) (_ : L.Structure M) (_ : Nonempty M), T.Model M

/-- **Finite satisfiability in a selected carrier universe** — every ordinarily finite subtheory
has a model in `Type w`. -/
def IsFinitelySatisfiableIn (T : L.Theoryω) : Prop :=
  ∀ T₀ ⊆ T, T₀.Finite → IsSatisfiableIn.{u, v, w} T₀

/-- **Satisfiability**, named rather than written out.  The existential-model statement was
repeated at every compactness site; spelling it out invites confusing *ordinary* finite
satisfiability with the `A`-finite kind, which are different hypotheses.  Named after Mathlib's
`Theory.IsSatisfiable` for the finitary case.

This published predicate retains its original universe-zero meaning.  Constructions that select a
different model universe should use `IsSatisfiableIn`. -/
def IsSatisfiable (T : L.Theoryω) : Prop :=
  ∃ (M : Type) (_ : L.Structure M) (_ : Nonempty M), T.Model M

/-- **Finite satisfiability** — every *ordinarily* finite subtheory has a model.  Contrast
`AFinitelySatisfiable`, the Barwise premise, which quantifies over `A`-finite subtheories
instead; at `A = HF` the two coincide, and nowhere else. -/
def IsFinitelySatisfiable (T : L.Theoryω) : Prop :=
  ∀ T₀ ⊆ T, T₀.Finite → T₀.IsSatisfiable

/-- The published satisfiability predicate is exactly the universe-zero specialization. -/
theorem isSatisfiableIn_zero_iff {T : L.Theoryω} :
    IsSatisfiableIn.{u, v, 0} T ↔ T.IsSatisfiable := Iff.rfl

/-- The published finite-satisfiability predicate is exactly the universe-zero specialization. -/
theorem isFinitelySatisfiableIn_zero_iff {T : L.Theoryω} :
    IsFinitelySatisfiableIn.{u, v, 0} T ↔ T.IsFinitelySatisfiable := Iff.rfl

/-- Satisfiability in a fixed carrier universe is monotone under shrinking the theory. -/
theorem IsSatisfiableIn.mono {T T' : L.Theoryω} (h : T ⊆ T')
    (hT' : IsSatisfiableIn.{u, v, w} T') : IsSatisfiableIn.{u, v, w} T := by
  obtain ⟨M, inst, ne, hM⟩ := hT'
  exact ⟨M, inst, ne, hM.mono h⟩

theorem IsSatisfiable.mono {T T' : L.Theoryω} (h : T ⊆ T') (hT' : T'.IsSatisfiable) :
    T.IsSatisfiable := by
  obtain ⟨M, inst, ne, hM⟩ := hT'
  exact ⟨M, inst, ne, hM.mono h⟩

/-- **Ordinary compactness for `L`**: finite satisfiability implies satisfiability, for every
theory.

Named as a property of the language because it is repeatedly assumed as a hypothesis — the EM
and Morley–Hanf pipelines each carried this predicate written out in full, which obscured that
they were assuming the same thing.  "Ordinary" marks the contrast with
`AFinitelySatisfiable`: this quantifies over *externally finite* subtheories, so for `Lω₁ω` it
is a strong assumption that generally fails, and it is supplied as an oracle rather than
proved. -/
def OrdinaryCompactness (L : Language.{u, v}) : Prop :=
  ∀ T : L.Theoryω, T.IsFinitelySatisfiable → T.IsSatisfiable

open Classical in
/-- **A countable theory as one sentence**: the countable conjunction of an enumeration (a
tautology for the empty theory). Realization is exactly theory modelhood
(`realize_conjunction_iff`), so single-sentence results transport to countable theories. -/
noncomputable def conjunction (T : L.Theoryω) (hT : T.Countable) : L.Sentenceω :=
  if h : T.Nonempty then BoundedFormulaω.iInf (hT.exists_eq_range h).choose
  else BoundedFormulaω.imp BoundedFormulaω.falsum BoundedFormulaω.falsum

/-- Realizing the conjunction of a countable theory is modeling the theory. -/
theorem realize_conjunction_iff (T : L.Theoryω) (hT : T.Countable)
    (M : Type w) [L.Structure M] :
    Sentenceω.Realize (T.conjunction hT) M ↔ T.Model M := by
  classical
  rw [Theoryω.conjunction]
  split_ifs with h
  · have hrange : T = Set.range (hT.exists_eq_range h).choose :=
      (hT.exists_eq_range h).choose_spec
    show BoundedFormulaω.Realize _ (Empty.elim : Empty → M) Fin.elim0 ↔ _
    rw [BoundedFormulaω.realize_iInf]
    constructor
    · intro hall σ hσ
      rw [hrange] at hσ
      obtain ⟨n, rfl⟩ := hσ
      exact hall n
    · intro hmodel n
      exact hmodel _ (hrange.symm.subset (Set.mem_range_self n))
  · rw [Set.not_nonempty_iff_eq_empty] at h
    subst h
    refine iff_of_true ?_ (Model.empty M)
    show BoundedFormulaω.Realize _ (Empty.elim : Empty → M) Fin.elim0
    rw [BoundedFormulaω.realize_imp]
    exact fun hf => hf

end Theoryω

/-! ### Isomorphism Invariance of Realization -/

/-- `BoundedFormulaω.realize_equiv` at the level of formulas: truth of a formula is transported
along an isomorphism `e : M ≃[L] N`, the assignment composed with `e`. -/
theorem Formulaω.realize_comp_equiv {M N : Type w} [L.Structure M] [L.Structure N]
    (e : M ≃[L] N) {β : Type*} (φ : L.Formulaω β) (v : β → M) :
    φ.Realize v ↔ φ.Realize (⇑e ∘ v) := by
  simpa only [Formulaω.realize_def, comp_fin_elim0] using
    BoundedFormulaω.realize_equiv e φ v Fin.elim0

/-! ### Lω₁ω Elementary Equivalence -/

/-- Two structures are Lω₁ω-elementarily equivalent if they satisfy the same Lω₁ω sentences. -/
def LomegaEquiv (L : Language) (M N : Type*) [L.Structure M] [L.Structure N] : Prop :=
  ∀ φ : L.Sentenceω, Sentenceω.Realize φ M ↔ Sentenceω.Realize φ N

namespace LomegaEquiv

variable {M : Type w} [L.Structure M]
variable {N : Type w'} [L.Structure N]
variable {P : Type*} [L.Structure P]

/-- Lω₁ω-equivalence is reflexive. -/
theorem refl : LomegaEquiv L M M := fun _ => Iff.rfl

/-- Lω₁ω-equivalence is symmetric. -/
theorem symm (h : LomegaEquiv L M N) : LomegaEquiv L N M := fun φ => (h φ).symm

/-- Lω₁ω-equivalence is transitive. -/
theorem trans (h₁ : LomegaEquiv L M N) (h₂ : LomegaEquiv L N P) : LomegaEquiv L M P :=
  fun φ => (h₁ φ).trans (h₂ φ)

/-- Isomorphic structures are Lω₁ω-equivalent.

The proof transports variable assignments along the isomorphism using
`BoundedFormulaω.realize_equiv`, then observes that `e ∘ Empty.elim = Empty.elim`
and `e ∘ Fin.elim0 = Fin.elim0` since both domains are empty. -/
theorem of_equiv {M N : Type w} [L.Structure M] [L.Structure N] (e : M ≃[L] N) :
    LomegaEquiv L M N := by
  intro φ
  have h := BoundedFormulaω.realize_equiv e φ (Empty.elim : Empty → M) (Fin.elim0 : Fin 0 → M)
  rwa [comp_empty_elim e, comp_fin_elim0 e] at h

end LomegaEquiv

/-! ### Invariance under Isomorphism -/

/-- Models of a theory are preserved under isomorphism. -/
theorem Theoryω.Model.of_equiv {T : L.Theoryω} {M N : Type w} [L.Structure M]
    [L.Structure N] (hM : T.Model M) (e : M ≃[L] N) : T.Model N := by
  intro φ hφ
  have h := LomegaEquiv.of_equiv e φ
  exact h.mp (hM φ hφ)

end Language

end FirstOrder

end

end _Consolidated_010

-- Source: InfinitaryLogic.Lomega1omega.Entailment
section _Consolidated_011

/-!
# Semantic entailment for `L_{ω₁ω}` (issue #8 kernel step 1)

The frozen entailment convention of the Craig interpolation arc (`docs/craig-audit.md` §2):
set-level entailment is the primitive, carriers are `Type 0`, and models are **nonempty**
(standard model theory; forced here because the fresh-constant elimination arguments expand a
base structure by constant interpretations, which no empty carrier admits).

`Language.{0,0}` throughout, per the arc's D2 freeze.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder

namespace Language

variable {L : Language.{0, 0}}

/-- **Semantic entailment from a theory** (the primitive form): every nonempty `Type 0` model
of `T` realizes `ψ`. -/
def Theoryω.Entails (T : L.Theoryω) (ψ : L.Sentenceω) : Prop :=
  ∀ (M : Type) [L.Structure M] [Nonempty M], T.Model M → Sentenceω.Realize ψ M

/-- **Semantic entailment between sentences** — the headline convention, derived from the
set-level primitive. -/
def Sentenceω.Entails (φ ψ : L.Sentenceω) : Prop :=
  Theoryω.Entails {φ} ψ

namespace Theoryω

variable {T T' : L.Theoryω} {φ ψ χ : L.Sentenceω}

theorem entails_of_mem (h : φ ∈ T) : T.Entails φ :=
  fun _M _ _ hM => hM φ h

/-- Entailment is monotone in the theory. -/
theorem Entails.mono (h : T.Entails φ) (hT : T ⊆ T') : T'.Entails φ :=
  fun _M _ _ hM => h _M (hM.mono hT)

/-- Cut: an entailed sentence can be added to the premises without changing entailments. -/
theorem Entails.cut (hφ : T.Entails φ) (hψ : (insert φ T).Entails ψ) : T.Entails ψ :=
  fun M _ _ hM => hψ M fun χ hχ => by
    rcases Set.mem_insert_iff.mp hχ with rfl | hχ
    · exact hφ M hM
    · exact hM χ hχ

end Theoryω

namespace Sentenceω

variable {φ ψ χ : L.Sentenceω}

theorem Entails.refl (φ : L.Sentenceω) : φ.Entails φ :=
  Theoryω.entails_of_mem rfl

theorem entails_iff :
    φ.Entails ψ ↔ ∀ (M : Type) [L.Structure M] [Nonempty M],
      Sentenceω.Realize φ M → Sentenceω.Realize ψ M := by
  constructor
  · intro h M _ _ hφ
    exact h M fun χ hχ => Set.mem_singleton_iff.mp hχ ▸ hφ
  · intro h M _ _ hM
    exact h M (hM φ rfl)

theorem Entails.trans (h₁ : φ.Entails ψ) (h₂ : ψ.Entails χ) : φ.Entails χ :=
  entails_iff.mpr fun M _ _ hφ => entails_iff.mp h₂ M (entails_iff.mp h₁ M hφ)

end Sentenceω

end Language

end FirstOrder

end

end _Consolidated_011
