/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.Basic

/-!
# Orders that add a first countable initially compact space

Let `K` be a linear order and `P` a set of conditions with an extension relation `E`. The relation
`T p α n x` says that the condition `p` puts the point `x` into the set with number `n` of the
point `α`. The properties collected in `IsFrame` are statements about `P`, `K`, `E` and `T` only.
They imply that the sets given by a generic filter are the sets of a locally compact, first
countable, initially `ω₁`-compact space that is not compact.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.GenericSpace

/-- The conditions `P` with the extension relation `E` approximate sets `T` of points from `K`. -/
structure IsFrame {P K : Type*} [LinearOrder K] (E : P → P → Prop) (T : P → K → ℕ → K → Prop) :
    Prop where
  /-- The extension relation is reflexive. -/
  refl : ∀ p, E p p
  /-- The extension relation is transitive. -/
  trans : ∀ p q r, E p q → E q r → E p r
  /-- An extension keeps the points of the sets. -/
  mono : ∀ p q α n x, E p q → T p α n x → T q α n x
  /-- The sets of a point lie below the point. -/
  le : ∀ p α n x, T p α n x → x ≤ α
  /-- The set with number `0` is the largest one. -/
  zero : ∀ p α n x, T p α n x → T p α 0 x
  /-- A point belongs to its sets. -/
  self : ∀ p α n, ∃ q, E p q ∧ T q α n α
  /-- The points of the set of `α` that are separated from `α` are covered by finitely many
  smaller sets. -/
  fin : ∀ p α β n, α < β → ∃ q, E p q ∧ ∃ (k : ℕ) (e : ℕ → K), (∀ j < k, e j < α) ∧
    ((T q β n α ∧ ∀ r x, E q r → T r α 0 x →
        ∃ r', E r r' ∧ (T r' β n x ∨ ∃ j < k, T r' (e j) 0 x)) ∨
      ((∀ r, E q r → ¬T r β n α) ∧ ∀ r x, E q r → T r α 0 x → T r β n x →
        ∃ r', E r r' ∧ ∃ j < k, T r' (e j) 0 x))
  /-- For a generic set `R` of numbers there are countably many smaller sets that cover the points
  whose membership in the sets of `α` is given by `R`. -/
  base : ∀ p α (R : P → ℕ → Prop), ∃ q, E p q ∧
    ∃ e : ℕ → K, ∀ r γ, E q r → γ < α → ∃ r', E r r' ∧
      ((∃ j, e j < α ∧ T r' (e j) 0 γ) ∨ (∀ r'', E r' r'' → ¬T r'' α 0 γ) ∨
        (∃ n, R r' n ∧ ∀ r'', E r' r'' → ¬T r'' α n γ) ∨
          ∃ n, (∀ r'', E r' r'' → ¬R r'' n) ∧ T r' α n γ)
  /-- A generic sequence of points of length `ι` has unboundedly many terms in one of the sets. -/
  unb : ∀ (ι : K) (R : P → K → K → Prop), (∀ p q ζ α, E p q → R p ζ α → R q ζ α) → ∀ p,
    ∃ q, E p q ∧ ((∃ β, ∀ r, E q r → ∀ ζ < ι, ∃ r', E r r' ∧ ∃ ζ', ζ ≤ ζ' ∧ ζ' < ι ∧
        ∃ α, R r' ζ' α ∧ T r' β 0 α) ∨
      ∃ ζ < ι, ∀ ζ', ζ ≤ ζ' → ζ' < ι → ∀ r, E q r → ∀ α, ¬R r ζ' α)
  /-- Some initial segment of `K` is not the range of a generic sequence. -/
  unc : ∃ ι : K, ∀ R : P → ℕ → K → Prop, (∀ p q n y, E p q → R p n y → R q n y) → ∀ p,
    ∃ q, E p q ∧ ((∃ n y y', y ≠ y' ∧ R q n y ∧ R q n y') ∨ ∃ y < ι, ∀ n r, E q r → ¬R r n y)

end TopologyByExample.OpenProblems.Resolved.GenericSpace
