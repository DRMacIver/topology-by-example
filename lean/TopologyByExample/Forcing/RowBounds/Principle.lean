/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle047
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets

/-!
# Bounds for countable lists of earlier labels

The same table of bounds serves every function of a natural number
and a finite set of labels. For arbitrarily large arguments the
function value is attained away from the finitely many labels and
the initial segments removed by the delay function.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.RowBounds

open TransitiveModel Function Set
open scoped Ordinal Cardinal

/-- The second uncountable ordinal as a well-ordered type. -/
abbrev Index := (ω_ 2 : Ordinal.{0}).ToType

/-- Outside the countable base the entries are earlier than their
label. Every countable list is covered arbitrarily late. -/
def Lists (b : ℕ → Index) (e : Index → ℕ → Index) : Prop :=
  (∀ s ∉ range b, ∀ k, e s k < s) ∧
    ∀ u : ℕ → Index, ∀ a, ∃ s > a, ∀ n, ∃ k, e s k = u n

/-- One delay function works for arbitrarily large arguments of H. -/
def Bounds (b : ℕ → Index) (e : Index → ℕ → Index) (g : Index → ℕ → ℕ) : Prop :=
  ∀ H : ℕ → Finset Index → ℕ, ∃ d : Index → ℕ, ∀ m : ℕ, ∃ n > m, ∃ A : Finset Index,
    ∀ s : Index, d s ≤ n → s ∉ A → s ∉ range b ∧
      ∀ k, (n = k ∨ n < d (e s k)) → H n A ≤ g s k

/-- The combinatorial principle used for the row ideals. -/
def Principle : Prop :=
  ∃ b : ℕ → Index, Injective b ∧ ∃ e, Lists b e ∧ ∃ g, Bounds b e g

/-- The continuum bound and the combinatorial principle. -/
def Hypothesis : Prop := Principle ∧ (𝔠 : Cardinal.{0}) ≤ ℵ_ 2

universe u

/-- The part of the list condition independent of the model. -/
def Earlier (κ b e : ZFSet.{u}) : Prop :=
  ∀ s ∈ κ, (∀ j ∈ ZFSet.omega, apply b j ≠ s) →
    ∀ k ∈ ZFSet.omega, apply e (ZFSet.pair s k) ∈ s

/-- The part of the list condition quantifying over sequences in V. -/
def CoversIn (V : Set ZFSet.{u}) [TransitiveModel V] (κ e : ZFSet.{u}) : Prop :=
  ∀ u ∈ funsIn V ZFSet.omega κ, ∀ a ∈ κ, ∃ s ∈ κ, a ∈ s ∧
    ∀ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, apply e (ZFSet.pair s k) = apply u n

/-- The conclusion at one argument in the model. -/
def Succeeds (κ b e g H d n A : ZFSet.{u}) : Prop :=
  ∀ s ∈ κ, n ∉ apply d s → s ∉ A →
    (∀ j ∈ ZFSet.omega, apply b j ≠ s) ∧
    ∀ k ∈ ZFSet.omega, (n = k ∨ n ∈ apply d (apply e (ZFSet.pair s k))) →
      apply g (ZFSet.pair s k) ∉ apply H (ZFSet.pair n A)

/-- The bound condition in V. -/
def BoundsIn (V : Set ZFSet.{u}) [TransitiveModel V] (κ b e g : ZFSet.{u}) : Prop :=
  ∀ H ∈ funsIn V (ZFSet.prod ZFSet.omega (finSubsetsIn V κ)) ZFSet.omega,
    ∃ d ∈ funsIn V κ ZFSet.omega, ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ∈ n ∧
      ∃ A ∈ finSubsetsIn V κ, Succeeds κ b e g H d n A

/-- The full principle in a transitive model. -/
def PrincipleIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∃ b ∈ funsIn V ZFSet.omega (aleph2In V),
    (∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, apply b n = apply b m → n = m) ∧
    ∃ e ∈ funsIn V (ZFSet.prod (aleph2In V) ZFSet.omega) (aleph2In V),
      Earlier (aleph2In V) b e ∧ CoversIn V (aleph2In V) e ∧
      ∃ g ∈ funsIn V (ZFSet.prod (aleph2In V) ZFSet.omega) ZFSet.omega,
        BoundsIn V (aleph2In V) b e g

end TopologyByExample.Forcing.RowBounds
