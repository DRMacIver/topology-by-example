/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen 14.9: many non-isomorphic Ramsey ultrafilters from MA(countable)

The item says that Martin's Axiom restricted to countable posets, MA(countable), yields a family of
`2 ^ 𝔠` Ramsey ultrafilters on `ω` that are pairwise non-isomorphic. The Lean statement takes
`MA(countable)` as the glossary predicate `MAProp` applied to the property "countable" of posets in
`Type`, and asserts the existence of a set `U` of ultrafilters on `ℕ` with the following properties: each
member is a Ramsey ultrafilter (`IsRamseyUltrafilter`, which includes freeness), the set has cardinality
`2 ^ 𝔠`, and any two distinct members are not isomorphic in the glossary sense (`IsomorphicUltrafilters`,
equality up to a bijection of `ω`). Cardinalities are compared at universe `0`, as the family consists of
ultrafilters on `ℕ`. The book's proof is not formalized in this file.

No degenerate-case hypothesis is added, and no unproved or cited result is used: the statement needs only
the hypothesis MA(countable). The book's proof uses Proposition 11.6 and the chain of implications among
the weak forms of MA, which belong to the proof stage and are not part of the statement.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 14.9. Martin's Axiom for countable posets, MA(countable), implies that there is a family
of `2 ^ 𝔠` Ramsey ultrafilters on `ω` such that no two distinct members of the family are isomorphic. -/
theorem exists_continuum_pow_pairwise_nonisomorphic_ramsey_ultrafilters
    (hMA : MAProp (fun (P : Type) [Preorder P] => Countable P)) :
    ∃ U : Set (Ultrafilter ℕ), (∀ u ∈ U, IsRamseyUltrafilter u) ∧
      Cardinal.mk U = (2 : Cardinal.{0}) ^ Cardinal.continuum.{0} ∧
      ∀ u ∈ U, ∀ v ∈ U, u ≠ v → ¬ IsomorphicUltrafilters u v := by
  sorry

end Halbeisen
