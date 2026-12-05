/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.S.reaping_well_defined: the reaping number is well defined, at most the continuum, and uncountable

The item makes three claims about the reaping number `𝔯` of the glossary. First, the whole family of infinite
subsets of `ω` is reaping, so the least cardinality defining `𝔯` is taken over a nonempty set and `𝔯` is well
defined; the value is attained by a reaping family. Second, `𝔯 ≤ 𝔠`, witnessed by that family. Third, every
reaping family is uncountable, which the book derives from its Theorem 9.2 (`ℵ₁ ≤ 𝔟`) together with its
Theorem 9.4 (`𝔟 ≤ 𝔯`). Those two results are later items of this chapter and are not yet formalized here, so
the third claim is stated without hypotheses and its proof will use them.

The reaping property and the reaping number are the glossary's `IsReapingFamily` and `reapingNumber`. Uncountable
means not countable, in the book's sense of finite or countably infinite. No degenerate-case hypothesis is added,
and the item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 9.S.reaping_well_defined. The family of all infinite subsets of `ω` is reaping. -/
theorem infSubsets_isReapingFamily_of_item :
    IsReapingFamily (infSubsets (Set.univ : Set ℕ)) := by
  sorry

/-- Halbeisen 9.S.reaping_well_defined. The defining set of the reaping number is nonempty, so the reaping number
is well defined. -/
theorem reapingNumber_set_nonempty :
    Set.Nonempty {κ : Cardinal.{0} | ∃ R : Set (Set ℕ), IsReapingFamily R ∧ #R = κ} := by
  sorry

/-- Halbeisen 9.S.reaping_well_defined. The minimum defining the reaping number is attained: some reaping family
has cardinality exactly the reaping number. -/
theorem exists_reaping_family_card_eq_reapingNumber :
    ∃ R : Set (Set ℕ), IsReapingFamily R ∧ #R = reapingNumber := by
  sorry

/-- Halbeisen 9.S.reaping_well_defined. The reaping number is at most the continuum. -/
theorem reapingNumber_le_continuum_of_item : reapingNumber ≤ Cardinal.continuum := by
  sorry

/-- Halbeisen 9.S.reaping_well_defined. Every reaping family is uncountable. The book obtains this from
Theorem 9.2 and Theorem 9.4, which are not yet formalized here. -/
theorem reaping_family_not_countable {R : Set (Set ℕ)} (hR : IsReapingFamily R) :
    ¬ R.Countable := by
  sorry

end Halbeisen
