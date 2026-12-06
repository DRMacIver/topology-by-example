/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch01

/-!
# Halbeisen 1.S.infinite_pigeon_hole_principle: the infinite pigeon-hole principle

The item states the infinite form of the pigeon-hole principle: given an infinite collection of
objects that receives a colouring from a finite palette, some colour is shared by infinitely many of them. The objects
form an infinite set `S` in an arbitrary type, the colouring is a total function into `Fin r`, and
the conclusion is that some colour class meets `S` in an infinite set. No glossary notion is needed,
and the statement is a plain Lean fact about `Set.Infinite`.

The degenerate case `r = 0` needs no extra hypothesis: an infinite `S` is nonempty, so no total
function into `Fin 0` exists, and the hypotheses are then contradictory.

Not formalized: the item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

universe u

/-- Halbeisen 1.S.infinite_pigeon_hole_principle. If an infinite set of objects is coloured with
finitely many colours, then some colour is given to infinitely many of the objects. -/
theorem infinite_pigeon_hole_principle {α : Type u} (S : Set α) (hS : S.Infinite) (r : ℕ)
    (f : α → Fin r) : ∃ i : Fin r, (S ∩ f ⁻¹' {i}).Infinite := by
  by_contra h
  push Not at h
  apply hS
  have hcover : S = ⋃ i : Fin r, (S ∩ f ⁻¹' {i}) := by
    ext x
    simp only [mem_iUnion, mem_inter_iff, mem_preimage, mem_singleton_iff]
    exact ⟨fun hx => ⟨f x, hx, rfl⟩, fun ⟨_, hx, _⟩ => hx⟩
  rw [hcover]
  exact Set.finite_iUnion h

end Halbeisen
