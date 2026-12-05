/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.1: no ordinal is an element of itself

The item says that an ordinal is never a member of itself. Ordinals are pure sets, so the statement is
made on `ZFSet`, with the class `Ω` of all ordinals rendered as the glossary's `omegaClass`
(`α ∈ Ω` is `α.IsOrdinal`). Only the sets in `Ω` are claimed to satisfy the non-membership, as the book
states it; no hypothesis is added.

The book's proof is not formalized here; it is left for the proof stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.1. An ordinal is not an element of itself. -/
theorem not_mem_self_of_mem_omegaClass (α : ZFSet.{u}) (hα : α ∈ omegaClass.{u}) : α ∉ α := by
  sorry

end Halbeisen
