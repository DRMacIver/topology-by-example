/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.LinearAlgebra.LinearIndependent.Defs
public import Mathlib.LinearAlgebra.Span.Defs
public import Mathlib.Order.Filter.Ultrafilter.Defs
public import Mathlib.Data.Finset.Image
public import Mathlib.Order.Filter.Cofinite

/-!
# Sequences indexed by finite sets of naturals, systems, and conditions

This file sets up the language for Kunen's normal form theorem for sequences of vectors indexed
by `n`-element sets of natural numbers.

* An `n`-ary sequence in `E` is a function `(Fin n → ℕ) → E`; only its values at strictly
  increasing tuples matter. `Seq E` is the type of sequences of all arities.
* A *system* is a set of sequences. Its *family over* a set `σ` of naturals consists of the values
  `w α`, for `w` in the system and `α` a strictly increasing tuple with values in `σ`.
* A sequence is *derived* from a system if it is a linear combination of sequences of the form
  `α ↦ w (α ∘ ι)` with `w` in the system and `ι` strictly increasing (`simpleDerived`).
* Given an ultrafilter `u` on `ℕ`, a *condition* assigns to every finite set `τ` a set `C τ ∈ u`
  of allowed larger elements. A finite set `σ` is `C`-good if every element `β ∈ σ` lies in
  `C τ` for every `τ ⊆ σ` below `β`. Conditions replace the sets in a Ramsey ultrafilter used in
  Kunen's proof.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter

namespace TopologyByExample.Bohr.NormalForm

variable (E : Type*)

/-- A sequence of some arity: an arity `m` and a function from `m`-tuples of naturals to `E`. -/
abbrev Seq := Σ m : ℕ, (Fin m → ℕ) → E

variable {E}

/-- The indices of the family of a system `W` over a set `σ` of naturals: a member `w` of `W`
and a strictly increasing `w.1`-tuple with values in `σ`. -/
def FamIdx (W : Set (Seq E)) (σ : Set ℕ) : Type _ :=
  {p : Σ w : Seq E, Fin w.1 → ℕ // p.1 ∈ W ∧ StrictMono p.2 ∧ ∀ j, p.2 j ∈ σ}

/-- The family of a system `W` over a set `σ`. -/
def fam (W : Set (Seq E)) (σ : Set ℕ) : FamIdx W σ → E := fun p => p.val.1.2 p.val.2

/-- The simple derived `n`-ary sequences of a system `W`: `α ↦ w (α ∘ ι)` with `w ∈ W` and
`ι` strictly increasing. -/
def simpleDerived (W : Set (Seq E)) (n : ℕ) : Set ((Fin n → ℕ) → E) :=
  {Y | ∃ w ∈ W, ∃ ι : Fin w.1 → Fin n, StrictMono ι ∧ Y = fun α => w.2 (α ∘ ι)}

/-- A condition relative to an ultrafilter `u`: to every finite set `τ` of naturals it assigns a
set `C τ ∈ u`. -/
structure Cond (u : Ultrafilter ℕ) where
  /-- The set of allowed next elements after `τ`. -/
  toFun : Finset ℕ → Set ℕ
  mem' : ∀ τ, toFun τ ∈ u

namespace Cond

variable {u : Ultrafilter ℕ}

/-- A condition is applied to finite sets. -/
instance : CoeFun (Cond u) (fun _ => Finset ℕ → Set ℕ) := ⟨Cond.toFun⟩

/-- The sets of a condition belong to the ultrafilter. -/
theorem mem (C : Cond u) (τ : Finset ℕ) : C τ ∈ u := C.mem' τ

/-- The pointwise intersection of two conditions. -/
def inf (C D : Cond u) : Cond u :=
  ⟨fun τ => C τ ∩ D τ, fun τ => Filter.inter_mem (C.mem τ) (D.mem τ)⟩

/-- Conditions are intersected pointwise. -/
instance : Min (Cond u) := ⟨inf⟩

@[simp] theorem inf_apply (C D : Cond u) (τ : Finset ℕ) : (C ⊓ D) τ = C τ ∩ D τ := rfl

/-- A finite set `σ` is good for `C` if every element `β ∈ σ` lies in `C τ` for every `τ ⊆ σ`
all of whose elements are smaller than `β`. -/
def Good (C : Cond u) (σ : Finset ℕ) : Prop :=
  ∀ β ∈ σ, ∀ τ ⊆ σ, (∀ x ∈ τ, x < β) → β ∈ C τ

/-- A tuple is good for `C` if it is strictly increasing and its set of values is good. -/
def GoodTup (C : Cond u) {n : ℕ} (α : Fin n → ℕ) : Prop :=
  StrictMono α ∧ C.Good (Finset.univ.image α)

/-- A system is independent on `C` if its family over every good set is linearly independent. -/
def IndepOn (K : Type*) [Semiring K] [AddCommMonoid E] [Module K E] (C : Cond u)
    (W : Set (Seq E)) : Prop :=
  ∀ σ : Finset ℕ, C.Good σ → LinearIndependent K (fam W (σ : Set ℕ))

/-- An `n`-ary sequence is derived from a system on `C` if it agrees, at good tuples, with a
linear combination of simple derived sequences. -/
def DerivedOn (K : Type*) [Semiring K] [AddCommMonoid E] [Module K E] (C : Cond u)
    (W : Set (Seq E)) {n : ℕ} (X : (Fin n → ℕ) → E) : Prop :=
  ∃ Y ∈ Submodule.span K (simpleDerived W n), ∀ α, C.GoodTup α → X α = Y α

end Cond

end TopologyByExample.Bohr.NormalForm
