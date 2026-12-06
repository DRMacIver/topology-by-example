/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.pair_commutes: the unordered pair is symmetric

The item says that, for any two pure sets, the pair with members `x` and `y` equals the pair with members `y`
and `x`, and that this follows from the Axiom of Extensionality. The statement is about `ZFSet.{u}`, with the
pair `{x, y}` being Mathlib's `insert x {y}`. The claim is stated as its conclusion, without the extensionality
principle as a hypothesis: the principle holds in `ZFSet` (`ZFAx.extensionality_holds` in the chapter glossary),
so the conclusion is unconditional. No degenerate-case hypothesis is needed.

The item is a thin restatement of extensionality, so the proof is a short appeal to `ZFSet.ext`: both pairs have
the same members, and membership in a pair is a disjunction whose two sides may be swapped.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.pair_commutes. For any pure sets `x` and `y`, the pair `{x, y}` equals `{y, x}`. -/
theorem pair_commutes (x y : ZFSet.{u}) : ({x, y} : ZFSet.{u}) = {y, x} := by
  refine ZFSet.ext fun z => ?_
  simp only [ZFSet.mem_insert_iff, ZFSet.mem_singleton, or_comm]

end Halbeisen
