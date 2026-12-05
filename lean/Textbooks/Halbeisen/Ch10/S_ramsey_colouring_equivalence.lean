/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.S.ramsey_colouring_equivalence: colourings of the infinite sets and separating families

This unnumbered claim of the chapter states an equivalence between two existence statements. The first says
that some two-colouring of the infinite subsets of `ω` has no infinite homogeneous set. The second says that
some family `C` of infinite subsets of `ω` separates every infinite `x` in the following sense: inside `[x]^ω`
there is a member outside `C` and a member inside `C`. The two statements are linked by identifying a
colouring with the family of sets it colours `1`, which the glossary records as `colouringSet`. The
statement is formalized directly as an equivalence of two propositions and does not mention `colouringSet`.

Conventions. A colouring is a total function `Set ℕ → Fin 2`; only its values on the infinite subsets of `ω`
are used. A homogeneous set is an infinite `H ⊆ ω` on whose infinite subsets the colouring is constant. The
infiniteness of `H` is written out explicitly, because the glossary's `IsHomogeneous` carries no size
condition (see the chapter 4 glossary), and without it every finite set would count as homogeneous. The
family `C` is a subset of `[ω]^ω`, written out explicitly for the same reason. No degenerate-case
hypothesis is added.

No claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 10.S.ramsey_colouring_equivalence. There is a two-colouring of the infinite subsets of `ω`
with no infinite homogeneous set if and only if there is a family `C` of infinite subsets of `ω` such that
every infinite `x ⊆ ω` has an infinite subset outside `C` and an infinite subset inside `C`. -/
theorem colouring_no_homogeneous_iff_separating_set :
    (∃ π : Set ℕ → Fin 2,
        ¬ ∃ H ∈ infSubsets (univ : Set ℕ), ∃ c : Fin 2, ∀ x ∈ infSubsets H, π x = c) ↔
      ∃ C ⊆ infSubsets (univ : Set ℕ), ∀ x ∈ infSubsets (univ : Set ℕ),
        ∃ y₀ ∈ infSubsets x, ∃ y₁ ∈ infSubsets x, y₀ ∉ C ∧ y₁ ∈ C := by
  sorry

end Halbeisen
