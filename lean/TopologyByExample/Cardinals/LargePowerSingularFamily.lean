/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ForcingBaseTwin006

/-!
# Binary branch families with small levels and simultaneous high splits

Use branches of length ω₁. The prefixes present at each countable level
number at most ℵ₁ even when the continuum is larger. On every large
family of finite tuples two members have high first splits wherever
their branches differ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set

namespace TopologyByExample.Cardinals.SingularTests

/-- The levels of the binary tree. -/
abbrev I := (aleph.{0} 1).ord.ToType

/-- A complete binary branch. -/
abbrev Branch := I → Bool

/-- Equal branches or a first split whose color reaches the given level. -/
def High (color : I → ℕ) (n : ℕ) (x y : Branch) : Prop :=
  ∀ i : I, (∀ j < i, x j = y j) → x i ≠ y i → n ≤ color i

/-- A family of branches with small levels and simultaneous high splits. -/
structure Family (μ : Cardinal.{0}) where
  /-- The coloring of the levels. -/
  color : I → ℕ
  /-- The selected branches. -/
  B : Set Branch
  /-- The size of the family. -/
  mk_B : #B = μ
  /-- Smallness of the levels. -/
  prefixes : ∀ i : I, #(range (fun x : B ↦ fun j : Iic i ↦ x.val j.val)) ≤ aleph 1
  /-- A simultaneous high split for each differing position in two tuples. -/
  rich : ∀ {J : Type} [Finite J] (E : Set (J → B)), aleph 1 < #E → ∀ n : ℕ,
    ∃ x ∈ E, ∃ y ∈ E, x ≠ y ∧ ∀ j, High color n (x j).val (y j).val

end TopologyByExample.Cardinals.SingularTests
