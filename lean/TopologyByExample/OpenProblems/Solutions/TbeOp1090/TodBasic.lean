/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1090.Cases

/-!
# A theorem of Todorčević on `𝔟 = ℵ₁`: basic definitions

Definitions shared by the files proving `TodorcevicLemma`: the statement, for `𝔟 = ℵ₁`, that
Dow and Hart use in their proof and attribute to Todorčević (*Partition Problems in Topology*,
Theorem 1.3; that book was not consulted). The proof is by the oscillation method as presented
by Fontanella and Veličković (arXiv:1110.0614, §4), with the step from nodes to oscillations
proved by a different argument (the jump lemma below) from the one given there.

* `IsTodChain F`: `F` is a `≤*`-increasing sequence of strictly increasing functions, indexed by
  `ω₁`, every uncountable subfamily of which is unbounded modulo finite sets;
* `Follows G σ ξ`: the `n`-tuple of functions `G ξ` extends the tuple of finite sequences `σ`;
* `Jumpable G Ξ σ`: within `Ξ`, uncountably many tuples extending `σ` take arbitrarily large values,
  simultaneously in every coordinate, at the first places not fixed by `σ`;
* `JumpProp`: every node with uncountably many followers has a jumpable extension, for tuples drawn
  from a chain with the first coordinate eventually smallest.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1090

/-- An `ω₁`-sequence of strictly increasing functions, increasing modulo finite sets, pairwise
distinct, such that every uncountable subfamily is unbounded modulo finite sets. -/
structure IsTodChain (F : OmegaOne → ℕ → ℕ) : Prop where
  strictMono : ∀ α, StrictMono (F α)
  le : ∀ α β, α < β → F α ≤ᶠ[atTop] F β
  injective : Function.Injective F
  unbounded : ∀ U : Set OmegaOne, ¬ U.Countable → ∀ g : ℕ → ℕ, ∃ α ∈ U, ¬ F α ≤ᶠ[atTop] g

/-- The `n`-tuple `G ξ` follows the tuple of finite sequences `σ`. -/
def Follows {n : ℕ} (G : OmegaOne → Fin n → ℕ → ℕ) (σ : Fin n → List ℕ) (ξ : OmegaOne) : Prop :=
  ∀ j, Extends (G ξ j) (σ j)

/-- Within `Ξ`, for every bound `L` uncountably many tuples follow `σ` and exceed `L` in every
coordinate at the first place not fixed by `σ`. -/
def Jumpable {n : ℕ} (G : OmegaOne → Fin n → ℕ → ℕ) (Ξ : Set OmegaOne) (σ : Fin n → List ℕ) :
    Prop :=
  ∀ L : ℕ, ¬ {ξ ∈ Ξ | Follows G σ ξ ∧ ∀ j, L < G ξ j (σ j).length}.Countable

/-- **The jump lemma.** For an uncountable family of `n`-tuples (`n ≥ 1`) whose first coordinates
form a family that is unbounded on every uncountable subfamily, and whose first coordinate is
eventually the smallest, every node with uncountably many followers has a jumpable extension. -/
def JumpProp : Prop :=
  ∀ (n : ℕ) [NeZero n] (G : OmegaOne → Fin n → ℕ → ℕ) (Ξ : Set OmegaOne),
    (∀ ξ ∈ Ξ, ∀ j, G ξ 0 ≤ᶠ[atTop] G ξ j) →
    (∀ U ⊆ Ξ, ¬ U.Countable → ∀ g : ℕ → ℕ, ∃ ξ ∈ U, ¬ G ξ 0 ≤ᶠ[atTop] g) →
    ∀ σ : Fin n → List ℕ, ¬ {ξ ∈ Ξ | Follows G σ ξ}.Countable →
      ∃ σ' : Fin n → List ℕ, (∀ j, σ j <+: σ' j) ∧ Jumpable G Ξ σ'

end TopologyByExample.OpenProblems.Solutions.TbeOp1090
