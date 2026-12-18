/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import InfinitaryLogic.Lomega1omega.All
public import InfinitaryLogic.Scott.Part01
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Fintype.Quotient
public import Mathlib.Data.Set.Countable
public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.ModelTheory.Encoding
public import Mathlib.Order.Zorn

/-!
# `InfinitaryLogic.Methods.Part01`

Consolidated from 14 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: InfinitaryLogic.Methods.EM.Indiscernible
section _Consolidated_001

/-!
# Indiscernible Sequences for Lω₁ω

A sequence `(aᵢ)_{i ∈ I}` in a model M is Lω₁ω-indiscernible if for every
n-variable formula and every two strictly increasing n-tuples from I, the
formula holds on one iff it holds on the other.

Standalone API — does not advance the Hanf boundary.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v w

namespace FirstOrder.Language

variable {L : Language.{u, v}}

section Indiscernible

variable {I : Type w} [LinearOrder I] {M : Type*} [L.Structure M]

/-- A sequence `a : I → M` is Lω₁ω-indiscernible if for every n-variable
formula φ (no free variables) and every two strictly increasing maps
`s t : Fin n → I`, the formula holds on `a ∘ s` iff on `a ∘ t`. -/
def IsLomega1omegaIndiscernible (a : I → M) : Prop :=
  ∀ (n : ℕ) (φ : L.BoundedFormulaω Empty n)
    (s : Fin n → I) (_ : StrictMono s)
    (t : Fin n → I) (_ : StrictMono t),
    letI := ‹L.Structure M›
    φ.Realize (Empty.elim : Empty → M) (a ∘ s) ↔
    φ.Realize (Empty.elim : Empty → M) (a ∘ t)

/-- `IsLomega1omegaIndiscernibleOn a Γ` is the `Γ`-restricted form: the
indiscernibility equivalence is required only for formulas whose sigma-pair
lies in `Γ ⊆ Σ n, L.BoundedFormulaω Empty n`. Strictly weaker than
`IsLomega1omegaIndiscernible a` (which is the `Γ = Set.univ` case).

Motivation: the EM pipeline only uses indiscernibility on the countable
family `Set.range s` for a chosen formula enumeration `s`, not on all
Lω₁ω formulas. Weakening to the restricted form lets callers supply the
genuinely-needed hypothesis rather than the stronger full indiscernibility. -/
def IsLomega1omegaIndiscernibleOn (a : I → M)
    (Γ : Set (Σ n, L.BoundedFormulaω Empty n)) : Prop :=
  ∀ {n : ℕ} {φ : L.BoundedFormulaω Empty n}, ⟨n, φ⟩ ∈ Γ →
    ∀ (s t : Fin n → I), StrictMono s → StrictMono t →
      letI := ‹L.Structure M›
      φ.Realize (Empty.elim : Empty → M) (a ∘ s) ↔
      φ.Realize (Empty.elim : Empty → M) (a ∘ t)

/-- Full indiscernibility implies restricted indiscernibility on any family. -/
theorem IsLomega1omegaIndiscernible.toOn {a : I → M}
    (h : IsLomega1omegaIndiscernible (L := L) a)
    (Γ : Set (Σ n, L.BoundedFormulaω Empty n)) :
    IsLomega1omegaIndiscernibleOn (L := L) a Γ := by
  intro n φ _ s t hs ht
  exact h n φ s hs t ht

/-- Restricting an `On`-indiscernible sequence to a sub-order preserves
restricted indiscernibility on the same family. -/
theorem IsLomega1omegaIndiscernibleOn.restrict {a : I → M}
    {Γ : Set (Σ n, L.BoundedFormulaω Empty n)}
    (h : IsLomega1omegaIndiscernibleOn (L := L) a Γ)
    {J : Type*} [LinearOrder J] (e : J ↪o I) :
    IsLomega1omegaIndiscernibleOn (L := L) (a ∘ e) Γ := by
  intro n φ hφ s t hs ht
  exact h hφ (e ∘ s) (e ∘ t) (e.strictMono.comp hs) (e.strictMono.comp ht)

/-- Reindexing an `On`-indiscernible sequence by an order isomorphism
preserves restricted indiscernibility on the same family. -/
theorem IsLomega1omegaIndiscernibleOn.reindex {a : I → M}
    {Γ : Set (Σ n, L.BoundedFormulaω Empty n)}
    (h : IsLomega1omegaIndiscernibleOn (L := L) a Γ)
    {J : Type*} [LinearOrder J] (e : J ≃o I) :
    IsLomega1omegaIndiscernibleOn (L := L) (a ∘ e) Γ :=
  h.restrict e.toOrderEmbedding

