/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import Mathlib.Logic.Embedding.Basic
public import Mathlib.Logic.Encodable.Basic
public import Mathlib.ModelTheory.Semantics
public import Mathlib.ModelTheory.Syntax
public import Mathlib.SetTheory.Ordinal.Family

/-!
# `PalomarProof.Infinitary.All`

Consolidated from 5 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: PalomarProof.Infinitary.IndexCoding
section _Consolidated_001

/-!
# Index codings

An `IndexCoding ι κ` is an injection `encode : ι → κ` together with a decoder that is a left
inverse on encoded values (mirroring `Encodable`, the codomain-`ℕ` special case). Codings are
how an `ι`-indexed infinitary connective is expressed at a larger carrier `κ`, and how
infinitary formulas are transported between carriers (`Infinitary/Reindex.lean`).

## Main definitions

- `IndexCoding.id`, `IndexCoding.trans`: identity and forward composition, with `id_trans`,
  `trans_id`, `trans_assoc`.
- `IndexCoding.sumInl`, `IndexCoding.sumInr`: the canonical codings into a sum.
- `IndexCoding.ofEncodable` / `ofEncodableWith`: the coding of an encodable type into `ℕ`,
  by instance search or from an explicitly given `Encodable` value; no choice is involved.
- `IndexCoding.ofEquiv`: the coding induced by an equivalence; its `decode` is total.
- `IndexCoding.pad`: total extension of an `ι`-indexed family to a `κ`-indexed one, sending
  undecodable indices to a default. The laws `pad_trans` and `comp_pad` centralize all
  decoder analysis; consumers chain and commute pads through them.
- `IndexCoding.toEmbedding`: the underlying embedding (`decode_encode` forces injectivity).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe uι uκ uμ uν

namespace FirstOrder

variable {ι : Type uι} {κ : Type uκ} {μ : Type uμ} {ν : Type uν}

/-- A coding of the index type `ι` into `κ`: an injection `encode` together with a decoder
that is a left inverse on encoded values. Values outside the range of `encode` may decode to
`none` or to duplicate source branches; the padding semantics only ever relies on
`decode_encode`. -/
structure IndexCoding (ι : Type uι) (κ : Type uκ) where
  /-- The injection. -/
  encode : ι → κ
  /-- The decoder, a left inverse on encoded values. -/
  decode : κ → Option ι
  /-- Decoding recovers every encoded index. -/
  decode_encode : ∀ i, decode (encode i) = some i

namespace IndexCoding

/-- Two codings with the same `encode` and `decode` are equal; the coherence proof is
irrelevant. -/
@[ext]
theorem ext {c₁ c₂ : IndexCoding ι κ} (he : c₁.encode = c₂.encode)
    (hd : c₁.decode = c₂.decode) : c₁ = c₂ := by
  cases c₁
  cases c₂
  cases he
  cases hd
  rfl

/-- `encode` is injective: `decode_encode` already provides a retraction. -/
theorem encode_injective (c : IndexCoding ι κ) : Function.Injective c.encode := fun i j h ↦
  Option.some_injective ι (by rw [← c.decode_encode i, h, c.decode_encode])

/-- The underlying embedding of a coding. -/
def toEmbedding (c : IndexCoding ι κ) : ι ↪ κ :=
  ⟨c.encode, c.encode_injective⟩

/-- The identity coding. -/
protected def id (ι : Type uι) : IndexCoding ι ι :=
  ⟨fun i ↦ i, some, fun _ ↦ rfl⟩

/-- Forward composition of codings, in the `Equiv.trans` argument order: first `c₁ : ι → κ`,
then `c₂ : κ → μ`. -/
def trans (c₁ : IndexCoding ι κ) (c₂ : IndexCoding κ μ) : IndexCoding ι μ where
  encode := c₂.encode ∘ c₁.encode
  decode m := (c₂.decode m).bind c₁.decode
  decode_encode i := by simp [Function.comp, c₂.decode_encode, c₁.decode_encode]

@[simp]
theorem id_trans (c : IndexCoding ι κ) : (IndexCoding.id ι).trans c = c := by
  refine ext rfl (funext fun k ↦ ?_)
  simp only [trans, IndexCoding.id]
  rcases c.decode k with _ | i <;> rfl

@[simp]
theorem trans_id (c : IndexCoding ι κ) : c.trans (IndexCoding.id κ) = c :=
  rfl

theorem trans_assoc (c₁ : IndexCoding ι κ) (c₂ : IndexCoding κ μ) (c₃ : IndexCoding μ ν) :
    (c₁.trans c₂).trans c₃ = c₁.trans (c₂.trans c₃) := by
  refine ext rfl (funext fun m ↦ ?_)
  simp only [trans]
  rcases c₃.decode m with _ | k <;> rfl

/-- The canonical coding of the left summand into a sum. -/
def sumInl (ι : Type uι) (κ : Type uκ) : IndexCoding ι (ι ⊕ κ) :=
  ⟨Sum.inl, Sum.getLeft?, fun _ ↦ rfl⟩

/-- The canonical coding of the right summand into a sum. -/
def sumInr (ι : Type uι) (κ : Type uκ) : IndexCoding κ (ι ⊕ κ) :=
  ⟨Sum.inr, Sum.getRight?, fun _ ↦ rfl⟩

/-- Explicit-data variant of `ofEncodable`: build the coding from a *given* encoding value
rather than by instance search. Code that stores a particular `Encodable` as data (e.g. a
coded-family presentation that must not consult ambient instances) uses this, so the compiler
enforces that the resulting syntax depends on the stored encoding. -/
def ofEncodableWith (e : Encodable ι) : IndexCoding ι ℕ :=
  letI := e
  ⟨Encodable.encode, Encodable.decode, Encodable.encodek⟩

/-- The canonical coding of an encodable type into `ℕ`. No choice is involved; a `Countable`
carrier can be upgraded noncomputably via `Encodable.ofCountable` at the call site. -/
def ofEncodable (ι : Type uι) [Encodable ι] : IndexCoding ι ℕ :=
  ofEncodableWith inferInstance

/-- The coding induced by an equivalence of carriers. Its `decode` is total, so reindexing
along it introduces no padding: this is the case of genuine syntactic transport (in
particular the `ULift` universe adjustment), as opposed to an arbitrary coding, which
preserves semantics but pads. -/
def ofEquiv (e : ι ≃ κ) : IndexCoding ι κ :=
  ⟨e, fun k ↦ some (e.symm k), fun i ↦ by simp⟩

@[simp]
theorem ofEquiv_refl : ofEquiv (Equiv.refl ι) = IndexCoding.id ι := by
  refine ext rfl (funext fun i ↦ ?_)
  simp [ofEquiv, IndexCoding.id]

