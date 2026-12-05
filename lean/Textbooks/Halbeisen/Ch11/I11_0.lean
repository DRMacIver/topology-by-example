/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.0: positive sets and meeting every member of a filter

The item gives a second description of the positive sets `F⁺` of a filter `F` on `ω`: a set `x` is positive
exactly when it meets every member of `F`. The Lean `positiveSets F` is the family of sets whose complement is
not in `F`, and the book's standing condition that the filter lies in `[ω]^ω` is restored as the hypothesis
`IsFilterInInfSubsets F`, as the glossary's dropped-condition record requires. The book's short proof is not
formalised here; the theorem is stated with its proof pending.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.0. For a filter `F` on `ω` all of whose members are infinite, a set `x` belongs to `F⁺`
exactly when `x` meets every member of `F`. -/
theorem positiveSets_iff_meets_members {F : Filter ℕ} (hF : IsFilterInInfSubsets F) (x : Set ℕ) :
    x ∈ positiveSets F ↔ ∀ z ∈ F, (x ∩ z).Nonempty := by
  sorry

end Halbeisen
