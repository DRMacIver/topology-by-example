/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen 22.S.meagre_ideal: the meagre sets of the Baire space form an ideal covering it by c sets

The item makes several claims about the family `meagreSets` of meagre subsets of the Baire space `ℕ → ℕ`, the
glossary's `IsBaireMeagre` family. The first two say that subsets of meagre sets are meagre and that countable
unions of meagre sets are meagre; from these the item concludes that the family is an ideal on the power set of
the Baire space, stated with Chapter 6's notion of an ideal of a Boolean algebra (which also asks that the whole
space is not in the family). The third says that the whole space is
not meagre; the book derives this from the Baire Category Theorem 22.3, which is not imported here because the
statement does not need it (the proof will use that item's file). The fourth says that every singleton is meagre,
and the fifth says that the whole space is covered by `𝔠` meagre sets. The glossary notions used are
`IsBaireMeagre`, `meagreSets`, `IsBooleanIdeal` and `Cardinal.continuum`; no notion used here drops a condition
the item relies on. Each claim is a separate theorem.

The fifth claim is read as a covering family of exactly `𝔠` meagre sets, the reading the book's singleton
argument provides. The weaker reading, a covering family of at most `𝔠` meagre sets, is a consequence of it, so
the strong form is the one stated. No degenerate-case hypothesis is added.

Not formalized: none. The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 22.S.meagre_ideal. A subset of a meagre subset of the Baire space is meagre. -/
theorem isBaireMeagre_of_subset {A B : Set (ℕ → ℕ)} (hAB : A ⊆ B) (hB : IsBaireMeagre B) :
    IsBaireMeagre A := by
  sorry

/-- Halbeisen 22.S.meagre_ideal. A countable union of meagre subsets of the Baire space is meagre. -/
theorem isBaireMeagre_sUnion {S : Set (Set (ℕ → ℕ))} (hS : S.Countable)
    (hA : ∀ A ∈ S, IsBaireMeagre A) : IsBaireMeagre (⋃₀ S) := by
  sorry

/-- Halbeisen 22.S.meagre_ideal. The family `meagreSets` of meagre subsets of the Baire space is an ideal on the
power set of the Baire space, in the sense of Chapter 6 (`IsBooleanIdeal` on the Boolean algebra
`Set (ℕ → ℕ)`; this notion includes that the whole space is not in the family). -/
theorem meagreSets_isIdeal : IsBooleanIdeal meagreSets := by
  sorry

/-- Halbeisen 22.S.meagre_ideal. The whole Baire space is not meagre; this is the Baire Category Theorem 22.3. -/
theorem univ_not_mem_meagreSets : (Set.univ : Set (ℕ → ℕ)) ∉ meagreSets := by
  sorry

/-- Halbeisen 22.S.meagre_ideal. Every singleton of the Baire space is meagre. -/
theorem singleton_mem_meagreSets (f : ℕ → ℕ) : ({f} : Set (ℕ → ℕ)) ∈ meagreSets := by
  sorry

/-- Halbeisen 22.S.meagre_ideal. The Baire space can be covered by `𝔠` meagre subsets of itself: there is a
family of exactly `𝔠` meagre sets whose union is the whole space. -/
theorem exists_cover_by_continuum_meagreSets :
    ∃ C : Set (Set (ℕ → ℕ)), C ⊆ meagreSets ∧ ⋃₀ C = Set.univ ∧
      Cardinal.mk C = Cardinal.continuum := by
  sorry

end Halbeisen