/-- `ofEquiv` turns equivalence composition into coding composition. -/
theorem ofEquiv_trans (e₁ : ι ≃ κ) (e₂ : κ ≃ μ) :
    ofEquiv (e₁.trans e₂) = (ofEquiv e₁).trans (ofEquiv e₂) := by
  refine ext rfl (funext fun m ↦ ?_)
  simp [ofEquiv, trans]

/-- The two codings of an equivalence compose to the identity coding. -/
@[simp]
theorem ofEquiv_trans_ofEquiv_symm (e : ι ≃ κ) :
    (ofEquiv e).trans (ofEquiv e.symm) = IndexCoding.id ι := by
  rw [← ofEquiv_trans, Equiv.self_trans_symm, ofEquiv_refl]

/-- Total extension of a family along a coding: decoded indices select a branch, undecodable
ones get the default. -/
def pad {β : Sort*} (c : IndexCoding ι κ) (default : β) (f : ι → β) : κ → β :=
  fun k ↦ (c.decode k).elim default f

@[simp]
theorem pad_encode {β : Sort*} (c : IndexCoding ι κ) (default : β) (f : ι → β) (i : ι) :
    c.pad default f (c.encode i) = f i := by
  rw [pad, c.decode_encode]; rfl

theorem pad_of_decode_none {β : Sort*} (c : IndexCoding ι κ) {default : β} {f : ι → β} {k : κ}
    (h : c.decode k = none) : c.pad default f k = default := by
  rw [pad, h]; rfl

theorem pad_of_decode_some {β : Sort*} (c : IndexCoding ι κ) {default : β} {f : ι → β} {k : κ}
    {i : ι} (h : c.decode k = some i) : c.pad default f k = f i := by
  rw [pad, h]; rfl

@[simp]
theorem id_pad {β : Sort*} (default : β) (f : ι → β) : (IndexCoding.id ι).pad default f = f :=
  rfl

/-- Padding along a composite coding is iterated padding: the decode analysis for a chain of
codings happens HERE, once, not at every consumer. -/
theorem pad_trans {β : Sort*} (c₁ : IndexCoding ι κ) (c₂ : IndexCoding κ μ) (default : β)
    (f : ι → β) : (c₁.trans c₂).pad default f = c₂.pad default (c₁.pad default f) := by
  funext m
  simp only [pad, trans]
  rcases c₂.decode m with _ | k <;> rfl

/-- Mapping commutes with padding: the other half of the transport-coherence engine. -/
theorem comp_pad {β γ : Sort*} (c : IndexCoding ι κ) (g : β → γ) (default : β) (f : ι → β) :
    g ∘ c.pad default f = c.pad (g default) (g ∘ f) := by
  funext k
  simp only [Function.comp_apply, pad]
  rcases c.decode k with _ | i <;> rfl

end IndexCoding

end FirstOrder

end

end _Consolidated_001

-- Source: PalomarProof.Infinitary.Syntax
section _Consolidated_002

/-!
# Infinitary first-order formulas

This file defines the syntax of `L_{∞ω}`: first-order formulas with conjunctions and
disjunctions indexed by a *fixed branching carrier* `ι`, one per formula. `L_{ω₁ω}` is the
definitional specialization `ι := ℕ`.

## Design

The infinitary constructors `iSup`/`iInf` branch over the single type parameter `ι` rather than
quantifying over a fresh index type at every node. Consequences:

- `BoundedFormulaInf L ι α n : Type (max u v u' uι)` — the syntax lives in the `max` of its
  parameters' universes, with no `+ 1` bump. In particular
  `BoundedFormulaω L α n := BoundedFormulaInf L ℕ α n` has exactly the universe
  `Type (max u v u')` of the finitary `BoundedFormula`.
- An `ι`-indexed conjunction at a larger carrier `κ`, and transport of whole formulas
  between carriers, are expressed through codings — see `Infinitary/Reindex.lean`. In
  particular, Karp's theorem, the consumer that forces arbitrary index types, needs only the
  single carrier `M ⊕ N`.

## Main definitions

- `FirstOrder.Language.BoundedFormulaInf`: infinitary formulas with carrier `ι`, free variables
  in `α`, and `n` free *bound-variable* slots.
- `FirstOrder.Language.BoundedFormulaω`: the `ι := ℕ` specialization (an `abbrev`, so all
  `BoundedFormulaInf` API applies definitionally).
- Derived connectives and quantifier closures (`not`, `⊤`/`⊥`, `ex`, `alls`, `exs`), and the
  carrier-generic finitary embedding `BoundedFormula.toInf`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v u' uι w

namespace FirstOrder

namespace Language

variable (L : Language.{u, v})

/-- An infinitary bounded formula of `L_{∞ω}`, with infinitary conjunctions and disjunctions
branching over the fixed carrier `ι`, free variables indexed by `α`, and `n` additional bound
variables available. -/
inductive BoundedFormulaInf (ι : Type uι) (α : Type u') : ℕ → Type (max u v u' uι) where
  /-- The false formula. -/
  | falsum {n} : BoundedFormulaInf ι α n
  /-- Equality of two terms. -/
  | equal {n} (t₁ t₂ : L.Term (α ⊕ Fin n)) : BoundedFormulaInf ι α n
  /-- A relation symbol applied to terms. -/
  | rel {n l : ℕ} (R : L.Relations l) (ts : Fin l → L.Term (α ⊕ Fin n)) :
      BoundedFormulaInf ι α n
  /-- Implication. -/
  | imp {n} (φ ψ : BoundedFormulaInf ι α n) : BoundedFormulaInf ι α n
  /-- Universal quantification over the last bound variable. -/
  | all {n} (φ : BoundedFormulaInf ι α (n + 1)) : BoundedFormulaInf ι α n
  /-- Infinitary disjunction over the carrier. -/
  | iSup {n} (φs : ι → BoundedFormulaInf ι α n) : BoundedFormulaInf ι α n
  /-- Infinitary conjunction over the carrier. -/
  | iInf {n} (φs : ι → BoundedFormulaInf ι α n) : BoundedFormulaInf ι α n

