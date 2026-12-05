/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.14: a mad family of size continuum whose members are homogeneous for a given colouring

The item states that for every 2-colouring of the 2-element subsets of `ω` there is a mad family of
cardinality `𝔠` each of whose members is homogeneous for the colouring. The colouring is a total function
`Finset ℕ → Fin 2`, of which only the values on two-element sets are used; homogeneity is the glossary's
`IsHomogeneous` with `n = 2`, and the mad family is the glossary's `IsMADFamily`. The book's homogeneity
carries an infiniteness condition that the glossary notion drops, so the statement restores it explicitly
for each member (`H.Infinite`); the members of a mad family are infinite in any case.

The book's proof uses Ramsey's theorem and a transfinite construction; the proof is not formalized here, and
the item is stated with no deferred part.

No degenerate-case hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 9.14. For every colouring `π` of the 2-element subsets of `ω` with two colours there is a mad
family of cardinality `𝔠` each of whose members is an infinite set homogeneous for `π`. -/
theorem exists_mad_family_homogeneous_for_colouring (π : Finset ℕ → Fin 2) :
    ∃ A : Set (Set ℕ), IsMADFamily A ∧ #A = Cardinal.continuum ∧
      ∀ H ∈ A, H.Infinite ∧ IsHomogeneous π 2 H := by
  sorry

end Halbeisen
