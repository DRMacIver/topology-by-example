/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle047

/-!
# A scale of bounds for a three-coordinate grid

At stage i, points above the next scale value are exceptional if their
middle coordinate is at most the present scale value. We count the
first coordinates on which such an exception occurs.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.Alpha.Transversal.Band

open CardinalCharacteristics

/-- The grid, with the last coordinate indexing entries in a row. -/
abbrev D := (ℕ × ℕ) × ℕ

/-- A dominating scale whose later terms absorb any prescribed function
of the first two coordinates between successive values. -/
structure Fast (f : BoundingIndex → ℕ → ℕ) : Prop where
  /-- Every term is strictly increasing. -/
  strict : ∀ i, StrictMono (f i)
  /-- The scale increases strictly modulo finitely many coordinates. -/
  increasing : ∀ i j, i < j → ∀ᶠ n in atTop, f i n < f j n
  /-- Every function has an eventual upper bound in the scale. -/
  dominating : IsDominating (range f)
  /-- At each sufficiently late stage, the next value eventually
  bounds the given function below the present value. -/
  absorbs : ∀ g : ℕ × ℕ → ℕ, ∃ i, ∀ j ≥ i, ∀ᶠ n in atTop,
    ∀ k ≤ f j n, g (n, k) ≤ f j (n + 1)

/-- Each test has exceptional points at only finitely many first coordinates. -/
def Good (f : BoundingIndex → ℕ → ℕ) (A : Set D) : Prop :=
  ∀ i, {n | ∃ k m, ((n, k), m) ∈ A ∧ k ≤ f i n ∧ f i (n + 1) < m}.Finite

end TopologyByExample.Alpha.Transversal.Band