/-- A bounded formula of `L_{ω₁ω}`: the definitional `ι := ℕ` specialization of
`BoundedFormulaInf`. Its universe is exactly that of the finitary `BoundedFormula`. -/
abbrev BoundedFormulaω (α : Type u') (n : ℕ) := L.BoundedFormulaInf ℕ α n

/-- An `L_{∞ω}` formula: a bounded formula with no free bound variables. -/
abbrev FormulaInf (ι : Type uι) (α : Type u') := L.BoundedFormulaInf ι α 0

/-- An `L_{∞ω}` sentence: a formula with no free variables at all. -/
abbrev SentenceInf (ι : Type uι) := L.FormulaInf ι Empty

/-- An `L_{ω₁ω}` formula.

Routed through `BoundedFormulaω` rather than stated as `FormulaInf ℕ α`, though the two are the
same type. Dot-notation resolution walks an abbreviation chain one unfolding at a time, trying
each head constant's namespace in turn, so this routing keeps declarations in a downstream
`BoundedFormulaω` namespace reachable as `φ.op` on an `L_{ω₁ω}` formula while the generic
`BoundedFormulaInf` namespace stays reachable at the end of the chain. -/
abbrev Formulaω (α : Type u') := L.BoundedFormulaω α 0

/-- An `L_{ω₁ω}` sentence. Routed through `Formulaω` for the reason given there. -/
abbrev Sentenceω := L.Formulaω Empty

variable {L} {ι : Type uι} {α : Type u'} {n : ℕ}

namespace BoundedFormulaInf

/-- The negation of an infinitary formula. -/
@[match_pattern]
protected def not (φ : L.BoundedFormulaInf ι α n) : L.BoundedFormulaInf ι α n :=
  φ.imp .falsum

/-- The true formula. -/
protected def verum : L.BoundedFormulaInf ι α n :=
  BoundedFormulaInf.not .falsum

instance : Bot (L.BoundedFormulaInf ι α n) :=
  ⟨.falsum⟩

instance : Top (L.BoundedFormulaInf ι α n) :=
  ⟨BoundedFormulaInf.verum⟩

instance : Inhabited (L.BoundedFormulaInf ι α n) :=
  ⟨⊥⟩

/-- Existential quantification over the last bound variable. -/
@[match_pattern]
protected def ex (φ : L.BoundedFormulaInf ι α (n + 1)) : L.BoundedFormulaInf ι α n :=
  φ.not.all.not

/-- Places universal quantifiers on all in-scope bound variables of an infinitary bounded
formula (mirrors the finitary `BoundedFormula.alls`). -/
def alls : ∀ {n}, L.BoundedFormulaInf ι α n → L.FormulaInf ι α
  | 0, φ => φ
  | _ + 1, φ => φ.all.alls

/-- Places existential quantifiers on all in-scope bound variables of an infinitary bounded
formula (mirrors the finitary `BoundedFormula.exs`). -/
def exs : ∀ {n}, L.BoundedFormulaInf ι α n → L.FormulaInf ι α
  | 0, φ => φ
  | _ + 1, φ => φ.ex.exs

end BoundedFormulaInf

namespace BoundedFormula

/-- The embedding of finitary bounded formulas into the infinitary syntax. Since finitary
formulas have no infinitary nodes, the target carrier is arbitrary: there is one embedding for
all carriers and universes, rather than an embedding into `L_{ω₁ω}` followed by a lift. -/
def toInf : ∀ {n}, L.BoundedFormula α n → L.BoundedFormulaInf ι α n
  | _, .falsum => .falsum
  | _, .equal t₁ t₂ => .equal t₁ t₂
  | _, .rel R ts => .rel R ts
  | _, .imp φ ψ => (toInf φ).imp (toInf ψ)
  | _, .all φ => (toInf φ).all

/-- The embedding of finitary bounded formulas into `L_{ω₁ω}`. -/
abbrev toOmega (φ : L.BoundedFormula α n) : L.BoundedFormulaω α n :=
  toInf φ

end BoundedFormula

end Language

end FirstOrder

end

end _Consolidated_002

-- Source: PalomarProof.Infinitary.Semantics
section _Consolidated_003

/-!
# Semantics of infinitary first-order formulas

This file defines realization of `L_{∞ω}` formulas in a structure, with simp lemmas for every
constructor and derived connective. Because the branching carrier is a type parameter, each
realization lemma is a single statement generic in the carrier and its universe — there is no
separate `L_{ω₁ω}` semantics, and no universe-specialized lemma set.

## Main definitions

- `FirstOrder.Language.BoundedFormulaInf.Realize`: realization with free-variable and
  bound-variable valuations.
- `FirstOrder.Language.FormulaInf.Realize`, `FirstOrder.Language.SentenceInf.Realize`.

## Main statements

- One `@[simp]` realization lemma per constructor and derived connective, each a single
  statement generic in the carrier and its universe (`realize_iInf`, `realize_alls`, …).
- `BoundedFormula.realize_toInf`: the carrier-generic finitary embedding preserves
  realization.

Realization of the coded connectives and of carrier transport is in
`Infinitary/Reindex.lean`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v u' uι w

namespace FirstOrder

namespace Language

variable {L : Language.{u, v}} {ι : Type uι} {α : Type u'} {n : ℕ}

namespace BoundedFormulaInf

/-- Realization of an infinitary bounded formula in a structure, given valuations of the free
and bound variables. One recursion serves every carrier. -/
def Realize {M : Type w} [L.Structure M] :
    ∀ {n}, L.BoundedFormulaInf ι α n → (α → M) → (Fin n → M) → Prop
  | _, .falsum, _, _ => False
  | _, .equal t₁ t₂, v, xs => t₁.realize (Sum.elim v xs) = t₂.realize (Sum.elim v xs)
  | _, .rel R ts, v, xs => Structure.RelMap R fun i ↦ (ts i).realize (Sum.elim v xs)
  | _, .imp φ ψ, v, xs => Realize φ v xs → Realize ψ v xs
  | _, .all φ, v, xs => ∀ y : M, Realize φ v (Fin.snoc xs y)
  | _, .iSup φs, v, xs => ∃ i, Realize (φs i) v xs
  | _, .iInf φs, v, xs => ∀ i, Realize (φs i) v xs

variable {M : Type w} [L.Structure M] {v : α → M} {xs : Fin n → M}

@[simp]
theorem realize_falsum : (falsum : L.BoundedFormulaInf ι α n).Realize v xs ↔ False :=
  Iff.rfl

@[simp]
theorem realize_equal {t₁ t₂ : L.Term (α ⊕ Fin n)} :
    (equal t₁ t₂ : L.BoundedFormulaInf ι α n).Realize v xs ↔
      t₁.realize (Sum.elim v xs) = t₂.realize (Sum.elim v xs) :=
  Iff.rfl

@[simp]
theorem realize_rel {l : ℕ} {R : L.Relations l} {ts : Fin l → L.Term (α ⊕ Fin n)} :
    (rel R ts : L.BoundedFormulaInf ι α n).Realize v xs ↔
      Structure.RelMap R fun i ↦ (ts i).realize (Sum.elim v xs) :=
  Iff.rfl

@[simp]
theorem realize_imp {φ ψ : L.BoundedFormulaInf ι α n} :
    (φ.imp ψ).Realize v xs ↔ φ.Realize v xs → ψ.Realize v xs :=
  Iff.rfl

@[simp]
theorem realize_all {φ : L.BoundedFormulaInf ι α (n + 1)} :
    φ.all.Realize v xs ↔ ∀ y : M, φ.Realize v (Fin.snoc xs y) :=
  Iff.rfl

/-- Realization of an infinitary disjunction: one equation, generic in the carrier and its
universe. -/
@[simp]
theorem realize_iSup {φs : ι → L.BoundedFormulaInf ι α n} :
    (iSup φs).Realize v xs ↔ ∃ i, (φs i).Realize v xs :=
  Iff.rfl

/-- Realization of an infinitary conjunction: one equation, generic in the carrier and its
universe. -/
@[simp]
theorem realize_iInf {φs : ι → L.BoundedFormulaInf ι α n} :
    (iInf φs).Realize v xs ↔ ∀ i, (φs i).Realize v xs :=
  Iff.rfl

@[simp]
theorem realize_not {φ : L.BoundedFormulaInf ι α n} :
    φ.not.Realize v xs ↔ ¬φ.Realize v xs :=
  Iff.rfl

@[simp]
theorem realize_top : (⊤ : L.BoundedFormulaInf ι α n).Realize v xs ↔ True := by
  simp [Top.top, BoundedFormulaInf.verum, BoundedFormulaInf.not, Realize]

@[simp]
theorem realize_bot : (⊥ : L.BoundedFormulaInf ι α n).Realize v xs ↔ False :=
  Iff.rfl

@[simp]
theorem realize_ex {φ : L.BoundedFormulaInf ι α (n + 1)} :
    φ.ex.Realize v xs ↔ ∃ y : M, φ.Realize v (Fin.snoc xs y) := by
  simp only [BoundedFormulaInf.ex, realize_not, realize_all, not_forall, not_not]

end BoundedFormulaInf

namespace BoundedFormula

/-- The finitary embedding preserves realization, at every carrier. -/
@[simp]
theorem realize_toInf {M : Type w} [L.Structure M] :
    ∀ {n} (φ : L.BoundedFormula α n) (v : α → M) (xs : Fin n → M),
      (toInf (ι := ι) φ).Realize v xs ↔ φ.Realize v xs := by
  intro n φ
  induction φ with
  | falsum | equal | rel => intro v xs; exact Iff.rfl
  | imp φ ψ ihφ ihψ =>
    intro v xs
    simpa only [toInf, BoundedFormulaInf.realize_imp, BoundedFormula.realize_imp] using
      imp_congr (ihφ v xs) (ihψ v xs)
  | all φ ih =>
    intro v xs
    simpa only [toInf, BoundedFormulaInf.realize_all, BoundedFormula.realize_all] using
      forall_congr' fun y ↦ ih v (Fin.snoc xs y)

end BoundedFormula

/-- Realization of an `L_{∞ω}` formula (no free bound variables). -/
def FormulaInf.Realize {M : Type w} [L.Structure M] (φ : L.FormulaInf ι α) (v : α → M) : Prop :=
  BoundedFormulaInf.Realize φ v default

section AllsExs

variable {M : Type w} [L.Structure M]

@[simp]
theorem BoundedFormulaInf.realize_alls {φ : L.BoundedFormulaInf ι α n} {v : α → M} :
    φ.alls.Realize v ↔ ∀ xs : Fin n → M, φ.Realize v xs := by
  induction n with
  | zero => exact Unique.forall_iff.symm
  | succ n ih =>
    simp only [BoundedFormulaInf.alls, ih, BoundedFormulaInf.realize_all]
    exact ⟨fun h xs => Fin.snoc_init_self xs ▸ h _ _, fun h xs x => h (Fin.snoc xs x)⟩

@[simp]
theorem BoundedFormulaInf.realize_exs {φ : L.BoundedFormulaInf ι α n} {v : α → M} :
    φ.exs.Realize v ↔ ∃ xs : Fin n → M, φ.Realize v xs := by
  induction n with
  | zero => exact Unique.exists_iff.symm
  | succ n ih =>
    simp only [BoundedFormulaInf.exs, ih, BoundedFormulaInf.realize_ex]
    constructor
    · rintro ⟨xs, x, h⟩; exact ⟨_, h⟩
    · rintro ⟨xs, h⟩
      exact ⟨Fin.init xs, xs (Fin.last n), by rwa [Fin.snoc_init_self]⟩

end AllsExs

/-- Realization of an `L_{∞ω}` sentence in a structure. -/
def SentenceInf.Realize (φ : L.SentenceInf ι) (M : Type w) [L.Structure M] : Prop :=
  FormulaInf.Realize (M := M) φ Empty.elim

end Language

end FirstOrder

end

end _Consolidated_003

-- Source: PalomarProof.Infinitary.Reindex
section _Consolidated_004

/-!
# Carrier transport for infinitary formulas

Infinitary formulas fix one branching carrier per formula (`Infinitary/Syntax.lean`); this
file provides the transport layer between carriers, along `IndexCoding`s:

- `BoundedFormulaInf.iInfAlong`, `iSupAlong`: an `ι`-indexed conjunction/disjunction at a
  larger carrier `κ`, padding undecodable branches with `⊤`/`⊥` — semantically neutral
  (`realize_iInfAlong`, `realize_iSupAlong`).
- `BoundedFormulaInf.reindex`: whole-formula transport, functorial (`reindex_id`,
  `reindex_trans` — proved from the generic pad laws with no decoder analysis) and
  semantics-preserving (`realize_reindex`). Equivalence codings give genuine syntactic
  transport with an exact round trip (`reindexEquiv`); reindexing fixes the image of the
  finitary embedding (`reindex_toInf`), replacing the embedding triangle of a two-inductive
  design.
- `BoundedFormulaInf.toOmega`: recoding an encodable-carrier formula into `L_{ω₁ω}`.

Karp's theorem is the motivating consumer: its `M`-indexed and `N`-indexed separating
conjunctions are `iInfAlong` at the two sum codings into the single carrier `M ⊕ N`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v u' uι uκ uμ w

namespace FirstOrder

namespace Language

variable {L : Language.{u, v}} {ι : Type uι} {κ : Type uκ} {μ : Type uμ} {α : Type u'} {n : ℕ}

namespace BoundedFormulaInf

/-- An `ι`-indexed infinitary conjunction at carrier `κ`, along a coding: decoded indices
select their conjunct, undecodable ones are padded with `⊤`. -/
def iInfAlong (c : IndexCoding ι κ) (φs : ι → L.BoundedFormulaInf κ α n) :
    L.BoundedFormulaInf κ α n :=
  .iInf (c.pad ⊤ φs)

/-- An `ι`-indexed infinitary disjunction at carrier `κ`, along a coding: decoded indices
select their disjunct, undecodable ones are padded with `⊥`. -/
def iSupAlong (c : IndexCoding ι κ) (φs : ι → L.BoundedFormulaInf κ α n) :
    L.BoundedFormulaInf κ α n :=
  .iSup (c.pad ⊥ φs)

/-- Transport a formula along a coding of its carrier. Together with `reindex_id` and
`reindex_trans` this makes carrier transport functorial; `realize_reindex` (in
`Infinitary/Semantics.lean`) shows it is semantics-preserving. -/
def reindex (c : IndexCoding ι κ) : ∀ {n}, L.BoundedFormulaInf ι α n → L.BoundedFormulaInf κ α n
  | _, .falsum => .falsum
  | _, .equal t₁ t₂ => .equal t₁ t₂
  | _, .rel R ts => .rel R ts
  | _, .imp φ ψ => (reindex c φ).imp (reindex c ψ)
  | _, .all φ => (reindex c φ).all
  | _, .iSup φs => iSupAlong c fun i ↦ reindex c (φs i)
  | _, .iInf φs => iInfAlong c fun i ↦ reindex c (φs i)

section ReindexEqs

variable (c : IndexCoding ι κ)

@[simp]
theorem reindex_falsum : reindex c (.falsum : L.BoundedFormulaInf ι α n) = .falsum :=
  rfl

@[simp]
theorem reindex_equal (t₁ t₂ : L.Term (α ⊕ Fin n)) :
    reindex c (.equal t₁ t₂ : L.BoundedFormulaInf ι α n) = .equal t₁ t₂ :=
  rfl

@[simp]
theorem reindex_rel {l : ℕ} (R : L.Relations l) (ts : Fin l → L.Term (α ⊕ Fin n)) :
    reindex c (.rel R ts : L.BoundedFormulaInf ι α n) = .rel R ts :=
  rfl

@[simp]
theorem reindex_imp (φ ψ : L.BoundedFormulaInf ι α n) :
    reindex c (φ.imp ψ) = (reindex c φ).imp (reindex c ψ) :=
  rfl

@[simp]
theorem reindex_all (φ : L.BoundedFormulaInf ι α (n + 1)) :
    reindex c φ.all = (reindex c φ).all :=
  rfl

@[simp]
theorem reindex_iSup (φs : ι → L.BoundedFormulaInf ι α n) :
    reindex c (.iSup φs) = iSupAlong c fun i ↦ reindex c (φs i) :=
  rfl

@[simp]
theorem reindex_iInf (φs : ι → L.BoundedFormulaInf ι α n) :
    reindex c (.iInf φs) = iInfAlong c fun i ↦ reindex c (φs i) :=
  rfl

@[simp]
theorem reindex_not (φ : L.BoundedFormulaInf ι α n) :
    reindex c φ.not = (reindex c φ).not :=
  rfl

@[simp]
theorem reindex_ex (φ : L.BoundedFormulaInf ι α (n + 1)) :
    reindex c φ.ex = (reindex c φ).ex :=
  rfl

@[simp]
theorem reindex_top : reindex c (⊤ : L.BoundedFormulaInf ι α n) = ⊤ :=
  rfl

@[simp]
theorem reindex_bot : reindex c (⊥ : L.BoundedFormulaInf ι α n) = ⊥ :=
  rfl

end ReindexEqs

/-- Reindexing along the identity coding is syntactically the identity. -/
theorem reindex_id : ∀ {n} (φ : L.BoundedFormulaInf ι α n), reindex (.id ι) φ = φ := by
  intro n φ
  induction φ with
  | falsum => rfl
  | equal t₁ t₂ => rfl
  | rel R ts => rfl
  | imp φ ψ ihφ ihψ => rw [reindex_imp, ihφ, ihψ]
  | all φ ih => rw [reindex_all, ih]
  | iSup φs ih => exact congrArg BoundedFormulaInf.iSup (funext fun i ↦ ih i)
  | iInf φs ih => exact congrArg BoundedFormulaInf.iInf (funext fun i ↦ ih i)

/-- The universal bound-variable closure commutes with carrier transport, syntactically. -/
@[simp]
theorem reindex_alls (c : IndexCoding ι κ) :
    ∀ {n} (φ : L.BoundedFormulaInf ι α n), reindex c φ.alls = (reindex c φ).alls
  | 0, _ => rfl
  | _ + 1, φ => by
    rw [show (φ.alls : L.FormulaInf ι α) = φ.all.alls from rfl, reindex_alls c φ.all,
      reindex_all]
    rfl

/-- The existential bound-variable closure commutes with carrier transport, syntactically. -/
@[simp]
theorem reindex_exs (c : IndexCoding ι κ) :
    ∀ {n} (φ : L.BoundedFormulaInf ι α n), reindex c φ.exs = (reindex c φ).exs
  | 0, _ => rfl
  | _ + 1, φ => by
    rw [show (φ.exs : L.FormulaInf ι α) = φ.ex.exs from rfl, reindex_exs c φ.ex, reindex_ex]
    rfl

/-- Reindexing along a composite coding is the composite of the reindexings — syntactically,
not merely up to semantic equivalence. This is the coherence law that lets carrier transports
be chained; it follows from the generic pad laws `IndexCoding.pad_trans` and
`IndexCoding.comp_pad`, with no decoder analysis. -/
theorem reindex_trans (c₁ : IndexCoding ι κ) (c₂ : IndexCoding κ μ) :
    ∀ {n} (φ : L.BoundedFormulaInf ι α n),
      reindex (c₁.trans c₂) φ = reindex c₂ (reindex c₁ φ) := by
  intro n φ
  induction φ with
  | falsum => rfl
  | equal t₁ t₂ => rfl
  | rel R ts => rfl
  | imp φ ψ ihφ ihψ => rw [reindex_imp, reindex_imp, reindex_imp, ihφ, ihψ]
  | all φ ih => rw [reindex_all, reindex_all, reindex_all, ih]
  | iSup φs ih =>
    have h : ((c₁.trans c₂).pad ⊥ fun i ↦ reindex (c₁.trans c₂) (φs i)) =
        c₂.pad ⊥ fun k ↦ reindex c₂ (c₁.pad ⊥ (fun i ↦ reindex c₁ (φs i)) k) :=
      calc ((c₁.trans c₂).pad ⊥ fun i ↦ reindex (c₁.trans c₂) (φs i))
          = c₂.pad ⊥ (c₁.pad ⊥ (reindex c₂ ∘ fun i ↦ reindex c₁ (φs i))) := by
            rw [IndexCoding.pad_trans]
            exact congrArg _ (congrArg _ (funext fun i ↦ ih i))
        _ = c₂.pad ⊥ (reindex c₂ ∘ c₁.pad ⊥ fun i ↦ reindex c₁ (φs i)) := by
            rw [IndexCoding.comp_pad, reindex_bot]
        _ = c₂.pad ⊥ fun k ↦ reindex c₂ (c₁.pad ⊥ (fun i ↦ reindex c₁ (φs i)) k) := rfl
    exact congrArg BoundedFormulaInf.iSup h
  | iInf φs ih =>
    have h : ((c₁.trans c₂).pad ⊤ fun i ↦ reindex (c₁.trans c₂) (φs i)) =
        c₂.pad ⊤ fun k ↦ reindex c₂ (c₁.pad ⊤ (fun i ↦ reindex c₁ (φs i)) k) :=
      calc ((c₁.trans c₂).pad ⊤ fun i ↦ reindex (c₁.trans c₂) (φs i))
          = c₂.pad ⊤ (c₁.pad ⊤ (reindex c₂ ∘ fun i ↦ reindex c₁ (φs i))) := by
            rw [IndexCoding.pad_trans]
            exact congrArg _ (congrArg _ (funext fun i ↦ ih i))
        _ = c₂.pad ⊤ (reindex c₂ ∘ c₁.pad ⊤ fun i ↦ reindex c₁ (φs i)) := by
            rw [IndexCoding.comp_pad, reindex_top]
        _ = c₂.pad ⊤ fun k ↦ reindex c₂ (c₁.pad ⊤ (fun i ↦ reindex c₁ (φs i)) k) := rfl
    exact congrArg BoundedFormulaInf.iInf h

/-- **Equivalence codings give genuine syntactic transport**: reindexing along an equivalence
and back is the identity, syntactically. Instantiated at `Equiv.ulift`, this is the
universe-lift operation on formulas together with its exact inverse — an arbitrary coding
preserves semantics but pads; an equivalence coding round-trips. -/
@[simp]
theorem reindex_ofEquiv_symm_reindex_ofEquiv (e : ι ≃ κ) (φ : L.BoundedFormulaInf ι α n) :
    reindex (.ofEquiv e.symm) (reindex (.ofEquiv e) φ) = φ := by
  rw [← reindex_trans, IndexCoding.ofEquiv_trans_ofEquiv_symm, reindex_id]

/-- Carrier equivalences are actual syntax equivalences. In particular
`reindexEquiv Equiv.ulift.symm` is the universe-lift operation on formulas, packaged with its
exact syntactic inverse. -/
def reindexEquiv (e : ι ≃ κ) : L.BoundedFormulaInf ι α n ≃ L.BoundedFormulaInf κ α n where
  toFun := reindex (.ofEquiv e)
  invFun := reindex (.ofEquiv e.symm)
  left_inv φ := reindex_ofEquiv_symm_reindex_ofEquiv e φ
  right_inv φ := by simpa using reindex_ofEquiv_symm_reindex_ofEquiv e.symm φ

/-- Recode a formula over an encodable carrier into `L_{ω₁ω}`. No choice is involved; for a
merely `Countable` carrier, obtain an `Encodable` instance via `Encodable.ofCountable` first.
This is the uniform, whole-formula conversion; the formula-sensitive conversion from an
`IsCountable` proof is `ofCountable` in `Infinitary/Countability.lean`. -/
def toOmega [Encodable ι] (φ : L.BoundedFormulaInf ι α n) : L.BoundedFormulaω α n :=
  reindex (.ofEncodable ι) φ

section Realize

variable {M : Type w} [L.Structure M] {v : α → M} {xs : Fin n → M}

/-- The `⊤`-padding of a coded conjunction is semantically neutral, generically in the
coding. -/
@[simp]
theorem realize_iInfAlong {c : IndexCoding ι κ} {φs : ι → L.BoundedFormulaInf κ α n} :
    (iInfAlong c φs).Realize v xs ↔ ∀ i, (φs i).Realize v xs := by
  simp only [iInfAlong, realize_iInf]
  constructor
  · intro h i
    have hi := h (c.encode i)
    rwa [IndexCoding.pad_encode] at hi
  · intro h k
    rcases hd : c.decode k with _ | i
    · rw [c.pad_of_decode_none hd]
      simp
    · rw [c.pad_of_decode_some hd]
      exact h i

/-- The `⊥`-padding of a coded disjunction is semantically neutral, generically in the
coding. -/
@[simp]
theorem realize_iSupAlong {c : IndexCoding ι κ} {φs : ι → L.BoundedFormulaInf κ α n} :
    (iSupAlong c φs).Realize v xs ↔ ∃ i, (φs i).Realize v xs := by
  simp only [iSupAlong, realize_iSup]
  constructor
  · rintro ⟨k, hk⟩
    rcases hd : c.decode k with _ | i
    · rw [c.pad_of_decode_none hd] at hk
      simp at hk
    · rw [c.pad_of_decode_some hd] at hk
      exact ⟨i, hk⟩
  · rintro ⟨i, hi⟩
    exact ⟨c.encode i, by rwa [IndexCoding.pad_encode]⟩

/-- Carrier transport preserves realization. Being an iff, this transports semantic
equivalence in both directions as well. -/
@[simp]
theorem realize_reindex (c : IndexCoding ι κ) :
    ∀ {n} (φ : L.BoundedFormulaInf ι α n) (v : α → M) (xs : Fin n → M),
      (reindex c φ).Realize v xs ↔ φ.Realize v xs := by
  intro n φ
  induction φ with
  | falsum => intro v xs; exact Iff.rfl
  | equal t₁ t₂ => intro v xs; exact Iff.rfl
  | rel R ts => intro v xs; exact Iff.rfl
  | imp φ ψ ihφ ihψ =>
    intro v xs
    simp only [reindex_imp, realize_imp]
    exact imp_congr (ihφ v xs) (ihψ v xs)
  | all φ ih =>
    intro v xs
    simp only [reindex_all, realize_all]
    exact forall_congr' fun y ↦ ih v (Fin.snoc xs y)
  | iSup φs ih =>
    intro v xs
    simp only [reindex_iSup, realize_iSupAlong]
    exact exists_congr fun i ↦ ih i v xs
  | iInf φs ih =>
    intro v xs
    simp only [reindex_iInf, realize_iInfAlong]
    exact forall_congr' fun i ↦ ih i v xs

/-- Recoding an encodable-carrier formula into `L_{ω₁ω}` preserves realization. -/
@[simp]
theorem realize_toOmega [Encodable ι] (φ : L.BoundedFormulaInf ι α n) (v : α → M)
    (xs : Fin n → M) : (toOmega φ).Realize v xs ↔ φ.Realize v xs :=
  realize_reindex _ φ v xs

end Realize

end BoundedFormulaInf

/-- Reindexing fixes the image of the finitary embedding: the finitary embedding at carrier
`κ` factors through ANY coding into `κ`. This replaces the embedding-triangle lemma of a
two-inductive design, and is syntactic. -/
@[simp]
theorem BoundedFormulaInf.reindex_toInf (c : IndexCoding ι κ) :
    ∀ {n} (φ : L.BoundedFormula α n),
      BoundedFormulaInf.reindex c (BoundedFormula.toInf φ) = BoundedFormula.toInf φ := by
  intro n φ
  induction φ with
  | falsum => rfl
  | equal t₁ t₂ => rfl
  | rel R ts => rfl
  | imp φ ψ ihφ ihψ => exact congrArg₂ BoundedFormulaInf.imp ihφ ihψ
  | all φ ih => exact congrArg BoundedFormulaInf.all ih

end Language

end FirstOrder

end

end _Consolidated_004

-- Source: PalomarProof.Infinitary.QuantifierRank
section _Consolidated_005

/-!
# Quantifier rank of infinitary formulas

The quantifier rank of an infinitary formula: `0` on atoms, `max` on implication, successor
under `∀`, and the supremum over the branching carrier at an infinitary node.

## The universe of the rank

Because the infinitary cases take a supremum over the carrier `ι`, the natural target is
`Ordinal.{uι}` — the carrier's own ordinal universe. At `ι := ℕ` this is exactly
`Ordinal.{0}`, which is where Scott analysis wants it; no lifting appears in the `L_{ω₁ω}`
case.

Transport between carriers is therefore stated up to `Ordinal.lift`: `qrank_reindex` says
`reindex` preserves rank once both sides are lifted into a common universe. Padding is
invisible to rank, since the padded branches are `⊤`/`⊥`, both of rank `0` — which is why the
statement holds for empty carriers too, where every branch is padding.

## Main definitions

- `FirstOrder.Language.BoundedFormulaInf.qrank`

## Main results

- `qrank_reindex`: rank is preserved by carrier transport, up to `Ordinal.lift`.
- `qrank_alls`, `qrank_exs`: closing all free bound-variable slots adds exactly `n`.
- `qrank_toInf`: the finitary embedding's rank is carrier-independent (up to `Ordinal.lift`),
  since a finitary formula has no infinitary nodes.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v u' uι uκ w

namespace FirstOrder

namespace Language

variable {L : Language.{u, v}} {ι : Type uι} {κ : Type uκ} {α : Type u'} {n : ℕ}

namespace BoundedFormulaInf

/-- The quantifier rank of an infinitary formula, valued in the branching carrier's own
ordinal universe. -/
noncomputable def qrank : ∀ {n}, L.BoundedFormulaInf ι α n → Ordinal.{uι}
  | _, .falsum => 0
  | _, .equal _ _ => 0
  | _, .rel _ _ => 0
  | _, .imp φ ψ => max (qrank φ) (qrank ψ)
  | _, .all φ => Order.succ (qrank φ)
  | _, .iSup φs => ⨆ i, qrank (φs i)
  | _, .iInf φs => ⨆ i, qrank (φs i)

section Equations

@[simp]
theorem qrank_falsum : (falsum : L.BoundedFormulaInf ι α n).qrank = 0 := rfl

@[simp]
theorem qrank_equal {t₁ t₂ : L.Term (α ⊕ Fin n)} :
    (equal t₁ t₂ : L.BoundedFormulaInf ι α n).qrank = 0 := rfl

@[simp]
theorem qrank_rel {l : ℕ} {R : L.Relations l} {ts : Fin l → L.Term (α ⊕ Fin n)} :
    (rel R ts : L.BoundedFormulaInf ι α n).qrank = 0 := rfl

@[simp]
theorem qrank_imp {φ ψ : L.BoundedFormulaInf ι α n} :
    (φ.imp ψ).qrank = max φ.qrank ψ.qrank := rfl

@[simp]
theorem qrank_all {φ : L.BoundedFormulaInf ι α (n + 1)} :
    φ.all.qrank = Order.succ φ.qrank := rfl

@[simp]
theorem qrank_iSup {φs : ι → L.BoundedFormulaInf ι α n} :
    (iSup φs).qrank = ⨆ i, (φs i).qrank := rfl

@[simp]
theorem qrank_iInf {φs : ι → L.BoundedFormulaInf ι α n} :
    (iInf φs).qrank = ⨆ i, (φs i).qrank := rfl

@[simp]
theorem qrank_not {φ : L.BoundedFormulaInf ι α n} : φ.not.qrank = φ.qrank :=
  max_bot_right _

@[simp]
theorem qrank_bot : (⊥ : L.BoundedFormulaInf ι α n).qrank = 0 := rfl

@[simp]
theorem qrank_top : (⊤ : L.BoundedFormulaInf ι α n).qrank = 0 :=
  max_self 0

@[simp]
theorem qrank_ex {φ : L.BoundedFormulaInf ι α (n + 1)} :
    φ.ex.qrank = Order.succ φ.qrank := by
  simp [BoundedFormulaInf.ex]

end Equations

section Closure

/-- Ordinal addition is not commutative, but it is on the finite part, which is all that is
needed to reassociate the `n` successors that `alls`/`exs` contribute. -/
private theorem add_succ_natCast (a : Ordinal) (n : ℕ) :
    a + 1 + (n : Ordinal) = a + ((n + 1 : ℕ) : Ordinal) := by
  rw [Nat.cast_add, Nat.cast_one, add_assoc, Nat.cast_add_one_comm]

@[simp]
theorem qrank_alls : ∀ {n} {φ : L.BoundedFormulaInf ι α n},
    φ.alls.qrank = φ.qrank + n
  | 0, φ => by simp [alls]
  | n + 1, φ => by
    rw [alls, qrank_alls, qrank_all, Order.succ_eq_add_one, add_succ_natCast]

@[simp]
theorem qrank_exs : ∀ {n} {φ : L.BoundedFormulaInf ι α n},
    φ.exs.qrank = φ.qrank + n
  | 0, φ => by simp [exs]
  | n + 1, φ => by
    rw [exs, qrank_exs, qrank_ex, Order.succ_eq_add_one, add_succ_natCast]

end Closure

section Transport

/-- **`Ordinal.lift` commutes with a bounded indexed supremum.**

`Cardinal.lift_iSup` has no ordinal counterpart in this dependency, so it is derived here from
normality of the lift initial segment. Normality gives the supremum only over a nonempty index
type, so the empty case is discharged separately: there both sides are the bottom ordinal, and
there is no supremum for the lift to move through. -/
private theorem lift_iSup {β : Type w} {f : β → Ordinal.{uι}} (hf : BddAbove (Set.range f)) :
    Ordinal.lift.{uκ} (⨆ i, f i) = ⨆ i, Ordinal.lift.{uκ} (f i) := by
  rcases isEmpty_or_nonempty β with _ | _
  · simp
  · exact Ordinal.liftInitialSeg.isNormal.leftOrdContinuous.map_ciSup hf

/-- The transport fact, isolated: **padding by a rank-zero formula does not change the lifted
supremum**. Both infinitary cases of `qrank_reindex` are this lemma — the `iInf` case pads with
`⊤` and the `iSup` case with `⊥`, and nothing else about them differs. -/
private theorem lift_iSup_qrank_pad {n : ℕ} (c : IndexCoding ι κ)
    (pad : L.BoundedFormulaInf κ α n) (hpad : pad.qrank = 0)
    (φs : ι → L.BoundedFormulaInf ι α n) (ψs : ι → L.BoundedFormulaInf κ α n)
    (ih : ∀ i, Ordinal.lift.{uι} (ψs i).qrank = Ordinal.lift.{uκ} (φs i).qrank) :
    Ordinal.lift.{uι} (⨆ k, (c.pad pad ψs k).qrank)
      = Ordinal.lift.{uκ} (⨆ i, (φs i).qrank) := by
  rw [lift_iSup Ordinal.bddAbove_of_small, lift_iSup Ordinal.bddAbove_of_small]
  refine le_antisymm (Ordinal.iSup_le fun k => ?_) (Ordinal.iSup_le fun i => ?_)
  · rcases hd : c.decode k with _ | i
    · rw [c.pad_of_decode_none hd, hpad, Ordinal.lift_zero]
      exact Ordinal.bot_eq_zero ▸ bot_le
    · rw [c.pad_of_decode_some hd, ih i]
      exact Ordinal.le_iSup (fun i => Ordinal.lift.{uκ} (φs i).qrank) i
  · rw [← ih i]
    have hb := Ordinal.le_iSup
      (fun k => Ordinal.lift.{uι} (c.pad pad ψs k).qrank) (c.encode i)
    rwa [IndexCoding.pad_encode] at hb

/-- **Rank transport**: carrier transport preserves quantifier rank, up to `Ordinal.lift` into
the common universe.

Padding is invisible: the branches a coding cannot decode are `⊤`/`⊥`, both of rank `0`, so
they never raise the supremum. In particular this holds when `ι` is empty, where every branch
of the transported formula is padding. -/
theorem qrank_reindex (c : IndexCoding ι κ) :
    ∀ {n} (φ : L.BoundedFormulaInf ι α n),
      Ordinal.lift.{uι} (reindex c φ).qrank = Ordinal.lift.{uκ} φ.qrank := by
  intro n φ
  induction φ with
  | falsum => simp
  | equal t₁ t₂ => simp
  | rel R ts => simp
  | imp φ ψ ihφ ihψ =>
    change Ordinal.lift.{uι} (max _ _) = Ordinal.lift.{uκ} (max _ _)
    rw [Monotone.map_max (fun _ _ h => Ordinal.lift_le.mpr h),
      Monotone.map_max (fun _ _ h => Ordinal.lift_le.mpr h), ihφ, ihψ]
  | all φ ih =>
    change Ordinal.lift.{uι} (Order.succ _) = Ordinal.lift.{uκ} (Order.succ _)
    simp only [Order.succ_eq_add_one, Ordinal.lift_add_one, ih]
  | iSup φs ih => exact lift_iSup_qrank_pad c ⊥ qrank_bot φs _ ih
  | iInf φs ih => exact lift_iSup_qrank_pad c ⊤ qrank_top φs _ ih

/-- Rank transport along an equivalence coding, where no padding occurs. -/
theorem qrank_reindex_ofEquiv (e : ι ≃ κ) (φ : L.BoundedFormulaInf ι α n) :
    Ordinal.lift.{uι} (reindex (.ofEquiv e) φ).qrank = Ordinal.lift.{uκ} φ.qrank :=
  qrank_reindex _ φ

end Transport

section Finitary

/-- **Carrier-independence of the finitary embedding's rank.** A finitary formula has no
infinitary nodes, so its rank is the same at every branching carrier — the ranks live in
different ordinal universes, so the statement is up to `Ordinal.lift`, exactly as in
`qrank_reindex`.

Unlike `qrank_reindex` this needs no coding between the carriers: there is nothing to
transport. -/
theorem qrank_toInf : ∀ {n} (φ : L.BoundedFormula α n),
    Ordinal.lift.{uκ} (BoundedFormula.toInf (ι := ι) φ).qrank =
      Ordinal.lift.{uι} (BoundedFormula.toInf (ι := κ) φ).qrank := by
  intro n φ
  induction φ with
  | falsum =>
    change Ordinal.lift.{uκ} (0 : Ordinal.{uι}) = Ordinal.lift.{uι} (0 : Ordinal.{uκ})
    simp
  | equal t₁ t₂ =>
    change Ordinal.lift.{uκ} (0 : Ordinal.{uι}) = Ordinal.lift.{uι} (0 : Ordinal.{uκ})
    simp
  | rel R ts =>
    change Ordinal.lift.{uκ} (0 : Ordinal.{uι}) = Ordinal.lift.{uι} (0 : Ordinal.{uκ})
    simp
  | imp φ ψ ihφ ihψ =>
    change Ordinal.lift.{uκ} (max _ _) = Ordinal.lift.{uι} (max _ _)
    rw [Monotone.map_max (fun _ _ h => Ordinal.lift_le.mpr h),
      Monotone.map_max (fun _ _ h => Ordinal.lift_le.mpr h), ihφ, ihψ]
  | all φ ih =>
    change Ordinal.lift.{uκ} (Order.succ _) = Ordinal.lift.{uι} (Order.succ _)
    simp only [Order.succ_eq_add_one, Ordinal.lift_add_one, ih]

end Finitary

end BoundedFormulaInf

end Language

end FirstOrder

end

end _Consolidated_005
