/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerTree

/-!
# Branch families with simultaneous high splits

A family of binary branches has simultaneous high splits when any large
family of finite tuples has two members differing only at pairs with high
first splitting coordinates. We use this property to construct an ordered
set of neighbourhood tests with small cellularity in all finite powers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set

namespace TopologyByExample.Cardinals.BranchTests

/-- Coordinates of the first full binary tree with more than continuum many branches. -/
abbrev I := NodeTree.Coord

/-- An entire branch of the binary tree. -/
abbrev Branch := I → Bool

/-- Pairs of equal branches or pairs whose first split has color at least n. -/
def High (color : I → ℕ) (n : ℕ) (x y : Branch) : Prop :=
  ∀ i : I, (∀ j < i, x j = y j) → x i ≠ y i → n ≤ color i

/-- A family of successor size with simultaneous high splits in every finite power. -/
structure Family where
  /-- A coloring of the levels of the tree. -/
  color : I → ℕ
  /-- The selected branches. -/
  B : Set Branch
  /-- There are continuum-successor many selected branches. -/
  mk_B : #B = Order.succ 𝔠
  /-- Two distinct tuples with high first splits in every differing position. -/
  rich : ∀ {J : Type} [Finite J] (E : Set (J → B)), 𝔠 < #E → ∀ n : ℕ,
    ∃ x ∈ E, ∃ y ∈ E, x ≠ y ∧ ∀ j, High color n (x j).val (y j).val

end TopologyByExample.Cardinals.BranchTests
