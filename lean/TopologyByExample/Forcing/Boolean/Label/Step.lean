/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.BooleanAlgebra.Basic

/-!
# Preorders with Boolean values

A `Step` is a preorder on a set of labels whose comparisons take values in a Boolean algebra, with
a weakest label. It describes one stage of an iteration over the algebra of the stages before it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe v

namespace TopologyByExample.Forcing.Preparation

/-- An order specified by Boolean values. There is a weakest label 0. -/
structure Step (L : Type v) [Zero L] (B : Type*) [BooleanAlgebra B] where
  /-- Boolean value of "a is stronger than b". -/
  rel : L → L → B
  /-- A label always extends itself. -/
  refl : ∀ a, rel a a = ⊤
  /-- Comparisons compose. -/
  trans : ∀ a b c, rel a b ⊓ rel b c ≤ rel a c
  /-- The weakest condition. -/
  weakest : ∀ a, rel a 0 = ⊤

end TopologyByExample.Forcing.Preparation
