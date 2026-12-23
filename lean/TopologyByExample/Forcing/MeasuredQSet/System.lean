/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Creature

/-!
# Systems of creatures

We collect the properties of the big sets of labels which are used by the posets of trees: the
exponent can be decreased and is bounded, the set of all labels is big, one or two units of the
exponent pay for a colouring, for prescribing the behaviour at few points and for removing a
label.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.MeasuredQSet

open CreatureQSet

/-- A notion of big sets of labels, for the numbers `P j` of points, `N j` of labels and `C j` of
colours, where `r j d p` says that the set with the label `d` contains the point `p`. -/
structure System (P N C : ℕ → ℕ) (r : ℕ → ℕ → ℕ → Prop) where
  /-- The set `O` of labels is big at the place `j`, with the exponent `n`. -/
  Big : ℕ → ℕ → Set ℕ → Prop
  lt : ∀ {j n O}, Big j n O → ∀ d ∈ O, d < N j
  nonempty : ∀ {j n O}, Big j n O → O.Nonempty
  mono : ∀ {j n n' O}, Big j n O → n' ≤ n → Big j n' O
  /-- A bound for the number of fixed points of big sets of labels. -/
  fix : ℕ → ℕ
  card_fixed : ∀ {j n O}, Big j n O → (fixed (P j) (r j) O).card ≤ fix j
  bounded : ∀ j, ∃ m, ∀ n O, Big j n O → n ≤ m
  all : ∀ {j n}, n ≤ j → Big j n {d | d < N j}
  colour : ∀ {j n O}, Big j (n + 1) O → ∀ K : ℕ → Set ℕ, (∀ d ∈ O, ∃ i < C j, d ∈ K i) →
    ∃ i < C j, ∃ O' ⊆ O ∩ K i, Big j n O'
  prescribe : ∀ {j n O}, Big j (n + 2) O → ∀ s ⊆ Finset.range (P j), 2 * s.card ≤ j →
    ∀ σ : ℕ → Prop, (∀ d ∈ O, ∀ p ∈ s ∩ fixed (P j) (r j) O, r j d p ↔ σ p) →
      ∃ O' ⊆ {d | d ∈ O ∧ ∀ p ∈ s, r j d p ↔ σ p}, Big j n O'
  remove : ∀ {j n O}, Big j (n + 1) O → ∀ a, ∃ O' ⊆ O, a ∉ O' ∧ Big j n O'

end TopologyByExample.Forcing.MeasuredQSet
