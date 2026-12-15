/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerTree

/-!
# Ordered tests for a layered Hausdorff space

The size of the ordinary label set determines the number of points.
The smaller parameter bounds cellularity by compatibility in finite
powers and bounds the Lindelöf degree by capture at special points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set

namespace TopologyByExample.Cardinals.Layers

/-- An ordered set of conditions giving countable tests at ordinary and special points. -/
structure Scheme (κ μ : Cardinal.{0}) where
  /-- The smaller parameter is infinite. -/
  countable_le : ℵ₀ ≤ κ
  /-- The smaller parameter is at most the number of points. -/
  le : κ ≤ μ
  /-- Ordinary labels. -/
  A : Type
  /-- Special labels. -/
  S : Type
  /-- Conditions. -/
  P : Type
  /-- Extension order, with stronger conditions larger. -/
  [ord : Preorder P]
  /-- A condition carrying no information. -/
  bot : P
  /-- Every condition extends the empty one. -/
  least : ∀ p : P, bot ≤ p
  /-- The conditions specifying each neighbourhood. -/
  test : (A ⊕ S) → ℕ → P
  /-- Tests grow stronger at higher levels. -/
  mono : ∀ x, Monotone (test x)
  /-- The tests of distinct labels eventually cannot hold at once. -/
  separate : ∀ x y, x ≠ y → ∃ n : ℕ, ∀ p, test x n ≤ p → test y n ≤ p → False
  /-- Every sufficiently large family of ordinary labels approximates a special label. -/
  capture : ∀ E : Set A, κ < #E → ∃ s : S, ∀ n, ∃ a ∈ E, ∃ m,
    test (.inr s) n ≤ test (.inl a) m
  /-- In every finite power two of any large family have a common extension. -/
  merge : ∀ {J : Type} [Finite J] (E : Set (J → P)), κ < #E →
    ∃ x ∈ E, ∃ y ∈ E, x ≠ y ∧ ∀ j, ∃ p, x j ≤ p ∧ y j ≤ p
  /-- The ordinary labels supply the desired size. -/
  mk_A : #A = μ
  /-- The set of special labels is small. -/
  mk_S : #S ≤ κ
  /-- The space of conditions is no larger than the ordinary labels. -/
  mk_P : #P ≤ μ

attribute [instance] Scheme.ord

end TopologyByExample.Cardinals.Layers
