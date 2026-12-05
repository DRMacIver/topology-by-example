/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.S.finite_colouring_no_infinite_homogeneous: finite colourings of fin(ω) without infinite homogeneous sets

The item asks whether, for every two-colouring of all finite subsets of `ω`, there must be an infinite
`H ⊆ ω` all of whose finite subsets have the same colour. The answer is negative, so the claim formalized here
is that some two-colouring `Finset ℕ → Fin 2` has no such `H`. The colouring is total, as the glossary
conventions require, and the homogeneity clause is stated with `Halbeisen.finSets H`, the book's `fin(H)`
(all finite subsets of `H`, including the empty set). The book's example colours a finite set blue when its
size is even and red otherwise; it is not formalized as a separate claim, since the item asserts only that
such a colouring exists.

No claim of the item is deferred, no degenerate-case hypothesis is added, and no local definition is needed.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 4.S.finite_colouring_no_infinite_homogeneous. There is a two-colouring of all finite subsets
of `ω` such that no infinite `H ⊆ ω` has all its finite subsets of one colour. -/
theorem exists_finite_colouring_no_infinite_homogeneous :
    ∃ π : Finset ℕ → Fin 2, ∀ H : Set ℕ, H.Infinite → ¬ ∃ c : Fin 2, ∀ x ∈ finSets H, π x = c := by
  refine ⟨fun x : Finset ℕ => if Even x.card then 0 else 1, fun H hH ⟨c, hc⟩ => ?_⟩
  fin_cases c
  · -- Colour `0` is refuted by a singleton from `H`, whose size is odd.
    obtain ⟨h, hh⟩ := hH.nonempty
    have hmem : ({h} : Finset ℕ) ∈ finSets H := by
      simp [finSets, hh]
    have := hc _ hmem
    simp at this
  · -- Colour `1` is refuted by the empty set, whose size is even.
    have hmem : (∅ : Finset ℕ) ∈ finSets H := by
      simp [finSets]
    have := hc _ hmem
    simp at this

end Halbeisen
