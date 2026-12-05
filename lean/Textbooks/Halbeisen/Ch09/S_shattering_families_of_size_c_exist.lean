/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.S.shattering_families_of_size_c_exist: shattering families of size the continuum

The item asserts that shattering families whose cardinality is the continuum exist. In Lean a shattering
family is a set `H : Set (Set (Set ℕ))` satisfying the glossary predicate `IsShatteringFamily`, which
requires each member to be a mad family of cardinality `𝔠` and every infinite subset of ω to be shattered
by some member; its cardinality is `#H`. The claim is therefore the existence statement below, with the
cardinality written as `Cardinal.continuum`. The statement is existential because the item asserts only
that such a family exists; no named object is given.

No claim of the item is deferred, and no hypothesis is added. The book's sketch of the argument (choose
two disjoint pieces inside each infinite set and extend them to a mad family of size `𝔠`) is the proof
stage's concern and is not part of the statement. The Mathlib library has no counterpart of the notions
involved, so the statement uses the glossary definitions only.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 9.S.shattering_families_of_size_c_exist. There is a shattering family whose cardinality is
the continuum. -/
theorem exists_shatteringFamily_card_continuum :
    ∃ H : Set (Set (Set ℕ)), IsShatteringFamily H ∧ #H = Cardinal.continuum := by
  sorry

end Halbeisen
