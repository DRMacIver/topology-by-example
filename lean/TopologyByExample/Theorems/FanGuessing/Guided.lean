/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanGuessing.Principle

/-!
# Predicting finite readings along paths of countable ordinals

At each length we allow a finite list of possible readings of the word so far. We require
one path to meet countably many dense tests and to predict a given reading from some length
on. Each letter can delay the next increase of the bound on the number of alternatives.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter
open scoped Finset

namespace TopologyByExample.Capturing.Guided

open OrdinalCombinatorics (OmegaOne)

/-- A path in the tree of finite sequences of countable ordinals. -/
abbrev Path := ℕ → OmegaOne

/-- Agreement of the words of length `n`. -/
@[expose] def Prefix (n : ℕ) (p q : Path) : Prop := ∀ i < n, p i = q i

/-- A function of the word of length `n` alone. -/
@[expose] def Local {α : Type} (f : Path → ℕ → α) : Prop :=
  ∀ p q n, Prefix n p q → f p n = f q n

/-- A dense set of words. -/
structure Dense (D : Path → ℕ → Prop) : Prop where
  /-- Membership depends only on the given word. -/
  onWord : Local D
  /-- Each word has an extension in the set. -/
  extend : ∀ p n, ∃ q m, n ≤ m ∧ Prefix n p q ∧ D q m

/-- The number of alternatives allowed at rate `c`. -/
@[expose] def width (c : ℕ) : ℕ := 2 ^ ((c + 1) * (c + 1))

/-- A bound which eventually dominates every fixed power of the width. -/
@[expose] def bound (c : ℕ) : ℕ := width c ^ (c + 1)

/-- The data supplied at a countable limit ordinal. -/
structure Prediction where
  /-- A path through the tree. -/
  path : Path
  /-- How fast the number of alternatives may grow. -/
  rate : ℕ → ℕ
  /-- The finite sets of alternatives. -/
  choices : ℕ → Finset (Finset ℕ)

/-- The width along `f` grows more slowly than every positive power of the index. -/
@[expose] def Slow (P : Prediction) (f : ℕ → ℕ) : Prop :=
  ∀ᶠ k in atTop, k ≤ f k → bound (P.rate (f k)) ≤ k

/-- Conditions at a height where prediction succeeds. -/
structure Valid (H : OmegaOne → ℕ) (P : Prediction) (δ : OmegaOne) : Prop where
  /-- The ordinal is a limit. -/
  limit : ∀ a < δ, ∃ d < δ, a < d
  /-- The even positions enumerate the smaller ordinals. -/
  below : ∀ i, P.path (2 * i) < δ
  /-- Every smaller ordinal occurs. -/
  lists : ∀ a < δ, ∃ i, P.path (2 * i) = a
  /-- Each sufficiently long word has large rate. -/
  grows : Tendsto P.rate atTop atTop
  /-- The choices obey the width bound. -/
  small : ∀ n, #(P.choices n) ≤ width (P.rate n)
  /-- A letter can delay the next increase. -/
  delay : ∀ i n, n ≤ H (P.path i) → P.rate n ≤ i

/-- **Prediction along paths.** For a reading, countably many dense tests and a family of
subsequences, some height closed under the given function satisfies all the requirements. -/
@[expose] def Principle : Prop :=
  ∃ H : OmegaOne → ℕ, (∀ n, ∃ a, n ≤ H a) ∧ ∃ T : OmegaOne → Prediction,
    ∀ (D : ℕ → Path → ℕ → Prop), (∀ j, Dense (D j)) →
    ∀ (Φ : Path → ℕ → Finset ℕ), Local Φ → (∀ p n, Φ p n ⊆ Finset.range n) →
    ∀ (g : OmegaOne → OmegaOne) (F : OmegaOne → ℕ → ℕ), ∃ δ, Valid H (T δ) δ ∧
      (∀ a < δ, g a < δ) ∧ (∀ d < δ, Slow (T δ) (F d)) ∧ (∀ j, ∃ n, D j (T δ).path n) ∧
      ∀ᶠ n in atTop, Φ (T δ).path n ∈ (T δ).choices n

theorem bound_mono : Monotone bound := by
  intro i j h
  have h' := Nat.succ_le_succ h
  exact (Nat.pow_le_pow_left (Nat.pow_le_pow_right (by decide : 0 < 2)
    (Nat.mul_le_mul h' h')) _).trans (Nat.pow_le_pow_right Nat.one_le_two_pow h')

end TopologyByExample.Capturing.Guided
