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
`IsFilterInInfSubsets F`, as the glossary's dropped-condition record requires. The proof is the book's: a set
whose complement is in `F` is disjoint from that member, and conversely the complement of a set that misses a
member of `F` is a member of `F`. The argument is carried out in the glossary's basic API lemma.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.0. For a filter `F` on `ω` all of whose members are infinite, a set `x` belongs to `F⁺`
exactly when `x` meets every member of `F`. -/
theorem positiveSets_iff_meets_members {F : Filter ℕ} (hF : IsFilterInInfSubsets F) (x : Set ℕ) :
    x ∈ positiveSets F ↔ ∀ z ∈ F, (x ∩ z).Nonempty := by
  have _hmem := hF
  exact mem_positiveSets_iff F x

end Halbeisen
