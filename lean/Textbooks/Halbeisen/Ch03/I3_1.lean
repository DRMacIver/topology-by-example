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

The proof is the book's: a supposed element `α ∈ α` makes `{α}` a non-empty set with a `∈`-minimal
element, which must be `α`, yet `α ∈ α` refutes minimality. It uses only the foundation of `ZFSet`, so the
hypothesis `α ∈ Ω` is not needed for it.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.1. An ordinal is not an element of itself. -/
theorem not_mem_self_of_mem_omegaClass (α : ZFSet.{u}) (hα : α ∈ omegaClass.{u}) : α ∉ α := by
  -- The argument uses only foundation, so the membership hypothesis is not needed; it is named here only
  -- so that the unused-variable linter sees it referenced.
  have _unused := hα
  intro hself
  -- The singleton `{α}` is non-empty, so it has a `∈`-minimal element `z`; that element is `α`.
  obtain ⟨z, hz, hmin⟩ := ZFSet.mem_wf.has_min {y : ZFSet.{u} | y ∈ ({α} : ZFSet.{u})}
    ⟨α, ZFSet.mem_singleton.2 rfl⟩
  have hzα : z = α := ZFSet.mem_singleton.1 hz
  -- Minimality of `z = α` says `α ∉ z`, but `z = α` and `α ∈ α`.
  refine hmin α (ZFSet.mem_singleton.2 rfl) ?_
  rw [hzα]
  exact hself

end Halbeisen