/-- Monotonicity: shrinking the formula family preserves restricted
indiscernibility. -/
theorem IsLomega1omegaIndiscernibleOn.mono {a : I → M}
    {Γ Γ' : Set (Σ n, L.BoundedFormulaω Empty n)} (hΓ : Γ ⊆ Γ')
    (h : IsLomega1omegaIndiscernibleOn (L := L) a Γ') :
    IsLomega1omegaIndiscernibleOn (L := L) a Γ := by
  intro n φ hφ s t hs ht
  exact h (hΓ hφ) s t hs ht

/-- Restricted form of the calling-convention lemma: the restricted
indiscernibility hypothesis restated with the formula preceding the tuples. -/
theorem IsLomega1omegaIndiscernibleOn.iff_realize {a : I → M}
    {Γ : Set (Σ n, L.BoundedFormulaω Empty n)}
    (h : IsLomega1omegaIndiscernibleOn (L := L) a Γ)
    {n : ℕ} (φ : L.BoundedFormulaω Empty n) (hφ : ⟨n, φ⟩ ∈ Γ)
    {s t : Fin n → I} (hs : StrictMono s) (ht : StrictMono t) :
    letI := ‹L.Structure M›
    φ.Realize (Empty.elim : Empty → M) (a ∘ s) ↔
    φ.Realize (Empty.elim : Empty → M) (a ∘ t) :=
  h hφ s t hs ht

/-- Restricting an indiscernible sequence to a sub-order. -/
theorem IsLomega1omegaIndiscernible.restrict {a : I → M}
    (h : IsLomega1omegaIndiscernible (L := L) a)
    {J : Type*} [LinearOrder J] (e : J ↪o I) :
    IsLomega1omegaIndiscernible (L := L) (a ∘ e) :=
  fun n φ s hs t ht => h n φ (e ∘ s) (e.strictMono.comp hs) (e ∘ t) (e.strictMono.comp ht)

/-- For a 1-variable formula, truth is the same at any two indices. -/
theorem IsLomega1omegaIndiscernible.unary_const {a : I → M}
    (h : IsLomega1omegaIndiscernible (L := L) a)
    (φ : L.BoundedFormulaω Empty 1) (i j : I) :
    letI := ‹L.Structure M›
    φ.Realize (Empty.elim : Empty → M) (fun _ => a i) ↔
    φ.Realize (Empty.elim : Empty → M) (fun _ => a j) :=
  h 1 φ (fun _ => i) (fun x y h => absurd h (by omega))
       (fun _ => j) (fun x y h => absurd h (by omega))

/-- The indiscernibility hypothesis, restated with the formula `φ` preceding the
tuples (a more natural calling convention than the universal form used by the
underlying definition). -/
theorem IsLomega1omegaIndiscernible.iff_realize {a : I → M}
    (h : IsLomega1omegaIndiscernible (L := L) a)
    {n : ℕ} (φ : L.BoundedFormulaω Empty n)
    {s t : Fin n → I} (hs : StrictMono s) (ht : StrictMono t) :
    letI := ‹L.Structure M›
    φ.Realize (Empty.elim : Empty → M) (a ∘ s) ↔
    φ.Realize (Empty.elim : Empty → M) (a ∘ t) :=
  h n φ s hs t ht

/-- The indiscernibility hypothesis, stated for bundled increasing tuples
`s t : Fin n ↪o I`. This is the natural form for working with order embeddings
of `Fin n` into the index set. -/
theorem IsLomega1omegaIndiscernible.iff_realize_of_orderEmbedding {a : I → M}
    (h : IsLomega1omegaIndiscernible (L := L) a)
    {n : ℕ} (φ : L.BoundedFormulaω Empty n) (s t : Fin n ↪o I) :
    letI := ‹L.Structure M›
    φ.Realize (Empty.elim : Empty → M) (a ∘ s) ↔
    φ.Realize (Empty.elim : Empty → M) (a ∘ t) :=
  h n φ s s.strictMono t t.strictMono

/-- Pre-composing an indiscernible sequence by an order isomorphism yields an
indiscernible sequence. A direct corollary of `restrict` via
`OrderIso.toOrderEmbedding`. -/
theorem IsLomega1omegaIndiscernible.reindex {a : I → M}
    (h : IsLomega1omegaIndiscernible (L := L) a)
    {J : Type*} [LinearOrder J] (e : J ≃o I) :
    IsLomega1omegaIndiscernible (L := L) (a ∘ e) :=
  h.restrict e.toOrderEmbedding

/-- For a 2-variable formula, truth is the same on any two strictly increasing
pairs from the indiscernible sequence. The binary analogue of `unary_const`. -/
theorem IsLomega1omegaIndiscernible.pair_const {a : I → M}
    (h : IsLomega1omegaIndiscernible (L := L) a)
    (φ : L.BoundedFormulaω Empty 2) {i₁ i₂ j₁ j₂ : I}
    (hi : i₁ < i₂) (hj : j₁ < j₂) :
    letI := ‹L.Structure M›
    φ.Realize (Empty.elim : Empty → M) (a ∘ ![i₁, i₂]) ↔
    φ.Realize (Empty.elim : Empty → M) (a ∘ ![j₁, j₂]) := by
  have aux : ∀ {p q : I}, p < q → StrictMono (![p, q] : Fin 2 → I) := by
    intro p q hpq x y hxy
    match x, y with
    | 0, 0 => exact absurd hxy (by decide)
    | 0, 1 => simpa only [Fin.isValue, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_fin_one, gt_iff_lt] using hpq
    | 1, 0 => exact absurd hxy (by decide)
    | 1, 1 => exact absurd hxy (by decide)
  exact h 2 φ ![i₁, i₂] (aux hi) ![j₁, j₂] (aux hj)

end Indiscernible

end FirstOrder.Language

end

end _Consolidated_001

-- Source: InfinitaryLogic.Methods.EM.Template
section _Consolidated_002

/-!
# Ehrenfeucht–Mostowski templates for Lω₁ω

This file introduces the intermediate object that bridges Lω₁ω-indiscernible
sequences and Ehrenfeucht–Mostowski (EM) stretching: a *template* assigns to
each `n` and each formula `φ : L.BoundedFormulaω Empty n` the truth value of
`φ` on increasing `n`-tuples drawn from an indiscernible sequence. A second
sequence `b : J → N` *realizes* the template if its truth values on increasing
tuples agree with the template's.

## Main definitions

- `Lomega1omegaTemplate L`: a template for an Lω₁ω formula language `L`,
  i.e. an assignment `φ ↦ Prop` for every `φ : L.BoundedFormulaω Empty n`.
- `Lomega1omegaTemplate.RealizesOn T b`: a sequence `b : J → N` realizes the
  template `T` if every formula's truth value on every strictly increasing
  tuple from `J` agrees with `T φ`.
- `IsLomega1omegaIndiscernible.template`: the template induced by an
  indiscernible sequence, defined existentially (so well-defined without any
  extra assumption on the index set).

## Main results

- `IsLomega1omegaIndiscernible.template_truth_iff`: well-definedness — the
  template's value at `φ` agrees with `φ.Realize (a ∘ s)` for any strictly
  increasing tuple `s`. Uses `iff_realize` from `Indiscernible.lean`.
- `IsLomega1omegaIndiscernible.realizesTemplate`: an indiscernible sequence
  realizes its own template.
- `IsLomega1omegaIndiscernible.realizesTemplate_restrict`: restricting the
  index set along an order embedding still realizes the *same* template.
- `IsLomega1omegaIndiscernible.template_reindex`: reindexing along an order
  isomorphism produces a definitionally equal template.

This file does **not** prove anything about EM stretching itself; it only sets
up the template object and its basic invariance properties.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v w

namespace FirstOrder.Language

variable {L : Language.{u, v}}

/-- A template for the language `L` of Lω₁ω formulas: an assignment of a truth
value to every Lω₁ω formula in every arity, with no free variables. Intended to
record the "common truth value on increasing `n`-tuples" of an indiscernible
sequence. -/
@[ext]
structure Lomega1omegaTemplate (L : Language.{u, v}) where
  /-- The truth value assigned to a formula. -/
  truth : ∀ {n : ℕ}, L.BoundedFormulaω Empty n → Prop

namespace Lomega1omegaTemplate

variable {N : Type*} [L.Structure N] {J : Type*} [LinearOrder J]

/-- A sequence `b : J → N` realizes a template `T` if for every formula `φ` and
every strictly increasing `n`-tuple `t : Fin n → J`, the truth value of `φ` on
`b ∘ t` agrees with `T.truth φ`. -/
def RealizesOn (T : Lomega1omegaTemplate L) (b : J → N) : Prop :=
  ∀ {n : ℕ} (φ : L.BoundedFormulaω Empty n) {t : Fin n → J} (_ : StrictMono t),
    T.truth φ ↔ φ.Realize (Empty.elim : Empty → N) (b ∘ t)

end Lomega1omegaTemplate

/-- Template associated with a bare sequence `a : I → M` — same body as
`IsLomega1omegaIndiscernible.template` but without the indiscernibility
hypothesis (the existing definition discards that hypothesis in its data
anyway). Used by the restricted-indiscernibility API (`_on` variants). -/
def templateOfSeq {I : Type w} [LinearOrder I] {M : Type*} [L.Structure M]
    (a : I → M) : Lomega1omegaTemplate L where
  truth {n} φ :=
    letI := ‹L.Structure M›
    ∃ s : Fin n → I, StrictMono s ∧ φ.Realize (Empty.elim : Empty → M) (a ∘ s)

namespace IsLomega1omegaIndiscernible

variable {I : Type w} [LinearOrder I] {M : Type*} [L.Structure M]

/-- The template induced by an indiscernible sequence: the truth value at `φ`
is the existential statement that some strictly increasing `n`-tuple in `I`
makes `φ` true. By indiscernibility (see `template_truth_iff`) this is
equivalent to "every such tuple makes `φ` true", and to "any specific witness
makes `φ` true". -/
def template {a : I → M}
    (_ : IsLomega1omegaIndiscernible (L := L) a) :
    Lomega1omegaTemplate L where
  truth {n} φ :=
    letI := ‹L.Structure M›
    ∃ s : Fin n → I, StrictMono s ∧ φ.Realize (Empty.elim : Empty → M) (a ∘ s)

/-- The hypothesis-bearing `template` equals the bare `templateOfSeq`. Proof
is `rfl` because the existing `template` discards its indiscernibility
argument in its data. -/
theorem template_eq_templateOfSeq {a : I → M}
    (h : IsLomega1omegaIndiscernible (L := L) a) :
    h.template = templateOfSeq (L := L) a := rfl

/-- Well-definedness of `template`: the template's value at `φ` equals the
truth value of `φ` on any specific strictly increasing tuple. This is the
existential-vs-universal collapse provided by indiscernibility. -/
theorem template_truth_iff {a : I → M}
    (h : IsLomega1omegaIndiscernible (L := L) a)
    {n : ℕ} (φ : L.BoundedFormulaω Empty n)
    {s : Fin n → I} (hs : StrictMono s) :
    letI := ‹L.Structure M›
    h.template.truth φ ↔ φ.Realize (Empty.elim : Empty → M) (a ∘ s) := by
  refine ⟨?_, fun hφ => ⟨s, hs, hφ⟩⟩
  rintro ⟨t, ht, hφ⟩
  exact (h.iff_realize φ ht hs).mp hφ

/-- An indiscernible sequence realizes its own template. -/
theorem realizesTemplate {a : I → M}
    (h : IsLomega1omegaIndiscernible (L := L) a) :
    h.template.RealizesOn a := by
  intro n φ t ht
  exact h.template_truth_iff φ ht

/-- Restricting an indiscernible sequence to a sub-order along an order
embedding `e : J ↪o I` produces a sequence that realizes the **same** template
as the original. (The template object is built from `h`, not `h.restrict e`.) -/
theorem realizesTemplate_restrict {a : I → M}
    (h : IsLomega1omegaIndiscernible (L := L) a)
    {J : Type*} [LinearOrder J] (e : J ↪o I) :
    h.template.RealizesOn (a ∘ e) := by
  intro n φ t ht
  -- `e ∘ t : Fin n → I` is strictly increasing, so we can use it as a witness.
  have heT : StrictMono (e ∘ t) := e.strictMono.comp ht
  have := h.template_truth_iff φ heT
  simpa only [Function.comp_assoc] using this

/-- Reindexing an indiscernible sequence by an order isomorphism `e : J ≃o I`
produces a sequence that realizes the same template. -/
theorem realizesTemplate_reindex {a : I → M}
    (h : IsLomega1omegaIndiscernible (L := L) a)
    {J : Type*} [LinearOrder J] (e : J ≃o I) :
    h.template.RealizesOn (a ∘ e) :=
  h.realizesTemplate_restrict e.toOrderEmbedding

/-- Reindexing an indiscernible sequence by an order isomorphism produces a
template equal to the original. (Restricting along a non-surjective order
embedding generally does *not* produce an equal template — only the realisation
direction is preserved; see `realizesTemplate_restrict`.) -/
theorem template_reindex {a : I → M}
    (h : IsLomega1omegaIndiscernible (L := L) a)
    {J : Type*} [LinearOrder J] (e : J ≃o I) :
    (h.reindex e).template = h.template := by
  ext n φ
  refine ⟨?_, ?_⟩
  · rintro ⟨s, hs, hφ⟩
    refine ⟨e ∘ s, e.strictMono.comp hs, ?_⟩
    simpa only [Function.comp_assoc] using hφ
  · rintro ⟨t, ht, hφ⟩
    refine ⟨e.symm ∘ t, e.symm.strictMono.comp ht, ?_⟩
    have hcomp : (a ∘ e) ∘ (e.symm ∘ t) = a ∘ t := by
      funext i
      simp only [Function.comp, OrderIso.apply_symm_apply]
    simpa only [hcomp] using hφ

end IsLomega1omegaIndiscernible

/-! ### Restricted-indiscernibility API for `templateOfSeq` -/

namespace IsLomega1omegaIndiscernibleOn

variable {I : Type w} [LinearOrder I] {M : Type*} [L.Structure M]

/-- Restricted `template_truth_iff`: the `templateOfSeq`'s value at a
formula `φ ∈ Γ` equals the truth value of `φ` on any strictly-increasing
tuple, provided the source sequence is restricted-indiscernible on `Γ`.

This mirrors `IsLomega1omegaIndiscernible.template_truth_iff` but uses the
weaker `IsLomega1omegaIndiscernibleOn` hypothesis and compares against
`templateOfSeq a` (the hypothesis-free template). -/
theorem templateOfSeq_truth_iff {a : I → M}
    {Γ : Set (Σ n, L.BoundedFormulaω Empty n)}
    (h : IsLomega1omegaIndiscernibleOn (L := L) a Γ)
    {n : ℕ} {φ : L.BoundedFormulaω Empty n} (hφ : ⟨n, φ⟩ ∈ Γ)
    {s : Fin n → I} (hs : StrictMono s) :
    (templateOfSeq (L := L) a).truth φ ↔
      φ.Realize (Empty.elim : Empty → M) (a ∘ s) := by
  refine ⟨?_, fun hR => ⟨s, hs, hR⟩⟩
  rintro ⟨t, ht, hR⟩
  exact (h.iff_realize φ hφ ht hs).mp hR

end IsLomega1omegaIndiscernibleOn

end FirstOrder.Language

end

end _Consolidated_002

-- Source: InfinitaryLogic.Methods.GeneratedSublanguage
section _Consolidated_003

/-!
# The function-generated sublanguage of an `L_{ω₁ω}` formula

Countability plumbing for the Morley–Hanf chain: the local EM tower requires countably many
*function* symbols, but the honest residual statements assume only countably many *relation*
symbols. This file removes the gap: every `L_{ω₁ω}` formula mentions only countably many
function symbols (`functionsIn` + `functionsIn_countable` — formulas are countably-branching
well-founded trees), so the construction can run in the **generated sublanguage** `funSublang F`
(the mentioned functions as a subtype, ALL relations kept — their countability is ambient), and
the formula restricts to it (`restrictFuns`) with `mapLanguage (funSublangIncl F)` as a left
inverse. Downstream (`LocalEMOmegaResidual.lean`) the sublanguage EM model is expanded back to
the full language.

Pure syntax + set-countability; no EM, no local stack, no `Conditional/`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

variable {L : Language.{0, 0}}

/-! ## Function symbols mentioned by a term / formula -/

/-- The function symbols occurring in a term. -/
def Term.functionsIn {α : Type} : L.Term α → Set (Σ n, L.Functions n)
  | .var _ => ∅
  | .func f ts => insert ⟨_, f⟩ (⋃ i, (ts i).functionsIn)

theorem Term.functionsIn_countable {α : Type} (t : L.Term α) : t.functionsIn.Countable := by
  induction t with
  | var x => exact Set.countable_empty
  | func f ts ih => exact (Set.countable_iUnion ih).insert _

/-- The function symbols occurring in a formula (through all countable connectives). -/
def BoundedFormulaω.functionsIn {α : Type} :
    ∀ {n : ℕ}, L.BoundedFormulaω α n → Set (Σ n, L.Functions n)
  | _, .falsum => ∅
  | _, .equal t u => t.functionsIn ∪ u.functionsIn
  | _, .rel _ ts => ⋃ i, (ts i).functionsIn
  | _, .imp φ ψ => φ.functionsIn ∪ ψ.functionsIn
  | _, .all φ => φ.functionsIn
  | _, .iSup φs => ⋃ i, (φs i).functionsIn
  | _, .iInf φs => ⋃ i, (φs i).functionsIn

theorem BoundedFormulaω.functionsIn_countable {α : Type} {n : ℕ}
    (φ : L.BoundedFormulaω α n) : φ.functionsIn.Countable := by
  induction φ with
  | falsum => exact Set.countable_empty
  | equal t u => exact (t.functionsIn_countable).union (u.functionsIn_countable)
  | rel R ts => exact Set.countable_iUnion fun i => (ts i).functionsIn_countable
  | imp φ ψ ihφ ihψ => exact ihφ.union ihψ
  | all φ ih => exact ih
  | iSup φs ih => exact Set.countable_iUnion ih
  | iInf φs ih => exact Set.countable_iUnion ih

/-! ## The generated sublanguage -/

/-- The sublanguage of `L` generated by a set `F` of function symbols: the functions of `F` (as a
subtype) and **all** of `L`'s relations. Keeping the relations whole means relation-symbol
countability transports from `L` unchanged, and only the function side — the one the local EM
tower needs and the honest residuals do not assume — is cut down to `F`. -/
def funSublang (F : Set (Σ n, L.Functions n)) : Language.{0, 0} where
  Functions n := {f : L.Functions n // ⟨n, f⟩ ∈ F}
  Relations n := L.Relations n

/-- The inclusion of the generated sublanguage. -/
def funSublangIncl (F : Set (Σ n, L.Functions n)) : funSublang (L := L) F →ᴸ L where
  onFunction := fun {_} f => f.1
  onRelation := fun {_} r => r

/-- The generated sublanguage of a countable symbol set has countably many function symbols —
the certificate the local EM tower needs, now provable rather than assumed. -/
theorem funSublang_fun_countable {F : Set (Σ n, L.Functions n)} (hF : F.Countable) :
    Countable (Σ n, (funSublang (L := L) F).Functions n) := by
  have := hF.to_subtype
  refine Function.Injective.countable
    (f := fun p : Σ n, (funSublang (L := L) F).Functions n => (⟨⟨p.1, p.2.1⟩, p.2.2⟩ : ↥F)) ?_
  rintro ⟨n, f, hf⟩ ⟨n', f', hf'⟩ h
  simp only [Subtype.mk.injEq] at h
  obtain ⟨rfl, h2⟩ := Sigma.mk.inj_iff.mp h
  cases eq_of_heq h2
  rfl

/-- Relation-symbol countability transports to the generated sublanguage (definitionally the
same relation symbols). -/
theorem funSublang_rel_countable (F : Set (Σ n, L.Functions n))
    [h : Countable (Σ l, L.Relations l)] :
    Countable (Σ l, (funSublang (L := L) F).Relations l) := h

/-! ## Restriction of terms and formulas into the generated sublanguage -/

/-- Restrict a term whose function symbols lie in `F` to the generated sublanguage. -/
def Term.restrictFuns {α : Type} {F : Set (Σ n, L.Functions n)} :
    (t : L.Term α) → t.functionsIn ⊆ F → (funSublang (L := L) F).Term α
  | .var x, _ => .var x
  | .func f ts, h =>
    .func ⟨f, h (Set.mem_insert _ _)⟩
      (fun i => (ts i).restrictFuns
        (fun _ hx => h (Set.mem_insert_of_mem _ (Set.mem_iUnion.mpr ⟨i, hx⟩))))

/-- The inclusion is a left inverse of term restriction. -/
theorem Term.onTerm_restrictFuns {α : Type} {F : Set (Σ n, L.Functions n)} :
    ∀ (t : L.Term α) (h : t.functionsIn ⊆ F),
      (funSublangIncl F).onTerm (t.restrictFuns h) = t := by
  intro t
  induction t with
  | var x => intro h; rfl
  | func f ts ih =>
    intro h
    simp only [Term.restrictFuns, LHom.onTerm]
    exact congrArg _ (funext fun i => ih i _)

/-- Restrict a formula whose function symbols lie in `F` to the generated sublanguage (relations
pass through unchanged). -/
def BoundedFormulaω.restrictFuns {α : Type} {F : Set (Σ n, L.Functions n)} :
    ∀ {n : ℕ} (φ : L.BoundedFormulaω α n), φ.functionsIn ⊆ F →
      (funSublang (L := L) F).BoundedFormulaω α n
  | _, .falsum, _ => .falsum
  | _, .equal t u, h =>
    .equal (t.restrictFuns fun _ hx => h (Set.mem_union_left _ hx))
      (u.restrictFuns fun _ hx => h (Set.mem_union_right _ hx))
  | _, .rel R ts, h =>
    .rel R (fun i => (ts i).restrictFuns fun _ hx => h (Set.mem_iUnion.mpr ⟨i, hx⟩))
  | _, .imp φ ψ, h =>
    .imp (φ.restrictFuns fun _ hx => h (Set.mem_union_left _ hx))
      (ψ.restrictFuns fun _ hx => h (Set.mem_union_right _ hx))
  | _, .all φ, h => .all (φ.restrictFuns h)
  | _, .iSup φs, h =>
    .iSup fun i => (φs i).restrictFuns fun _ hx => h (Set.mem_iUnion.mpr ⟨i, hx⟩)
  | _, .iInf φs, h =>
    .iInf fun i => (φs i).restrictFuns fun _ hx => h (Set.mem_iUnion.mpr ⟨i, hx⟩)

/-- The inclusion is a left inverse of formula restriction: the restricted formula maps back to
the original. The bridge that lets the sublanguage EM model realize the original formulas. -/
theorem BoundedFormulaω.mapLanguage_restrictFuns {α : Type} {F : Set (Σ n, L.Functions n)} :
    ∀ {n : ℕ} (φ : L.BoundedFormulaω α n) (h : φ.functionsIn ⊆ F),
      (φ.restrictFuns h).mapLanguage (funSublangIncl F) = φ := by
  intro n φ
  induction φ with
  | falsum => intro h; rfl
  | equal t u =>
    intro h
    simp only [BoundedFormulaω.restrictFuns, BoundedFormulaω.mapLanguage]
    exact congrArg₂ _ (Term.onTerm_restrictFuns _ _) (Term.onTerm_restrictFuns _ _)
  | rel R ts =>
    intro h
    simp only [BoundedFormulaω.restrictFuns, BoundedFormulaω.mapLanguage]
    exact congrArg _ (funext fun i => Term.onTerm_restrictFuns (ts i) _)
  | imp φ ψ ihφ ihψ =>
    intro h
    simp only [BoundedFormulaω.restrictFuns, BoundedFormulaω.mapLanguage]
    exact congrArg₂ _ (ihφ _) (ihψ _)
  | all φ ih =>
    intro h
    simp only [BoundedFormulaω.restrictFuns, BoundedFormulaω.mapLanguage]
    exact congrArg _ (ih _)
  | iSup φs ih =>
    intro h
    simp only [BoundedFormulaω.restrictFuns, BoundedFormulaω.mapLanguage]
    exact congrArg _ (funext fun i => ih i _)
  | iInf φs ih =>
    intro h
    simp only [BoundedFormulaω.restrictFuns, BoundedFormulaω.mapLanguage]
    exact congrArg _ (funext fun i => ih i _)

/-! ## The simultaneous symbol-generated sublanguage

The schema route needs BOTH symbol sorts countable (its completion enumerates atoms over the
relation symbols too), while the definitive Morley–Hanf endpoint assumes neither. So alongside
the function-only sublanguage above, this section cuts BOTH sorts down to the (countable) symbols
a formula mentions: `relationsIn` + countability, the two-sorted `symbSublang`, its inclusion,
restriction `restrictSymbols`, and the left-inverse law. -/

/-- The relation symbols occurring in a formula (through all countable connectives). -/
def BoundedFormulaω.relationsIn {α : Type} :
    ∀ {n : ℕ}, L.BoundedFormulaω α n → Set (Σ n, L.Relations n)
  | _, .falsum => ∅
  | _, .equal _ _ => ∅
  | _, .rel R _ => {⟨_, R⟩}
  | _, .imp φ ψ => φ.relationsIn ∪ ψ.relationsIn
  | _, .all φ => φ.relationsIn
  | _, .iSup φs => ⋃ i, (φs i).relationsIn
  | _, .iInf φs => ⋃ i, (φs i).relationsIn

theorem BoundedFormulaω.relationsIn_countable {α : Type} {n : ℕ}
    (φ : L.BoundedFormulaω α n) : φ.relationsIn.Countable := by
  induction φ with
  | falsum => exact Set.countable_empty
  | equal t u => exact Set.countable_empty
  | rel R ts => exact Set.countable_singleton _
  | imp φ ψ ihφ ihψ => exact ihφ.union ihψ
  | all φ ih => exact ih
  | iSup φs ih => exact Set.countable_iUnion ih
  | iInf φs ih => exact Set.countable_iUnion ih

/-- The sublanguage of `L` generated by a set `F` of function symbols AND a set `R` of relation
symbols, both as subtypes. -/
def symbSublang (F : Set (Σ n, L.Functions n)) (R : Set (Σ n, L.Relations n)) :
    Language.{0, 0} where
  Functions n := {f : L.Functions n // ⟨n, f⟩ ∈ F}
  Relations n := {r : L.Relations n // ⟨n, r⟩ ∈ R}

/-- The inclusion of the two-sorted generated sublanguage. -/
def symbSublangIncl (F : Set (Σ n, L.Functions n)) (R : Set (Σ n, L.Relations n)) :
    symbSublang (L := L) F R →ᴸ L where
  onFunction := fun {_} f => f.1
  onRelation := fun {_} r => r.1

/-- Function-symbol countability of the two-sorted generated sublanguage. -/
theorem symbSublang_fun_countable {F : Set (Σ n, L.Functions n)} (hF : F.Countable)
    (R : Set (Σ n, L.Relations n)) :
    Countable (Σ n, (symbSublang (L := L) F R).Functions n) := by
  have := hF.to_subtype
  refine Function.Injective.countable
    (f := fun p : Σ n, (symbSublang (L := L) F R).Functions n =>
      (⟨⟨p.1, p.2.1⟩, p.2.2⟩ : ↥F)) ?_
  rintro ⟨n, f, hf⟩ ⟨n', f', hf'⟩ h
  simp only [Subtype.mk.injEq] at h
  obtain ⟨rfl, h2⟩ := Sigma.mk.inj_iff.mp h
  cases eq_of_heq h2
  rfl

/-- Relation-symbol countability of the two-sorted generated sublanguage. -/
theorem symbSublang_rel_countable (F : Set (Σ n, L.Functions n))
    {R : Set (Σ n, L.Relations n)} (hR : R.Countable) :
    Countable (Σ n, (symbSublang (L := L) F R).Relations n) := by
  have := hR.to_subtype
  refine Function.Injective.countable
    (f := fun p : Σ n, (symbSublang (L := L) F R).Relations n =>
      (⟨⟨p.1, p.2.1⟩, p.2.2⟩ : ↥R)) ?_
  rintro ⟨n, r, hr⟩ ⟨n', r', hr'⟩ h
  simp only [Subtype.mk.injEq] at h
  obtain ⟨rfl, h2⟩ := Sigma.mk.inj_iff.mp h
  cases eq_of_heq h2
  rfl

/-- Restrict a term whose function symbols lie in `F` to the two-sorted sublanguage. -/
def Term.restrictSymbols {α : Type} {F : Set (Σ n, L.Functions n)}
    (R : Set (Σ n, L.Relations n)) :
    (t : L.Term α) → t.functionsIn ⊆ F → (symbSublang (L := L) F R).Term α
  | .var x, _ => .var x
  | .func f ts, h =>
    .func ⟨f, h (Set.mem_insert _ _)⟩
      (fun i => (ts i).restrictSymbols R
        (fun _ hx => h (Set.mem_insert_of_mem _ (Set.mem_iUnion.mpr ⟨i, hx⟩))))

/-- The inclusion is a left inverse of two-sorted term restriction. -/
theorem Term.onTerm_restrictSymbols {α : Type} {F : Set (Σ n, L.Functions n)}
    {R : Set (Σ n, L.Relations n)} :
    ∀ (t : L.Term α) (h : t.functionsIn ⊆ F),
      (symbSublangIncl F R).onTerm (t.restrictSymbols R h) = t := by
  intro t
  induction t with
  | var x => intro h; rfl
  | func f ts ih =>
    intro h
    simp only [Term.restrictSymbols, LHom.onTerm]
    exact congrArg _ (funext fun i => ih i _)

/-- Restrict a formula whose function AND relation symbols lie in `F`/`R` to the two-sorted
generated sublanguage. -/
def BoundedFormulaω.restrictSymbols {α : Type} {F : Set (Σ n, L.Functions n)}
    {R : Set (Σ n, L.Relations n)} :
    ∀ {n : ℕ} (φ : L.BoundedFormulaω α n), φ.functionsIn ⊆ F → φ.relationsIn ⊆ R →
      (symbSublang (L := L) F R).BoundedFormulaω α n
  | _, .falsum, _, _ => .falsum
  | _, .equal t u, hF, _ =>
    .equal (t.restrictSymbols R fun _ hx => hF (Set.mem_union_left _ hx))
      (u.restrictSymbols R fun _ hx => hF (Set.mem_union_right _ hx))
  | _, .rel Rl ts, hF, hR =>
    .rel ⟨Rl, hR (Set.mem_singleton _)⟩
      (fun i => (ts i).restrictSymbols R fun _ hx => hF (Set.mem_iUnion.mpr ⟨i, hx⟩))
  | _, .imp φ ψ, hF, hR =>
    .imp (φ.restrictSymbols (fun _ hx => hF (Set.mem_union_left _ hx))
        (fun _ hx => hR (Set.mem_union_left _ hx)))
      (ψ.restrictSymbols (fun _ hx => hF (Set.mem_union_right _ hx))
        (fun _ hx => hR (Set.mem_union_right _ hx)))
  | _, .all φ, hF, hR => .all (φ.restrictSymbols hF hR)
  | _, .iSup φs, hF, hR =>
    .iSup fun i => (φs i).restrictSymbols (fun _ hx => hF (Set.mem_iUnion.mpr ⟨i, hx⟩))
      (fun _ hx => hR (Set.mem_iUnion.mpr ⟨i, hx⟩))
  | _, .iInf φs, hF, hR =>
    .iInf fun i => (φs i).restrictSymbols (fun _ hx => hF (Set.mem_iUnion.mpr ⟨i, hx⟩))
      (fun _ hx => hR (Set.mem_iUnion.mpr ⟨i, hx⟩))

/-- The inclusion is a left inverse of two-sorted formula restriction. -/
theorem BoundedFormulaω.mapLanguage_restrictSymbols {α : Type} {F : Set (Σ n, L.Functions n)}
    {R : Set (Σ n, L.Relations n)} :
    ∀ {n : ℕ} (φ : L.BoundedFormulaω α n) (hF : φ.functionsIn ⊆ F) (hR : φ.relationsIn ⊆ R),
      (φ.restrictSymbols hF hR).mapLanguage (symbSublangIncl F R) = φ := by
  intro n φ
  induction φ with
  | falsum => intro hF hR; rfl
  | equal t u =>
    intro hF hR
    simp only [BoundedFormulaω.restrictSymbols, BoundedFormulaω.mapLanguage]
    exact congrArg₂ _ (Term.onTerm_restrictSymbols _ _) (Term.onTerm_restrictSymbols _ _)
  | rel R ts =>
    intro hF hR
    simp only [BoundedFormulaω.restrictSymbols, BoundedFormulaω.mapLanguage]
    exact congrArg _ (funext fun i => Term.onTerm_restrictSymbols (ts i) _)
  | imp φ ψ ihφ ihψ =>
    intro hF hR
    simp only [BoundedFormulaω.restrictSymbols, BoundedFormulaω.mapLanguage]
    exact congrArg₂ _ (ihφ _ _) (ihψ _ _)
  | all φ ih =>
    intro hF hR
    simp only [BoundedFormulaω.restrictSymbols, BoundedFormulaω.mapLanguage]
    exact congrArg _ (ih _ _)
  | iSup φs ih =>
    intro hF hR
    simp only [BoundedFormulaω.restrictSymbols, BoundedFormulaω.mapLanguage]
    exact congrArg _ (funext fun i => ih i _ _)
  | iInf φs ih =>
    intro hF hR
    simp only [BoundedFormulaω.restrictSymbols, BoundedFormulaω.mapLanguage]
    exact congrArg _ (funext fun i => ih i _ _)

/-- **Restriction preserves the quantifier class.**  No new induction: restriction is inverted by
the inclusion language map, and language maps transport the signed class exactly. -/
theorem BoundedFormulaω.universalSigned_restrictSymbols {α : Type} {F : Set (Σ n, L.Functions n)}
    {R : Set (Σ n, L.Relations n)} (s : Bool) {n : ℕ} (φ : L.BoundedFormulaω α n)
    (hF : φ.functionsIn ⊆ F) (hR : φ.relationsIn ⊆ R) :
    universalSigned s (φ.restrictSymbols hF hR) ↔ universalSigned s φ := by
  conv_rhs => rw [← BoundedFormulaω.mapLanguage_restrictSymbols φ hF hR]
  exact (universalSigned_mapLanguage (symbSublangIncl F R) s _).symm

end FirstOrder.Language

end

end _Consolidated_003

-- Source: InfinitaryLogic.Methods.Henkin.ConsistencyProperty
section _Consolidated_004

/-!
# Consistency Properties

This file defines the notion of a consistency property for Lω₁ω, following
Marker's axiomatization (C0)-(C7). A consistency property is a family of sets
of sentences satisfying closure conditions that guarantee model existence.

## Main Definitions

- `ConsistencyProperty`: A family of sets of Lω₁ω sentences satisfying the
  consistency axioms (C0)-(C7).

## References

- [Mar16], §4.1
- [Kei71]

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v

namespace FirstOrder

namespace Language

variable {L : Language.{u, v}}

open FirstOrder Structure

/-- A basic consistency property for Lω₁ω sentences, with only propositional and
infinitary connective axioms (C0)-(C4).

**Note**: This is insufficient for model existence on its own, since it allows
contradictory sets (e.g., containing both φ and ¬φ without containing ⊥).
Use `ConsistencyPropertyEq` for the full model existence theorem. -/
structure ConsistencyProperty (L : Language.{u, v}) where
  /-- The family of consistent sets. -/
  sets : Set (Set L.Sentenceω)
  /-- (C0a) No set in the family contains falsum. -/
  C0_no_falsum : ∀ S ∈ sets, (BoundedFormulaω.falsum : L.Sentenceω) ∉ S
  /-- (C0b) No set in the family contains both a sentence and its negation. -/
  C0_no_contradiction : ∀ S ∈ sets, ∀ φ : L.Sentenceω, ¬(φ ∈ S ∧ φ.not ∈ S)
  /-- (C1) Closure under implication decomposition: if φ → ψ ∈ S, then either
      S ∪ {¬φ} or S ∪ {ψ} is in the family. -/
  C1_imp : ∀ S ∈ sets, ∀ φ ψ : L.Sentenceω,
    BoundedFormulaω.imp φ ψ ∈ S →
    S ∪ {φ.not} ∈ sets ∨ S ∪ {ψ} ∈ sets
  /-- (C1') Negated implication decomposition: if ¬(φ → ψ) ∈ S, then both
      S ∪ {φ} and S ∪ {¬ψ} are in the family. This is the dual of C1, needed
      for the backward direction of the truth lemma. In model-theoretic terms:
      if φ → ψ is false in every model of S, then φ must be true and ψ false. -/
  C1_neg_imp : ∀ S ∈ sets, ∀ φ ψ : L.Sentenceω,
    (BoundedFormulaω.imp φ ψ).not ∈ S →
    S ∪ {φ} ∈ sets ∧ S ∪ {ψ.not} ∈ sets
  /-- (C2) Double negation elimination: if ¬¬φ ∈ S, then S ∪ {φ} is consistent. -/
  C2_not_not : ∀ S ∈ sets, ∀ φ : L.Sentenceω,
    φ.not.not ∈ S → S ∪ {φ} ∈ sets
  /-- (C3) Closure under countable conjunction: if ⋀ᵢ φᵢ ∈ S, then S ∪ {φₖ} is
      consistent for all k. -/
  C3_iInf : ∀ S ∈ sets, ∀ φs : ℕ → L.Sentenceω,
    BoundedFormulaω.iInf φs ∈ S → ∀ k, S ∪ {φs k} ∈ sets
  /-- (C3') Negated conjunction decomposition: if ¬(⋀ᵢ φᵢ) ∈ S, then there exists k
      such that S ∪ {¬φₖ} is consistent. This is the dual of C3. -/
  C3_neg_iInf : ∀ S ∈ sets, ∀ φs : ℕ → L.Sentenceω,
    (BoundedFormulaω.iInf φs).not ∈ S → ∃ k, S ∪ {(φs k).not} ∈ sets
  /-- (C4) Witness for countable disjunction: if ⋁ᵢ φᵢ ∈ S, then there exists k
      such that S ∪ {φₖ} is consistent. -/
  C4_iSup : ∀ S ∈ sets, ∀ φs : ℕ → L.Sentenceω,
    BoundedFormulaω.iSup φs ∈ S → ∃ k, S ∪ {φs k} ∈ sets
  /-- (C4') Negated disjunction decomposition: if ¬(⋁ᵢ φᵢ) ∈ S, then S ∪ {¬φₖ} is
      consistent for all k. This is the dual of C4. -/
  C4_neg_iSup : ∀ S ∈ sets, ∀ φs : ℕ → L.Sentenceω,
    (BoundedFormulaω.iSup φs).not ∈ S → ∀ k, S ∪ {(φs k).not} ∈ sets
  /-- (Extension) For any consistent S and sentence φ, either S ∪ {φ} or
      S ∪ {¬φ} is consistent. This ensures maximal consistent extensions decide
      every sentence. In the standard consistency property for satisfiable sets,
      this holds because any model of S satisfies either φ or ¬φ. -/
  extension : ∀ S ∈ sets, ∀ φ : L.Sentenceω, S ∪ {φ} ∈ sets ∨ S ∪ {φ.not} ∈ sets
  /-- Chain closure: the union of a nonempty ⊆-chain of consistent sets is
      consistent. This enables the Zorn's lemma argument for maximal consistent
      extensions. In standard presentations, this follows from the finite character
      of consistency (S is consistent iff every finite subset is). -/
  chain_closure : ∀ (chain : Set (Set L.Sentenceω)),
    chain ⊆ sets → IsChain (· ⊆ ·) chain → chain.Nonempty →
    ⋃₀ chain ∈ sets

/-- A set of sentences is consistent with respect to a consistency property. -/
def ConsistencyProperty.Consistent (C : ConsistencyProperty L) (S : Set L.Sentenceω) : Prop :=
  S ∈ C.sets

/-- A consistency property with equality and quantifier axioms (C0)-(C7).

This extends `ConsistencyProperty` with the conditions needed for the Henkin
construction in the model existence theorem. Without these, `ConsistencyProperty`
alone is too weak to guarantee model existence (it allows contradictory sets
that contain both φ and ¬φ without containing ⊥).

**Design note**: Formulas with a "hole" (one free variable) are represented as
`L.Formulaω (Fin 1)` (= `BoundedFormulaω (Fin 1) 0`). Substitution of a closed
term `t : L.Term Empty` into such a formula uses `φ.subst (fun _ => t)`, which
produces a sentence (`Formulaω Empty = Sentenceω`). The quantifier axiom (C7)
requires Henkin witnesses — fresh constant symbols that witness existential
statements. Callers construct these via `L[[ℕ]]` (Mathlib's
`Language.withConstants`) for the standard Henkin construction. -/
structure ConsistencyPropertyEq (L : Language.{u, v}) extends ConsistencyProperty L where
  /-- (C5) Equality is reflexive: for any closed term t, S ∪ {t = t} is consistent. -/
  C5_eq_refl : ∀ S ∈ toConsistencyProperty.sets,
    ∀ t : L.Term (Empty ⊕ Fin 0), S ∪ {BoundedFormulaω.equal t t} ∈ toConsistencyProperty.sets
  /-- (C6) Substitution of equals: if t₁ = t₂ ∈ S and φ(t₁) ∈ S, then
      S ∪ {φ(t₂)} is consistent. Here φ is a formula with one free variable
      (`Fin 1`), and `φ.subst (fun _ => tᵢ)` substitutes a closed term to
      produce a sentence. -/
  C6_eq_subst : ∀ S ∈ toConsistencyProperty.sets,
    ∀ (t₁ t₂ : L.Term Empty) (φ : L.Formulaω (Fin 1)),
      BoundedFormulaω.equal
        (t₁.relabel (Sum.inl : Empty → Empty ⊕ Fin 0))
        (t₂.relabel (Sum.inl : Empty → Empty ⊕ Fin 0)) ∈ S →
      φ.subst (fun _ => t₁) ∈ S →
      S ∪ {φ.subst (fun _ => t₂)} ∈ toConsistencyProperty.sets
  /-- (C7) Quantifier witness: if ∃x φ(x) ∈ S, then there exists a closed term t
      such that S ∪ {φ(t)} is consistent. Here φ has one free variable (`Fin 1`),
      and the existential `(φ.relabel (Sum.inr : Fin 1 → Empty ⊕ Fin 1)).ex`
      converts it to a sentence with one bound variable and takes its existential.
      In the full Henkin construction, the witnesses come from Henkin constants. -/
  C7_quantifier : ∀ S ∈ toConsistencyProperty.sets,
    ∀ (φ : L.Formulaω (Fin 1)),
      (φ.relabel (Sum.inr : Fin 1 → Empty ⊕ Fin 1)).ex ∈ S →
      ∃ (t : L.Term Empty),
        S ∪ {φ.subst (fun _ => t)} ∈ toConsistencyProperty.sets
  /-- (C7') Universal instantiation: if ∀x φ(x) ∈ S, then S ∪ {φ(t)} is consistent
      for every closed term t. Here φ has one free variable (`Fin 1`),
      and `(φ.relabel (Sum.inr : Fin 1 → Empty ⊕ Fin 1)).all` converts it to a
      sentence with one bound variable and takes its universal quantification. -/
  C7_all : ∀ S ∈ toConsistencyProperty.sets,
    ∀ (φ : L.Formulaω (Fin 1)),
      (φ.relabel (Sum.inr : Fin 1 → Empty ⊕ Fin 1)).all ∈ S →
      ∀ (t : L.Term Empty),
        S ∪ {φ.subst (fun _ => t)} ∈ toConsistencyProperty.sets
  /-- (C7'') Negated universal decomposition: if ¬(∀x.φ(x)) ∈ S, then there exists a closed
      term t such that S ∪ {¬φ(t)} is consistent. This is the dual of C7_all, needed for the
      backward direction of the truth lemma's universal quantifier case. -/
  C7_neg_all : ∀ S ∈ toConsistencyProperty.sets,
    ∀ (φ : L.Formulaω (Fin 1)),
      ((φ.relabel (Sum.inr : Fin 1 → Empty ⊕ Fin 1)).all).not ∈ S →
      ∃ (t : L.Term Empty),
        S ∪ {(φ.subst (fun _ => t)).not} ∈ toConsistencyProperty.sets
  /-- (C7''') Negated existential decomposition: if ¬(∃x.φ(x)) ∈ S, then S ∪ {¬φ(t)} is
      consistent for every closed term t. This is the dual of C7_quantifier. -/
  C7_neg_ex : ∀ S ∈ toConsistencyProperty.sets,
    ∀ (φ : L.Formulaω (Fin 1)),
      ((φ.relabel (Sum.inr : Fin 1 → Empty ⊕ Fin 1)).ex).not ∈ S →
      ∀ (t : L.Term Empty),
        S ∪ {(φ.subst (fun _ => t)).not} ∈ toConsistencyProperty.sets
  /-- Direct universal instantiation for `BoundedFormulaω.all`: if `∀x.φ(x) ∈ S`,
      then S ∪ {φ(t)} is consistent for every closed term t. Here φ has one bound
      variable (type `BoundedFormulaω Empty 1`), and `φ.openBounds : Formulaω (Fin 1)`
      converts it to a formula with one free variable for substitution. -/
  C7_all_bound : ∀ S ∈ toConsistencyProperty.sets,
    ∀ (φ : L.BoundedFormulaω Empty 1),
      φ.all ∈ S →
      ∀ (t : L.Term Empty),
        S ∪ {(φ.openBounds).subst (fun _ => t)} ∈ toConsistencyProperty.sets
  /-- Direct negated universal for `BoundedFormulaω.all`: if ¬(∀x.φ(x)) ∈ S,
      then there exists a term t with S ∪ {¬φ(t)} consistent. -/
  C7_neg_all_bound : ∀ S ∈ toConsistencyProperty.sets,
    ∀ (φ : L.BoundedFormulaω Empty 1),
      φ.all.not ∈ S →
      ∃ (t : L.Term Empty),
        S ∪ {((φ.openBounds).subst (fun _ => t)).not} ∈ toConsistencyProperty.sets

end Language

end FirstOrder

end

end _Consolidated_004

-- Source: InfinitaryLogic.Methods.Henkin.Construction
section _Consolidated_005

/-!
# Henkin Construction

This file provides the infrastructure for the Henkin-style proof of the model
existence theorem for Lω₁ω. The construction proceeds in several stages:

1. **Maximal consistent extension**: Extend a consistent set of sentences to a
   maximal one within the consistency property (using Zorn's lemma or sequential
   enumeration for countable languages).
2. **Term_m005 model**: Build a model from equivalence classes of closed terms.
3. **Truth lemma**: Show that truth in the term model corresponds to membership
   in the maximal consistent set.

## Main Results

- `ConsistencyProperty.exists_maximal`: Every consistent set extends to a
  maximal consistent set (requires chain-closure of C.sets).
- `ConsistencyProperty.MaximalConsistent`: Predicate for maximal consistency.
- Properties of maximal consistent sets (closure under connectives).

## References

- [Mar16], §4.1
- [Kei71]

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v

namespace FirstOrder

namespace Language

variable {L : Language.{u, v}}

open FirstOrder Structure

/-! ### Maximal Consistent Sets -/

/-- A set is maximal consistent in a consistency property if it is consistent
and no proper superset is consistent. Uses Mathlib's `Maximal` predicate:
`Maximal (· ∈ C.sets) S` means `S ∈ C.sets ∧ ∀ S', S' ∈ C.sets → S ⊆ S' → S = S'`. -/
def ConsistencyProperty.MaximalConsistent (C : ConsistencyProperty L)
    (S : Set L.Sentenceω) : Prop :=
  Maximal (· ∈ C.sets) S

/-- Every consistent set in a consistency property can be extended to a maximal
consistent set, by Zorn's lemma.

The chain-closure axiom of `ConsistencyProperty` ensures that the union of any
nonempty chain of consistent sets remains consistent, providing the upper bound
required by Zorn's lemma. -/
theorem ConsistencyProperty.exists_maximal (C : ConsistencyProperty L)
    (S : Set L.Sentenceω) (hS : S ∈ C.sets) :
    ∃ S', S ⊆ S' ∧ C.MaximalConsistent S' := by
  obtain ⟨m, hSm, hmax⟩ := zorn_subset_nonempty C.sets
    (fun chain hchain hIsChain hne => ⟨⋃₀ chain, C.chain_closure chain hchain hIsChain hne,
      fun s hs => Set.subset_sUnion_of_mem hs⟩) S hS
  exact ⟨m, hSm, hmax⟩

/-! ### Properties of Maximal Consistent Sets

These properties follow from maximality: if adding a sentence preserves
consistency, then it must already be in the maximal set. -/

/-- A maximal consistent set is consistent. -/
theorem ConsistencyProperty.MaximalConsistent.consistent
    {C : ConsistencyProperty L} {S : Set L.Sentenceω}
    (hmax : C.MaximalConsistent S) : S ∈ C.sets :=
  hmax.prop

/-- If S ∪ {φ} is consistent and S is maximal, then φ ∈ S. -/
theorem ConsistencyProperty.MaximalConsistent.mem_of_union_consistent
    {C : ConsistencyProperty L} {S : Set L.Sentenceω}
    (hmax : C.MaximalConsistent S) {φ : L.Sentenceω} (h : S ∪ {φ} ∈ C.sets) :
    φ ∈ S := by
  have heq := hmax.eq_of_ge h Set.subset_union_left
  exact heq ▸ Set.mem_union_right S (Set.mem_singleton φ)

/-- In a maximal consistent set, for every implication φ → ψ in S,
either ¬φ ∈ S or ψ ∈ S. -/
theorem ConsistencyProperty.MaximalConsistent.imp_mem
    {C : ConsistencyProperty L} {S : Set L.Sentenceω}
    (hmax : C.MaximalConsistent S)
    {φ ψ : L.Sentenceω} (h : BoundedFormulaω.imp φ ψ ∈ S) :
    φ.not ∈ S ∨ ψ ∈ S := by
  rcases C.C1_imp S hmax.consistent φ ψ h with h1 | h2
  · exact Or.inl (hmax.mem_of_union_consistent h1)
  · exact Or.inr (hmax.mem_of_union_consistent h2)

/-- In a maximal consistent set, negated implication gives both components:
if ¬(φ → ψ) ∈ S, then φ ∈ S and ¬ψ ∈ S. -/
theorem ConsistencyProperty.MaximalConsistent.neg_imp_mem
    {C : ConsistencyProperty L} {S : Set L.Sentenceω}
    (hmax : C.MaximalConsistent S)
    {φ ψ : L.Sentenceω} (h : (BoundedFormulaω.imp φ ψ).not ∈ S) :
    φ ∈ S ∧ ψ.not ∈ S := by
  obtain ⟨h1, h2⟩ := C.C1_neg_imp S hmax.consistent φ ψ h
  exact ⟨hmax.mem_of_union_consistent h1, hmax.mem_of_union_consistent h2⟩

/-- In a maximal consistent set, double negation elimination holds. -/
theorem ConsistencyProperty.MaximalConsistent.not_not_mem
    {C : ConsistencyProperty L} {S : Set L.Sentenceω}
    (hmax : C.MaximalConsistent S)
    {φ : L.Sentenceω} (h : φ.not.not ∈ S) :
    φ ∈ S :=
  hmax.mem_of_union_consistent (C.C2_not_not S hmax.consistent φ h)

/-- In a maximal consistent set, if ⋀ᵢ φᵢ ∈ S, then φₖ ∈ S for all k. -/
theorem ConsistencyProperty.MaximalConsistent.iInf_mem
    {C : ConsistencyProperty L} {S : Set L.Sentenceω}
    (hmax : C.MaximalConsistent S)
    {φs : ℕ → L.Sentenceω} (h : BoundedFormulaω.iInf φs ∈ S) (k : ℕ) :
    φs k ∈ S :=
  hmax.mem_of_union_consistent (C.C3_iInf S hmax.consistent φs h k)

/-- In a maximal consistent set, if ¬(⋀ᵢ φᵢ) ∈ S, then ¬φₖ ∈ S for some k. -/
theorem ConsistencyProperty.MaximalConsistent.neg_iInf_mem
    {C : ConsistencyProperty L} {S : Set L.Sentenceω}
    (hmax : C.MaximalConsistent S)
    {φs : ℕ → L.Sentenceω} (h : (BoundedFormulaω.iInf φs).not ∈ S) :
    ∃ k, (φs k).not ∈ S := by
  obtain ⟨k, hk⟩ := C.C3_neg_iInf S hmax.consistent φs h
  exact ⟨k, hmax.mem_of_union_consistent hk⟩

/-- In a maximal consistent set, if ⋁ᵢ φᵢ ∈ S, then φₖ ∈ S for some k. -/
theorem ConsistencyProperty.MaximalConsistent.iSup_mem
    {C : ConsistencyProperty L} {S : Set L.Sentenceω}
    (hmax : C.MaximalConsistent S)
    {φs : ℕ → L.Sentenceω} (h : BoundedFormulaω.iSup φs ∈ S) :
    ∃ k, φs k ∈ S := by
  obtain ⟨k, hk⟩ := C.C4_iSup S hmax.consistent φs h
  exact ⟨k, hmax.mem_of_union_consistent hk⟩

/-- In a maximal consistent set, if ¬(⋁ᵢ φᵢ) ∈ S, then ¬φₖ ∈ S for all k. -/
theorem ConsistencyProperty.MaximalConsistent.neg_iSup_mem
    {C : ConsistencyProperty L} {S : Set L.Sentenceω}
    (hmax : C.MaximalConsistent S)
    {φs : ℕ → L.Sentenceω} (h : (BoundedFormulaω.iSup φs).not ∈ S) (k : ℕ) :
    (φs k).not ∈ S :=
  hmax.mem_of_union_consistent (C.C4_neg_iSup S hmax.consistent φs h k)

/-- A maximal consistent set decides every sentence: either φ ∈ S* or ¬φ ∈ S*. -/
theorem ConsistencyProperty.MaximalConsistent.decide
    {C : ConsistencyProperty L} {S : Set L.Sentenceω}
    (hmax : C.MaximalConsistent S)
    (φ : L.Sentenceω) : φ ∈ S ∨ φ.not ∈ S := by
  rcases C.extension S hmax.consistent φ with h | h
  · exact Or.inl (hmax.mem_of_union_consistent h)
  · exact Or.inr (hmax.mem_of_union_consistent h)

/-- In a maximal consistent set, ¬φ ∈ S ↔ φ ∉ S. -/
theorem ConsistencyProperty.MaximalConsistent.not_mem_iff
    {C : ConsistencyProperty L} {S : Set L.Sentenceω}
    (hmax : C.MaximalConsistent S) (φ : L.Sentenceω) :
    φ.not ∈ S ↔ φ ∉ S := by
  constructor
  · intro hneg hmem
    exact C.C0_no_contradiction S hmax.consistent φ ⟨hmem, hneg⟩
  · intro h
    rcases hmax.decide φ with hmem | hneg
    · exact absurd hmem h
    · exact hneg

/-- In a maximal consistent set with ConsistencyPropertyEq, universal quantification:
    `(∀x.φ) ∈ S*` iff for all closed terms t, `φ[x/t] ∈ S*`. -/
theorem ConsistencyPropertyEq.MaximalConsistent.all_mem
    {C : ConsistencyPropertyEq L} {S : Set L.Sentenceω}
    (hmax : C.toConsistencyProperty.MaximalConsistent S)
    {φ : L.Formulaω (Fin 1)}
    (h : (φ.relabel (Sum.inr : Fin 1 → Empty ⊕ Fin 1)).all ∈ S)
    (t : L.Term Empty) : φ.subst (fun _ => t) ∈ S :=
  hmax.mem_of_union_consistent (C.C7_all S hmax.consistent φ h t)

/-- In a maximal consistent set with ConsistencyPropertyEq, existential quantification:
    if `(∃x.φ) ∈ S*` then there exists a closed term t with `φ[x/t] ∈ S*`. -/
theorem ConsistencyPropertyEq.MaximalConsistent.ex_mem
    {C : ConsistencyPropertyEq L} {S : Set L.Sentenceω}
    (hmax : C.toConsistencyProperty.MaximalConsistent S)
    {φ : L.Formulaω (Fin 1)}
    (h : (φ.relabel (Sum.inr : Fin 1 → Empty ⊕ Fin 1)).ex ∈ S) :
    ∃ t : L.Term Empty, φ.subst (fun _ => t) ∈ S := by
  obtain ⟨t, ht⟩ := C.C7_quantifier S hmax.consistent φ h
  exact ⟨t, hmax.mem_of_union_consistent ht⟩

/-- In a maximal consistent set, if ¬(∀x.φ(x)) ∈ S, then ∃t, ¬φ(t) ∈ S. -/
theorem ConsistencyPropertyEq.MaximalConsistent.neg_all_mem
    {C : ConsistencyPropertyEq L} {S : Set L.Sentenceω}
    (hmax : C.toConsistencyProperty.MaximalConsistent S)
    {φ : L.Formulaω (Fin 1)}
    (h : ((φ.relabel (Sum.inr : Fin 1 → Empty ⊕ Fin 1)).all).not ∈ S) :
    ∃ t : L.Term Empty, (φ.subst (fun _ => t)).not ∈ S := by
  obtain ⟨t, ht⟩ := C.C7_neg_all S hmax.consistent φ h
  exact ⟨t, hmax.mem_of_union_consistent ht⟩

/-- Direct universal instantiation: if `∀x.φ ∈ S*`, then `φ(t) ∈ S*` for all closed terms t.
Uses `openBounds` to convert the bound variable to a free variable for substitution. -/
theorem ConsistencyPropertyEq.MaximalConsistent.all_bound_mem
    {C : ConsistencyPropertyEq L} {S : Set L.Sentenceω}
    (hmax : C.toConsistencyProperty.MaximalConsistent S)
    {φ : L.BoundedFormulaω Empty 1}
    (h : φ.all ∈ S) (t : L.Term Empty) : (φ.openBounds).subst (fun _ => t) ∈ S :=
  hmax.mem_of_union_consistent (C.C7_all_bound S hmax.consistent φ h t)

/-- Direct negated universal: if `¬(∀x.φ) ∈ S*`, then `∃t, ¬φ(t) ∈ S*`. -/
theorem ConsistencyPropertyEq.MaximalConsistent.neg_all_bound_mem
    {C : ConsistencyPropertyEq L} {S : Set L.Sentenceω}
    (hmax : C.toConsistencyProperty.MaximalConsistent S)
    {φ : L.BoundedFormulaω Empty 1}
    (h : φ.all.not ∈ S) :
    ∃ t : L.Term Empty, ((φ.openBounds).subst (fun _ => t)).not ∈ S := by
  obtain ⟨t, ht⟩ := C.C7_neg_all_bound S hmax.consistent φ h
  exact ⟨t, hmax.mem_of_union_consistent ht⟩

/-! ### Term_m005 Model Construction

The term model for the Henkin construction is built from closed terms of
language L. Two terms are equivalent if the maximal consistent set contains
the equation `t₁ = t₂`. The quotient model satisfies all sentences in S. -/

/-- Equivalence relation on closed terms induced by a maximal consistent set. -/
def termEquiv (C : ConsistencyPropertyEq L) (S : Set L.Sentenceω)
    (_hmax : C.toConsistencyProperty.MaximalConsistent S) :
    L.Term Empty → L.Term Empty → Prop :=
  fun t₁ t₂ => BoundedFormulaω.equal
    (t₁.relabel (Sum.inl : Empty → Empty ⊕ Fin 0))
    (t₂.relabel (Sum.inl : Empty → Empty ⊕ Fin 0)) ∈ S

/-- The term equivalence is an equivalence relation. -/
theorem termEquiv_equivalence (C : ConsistencyPropertyEq L) (S : Set L.Sentenceω)
    (hmax : C.toConsistencyProperty.MaximalConsistent S) :
    Equivalence (termEquiv C S hmax) := by
  refine ⟨fun t => ?_, fun h => ?_, fun h₁ h₂ => ?_⟩
  · -- Reflexivity: t = t ∈ S by C5
    exact hmax.mem_of_union_consistent (C.C5_eq_refl S hmax.consistent _)
  · -- Symmetry: from t₁ = t₂ ∈ S, derive t₂ = t₁ ∈ S via C6
    rename_i t₁ t₂
    -- Helper: for any t : L.Term Empty, (t.relabel (Sum.inl ∘ Empty.elim)).subst σ = t.relabel
    -- Sum.inl
    -- This holds because t has no variables (Empty), so relabel/subst only act on func nodes.
    have term_subst_empty : ∀ (t t' : L.Term Empty),
        (t.relabel (Sum.inl ∘ Empty.elim : Empty → Fin 1 ⊕ Fin 0)).subst
          (Sum.elim (Term.relabel Sum.inl ∘ fun (_ : Fin 1) => t') (Term.var ∘ Sum.inr)) =
        t.relabel (Sum.inl : Empty → Empty ⊕ Fin 0) := by
      intro t t'
      induction t with
      | var e => exact Empty.elim e
      | func f ts ih =>
        simp only [Term.relabel, Term.subst]
        congr 1; funext i; exact ih i
    -- Use the formula φ(x) = "x = t₁" with one free variable
    let φ : L.Formulaω (Fin 1) :=
      BoundedFormulaω.equal
        (Term.var (Sum.inl (0 : Fin 1)))
        (t₁.relabel (Sum.inl ∘ Empty.elim))
    -- Show φ.subst computes as expected
    have hφ : ∀ t : L.Term Empty,
        φ.subst (fun _ => t) = BoundedFormulaω.equal
          (t.relabel (Sum.inl : Empty → Empty ⊕ Fin 0))
          (t₁.relabel (Sum.inl : Empty → Empty ⊕ Fin 0)) := by
      intro t
      show BoundedFormulaω.equal
        ((Term.var (Sum.inl (0 : Fin 1))).subst
          (Sum.elim (Term.relabel Sum.inl ∘ fun _ => t) (Term.var ∘ Sum.inr)))
        ((t₁.relabel (Sum.inl ∘ Empty.elim)).subst
          (Sum.elim (Term.relabel Sum.inl ∘ fun _ => t) (Term.var ∘ Sum.inr))) =
        BoundedFormulaω.equal (t.relabel Sum.inl) (t₁.relabel Sum.inl)
      simp only [Term.subst, Sum.elim_inl, Function.comp_apply]
      congr 1
      exact term_subst_empty t₁ t
    -- C6 gives S ∪ {φ(t₂)} ∈ C.sets from (t₁ = t₂) ∈ S and φ(t₁) ∈ S
    -- φ(t₁) = (t₁ = t₁) ∈ S by C5
    have hrefl : φ.subst (fun _ => t₁) ∈ S := by
      rw [hφ]
      exact hmax.mem_of_union_consistent (C.C5_eq_refl S hmax.consistent _)
    have hc6 : S ∪ {φ.subst (fun _ => t₂)} ∈ C.toConsistencyProperty.sets :=
      C.C6_eq_subst S hmax.consistent t₁ t₂ φ h hrefl
    rw [hφ] at hc6
    exact hmax.mem_of_union_consistent hc6
  · -- Transitivity: from t₁ = t₂ ∈ S and t₂ = t₃ ∈ S, derive t₁ = t₃ via C6
    rename_i t₁ t₂ t₃
    -- Helper for empty-variable terms
    have term_subst_empty : ∀ (t t' : L.Term Empty),
        (t.relabel (Sum.inl ∘ Empty.elim : Empty → Fin 1 ⊕ Fin 0)).subst
          (Sum.elim (Term.relabel Sum.inl ∘ fun (_ : Fin 1) => t') (Term.var ∘ Sum.inr)) =
        t.relabel (Sum.inl : Empty → Empty ⊕ Fin 0) := by
      intro t t'
      induction t with
      | var e => exact Empty.elim e
      | func f ts ih =>
        simp only [Term.relabel, Term.subst]
        congr 1; funext i; exact ih i
    -- Use the formula φ(x) = "t₁ = x" with one free variable
    let φ : L.Formulaω (Fin 1) :=
      BoundedFormulaω.equal
        (t₁.relabel (Sum.inl ∘ Empty.elim))
        (Term.var (Sum.inl (0 : Fin 1)))
    have hφ : ∀ t : L.Term Empty,
        φ.subst (fun _ => t) = BoundedFormulaω.equal
          (t₁.relabel (Sum.inl : Empty → Empty ⊕ Fin 0))
          (t.relabel (Sum.inl : Empty → Empty ⊕ Fin 0)) := by
      intro t
      show BoundedFormulaω.equal
        ((t₁.relabel (Sum.inl ∘ Empty.elim)).subst
          (Sum.elim (Term.relabel Sum.inl ∘ fun _ => t) (Term.var ∘ Sum.inr)))
        ((Term.var (Sum.inl (0 : Fin 1))).subst
          (Sum.elim (Term.relabel Sum.inl ∘ fun _ => t) (Term.var ∘ Sum.inr))) =
        BoundedFormulaω.equal (t₁.relabel Sum.inl) (t.relabel Sum.inl)
      simp only [Term.subst, Sum.elim_inl, Function.comp_apply]
      congr 1
      exact term_subst_empty t₁ t
    -- C6: from (t₂ = t₃) ∈ S and φ(t₂) = (t₁ = t₂) ∈ S, get S ∪ {φ(t₃)} ∈ C.sets
    have hφt₂ : φ.subst (fun _ => t₂) ∈ S := by rw [hφ]; exact h₁
    have hc6 : S ∪ {φ.subst (fun _ => t₃)} ∈ C.toConsistencyProperty.sets :=
      C.C6_eq_subst S hmax.consistent t₂ t₃ φ h₂ hφt₂
    rw [hφ] at hc6
    exact hmax.mem_of_union_consistent hc6

/-! ### Term_m005 Setoid and Quotient -/

/-- The Setoid on closed terms induced by the equivalence relation from S*. -/
def termSetoid (C : ConsistencyPropertyEq L) (S : Set L.Sentenceω)
    (hmax : C.toConsistencyProperty.MaximalConsistent S) : Setoid (L.Term Empty) where
  r := termEquiv C S hmax
  iseqv := termEquiv_equivalence C S hmax

/-- The carrier of the term model: closed terms quotiented by the equivalence
relation `t₁ ~ t₂ ↔ (t₁ = t₂) ∈ S*`. -/
def TermModel (C : ConsistencyPropertyEq L) (S : Set L.Sentenceω)
    (hmax : C.toConsistencyProperty.MaximalConsistent S) : Type _ :=
  Quotient (termSetoid C S hmax)

instance (C : ConsistencyPropertyEq L) (S : Set L.Sentenceω)
    (hmax : C.toConsistencyProperty.MaximalConsistent S)
    [Countable (Σ l, L.Functions l)] :
    Countable (TermModel C S hmax) := by
  unfold TermModel; infer_instance

variable {C : ConsistencyPropertyEq L} {S : Set L.Sentenceω}
  {hmax : C.toConsistencyProperty.MaximalConsistent S}

/-! ### Language Structure on the Term_m005 Model

The structure interprets function symbols by applying them to representative terms,
and relation symbols by checking membership in the maximal consistent set S*. -/

/-- Embed a closed term into the term model as its equivalence class. -/
def TermModel.mk (t : L.Term Empty) : TermModel C S hmax :=
  Quotient.mk (termSetoid C S hmax) t

/-- The constant family of setoids for the quotient lifting. -/
def termSetoidFamily (C : ConsistencyPropertyEq L) (S : Set L.Sentenceω)
    (hmax : C.toConsistencyProperty.MaximalConsistent S) (n : ℕ) :
    ∀ (_ : Fin n), Setoid (L.Term Empty) :=
  fun _ => termSetoid C S hmax

/-- Single-step congruence: replacing one argument preserves term equivalence. -/
private theorem func_congr_step (f : L.Functions n) (args : Fin n → L.Term Empty)
    (i : Fin n) (t : L.Term Empty)
    (ht : termEquiv C S hmax (args i) t) :
    termEquiv C S hmax (Term.func f args) (Term.func f (Function.update args i t)) := by
  -- Build the formula φ(x) = "f(args_with_x_at_i) = f(args)"
  -- where the i-th argument on the left is the free variable x
  let φ : L.Formulaω (Fin 1) :=
    BoundedFormulaω.equal
      (Term.func f (fun j =>
        if j = i then Term.var (Sum.inl (0 : Fin 1))
        else (args j).relabel (Sum.inl ∘ Empty.elim)))
      (Term.func f (fun j => (args j).relabel (Sum.inl ∘ Empty.elim)))
  -- Compute what φ.subst (fun _ => s) gives for any closed term s
  have hφ_subst : ∀ s : L.Term Empty,
      φ.subst (fun _ => s) = BoundedFormulaω.equal
        (Term.func f (fun j =>
          if j = i then s.relabel (Sum.inl : Empty → Empty ⊕ Fin 0)
          else (args j).relabel (Sum.inl : Empty → Empty ⊕ Fin 0)))
        (Term.func f (fun j => (args j).relabel (Sum.inl : Empty → Empty ⊕ Fin 0))) := by
    intro s
    show BoundedFormulaω.equal
      ((Term.func f (fun j =>
        if j = i then Term.var (Sum.inl (0 : Fin 1))
        else (args j).relabel (Sum.inl ∘ Empty.elim))).subst
          (Sum.elim (Term.relabel Sum.inl ∘ fun _ => s) (Term.var ∘ Sum.inr)))
      ((Term.func f (fun j => (args j).relabel (Sum.inl ∘ Empty.elim))).subst
          (Sum.elim (Term.relabel Sum.inl ∘ fun _ => s) (Term.var ∘ Sum.inr))) = _
    simp only [Term.subst]
    congr 1
    · congr 1; funext j
      split
      · simp only [Term.subst, Fin.isValue, Sum.elim_inl, Function.comp_apply]
      · exact term_subst_empty_aux (args j) s
    · congr 1; funext j; exact term_subst_empty_aux (args j) s
  -- φ(args i) = "f(args) = f(args)" which is in S by C5 (reflexivity)
  have hφ_ai : φ.subst (fun _ => args i) ∈ S := by
    rw [hφ_subst]
    have : (fun j => if j = i then (args i).relabel (Sum.inl : Empty → Empty ⊕ Fin 0)
        else (args j).relabel (Sum.inl : Empty → Empty ⊕ Fin 0)) =
        (fun j => (args j).relabel (Sum.inl : Empty → Empty ⊕ Fin 0)) := by
      funext j; split <;> simp_all
    rw [this]
    exact hmax.mem_of_union_consistent (C.C5_eq_refl S hmax.consistent _)
  -- C6 gives S ∪ {φ(t)} ∈ C.sets from (args i = t) ∈ S and φ(args i) ∈ S
  have hc6 : S ∪ {φ.subst (fun _ => t)} ∈ C.toConsistencyProperty.sets :=
    C.C6_eq_subst S hmax.consistent (args i) t φ ht hφ_ai
  rw [hφ_subst] at hc6
  -- φ(t) = "f(update args i t) = f(args)", which gives termEquiv symmetrically
  have hkey : BoundedFormulaω.equal
      (Term.func f (fun j =>
        if j = i then t.relabel (Sum.inl : Empty → Empty ⊕ Fin 0)
        else (args j).relabel (Sum.inl : Empty → Empty ⊕ Fin 0)))
      (Term.func f (fun j => (args j).relabel (Sum.inl : Empty → Empty ⊕ Fin 0))) ∈ S :=
    hmax.mem_of_union_consistent hc6
  -- Rewrite the if-then-else to Function.update
  have hlhs : (fun j =>
      if j = i then t.relabel (Sum.inl : Empty → Empty ⊕ Fin 0)
      else (args j).relabel (Sum.inl : Empty → Empty ⊕ Fin 0)) =
      (fun j => (Function.update args i t j).relabel (Sum.inl : Empty → Empty ⊕ Fin 0)) := by
    funext j; simp [Function.update]; split <;> simp_all
  rw [hlhs] at hkey
  -- Now hkey : "f(update args i t) = f(args)" ∈ S, which is the symmetric version
  -- We need "f(args) = f(update args i t)" ∈ S, so use symmetry of termEquiv
  -- termEquiv is defined as: termEquiv _ _ _ t₁ t₂ ↔ equal (t₁.relabel Sum.inl)
  -- (t₂.relabel Sum.inl) ∈ S
  -- hkey gives the reverse direction, so we use the symmetry from termEquiv_equivalence
  exact (termEquiv_equivalence C S hmax).symm hkey

/-- Function congruence for term equivalence: if `a i ~ b i` for all i, then
`f(a₁,...,aₙ) ~ f(b₁,...,bₙ)`. Proved by inductively replacing arguments using C6. -/
theorem func_congr (f : L.Functions n) (a b : Fin n → L.Term Empty)
    (hab : ∀ i, termEquiv C S hmax (a i) (b i)) :
    termEquiv C S hmax (Term.func f a) (Term.func f b) := by
  -- Replace arguments one at a time from a to b
  -- Define mixed k = (fun j => if j.val < k then b j else a j)
  -- mixed 0 = a, mixed n = b
  -- Each step: mixed k → mixed (k+1) by replacing argument at position k
  suffices h : ∀ k : ℕ, (hk : k ≤ n) →
      termEquiv C S hmax (Term.func f a)
        (Term.func f (fun j => if j.val < k then b j else a j)) from by
    have hmixed_n := h n le_rfl
    have heq : (fun j : Fin n => if j.val < n then b j else a j) = b := by
      funext j; simp only [j.isLt, ↓reduceIte]
    rwa [heq] at hmixed_n
  intro k
  induction k with
  | zero =>
    intro _
    simp only [Nat.not_lt_zero, ite_false]
    exact (termEquiv_equivalence C S hmax).refl _
  | succ k ih =>
    intro hk
    have hk' : k < n := Nat.lt_of_succ_le hk
    have hkn : k ≤ n := Nat.le_of_lt hk'
    -- By IH: func f a ~ func f (mixed k)
    have step_k := ih hkn
    -- Now replace argument at position ⟨k, hk'⟩
    let i : Fin n := ⟨k, hk'⟩
    let args_k : Fin n → L.Term Empty := fun j => if j.val < k then b j else a j
    -- func_congr_step: func f args_k ~ func f (update args_k i (b i))
    have hab_i : termEquiv C S hmax (args_k i) (b i) := by
      show termEquiv C S hmax (if (i : Fin n).val < k then b i else a i) (b i)
      simp only [show (i : Fin n).val = k from rfl, lt_irrefl, ite_false]
      exact hab ⟨k, hk'⟩
    have step := func_congr_step f args_k i (b i) hab_i
    -- update args_k i (b i) = mixed (k+1)
    have hupdate : Function.update args_k i (b i) =
        (fun j => if j.val < k + 1 then b j else a j) := by
      funext j
      simp only [Function.update]
      split
      · -- j = i, i.e., j.val = k
        rename_i heq
        subst heq
        simp only [show (i : Fin n).val = k from rfl, Nat.lt_succ_iff, le_refl, ite_true]
      · -- j ≠ i
        rename_i hne
        have hne_val : j.val ≠ k := by
          intro h; exact hne (Fin.ext h)
        show (if j.val < k then b j else a j) = (if j.val < k + 1 then b j else a j)
        by_cases hjk : j.val < k
        · simp only [hjk, ite_true, Nat.lt_succ_of_lt hjk]
        · have hjk1 : ¬(j.val < k + 1) := by omega
          simp only [hjk, ite_false, hjk1]
    rw [hupdate] at step
    exact (termEquiv_equivalence C S hmax).trans step_k step

/-- Single-step relation congruence: replacing one argument preserves membership in S. -/
private theorem rel_mem_of_update (R : L.Relations n) (args : Fin n → L.Term Empty)
    (i : Fin n) (t : L.Term Empty)
    (ht : termEquiv C S hmax (args i) t)
    (hmem : BoundedFormulaω.rel R
      (fun j => (args j).relabel (Sum.inl : Empty → Empty ⊕ Fin 0)) ∈ S) :
    BoundedFormulaω.rel R
      (fun j => (Function.update args i t j).relabel (Sum.inl : Empty → Empty ⊕ Fin 0)) ∈ S := by
  -- Build the formula φ(x) = "R(args_with_x_at_i)" with one free variable
  let φ : L.Formulaω (Fin 1) :=
    BoundedFormulaω.rel R (fun j =>
      if j = i then Term.var (Sum.inl (0 : Fin 1))
      else (args j).relabel (Sum.inl ∘ Empty.elim))
  -- Compute what φ.subst (fun _ => s) gives for any closed term s
  have hφ_subst : ∀ s : L.Term Empty,
      φ.subst (fun _ => s) = BoundedFormulaω.rel R (fun j =>
        if j = i then s.relabel (Sum.inl : Empty → Empty ⊕ Fin 0)
        else (args j).relabel (Sum.inl : Empty → Empty ⊕ Fin 0)) := by
    intro s
    show BoundedFormulaω.rel R
      (fun j => ((if j = i then Term.var (Sum.inl (0 : Fin 1))
        else (args j).relabel (Sum.inl ∘ Empty.elim)).subst
          (Sum.elim (Term.relabel Sum.inl ∘ fun _ => s) (Term.var ∘ Sum.inr)))) = _
    congr 1; funext j
    split
    · simp only [Term.subst, Fin.isValue, Sum.elim_inl, Function.comp_apply]
    · exact term_subst_empty_aux (args j) s
  -- φ(args i) = "R(args)" which is in S by hypothesis
  have hφ_ai : φ.subst (fun _ => args i) ∈ S := by
    rw [hφ_subst]
    convert hmem using 2
    funext j; split <;> simp_all
  -- C6 gives S ∪ {φ(t)} ∈ C.sets
  have hc6 : S ∪ {φ.subst (fun _ => t)} ∈ C.toConsistencyProperty.sets :=
    C.C6_eq_subst S hmax.consistent (args i) t φ ht hφ_ai
  rw [hφ_subst] at hc6
  have hkey := hmax.mem_of_union_consistent hc6
  -- Rewrite the if-then-else to Function.update
  convert hkey using 2
  funext j; simp [Function.update]; split <;> simp_all

/-- Relation congruence for term equivalence: if `a i ~ b i` for all i, then
`R(a₁,...,aₙ) ∈ S ↔ R(b₁,...,bₙ) ∈ S`. -/
theorem rel_congr (R : L.Relations n) (a b : Fin n → L.Term Empty)
    (hab : ∀ i, termEquiv C S hmax (a i) (b i)) :
    (BoundedFormulaω.rel R (fun i => (a i).relabel (Sum.inl : Empty → Empty ⊕ Fin 0)) ∈ S) =
    (BoundedFormulaω.rel R (fun i => (b i).relabel (Sum.inl : Empty → Empty ⊕ Fin 0)) ∈ S) := by
  -- Replace arguments one at a time from a to b (same strategy as func_congr)
  suffices h : ∀ k : ℕ, (hk : k ≤ n) →
      (BoundedFormulaω.rel R (fun j => (a j).relabel (Sum.inl : Empty → Empty ⊕ Fin 0)) ∈ S ↔
       BoundedFormulaω.rel R (fun j =>
        ((if j.val < k then b j else a j).relabel (Sum.inl : Empty → Empty ⊕ Fin 0))) ∈ S) from by
    have hmixed_n := h n le_rfl
    have heq : (fun j : Fin n => (if j.val < n then b j else a j).relabel
        (Sum.inl : Empty → Empty ⊕ Fin 0)) =
        (fun j => (b j).relabel (Sum.inl : Empty → Empty ⊕ Fin 0)) := by
      funext j; simp only [j.isLt, ↓reduceIte]
    rw [heq] at hmixed_n
    exact propext hmixed_n
  intro k
  induction k with
  | zero =>
    intro _
    simp only [Nat.not_lt_zero, ite_false]
  | succ k ih =>
    intro hk
    have hk' : k < n := Nat.lt_of_succ_le hk
    have hkn : k ≤ n := Nat.le_of_lt hk'
    have step_k := ih hkn
    let idx : Fin n := ⟨k, hk'⟩
    let args_k : Fin n → L.Term Empty := fun j => if j.val < k then b j else a j
    -- Show args_k idx = a idx (since idx.val = k, not < k)
    have hab_idx : termEquiv C S hmax (args_k idx) (b idx) := by
      show termEquiv C S hmax (if (idx : Fin n).val < k then b idx else a idx) (b idx)
      simp only [show (idx : Fin n).val = k from rfl, lt_irrefl, ite_false]
      exact hab ⟨k, hk'⟩
    -- Show Function.update args_k idx (b idx) = mixed (k+1)
    have hupdate : (fun j => (Function.update args_k idx (b idx) j).relabel
        (Sum.inl : Empty → Empty ⊕ Fin 0)) =
        (fun j => ((if j.val < k + 1 then b j else a j).relabel
          (Sum.inl : Empty → Empty ⊕ Fin 0))) := by
      funext j
      simp only [Function.update]
      split
      · rename_i heq; subst heq
        simp only [show (idx : Fin n).val = k from rfl, Nat.lt_succ_iff, le_refl, ite_true]
      · rename_i hne
        have hne_val : j.val ≠ k := fun h => hne (Fin.ext h)
        show ((if j.val < k then b j else a j).relabel _) =
            ((if j.val < k + 1 then b j else a j).relabel _)
        congr 1
        by_cases hjk : j.val < k
        · simp only [hjk, ite_true, Nat.lt_succ_of_lt hjk]
        · have hjk1 : ¬(j.val < k + 1) := by omega
          simp only [hjk, ite_false, hjk1]
    constructor
    · intro hmem
      have hmem_k := step_k.mp hmem
      have hmem_step := rel_mem_of_update R args_k idx (b idx) hab_idx hmem_k
      rwa [hupdate] at hmem_step
    · intro hmem
      have hmem_k : BoundedFormulaω.rel R
          (fun j => (Function.update args_k idx (b idx) j).relabel
            (Sum.inl : Empty → Empty ⊕ Fin 0)) ∈ S := by
        rwa [hupdate]
      -- Need to go backwards: from update to args_k, using symmetry of termEquiv
      have hab_idx_sym : termEquiv C S hmax (b idx) (args_k idx) := by
        show termEquiv C S hmax (b idx) (if (idx : Fin n).val < k then b idx else a idx)
        simp only [show (idx : Fin n).val = k from rfl, lt_irrefl, ite_false]
        exact (termEquiv_equivalence C S hmax).symm (hab ⟨k, hk'⟩)
      -- Function.update (Function.update args_k idx (b idx)) idx (args_k idx) = args_k
      have hrevert : Function.update (Function.update args_k idx (b idx)) idx (args_k idx) =
          args_k := by
        rw [Function.update_idem, Function.update_eq_self]
      have htermequiv : termEquiv C S hmax
          (Function.update args_k idx (b idx) idx) (args_k idx) := by
        rw [Function.update_self]
        exact hab_idx_sym
      have hmem_revert := rel_mem_of_update R (Function.update args_k idx (b idx))
        idx (args_k idx) htermequiv hmem_k
      rw [hrevert] at hmem_revert
      exact step_k.mpr hmem_revert

/-- The language structure on the term model.

**Function interpretation**: `funMap f [⟦t₁⟧,...,⟦tₙ⟧] = ⟦f(t₁,...,tₙ)⟧`.
**Relation interpretation**: `RelMap R [⟦t₁⟧,...,⟦tₙ⟧] ↔ rel R [t₁,...,tₙ] ∈ S*`. -/
noncomputable instance termModelStructure :
    L.Structure (TermModel C S hmax) where
  funMap {n} f xs :=
    @Quotient.finLiftOn (Fin n) _ _ (fun _ => L.Term Empty) (termSetoidFamily C S hmax n)
      (TermModel C S hmax) xs
      (fun ts => TermModel.mk (Term.func f ts))
      (fun a b hab => Quotient.sound (func_congr f a b hab))
  RelMap {n} R xs :=
    @Quotient.finLiftOn (Fin n) _ _ (fun _ => L.Term Empty) (termSetoidFamily C S hmax n)
      Prop xs
      (fun ts => BoundedFormulaω.rel R
        (fun i => (ts i).relabel (Sum.inl : Empty → Empty ⊕ Fin 0)) ∈ S)
      (fun a b hab => rel_congr R a b hab)

/-! ### Truth Lemma Infrastructure -/

/-- In the term model, evaluating a closed term gives its equivalence class. -/
theorem term_realize_eq_mk (t : L.Term Empty) :
    t.realize (Empty.elim : Empty → TermModel C S hmax) = TermModel.mk t := by
  induction t with
  | var e => exact Empty.elim e
  | func f ts ih =>
    simp only [Term.realize, TermModel.mk]
    show Structure.funMap f (fun i => (ts i).realize Empty.elim) = _
    have h_eq : (fun i => (ts i).realize (Empty.elim : Empty → TermModel C S hmax)) =
        (fun i => TermModel.mk (ts i)) := funext ih
    rw [h_eq]
    show termModelStructure.funMap f (fun i => TermModel.mk (ts i)) = TermModel.mk (Term.func f ts)
    -- funMap is defined via Quotient.finLiftOn; when applied to reps,
    -- it gives the function applied to reps
    unfold termModelStructure TermModel.mk
    exact congr_fun (congr_fun (Quotient.finLiftOn_mk ts) _) _

/-- Every element of the term model is the equivalence class of some term. -/
theorem TermModel.exists_rep (x : TermModel C S hmax) :
    ∃ t : L.Term Empty, TermModel.mk t = x :=
  Quotient.exists_rep x

/-! ### Term_m005 Conversion for Empty Variable Types

Since `Empty ⊕ Fin 0` has no inhabitants, terms of type `Term_m005 (Empty ⊕ Fin 0)` are
ground terms (built from function symbols only). We provide a conversion to
`Term_m005 Empty` and show it preserves semantics and set membership. -/

/-- Convert a term with variables in `Empty ⊕ Fin 0` to a term with variables in `Empty`.
Since both types are uninhabited, this is a purely structural operation on the function
symbols. -/
private def Term.toEmpty : L.Term (Empty ⊕ Fin 0) → L.Term Empty
  | .var x => match x with
    | Sum.inl e => Empty.elim e
    | Sum.inr i => i.elim0
  | .func f ts => .func f (fun i => (ts i).toEmpty)

/-- Relabeling a `toEmpty`-converted term back to `Empty ⊕ Fin 0` recovers the original term. -/
private theorem Term.toEmpty_relabel_inl (t : L.Term (Empty ⊕ Fin 0)) :
    (t.toEmpty).relabel (Sum.inl : Empty → Empty ⊕ Fin 0) = t := by
  induction t with
  | var x =>
    rcases x with e | i
    · exact Empty.elim e
    · exact i.elim0
  | func f ts ih =>
    simp only [Term.toEmpty, Term.relabel]
    congr 1; funext i; exact ih i

/-- Evaluating a term in `Term_m005 (Empty ⊕ Fin 0)` with any assignment equals evaluating
its `toEmpty` version with `Empty.elim`. Both types of variables are uninhabited. -/
private theorem Term.realize_toEmpty {M : Type*} [L.Structure M]
    (t : L.Term (Empty ⊕ Fin 0)) (v : Empty ⊕ Fin 0 → M) :
    t.realize v = (t.toEmpty).realize (Empty.elim : Empty → M) := by
  induction t with
  | var x =>
    rcases x with e | i
    · exact Empty.elim e
    · exact i.elim0
  | func f ts ih =>
    simp only [Term.toEmpty, Term.realize]
    congr 1; funext i; exact ih i

/-- In the term model, `TermModel.mk a = TermModel.mk b ↔ termEquiv a b`. -/
private theorem mk_eq_iff_termEquiv (a b : L.Term Empty) :
    TermModel.mk (hmax := hmax) a = TermModel.mk b ↔ termEquiv C S hmax a b := by
  show Quotient.mk _ a = Quotient.mk _ b ↔ _
  exact Quotient.eq (r := termSetoid C S hmax)

/-! ### Opening Bound Variables

`BoundedFormulaω.openBounds` is defined in `Operations.lean` and converts bound
variables to free variables. The truth lemma uses the semantic roundtrip
(`realize_openBounds`) rather than the syntactic roundtrip. -/

/-! ### Semantic Roundtrip for openBounds -/

/-! ### Truth Lemma -/

/-- **Truth Lemma**: A sentence belongs to the maximal consistent set S* if and
only if it is true in the term model.

This is proved by recursion on the sentence, with the biconditional proved
simultaneously at each step. The forward direction uses the consistency property
axioms to decompose formulas. The backward direction uses maximality (decidability)
and the dual axioms (C1', C3', C4') to derive contradictions.

Cases:
- (C0) for `falsum`: falsum is never in S (C0) and never realized.
- (C1, C1') for `imp`: forward uses C1 + IH; backward uses decidability + C1' + IH.
- (C3, C3') for `iInf`: forward uses C3 + IH; backward uses decidability + C3' + IH.
- (C4, C4') for `iSup`: forward uses C4 + IH; backward uses decidability + C4' + IH.
- (C5, C6) for `equal`: uses term model quotient structure.
- Term_m005 model structure for `rel`: uses definition of RelMap on term model.
- (C7, C7_all) for `all`: uses openBounds roundtrip. -/
theorem truthLemma :
    (σ : L.Sentenceω) → (σ ∈ S ↔ Sentenceω.Realize σ (TermModel C S hmax))
  | .falsum => by
    constructor
    · intro h; exact absurd h (C.toConsistencyProperty.C0_no_falsum S hmax.consistent)
    · intro h; exact absurd h id
  | .imp φ ψ => by
    have ihφ := truthLemma φ
    have ihψ := truthLemma ψ
    constructor
    · -- Forward: imp φ ψ ∈ S → (Realize φ M → Realize ψ M)
      intro himp hφ_real
      -- C1: from imp φ ψ ∈ S, either φ.not ∈ S or ψ ∈ S
      rcases hmax.imp_mem himp with h | h
      · -- φ.not ∈ S means φ ∉ S. But IH backward gives φ ∈ S from Realize φ M. Contradiction.
        exact absurd (ihφ.mpr hφ_real) ((hmax.not_mem_iff φ).mp h)
      · -- ψ ∈ S, so Realize ψ M by IH forward
        exact ihψ.mp h
    · -- Backward: (Realize φ M → Realize ψ M) → imp φ ψ ∈ S
      intro hreal
      -- Decidability: imp φ ψ ∈ S or (imp φ ψ).not ∈ S
      rcases hmax.decide (BoundedFormulaω.imp φ ψ) with h | h
      · exact h
      · -- C1': from (imp φ ψ).not ∈ S, get φ ∈ S and ψ.not ∈ S
        obtain ⟨hφ_mem, hψnot⟩ := hmax.neg_imp_mem h
        -- φ ∈ S → Realize φ M → Realize ψ M → ψ ∈ S, contradicting ψ.not ∈ S
        exact absurd (ihψ.mpr (hreal (ihφ.mp hφ_mem))) ((hmax.not_mem_iff ψ).mp hψnot)
  | .iSup φs => by
    constructor
    · -- Forward: iSup φs ∈ S → ∃ k, Realize (φs k) M
      intro h
      obtain ⟨k, hk⟩ := hmax.iSup_mem h
      exact ⟨k, (truthLemma (φs k)).mp hk⟩
    · -- Backward: (∃ k, Realize (φs k) M) → iSup φs ∈ S
      intro ⟨k, hk⟩
      rcases hmax.decide (BoundedFormulaω.iSup φs) with h | h
      · exact h
      · -- C4': from (iSup φs).not ∈ S, get (φs k).not ∈ S for all k
        have hkn := hmax.neg_iSup_mem h k
        -- IH backward: Realize (φs k) M → φs k ∈ S, contradicting (φs k).not ∈ S
        exact absurd ((truthLemma (φs k)).mpr hk) ((hmax.not_mem_iff (φs k)).mp hkn)
  | .iInf φs => by
    constructor
    · -- Forward: iInf φs ∈ S → ∀ k, Realize (φs k) M
      intro h k
      exact (truthLemma (φs k)).mp (hmax.iInf_mem h k)
    · -- Backward: (∀ k, Realize (φs k) M) → iInf φs ∈ S
      intro h
      rcases hmax.decide (BoundedFormulaω.iInf φs) with h2 | h2
      · exact h2
      · -- C3': from (iInf φs).not ∈ S, get ∃ k, (φs k).not ∈ S
        obtain ⟨k, hkn⟩ := hmax.neg_iInf_mem h2
        -- IH backward: Realize (φs k) M → φs k ∈ S, contradicting (φs k).not ∈ S
        exact absurd ((truthLemma (φs k)).mpr (h k)) ((hmax.not_mem_iff (φs k)).mp hkn)
  | .equal t₁ t₂ => by
    -- `SentenceInf.Realize` is a plain definition upstream, so bridge to the term equation with
    -- `show` rather than trying to rewrite with a bounded-formula realization lemma
    show (BoundedFormulaω.equal t₁ t₂ ∈ S) ↔
      t₁.realize (Sum.elim (Empty.elim : Empty → TermModel C S hmax) Fin.elim0) =
        t₂.realize (Sum.elim (Empty.elim : Empty → TermModel C S hmax) Fin.elim0)
    constructor
    · intro h
      rw [Term.realize_toEmpty t₁, Term.realize_toEmpty t₂, term_realize_eq_mk, term_realize_eq_mk]
      rw [(mk_eq_iff_termEquiv _ _)]
      show termEquiv C S hmax t₁.toEmpty t₂.toEmpty
      unfold termEquiv
      rwa [← Term.toEmpty_relabel_inl t₁, ← Term.toEmpty_relabel_inl t₂] at h
    · intro h
      rw [Term.realize_toEmpty t₁, Term.realize_toEmpty t₂,
          term_realize_eq_mk, term_realize_eq_mk] at h
      rw [(mk_eq_iff_termEquiv _ _)] at h
      change termEquiv C S hmax t₁.toEmpty t₂.toEmpty at h
      unfold termEquiv at h
      rwa [← Term.toEmpty_relabel_inl t₁, ← Term.toEmpty_relabel_inl t₂]
  | .rel R ts => by
    -- Goal: rel R ts ∈ S ↔ Sentenceω.Realize (rel R ts) (TermModel C S hmax)
    -- RHS unfolds to RelMap R (fun i => (ts i).realize (Sum.elim Empty.elim Fin.elim0))
    show (BoundedFormulaω.rel R ts ∈ S) ↔
      Structure.RelMap R (fun i => (ts i).realize
        (Sum.elim (Empty.elim : Empty → TermModel C S hmax) Fin.elim0))
    -- Rewrite each term's realize to TermModel.mk (ts i).toEmpty
    have hts : (fun i => (ts i).realize (Sum.elim (Empty.elim
        : Empty → TermModel C S hmax) Fin.elim0)) =
        (fun i => TermModel.mk ((ts i).toEmpty)) := by
      funext i; rw [Term.realize_toEmpty (ts i), term_realize_eq_mk]
    rw [hts]
    -- Unfold RelMap on the term model using finLiftOn_mk
    show (BoundedFormulaω.rel R ts ∈ S) ↔
      @Quotient.finLiftOn _ _ _ (fun _ => L.Term Empty) (termSetoidFamily C S hmax _)
        Prop (fun i => Quotient.mk _ ((ts i).toEmpty))
        (fun ts => BoundedFormulaω.rel R
          (fun i => (ts i).relabel (Sum.inl : Empty → Empty ⊕ Fin 0)) ∈ S)
        (fun a b hab => rel_congr R a b hab)
    have hsimp := congr_fun (congr_fun
      (Quotient.finLiftOn_mk (S := termSetoidFamily C S hmax _)
        (β := Prop) (fun i => (ts i).toEmpty))
      (fun ts => BoundedFormulaω.rel R
        (fun i => (ts i).relabel (Sum.inl : Empty → Empty ⊕ Fin 0)) ∈ S))
      (fun a b hab => rel_congr R a b hab)
    rw [hsimp]; dsimp only []
    -- Now goal is: rel R ts ∈ S ↔ rel R (fun i => ((ts i).toEmpty).relabel Sum.inl) ∈ S
    have hconv : (fun i => ((ts i).toEmpty).relabel (Sum.inl : Empty → Empty ⊕ Fin 0)) =
        (fun i => ts i) := funext (fun i => Term.toEmpty_relabel_inl (ts i))
    rw [hconv]
  | .all φ => by
    -- φ : BoundedFormulaω Empty 1, all φ : Sentenceω
    -- Goal: all φ ∈ S ↔ ∀ m : TermModel, φ.Realize Empty.elim (Fin.snoc Fin.elim0 m)
    -- Strategy:
    --   Forward: all φ ∈ S → for each closed term t, (openBounds φ).subst t ∈ S
    --     → by IH, Sentenceω.Realize ((openBounds φ).subst t) TermModel
    --     → by realize_subst + realize_openBounds, φ.Realize Empty.elim (snoc Fin.elim0
    -- (TermModel.mk t))
    --     → since every m = TermModel.mk t, we get the universal.
    --   Backward: by decidability, either all φ ∈ S or (all φ).not ∈ S.
    --     If (all φ).not ∈ S, by C7_neg_all_bound, ∃ t, ((openBounds φ).subst t).not ∈ S
    --     → by IH (contrapositive), ¬ Sentenceω.Realize ((openBounds φ).subst t) TermModel
    --     → by realize_subst + realize_openBounds, ¬ φ.Realize Empty.elim (snoc Fin.elim0
    -- (TermModel.mk t))
    --     → contradicts the universal hypothesis.
    -- Helper: connect substitution realization with φ realization
    have realize_subst_openBounds : ∀ (t : L.Term Empty),
        Sentenceω.Realize ((φ.openBounds).subst (fun _ => t)) (TermModel C S hmax) ↔
        φ.Realize (Empty.elim : Empty → TermModel C S hmax)
          (Fin.snoc Fin.elim0 (t.realize (Empty.elim : Empty → TermModel C S hmax))) := by
      intro t
      -- `SentenceInf.Realize` and `FormulaInf.Realize` are plain definitions upstream, not
      -- reducible abbreviations, so a lemma stated at one level cannot be `rw`-keyed against a
      -- goal at another; chain the three steps by application instead.
      have hsubst : Sentenceω.Realize ((φ.openBounds).subst (fun _ => t)) (TermModel C S hmax) ↔
          Formulaω.Realize (φ.openBounds)
            (fun _ => t.realize (Empty.elim : Empty → TermModel C S hmax)) :=
        BoundedFormulaω.realize_subst (fun _ => t) (φ.openBounds)
          (Empty.elim : Empty → TermModel C S hmax) Fin.elim0
      -- `Fin 1 → M` is determined by its value at `0`, and both `fun _ => x` and
      -- `Fin.snoc Fin.elim0 x` send `0` to `x`.
      have heq : (fun (_ : Fin 1) => t.realize (Empty.elim : Empty → TermModel C S hmax)) =
          Fin.snoc Fin.elim0 (t.realize (Empty.elim : Empty → TermModel C S hmax)) := by
        funext i
        exact Fin.eq_zero i ▸ (snoc_elim0_zero_eq (t.realize Empty.elim)).symm
      exact hsubst.trans ((realize_openBounds φ _).trans
        (Iff.of_eq (congrArg
          (BoundedFormulaω.Realize φ (Empty.elim : Empty → TermModel C S hmax)) heq)))
    constructor
    · -- Forward: all φ ∈ S → ∀ m : TermModel, φ.Realize Empty.elim (snoc Fin.elim0 m)
      intro hall m
      -- Every element of TermModel is TermModel.mk t for some t
      obtain ⟨t, rfl⟩ := TermModel.exists_rep m
      -- all φ ∈ S → (openBounds φ).subst t ∈ S by C7_all_bound
      have hmem := ConsistencyPropertyEq.MaximalConsistent.all_bound_mem hmax hall t
      -- By IH: membership ↔ realization
      have ih_subst := truthLemma ((φ.openBounds).subst (fun _ => t))
      rw [ih_subst] at hmem
      -- Connect to φ.Realize using realize_subst_openBounds
      rw [← term_realize_eq_mk]
      exact (realize_subst_openBounds t).mp hmem
    · -- Backward: (∀ m, φ.Realize ...) → all φ ∈ S
      intro hreal
      -- Decidability: either all φ ∈ S or (all φ).not ∈ S
      rcases hmax.decide (BoundedFormulaω.all φ) with h | h
      · exact h
      · -- (all φ).not ∈ S → ∃ t, ((openBounds φ).subst t).not ∈ S
        obtain ⟨t, ht⟩ := ConsistencyPropertyEq.MaximalConsistent.neg_all_bound_mem hmax h
        -- ¬φ(t) ∈ S means φ(t) ∉ S
        have hnotin := (hmax.not_mem_iff _).mp ht
        -- By IH: membership ↔ realization, so ¬ realization
        have ih_subst := truthLemma ((φ.openBounds).subst (fun _ => t))
        have hnotreal : ¬ Sentenceω.Realize ((φ.openBounds).subst
            (fun _ => t)) (TermModel C S hmax) :=
          fun habs => hnotin (ih_subst.mpr habs)
        -- By realize_subst_openBounds, this contradicts hreal at TermModel.mk t
        exact absurd (hreal (TermModel.mk t))
          (fun habs => hnotreal ((realize_subst_openBounds t).mpr
              (by rw [term_realize_eq_mk]; exact habs)))
termination_by σ => σ.depth
decreasing_by
  all_goals first
    | exact depth_lt_imp_left
    | exact depth_lt_imp_right
    | exact depth_lt_iSup _

    | exact depth_openBounds_subst_lt _

/-! ### Model Existence from Truth Lemma -/

/-- The term model satisfies every sentence in S*. -/
theorem termModel_models_maximal :
    Theoryω.Model S (TermModel C S hmax) := by
  intro φ hφ
  exact (truthLemma φ).mp hφ

end Language

end FirstOrder

end

end _Consolidated_005

-- Source: InfinitaryLogic.Methods.EM.Realization
section _Consolidated_006

/-!
# Template-to-`L[[J]]`-theory bridge for Lω₁ω

For each Lω₁ω template `T : Lomega1omegaTemplate L` and each linearly ordered
index type `J`, this file builds the set of `L[[J]]`-sentences whose models are
exactly the `L[[J]]`-structures whose constants realize `T`. The bridge
consists of:

- `templateSentence φ t`: the `L[[J]]`-sentence "`φ` holds on the constants
  indexed by the increasing tuple `t : Fin n ↪o J`".
- `realize_templateSentence`: the semantic bridge — realizing
  `templateSentence φ t` in an `L[[J]]`-expansion of an `L`-structure `M`
  (built from a function `σ : J → M`) is equivalent to realizing the
  underlying Lω₁ω formula `φ` on the tuple `σ ∘ t`.
- `templateTheory T J`: the set of `L[[J]]`-sentences obtained by including,
  for each `(n, φ, t)`, either `templateSentence φ t` (if `T.truth φ`) or its
  negation (if `¬ T.truth φ`).
- `IsLomega1omegaIndiscernible.templateTheory_finitelySatisfiable`: when the
  template comes from an indiscernible sequence indexed by an infinite linear
  order, every finite subset of the resulting template theory is satisfiable
  in the source model.

This file does **not** turn the template into a single model — that step is
blocked both by uncountable `J` (the language `L[[J]]` has uncountably many
constant symbols) and, even for countable `J`, by the fact that `templateTheory T J`
inherits the continuum size of the Lω₁ω formula syntax. Any future
model-realizing tranche will need to restrict to a countable sub-theory.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v w

namespace FirstOrder.Language

variable {L : Language.{u, v}}

/-! ### Section 1: a `Fin n` order-embedding into any infinite linear order -/

/-- Any infinite linear order admits a strictly-increasing tuple of every
finite length. Constructed by sorting `n` distinct elements obtained from
`Infinite.natEmbedding`. -/
theorem Fin.exists_orderEmbedding_of_infinite
    {I : Type*} [LinearOrder I] [Infinite I] (n : ℕ) :
    Nonempty (Fin n ↪o I) := by
  classical
  let f : ℕ ↪ I := Infinite.natEmbedding I
  let s : Finset I := (Finset.range n).image f
  have hcard : s.card = n := by
    rw [Finset.card_image_of_injective _ f.injective, Finset.card_range]
  exact ⟨s.orderEmbOfFin hcard⟩

/-- `Fin n ↪o J` is countable whenever `J` is countable. The injection from
`Fin n ↪o J` to `Fin n → J` via `DFunLike.coe` is injective (by
`DFunLike.coe_injective`), and `Fin n → J` is countable when `J` is countable
because `Fin n` is finite. -/
theorem Fin.countable_orderEmbedding (n : ℕ) {J : Type*} [LinearOrder J]
    [Countable J] : Countable (Fin n ↪o J) :=
  Function.Injective.countable
    (f := fun e : Fin n ↪o J => (⇑e : Fin n → J))
    (fun _ _ h => DFunLike.coe_injective h)

/-! ### Section 2: `templateSentence` — the L[[J]]-sentence "φ on the constants of `t`" -/

namespace Lomega1omegaTemplate

variable {J : Type u} [LinearOrder J]

/-- The `L[[J]]`-sentence expressing "`φ` holds when its `n` bound variables are
interpreted as the constants `c_{t 0}, …, c_{t (n-1)}`". Built by lifting `φ`
to `L[[J]]`, opening its bound variables, and substituting them with the
closed terms for the constants `t 0, …, t (n-1)`. -/
def templateSentence
    {n : ℕ} (φ : L.BoundedFormulaω Empty n) (t : Fin n ↪o J) :
    L[[J]].Sentenceω :=
  let φ' : L[[J]].BoundedFormulaω Empty n := φ.mapLanguage (L.lhomWithConstants J)
  let φ'' : L[[J]].Formulaω (Fin n) := φ'.openBounds
  let tf : Fin n → L[[J]].Term Empty :=
    fun i => Term.func (Sum.inr (t i) : L[[J]].Functions 0) Fin.elim0
  φ''.subst tf

end Lomega1omegaTemplate

/-! ### Section 3: `realize_templateSentence` — semantic bridge to `φ.Realize` -/

/-- Realizing `templateSentence φ t` in an `L[[J]]`-expansion of `M` (built from
a function `σ : J → M` via `constantsOn.structure σ`) is equivalent to realizing
`φ` itself on the tuple `σ ∘ t : Fin n → M`. The proof composes
`realize_subst`, `realize_openBounds`, and `realize_mapLanguage`. -/
theorem realize_templateSentence
    {M : Type*} [L.Structure M]
    {J : Type u} [LinearOrder J] (σ : J → M)
    {n : ℕ} (φ : L.BoundedFormulaω Empty n) (t : Fin n ↪o J) :
    letI : (constantsOn J).Structure M := constantsOn.structure σ
    Sentenceω.Realize (Lomega1omegaTemplate.templateSentence φ t) M ↔
      φ.Realize (Empty.elim : Empty → M) (σ ∘ t) := by
  let : (constantsOn J).Structure M := constantsOn.structure σ
  -- Unfold templateSentence and Sentenceω.Realize
  show BoundedFormulaω.Realize _ Empty.elim Fin.elim0 ↔ _
  rw [Lomega1omegaTemplate.templateSentence, BoundedFormulaω.realize_subst]
  -- The substituted function is definitionally `σ ∘ t` because each constant
  -- term `Sum.inr (t i)` evaluates to `σ (t i)` via `constantsOn.structure σ`.
  -- Now we need to dispose of the `openBounds` and `mapLanguage` layers.
  -- After realize_subst, the goal is:
  --   BoundedFormulaω.Realize ((φ.mapLanguage _).openBounds) (σ ∘ t) Fin.elim0 ↔
  --     φ.Realize Empty.elim (σ ∘ t)
  -- which equals (definitionally) Formulaω.Realize ((φ.mapLanguage _).openBounds) (σ ∘ t).
  exact (realize_openBounds _ _).trans
        (BoundedFormulaω.realize_mapLanguage _ _ _ _)

/-! ### Section 4: `templateTheory` — the L[[J]]-theory pinning down the template -/

namespace Lomega1omegaTemplate

variable {J : Type u} [LinearOrder J]

/-- The `L[[J]]`-theory whose models are exactly the `L[[J]]`-structures whose
constants realize the template `T`. For each formula `φ` and each increasing
tuple `t : Fin n ↪o J`, the theory contains either `templateSentence φ t` (if
`T.truth φ`) or its negation (if `¬ T.truth φ`). Both directions are needed:
without the negative sentences, a model could realize formulas the template
declares false. -/
def templateTheory (T : Lomega1omegaTemplate L) (J : Type u) [LinearOrder J] :
    Set L[[J]].Sentenceω :=
  { σ : L[[J]].Sentenceω |
      ∃ (n : ℕ) (φ : L.BoundedFormulaω Empty n) (t : Fin n ↪o J),
        (T.truth φ ∧ σ = templateSentence φ t) ∨
        (¬ T.truth φ ∧ σ = (templateSentence φ t).not) }

/-- The restricted template theory: like `templateTheory`, but only includes
sentences for formulas whose `(arity, φ)`-pair lies in the family `Γ`. When
`Γ` and `J` are both countable, the resulting theory is countable (see
`templateTheoryOn_countable`), making it a candidate input to
`model_existence` — which the full `templateTheory` can never be. -/
def templateTheoryOn
    (T : Lomega1omegaTemplate L)
    (Γ : Set (Σ n, L.BoundedFormulaω Empty n))
    (J : Type u) [LinearOrder J] :
    Set L[[J]].Sentenceω :=
  { σ : L[[J]].Sentenceω |
      ∃ (n : ℕ) (φ : L.BoundedFormulaω Empty n) (t : Fin n ↪o J),
        ⟨n, φ⟩ ∈ Γ ∧
        ((T.truth φ ∧ σ = templateSentence φ t) ∨
         (¬ T.truth φ ∧ σ = (templateSentence φ t).not)) }

/-- Monotonicity: the restricted template theory is a subset of the full
template theory. -/
theorem templateTheoryOn_subset_templateTheory
    (T : Lomega1omegaTemplate L)
    (Γ : Set (Σ n, L.BoundedFormulaω Empty n))
    (J : Type u) [LinearOrder J] :
    T.templateTheoryOn Γ J ⊆ T.templateTheory J := by
  rintro σ ⟨n, φ, t, _hΓ, hcase⟩
  exact ⟨n, φ, t, hcase⟩

/-- Monotonicity of `templateTheoryOn` in the formula family `Γ`: enlarging
`Γ` can only enlarge the restricted template theory. -/
theorem templateTheoryOn_mono
    (T : Lomega1omegaTemplate L)
    {Γ Γ' : Set (Σ n, L.BoundedFormulaω Empty n)} (hΓ : Γ ⊆ Γ')
    (J : Type u) [LinearOrder J] :
    T.templateTheoryOn Γ J ⊆ T.templateTheoryOn Γ' J := by
  rintro σ ⟨n, φ, t, hΓφ, hcase⟩
  exact ⟨n, φ, t, hΓ hΓφ, hcase⟩

/-- When the family `Γ` and the index type `J` are both countable, the
restricted template theory is countable. This is the point of `templateTheoryOn`:
the full `templateTheory T J` is always continuum-sized (Lω₁ω formulas form a
continuum), but the restricted theory can be countable and thus a candidate
input to `model_existence`. -/
theorem templateTheoryOn_countable
    {T : Lomega1omegaTemplate L}
    {Γ : Set (Σ n, L.BoundedFormulaω Empty n)} (hΓ : Γ.Countable)
    {J : Type u} [LinearOrder J] [Countable J] :
    (T.templateTheoryOn Γ J).Countable := by
  classical
  have : Countable ↥Γ := hΓ.to_subtype
  have : ∀ n : ℕ, Countable (Fin n ↪o J) := fun n => Fin.countable_orderEmbedding n
  have : Countable (Σ x : ↥Γ, Fin x.val.1 ↪o J) := inferInstance
  refine (Set.countable_range (fun p : Σ x : ↥Γ, Fin x.val.1 ↪o J =>
    if T.truth p.1.val.2 then templateSentence p.1.val.2 p.2
    else (templateSentence p.1.val.2 p.2).not)).mono ?_
  rintro σ ⟨n, φ, t, hΓφ, hcase⟩
  refine ⟨⟨⟨⟨n, φ⟩, hΓφ⟩, t⟩, ?_⟩
  rcases hcase with ⟨hpos, heq⟩ | ⟨hneg, heq⟩
  · simp only [ite_eq_left hpos]
    exact heq.symm
  · simp only [ite_eq_right hneg]
    exact heq.symm

end Lomega1omegaTemplate

/-! ### Section 5: finite satisfiability of `templateTheory` in the source model -/

/-- If `h : IsLomega1omegaIndiscernible a` for `a : I → M` over an infinite linear
order `I`, then every finite subset of `templateTheory h.template J` is
satisfiable in the source model `M`, expanded to an `L[[J]]`-structure via an
appropriate interpretation `σ : J → M`. The interpretation is built by sorting
the finitely many J-indices appearing in the finite fragment, embedding them
into `I` via `[Infinite I]`, and pulling them through `a`. -/
theorem IsLomega1omegaIndiscernible.templateTheory_finitelySatisfiable
    {I : Type w} [LinearOrder I] [Infinite I]
    {M : Type*} [L.Structure M] {a : I → M}
    (h : IsLomega1omegaIndiscernible (L := L) a)
    {J : Type u} [LinearOrder J]
    {F : Set L[[J]].Sentenceω}
    (hFin : F.Finite) (hSub : F ⊆ h.template.templateTheory J) :
    ∃ σ : J → M,
      letI : (constantsOn J).Structure M := constantsOn.structure σ
      ∀ τ ∈ F, Sentenceω.Realize τ M := by
  classical
  -- Step 1: pick a base point i₀ ∈ I, m₀ := a i₀ ∈ M
  have : Nonempty I := inferInstance
  let i₀ : I := Classical.arbitrary I
  let m₀ : M := a i₀
  -- Step 2: extract witnesses for each τ ∈ F
  -- Each τ ∈ F is in templateTheory, giving (n_τ, φ_τ, t_τ) and a sign disjunction.
  have witness : ∀ τ : F, ∃ (n : ℕ) (φ : L.BoundedFormulaω Empty n) (t : Fin n ↪o J),
      (h.template.truth φ ∧ (τ : L[[J]].Sentenceω) = Lomega1omegaTemplate.templateSentence φ t) ∨
      (¬ h.template.truth φ ∧
        (τ : L[[J]].Sentenceω) = (Lomega1omegaTemplate.templateSentence φ t).not) :=
    fun τ => hSub τ.property
  choose nOf phiOf tOf hOf using witness
  -- Step 3: collect mentioned J-indices into a finset and sort
  have : Fintype ↥F := hFin.fintype
  let S : Finset J := (Finset.univ : Finset ↥F).biUnion
    (fun τ => (Finset.univ : Finset (Fin (nOf τ))).image (fun i => tOf τ i))
  let k : ℕ := S.card
  let orderIso : Fin k ≃o ↥S := S.orderIsoOfFin rfl
  obtain ⟨f⟩ := Fin.exists_orderEmbedding_of_infinite (I := I) k
  -- Step 4: define σ : J → M, piecewise on membership in S
  let σ : J → M := fun j =>
    if hj : j ∈ S then a (f (orderIso.symm ⟨j, hj⟩)) else m₀
  refine ⟨σ, ?_⟩
  let : (constantsOn J).Structure M := constantsOn.structure σ
  -- Step 5: verify each τ ∈ F realizes
  -- Helper: every value of every t_τ lies in S
  have htS : ∀ (τ : ↥F) (i : Fin (nOf τ)), tOf τ i ∈ S := by
    intro τ i
    exact Finset.mem_biUnion.mpr ⟨τ, Finset.mem_univ _,
      Finset.mem_image.mpr ⟨i, Finset.mem_univ _, rfl⟩⟩
  -- Helper: for each τ, the factorization t'_τ : Fin (nOf τ) → Fin k
  let t'Of : ∀ (τ : ↥F), Fin (nOf τ) → Fin k :=
    fun τ i => orderIso.symm ⟨tOf τ i, htS τ i⟩
  -- t'Of τ is strictly monotone
  have t'Of_strictMono : ∀ (τ : ↥F), StrictMono (t'Of τ) := by
    intro τ i j hij
    have h1 : (tOf τ i : J) < tOf τ j := (tOf τ).strictMono hij
    show orderIso.symm ⟨tOf τ i, htS τ i⟩ < orderIso.symm ⟨tOf τ j, htS τ j⟩
    rw [orderIso.symm.lt_iff_lt]
    exact h1
  -- f ∘ t'Of τ : Fin (nOf τ) → I is strictly monotone
  have ft'_strictMono : ∀ (τ : ↥F), StrictMono (fun i => f (t'Of τ i)) :=
    fun τ => f.strictMono.comp (t'Of_strictMono τ)
  -- σ ∘ tOf τ = a ∘ (f ∘ t'Of τ) as functions Fin (nOf τ) → M
  have sigma_eq : ∀ (τ : ↥F),
      (σ ∘ (fun i => tOf τ i) : Fin (nOf τ) → M) =
      (fun i => a (f (t'Of τ i))) := by
    intro τ
    funext i
    show σ (tOf τ i) = a (f (t'Of τ i))
    show (if hj : tOf τ i ∈ S then a (f (orderIso.symm ⟨tOf τ i, hj⟩)) else m₀) =
         a (f (orderIso.symm ⟨tOf τ i, htS τ i⟩))
    rw [dite_eq_left (htS τ i)]
  -- Now verify each τ ∈ F
  intro τ hτ
  let τ' : ↥F := ⟨τ, hτ⟩
  show Sentenceω.Realize (↑τ' : L[[J]].Sentenceω) M
  rcases hOf τ' with ⟨hpos, heq⟩ | ⟨hneg, heq⟩
  · -- positive case: τ = templateSentence (phiOf τ') (tOf τ')
    rw [heq, realize_templateSentence σ (phiOf τ') (tOf τ')]
    -- Goal: (phiOf τ').Realize Empty.elim (σ ∘ tOf τ')
    rw [show (σ ∘ ⇑(tOf τ') : Fin (nOf τ') → M) = (fun i => a (f (t'Of τ' i))) from
        sigma_eq τ']
    -- Goal: (phiOf τ').Realize Empty.elim (fun i => a (f (t'Of τ' i)))
    -- which equals (a ∘ (f ∘ t'Of τ'))
    show (phiOf τ').Realize (Empty.elim : Empty → M) (a ∘ (fun i => f (t'Of τ' i)))
    exact (h.template_truth_iff (phiOf τ') (ft'_strictMono τ')).mp hpos
  · -- negative case: τ = (templateSentence (phiOf τ') (tOf τ')).not
    rw [heq]
    show ¬ Sentenceω.Realize (Lomega1omegaTemplate.templateSentence (phiOf τ') (tOf τ')) M
    rw [realize_templateSentence σ (phiOf τ') (tOf τ')]
    rw [show (σ ∘ ⇑(tOf τ') : Fin (nOf τ') → M) = (fun i => a (f (t'Of τ' i))) from
        sigma_eq τ']
    show ¬ (phiOf τ').Realize (Empty.elim : Empty → M) (a ∘ (fun i => f (t'Of τ' i)))
    intro hrealize
    apply hneg
    exact (h.template_truth_iff (phiOf τ') (ft'_strictMono τ')).mpr hrealize

/-- Restricted-indiscernibility variant of `templateTheory_finitelySatisfiable`:
every finite subset of `(templateOfSeq a).templateTheoryOn Γ J` is
satisfiable in the source model, provided `a` is restricted-indiscernible
on `Γ` (not on all formulas).

This is a **fresh specialized proof**, not a delegation through the
full-indiscernibility version: the witness extraction explicitly carries
`⟨n, φ⟩ ∈ Γ` so that the weaker `templateOfSeq_truth_iff` applies at
the final step. The `σ`/Finset plumbing is identical to the full version
at lines 208-295; only the witness-extraction step (Step 2) and the
final `template_truth_iff` calls (Step 5) differ. -/
theorem IsLomega1omegaIndiscernibleOn.templateTheoryOn_finitelySatisfiable
    {I : Type w} [LinearOrder I] [Infinite I]
    {M : Type*} [L.Structure M] {a : I → M}
    {Γ : Set (Σ n, L.BoundedFormulaω Empty n)}
    (h : IsLomega1omegaIndiscernibleOn (L := L) a Γ)
    {J : Type u} [LinearOrder J]
    {F : Set L[[J]].Sentenceω}
    (hFin : F.Finite) (hSub : F ⊆ (templateOfSeq (L := L) a).templateTheoryOn Γ J) :
    ∃ σ : J → M,
      letI : (constantsOn J).Structure M := constantsOn.structure σ
      ∀ τ ∈ F, Sentenceω.Realize τ M := by
  classical
  have : Nonempty I := inferInstance
  let i₀ : I := Classical.arbitrary I
  let m₀ : M := a i₀
  -- Step 2 (modified): extract witnesses carrying membership in Γ.
  have witness : ∀ τ : F, ∃ (n : ℕ) (φ : L.BoundedFormulaω Empty n)
      (t : Fin n ↪o J), ⟨n, φ⟩ ∈ Γ ∧
      (((templateOfSeq (L := L) a).truth φ ∧
        (τ : L[[J]].Sentenceω) = Lomega1omegaTemplate.templateSentence φ t) ∨
       (¬ (templateOfSeq (L := L) a).truth φ ∧
        (τ : L[[J]].Sentenceω) = (Lomega1omegaTemplate.templateSentence φ t).not)) := by
    intro τ
    obtain ⟨n, φ, t, hΓmem, hcase⟩ := hSub τ.property
    exact ⟨n, φ, t, hΓmem, hcase⟩
  choose nOf phiOf tOf hΓOf hOf using witness
  have : Fintype ↥F := hFin.fintype
  let S : Finset J := (Finset.univ : Finset ↥F).biUnion
    (fun τ => (Finset.univ : Finset (Fin (nOf τ))).image (fun i => tOf τ i))
  let k : ℕ := S.card
  let orderIso : Fin k ≃o ↥S := S.orderIsoOfFin rfl
  obtain ⟨f⟩ := Fin.exists_orderEmbedding_of_infinite (I := I) k
  let σ : J → M := fun j =>
    if hj : j ∈ S then a (f (orderIso.symm ⟨j, hj⟩)) else m₀
  refine ⟨σ, ?_⟩
  let : (constantsOn J).Structure M := constantsOn.structure σ
  have htS : ∀ (τ : ↥F) (i : Fin (nOf τ)), tOf τ i ∈ S := by
    intro τ i
    exact Finset.mem_biUnion.mpr ⟨τ, Finset.mem_univ _,
      Finset.mem_image.mpr ⟨i, Finset.mem_univ _, rfl⟩⟩
  let t'Of : ∀ (τ : ↥F), Fin (nOf τ) → Fin k :=
    fun τ i => orderIso.symm ⟨tOf τ i, htS τ i⟩
  have t'Of_strictMono : ∀ (τ : ↥F), StrictMono (t'Of τ) := by
    intro τ i j hij
    have h1 : (tOf τ i : J) < tOf τ j := (tOf τ).strictMono hij
    show orderIso.symm ⟨tOf τ i, htS τ i⟩ < orderIso.symm ⟨tOf τ j, htS τ j⟩
    rw [orderIso.symm.lt_iff_lt]
    exact h1
  have ft'_strictMono : ∀ (τ : ↥F), StrictMono (fun i => f (t'Of τ i)) :=
    fun τ => f.strictMono.comp (t'Of_strictMono τ)
  have sigma_eq : ∀ (τ : ↥F),
      (σ ∘ (fun i => tOf τ i) : Fin (nOf τ) → M) =
      (fun i => a (f (t'Of τ i))) := by
    intro τ
    funext i
    show σ (tOf τ i) = a (f (t'Of τ i))
    show (if hj : tOf τ i ∈ S then a (f (orderIso.symm ⟨tOf τ i, hj⟩)) else m₀) =
         a (f (orderIso.symm ⟨tOf τ i, htS τ i⟩))
    rw [dite_eq_left (htS τ i)]
  intro τ hτ
  let τ' : ↥F := ⟨τ, hτ⟩
  show Sentenceω.Realize (↑τ' : L[[J]].Sentenceω) M
  rcases hOf τ' with ⟨hpos, heq⟩ | ⟨hneg, heq⟩
  · rw [heq, realize_templateSentence σ (phiOf τ') (tOf τ')]
    rw [show (σ ∘ ⇑(tOf τ') : Fin (nOf τ') → M) = (fun i => a (f (t'Of τ' i))) from
        sigma_eq τ']
    show (phiOf τ').Realize (Empty.elim : Empty → M) (a ∘ (fun i => f (t'Of τ' i)))
    exact (h.templateOfSeq_truth_iff (hΓOf τ') (ft'_strictMono τ')).mp hpos
  · rw [heq]
    show ¬ Sentenceω.Realize (Lomega1omegaTemplate.templateSentence (phiOf τ') (tOf τ')) M
    rw [realize_templateSentence σ (phiOf τ') (tOf τ')]
    rw [show (σ ∘ ⇑(tOf τ') : Fin (nOf τ') → M) = (fun i => a (f (t'Of τ' i))) from
        sigma_eq τ']
    show ¬ (phiOf τ').Realize (Empty.elim : Empty → M) (a ∘ (fun i => f (t'Of τ' i)))
    intro hrealize
    apply hneg
    exact (h.templateOfSeq_truth_iff (hΓOf τ') (ft'_strictMono τ')).mpr hrealize

/-- Restricted version of `templateTheory_finitelySatisfiable`: every finite
subset of `h.template.templateTheoryOn Γ J` is satisfiable in the source model.
This is a direct corollary via `templateTheoryOn_subset_templateTheory`; the
point of stating it separately is that this is the form a downstream
model-existence call will actually invoke (since only the restricted theory
can ever be countable). -/
theorem IsLomega1omegaIndiscernible.templateTheoryOn_finitelySatisfiable
    {I : Type w} [LinearOrder I] [Infinite I]
    {M : Type*} [L.Structure M] {a : I → M}
    (h : IsLomega1omegaIndiscernible (L := L) a)
    {J : Type u} [LinearOrder J]
    (Γ : Set (Σ n, L.BoundedFormulaω Empty n))
    {F : Set L[[J]].Sentenceω}
    (hFin : F.Finite) (hSub : F ⊆ h.template.templateTheoryOn Γ J) :
    ∃ σ : J → M,
      letI : (constantsOn J).Structure M := constantsOn.structure σ
      ∀ τ ∈ F, Sentenceω.Realize τ M :=
  h.templateTheory_finitelySatisfiable hFin
    (hSub.trans (Lomega1omegaTemplate.templateTheoryOn_subset_templateTheory _ Γ J))

-- Admissible/Barwise adapter theorems (_of_fragment, _of_fullFragment,
-- _of_compact) have been moved to Methods/EM/FragmentAdapter.lean to keep
-- the Countable bundle free of admissible-fragment imports.

/-! ### Section 7: sequence-indexed wrappers

Convenience wrappers over `templateTheoryOn` specialized to a family given as a
sequence `s : ℕ → Σ n, L.BoundedFormulaω Empty n`. The payoff is ergonomic: the
countability of `Set.range s` is automatic, so `templateTheoryOfSeq_countable`
drops the `Γ.Countable` hypothesis that `templateTheoryOn_countable` requires. -/

namespace Lomega1omegaTemplate

variable {J : Type u} [LinearOrder J]

/-- Sequence-based restricted template theory: same content as
`templateTheoryOn T (Set.range s) J`, with a dedicated name for callers that
want to hand a sequence rather than a set. -/
def templateTheoryOfSeq
    (T : Lomega1omegaTemplate L)
    (s : ℕ → Σ n, L.BoundedFormulaω Empty n)
    (J : Type u) [LinearOrder J] :
    Set L[[J]].Sentenceω :=
  T.templateTheoryOn (Set.range s) J

/-- `templateTheoryOfSeq` is countable whenever `J` is countable. Follows from
`templateTheoryOn_countable` via `Set.countable_range`; the countability of the
family comes for free from the sequence structure. -/
theorem templateTheoryOfSeq_countable
    {T : Lomega1omegaTemplate L}
    (s : ℕ → Σ n, L.BoundedFormulaω Empty n)
    [Countable J] :
    (T.templateTheoryOfSeq s J).Countable :=
  templateTheoryOn_countable (Set.countable_range s)

end Lomega1omegaTemplate

/-- Sequence-indexed finite satisfiability in the source indiscernible model.
Direct delegation to `templateTheoryOn_finitelySatisfiable`. -/
theorem IsLomega1omegaIndiscernible.templateTheoryOfSeq_finitelySatisfiable
    {I : Type w} [LinearOrder I] [Infinite I]
    {M : Type*} [L.Structure M] {a : I → M}
    (h : IsLomega1omegaIndiscernible (L := L) a)
    {J : Type u} [LinearOrder J]
    (s : ℕ → Σ n, L.BoundedFormulaω Empty n)
    {F : Set L[[J]].Sentenceω}
    (hFin : F.Finite) (hSub : F ⊆ h.template.templateTheoryOfSeq s J) :
    ∃ σ : J → M,
      letI : (constantsOn J).Structure M := constantsOn.structure σ
      ∀ τ ∈ F, Sentenceω.Realize τ M :=
  h.templateTheoryOn_finitelySatisfiable (Set.range s) hFin hSub

-- Admissible/Barwise adapter theorems for the seq API (_of_fragment,
-- _of_fullFragment, _of_compact) are in Methods/EM/FragmentAdapter.lean.

/-- Sequence-indexed wrapper for `templateTheoryOn_finitelySatisfiable`
under restricted indiscernibility. -/
theorem IsLomega1omegaIndiscernibleOn.templateTheoryOfSeq_finitelySatisfiable
    {I : Type w} [LinearOrder I] [Infinite I]
    {M : Type*} [L.Structure M] {a : I → M}
    (s : ℕ → Σ n, L.BoundedFormulaω Empty n)
    (h : IsLomega1omegaIndiscernibleOn (L := L) a (Set.range s))
    {J : Type u} [LinearOrder J]
    {F : Set L[[J]].Sentenceω}
    (hFin : F.Finite)
    (hSub : F ⊆ (templateOfSeq (L := L) a).templateTheoryOfSeq s J) :
    ∃ σ : J → M,
      letI : (constantsOn J).Structure M := constantsOn.structure σ
      ∀ τ ∈ F, Sentenceω.Realize τ M :=
  h.templateTheoryOn_finitelySatisfiable hFin hSub

end FirstOrder.Language

end

end _Consolidated_006

-- Source: InfinitaryLogic.Methods.EM.FragmentAdapter
section _Consolidated_007

/-!
# EM Realization: the compactness-oracle layer

The endpoints that take EM template theories from *finite satisfiability* to a model, by
applying a supplied `Theoryω.OrdinaryCompactness` oracle.

An EM template theory is built from an arbitrary
`s : ℕ → Σ n, L.BoundedFormulaω Empty n`, so its sentences lie in an arbitrary fragment: there
is no fragment-specific fact to appeal to, and no admissible module is imported here.

The oracle is genuinely an *assumption* — full `Lω₁ω` compactness for `L[[J]]` fails in
general.  `Realization.lean`'s model-input endpoints are the honest residual beneath it: they
take the model itself, and the oracle factors through them.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v w

namespace FirstOrder.Language

variable {L : Language.{u, v}}

/-! ### Stretching along an arbitrary target order

These theorems package the existing `templateTheoryOfSeq` pipeline into
caller-ready form: from an indiscernible template they produce a target
`L[[J]]`-structure `N` whose constants satisfy the template on formulas in
`Set.range s` (the countable family named by the enumeration `s`). The
target order `J` is an arbitrary linear order — including uncountable
target orders, which is where Morley–Hanf cardinality amplification lives.

Two forms are provided:

  - `stretch_restricted_of_compact` uses
    `Sentenceω.Realize (templateSentence φ t) N` as the conclusion — this is
    the form the template theory literally delivers.
  - `stretch_restricted_sequence_of_compact` produces an
    explicit `b : J → N` sequence and concludes
    `φ.Realize Empty.elim (b ∘ t) ↔ h.template.truth φ`, via the bridge
    `realize_templateSentence_of_structure`.

**Scope**: these theorems do NOT claim full `IsLomega1omegaIndiscernible` for
any extracted sequence — that would require enumerating all Lω₁ω formulas,
which is not currently formalized. They DO allow uncountable `J`, which is
what cardinality amplification for `MorleyHanfTransfer` eventually needs;
the residual step is extracting an indiscernible source sequence of length
`I ≥ ℶ_ω₁` from a large model (the Erdős–Rado half, not addressed here). -/

/-- **Generalized `realize_templateSentence`.**

Like `realize_templateSentence` (`InfinitaryLogic/Methods/EM/Realization.lean:97`),
but takes an arbitrary `[L[[J]].Structure N]` instead of requiring the
`L[[J]]`-structure to be built from a specific `σ : J → M` via
`constantsOn.structure σ`. The `L`-structure on `N` is derived from the
`L[[J]]`-structure via the canonical reduct along `lhomWithConstants L J`.

The right-hand side realizes `φ` on the sequence `fun i => b (t i)`, where
`b j` is the closed-term realization of the constant symbol `Sum.inr j`
(i.e., the interpretation of the `J`-indexed constant in the given
`L[[J]]`-structure on `N`). -/
theorem realize_templateSentence_of_structure
    {J : Type u} [LinearOrder J]
    {N : Type*} [L[[J]].Structure N]
    {n : ℕ} (φ : L.BoundedFormulaω Empty n) (t : Fin n ↪o J) :
    letI : L.Structure N := (L.lhomWithConstants J).reduct N
    Sentenceω.Realize (Lomega1omegaTemplate.templateSentence φ t) N ↔
      φ.Realize (Empty.elim : Empty → N)
        (fun i => (Term.func (Sum.inr (t i) : L[[J]].Functions 0)
            Fin.elim0 : L[[J]].Term Empty).realize (Empty.elim : Empty → N)) := by
  let : L.Structure N := (L.lhomWithConstants J).reduct N
  have : (L.lhomWithConstants J).IsExpansionOn N := LHom.isExpansionOn_reduct _ _
  show BoundedFormulaω.Realize _ Empty.elim Fin.elim0 ↔ _
  rw [Lomega1omegaTemplate.templateSentence, BoundedFormulaω.realize_subst]
  exact (realize_openBounds _ _).trans
        (BoundedFormulaω.realize_mapLanguage _ _ _ _)

/-! ### Morley–Hanf-oriented corollaries -/

/-- The 2-ary Lω₁ω disequality formula `x₀ ≠ x₁`. -/
def disEqFormula : L.BoundedFormulaω Empty 2 :=
  (BoundedFormulaω.equal
    (Term.var (Sum.inr (0 : Fin 2)) : L.Term (Empty ⊕ Fin 2))
    (Term.var (Sum.inr (1 : Fin 2)) : L.Term (Empty ⊕ Fin 2))).not

/-- **The Morley seed** of a sentence `φ`: the concrete two-formula family the Morley–Hanf tail
bridge feeds the EM machinery — `φ` itself, the disequality `x₀ ≠ x₁`, and repeated `φ`-filler.
The honest tail-template residual quantifies over exactly this seed
(`MorleySeedTailTemplateRealizable` in `Conditional/MorleyHanfTransfer.lean`), NOT over arbitrary
formula sequences: an arbitrary sequence can enumerate `{Pᵢ x}ᵢ ∪ {⋀ᵢ Pᵢ x}` against a "height"
model, whose tail template is finitely satisfiable but unsatisfiable — a genuine `L_{ω₁ω}`
compactness failure. -/
def morleySeed (φ : L.Sentenceω) : ℕ → Σ n, L.BoundedFormulaω Empty n := fun i =>
  match i with
  | 0 => ⟨0, φ⟩
  | 1 => ⟨2, disEqFormula⟩
  | _ + 2 => ⟨0, φ⟩

@[simp] theorem morleySeed_zero (φ : L.Sentenceω) : morleySeed φ 0 = ⟨0, φ⟩ := rfl

@[simp] theorem morleySeed_one (φ : L.Sentenceω) :
    morleySeed φ 1 = ⟨2, (disEqFormula : L.BoundedFormulaω Empty 2)⟩ := rfl

/-- **The Morley seed needs no extraction**: ANY pairwise-distinct sequence is fully
`Lω₁ω`-indiscernible on `Set.range (morleySeed φ)` — the arity-`0` members ignore their tuples,
and the disequality is true on every strictly monotone pair of a pairwise-distinct sequence.
This is why the definitive Morley–Hanf route consumes no Ramsey/Erdős–Rado extraction at all:
`Infinite.natEmbedding` already supplies a seed-indiscernible sequence. -/
theorem morleySeed_indiscernibleOn {M : Type*} [L.Structure M] (φ : L.Sentenceω) {a : ℕ → M}
    (ha : ∀ i j : ℕ, i ≠ j → a i ≠ a j) :
    IsLomega1omegaIndiscernibleOn (L := L) a (Set.range (morleySeed φ)) := by
  rintro n ψ ⟨k, hk⟩ s t hs ht
  match k, hk with
  | 0, hk =>
    cases hk
    rw [show (a ∘ s : Fin 0 → M) = Fin.elim0 from funext fun p => p.elim0,
      show (a ∘ t : Fin 0 → M) = Fin.elim0 from funext fun p => p.elim0]
  | 1, hk =>
    cases hk
    exact iff_of_true
      (by
        simp only [disEqFormula, BoundedFormulaω.realize_not, BoundedFormulaω.realize_equal,
          Term.realize_var]
        intro heq
        exact ha (s 0) (s 1) (ne_of_lt (hs (show (0 : Fin 2) < 1 by decide)))
          (by simpa only [Fin.isValue, Sum.elim_inr, Function.comp_apply] using heq))
      (by
        simp only [disEqFormula, BoundedFormulaω.realize_not, BoundedFormulaω.realize_equal,
          Term.realize_var]
        intro heq
        exact ha (t 0) (t 1) (ne_of_lt (ht (show (0 : Fin 2) < 1 by decide)))
          (by simpa only [Fin.isValue, Sum.elim_inr, Function.comp_apply] using heq))
  | k + 2, hk =>
    cases hk
    rw [show (a ∘ s : Fin 0 → M) = Fin.elim0 from funext fun p => p.elim0,
      show (a ∘ t : Fin 0 → M) = Fin.elim0 from funext fun p => p.elim0]

/-! ### Restricted-indiscernibility variants

These `_on` theorems take `IsLomega1omegaIndiscernibleOn a (Set.range s)`
instead of the full `IsLomega1omegaIndiscernible a`, and state their
conclusions against `(templateOfSeq a).truth` rather than `h.template.truth`. -/

/-- **Finite satisfiability of the template theory**, as the named property.

`Nonempty M` comes from the source sequence: `Infinite I` gives `Nonempty I`, and `a` carries
it into `M`.  So no inhabitation hypothesis is needed here either. -/
theorem IsLomega1omegaIndiscernibleOn.templateTheoryOfSeq_isFinitelySatisfiable
    {I : Type w} [LinearOrder I] [Infinite I]
    {M : Type} [L.Structure M] {a : I → M}
    (s : ℕ → Σ n, L.BoundedFormulaω Empty n)
    (h : IsLomega1omegaIndiscernibleOn a (Set.range s))
    {J : Type u} [LinearOrder J] :
    Theoryω.IsFinitelySatisfiable
      ((templateOfSeq a : Lomega1omegaTemplate L).templateTheoryOfSeq s J) := by
  intro F hFsub hFfinite
  obtain ⟨σ, hσ⟩ := h.templateTheoryOfSeq_finitelySatisfiable s hFfinite hFsub
  let : (constantsOn J).Structure M := constantsOn.structure σ
  exact ⟨M, inferInstance, ⟨a (Classical.arbitrary I)⟩, hσ⟩

/-- Compact-oracle adapter under restricted indiscernibility. -/
theorem IsLomega1omegaIndiscernibleOn.templateTheoryOfSeq_model_of_compact
    {I : Type w} [LinearOrder I] [Infinite I]
    {M : Type} [L.Structure M] {a : I → M}
    (s : ℕ → Σ n, L.BoundedFormulaω Empty n)
    (h : IsLomega1omegaIndiscernibleOn a (Set.range s))
    {J : Type u} [LinearOrder J]
    (hCompact : Theoryω.OrdinaryCompactness L[[J]]) :
    Theoryω.IsSatisfiable
      ((templateOfSeq a : Lomega1omegaTemplate L).templateTheoryOfSeq s J) :=
  hCompact _ (h.templateTheoryOfSeq_isFinitelySatisfiable s)

/-- **EM stretching (sentence form, compact oracle, restricted source).** -/
theorem IsLomega1omegaIndiscernibleOn.stretch_restricted_of_compact
    {I : Type w} [LinearOrder I] [Infinite I]
    {M : Type} [L.Structure M] {a : I → M}
    (s : ℕ → Σ n, L.BoundedFormulaω Empty n)
    (h : IsLomega1omegaIndiscernibleOn a (Set.range s))
    {J : Type u} [LinearOrder J]
    (hCompact : Theoryω.OrdinaryCompactness L[[J]]) :
    ∃ (N : Type) (_ : L[[J]].Structure N),
      ∀ (i : ℕ) (t : Fin (s i).1 ↪o J),
        Sentenceω.Realize (Lomega1omegaTemplate.templateSentence (s i).2 t) N ↔
          (templateOfSeq a : Lomega1omegaTemplate L).truth (s i).2 := by
  obtain ⟨N, _, _, hModel⟩ :=
    h.templateTheoryOfSeq_model_of_compact s hCompact
  refine ⟨N, inferInstance, ?_⟩
  intro i t
  have hmem : ⟨(s i).1, (s i).2⟩ ∈ Set.range s := ⟨i, rfl⟩
  by_cases htruth : (templateOfSeq a : Lomega1omegaTemplate L).truth (s i).2
  · refine ⟨fun _ => htruth, fun _ => ?_⟩
    exact hModel _ ⟨(s i).1, (s i).2, t, hmem, Or.inl ⟨htruth, rfl⟩⟩
  · refine ⟨fun hreal => ?_, fun hT => absurd hT htruth⟩
    exact absurd hreal
      (hModel _ ⟨(s i).1, (s i).2, t, hmem, Or.inr ⟨htruth, rfl⟩⟩)

/-- **EM stretching (sequence form, compact oracle, restricted source).** -/
theorem IsLomega1omegaIndiscernibleOn.stretch_restricted_sequence_of_compact
    {I : Type w} [LinearOrder I] [Infinite I]
    {M : Type} [L.Structure M] {a : I → M}
    (s : ℕ → Σ n, L.BoundedFormulaω Empty n)
    (h : IsLomega1omegaIndiscernibleOn a (Set.range s))
    {J : Type u} [LinearOrder J]
    (hCompact : Theoryω.OrdinaryCompactness L[[J]]) :
    ∃ (N : Type) (_ : L[[J]].Structure N) (b : J → N),
      letI : L.Structure N := (L.lhomWithConstants J).reduct N
      ∀ (i : ℕ) (t : Fin (s i).1 ↪o J),
        ((s i).2).Realize (Empty.elim : Empty → N) (b ∘ t) ↔
          (templateOfSeq a : Lomega1omegaTemplate L).truth (s i).2 := by
  obtain ⟨N, _inst, hBase⟩ :=
    h.stretch_restricted_of_compact s hCompact
  let b : J → N := fun j =>
    (Term.func (Sum.inr j : L[[J]].Functions 0) Fin.elim0 : L[[J]].Term Empty).realize
      (Empty.elim : Empty → N)
  refine ⟨N, inferInstance, b, ?_⟩
  let : L.Structure N := (L.lhomWithConstants J).reduct N
  intro i t
  have hBridge :=
    realize_templateSentence_of_structure (L := L) (J := J) (N := N) (s i).2 t
  exact hBridge.symm.trans (hBase i t)

end FirstOrder.Language

end

end _Consolidated_007

-- Source: InfinitaryLogic.Methods.Interpolation.GraphLanguage
section _Consolidated_008

/-!
# Relationalization of a language: the graph language and its structures (Craig Layer 3, Unit 1)

The first gated unit of the functions→relations relationalization (audit §9b): the relationalized
language `graphLanguage L` — no function symbols, each `n`-ary function `f` replaced by an
`(n+1)`-ary **graph relation** `G_f` with intended meaning `G_f(x⃗, y) ↔ f(x⃗) = y` — its graph
expansion of an `L`-structure, and the σ-level embeddings of the original symbols into the graph
language's relation symbols.

The disjoint indexed constructors of `GraphRelation` keep base relations and function graphs apart
*definitionally*, which is exactly what makes the shared-vocabulary identity

  `relSym L F₁ R₁ ∩ relSym L F₂ R₂ = relSym L (F₁ ∩ F₂) (R₁ ∩ R₂)`

(the early correctness gate for the eventual sharp occurrence bound) a clean image/injectivity
computation.

## Contents

* `GraphRelation`, `graphLanguage`, `graphLanguage_isRelational`;
* `graphExpansion` (the `G_f(x⃗,y) ↔ f(x⃗)=y` structure) with `relMap_base`/`relMap_graph` simp
  lemmas;
* `baseRelSym`/`graphRelSym` σ-embeddings, their injectivity and cross-disjointness;
* `relSym` and the intersection identity `relSym_inter`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure

/-! ## The relationalized language -/

/-- Relation symbols of the relationalization of `L`: every base relation is kept at its arity,
and every `n`-ary function symbol becomes an `(n+1)`-ary graph relation.  The two constructors are
disjoint by construction. -/
inductive GraphRelation (L : Language.{0, 0}) : ℕ → Type
  | base : ∀ {n}, L.Relations n → GraphRelation L n
  | graph : ∀ {n}, L.Functions n → GraphRelation L (n + 1)

/-- The relationalization of `L`: **no** function symbols, relation symbols `GraphRelation L`.

Marked `@[reducible]` so that `(graphLanguage L).Relations n` unfolds to `GraphRelation L n` at
`implicit` transparency. The whole relationalization tower already treats the two as
interchangeable — `baseRelSym`/`graphRelSym` below take their codomain in `GraphRelation L n`
precisely so the constructors' injectivity and no-confusion lemmas apply directly, and the
companion `graphExpansion` is `@[reducible]` for the same reason. Since Lean 4.34 requires goals
to be type-correct at `implicit` transparency before `rw`/`simp` will act, that pre-existing
identification has to hold there too; otherwise every generic lemma about `graphLanguage`
formulas needs a specialized copy with the symbol spelled `GraphRelation.base`/`.graph`. This is
a direct structure literal with no proof content, so reducibility costs nothing. -/
@[reducible] def graphLanguage (L : Language.{0, 0}) : Language.{0, 0} where
  Functions _ := Empty
  Relations n := GraphRelation L n

instance graphLanguage_isRelational (L : Language.{0, 0}) : (graphLanguage L).IsRelational :=
  fun _ => inferInstanceAs (IsEmpty Empty)

variable {L : Language.{0, 0}}

/-! ## Graph-symbol countability -/

/-- A graph relation symbol is a base relation or a function symbol. -/
private def graphRelCode :
    (Σ n, (graphLanguage L).Relations n) → (Σ n, L.Relations n) ⊕ (Σ n, L.Functions n)
  | ⟨_, .base R⟩ => Sum.inl ⟨_, R⟩
  | ⟨_, .graph f⟩ => Sum.inr ⟨_, f⟩

private theorem graphRelCode_injective : Function.Injective (graphRelCode (L := L)) := by
  rintro ⟨n, R⟩ ⟨m, S⟩ h
  cases R <;> cases S <;> simp only [graphRelCode, Sum.inl.injEq, Sum.inr.injEq,
    Sigma.mk.injEq, reduceCtorEq] at h ⊢
  · obtain ⟨rfl, h⟩ := h; exact ⟨rfl, by subst h; rfl⟩
  · obtain ⟨rfl, h⟩ := h; exact ⟨rfl, by subst h; rfl⟩

/-- The graph language's relation sigma is countable when both symbol sigmas of `L` are. -/
instance graphLanguage_countable_relations [Countable (Σ l, L.Relations l)]
    [Countable (Σ n, L.Functions n)] : Countable (Σ n, (graphLanguage L).Relations n) :=
  graphRelCode_injective.countable

/-! ## The graph expansion of an `L`-structure -/

/-- Realization of a graph-language relation symbol in the graph expansion of an `L`-structure:
base relations unchanged, and `G_f(x⃗, y)` reads `f(x⃗) = y` (the first `n` coordinates feed `f`,
the last is its value). -/
def graphRelMap (M : Type) [L.Structure M] :
    ∀ {n : ℕ}, GraphRelation L n → (Fin n → M) → Prop
  | _, .base r, v => Structure.RelMap r v
  | _, .graph f, v => Structure.funMap f (Fin.init v) = v (Fin.last _)

/-- The **graph expansion** of an `L`-structure to a `graphLanguage L`-structure:
`G_f(x⃗, y) ↔ f(x⃗) = y`, base relations preserved, and no function symbols to interpret. -/
@[reducible] def graphExpansion (L : Language.{0, 0}) (M : Type) [L.Structure M] :
    (graphLanguage L).Structure M where
  funMap f _ := nomatch f
  RelMap := graphRelMap M

@[simp] theorem graphExpansion_relMap_base (M : Type) [L.Structure M] {n : ℕ}
    (r : L.Relations n) (v : Fin n → M) :
    (graphExpansion L M).RelMap (GraphRelation.base r) v ↔ Structure.RelMap r v := Iff.rfl

@[simp] theorem graphExpansion_relMap_graph (M : Type) [L.Structure M] {n : ℕ}
    (f : L.Functions n) (v : Fin (n + 1) → M) :
    (graphExpansion L M).RelMap (GraphRelation.graph f) v ↔
      (Structure.funMap f (Fin.init v) = v (Fin.last n)) := Iff.rfl

/-! ## σ-level embeddings of the original symbols -/

/-- Embed an original relation symbol as a base graph-language relation symbol. (Codomain uses
`GraphRelation L n`, definitionally `(graphLanguage L).Relations n`, so the constructor's
injectivity/no-confusion lemmas apply directly.) -/
def baseRelSym (L : Language.{0, 0}) :
    (Σ n, L.Relations n) → (Σ n, GraphRelation L n) :=
  fun p => ⟨p.1, GraphRelation.base p.2⟩

/-- Embed an original `n`-ary function symbol as its `(n+1)`-ary graph relation symbol. -/
def graphRelSym (L : Language.{0, 0}) :
    (Σ n, L.Functions n) → (Σ n, GraphRelation L n) :=
  fun p => ⟨p.1 + 1, GraphRelation.graph p.2⟩

theorem baseRelSym_injective : Function.Injective (baseRelSym L) := by
  rintro ⟨n, r⟩ ⟨n', r'⟩ h
  rw [baseRelSym, baseRelSym, Sigma.mk.injEq] at h
  obtain ⟨rfl, h2⟩ := h
  rw [heq_eq_eq, GraphRelation.base.injEq] at h2
  subst h2; rfl

theorem graphRelSym_injective : Function.Injective (graphRelSym L) := by
  rintro ⟨n, f⟩ ⟨n', f'⟩ h
  rw [graphRelSym, graphRelSym, Sigma.mk.injEq] at h
  obtain ⟨he, h2⟩ := h
  obtain rfl : n = n' := Nat.succ_injective he
  rw [heq_eq_eq, GraphRelation.graph.injEq] at h2
  subst h2; rfl

theorem baseRelSym_ne_graphRelSym (p : Σ n, L.Relations n) (q : Σ n, L.Functions n) :
    baseRelSym L p ≠ graphRelSym L q := by
  obtain ⟨pn, pr⟩ := p
  obtain ⟨qn, qf⟩ := q
  intro h
  rw [baseRelSym, graphRelSym, Sigma.mk.injEq] at h
  obtain ⟨rfl, h2⟩ := h
  rw [heq_eq_eq] at h2
  simp only [reduceCtorEq] at h2

/-! Singleton preimages of the two embeddings — the Sigma-free interface the back-translation
occurrence calculus computes with. -/

theorem baseRelSym_preimage_base_singleton (p : Σ n, L.Relations n) :
    baseRelSym L ⁻¹' {baseRelSym L p} = {p} := by
  ext q
  simp only [Set.mem_preimage, Set.mem_singleton_iff, baseRelSym_injective.eq_iff]

theorem graphRelSym_preimage_graph_singleton (q : Σ n, L.Functions n) :
    graphRelSym L ⁻¹' {graphRelSym L q} = {q} := by
  ext p
  simp only [Set.mem_preimage, Set.mem_singleton_iff, graphRelSym_injective.eq_iff]

theorem graphRelSym_preimage_base_singleton (p : Σ n, L.Relations n) :
    graphRelSym L ⁻¹' {baseRelSym L p} = ∅ := by
  rw [Set.eq_empty_iff_forall_notMem]
  intro q hq
  exact baseRelSym_ne_graphRelSym p q (Set.mem_singleton_iff.mp hq).symm

theorem baseRelSym_preimage_graph_singleton (q : Σ n, L.Functions n) :
    baseRelSym L ⁻¹' {graphRelSym L q} = ∅ := by
  rw [Set.eq_empty_iff_forall_notMem]
  intro p hp
  exact baseRelSym_ne_graphRelSym p q (Set.mem_singleton_iff.mp hp)

/-! ## The relation-symbol set of the relationalization, and its intersection identity -/

/-- The relation symbols of the relationalization coming from a function-symbol set `F` and a
relation-symbol set `R`: base relations from `R`, graph relations from `F`. -/
def relSym (L : Language.{0, 0}) (F : Set (Σ n, L.Functions n)) (R : Set (Σ n, L.Relations n)) :
    Set (Σ n, GraphRelation L n) :=
  baseRelSym L '' R ∪ graphRelSym L '' F

theorem baseRelSym_image_inter_graphRelSym_image (R : Set (Σ n, L.Relations n))
    (F : Set (Σ n, L.Functions n)) : baseRelSym L '' R ∩ graphRelSym L '' F = ∅ := by
  rw [Set.eq_empty_iff_forall_notMem]
  rintro x ⟨⟨p, _, rfl⟩, ⟨q, _, hq⟩⟩
  exact baseRelSym_ne_graphRelSym p q hq.symm

theorem graphRelSym_image_inter_baseRelSym_image (F : Set (Σ n, L.Functions n))
    (R : Set (Σ n, L.Relations n)) : graphRelSym L '' F ∩ baseRelSym L '' R = ∅ := by
  rw [Set.inter_comm]; exact baseRelSym_image_inter_graphRelSym_image R F

/-- **The shared-vocabulary identity** (Unit 1 correctness gate): the relation-symbol sets of two
relationalizations meet exactly in the relationalization of the shared symbols. -/
theorem relSym_inter (F₁ : Set (Σ n, L.Functions n)) (R₁ : Set (Σ n, L.Relations n))
    (F₂ : Set (Σ n, L.Functions n)) (R₂ : Set (Σ n, L.Relations n)) :
    relSym L F₁ R₁ ∩ relSym L F₂ R₂ = relSym L (F₁ ∩ F₂) (R₁ ∩ R₂) := by
  simp only [relSym]
  rw [Set.union_inter_distrib_right, Set.inter_union_distrib_left, Set.inter_union_distrib_left,
    baseRelSym_image_inter_graphRelSym_image, graphRelSym_image_inter_baseRelSym_image,
    Set.union_empty, Set.empty_union,
    ← Set.image_inter baseRelSym_injective, ← Set.image_inter graphRelSym_injective]

@[simp] theorem relSym_empty : relSym L ∅ ∅ = ∅ := by
  simp only [relSym, Set.image_empty, Std.le_refl, sup_of_le_left]

/-- `relSym` turns unions of symbol sets into unions — the algebra the exact occurrence
identity of the formula translation steps through at binary connectives. -/
theorem relSym_union (F₁ F₂ : Set (Σ n, L.Functions n)) (R₁ R₂ : Set (Σ n, L.Relations n)) :
    relSym L (F₁ ∪ F₂) (R₁ ∪ R₂) = relSym L F₁ R₁ ∪ relSym L F₂ R₂ := by
  simp only [relSym, Set.image_union]
  exact Set.union_union_union_comm _ _ _ _

/-- `relSym` commutes with indexed unions — the countable-connective step of the exact
occurrence identity. -/
theorem relSym_iUnion {ι : Sort*} (F : ι → Set (Σ n, L.Functions n))
    (R : ι → Set (Σ n, L.Relations n)) :
    relSym L (⋃ i, F i) (⋃ i, R i) = ⋃ i, relSym L (F i) (R i) := by
  simp only [relSym, Set.image_iUnion]
  exact (Set.iUnion_union_distrib _ _).symm

end FirstOrder.Language

end

end _Consolidated_008

-- Source: InfinitaryLogic.Methods.LanguageMapOccurrence
section _Consolidated_009

/-!
# Occurrence calculus for language maps

The exact image laws for `LHom.onTerm` / `BoundedFormulaω.mapLanguage`: symbol occurrences of a
mapped object are the image of the original's occurrences under the symbol map.

Neutral by construction — no schema, interpolation or PC content.  These were previously duplicated
across `SchemaCompletion.lean`, `Interpolation/CraigRelational.lean` and
`LopezEscobar/PCSentence.lean`; the last two declared **the same name**
`BoundedFormulaω.relationsIn_mapLanguage`, so which one a downstream file saw depended on import
order.  Consolidating here removes that hazard.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

variable {L L' : Language.{0, 0}} (g : L →ᴸ L')

/-- `functionsIn` of a language-mapped term is the image of the term's `functionsIn` under the
symbol map `⟨n, f⟩ ↦ ⟨n, g.onFunction f⟩`. -/
theorem Term.functionsIn_onTerm {α : Type} (t : L.Term α) :
    (g.onTerm t).functionsIn =
      (fun p : Σ n, L.Functions n => ⟨p.1, g.onFunction p.2⟩) '' t.functionsIn := by
  induction t with
  | var x => simp only [LHom.onTerm, functionsIn, Set.image_empty]
  | func f ts ih =>
    simp only [LHom.onTerm, Term.functionsIn, Set.image_insert_eq, Set.image_iUnion, ih]

/-- `functionsIn` of a language-mapped formula is the image of the formula's `functionsIn` under
the symbol map `⟨n, f⟩ ↦ ⟨n, g.onFunction f⟩`. -/
theorem BoundedFormulaω.functionsIn_mapLanguage {α : Type} {n : ℕ}
    (φ : L.BoundedFormulaω α n) :
    (φ.mapLanguage g).functionsIn =
      (fun p : Σ n, L.Functions n => ⟨p.1, g.onFunction p.2⟩) '' φ.functionsIn := by
  induction φ with
  | falsum => simp only [mapLanguage, functionsIn, Set.image_empty]
  | equal t u =>
    simp [BoundedFormulaω.mapLanguage, BoundedFormulaω.functionsIn, Term.functionsIn_onTerm,
      Set.image_union]
  | rel R ts =>
    simp [BoundedFormulaω.mapLanguage, BoundedFormulaω.functionsIn, Term.functionsIn_onTerm,
      Set.image_iUnion]
  | imp φ ψ ihφ ihψ =>
    simp only [mapLanguage, functionsIn, ihφ, ihψ, Set.image_union]
  | all φ ih => simp only [mapLanguage, functionsIn, ih]
  | iSup φs ih =>
    simp only [mapLanguage, functionsIn, ih, Set.image_iUnion]
  | iInf φs ih =>
    simp only [mapLanguage, functionsIn, ih, Set.image_iUnion]

/-! ## `relationsIn` of a language-mapped formula (companion to `functionsIn_mapLanguage`) -/

theorem BoundedFormulaω.relationsIn_mapLanguage {L L' : Language} (g : L →ᴸ L') {α : Type} {n : ℕ}
    (φ : L.BoundedFormulaω α n) :
    (φ.mapLanguage g).relationsIn =
      (fun p : Σ n, L.Relations n => ⟨p.1, g.onRelation p.2⟩) '' φ.relationsIn := by
  induction φ with
  | falsum => simp only [mapLanguage, relationsIn, Set.image_empty]
  | equal t u => simp only [mapLanguage, relationsIn, Set.image_empty]
  | rel R ts => simp only [mapLanguage, relationsIn, Set.image_singleton]
  | imp φ ψ ihφ ihψ =>
    simp only [mapLanguage, relationsIn, ihφ, ihψ, Set.image_union]
  | all φ ih => simp only [mapLanguage, relationsIn, ih]
  | iSup φs ih =>
    simp only [mapLanguage, relationsIn, ih, Set.image_iUnion]
  | iInf φs ih =>
    simp only [mapLanguage, relationsIn, ih, Set.image_iUnion]

end FirstOrder.Language

end

end _Consolidated_009

-- Source: InfinitaryLogic.Methods.ConstantSupport
section _Consolidated_010

/-!
# The constant-support calculus for a constant expansion `L[[J]]` (issue #8 kernel step 2)

The neutral home of the syntactic constant-support machinery, moved and generalized from
`Methods/MarkerStage.lean` (its Layers 2/5 discovered the finite-support problem: an `L_{ω₁ω}`
formula can mention infinitely many constants — `⋁ₙ (dₙ = dₙ)` has support all of `ℕ` — so
freshness arguments must CARRY a finite support rather than compute one). Craig interpolation
(#8) consumes the same calculus for its `InsepAt`-parameterized separators.

* the generic `functionsIn` structural lemmas (relabel / castLE / subst / openBounds /
  finiteness), verbatim from MarkerStage;
* `sentenceJConsts` — the constant support of an `L'[[J]]`-formula — with its monotonicity
  calculus, verbatim from MarkerStage;
* NEW: term-level support (`Term.jConsts`), the constant closed term (`constTerm`),
  instantiation support bounds, the base-symbol projections (`baseFunctionsIn` /
  `baseRelationsIn`), and `stripConsts` — a constant-free expansion formula restricts to the
  base language, with `mapLanguage (lhomWithConstants)` as left inverse and occurrence
  transport (the `A = ∅` root gate of the interpolation argument).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

/-! ## Structural lemmas for `functionsIn` (relabel / castLE / subst / openBounds)

The mentioned function symbols are stable under variable renamings and grow only by the
substituted terms' symbols under substitution. Generic over the language. -/

section FunctionsIn

variable {L : Language.{0, 0}} {α β : Type}

theorem Term.functionsIn_relabel (g : α → β) (t : L.Term α) :
    (t.relabel g).functionsIn = t.functionsIn := by
  induction t with
  | var x => rfl
  | func f ts ih => simp only [Term.relabel, Term.functionsIn, ih]

theorem Term.functionsIn_subst (tf : α → L.Term β) (t : L.Term α) :
    (t.subst tf).functionsIn ⊆ t.functionsIn ∪ ⋃ a, (tf a).functionsIn := by
  induction t with
  | var x =>
    simp only [Term.subst, Term.functionsIn, Set.empty_union]
    exact Set.subset_iUnion (fun a => (tf a).functionsIn) x
  | func f ts ih =>
    simp only [Term.subst, Term.functionsIn]
    rw [Set.insert_subset_iff]
    refine ⟨Set.mem_union_left _ (Set.mem_insert _ _), Set.iUnion_subset fun i => ?_⟩
    exact (ih i).trans (Set.union_subset_union
      ((Set.subset_iUnion (fun i => (ts i).functionsIn) i).trans
          (Set.subset_insert _ _)) subset_rfl)

theorem BoundedFormulaω.functionsIn_castLE {m n : ℕ} (h : m ≤ n)
    (φ : L.BoundedFormulaω α m) : (φ.castLE h).functionsIn = φ.functionsIn := by
  induction φ generalizing n with
  | falsum => rfl
  | equal t₁ t₂ => simp only [BoundedFormulaω.castLE, BoundedFormulaω.functionsIn,
      Term.functionsIn_relabel]
  | rel R ts => simp only [BoundedFormulaω.castLE, BoundedFormulaω.functionsIn,
      Term.functionsIn_relabel]
  | imp φ ψ ihφ ihψ => simp only [BoundedFormulaω.castLE, BoundedFormulaω.functionsIn, ihφ, ihψ]
  | all φ ih => simp only [BoundedFormulaω.castLE, BoundedFormulaω.functionsIn, ih]
  | iSup φs ih => simp only [BoundedFormulaω.castLE, BoundedFormulaω.functionsIn, ih]
  | iInf φs ih => simp only [BoundedFormulaω.castLE, BoundedFormulaω.functionsIn, ih]

theorem BoundedFormulaω.functionsIn_relabel {n : ℕ} (g : α → β ⊕ Fin n) :
    ∀ {k : ℕ} (φ : L.BoundedFormulaω α k), (φ.relabel g).functionsIn = φ.functionsIn := by
  intro k φ
  induction φ with
  | falsum => rfl
  | equal t₁ t₂ => simp only [BoundedFormulaω.relabel, BoundedFormulaω.functionsIn,
      Term.functionsIn_relabel]
  | rel R ts => simp only [BoundedFormulaω.relabel, BoundedFormulaω.functionsIn,
      Term.functionsIn_relabel]
  | imp φ ψ ihφ ihψ => simp only [BoundedFormulaω.relabel, BoundedFormulaω.functionsIn, ihφ, ihψ]
  | all φ ih => simp only [BoundedFormulaω.relabel, BoundedFormulaω.functionsIn,
      BoundedFormulaω.functionsIn_castLE, ih]
  | iSup φs ih => simp only [BoundedFormulaω.relabel, BoundedFormulaω.functionsIn, ih]
  | iInf φs ih => simp only [BoundedFormulaω.relabel, BoundedFormulaω.functionsIn, ih]

theorem BoundedFormulaω.relationsIn_castLE {m n : ℕ} (h : m ≤ n)
    (φ : L.BoundedFormulaω α m) : (φ.castLE h).relationsIn = φ.relationsIn := by
  induction φ generalizing n with
  | falsum => rfl
  | equal t₁ t₂ => rfl
  | rel R ts => rfl
  | imp φ ψ ihφ ihψ => simp only [BoundedFormulaω.castLE, BoundedFormulaω.relationsIn, ihφ, ihψ]
  | all φ ih => simp only [BoundedFormulaω.castLE, BoundedFormulaω.relationsIn, ih]
  | iSup φs ih => simp only [BoundedFormulaω.castLE, BoundedFormulaω.relationsIn, ih]
  | iInf φs ih => simp only [BoundedFormulaω.castLE, BoundedFormulaω.relationsIn, ih]

theorem BoundedFormulaω.relationsIn_relabel {n : ℕ} (g : α → β ⊕ Fin n) :
    ∀ {k : ℕ} (φ : L.BoundedFormulaω α k), (φ.relabel g).relationsIn = φ.relationsIn := by
  intro k φ
  induction φ with
  | falsum => rfl
  | equal t₁ t₂ => rfl
  | rel R ts => rfl
  | imp φ ψ ihφ ihψ => simp only [BoundedFormulaω.relabel, BoundedFormulaω.relationsIn, ihφ, ihψ]
  | all φ ih => simp only [BoundedFormulaω.relabel, BoundedFormulaω.relationsIn,
      BoundedFormulaω.relationsIn_castLE, ih]
  | iSup φs ih => simp only [BoundedFormulaω.relabel, BoundedFormulaω.relationsIn, ih]
  | iInf φs ih => simp only [BoundedFormulaω.relabel, BoundedFormulaω.relationsIn, ih]

theorem BoundedFormulaω.functionsIn_subst (tf : α → L.Term β) :
    ∀ {k : ℕ} (φ : L.BoundedFormulaω α k),
      (φ.subst tf).functionsIn ⊆ φ.functionsIn ∪ ⋃ a, (tf a).functionsIn := by
  intro k φ
  induction φ with
  | falsum => simp only [BoundedFormulaω.subst, BoundedFormulaω.functionsIn]; exact
      Set.empty_subset _
  | equal t₁ t₂ =>
    simp only [BoundedFormulaω.subst, BoundedFormulaω.functionsIn]
    refine Set.union_subset ?_ ?_ <;>
      · refine (Term.functionsIn_subst _ _).trans (Set.union_subset_union ?_ ?_)
        · first
          | exact Set.subset_union_left
          | exact Set.subset_union_right
        · refine Set.iUnion_subset fun x => ?_
          rcases x with a | i
          · simpa only [Sum.elim_inl, Function.comp_apply, Term.functionsIn_relabel] using
              Set.subset_iUnion (fun a => (tf a).functionsIn) a
          · simp only [Sum.elim_inr, Function.comp_apply, Term.functionsIn]
            exact Set.empty_subset _
  | rel R ts =>
    simp only [BoundedFormulaω.subst, BoundedFormulaω.functionsIn]
    refine Set.iUnion_subset fun i => (Term.functionsIn_subst _ _).trans
      (Set.union_subset_union (Set.subset_iUnion (fun i => (ts i).functionsIn) i)
        (Set.iUnion_subset fun x => ?_))
    rcases x with a | j
    · simpa only [Sum.elim_inl, Function.comp_apply, Term.functionsIn_relabel] using
        Set.subset_iUnion (fun a => (tf a).functionsIn) a
    · simp only [Sum.elim_inr, Function.comp_apply, Term.functionsIn]
      exact Set.empty_subset _
  | imp φ ψ ihφ ihψ =>
    simp only [BoundedFormulaω.subst, BoundedFormulaω.functionsIn]
    exact Set.union_subset
      (ihφ.trans (Set.union_subset_union_left _ Set.subset_union_left))
      (ihψ.trans (Set.union_subset_union_left _ Set.subset_union_right))
  | all φ ih => simpa only [BoundedFormulaω.subst, BoundedFormulaω.functionsIn] using ih
  | iSup φs ih =>
    simp only [BoundedFormulaω.subst, BoundedFormulaω.functionsIn]
    exact Set.iUnion_subset fun i => (ih i).trans
      (Set.union_subset_union_left _ (Set.subset_iUnion
          (fun i => BoundedFormulaω.functionsIn (φs i)) i))
  | iInf φs ih =>
    simp only [BoundedFormulaω.subst, BoundedFormulaω.functionsIn]
    exact Set.iUnion_subset fun i => (ih i).trans
      (Set.union_subset_union_left _ (Set.subset_iUnion
          (fun i => BoundedFormulaω.functionsIn (φs i)) i))

theorem BoundedFormulaω.functionsIn_openBounds :
    ∀ {n : ℕ} (φ : L.BoundedFormulaω Empty n),
      (φ.openBounds).functionsIn = φ.functionsIn := by
  intro n φ
  induction φ with
  | falsum => rfl
  | equal t₁ t₂ => simp only [BoundedFormulaω.openBounds, BoundedFormulaω.functionsIn,
      Term.functionsIn_relabel]
  | rel R ts => simp only [BoundedFormulaω.openBounds, BoundedFormulaω.functionsIn,
      Term.functionsIn_relabel]
  | imp φ ψ ihφ ihψ => simp only [BoundedFormulaω.openBounds, BoundedFormulaω.functionsIn,
      ihφ, ihψ]
  | all φ ih => simp only [BoundedFormulaω.openBounds, BoundedFormulaω.functionsIn,
      BoundedFormulaω.functionsIn_relabel, ih]
  | iSup φs ih => simp only [BoundedFormulaω.openBounds, BoundedFormulaω.functionsIn, ih]
  | iInf φs ih => simp only [BoundedFormulaω.openBounds, BoundedFormulaω.functionsIn, ih]

/-- A term mentions only finitely many function symbols (it is a finite tree). -/
theorem Term.functionsIn_finite (t : L.Term α) : t.functionsIn.Finite := by
  induction t with
  | var x => simp only [functionsIn, Set.finite_empty]
  | func f ts ih => exact (Set.finite_iUnion ih).insert _

/-- Substitution only adds symbols: `φ`'s own symbols survive (only variables are replaced). -/
theorem Term.functionsIn_subset_subst (tf : α → L.Term β) (t : L.Term α) :
    t.functionsIn ⊆ (t.subst tf).functionsIn := by
  induction t with
  | var x => simp only [functionsIn, subst, Set.empty_subset]
  | func f ts ih => exact Set.insert_subset_insert (Set.iUnion_mono ih)

theorem BoundedFormulaω.functionsIn_subset_subst (tf : α → L.Term β) :
    ∀ {k : ℕ} (φ : L.BoundedFormulaω α k), φ.functionsIn ⊆ (φ.subst tf).functionsIn := by
  intro k φ
  induction φ with
  | falsum => simp only [functionsIn, Set.empty_subset]
  | equal t₁ t₂ =>
    exact Set.union_subset_union (Term.functionsIn_subset_subst _ _)
      (Term.functionsIn_subset_subst _ _)
  | rel R ts => exact Set.iUnion_mono fun i => Term.functionsIn_subset_subst _ _
  | imp φ ψ ihφ ihψ => exact Set.union_subset_union ihφ ihψ
  | all φ ih => exact ih
  | iSup φs ih => exact Set.iUnion_mono ih
  | iInf φs ih => exact Set.iUnion_mono ih

/-- Negation does not change the mentioned function symbols (`not` is `imp · ⊥`). -/
theorem BoundedFormulaω.functionsIn_not {n : ℕ} (φ : L.BoundedFormulaω α n) :
    (φ.not).functionsIn = φ.functionsIn := by
  show φ.functionsIn ∪ (BoundedFormulaω.falsum : L.BoundedFormulaω α n).functionsIn = _
  simp only [BoundedFormulaω.functionsIn, Set.union_empty]

/-- Existential quantification (`¬∀¬`) does not change the mentioned function symbols. -/
theorem BoundedFormulaω.functionsIn_ex {n : ℕ} (φ : L.BoundedFormulaω α (n + 1)) :
    (φ.ex).functionsIn = φ.functionsIn := by
  show (φ.not.all.not).functionsIn = _
  rw [BoundedFormulaω.functionsIn_not]
  show (φ.not).functionsIn = _
  rw [BoundedFormulaω.functionsIn_not]

/-- Negation does not change the mentioned relation symbols. -/
theorem BoundedFormulaω.relationsIn_not {n : ℕ} (φ : L.BoundedFormulaω α n) :
    (φ.not).relationsIn = φ.relationsIn := by
  show φ.relationsIn ∪ (BoundedFormulaω.falsum : L.BoundedFormulaω α n).relationsIn = _
  simp only [BoundedFormulaω.relationsIn, Set.union_empty]

/-- Existential quantification does not change the mentioned relation symbols. -/
theorem BoundedFormulaω.relationsIn_ex {n : ℕ} (φ : L.BoundedFormulaω α (n + 1)) :
    (φ.ex).relationsIn = φ.relationsIn := by
  show (φ.not.all.not).relationsIn = _
  rw [BoundedFormulaω.relationsIn_not]
  show (φ.not).relationsIn = _
  rw [BoundedFormulaω.relationsIn_not]

/-- A finite existential block does not change the mentioned function symbols. -/
theorem BoundedFormulaω.functionsIn_existsBlock {n : ℕ} :
    ∀ {k : ℕ} (φ : L.BoundedFormulaω α (n + k)),
      (φ.existsBlock).functionsIn = φ.functionsIn
  | 0, _ => rfl
  | _ + 1, φ => (functionsIn_existsBlock φ.ex).trans (BoundedFormulaω.functionsIn_ex φ)

/-- A finite existential block does not change the mentioned relation symbols. -/
theorem BoundedFormulaω.relationsIn_existsBlock {n : ℕ} :
    ∀ {k : ℕ} (φ : L.BoundedFormulaω α (n + k)),
      (φ.existsBlock).relationsIn = φ.relationsIn
  | 0, _ => rfl
  | _ + 1, φ => (relationsIn_existsBlock φ.ex).trans (BoundedFormulaω.relationsIn_ex φ)

/-- A finite universal block does not change the mentioned function symbols. -/
theorem BoundedFormulaω.functionsIn_forallBlock {n : ℕ} :
    ∀ {k : ℕ} (φ : L.BoundedFormulaω α (n + k)),
      (φ.forallBlock).functionsIn = φ.functionsIn
  | 0, _ => rfl
  | _ + 1, φ => functionsIn_forallBlock φ.all

/-- A finite universal block does not change the mentioned relation symbols. -/
theorem BoundedFormulaω.relationsIn_forallBlock {n : ℕ} :
    ∀ {k : ℕ} (φ : L.BoundedFormulaω α (n + k)),
      (φ.forallBlock).relationsIn = φ.relationsIn
  | 0, _ => rfl
  | _ + 1, φ => relationsIn_forallBlock φ.all

/-- The true formula mentions no function symbols. -/
theorem BoundedFormulaω.functionsIn_top {n : ℕ} :
    (⊤ : L.BoundedFormulaω α n).functionsIn = ∅ :=
  Set.union_empty ∅

/-- The true formula mentions no relation symbols. -/
theorem BoundedFormulaω.relationsIn_top {n : ℕ} :
    (⊤ : L.BoundedFormulaω α n).relationsIn = ∅ :=
  Set.union_empty ∅

/-- Binary conjunction collects both sides' function symbols. -/
theorem BoundedFormulaω.functionsIn_and {n : ℕ} (φ ψ : L.BoundedFormulaω α n) :
    (φ.and ψ).functionsIn = φ.functionsIn ∪ ψ.functionsIn := by
  show ((φ.imp ψ.not).not).functionsIn = _
  rw [BoundedFormulaω.functionsIn_not]
  show φ.functionsIn ∪ (ψ.not).functionsIn = _
  rw [BoundedFormulaω.functionsIn_not]

/-- Binary conjunction collects both sides' relation symbols. -/
theorem BoundedFormulaω.relationsIn_and {n : ℕ} (φ ψ : L.BoundedFormulaω α n) :
    (φ.and ψ).relationsIn = φ.relationsIn ∪ ψ.relationsIn := by
  show ((φ.imp ψ.not).not).relationsIn = _
  rw [BoundedFormulaω.relationsIn_not]
  show φ.relationsIn ∪ (ψ.not).relationsIn = _
  rw [BoundedFormulaω.relationsIn_not]

/-- An `Encodable`-indexed conjunction collects the branches' function symbols (the `⊤` padding
of undecodable indices contributes nothing). -/
theorem BoundedFormulaω.functionsIn_einf {ι : Type*} [Encodable ι] {n : ℕ}
    (φs : ι → L.BoundedFormulaω α n) :
    (BoundedFormulaω.einf φs).functionsIn = ⋃ i, (φs i).functionsIn := by
  ext x
  simp only [BoundedFormulaω.einf, BoundedFormulaω.functionsIn, Set.mem_iUnion]
  constructor
  · rintro ⟨k, hk⟩
    cases hd : Encodable.decode (α := ι) k with
    | none => rw [hd, BoundedFormulaω.functionsIn_top] at hk; exact absurd hk (Set.notMem_empty x)
    | some i => rw [hd] at hk; exact ⟨i, hk⟩
  · rintro ⟨i, hi⟩
    exact ⟨Encodable.encode i, by rw [Encodable.encodek]; exact hi⟩

/-- An `Encodable`-indexed conjunction collects the branches' relation symbols. -/
theorem BoundedFormulaω.relationsIn_einf {ι : Type*} [Encodable ι] {n : ℕ}
    (φs : ι → L.BoundedFormulaω α n) :
    (BoundedFormulaω.einf φs).relationsIn = ⋃ i, (φs i).relationsIn := by
  ext x
  simp only [BoundedFormulaω.einf, BoundedFormulaω.relationsIn, Set.mem_iUnion]
  constructor
  · rintro ⟨k, hk⟩
    cases hd : Encodable.decode (α := ι) k with
    | none => rw [hd, BoundedFormulaω.relationsIn_top] at hk; exact absurd hk (Set.notMem_empty x)
    | some i => rw [hd] at hk; exact ⟨i, hk⟩
  · rintro ⟨i, hi⟩
    exact ⟨Encodable.encode i, by rw [Encodable.encodek]; exact hi⟩

/-- In a relational language no formula mentions a function symbol. -/
theorem BoundedFormulaω.functionsIn_of_isRelational {L' : Language.{0, 0}} [L'.IsRelational]
    {α : Type} {n : ℕ} (φ : L'.BoundedFormulaω α n) : φ.functionsIn = ∅ := by
  rw [Set.eq_empty_iff_forall_notMem]
  exact fun p _ => IsEmpty.false p.2

/-- **Occurrence-aware term-realization congruence**: two structure instances agreeing on the
function symbols occurring in `t` realize `t` identically. -/
theorem Term.realize_congr_functionsIn {M : Type} (S S' : L.Structure M) {γ : Type} :
    ∀ (t : L.Term γ)
      (_ : ∀ p ∈ t.functionsIn, ∀ x : Fin p.1 → M,
        @Structure.funMap L M S p.1 p.2 x = @Structure.funMap L M S' p.1 p.2 x)
      (v : γ → M),
      @Term.realize L M S γ v t = @Term.realize L M S' γ v t
  | .var _, _, _ => rfl
  | .func f ts, hf, v => by
    show @Structure.funMap L M S _ f _ = @Structure.funMap L M S' _ f _
    rw [hf ⟨_, f⟩ (Set.mem_insert _ _)]
    exact congrArg _ (funext fun i => Term.realize_congr_functionsIn S S' (ts i)
      (fun p hp x => hf p (Set.mem_insert_of_mem _ (Set.mem_iUnion.mpr ⟨i, hp⟩)) x) v)

/-- **Occurrence-aware realization congruence**: two structure instances agreeing on the
symbols occurring in `φ` realize `φ` identically. The tool that localizes semantic transport
to a formula's own vocabulary. -/
theorem BoundedFormulaω.realize_congr_symbolsIn {M : Type} (S S' : L.Structure M) :
    ∀ {n : ℕ} (φ : L.BoundedFormulaω α n)
      (_ : ∀ p ∈ φ.functionsIn, ∀ x : Fin p.1 → M,
        @Structure.funMap L M S p.1 p.2 x = @Structure.funMap L M S' p.1 p.2 x)
      (_ : ∀ p ∈ φ.relationsIn, ∀ x : Fin p.1 → M,
        (@Structure.RelMap L M S p.1 p.2 x ↔ @Structure.RelMap L M S' p.1 p.2 x))
      (v : α → M) (xs : Fin n → M),
      @BoundedFormulaω.Realize L M S α n φ v xs ↔ @BoundedFormulaω.Realize L M S' α n φ v xs
  | _, .falsum, _, _, _, _ => Iff.rfl
  | _, .equal t₁ t₂, hf, _, v, xs => by
    show @Term.realize L M S _ _ t₁ = @Term.realize L M S _ _ t₂
      ↔ @Term.realize L M S' _ _ t₁ = @Term.realize L M S' _ _ t₂
    rw [Term.realize_congr_functionsIn S S' t₁ (fun p hp => hf p (Set.mem_union_left _ hp)),
      Term.realize_congr_functionsIn S S' t₂ (fun p hp => hf p (Set.mem_union_right _ hp))]
  | _, .rel R ts, hf, hr, v, xs => by
    show @Structure.RelMap L M S _ R _ ↔ @Structure.RelMap L M S' _ R _
    rw [show (fun i => @Term.realize L M S _ _ (ts i))
        = (fun i => @Term.realize L M S' _ _ (ts i)) from funext fun i =>
          Term.realize_congr_functionsIn S S' (ts i)
            (fun p hp => hf p (Set.mem_iUnion.mpr ⟨i, hp⟩)) _]
    exact hr ⟨_, R⟩ rfl _
  | _, .imp φ ψ, hf, hr, v, xs =>
    -- term mode: the lemma is stated through the reducible `BoundedFormulaω.Realize` alias,
    -- so `rw` cannot key on it against a goal in `BoundedFormulaInf.Realize`
    Iff.imp
      (BoundedFormulaω.realize_congr_symbolsIn S S' φ
        (fun p hp => hf p (Set.mem_union_left _ hp))
        (fun p hp => hr p (Set.mem_union_left _ hp)) v xs)
      (BoundedFormulaω.realize_congr_symbolsIn S S' ψ
        (fun p hp => hf p (Set.mem_union_right _ hp))
        (fun p hp => hr p (Set.mem_union_right _ hp)) v xs)
  | _, .all φ, hf, hr, v, xs =>
    forall_congr' fun x =>
      BoundedFormulaω.realize_congr_symbolsIn S S' φ hf hr v (Fin.snoc xs x)
  | _, .iSup φs, hf, hr, v, xs =>
    exists_congr fun i => BoundedFormulaω.realize_congr_symbolsIn S S' (φs i)
      (fun p hp => hf p (Set.mem_iUnion.mpr ⟨i, hp⟩))
      (fun p hp => hr p (Set.mem_iUnion.mpr ⟨i, hp⟩)) v xs
  | _, .iInf φs, hf, hr, v, xs =>
    forall_congr' fun i => BoundedFormulaω.realize_congr_symbolsIn S S' (φs i)
      (fun p hp => hf p (Set.mem_iUnion.mpr ⟨i, hp⟩))
      (fun p hp => hr p (Set.mem_iUnion.mpr ⟨i, hp⟩)) v xs

end FunctionsIn

/-! ## Constant support of a constant-expansion formula -/

section ConstSupport

variable {L' : Language.{0, 0}} {J : Type}

/-- The syntactic constant support of an `L'[[J]]`-formula: the added constants (arity-0
`Sum.inr` function symbols) among its mentioned symbols. Only countable in general
(`functionsIn_countable` — countably-branching connectives); freshness arguments *demand*
containment in a finite set rather than computing one. Generic in the base language, so it
also serves iterated expansion layers (`L := L'[[J]]`, constants `ℕ`). -/
def sentenceJConsts {α : Type} {n : ℕ} (φ : L'[[J]].BoundedFormulaω α n) : Set J :=
  {j | (⟨0, (Sum.inr j : L'[[J]].Functions 0)⟩ : Σ n, L'[[J]].Functions n) ∈
    BoundedFormulaω.functionsIn φ}

/-- Negation does not change the constant support (`not` is `imp · falsum`). -/
theorem sentenceJConsts_not {α : Type} {n : ℕ} (φ : L'[[J]].BoundedFormulaω α n) :
    sentenceJConsts (L' := L') φ.not = sentenceJConsts (L' := L') φ := by
  ext j
  simp only [sentenceJConsts, BoundedFormulaω.functionsIn, Set.empty_subset, sup_of_le_left,
      Set.mem_ofPred_eq]

/-- A conjunction component's constant support is contained in the conjunction's. -/
theorem sentenceJConsts_component_iInf {α : Type} {n : ℕ}
    (φs : ℕ → L'[[J]].BoundedFormulaω α n) (k : ℕ) :
    sentenceJConsts (L' := L') (φs k) ⊆
      sentenceJConsts (L' := L') (BoundedFormulaω.iInf φs) := by
  intro j hj
  simp only [sentenceJConsts, Set.mem_ofPred_eq, BoundedFormulaω.functionsIn] at hj ⊢
  exact Set.mem_iUnion.mpr ⟨k, hj⟩

/-- A disjunction component's constant support is contained in the disjunction's. -/
theorem sentenceJConsts_component_iSup {α : Type} {n : ℕ}
    (φs : ℕ → L'[[J]].BoundedFormulaω α n) (k : ℕ) :
    sentenceJConsts (L' := L') (φs k) ⊆
      sentenceJConsts (L' := L') (BoundedFormulaω.iSup φs) := by
  intro j hj
  simp only [sentenceJConsts, Set.mem_ofPred_eq, BoundedFormulaω.functionsIn] at hj ⊢
  exact Set.mem_iUnion.mpr ⟨k, hj⟩

/-- An implication's antecedent support is contained in the implication's. -/
theorem sentenceJConsts_imp_left {α : Type} {n : ℕ} (φ ψ : L'[[J]].BoundedFormulaω α n) :
    sentenceJConsts (L' := L') φ ⊆ sentenceJConsts (L' := L') (φ.imp ψ) := by
  intro j hj
  simp only [sentenceJConsts, Set.mem_ofPred_eq, BoundedFormulaω.functionsIn] at hj ⊢
  exact Set.mem_union_left _ hj

/-- An implication's consequent support is contained in the implication's. -/
theorem sentenceJConsts_imp_right {α : Type} {n : ℕ} (φ ψ : L'[[J]].BoundedFormulaω α n) :
    sentenceJConsts (L' := L') ψ ⊆ sentenceJConsts (L' := L') (φ.imp ψ) := by
  intro j hj
  simp only [sentenceJConsts, Set.mem_ofPred_eq, BoundedFormulaω.functionsIn] at hj ⊢
  exact Set.mem_union_right _ hj

/-- The constant support of an expansion term. -/
def Term.jConsts {β : Type} (t : L'[[J]].Term β) : Set J :=
  {j | (⟨0, (Sum.inr j : L'[[J]].Functions 0)⟩ : Σ n, L'[[J]].Functions n) ∈
    Term.functionsIn t}

/-- The `j`-th constant of the expansion, as a closed term. -/
def constTerm (j : J) : L'[[J]].Term Empty :=
  Term.func (Sum.inr j : L'[[J]].Functions 0) Fin.elim0

theorem constTerm_functionsIn (j : J) :
    (constTerm (L' := L') j).functionsIn =
      {(⟨0, (Sum.inr j : L'[[J]].Functions 0)⟩ : Σ n, L'[[J]].Functions n)} := by
  simp only [constTerm, Term.functionsIn, Set.iUnion_of_empty, insert_empty_eq]

/-- `openBounds` does not change the constant support. -/
theorem sentenceJConsts_openBounds {n : ℕ} (φ : L'[[J]].BoundedFormulaω Empty n) :
    sentenceJConsts (L' := L') φ.openBounds = sentenceJConsts (L' := L') φ := by
  unfold sentenceJConsts
  rw [BoundedFormulaω.functionsIn_openBounds]

/-- Existential quantification does not change the constant support. -/
theorem sentenceJConsts_ex {α : Type} {n : ℕ} (φ : L'[[J]].BoundedFormulaω α (n + 1)) :
    sentenceJConsts (L' := L') φ.ex = sentenceJConsts (L' := L') φ := by
  unfold sentenceJConsts
  rw [BoundedFormulaω.functionsIn_ex]

/-- **Instantiation support bound**: substituting the constant `j` into a one-variable
formula adds at most `j` to the constant support. -/
theorem sentenceJConsts_subst_constTerm (φ : L'[[J]].Formulaω (Fin 1)) (j : J) :
    sentenceJConsts (L' := L') (φ.subst fun _ => constTerm j) ⊆
      sentenceJConsts (L' := L') φ ∪ {j} := by
  intro j' hj'
  have h := BoundedFormulaω.functionsIn_subst (fun _ : Fin 1 => constTerm (L' := L') j) φ hj'
  rcases h with h | h
  · exact Set.mem_union_left _ h
  · right
    obtain ⟨_, ⟨a, rfl⟩, hmem⟩ := h
    rw [constTerm_functionsIn] at hmem
    have := Set.mem_singleton_iff.mp hmem
    have hinj : (Sum.inr j' : L'[[J]].Functions 0) = Sum.inr j := by
      have h0 := (Sigma.mk.injEq _ _ _ _).mp this
      exact eq_of_heq h0.2
    exact Set.mem_singleton_iff.mpr (Sum.inr.injEq j' j ▸ hinj)

/-- The base function symbols of an expansion formula (the `Sum.inl` layer). -/
def BoundedFormulaω.baseFunctionsIn {α : Type} {n : ℕ} (φ : L'[[J]].BoundedFormulaω α n) :
    Set (Σ n, L'.Functions n) :=
  {s | (⟨s.1, Sum.inl s.2⟩ : Σ n, L'[[J]].Functions n) ∈ φ.functionsIn}

/-- The base relation symbols of an expansion formula (the constant layer adds none). -/
def BoundedFormulaω.baseRelationsIn {α : Type} {n : ℕ} (φ : L'[[J]].BoundedFormulaω α n) :
    Set (Σ n, L'.Relations n) :=
  {s | (⟨s.1, Sum.inl s.2⟩ : Σ n, L'[[J]].Relations n) ∈ φ.relationsIn}

end ConstSupport

/-! ## Stripping constant-free formulas to the base language

A constant-free `L'[[J]]`-formula is (the `mapLanguage`-image of) a base formula. This is the
`A = ∅` root gate of the interpolation argument: a separator with empty allowed support
strips to an interpolant of the base language. -/

section Strip

variable {L' : Language.{0, 0}} {J : Type}

/-- Strip a constant-free expansion term to the base language. -/
def Term.stripConsts {β : Type} :
    ∀ t : L'[[J]].Term β, Term.jConsts (L' := L') t ⊆ ∅ → L'.Term β
  | .var x, _ => .var x
  | .func (Sum.inl f) ts, h =>
    .func f fun i => (ts i).stripConsts fun _ hj =>
      h (Set.mem_insert_of_mem _ (Set.mem_iUnion.mpr ⟨i, hj⟩))
  | @Term.func _ _ 0 (Sum.inr c) _, h =>
    absurd (h (Set.mem_insert _ _)) (Set.notMem_empty c)
  | @Term.func _ _ (_ + 1) (Sum.inr c) _, _ => nomatch c

/-- The `withConstants` inclusion is a left inverse of term stripping. -/
theorem Term.onTerm_stripConsts {β : Type} :
    ∀ (t : L'[[J]].Term β) (h : Term.jConsts (L' := L') t ⊆ ∅),
      (L'.lhomWithConstants J).onTerm (t.stripConsts h) = t := by
  intro t
  induction t with
  | var x => intro h; rfl
  | @func l f ts ih =>
    rcases f with f | c
    · intro h
      simp only [Term.stripConsts, LHom.onTerm]
      exact congrArg _ (funext fun i => ih i _)
    · cases l with
      | zero => intro h; exact absurd (h (Set.mem_insert _ _)) (Set.notMem_empty c)
      | succ l => exact nomatch c

/-- Occurrence transport for term stripping: the stripped term's symbols are the base
symbols of the original. -/
theorem Term.functionsIn_stripConsts {β : Type} :
    ∀ (t : L'[[J]].Term β) (h : Term.jConsts (L' := L') t ⊆ ∅),
      (t.stripConsts h).functionsIn ⊆
        {s : Σ n, L'.Functions n | (⟨s.1, Sum.inl s.2⟩ : Σ n, L'[[J]].Functions n) ∈
          Term.functionsIn t} := by
  intro t
  induction t with
  | var x => intro h s hs; exact absurd hs (Set.notMem_empty s)
  | @func l f ts ih =>
    rcases f with f | c
    · intro h s hs
      simp only [Term.stripConsts, Term.functionsIn] at hs
      rcases Set.mem_insert_iff.mp hs with rfl | hs
      · exact Set.mem_insert _ _
      · obtain ⟨_, ⟨i, rfl⟩, hmem⟩ := hs
        exact Set.mem_insert_of_mem _ (Set.mem_iUnion.mpr ⟨i, ih i _ hmem⟩)
    · cases l with
      | zero => intro h; exact absurd (h (Set.mem_insert _ _)) (Set.notMem_empty c)
      | succ l => exact nomatch c

/-- Strip a constant-free expansion formula to the base language. -/
def BoundedFormulaω.stripConsts {α : Type} :
    ∀ {n : ℕ} (φ : L'[[J]].BoundedFormulaω α n),
      sentenceJConsts (L' := L') φ ⊆ ∅ → L'.BoundedFormulaω α n
  | _, .falsum, _ => .falsum
  | _, .equal t u, h =>
    .equal (t.stripConsts fun _ hj => h (Set.mem_union_left _ hj))
      (u.stripConsts fun _ hj => h (Set.mem_union_right _ hj))
  | _, .rel (Sum.inl R) ts, h =>
    .rel R fun i => (ts i).stripConsts fun _ hj => h (Set.mem_iUnion.mpr ⟨i, hj⟩)
  | _, .rel (Sum.inr R) _, _ => nomatch R
  | _, .imp φ ψ, h =>
    .imp (φ.stripConsts fun _ hj => h (Set.mem_union_left _ hj))
      (ψ.stripConsts fun _ hj => h (Set.mem_union_right _ hj))
  | _, .all φ, h => .all (φ.stripConsts h)
  | _, .iSup φs, h =>
    .iSup fun i => (φs i).stripConsts fun _ hj => h (Set.mem_iUnion.mpr ⟨i, hj⟩)
  | _, .iInf φs, h =>
    .iInf fun i => (φs i).stripConsts fun _ hj => h (Set.mem_iUnion.mpr ⟨i, hj⟩)

/-- **Quantifier class is invariant under stripping constants.**  `stripConsts` rewrites only terms
and the relation tag; it touches no quantifier node, so the signed universal class is exact. -/
theorem BoundedFormulaω.universalSigned_stripConsts {α : Type} (s : Bool) :
    ∀ {n : ℕ} (φ : L'[[J]].BoundedFormulaω α n)
      (h : sentenceJConsts (L' := L') φ ⊆ ∅),
      universalSigned s (φ.stripConsts h) ↔ universalSigned s φ := by
  intro n φ
  induction φ generalizing s with
  | falsum => intro _; exact Iff.rfl
  | equal t u => intro _; exact Iff.rfl
  | rel R ts =>
    intro h
    match R with
    | Sum.inl _ => exact Iff.rfl
    | Sum.inr R => exact nomatch R
  | imp φ ψ ihφ ihψ =>
    intro h
    show universalSigned (!s) _ ∧ universalSigned s _ ↔ _
    exact and_congr (ihφ (!s) _) (ihψ s _)
  | all φ ih =>
    intro h
    show s = true ∧ universalSigned s _ ↔ _
    exact and_congr_right fun _ => ih s _
  | iSup φs ih =>
    intro h
    show (∀ i, universalSigned s _) ↔ _
    exact forall_congr' fun i => ih i s _
  | iInf φs ih =>
    intro h
    show (∀ i, universalSigned s _) ↔ _
    exact forall_congr' fun i => ih i s _

/-- The `withConstants` inclusion is a left inverse of formula stripping. -/
theorem BoundedFormulaω.mapLanguage_stripConsts {α : Type} :
    ∀ {n : ℕ} (φ : L'[[J]].BoundedFormulaω α n) (h : sentenceJConsts (L' := L') φ ⊆ ∅),
      (φ.stripConsts h).mapLanguage (L'.lhomWithConstants J) = φ := by
  intro n φ
  induction φ with
  | falsum => intro h; rfl
  | equal t u =>
    intro h
    simp only [BoundedFormulaω.stripConsts, BoundedFormulaω.mapLanguage]
    exact congrArg₂ _ (Term.onTerm_stripConsts _ _) (Term.onTerm_stripConsts _ _)
  | rel R ts =>
    rcases R with R | R
    · intro h
      simp only [BoundedFormulaω.stripConsts, BoundedFormulaω.mapLanguage]
      exact congrArg _ (funext fun i => Term.onTerm_stripConsts (ts i) _)
    · exact nomatch R
  | imp φ ψ ihφ ihψ =>
    intro h
    simp only [BoundedFormulaω.stripConsts, BoundedFormulaω.mapLanguage]
    exact congrArg₂ _ (ihφ _) (ihψ _)
  | all φ ih =>
    intro h
    simp only [BoundedFormulaω.stripConsts, BoundedFormulaω.mapLanguage]
    exact congrArg _ (ih _)
  | iSup φs ih =>
    intro h
    simp only [BoundedFormulaω.stripConsts, BoundedFormulaω.mapLanguage]
    exact congrArg _ (funext fun i => ih i _)
  | iInf φs ih =>
    intro h
    simp only [BoundedFormulaω.stripConsts, BoundedFormulaω.mapLanguage]
    exact congrArg _ (funext fun i => ih i _)

/-- Occurrence transport for formula stripping (function symbols). -/
theorem BoundedFormulaω.functionsIn_stripConsts {α : Type} :
    ∀ {n : ℕ} (φ : L'[[J]].BoundedFormulaω α n) (h : sentenceJConsts (L' := L') φ ⊆ ∅),
      (φ.stripConsts h).functionsIn ⊆ φ.baseFunctionsIn := by
  intro n φ
  induction φ with
  | falsum => intro h s hs; exact absurd hs (Set.notMem_empty s)
  | equal t u =>
    intro h s hs
    rcases hs with hs | hs
    · exact Set.mem_union_left _ (Term.functionsIn_stripConsts t _ hs)
    · exact Set.mem_union_right _ (Term.functionsIn_stripConsts u _ hs)
  | rel R ts =>
    rcases R with R | R
    · intro h s hs
      obtain ⟨_, ⟨i, rfl⟩, hmem⟩ := hs
      exact Set.mem_iUnion.mpr ⟨i, Term.functionsIn_stripConsts (ts i) _ hmem⟩
    · exact nomatch R
  | imp φ ψ ihφ ihψ =>
    intro h s hs
    rcases hs with hs | hs
    · exact Set.mem_union_left _ (ihφ _ hs)
    · exact Set.mem_union_right _ (ihψ _ hs)
  | all φ ih => intro h s hs; exact ih _ hs
  | iSup φs ih =>
    intro h s hs
    obtain ⟨_, ⟨i, rfl⟩, hmem⟩ := hs
    exact Set.mem_iUnion.mpr ⟨i, ih i _ hmem⟩
  | iInf φs ih =>
    intro h s hs
    obtain ⟨_, ⟨i, rfl⟩, hmem⟩ := hs
    exact Set.mem_iUnion.mpr ⟨i, ih i _ hmem⟩

/-- Occurrence transport for formula stripping (relation symbols). -/
theorem BoundedFormulaω.relationsIn_stripConsts {α : Type} :
    ∀ {n : ℕ} (φ : L'[[J]].BoundedFormulaω α n) (h : sentenceJConsts (L' := L') φ ⊆ ∅),
      (φ.stripConsts h).relationsIn ⊆ φ.baseRelationsIn := by
  intro n φ
  induction φ with
  | falsum => intro h s hs; exact absurd hs (Set.notMem_empty s)
  | equal t u => intro h s hs; exact absurd hs (Set.notMem_empty s)
  | rel R ts =>
    rcases R with R | R
    · intro h s hs
      rcases Set.mem_singleton_iff.mp hs with rfl
      exact Set.mem_singleton _
    · exact nomatch R
  | imp φ ψ ihφ ihψ =>
    intro h s hs
    rcases hs with hs | hs
    · exact Set.mem_union_left _ (ihφ _ hs)
    · exact Set.mem_union_right _ (ihψ _ hs)
  | all φ ih => intro h s hs; exact ih _ hs
  | iSup φs ih =>
    intro h s hs
    obtain ⟨_, ⟨i, rfl⟩, hmem⟩ := hs
    exact Set.mem_iUnion.mpr ⟨i, ih i _ hmem⟩
  | iInf φs ih =>
    intro h s hs
    obtain ⟨_, ⟨i, rfl⟩, hmem⟩ := hs
    exact Set.mem_iUnion.mpr ⟨i, ih i _ hmem⟩

end Strip

/-- **A constant-expansion image carries no constants**: its constant support is empty. -/
theorem sentenceJConsts_mapLanguage_withConstants (r : L.Sentenceω) :
    sentenceJConsts (L' := L) (J := ℕ)
      (BoundedFormulaω.mapLanguage (L.lhomWithConstants ℕ) r) = ∅ := by
  ext j
  simp only [sentenceJConsts, Set.mem_ofPred_eq, BoundedFormulaω.functionsIn_mapLanguage,
    Set.mem_image, Set.mem_empty_iff_false, iff_false, not_exists, not_and]
  rintro ⟨p1, p2⟩ - hpe
  obtain ⟨rfl, h2⟩ := Sigma.mk.inj_iff.mp hpe
  exact absurd (show (Sum.inl p2 : L[[ℕ]].Functions 0) = Sum.inr j from eq_of_heq h2) (by simp)

end FirstOrder.Language

end

end _Consolidated_010

-- Source: InfinitaryLogic.Methods.ConstantAbstraction
section _Consolidated_011

/-!
# Constant abstraction and reinterpretation surgery (issue #8 kernel steps 3–5)

The genuinely uncertain freshness mechanism of the Craig interpolation arc
(`docs/craig-audit.md` §6a). Over a constant expansion `L[[ℕ]]` with a fixed base `L`-structure
on `M`:

* `BoundedFormulaω.realize_congr_instances` — realization depends only on the interpretation of
  the symbols (two `L`-structure instances agreeing on all `funMap`/`RelMap` values realize
  identically). Used for the ambient bridge.
* `wc base h` — the `L[[ℕ]]`-structure with base reduct `base` and constants interpreted by
  `h : ℕ → M`; `ambient_realize_iff_wc` bridges an arbitrary ambient `L[[ℕ]]`-structure to this
  controlled form.
* `realize_congr_const` — realization is unchanged by altering the constant interpretation off
  the formula's constant support (`sentenceJConsts`); the invariance-outside-support engine
  (Claim A of the acceptance argument).
* `BoundedFormulaω.abstractConst j` — withdraw the constant `c_j` into the free variable `0`
  (`Empty`-based `→` `Fin 1`-based), with the occurrence-deletion lemma.
* `realize_abstractConst` — the reinterpretation engine (Claim B): realizing the abstracted
  formula at a witness `a` equals realizing the original with `c_j` reinterpreted to `a`.

Pure realization surgery: no `InsepAt`, no interpolation-specific commitments.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure

variable {L : Language.{0, 0}} {M : Type} {α β : Type}

/-! ## Two-instance realization congruence -/

/-- Term realization depends only on the `funMap` values: two `L`-structure instances agreeing
on every `funMap` realize every term identically. -/
theorem Term.realize_congr_instances (S S' : L.Structure M)
    (hf : ∀ {l} (f : L.Functions l) (x : Fin l → M),
      @Structure.funMap L M S l f x = @Structure.funMap L M S' l f x)
    (v : α → M) (t : L.Term α) :
    @Term.realize L M S α v t = @Term.realize L M S' α v t := by
  induction t with
  | var x => rfl
  | func f ts ih =>
    show @Structure.funMap L M S _ f _ = @Structure.funMap L M S' _ f _
    rw [hf]
    exact congrArg _ (funext ih)

/-- Realization depends only on the `funMap`/`RelMap` values: two `L`-structure instances
agreeing on all interpretations realize every formula identically. -/
theorem BoundedFormulaω.realize_congr_instances (S S' : L.Structure M)
    (hf : ∀ {l} (f : L.Functions l) (x : Fin l → M),
      @Structure.funMap L M S l f x = @Structure.funMap L M S' l f x)
    (hr : ∀ {l} (R : L.Relations l) (x : Fin l → M),
      @Structure.RelMap L M S l R x ↔ @Structure.RelMap L M S' l R x) :
    ∀ {n : ℕ} (φ : L.BoundedFormulaω α n) (v : α → M) (xs : Fin n → M),
      @BoundedFormulaω.Realize L M S α n φ v xs ↔ @BoundedFormulaω.Realize L M S' α n φ v xs := by
  intro n φ
  induction φ with
  | falsum => intro v xs; exact Iff.rfl
  | equal t₁ t₂ =>
    intro v xs
    show @Term.realize L M S _ _ t₁ = @Term.realize L M S _ _ t₂
      ↔ @Term.realize L M S' _ _ t₁ = @Term.realize L M S' _ _ t₂
    rw [Term.realize_congr_instances S S' hf, Term.realize_congr_instances S S' hf]
  | rel R ts =>
    intro v xs
    show @Structure.RelMap L M S _ R _ ↔ @Structure.RelMap L M S' _ R _
    rw [show (fun i => @Term.realize L M S _ _ (ts i)) = (fun i => @Term.realize L M S' _ _ (ts i))
        from funext fun i => Term.realize_congr_instances S S' hf _ _]
    exact hr R _
  | imp φ ψ ihφ ihψ =>
    intro v xs
    show (_ → _) ↔ (_ → _)
    -- apply the induction hypotheses rather than rewriting: they are stated through the reducible
    -- `BoundedFormulaω.Realize` alias, which `rw` cannot key against the unfolded goal
    exact imp_congr (ihφ v xs) (ihψ v xs)
  | all φ ih =>
    intro v xs
    exact forall_congr' fun x => ih v (Fin.snoc xs x)
  | iSup φs ih =>
    intro v xs
    exact exists_congr fun i => ih i v xs
  | iInf φs ih =>
    intro v xs
    exact forall_congr' fun i => ih i v xs

/-! ## The controlled single-layer structure `wc base h` -/

/-- The `L[[ℕ]]`-structure on `M` with base reduct `base` and constants interpreted by `h`. -/
@[reducible] def wc (base : L.Structure M) (h : ℕ → M) : L[[ℕ]].Structure M :=
  @Language.withConstantsStructure L M base ℕ (constantsOn.structure h)

@[simp] theorem wc_funMap_inl (base : L.Structure M) (h : ℕ → M) {l : ℕ}
    (f : L.Functions l) (x : Fin l → M) :
    @Structure.funMap L[[ℕ]] M (wc base h) l (Sum.inl f) x = @Structure.funMap L M base l f x :=
  rfl

@[simp] theorem wc_funMap_inr (base : L.Structure M) (h : ℕ → M) (k : ℕ) (x : Fin 0 → M) :
    @Structure.funMap L[[ℕ]] M (wc base h) 0 (Sum.inr k) x = h k :=
  rfl

@[simp] theorem wc_relMap_inl (base : L.Structure M) (h : ℕ → M) {l : ℕ}
    (R : L.Relations l) (x : Fin l → M) :
    @Structure.RelMap L[[ℕ]] M (wc base h) l (Sum.inl R) x = @Structure.RelMap L M base l R x :=
  rfl

/-- The interpretation of the constant `c_k` by an ambient `L[[ℕ]]`-structure. -/
def ambientConstMap (M : Type) [S : L[[ℕ]].Structure M] (k : ℕ) : M :=
  @Structure.funMap L[[ℕ]] M S 0 (Sum.inr k) Fin.elim0

/-- **The ambient bridge**: any ambient `L[[ℕ]]`-structure realizes exactly as the controlled
structure built from its base reduct and its constant interpretation. -/
theorem ambient_realize_iff_wc [S : L[[ℕ]].Structure M] {n : ℕ}
    (φ : L[[ℕ]].BoundedFormulaω α n) (v : α → M) (xs : Fin n → M) :
    @BoundedFormulaω.Realize L[[ℕ]] M S α n φ v xs ↔
      @BoundedFormulaω.Realize L[[ℕ]] M
        (wc ((L.lhomWithConstants ℕ).reduct M) (ambientConstMap (L := L) M)) α n φ v xs := by
  refine BoundedFormulaω.realize_congr_instances S _ ?_ ?_ φ v xs
  · intro l f x
    rcases f with f | k
    · rfl
    · match l, k with
      | 0, k =>
        show @Structure.funMap L[[ℕ]] M S 0 (Sum.inr k) x = ambientConstMap M k
        simp only [ambientConstMap]
        exact congrArg _ (Subsingleton.elim _ _)
      | (l + 1), k => exact isEmptyElim k
  · intro l R x
    rcases R with R | e
    · exact Iff.rfl
    · exact isEmptyElim e

/-! ## Invariance outside the constant support -/

/-- Two constant maps agreeing on a term's constant support give the term the same value. -/
theorem Term.realize_congr_const (base : L.Structure M) {h h' : ℕ → M} {n : ℕ}
    (t : L[[ℕ]].Term (α ⊕ Fin n))
    (hagree : ∀ k, (⟨0, (Sum.inr k : L[[ℕ]].Functions 0)⟩ : Σ l, L[[ℕ]].Functions l) ∈
      Term.functionsIn t → h k = h' k) (w : (α ⊕ Fin n) → M) :
    @Term.realize L[[ℕ]] M (wc base h) _ w t = @Term.realize L[[ℕ]] M (wc base h') _ w t := by
  induction t with
  | var x => rfl
  | @func l f ts ih =>
    have hmem : ∀ (i : Fin l) (s : Σ l, L[[ℕ]].Functions l),
        s ∈ Term.functionsIn (ts i) → s ∈ Term.functionsIn (Term.func f ts) := fun i s hs => by
      simp only [Term.functionsIn]
      exact Set.mem_insert_iff.mpr (Or.inr (Set.mem_iUnion.mpr ⟨i, hs⟩))
    have hargs : ∀ i, @Term.realize L[[ℕ]] M (wc base h) _ w (ts i)
        = @Term.realize L[[ℕ]] M (wc base h') _ w (ts i) :=
      fun i => ih i fun k hk => hagree k (hmem i _ hk)
    rcases f with f | k
    · show @Structure.funMap L[[ℕ]] M (wc base h) _ (Sum.inl f) _
        = @Structure.funMap L[[ℕ]] M (wc base h') _ (Sum.inl f) _
      simp only [wc_funMap_inl]
      exact congrArg _ (funext hargs)
    · match l, k with
      | 0, k =>
        show @Structure.funMap L[[ℕ]] M (wc base h) 0 (Sum.inr k) _
          = @Structure.funMap L[[ℕ]] M (wc base h') 0 (Sum.inr k) _
        exact hagree k (by simp only [Term.functionsIn]; exact Set.mem_insert _ _)
      | (l + 1), k => exact isEmptyElim k

/-- **Invariance outside the constant support** (Claim A): altering the constant interpretation
off a formula's constant support does not change its realization. -/
theorem BoundedFormulaω.realize_congr_const (base : L.Structure M) {h h' : ℕ → M} :
    ∀ {n : ℕ} (φ : L[[ℕ]].BoundedFormulaω α n)
      (_ : ∀ k ∈ sentenceJConsts (L' := L) (J := ℕ) φ, h k = h' k)
      (v : α → M) (xs : Fin n → M),
      @BoundedFormulaω.Realize L[[ℕ]] M (wc base h) α n φ v xs
        ↔ @BoundedFormulaω.Realize L[[ℕ]] M (wc base h') α n φ v xs := by
  intro n φ
  induction φ with
  | falsum => intro _ v xs; exact Iff.rfl
  | equal t₁ t₂ =>
    intro hagree v xs
    show @Term.realize L[[ℕ]] M (wc base h) _ _ t₁ = @Term.realize L[[ℕ]] M (wc base h) _ _ t₂
      ↔ @Term.realize L[[ℕ]] M (wc base h') _ _ t₁ = @Term.realize L[[ℕ]] M (wc base h') _ _ t₂
    rw [Term.realize_congr_const base t₁
        (fun k hk => hagree k (Set.mem_union_left _ hk)),
      Term.realize_congr_const base t₂
        (fun k hk => hagree k (Set.mem_union_right _ hk))]
  | rel R ts =>
    intro hagree v xs
    show @Structure.RelMap L[[ℕ]] M (wc base h) _ R _ ↔ @Structure.RelMap L[[ℕ]] M
        (wc base h') _ R _
    rw [show (fun i => @Term.realize L[[ℕ]] M (wc base h) _ (Sum.elim v xs) (ts i))
          = (fun i => @Term.realize L[[ℕ]] M (wc base h') _ (Sum.elim v xs) (ts i))
        from funext fun i => Term.realize_congr_const base (ts i)
          (fun k hk => hagree k (Set.mem_iUnion.mpr ⟨i, hk⟩)) _]
    rcases R with R | e
    · exact Iff.rfl
    · exact isEmptyElim e
  | imp φ ψ ihφ ihψ =>
    intro hagree v xs
    show (_ → _) ↔ (_ → _)
    exact imp_congr (ihφ (fun k hk => hagree k (sentenceJConsts_imp_left _ _ hk)) v xs)
      (ihψ (fun k hk => hagree k (sentenceJConsts_imp_right _ _ hk)) v xs)
  | all φ ih =>
    intro hagree v xs
    exact forall_congr' fun x => ih hagree v (Fin.snoc xs x)
  | iSup φs ih =>
    intro hagree v xs
    exact exists_congr fun i => ih i (fun k hk =>
        hagree k (sentenceJConsts_component_iSup _ i hk)) v xs
  | iInf φs ih =>
    intro hagree v xs
    exact forall_congr' fun i => ih i (fun k hk =>
        hagree k (sentenceJConsts_component_iInf _ i hk)) v xs

/-! ## Constant abstraction -/

open Classical in
/-- Withdraw the constant `c_j` from a term into the fresh free variable `0 : Fin 1`. The
free-variable side moves `Empty → Fin 1`; the bound side is unchanged. (Uses classical
decidability on the constant index; only ever run in proofs.) -/
noncomputable def Term.abstractConst (j : ℕ) {n : ℕ} :
    L[[ℕ]].Term (Empty ⊕ Fin n) → L[[ℕ]].Term (Fin 1 ⊕ Fin n)
  | .var (Sum.inl e) => e.elim
  | .var (Sum.inr i) => .var (Sum.inr i)
  | .func (Sum.inl f) ts => .func (Sum.inl f) fun i => (ts i).abstractConst j
  | @Term.func _ _ 0 (Sum.inr k) _ =>
    if (k : ℕ) = j then .var (Sum.inl 0) else .func (Sum.inr k) Fin.elim0
  | @Term.func _ _ (_ + 1) (Sum.inr k) _ => nomatch k

/-- Withdraw the constant `c_j` from a formula into the fresh free variable `0 : Fin 1`. -/
noncomputable def BoundedFormulaω.abstractConst (j : ℕ) :
    ∀ {n : ℕ}, L[[ℕ]].BoundedFormulaω Empty n → L[[ℕ]].BoundedFormulaω (Fin 1) n
  | _, .falsum => .falsum
  | _, .equal t u => .equal (t.abstractConst j) (u.abstractConst j)
  | _, .rel R ts => .rel R fun i => (ts i).abstractConst j
  | _, .imp φ ψ => .imp (φ.abstractConst j) (ψ.abstractConst j)
  | _, .all φ => .all (φ.abstractConst j)
  | _, .iSup φs => .iSup fun i => (φs i).abstractConst j
  | _, .iInf φs => .iInf fun i => (φs i).abstractConst j

/-! ## The reinterpretation engine (Claim B) -/

/-- Term reinterpretation: the abstracted term evaluated with the free variable at `a` equals
the original term with `c_j` reinterpreted to `a`. -/
theorem Term.realize_abstractConst (base : L.Structure M) (h : ℕ → M) (j : ℕ) (a : M) {n : ℕ}
    (xs : Fin n → M) (t : L[[ℕ]].Term (Empty ⊕ Fin n)) :
    @Term.realize L[[ℕ]] M (wc base h) _ (Sum.elim (fun _ => a) xs) (t.abstractConst j)
      = @Term.realize L[[ℕ]] M (wc base (Function.update h j a)) _
          (Sum.elim Empty.elim xs) t := by
  induction t with
  | var x =>
    rcases x with e | i
    · exact e.elim
    · rfl
  | @func l f ts ih =>
    rcases f with f | k
    · show @Structure.funMap L[[ℕ]] M (wc base h) _ (Sum.inl f) _
        = @Structure.funMap L[[ℕ]] M (wc base (Function.update h j a)) _ (Sum.inl f) _
      simp only [wc_funMap_inl]
      exact congrArg _ (funext ih)
    · match l, k with
      | 0, k =>
        have : DecidableEq ((constantsOn ℕ).Functions 0) := inferInstanceAs (DecidableEq ℕ)
        show @Term.realize L[[ℕ]] M (wc base h) _ (Sum.elim (fun _ => a) xs)
            (Term.abstractConst j (Term.func (Sum.inr k) Fin.elim0))
          = @Structure.funMap L[[ℕ]] M (wc base (Function.update h j a)) 0 (Sum.inr k) _
        by_cases hk : (k : ℕ) = j
        · have habs : Term.abstractConst j (Term.func (Sum.inr k) Fin.elim0)
              = (Term.var (Sum.inl 0) : L[[ℕ]].Term (Fin 1 ⊕ Fin n)) := by
            simp only [Term.abstractConst]; rw [ite_eq_left hk]
          rw [habs]
          show (Sum.elim (fun _ => a) xs) (Sum.inl (0 : Fin 1)) = Function.update h j a (k : ℕ)
          rw [Sum.elim_inl, hk, Function.update_self]
        · have habs : Term.abstractConst j (Term.func (Sum.inr k) Fin.elim0)
              = (Term.func (Sum.inr k) Fin.elim0 : L[[ℕ]].Term (Fin 1 ⊕ Fin n)) := by
            simp only [Term.abstractConst]; rw [ite_eq_right hk]
          rw [habs]
          show h k = Function.update h j a (k : ℕ)
          have key : Function.update h j a (k : ℕ) = h (k : ℕ) :=
            Function.update_of_ne (α := ℕ) (a := (k : ℕ)) (a' := j) (fun heq => hk heq) a h
          exact key.symm
      | (l + 1), k => exact nomatch k

/-- **The reinterpretation engine** (Claim B): realizing the abstracted formula at a witness `a`
equals realizing the original with `c_j` reinterpreted to `a`. -/
theorem BoundedFormulaω.realize_abstractConst (base : L.Structure M) (h : ℕ → M) (j : ℕ) (a : M) :
    ∀ {n : ℕ} (φ : L[[ℕ]].BoundedFormulaω Empty n) (xs : Fin n → M),
      @BoundedFormulaω.Realize L[[ℕ]] M (wc base h) (Fin 1) n (φ.abstractConst j)
          (fun _ => a) xs
        ↔ @BoundedFormulaω.Realize L[[ℕ]] M (wc base (Function.update h j a)) Empty n φ
            Empty.elim xs := by
  intro n φ
  induction φ with
  | falsum => intro xs; exact Iff.rfl
  | equal t u =>
    intro xs
    show @Term.realize L[[ℕ]] M (wc base h) _ _ (t.abstractConst j)
        = @Term.realize L[[ℕ]] M (wc base h) _ _ (u.abstractConst j)
      ↔ @Term.realize L[[ℕ]] M (wc base (Function.update h j a)) _ _ t
        = @Term.realize L[[ℕ]] M (wc base (Function.update h j a)) _ _ u
    rw [Term.realize_abstractConst base h j a xs t, Term.realize_abstractConst base h j a xs u]
  | rel R ts =>
    intro xs
    show @Structure.RelMap L[[ℕ]] M (wc base h) _ R _
      ↔ @Structure.RelMap L[[ℕ]] M (wc base (Function.update h j a)) _ R _
    rw [show (fun i => @Term.realize L[[ℕ]] M (wc base h) _
            (Sum.elim (fun _ => a) xs) ((ts i).abstractConst j))
          = (fun i => @Term.realize L[[ℕ]] M (wc base (Function.update h j a)) _
            (Sum.elim Empty.elim xs) (ts i))
        from funext fun i => Term.realize_abstractConst base h j a xs (ts i)]
    rcases R with R | e
    · exact Iff.rfl
    · exact isEmptyElim e
  | imp φ ψ ihφ ihψ =>
    intro xs
    show (_ → _) ↔ (_ → _)
    exact imp_congr (ihφ xs) (ihψ xs)
  | all φ ih =>
    intro xs
    exact forall_congr' fun x => ih (Fin.snoc xs x)
  | iSup φs ih =>
    intro xs
    exact exists_congr fun i => ih i xs
  | iInf φs ih =>
    intro xs
    exact forall_congr' fun i => ih i xs

/-! ## Occurrence deletion: abstraction removes `c_j` and adds no new constants -/

/-- Abstraction adds no new function symbols to a term. -/
theorem Term.functionsIn_abstractConst_subset (j : ℕ) {n : ℕ} :
    ∀ (t : L[[ℕ]].Term (Empty ⊕ Fin n)),
      (t.abstractConst j).functionsIn ⊆ t.functionsIn := by
  intro t
  induction t with
  | var x =>
    rcases x with e | i
    · exact e.elim
    · intro s hs; exact absurd hs (Set.notMem_empty s)
  | @func l f ts ih =>
    rcases f with f | k
    · intro s hs
      simp only [Term.abstractConst, Term.functionsIn] at hs ⊢
      rcases Set.mem_insert_iff.mp hs with rfl | hs
      · exact Set.mem_insert _ _
      · obtain ⟨_, ⟨i, rfl⟩, hmem⟩ := hs
        exact Set.mem_insert_of_mem _ (Set.mem_iUnion.mpr ⟨i, ih i hmem⟩)
    · match l, k with
      | 0, k =>
        by_cases hk : (k : ℕ) = j
        · have hred : (Term.func (Sum.inr k) ts).abstractConst j
              = (Term.var (Sum.inl 0) : L[[ℕ]].Term (Fin 1 ⊕ Fin n)) := by
            simp only [Term.abstractConst]; rw [ite_eq_left hk]
          rw [hred]; intro s hs; exact absurd hs (Set.notMem_empty s)
        · have hred : (Term.func (Sum.inr k) ts).abstractConst j
              = (Term.func (Sum.inr k) Fin.elim0 : L[[ℕ]].Term (Fin 1 ⊕ Fin n)) := by
            simp only [Term.abstractConst]; rw [ite_eq_right hk]
          rw [hred]; intro s hs
          simp only [Term.functionsIn, Set.iUnion_of_empty,
            Set.mem_insert_iff, Set.mem_empty_iff_false, or_false] at hs ⊢
          exact hs
      | (l + 1), k => exact nomatch k

/-- The constant `c_j` does not occur in the abstracted term. -/
theorem Term.notMem_functionsIn_abstractConst (j : ℕ) {n : ℕ} :
    ∀ (t : L[[ℕ]].Term (Empty ⊕ Fin n)),
      (⟨0, (Sum.inr j : L[[ℕ]].Functions 0)⟩ : Σ l, L[[ℕ]].Functions l)
        ∉ (t.abstractConst j).functionsIn := by
  intro t
  induction t with
  | var x =>
    rcases x with e | i
    · exact e.elim
    · exact Set.notMem_empty _
  | @func l f ts ih =>
    rcases f with f | k
    · intro hs
      simp only [Term.abstractConst, Term.functionsIn] at hs
      rcases Set.mem_insert_iff.mp hs with heq | hs
      · cases heq
      · obtain ⟨_, ⟨i, rfl⟩, hmem⟩ := hs
        exact ih i hmem
    · match l, k with
      | 0, k =>
        by_cases hk : (k : ℕ) = j
        · have hred : (Term.func (Sum.inr k) ts).abstractConst j
              = (Term.var (Sum.inl 0) : L[[ℕ]].Term (Fin 1 ⊕ Fin n)) := by
            simp only [Term.abstractConst]; rw [ite_eq_left hk]
          rw [hred]; exact Set.notMem_empty _
        · have hred : (Term.func (Sum.inr k) ts).abstractConst j
              = (Term.func (Sum.inr k) Fin.elim0 : L[[ℕ]].Term (Fin 1 ⊕ Fin n)) := by
            simp only [Term.abstractConst]; rw [ite_eq_right hk]
          rw [hred]; intro hs
          simp only [Term.functionsIn, Set.iUnion_of_empty,
            Set.mem_insert_iff, Set.mem_empty_iff_false, or_false] at hs
          exact hk (Sum.inr.inj (eq_of_heq (Sigma.mk.inj_iff.mp hs).2)).symm
      | (l + 1), k => exact nomatch k

/-- Abstraction adds no new function symbols to a formula. -/
theorem BoundedFormulaω.functionsIn_abstractConst_subset (j : ℕ) :
    ∀ {n : ℕ} (φ : L[[ℕ]].BoundedFormulaω Empty n),
      (φ.abstractConst j).functionsIn ⊆ φ.functionsIn := by
  intro n φ
  induction φ with
  | falsum => exact subset_rfl
  | equal t u =>
    exact Set.union_subset_union (Term.functionsIn_abstractConst_subset j t)
      (Term.functionsIn_abstractConst_subset j u)
  | rel R ts => exact Set.iUnion_mono fun i => Term.functionsIn_abstractConst_subset j (ts i)
  | imp φ ψ ihφ ihψ => exact Set.union_subset_union ihφ ihψ
  | all φ ih => exact ih
  | iSup φs ih => exact Set.iUnion_mono ih
  | iInf φs ih => exact Set.iUnion_mono ih

/-- The constant `c_j` does not occur in the abstracted formula. -/
theorem BoundedFormulaω.notMem_functionsIn_abstractConst (j : ℕ) :
    ∀ {n : ℕ} (φ : L[[ℕ]].BoundedFormulaω Empty n),
      (⟨0, (Sum.inr j : L[[ℕ]].Functions 0)⟩ : Σ l, L[[ℕ]].Functions l)
        ∉ (φ.abstractConst j).functionsIn := by
  intro n φ
  induction φ with
  | falsum => exact Set.notMem_empty _
  | equal t u =>
    intro hs
    rcases hs with hs | hs
    · exact Term.notMem_functionsIn_abstractConst j t hs
    · exact Term.notMem_functionsIn_abstractConst j u hs
  | rel R ts =>
    intro hs
    obtain ⟨_, ⟨i, rfl⟩, hmem⟩ := hs
    exact Term.notMem_functionsIn_abstractConst j (ts i) hmem
  | imp φ ψ ihφ ihψ =>
    intro hs
    rcases hs with hs | hs
    · exact ihφ hs
    · exact ihψ hs
  | all φ ih => exact ih
  | iSup φs ih =>
    intro hs
    obtain ⟨_, ⟨i, rfl⟩, hmem⟩ := hs
    exact ih i hmem
  | iInf φs ih =>
    intro hs
    obtain ⟨_, ⟨i, rfl⟩, hmem⟩ := hs
    exact ih i hmem

/-- Abstraction preserves the relation symbols exactly. -/
theorem BoundedFormulaω.relationsIn_abstractConst (j : ℕ) :
    ∀ {n : ℕ} (φ : L[[ℕ]].BoundedFormulaω Empty n),
      (φ.abstractConst j).relationsIn = φ.relationsIn := by
  intro n φ
  induction φ with
  | falsum => rfl
  | equal t u => rfl
  | rel R ts => rfl
  | imp φ ψ ihφ ihψ =>
    simp only [BoundedFormulaω.abstractConst, BoundedFormulaω.relationsIn, ihφ, ihψ]
  | all φ ih => simp only [BoundedFormulaω.abstractConst, BoundedFormulaω.relationsIn, ih]
  | iSup φs ih =>
    simp only [BoundedFormulaω.abstractConst, BoundedFormulaω.relationsIn]
    exact congrArg _ (funext ih)
  | iInf φs ih =>
    simp only [BoundedFormulaω.abstractConst, BoundedFormulaω.relationsIn]
    exact congrArg _ (funext ih)

/-- `c_j` is not in the constant support of the abstracted formula. -/
theorem BoundedFormulaω.notMem_sentenceJConsts_abstractConst (j : ℕ) {n : ℕ}
    (φ : L[[ℕ]].BoundedFormulaω Empty n) :
    j ∉ sentenceJConsts (L' := L) (J := ℕ) (φ.abstractConst j) :=
  BoundedFormulaω.notMem_functionsIn_abstractConst j φ

/-- The constant support of the abstracted formula is contained in that of the original. -/
theorem BoundedFormulaω.sentenceJConsts_abstractConst_subset (j : ℕ) {n : ℕ}
    (φ : L[[ℕ]].BoundedFormulaω Empty n) :
    sentenceJConsts (L' := L) (J := ℕ) (φ.abstractConst j)
      ⊆ sentenceJConsts (L' := L) (J := ℕ) φ :=
  fun _ hm => BoundedFormulaω.functionsIn_abstractConst_subset j φ hm

end FirstOrder.Language

end

end _Consolidated_011

-- Source: InfinitaryLogic.Methods.ConstantInstances
section _Consolidated_012

/-!
# Constant instances: `instConst`, `closeBy`, and their substitution algebra

The two closing operations by the auxiliary constants of `L[[ℕ]]`, in a neutral module below
both the interpolation layer and the countable-completion kernel:

* `instConst c ψ` — open the single bound variable of `ψ : BoundedFormulaω Empty 1` and substitute
  the constant `c_c`;
* `closeBy φ τ` — open all `n` bound variables of `φ : BoundedFormulaω Empty n` and substitute the
  constants `c_{τ i}`.

Their semantic consumer lemmas (`realize_instConst`, `realize_closeBy`, …) stay in the modules
that own the structures they realize in.  This module holds only syntax: the
**connective/universal** algebra of `closeBy` — how it commutes with the connectives, what the
arity-one remainder of a closed universal is, and that the constant instance of that remainder is
`closeBy` at the extended tuple.  Atomic template lemmas (closing an equality or relation template
gives `constEq` / `relInst`) belong with those atoms, above this module.

The public surface is deliberately small: `instConst`, `closeBy`, the `closeBy_*` commutations,
`closeBy_zero`, `instConst_eq_closeBy`, `instConst_closeBy_all_remainder`, and the generic
substitution laws `Term.subst_subst` / `Term.subst_relabel` / `Term.relabel_subst` /
`BoundedFormulaω.subst_subst`.  Everything else is proof scaffolding and is private.

## The `all` case

`closeBy φ.all τ` is `(remainder).all`, where the remainder is `φ` opened, relabeled so that the
last bound variable stays bound, and closed by `τ`.  The instance of that remainder at a constant
`c` must be `closeBy φ (Fin.snoc τ c)` — this is what makes universal-instance closure of a
constants-expanded universe follow from a fragment's `all_mem`.  Proving it directly fights
`castLE` inside `BoundedFormulaω.relabel`, so instead:

* a private `closeWith ρ φ` closes bound variables by a term assignment `ρ`, by structural
  recursion with **no** `relabel` of formulas; it depends on `ρ` only pointwise and composes;
* one private bridge lemma identifies `((openBounds φ).relabel g).subst τ'` with a `closeWith` for
  the standard splitting `g`, using the two relabel-composition lemmas of `Operations.lean`;
* `closeBy`, its remainder, and `instConst` are then all `closeWith`s, and
  `instConst_closeBy_all_remainder` is the composition law plus a pointwise check.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v u'

namespace FirstOrder.Language

open FirstOrder Structure

/-! ## Term-level substitution algebra -/

namespace Term

variable {L : Language.{u, v}} {α β γ : Type u'}

/-- Substituting after substituting is substituting the composite. -/
theorem subst_subst (t : L.Term α) (f : α → L.Term β) (g : β → L.Term γ) :
    (t.subst f).subst g = t.subst fun a => (f a).subst g := by
  induction t with
  | var a => rfl
  | func F ts ih =>
    simp only [subst]
    congr 1; funext i; exact ih i

/-- Substituting after relabeling is substituting along the relabeling. -/
theorem subst_relabel (t : L.Term α) (f : α → β) (g : β → L.Term γ) :
    (t.relabel f).subst g = t.subst (g ∘ f) := by
  induction t with
  | var a => rfl
  | func F ts ih =>
    simp only [relabel, subst]
    congr 1; funext i; exact ih i

/-- Relabeling after substituting is substituting the relabeled terms. -/
theorem relabel_subst (t : L.Term α) (f : α → L.Term β) (g : β → γ) :
    (t.subst f).relabel g = t.subst fun a => (f a).relabel g := by
  induction t with
  | var a => rfl
  | func F ts ih =>
    simp only [relabel, subst]
    congr 1; funext i; exact ih i

/-- Substituting variables for themselves does nothing. -/
theorem subst_var_eq (t : L.Term α) : t.subst Term.var = t := by
  induction t with
  | var a => rfl
  | func F ts ih =>
    simp only [subst]
    congr 1; funext i; exact ih i

end Term

/-! ## Formula-level substitution composition -/

namespace BoundedFormulaω

variable {L : Language.{u, v}} {α β γ : Type u'} {n : ℕ}

/-- The bound-variable-aware term substitution used by `BoundedFormulaω.subst`, composed. -/
private theorem substAux_comp (f : α → L.Term β) (g : β → L.Term γ)
    (t : L.Term (α ⊕ Fin n)) :
    (t.subst (Sum.elim (Term.relabel Sum.inl ∘ f) (Term.var ∘ Sum.inr))).subst
        (Sum.elim (Term.relabel Sum.inl ∘ g) (Term.var ∘ Sum.inr)) =
      t.subst (Sum.elim (Term.relabel Sum.inl ∘ fun a => (f a).subst g) (Term.var ∘ Sum.inr)) := by
  rw [Term.subst_subst]
  congr 1
  funext x
  rcases x with a | i
  · simp only [Sum.elim_inl, Function.comp_apply, Term.subst_relabel, Term.relabel_subst]
    rfl
  · rfl

/-- **Composition of substitutions**: substituting `f` and then `g` is substituting
`a ↦ (f a).subst g`.  No side condition: `subst` never touches bound variables. -/
theorem subst_subst : ∀ {n : ℕ} (φ : L.BoundedFormulaω α n) (f : α → L.Term β)
    (g : β → L.Term γ), (φ.subst f).subst g = φ.subst fun a => (f a).subst g
  | _, falsum, _, _ => rfl
  | _, equal t₁ t₂, f, g => by
    simp only [subst, substAux_comp]
  | _, rel R ts, f, g => by
    simp only [subst]
    congr 1; funext i; exact substAux_comp f g (ts i)
  | _, imp φ ψ, f, g => by
    simp only [subst, subst_subst φ, subst_subst ψ]
  | _, all φ, f, g => by
    simp only [subst, subst_subst φ]
  | _, iSup φs, f, g => by
    simp only [subst]
    congr 1; funext i; exact subst_subst (φs i) f g
  | _, iInf φs, f, g => by
    simp only [subst]
    congr 1; funext i; exact subst_subst (φs i) f g

end BoundedFormulaω

variable {L : Language.{0, 0}}

/-! ## The closing operations -/

/-- The constant instance `ψ(c)`: open the bound variable of `ψ` and substitute the constant
`c_c`. -/
def instConst (c : ℕ) (ψ : L[[ℕ]].BoundedFormulaω Empty 1) : L[[ℕ]].Sentenceω :=
  (ψ.openBounds).subst (fun _ => constTerm c)

/-- The closing substitution of a bounded formula by constants. -/
noncomputable def closeBy {n : ℕ} (φ : L[[ℕ]].BoundedFormulaω Empty n) (τ : Fin n → ℕ) :
    L[[ℕ]].Sentenceω :=
  (φ.openBounds).subst (fun i => constTerm (τ i))

/-! ## Definitional commutations of `closeBy`

Each holds by unfolding `openBounds` and `subst` on the constructor.  The `all` case exhibits the
arity-one remainder explicitly; relating its `instConst` to `closeBy` at the extended parameter
tuple is a separate lemma about `openBounds`, proved where it is consumed. -/

section CloseBy

variable {n : ℕ}

@[simp]
theorem closeBy_falsum (τ : Fin n → ℕ) :
    closeBy (BoundedFormulaω.falsum : L[[ℕ]].BoundedFormulaω Empty n) τ = BoundedFormulaω.falsum :=
  rfl

@[simp]
theorem closeBy_imp (φ ψ : L[[ℕ]].BoundedFormulaω Empty n) (τ : Fin n → ℕ) :
    closeBy (φ.imp ψ) τ = (closeBy φ τ).imp (closeBy ψ τ) :=
  rfl

@[simp]
theorem closeBy_not (φ : L[[ℕ]].BoundedFormulaω Empty n) (τ : Fin n → ℕ) :
    closeBy φ.not τ = (closeBy φ τ).not :=
  rfl

@[simp]
theorem closeBy_iInf (φs : ℕ → L[[ℕ]].BoundedFormulaω Empty n) (τ : Fin n → ℕ) :
    closeBy (BoundedFormulaω.iInf φs) τ = BoundedFormulaω.iInf fun k => closeBy (φs k) τ :=
  rfl

@[simp]
theorem closeBy_iSup (φs : ℕ → L[[ℕ]].BoundedFormulaω Empty n) (τ : Fin n → ℕ) :
    closeBy (BoundedFormulaω.iSup φs) τ = BoundedFormulaω.iSup fun k => closeBy (φs k) τ :=
  rfl

/-- The arity-one remainder of closing a universal: `closeBy φ.all τ` is the universal closure of
`φ` opened, relabeled so that the last bound variable stays bound, and closed by `τ`. -/
theorem closeBy_all (φ : L[[ℕ]].BoundedFormulaω Empty (n + 1)) (τ : Fin n → ℕ) :
    closeBy φ.all τ =
      (((φ.openBounds).relabel insertLastBound).subst fun i => constTerm (τ i)).all :=
  rfl

/-- `instConst` is `closeBy` at arity one. -/
theorem instConst_eq_closeBy (c : ℕ) (ψ : L[[ℕ]].BoundedFormulaω Empty 1) :
    instConst c ψ = closeBy ψ (fun _ => c) :=
  rfl

end CloseBy

/-! ## `closeWith`: closing bound variables by a term assignment, without relabeling formulas -/

/-- Extend a bound-variable assignment to one more bound variable, which stays bound. -/
private def extendAssign {m k : ℕ} (ρ : Fin m → L.Term (Empty ⊕ Fin k)) :
    Fin (m + 1) → L.Term (Empty ⊕ Fin (k + 1)) :=
  Fin.lastCases (Term.var (Sum.inr (Fin.last k)))
    (fun j => (ρ j).relabel (Sum.map id Fin.castSucc))

/-- The term action of a bound-variable assignment. -/
private def assignTerm {m k : ℕ} (ρ : Fin m → L.Term (Empty ⊕ Fin k)) (t : L.Term (Empty ⊕ Fin m)) :
    L.Term (Empty ⊕ Fin k) :=
  t.subst (Sum.elim (Term.var ∘ Sum.inl) ρ)

/-- **Closing by an assignment**: replace the `m` bound variables of `φ` by the terms `ρ`, which
may mention `k` bound variables that stay bound.  Purely structural: no `relabel`, no `castLE`. -/
private def closeWith : ∀ {m k : ℕ}, (Fin m → L.Term (Empty ⊕ Fin k)) → L.BoundedFormulaω Empty m →
    L.BoundedFormulaω Empty k
  | _, _, _, .falsum => .falsum
  | _, _, ρ, .equal t₁ t₂ => .equal (assignTerm ρ t₁) (assignTerm ρ t₂)
  | _, _, ρ, .rel R ts => .rel R fun i => assignTerm ρ (ts i)
  | _, _, ρ, .imp φ ψ => (closeWith ρ φ).imp (closeWith ρ ψ)
  | _, _, ρ, .all φ => (closeWith (extendAssign ρ) φ).all
  | _, _, ρ, .iSup φs => .iSup fun i => closeWith ρ (φs i)
  | _, _, ρ, .iInf φs => .iInf fun i => closeWith ρ (φs i)

private theorem extendAssign_castSucc {m k : ℕ} (ρ : Fin m → L.Term (Empty ⊕ Fin k)) (j : Fin m) :
    extendAssign ρ (Fin.castSucc j) = (ρ j).relabel (Sum.map id Fin.castSucc) := by
  simp only [extendAssign, Fin.lastCases_castSucc]

private theorem extendAssign_last {m k : ℕ} (ρ : Fin m → L.Term (Empty ⊕ Fin k)) :
    extendAssign ρ (Fin.last m) = Term.var (Sum.inr (Fin.last k)) := by
  simp only [extendAssign, Fin.lastCases_last]

/-- `closeWith` depends on the assignment only pointwise. -/
private theorem closeWith_congr : ∀ {m k : ℕ} {ρ ρ' : Fin m → L.Term (Empty ⊕ Fin k)}
    (_ : ∀ j, ρ j = ρ' j) (φ : L.BoundedFormulaω Empty m), closeWith ρ φ = closeWith ρ' φ
  | _, _, ρ, ρ', h, .falsum => rfl
  | _, _, ρ, ρ', h, .equal t₁ t₂ => by
    have : ρ = ρ' := funext h
    subst this; rfl
  | _, _, ρ, ρ', h, .rel R ts => by
    have : ρ = ρ' := funext h
    subst this; rfl
  | _, _, ρ, ρ', h, .imp φ ψ => by
    simp only [closeWith, closeWith_congr h φ, closeWith_congr h ψ]
  | _, _, ρ, ρ', h, .all φ => by
    have : ρ = ρ' := funext h
    subst this; rfl
  | _, _, ρ, ρ', h, .iSup φs => by
    simp only [closeWith]; congr 1; funext i; exact closeWith_congr h (φs i)
  | _, _, ρ, ρ', h, .iInf φs => by
    simp only [closeWith]; congr 1; funext i; exact closeWith_congr h (φs i)

/-! ## Composition -/

/-- The composite assignment: first `ρ`, then `ρ'` on what stayed bound. -/
private def composeAssign {m k l : ℕ} (ρ : Fin m → L.Term (Empty ⊕ Fin k))
    (ρ' : Fin k → L.Term (Empty ⊕ Fin l)) : Fin m → L.Term (Empty ⊕ Fin l) :=
  fun j => (ρ j).subst (Sum.elim (Term.var ∘ Sum.inl) ρ')

private theorem assignTerm_assignTerm {m k l : ℕ} (ρ : Fin m → L.Term (Empty ⊕ Fin k))
    (ρ' : Fin k → L.Term (Empty ⊕ Fin l)) (t : L.Term (Empty ⊕ Fin m)) :
    assignTerm ρ' (assignTerm ρ t) = assignTerm (composeAssign ρ ρ') t := by
  unfold assignTerm composeAssign
  rw [Term.subst_subst]
  congr 1
  funext x
  rcases x with e | j
  · rfl
  · rfl

private theorem relabel_castSucc_subst {k l : ℕ} (ρ' : Fin k → L.Term (Empty ⊕ Fin l))
    (t : L.Term (Empty ⊕ Fin k)) :
    (t.relabel (Sum.map id Fin.castSucc)).subst (Sum.elim (Term.var ∘ Sum.inl) (extendAssign ρ'))
      = (t.subst (Sum.elim (Term.var ∘ Sum.inl) ρ')).relabel (Sum.map id Fin.castSucc) := by
  rw [Term.subst_relabel, Term.relabel_subst]
  congr 1
  funext x
  rcases x with e | j
  · rfl
  · simp only [Function.comp_apply, Sum.map_inr, Sum.elim_inr, extendAssign_castSucc]

private theorem extendAssign_compose {m k l : ℕ} (ρ : Fin m → L.Term (Empty ⊕ Fin k))
    (ρ' : Fin k → L.Term (Empty ⊕ Fin l)) (j : Fin (m + 1)) :
    composeAssign (extendAssign ρ) (extendAssign ρ') j = extendAssign (composeAssign ρ ρ') j := by
  refine Fin.lastCases ?_ (fun j => ?_) j
  · simp only [composeAssign, extendAssign_last, Term.subst, Sum.elim_inr]
  · simp only [composeAssign, extendAssign_castSucc]
    exact relabel_castSucc_subst ρ' (ρ j)

/-- **Composition law**: closing twice is closing by the composite assignment. -/
private theorem closeWith_closeWith : ∀ {m k l : ℕ} (ρ : Fin m → L.Term (Empty ⊕ Fin k))
    (ρ' : Fin k → L.Term (Empty ⊕ Fin l)) (φ : L.BoundedFormulaω Empty m),
    closeWith ρ' (closeWith ρ φ) = closeWith (composeAssign ρ ρ') φ
  | _, _, _, ρ, ρ', .falsum => rfl
  | _, _, _, ρ, ρ', .equal t₁ t₂ => by
    simp only [closeWith, assignTerm_assignTerm]
  | _, _, _, ρ, ρ', .rel R ts => by
    simp only [closeWith]; congr 1; funext i; exact assignTerm_assignTerm ρ ρ' (ts i)
  | _, _, _, ρ, ρ', .imp φ ψ => by
    simp only [closeWith, closeWith_closeWith ρ ρ' φ, closeWith_closeWith ρ ρ' ψ]
  | _, _, _, ρ, ρ', .all φ => by
    simp only [closeWith, closeWith_closeWith (extendAssign ρ) (extendAssign ρ') φ]
    congr 1
    exact closeWith_congr (extendAssign_compose ρ ρ') φ
  | _, _, _, ρ, ρ', .iSup φs => by
    simp only [closeWith]; congr 1; funext i; exact closeWith_closeWith ρ ρ' (φs i)
  | _, _, _, ρ, ρ', .iInf φs => by
    simp only [closeWith]; congr 1; funext i; exact closeWith_closeWith ρ ρ' (φs i)

/-! ## The bridge to `openBounds`

`closeBy`, `instConst`, and the arity-one remainder of `closeBy_all` are all
`((openBounds φ).relabel g).subst τ'` for a splitting `g`.  This is the one place where
`relabel` of a formula — and hence `castLE` — is met; it is discharged by the two composition
lemmas of `Operations.lean`, exactly as in `openBounds_relabel_sumInr`. -/

/-- `relabelAux g 0` on a free variable is `g`, with the bound part cast to `Fin (k + 0)`. -/
private theorem relabelAux_zero_inl {α β : Type} {k : ℕ} (g : α → β ⊕ Fin k) (a : α) :
    BoundedFormulaω.relabelAux g 0 (Sum.inl a) = Sum.map id (Fin.castAdd 0) (g a) := by
  rcases hg : g a with b | j
  · simp only [Nat.add_zero, BoundedFormulaω.relabelAux, Equiv.sumAssoc, Equiv.coe_fn_mk,
      Function.comp_apply, Sum.map_inl, hg, Sum.elim_inl, id_eq, Fin.castAdd_zero, Fin.cast_refl]
  · simp only [Nat.add_zero, BoundedFormulaω.relabelAux, finSumFinEquiv, Fin.castAdd_zero,
      Fin.cast_refl, Equiv.coe_fn_mk, Equiv.sumAssoc, Function.comp_apply, Sum.map_inl, hg,
      Sum.elim_inl, Sum.elim_inr, Sum.map_inr, id_eq]

private theorem Term.subst_empty_eq_relabel {β : Type} (t : L.Term Empty) (f : Empty → L.Term β)
    (g : Empty → β) : t.subst f = t.relabel g := by
  induction t with
  | var e => exact e.elim
  | func F ts ih => simp only [Term.relabel, Term.subst]; congr 1; funext i; exact ih i

private theorem Term.relabel_empty_eq {β : Type} (t : L.Term Empty) (f g : Empty → β) :
    t.relabel f = t.relabel g := by
  induction t with
  | var e => exact e.elim
  | func F ts ih => simp only [Term.relabel]; congr 1; funext i; exact ih i

/-- The assignment induced by a splitting `g` and closed terms `τ'`. -/
private def splitAssign {m n k : ℕ} (g : Fin m → Fin n ⊕ Fin k) (τ' : Fin n → L.Term Empty) :
    Fin m → L.Term (Empty ⊕ Fin k) :=
  fun j => Sum.elim (Term.relabel Sum.inl ∘ τ') (Term.var ∘ Sum.inr) (g j)

private theorem term_bridge {m n k : ℕ} (g : Fin m → Fin n ⊕ Fin k) (τ' : Fin n → L.Term Empty)
    (t : L.Term (Empty ⊕ Fin m)) :
    (((t.relabel (Sum.elim Empty.elim Sum.inl : Empty ⊕ Fin m → Fin m ⊕ Fin 0)).relabel
        (BoundedFormulaω.relabelAux g 0)).subst
      (Sum.elim (Term.relabel Sum.inl ∘ τ') (Term.var ∘ Sum.inr))) =
    assignTerm (splitAssign g τ') t := by
  unfold assignTerm
  rw [Term.subst_relabel, Term.subst_relabel]
  congr 1
  funext x
  rcases x with e | j
  · exact e.elim
  · simp only [Function.comp_apply, Sum.elim_inr, relabelAux_zero_inl, splitAssign]
    rcases g j with i | j'
    · rfl
    · rfl

/-- The pointwise identity that lets the `all` case step from `k` to `k + 1`. -/
private theorem splitAssign_succ (n k : ℕ) (τ' : Fin n → L.Term Empty) (j : Fin (n + k + 1)) :
    splitAssign (fun i => finSumFinEquiv.symm i : Fin (n + k + 1) → Fin n ⊕ Fin (k + 1)) τ' j
      = extendAssign
          (splitAssign (fun i => finSumFinEquiv.symm i : Fin (n + k) → Fin n ⊕ Fin k) τ') j := by
  refine Fin.lastCases ?_ (fun j => ?_) j
  · rw [extendAssign_last]
    simp only [splitAssign]
    have hl : (Fin.last (n + k)) = Fin.natAdd n (Fin.last k) := Fin.ext (by simp)
    rw [hl, finSumFinEquiv_symm_apply_natAdd]
    rfl
  · rw [extendAssign_castSucc]
    simp only [splitAssign]
    refine Fin.addCases (fun i => ?_) (fun j' => ?_) j
    · have hc : Fin.castSucc (Fin.castAdd k i) = Fin.castAdd (k + 1) i := Fin.ext (by simp)
      rw [hc, finSumFinEquiv_symm_apply_castAdd, finSumFinEquiv_symm_apply_castAdd]
      simp only [Sum.elim_inl, Function.comp_apply, Term.relabel_relabel]
      exact Term.relabel_empty_eq _ _ _
    · have hc : Fin.castSucc (Fin.natAdd n j') = Fin.natAdd n (Fin.castSucc j') := Fin.ext (by simp)
      rw [hc, finSumFinEquiv_symm_apply_natAdd, finSumFinEquiv_symm_apply_natAdd]
      rfl

/-- **The bridge**: opening, relabeling by the standard splitting, and substituting is closing by
the induced assignment. -/
private theorem relabel_openBounds_subst_eq_closeWith {m : ℕ} (φ : L.BoundedFormulaω Empty m) :
    ∀ {n k : ℕ} (h : m = n + k) (τ' : Fin n → L.Term Empty),
      ((φ.openBounds).relabel
          (fun i => finSumFinEquiv.symm (Fin.cast h i) : Fin m → Fin n ⊕ Fin k)).subst τ'
        = closeWith (splitAssign (fun i => finSumFinEquiv.symm (Fin.cast h i)) τ') φ := by
  induction φ with
  | falsum => intro n k h τ'; rfl
  | equal t₁ t₂ =>
    intro n k h τ'
    simp only [BoundedFormulaω.openBounds, BoundedFormulaω.relabel, BoundedFormulaω.subst,
      closeWith]
    rw [term_bridge, term_bridge]
  | rel R ts =>
    intro n k h τ'
    simp only [BoundedFormulaω.openBounds, BoundedFormulaω.relabel, BoundedFormulaω.subst,
      closeWith]
    congr 1; funext i; exact term_bridge _ _ (ts i)
  | imp φ ψ ihφ ihψ =>
    intro n k h τ'
    simp only [BoundedFormulaω.openBounds, BoundedFormulaω.relabel, BoundedFormulaω.subst,
      closeWith, ihφ h τ', ihψ h τ']
  | all φ ih =>
    intro n k h τ'
    subst h
    simp only [BoundedFormulaω.openBounds, BoundedFormulaω.relabel, BoundedFormulaω.subst,
      closeWith, Fin.cast_eq_self, BoundedFormulaω.castLE_self]
    congr 1
    have comp := BoundedFormulaω.relabel_insertLastBound_comp_finSumFinEquiv n k
      (BoundedFormulaω.openBounds φ)
    simp only [BoundedFormulaω.castLE_self] at comp
    rw [comp]
    have this := ih (n := n) (k := k + 1) rfl τ'
    simp only [Fin.cast_eq_self] at this
    rw [this]
    exact closeWith_congr (splitAssign_succ n k τ') φ
  | iSup φs ih =>
    intro n k h τ'
    simp only [BoundedFormulaω.openBounds, BoundedFormulaω.relabel, BoundedFormulaω.subst,
      closeWith]
    congr 1; funext i; exact ih i h τ'
  | iInf φs ih =>
    intro n k h τ'
    simp only [BoundedFormulaω.openBounds, BoundedFormulaω.relabel, BoundedFormulaω.subst,
      closeWith]
    congr 1; funext i; exact ih i h τ'

/-! ## `closeBy`, its arity-one remainder, and `instConst`, as `closeWith` -/

/-- The assignment closing every bound variable by the constants `τ`. -/
private def constAssign {n : ℕ} (τ : Fin n → ℕ) : Fin n → L[[ℕ]].Term (Empty ⊕ Fin 0) :=
  fun j => (constTerm (τ j)).relabel Sum.inl

/-- `closeBy` closes every variable by its constant. -/
private theorem closeBy_eq_closeWith {n : ℕ} (φ : L[[ℕ]].BoundedFormulaω Empty n) (τ : Fin n → ℕ) :
    closeBy φ τ = closeWith (constAssign τ) φ := by
  have h := relabel_openBounds_subst_eq_closeWith φ (n := n) (k := 0) rfl
    (fun i => constTerm (τ i))
  simp only [Fin.cast_eq_self] at h
  have h0 := BoundedFormulaω.relabel_finSumFinEquiv_symm_zero (BoundedFormulaω.openBounds φ)
  erw [h0] at h
  rw [closeBy, h]
  refine closeWith_congr (fun j => ?_) φ
  simp only [splitAssign, constAssign]
  have hj : (j : Fin (n + 0)) = Fin.castAdd 0 j := Fin.ext rfl
  rw [hj, finSumFinEquiv_symm_apply_castAdd]
  rfl

/-- The assignment closing the first `n` variables by constants and keeping the last bound. -/
private def constAssignSucc {n : ℕ} (τ : Fin n → ℕ) : Fin (n + 1) → L[[ℕ]].Term (Empty ⊕ Fin 1) :=
  Fin.lastCases (Term.var (Sum.inr 0)) (fun j => (constTerm (τ j)).relabel Sum.inl)

/-- The arity-one remainder of `closeBy_all` is `closeWith` by `constAssignSucc`. -/
private theorem closeBy_all_remainder_eq_closeWith {n : ℕ}
    (φ : L[[ℕ]].BoundedFormulaω Empty (n + 1)) (τ : Fin n → ℕ) :
    ((φ.openBounds).relabel insertLastBound).subst (fun i => constTerm (τ i))
      = closeWith (constAssignSucc τ) φ := by
  have h := relabel_openBounds_subst_eq_closeWith φ (n := n) (k := 1) rfl
    (fun i => constTerm (τ i))
  simp only [Fin.cast_eq_self] at h
  rw [BoundedFormulaω.insertLastBound_eq_finSumFinEquiv_symm, h]
  refine closeWith_congr (fun j => ?_) φ
  simp only [splitAssign, constAssignSucc]
  refine Fin.lastCases ?_ (fun j => ?_) j
  · have hl : (Fin.last n) = Fin.natAdd n (0 : Fin 1) := Fin.ext (by simp)
    conv_lhs => rw [hl, finSumFinEquiv_symm_apply_natAdd]
    simp only [Fin.isValue, Sum.elim_inr, Function.comp_apply, Fin.lastCases_last]
  · have hc : (Fin.castSucc j) = Fin.castAdd 1 j := rfl
    conv_lhs => rw [hc, finSumFinEquiv_symm_apply_castAdd]
    simp only [Sum.elim_inl, Function.comp_apply, Fin.isValue, Fin.lastCases_castSucc]

/-- Closing by the identity assignment does nothing. -/
private theorem closeWith_id : ∀ {m : ℕ} (φ : L.BoundedFormulaω Empty m)
    (ρ : Fin m → L.Term (Empty ⊕ Fin m)) (_ : ∀ j, ρ j = Term.var (Sum.inr j)),
    closeWith ρ φ = φ
  | _, .falsum, _, _ => rfl
  | _, .equal t₁ t₂, ρ, h => by
    have hρ : Sum.elim (Term.var ∘ Sum.inl) ρ = Term.var := by
      funext x; rcases x with e | j
      · rfl
      · exact h j
    simp only [closeWith, assignTerm, hρ, Term.subst_var_eq]
  | _, .rel R ts, ρ, h => by
    have hρ : Sum.elim (Term.var ∘ Sum.inl) ρ = Term.var := by
      funext x; rcases x with e | j
      · rfl
      · exact h j
    simp only [closeWith, assignTerm, hρ, Term.subst_var_eq]
  | _, .imp φ ψ, ρ, h => by
    simp only [closeWith, closeWith_id φ ρ h, closeWith_id ψ ρ h]
  | _, .all φ, ρ, h => by
    simp only [closeWith]
    congr 1
    refine closeWith_id φ _ fun j => ?_
    refine Fin.lastCases ?_ (fun j => ?_) j
    · exact extendAssign_last ρ
    · rw [extendAssign_castSucc, h j]; rfl
  | _, .iSup φs, ρ, h => by
    simp only [closeWith]; congr 1; funext i; exact closeWith_id (φs i) ρ h
  | _, .iInf φs, ρ, h => by
    simp only [closeWith]; congr 1; funext i; exact closeWith_id (φs i) ρ h

/-- Opening a sentence and substituting the empty tuple of closed terms does nothing. -/
theorem openBounds_subst_elim0 (φ : L.Sentenceω) (τ : Fin 0 → L.Term Empty) :
    (φ.openBounds).subst τ = φ := by
  have h := relabel_openBounds_subst_eq_closeWith φ (n := 0) (k := 0) rfl τ
  simp only [Fin.cast_eq_self] at h
  have h0 := BoundedFormulaω.relabel_finSumFinEquiv_symm_zero (BoundedFormulaω.openBounds φ)
  erw [h0] at h
  rw [h]
  exact closeWith_id φ _ fun j => j.elim0

/-- Closing a sentence by the empty tuple does nothing. -/
theorem closeBy_zero (φ : L[[ℕ]].Sentenceω) (τ : Fin 0 → ℕ) : closeBy φ τ = φ :=
  openBounds_subst_elim0 φ _

/-- **The instance of the remainder is the closure at the extended tuple.** -/
theorem instConst_closeBy_all_remainder {n : ℕ} (φ : L[[ℕ]].BoundedFormulaω Empty (n + 1))
    (τ : Fin n → ℕ) (c : ℕ) :
    instConst c (((φ.openBounds).relabel insertLastBound).subst fun i => constTerm (τ i))
      = closeBy φ (Fin.snoc τ c) := by
  rw [instConst_eq_closeBy, closeBy_all_remainder_eq_closeWith, closeBy_eq_closeWith,
    closeBy_eq_closeWith, closeWith_closeWith]
  refine closeWith_congr (fun j => ?_) φ
  simp only [composeAssign, constAssign, constAssignSucc]
  refine Fin.lastCases ?_ (fun j => ?_) j
  · simp only [Fin.isValue, Fin.lastCases_last, Term.subst, Sum.elim_inr, constAssign,
      Fin.snoc_last]
  · simp only [Fin.lastCases_castSucc, Fin.snoc_castSucc]
    rw [Term.subst_relabel]
    exact Term.subst_empty_eq_relabel _ _ _

end FirstOrder.Language

end

end _Consolidated_012

-- Source: InfinitaryLogic.Methods.Henkin.CountableCompletion.GeneratedUniverse
section _Consolidated_013

/-!
# The generated enumeration universe `U` (issue #8 tranche 2, commit 1)

`GenU r₁ r₂` is the countable domain the fair Henkin enumeration runs through: the two roots
`r₁, r₂`, all constant equalities, and all atomic relation instances over constants, closed
under the **unary** `C0`–`C4`/quantifier decomposition targets. Per the audit (§6b, §8) it is
NOT closed under forming new infinitary conjunctions/disjunctions — only components of existing
ones.

**Design.** The binary atomic closures (equality symmetry/transitivity, relation
one-coordinate replacement) are handled by *seeding*: all constant equalities and all constant
atomic relation instances are put in the seed (countably many, using `[Countable (Σ l,
L.Relations l)]`), so those closure *targets* already lie in `U`. Only the unary connective /
quantifier rules need reachability closure, which admits the component-path countability
argument of `Fragment.generated_countable`.

Acceptance gate (this commit): both roots ∈ `U`; closure under every `C0`–`C4` decomposition
target and under `instConst`; all constant reflexivity/symmetry/transitivity equalities and
atomic relation replacements present; `Countable ↥U`; every member has finite constant support.
The relational-core collapse lemma `exists_eq_constTerm` (every closed term is a constant) is
included — it drives the later term-model plumbing.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure

variable {L : Language.{0, 0}}

/-! ## The relational-core collapse lemma -/

/-- **Collapse** (relational core): over a relational base, every closed `L[[ℕ]]`-term is a
constant. -/
theorem exists_eq_constTerm [L.IsRelational] (t : L[[ℕ]].Term Empty) :
    ∃ c : ℕ, t = constTerm c := by
  cases t with
  | var x => exact x.elim
  | @func l f ts =>
    rcases f with f | c
    · have : IsEmpty (L.Functions l) := ‹L.IsRelational› l
      exact isEmptyElim f
    · match l, c with
      | 0, c => exact ⟨c, congrArg _ (funext fun i => i.elim0)⟩
      | (l + 1), c => exact isEmptyElim c

/-! ## Seeds -/

/-- A constant as a term inside a sentence (`Empty ⊕ Fin 0` variable context). -/
def constTermS (c : ℕ) : L[[ℕ]].Term (Empty ⊕ Fin 0) :=
  Term.func (Sum.inr c : L[[ℕ]].Functions 0) Fin.elim0

/-- The closed constant `constTerm a`, relabeled into the sentence-term context, is
`constTermS a`. -/
theorem constTerm_relabel_inl (a : ℕ) :
    (constTerm (L' := L) (J := ℕ) a).relabel (Sum.inl : Empty → Empty ⊕ Fin 0) =
      constTermS a := by
  simp only [constTerm, constTermS, Term.relabel]
  congr 1
  funext i
  exact i.elim0

/-- The constant equality `c_a = c_b`. -/
def constEq (a b : ℕ) : L[[ℕ]].Sentenceω :=
  BoundedFormulaω.equal (constTermS a) (constTermS b)

/-- The atomic relation instance `R(c_{g 0}, …)`. -/
def relInst {l : ℕ} (R : L.Relations l) (g : Fin l → ℕ) : L[[ℕ]].Sentenceω :=
  BoundedFormulaω.rel (Sum.inl R : L[[ℕ]].Relations l) (fun i => constTermS (g i))

/-- The seed: the two roots, all constant equalities, all constant atomic relation instances. -/
def seed (r₁ r₂ : L[[ℕ]].Sentenceω) : Set L[[ℕ]].Sentenceω :=
  {r₁, r₂}
  ∪ Set.range (fun p : ℕ × ℕ => constEq p.1 p.2)
  ∪ {χ | ∃ (l : ℕ) (R : L.Relations l) (g : Fin l → ℕ), χ = relInst R g}

/-! ## Reachability under the unary decomposition rules -/

/-- One-step reachability under the unary `C0`–`C4`/quantifier decomposition targets. -/
inductive ReachFrom (S : Set L[[ℕ]].Sentenceω) : L[[ℕ]].Sentenceω → Prop
  | base {p : L[[ℕ]].Sentenceω} : p ∈ S → ReachFrom S p
  | imp_negleft {φ ψ : L[[ℕ]].Sentenceω} : ReachFrom S (φ.imp ψ) → ReachFrom S φ.not
  | imp_right {φ ψ : L[[ℕ]].Sentenceω} : ReachFrom S (φ.imp ψ) → ReachFrom S ψ
  | negimp_left {φ ψ : L[[ℕ]].Sentenceω} : ReachFrom S (φ.imp ψ).not → ReachFrom S φ
  | negimp_right {φ ψ : L[[ℕ]].Sentenceω} : ReachFrom S (φ.imp ψ).not → ReachFrom S ψ.not
  | iInf_comp {φs : ℕ → L[[ℕ]].Sentenceω} (k : ℕ) :
      ReachFrom S (BoundedFormulaω.iInf φs) → ReachFrom S (φs k)
  | negiInf_comp {φs : ℕ → L[[ℕ]].Sentenceω} (k : ℕ) :
      ReachFrom S (BoundedFormulaω.iInf φs).not → ReachFrom S (φs k).not
  | iSup_comp {φs : ℕ → L[[ℕ]].Sentenceω} (k : ℕ) :
      ReachFrom S (BoundedFormulaω.iSup φs) → ReachFrom S (φs k)
  | negiSup_comp {φs : ℕ → L[[ℕ]].Sentenceω} (k : ℕ) :
      ReachFrom S (BoundedFormulaω.iSup φs).not → ReachFrom S (φs k).not
  | all_inst {φ : L[[ℕ]].BoundedFormulaω Empty 1} (c : ℕ) :
      ReachFrom S φ.all → ReachFrom S (instConst c φ)
  | negall_inst {φ : L[[ℕ]].BoundedFormulaω Empty 1} (c : ℕ) :
      ReachFrom S φ.all.not → ReachFrom S (instConst c φ).not

/-- **The generated universe**. -/
def GenU (r₁ r₂ : L[[ℕ]].Sentenceω) : Set L[[ℕ]].Sentenceω :=
  {p | ReachFrom (seed r₁ r₂) p}

variable {r₁ r₂ : L[[ℕ]].Sentenceω}

theorem seed_subset_genU : seed r₁ r₂ ⊆ GenU r₁ r₂ := fun _ h => .base h

theorem root₁_mem : r₁ ∈ GenU r₁ r₂ :=
  .base (Or.inl (Or.inl (Set.mem_insert _ _)))

theorem root₂_mem : r₂ ∈ GenU r₁ r₂ :=
  .base (Or.inl (Or.inl (Set.mem_insert_of_mem _ rfl)))

theorem constEq_mem (a b : ℕ) : constEq a b ∈ GenU r₁ r₂ :=
  .base (Or.inl (Or.inr ⟨(a, b), rfl⟩))

theorem eqRefl_mem (c : ℕ) : constEq c c ∈ GenU r₁ r₂ := constEq_mem c c

theorem relInst_mem {l : ℕ} (R : L.Relations l) (g : Fin l → ℕ) :
    relInst R g ∈ GenU r₁ r₂ :=
  .base (Or.inr ⟨l, R, g, rfl⟩)

/-! ## Closure under the decomposition targets -/

theorem imp_negleft_mem {φ ψ : L[[ℕ]].Sentenceω} (h : φ.imp ψ ∈ GenU r₁ r₂) :
    φ.not ∈ GenU r₁ r₂ := h.imp_negleft
theorem imp_right_mem {φ ψ : L[[ℕ]].Sentenceω} (h : φ.imp ψ ∈ GenU r₁ r₂) :
    ψ ∈ GenU r₁ r₂ := h.imp_right
theorem negimp_left_mem {φ ψ : L[[ℕ]].Sentenceω} (h : (φ.imp ψ).not ∈ GenU r₁ r₂) :
    φ ∈ GenU r₁ r₂ := h.negimp_left
theorem negimp_right_mem {φ ψ : L[[ℕ]].Sentenceω} (h : (φ.imp ψ).not ∈ GenU r₁ r₂) :
    ψ.not ∈ GenU r₁ r₂ := h.negimp_right
theorem iInf_comp_mem {φs : ℕ → L[[ℕ]].Sentenceω} (k) (h : BoundedFormulaω.iInf φs ∈ GenU r₁ r₂) :
    φs k ∈ GenU r₁ r₂ := h.iInf_comp k
theorem negiInf_comp_mem {φs : ℕ → L[[ℕ]].Sentenceω} (k)
    (h : (BoundedFormulaω.iInf φs).not ∈ GenU r₁ r₂) : (φs k).not ∈ GenU r₁ r₂ := h.negiInf_comp k
theorem iSup_comp_mem {φs : ℕ → L[[ℕ]].Sentenceω} (k) (h : BoundedFormulaω.iSup φs ∈ GenU r₁ r₂) :
    φs k ∈ GenU r₁ r₂ := h.iSup_comp k
theorem negiSup_comp_mem {φs : ℕ → L[[ℕ]].Sentenceω} (k)
    (h : (BoundedFormulaω.iSup φs).not ∈ GenU r₁ r₂) : (φs k).not ∈ GenU r₁ r₂ := h.negiSup_comp k
theorem all_inst_mem {φ : L[[ℕ]].BoundedFormulaω Empty 1} (c) (h : φ.all ∈ GenU r₁ r₂) :
    instConst c φ ∈ GenU r₁ r₂ := h.all_inst c
theorem negall_inst_mem {φ : L[[ℕ]].BoundedFormulaω Empty 1} (c) (h : φ.all.not ∈ GenU r₁ r₂) :
    (instConst c φ).not ∈ GenU r₁ r₂ := h.negall_inst c

/-! ## Countability of the seed -/

theorem countable_relations_each [Countable (Σ l, L.Relations l)] (l : ℕ) :
    Countable (L.Relations l) :=
  Function.Injective.countable (f := fun r => (⟨l, r⟩ : Σ l, L.Relations l))
    (fun _ _ h => by simpa only [Sigma.mk.injEq, heq_eq_eq, true_and] using h)

theorem seed_countable [Countable (Σ l, L.Relations l)] : (seed r₁ r₂).Countable := by
  refine Set.Countable.union (Set.Countable.union ?_ ?_) ?_
  · exact Set.countable_insert.mpr (Set.countable_singleton _)
  · exact Set.countable_range _
  · have : ∀ l, Countable (L.Relations l) := countable_relations_each
    have : {χ : L[[ℕ]].Sentenceω | ∃ (l : ℕ) (R : L.Relations l) (g : Fin l → ℕ), χ = relInst R g}
        = Set.range (fun p : Σ l, L.Relations l × (Fin l → ℕ) => relInst p.2.1 p.2.2) := by
      ext χ
      constructor
      · rintro ⟨l, R, g, rfl⟩; exact ⟨⟨l, R, g⟩, rfl⟩
      · rintro ⟨⟨l, R, g⟩, rfl⟩; exact ⟨l, R, g, rfl⟩
    rw [this]
    exact Set.countable_range _

/-! ## Countability of the generated universe (component-path encoding) -/

/-- One decomposition step, coded by `(tag, index)`. Matching on the tag first keeps the step
reducible on concrete members (the sentence discriminant is inspected only after the tag has
already selected the intended rule). -/
def uStep (p : L[[ℕ]].Sentenceω) (c : ℕ × ℕ) : Option L[[ℕ]].Sentenceω :=
  match c.1, p with
  | 0, .imp φ _ => some φ.not
  | 1, .imp _ ψ => some ψ
  | 2, .imp (.imp φ _) .falsum => some φ
  | 3, .imp (.imp _ ψ) .falsum => some ψ.not
  | 4, .iInf φs => some (φs c.2)
  | 5, .imp (.iInf φs) .falsum => some (φs c.2).not
  | 6, .iSup φs => some (φs c.2)
  | 7, .imp (.iSup φs) .falsum => some (φs c.2).not
  | 8, .all φ => some (instConst c.2 φ)
  | 9, .imp (.all φ) .falsum => some (instConst c.2 φ).not
  | _, _ => none

/-- Iterated steps along a list of codes. -/
def uPath (p : L[[ℕ]].Sentenceω) :
    List (ℕ × ℕ) → Option L[[ℕ]].Sentenceω
  | [] => some p
  | c :: l => (uStep p c).bind (uPath · l)

theorem uPath_append (p : L[[ℕ]].Sentenceω) (l₁ l₂ : List (ℕ × ℕ)) :
    uPath p (l₁ ++ l₂) = (uPath p l₁).bind (uPath · l₂) := by
  induction l₁ generalizing p with
  | nil => rfl
  | cons c l ih =>
    show (uStep p c).bind (uPath · (l ++ l₂))
      = ((uStep p c).bind (uPath · l)).bind (uPath · l₂)
    cases uStep p c with
    | none => rfl
    | some q => exact ih q

/-- A single coded step lands inside the reachability set. -/
theorem ReachFrom.of_uStep {S : Set L[[ℕ]].Sentenceω} {q p : L[[ℕ]].Sentenceω} {c : ℕ × ℕ}
    (hq : ReachFrom S q) (h : uStep q c = some p) : ReachFrom S p := by
  unfold uStep at h
  split at h
  · exact Option.some_injective _ h ▸ hq.imp_negleft
  · exact Option.some_injective _ h ▸ hq.imp_right
  · exact Option.some_injective _ h ▸ hq.negimp_left
  · exact Option.some_injective _ h ▸ hq.negimp_right
  · exact Option.some_injective _ h ▸ hq.iInf_comp _
  · exact Option.some_injective _ h ▸ hq.negiInf_comp _
  · exact Option.some_injective _ h ▸ hq.iSup_comp _
  · exact Option.some_injective _ h ▸ hq.negiSup_comp _
  · exact Option.some_injective _ h ▸ hq.all_inst _
  · exact Option.some_injective _ h ▸ hq.negall_inst _
  · exact absurd h (by simp only [reduceCtorEq, not_false_eq_true])

/-- **The path characterization**: `ReachFrom S` is exactly what is reachable from `S` by
finitely many coded steps. -/
theorem reachFrom_iff_path {S : Set L[[ℕ]].Sentenceω} {p : L[[ℕ]].Sentenceω} :
    ReachFrom S p ↔ ∃ s ∈ S, ∃ l : List (ℕ × ℕ), uPath s l = some p := by
  constructor
  · intro hp
    induction hp with
    | base h => exact ⟨_, h, [], rfl⟩
    | @imp_negleft φ ψ _ ih =>
      obtain ⟨s, hs, l, hl⟩ := ih
      exact ⟨s, hs, l ++ [(0, 0)], by rw [uPath_append, hl]; rfl⟩
    | @imp_right φ ψ _ ih =>
      obtain ⟨s, hs, l, hl⟩ := ih
      exact ⟨s, hs, l ++ [(1, 0)], by rw [uPath_append, hl]; rfl⟩
    | @negimp_left φ ψ _ ih =>
      obtain ⟨s, hs, l, hl⟩ := ih
      exact ⟨s, hs, l ++ [(2, 0)], by rw [uPath_append, hl]; rfl⟩
    | @negimp_right φ ψ _ ih =>
      obtain ⟨s, hs, l, hl⟩ := ih
      exact ⟨s, hs, l ++ [(3, 0)], by rw [uPath_append, hl]; rfl⟩
    | @iInf_comp φs k _ ih =>
      obtain ⟨s, hs, l, hl⟩ := ih
      exact ⟨s, hs, l ++ [(4, k)], by rw [uPath_append, hl]; rfl⟩
    | @negiInf_comp φs k _ ih =>
      obtain ⟨s, hs, l, hl⟩ := ih
      exact ⟨s, hs, l ++ [(5, k)], by rw [uPath_append, hl]; rfl⟩
    | @iSup_comp φs k _ ih =>
      obtain ⟨s, hs, l, hl⟩ := ih
      exact ⟨s, hs, l ++ [(6, k)], by rw [uPath_append, hl]; rfl⟩
    | @negiSup_comp φs k _ ih =>
      obtain ⟨s, hs, l, hl⟩ := ih
      exact ⟨s, hs, l ++ [(7, k)], by rw [uPath_append, hl]; rfl⟩
    | @all_inst φ c _ ih =>
      obtain ⟨s, hs, l, hl⟩ := ih
      exact ⟨s, hs, l ++ [(8, c)], by rw [uPath_append, hl]; rfl⟩
    | @negall_inst φ c _ ih =>
      obtain ⟨s, hs, l, hl⟩ := ih
      exact ⟨s, hs, l ++ [(9, c)], by rw [uPath_append, hl]; rfl⟩
  · rintro ⟨s, hs, l, hl⟩
    have hgen : ∀ (l : List (ℕ × ℕ)) (q : L[[ℕ]].Sentenceω),
        ReachFrom S q → uPath q l = some p → ReachFrom S p := by
      intro l
      induction l with
      | nil => exact fun q hq hl => Option.some_injective _ hl ▸ hq
      | cons c l ih =>
        intro q hq hl
        rw [show uPath q (c :: l) = (uStep q c).bind (uPath · l) from rfl] at hl
        cases hstep : uStep q c with
        | none => rw [hstep] at hl; exact absurd hl (by simp)
        | some r => rw [hstep] at hl; exact ih r (hq.of_uStep hstep) hl
    exact hgen l s (.base hs) hl

/-- **Countability of `U`**. -/
theorem genU_countable [Countable (Σ l, L.Relations l)] : (GenU r₁ r₂).Countable := by
  have hchar : GenU r₁ r₂
      = ⋃ s ∈ seed r₁ r₂, Option.some ⁻¹' Set.range (fun l : List (ℕ × ℕ) => uPath s l) := by
    ext p
    simp only [GenU, Set.mem_ofPred_eq, Set.mem_iUnion, Set.mem_preimage, Set.mem_range,
      exists_prop]
    exact reachFrom_iff_path
  rw [hchar]
  exact Set.Countable.biUnion seed_countable fun s _ =>
    (Set.countable_range _).preimage (Option.some_injective _)

/-! ## Finite constant support -/

theorem sentenceJConsts_all (φ : L[[ℕ]].BoundedFormulaω Empty 1) :
    sentenceJConsts (L' := L) (J := ℕ) φ.all = sentenceJConsts (L' := L) (J := ℕ) φ := rfl

theorem sentenceJConsts_instConst_subset (c : ℕ) (φ : L[[ℕ]].BoundedFormulaω Empty 1) :
    sentenceJConsts (L' := L) (J := ℕ) (instConst c φ)
      ⊆ sentenceJConsts (L' := L) (J := ℕ) φ.all ∪ {c} := by
  rw [instConst, sentenceJConsts_all]
  refine (sentenceJConsts_subst_constTerm (L' := L) φ.openBounds c).trans ?_
  rw [sentenceJConsts_openBounds]

theorem constTermS_jConsts (c : ℕ) :
    Term.jConsts (L' := L) (constTermS (L := L) c) ⊆ {c} := by
  intro k hk
  simp only [constTermS, Term.jConsts, Term.functionsIn, Set.iUnion_of_empty,
    Set.mem_insert_iff, Set.mem_empty_iff_false, or_false, Set.mem_ofPred_eq] at hk
  exact Set.mem_singleton_iff.mpr (Sum.inr.inj (eq_of_heq (Sigma.mk.inj_iff.mp hk).2))

/-- **Finite constant support**: assuming the roots have finite constant support, every member
of `U` does. -/
theorem genU_finite_support (hr₁ : (sentenceJConsts (L' := L) (J := ℕ) r₁).Finite)
    (hr₂ : (sentenceJConsts (L' := L) (J := ℕ) r₂).Finite) :
    ∀ p ∈ GenU r₁ r₂, (sentenceJConsts (L' := L) (J := ℕ) p).Finite := by
  intro p hp
  induction hp with
  | @base q hq =>
    rcases hq with (hq | ⟨⟨a, b⟩, rfl⟩) | ⟨l, R, g, rfl⟩
    · rcases hq with rfl | hq
      · exact hr₁
      · rw [Set.mem_singleton_iff] at hq; exact hq ▸ hr₂
    · refine Set.Finite.subset (Set.finite_singleton a |>.union (Set.finite_singleton b)) ?_
      intro k hk
      rcases hk with hk | hk
      · exact Or.inl (constTermS_jConsts a hk)
      · exact Or.inr (constTermS_jConsts b hk)
    · refine Set.Finite.subset (Set.finite_range g) ?_
      intro k hk
      obtain ⟨_, ⟨i, rfl⟩, hmem⟩ := hk
      exact ⟨i, (constTermS_jConsts (g i) hmem).symm ▸ rfl⟩
  | imp_negleft _ ih => rw [sentenceJConsts_not]; exact ih.subset (sentenceJConsts_imp_left _ _)
  | imp_right _ ih => exact ih.subset (sentenceJConsts_imp_right _ _)
  | negimp_left _ ih =>
    rw [sentenceJConsts_not] at ih
    exact ih.subset (sentenceJConsts_imp_left _ _)
  | negimp_right _ ih =>
    rw [sentenceJConsts_not] at ih ⊢
    exact ih.subset (sentenceJConsts_imp_right _ _)
  | iInf_comp k _ ih => exact ih.subset (sentenceJConsts_component_iInf _ k)
  | negiInf_comp k _ ih =>
    rw [sentenceJConsts_not] at ih ⊢
    exact ih.subset (sentenceJConsts_component_iInf _ k)
  | iSup_comp k _ ih => exact ih.subset (sentenceJConsts_component_iSup _ k)
  | negiSup_comp k _ ih =>
    rw [sentenceJConsts_not] at ih ⊢
    exact ih.subset (sentenceJConsts_component_iSup _ k)
  | all_inst c _ ih =>
    exact (ih.union (Set.finite_singleton c)).subset (sentenceJConsts_instConst_subset c _)
  | negall_inst c _ ih =>
    rw [sentenceJConsts_not] at ih ⊢
    exact (ih.union (Set.finite_singleton c)).subset (sentenceJConsts_instConst_subset c _)

/-! ## Minimality

`GenU` is the smallest set containing the seed and closed under the unary rules: the generic
induction principle for the generated universe. (The current paired construction carries its
side-membership bound as an explicit invariant instead of instantiating this principle, so
`genU_le` presently has no in-tree consumer; it is the library-level minimality statement.) -/
theorem genU_le {P : Set L[[ℕ]].Sentenceω} (hseed : seed r₁ r₂ ⊆ P)
    (himp_negleft : ∀ {φ ψ : L[[ℕ]].Sentenceω}, φ.imp ψ ∈ P → φ.not ∈ P)
    (himp_right : ∀ {φ ψ : L[[ℕ]].Sentenceω}, φ.imp ψ ∈ P → ψ ∈ P)
    (hnegimp_left : ∀ {φ ψ : L[[ℕ]].Sentenceω}, (φ.imp ψ).not ∈ P → φ ∈ P)
    (hnegimp_right : ∀ {φ ψ : L[[ℕ]].Sentenceω}, (φ.imp ψ).not ∈ P → ψ.not ∈ P)
    (hiInf : ∀ {φs : ℕ → L[[ℕ]].Sentenceω} (k), BoundedFormulaω.iInf φs ∈ P → φs k ∈ P)
    (hnegiInf : ∀ {φs : ℕ → L[[ℕ]].Sentenceω} (k),
      (BoundedFormulaω.iInf φs).not ∈ P → (φs k).not ∈ P)
    (hiSup : ∀ {φs : ℕ → L[[ℕ]].Sentenceω} (k), BoundedFormulaω.iSup φs ∈ P → φs k ∈ P)
    (hnegiSup : ∀ {φs : ℕ → L[[ℕ]].Sentenceω} (k),
      (BoundedFormulaω.iSup φs).not ∈ P → (φs k).not ∈ P)
    (hall : ∀ {φ : L[[ℕ]].BoundedFormulaω Empty 1} (c), φ.all ∈ P → instConst c φ ∈ P)
    (hnegall : ∀ {φ : L[[ℕ]].BoundedFormulaω Empty 1} (c),
      φ.all.not ∈ P → (instConst c φ).not ∈ P) :
    GenU r₁ r₂ ⊆ P := by
  intro p hp
  induction hp with
  | base h => exact hseed h
  | imp_negleft _ ih => exact himp_negleft ih
  | imp_right _ ih => exact himp_right ih
  | negimp_left _ ih => exact hnegimp_left ih
  | negimp_right _ ih => exact hnegimp_right ih
  | iInf_comp k _ ih => exact hiInf k ih
  | negiInf_comp k _ ih => exact hnegiInf k ih
  | iSup_comp k _ ih => exact hiSup k ih
  | negiSup_comp k _ ih => exact hnegiSup k ih
  | all_inst c _ ih => exact hall c ih
  | negall_inst c _ ih => exact hnegall c ih

end FirstOrder.Language

end

end _Consolidated_013

-- Source: InfinitaryLogic.Methods.Henkin.CountableCompletion.ConsistencyPropertyEqOn
section _Consolidated_014

/-!
# The fragment-relative consistency property and Henkin completion (issue #8 tranche 2, commit 2)

`ConsistencyPropertyEqOn U`: a family of `U`-bounded sentence sets closed under the `C0`–`C4`
decompositions, the **atomic** equality/relation congruence fields specialized to constant
indices (`constEq`/`relInst` — the relational-core term model consumes nothing more; arbitrary
closed terms convert to constants at the term-model boundary via `exists_eq_constTerm`), and
the two **minimal** quantifier fields (universal instantiation + a fresh witness for a negated
universal — the negated-universal field *is* the existential witness rule; the forward
constructor-level truth lemma needs no separate existential rule).

`HenkinComplete U S`: the truth-lemma-facing completion predicate — the same closure, but
stated on `S` itself (targets are *in* `S`, not "consistently addable"). The fair enumeration
(commit 3) produces an `S* ⊇ S₀` with `HenkinComplete U S*`.

Deliberately absent (per the audit, §5–§6b): no `extension`, no `chain_closure` (Finding 1),
no general `C6` (a countable `U` cannot close under arbitrary substitution templates), and **no
finiteness** — finiteness belongs to the inseparable-pair instance (commit 4).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

variable {L : Language.{0, 0}}

/-! ## The fragment-relative consistency property -/

/-- **`ConsistencyPropertyEqOn U`**: a `U`-bounded consistency family with atomic equality /
relation congruence and minimal quantifier fields. -/
structure ConsistencyPropertyEqOn (U : Set L[[ℕ]].Sentenceω) where
  /-- The family of consistent sets. -/
  sets : Set (Set L[[ℕ]].Sentenceω)
  /-- Every consistent set lives in the enumeration universe `U`. -/
  subset_U : ∀ S ∈ sets, S ⊆ U
  /-- (C0a) No consistent set contains `⊥`. -/
  C0_no_falsum : ∀ S ∈ sets, (BoundedFormulaω.falsum : L[[ℕ]].Sentenceω) ∉ S
  /-- (C0b) No consistent set contains a sentence and its negation. -/
  C0_no_contradiction : ∀ S ∈ sets, ∀ φ : L[[ℕ]].Sentenceω, ¬(φ ∈ S ∧ φ.not ∈ S)
  /-- (C1) Implication. -/
  C1_imp : ∀ S ∈ sets, ∀ φ ψ : L[[ℕ]].Sentenceω,
    φ.imp ψ ∈ S → S ∪ {φ.not} ∈ sets ∨ S ∪ {ψ} ∈ sets
  /-- (C1') Negated implication. -/
  C1_neg_imp : ∀ S ∈ sets, ∀ φ ψ : L[[ℕ]].Sentenceω,
    (φ.imp ψ).not ∈ S → S ∪ {φ} ∈ sets ∧ S ∪ {ψ.not} ∈ sets
  /-- (C2) Double negation. -/
  C2_not_not : ∀ S ∈ sets, ∀ φ : L[[ℕ]].Sentenceω, φ.not.not ∈ S → S ∪ {φ} ∈ sets
  /-- (C3) Countable conjunction. -/
  C3_iInf : ∀ S ∈ sets, ∀ φs : ℕ → L[[ℕ]].Sentenceω,
    BoundedFormulaω.iInf φs ∈ S → ∀ k, S ∪ {φs k} ∈ sets
  /-- (C3') Negated conjunction. -/
  C3_neg_iInf : ∀ S ∈ sets, ∀ φs : ℕ → L[[ℕ]].Sentenceω,
    (BoundedFormulaω.iInf φs).not ∈ S → ∃ k, S ∪ {(φs k).not} ∈ sets
  /-- (C4) Countable disjunction. -/
  C4_iSup : ∀ S ∈ sets, ∀ φs : ℕ → L[[ℕ]].Sentenceω,
    BoundedFormulaω.iSup φs ∈ S → ∃ k, S ∪ {φs k} ∈ sets
  /-- (C4') Negated disjunction. -/
  C4_neg_iSup : ∀ S ∈ sets, ∀ φs : ℕ → L[[ℕ]].Sentenceω,
    (BoundedFormulaω.iSup φs).not ∈ S → ∀ k, S ∪ {(φs k).not} ∈ sets
  /-- **Atomic equality reflexivity** (constant indices). -/
  eq_refl : ∀ S ∈ sets, ∀ c : ℕ, S ∪ {constEq c c} ∈ sets
  /-- **Atomic equality symmetry** (constant indices). -/
  eq_symm : ∀ S ∈ sets, ∀ a b : ℕ, constEq a b ∈ S → S ∪ {constEq b a} ∈ sets
  /-- **Atomic equality transitivity** (constant indices). -/
  eq_trans : ∀ S ∈ sets, ∀ a b d : ℕ,
    constEq a b ∈ S → constEq b d ∈ S → S ∪ {constEq a d} ∈ sets
  /-- **Atomic relation congruence** (one-coordinate replacement). -/
  rel_congr : ∀ S ∈ sets, ∀ (l : ℕ) (R : L.Relations l) (g : Fin l → ℕ) (i : Fin l) (b : ℕ),
    relInst R g ∈ S → constEq (g i) b ∈ S → S ∪ {relInst R (Function.update g i b)} ∈ sets
  /-- **Universal instantiation** (fresh-witness-free): a universal admits every constant
  instance. -/
  all_inst : ∀ S ∈ sets, ∀ φ : L[[ℕ]].BoundedFormulaω Empty 1,
    φ.all ∈ S → ∀ c : ℕ, S ∪ {instConst c φ} ∈ sets
  /-- **Negated-universal witness** (the sole existential rule). -/
  neg_all_witness : ∀ S ∈ sets, ∀ φ : L[[ℕ]].BoundedFormulaω Empty 1,
    φ.all.not ∈ S → ∃ c : ℕ, S ∪ {(instConst c φ).not} ∈ sets

/-! ## The Henkin completion predicate -/

/-- **`HenkinComplete U S`**: the truth-lemma-facing completion — the same closure as
`ConsistencyPropertyEqOn` but with every target *present in* `S`. -/
structure HenkinComplete (U : Set L[[ℕ]].Sentenceω) (S : Set L[[ℕ]].Sentenceω) : Prop where
  subset_U : S ⊆ U
  no_falsum : (BoundedFormulaω.falsum : L[[ℕ]].Sentenceω) ∉ S
  no_contradiction : ∀ φ : L[[ℕ]].Sentenceω, ¬(φ ∈ S ∧ φ.not ∈ S)
  imp : ∀ φ ψ : L[[ℕ]].Sentenceω, φ.imp ψ ∈ S → φ.not ∈ S ∨ ψ ∈ S
  neg_imp : ∀ φ ψ : L[[ℕ]].Sentenceω, (φ.imp ψ).not ∈ S → φ ∈ S ∧ ψ.not ∈ S
  not_not : ∀ φ : L[[ℕ]].Sentenceω, φ.not.not ∈ S → φ ∈ S
  iInf : ∀ φs : ℕ → L[[ℕ]].Sentenceω, BoundedFormulaω.iInf φs ∈ S → ∀ k, φs k ∈ S
  neg_iInf : ∀ φs : ℕ → L[[ℕ]].Sentenceω, (BoundedFormulaω.iInf φs).not ∈ S → ∃ k, (φs k).not ∈ S
  iSup : ∀ φs : ℕ → L[[ℕ]].Sentenceω, BoundedFormulaω.iSup φs ∈ S → ∃ k, φs k ∈ S
  neg_iSup : ∀ φs : ℕ → L[[ℕ]].Sentenceω, (BoundedFormulaω.iSup φs).not ∈ S → ∀ k, (φs k).not ∈ S
  eq_refl : ∀ c : ℕ, constEq c c ∈ S
  eq_symm : ∀ a b : ℕ, constEq a b ∈ S → constEq b a ∈ S
  eq_trans : ∀ a b d : ℕ, constEq a b ∈ S → constEq b d ∈ S → constEq a d ∈ S
  rel_congr : ∀ (l : ℕ) (R : L.Relations l) (g : Fin l → ℕ) (i : Fin l) (b : ℕ),
    relInst R g ∈ S → constEq (g i) b ∈ S → relInst R (Function.update g i b) ∈ S
  all_inst : ∀ φ : L[[ℕ]].BoundedFormulaω Empty 1, φ.all ∈ S → ∀ c : ℕ, instConst c φ ∈ S
  neg_all_witness : ∀ φ : L[[ℕ]].BoundedFormulaω Empty 1,
    φ.all.not ∈ S → ∃ c : ℕ, (instConst c φ).not ∈ S

end FirstOrder.Language

end

end _Consolidated_014
