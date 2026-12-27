/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofinalitySpectrum.Word

/-!
# The first-order data used for cofinality spectra

There are two sorts for each distinguished order, one for elements and one for words.
Elements of a product order have definable projections. Length and evaluation are the
only other function symbols. Evaluation outside the domain of a word can be extended
by the first element of its order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.CofinalitySpectrum

universe u

open Set Cardinal

universe v

/-- Two sorts for each distinguished order. -/
inductive Kind (A : Type v) where
  /-- Points of a distinguished order. -/
  | point (a : A)
  /-- Words on a distinguished order. -/
  | word (a : A)

/-- A family of word trees, with products among the underlying orders.
The pairing need not preserve any orders. -/
structure Language {A : Type v} (X : A → Type u) where
  /-- The type of words supplied for a given order. -/
  W : A → Type u
  /-- The length ceiling. -/
  d : ∀ a, X a
  /-- Length of a word. -/
  len : ∀ {a}, W a → X a
  /-- Value at a position. -/
  read : ∀ {a}, W a → X a → X a
  /-- Index of an order coding the product. -/
  prod : A → A → A
  /-- Decoding a pair and its inverse. -/
  pair : ∀ a b, X (prod a b) ≃ X a × X b

namespace Language

variable {A : Type v} {X : A → Type u} (M : Language X)

/-- Interpretation of the two sorts. -/
abbrev El : Kind A → Type u
  | .point a => X a
  | .word a => M.W a

/-- Values for a finite list of free variables. -/
def Env : List (Kind A) → Type u
  | [] => PUnit
  | s :: Γ => M.El s × Env Γ

/-- The interpretations of first-order terms in context Γ, allowing parameters. -/
inductive Expr : ∀ (Γ : List (Kind A)) (s : Kind A), (M.Env Γ → M.El s) → Prop
  | param {Γ s} (x : M.El s) : Expr Γ s (fun _ ↦ x)
  | var {Γ s} : Expr (s :: Γ) s (fun z ↦ z.1)
  | weak {Γ s t f} (hf : Expr Γ s f) : Expr (t :: Γ) s (fun z ↦ f z.2)
  | length {a Γ f} (hf : Expr Γ (.word a) f) :
      Expr Γ (.point a) (fun z ↦ M.len (f z))
  | eval {a Γ f g} (hf : Expr Γ (.word a) f) (hg : Expr Γ (.point a) g) :
      Expr Γ (.point a) (fun z ↦ M.read (f z) (g z))
  | left {a b Γ f} (hf : Expr Γ (.point (M.prod a b)) f) :
      Expr Γ (.point a) (fun z ↦ (M.pair a b (f z)).1)
  | right {a b Γ f} (hf : Expr Γ (.point (M.prod a b)) f) :
      Expr Γ (.point b) (fun z ↦ (M.pair a b (f z)).2)

variable [∀ a, LinearOrder (X a)]

/-- The interpretations of first-order formulas in context Γ. -/
inductive Form : ∀ (Γ : List (Kind A)), (M.Env Γ → Prop) → Prop
  | eq {Γ s f g} (hf : M.Expr Γ s f) (hg : M.Expr Γ s g) :
      Form Γ (fun z ↦ f z = g z)
  | le {Γ a f g} (hf : M.Expr Γ (.point a) f) (hg : M.Expr Γ (.point a) g) :
      Form Γ (fun z ↦ (f z : X a) ≤ g z)
  | lt {Γ a f g} (hf : M.Expr Γ (.point a) f) (hg : M.Expr Γ (.point a) g) :
      Form Γ (fun z ↦ (f z : X a) < g z)
  | and {Γ p q} (hp : Form Γ p) (hq : Form Γ q) : Form Γ (fun z ↦ p z ∧ q z)
  | or {Γ p q} (hp : Form Γ p) (hq : Form Γ q) : Form Γ (fun z ↦ p z ∨ q z)
  | imp {Γ p q} (hp : Form Γ p) (hq : Form Γ q) : Form Γ (fun z ↦ p z → q z)
  | all {Γ} (s : Kind A) {p} (hp : Form (s :: Γ) p) :
      Form Γ (fun z ↦ ∀ x : M.El s, p (x, z))
  | ex {Γ} (s : Kind A) {p} (hp : Form (s :: Γ) p) :
      Form Γ (fun z ↦ ∃ x : M.El s, p (x, z))

/-- A definable subset of a distinguished order with parameters. -/
def Definable (a : A) (S : Set (X a)) : Prop :=
  M.Form [.point a] (fun z ↦ z.1 ∈ S)

/-- All nonempty definable subsets have both endpoints. -/
def Pseudofinite : Prop :=
  ∀ a, ∀ S : Set (X a), M.Definable a S → S.Nonempty →
    (∃ x, IsLeast S x) ∧ (∃ y, IsGreatest S y)

end Language

end TopologyByExample.CofinalitySpectrum
