/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.S.ramsey_finite_cofinite: finite and cofinite families have the Ramsey property

The item makes three claims about families of infinite subsets of `ω`, using Chapter 4's Ramsey property
`HasRamseyProperty`. Every finite family `𝒜 ⊆ [ω]^ω` has the Ramsey property; so does every cofinite one, meaning
that `[ω]^ω \ 𝒜` is finite; and there is some family `𝒜 ⊆ [ω]^ω` without the Ramsey property. The book points for
the last claim to Chapter 6 and Related Result 45, but no proof is given in this item, and the statement here is
the bare existence claim. The item has no deferred parts. Each claim is its own theorem, stated over `Set ℕ` with the
glossary's `infSubsets`, so every family is a family of infinite subsets of `ω`, as the book requires.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 10.S.ramsey_finite_cofinite. A finite family of infinite subsets of `ω` has the Ramsey property. -/
theorem ramsey_property_of_finite (𝒜 : Set (Set ℕ)) (h𝒜 : 𝒜 ⊆ infSubsets (univ : Set ℕ))
    (hfin : 𝒜.Finite) : HasRamseyProperty 𝒜 := by
  sorry

/-- Halbeisen 10.S.ramsey_finite_cofinite. A cofinite family of infinite subsets of `ω`, meaning one whose
complement inside `[ω]^ω` is finite, has the Ramsey property. -/
theorem ramsey_property_of_cofinite (𝒜 : Set (Set ℕ)) (h𝒜 : 𝒜 ⊆ infSubsets (univ : Set ℕ))
    (hcofin : (infSubsets (univ : Set ℕ) \ 𝒜).Finite) : HasRamseyProperty 𝒜 := by
  sorry

/-- Halbeisen 10.S.ramsey_finite_cofinite. Not every family of infinite subsets of `ω` has the Ramsey property. -/
theorem exists_not_ramsey_property :
    ∃ 𝒜 : Set (Set ℕ), 𝒜 ⊆ infSubsets (univ : Set ℕ) ∧ ¬ HasRamseyProperty 𝒜 := by
  sorry

end Halbeisen
