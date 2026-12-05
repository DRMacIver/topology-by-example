/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch29

/-!
# Halbeisen 29.5: K-Lusin sets of size 𝔠 and the cardinals 𝔟 and 𝔡

The item says that a K-Lusin set of cardinality 𝔠 forces two equalities among the cardinal characteristics
of the Baire space: the bounding number 𝔟 is ω₁ and the dominating number 𝔡 is 𝔠. The statement is split into
its two claims, one theorem each, both assuming the existence of such a set. The Lean notions are
`IsKLusinSet` (K-Lusin set), `boundingNumber` and `dominatingNumber` from the glossary, with ω₁ written as
`Cardinal.aleph 1` and 𝔠 as `Cardinal.continuum`. The book's proof is not formalized here; the statements
are recorded with a `sorry` proof for the statement stage.

No hypothesis is added and no claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 29.5. Assuming a K-Lusin subset of the Baire space of size 𝔠 exists, the bounding number 𝔟 is ω₁. -/
theorem boundingNumber_eq_aleph_one_of_exists_kLusinSet_card_continuum
    (h : ∃ X : Set (ℕ → ℕ), IsKLusinSet X ∧ Cardinal.mk X = Cardinal.continuum) :
    boundingNumber = Cardinal.aleph 1 := by
  sorry

/-- Halbeisen 29.5. Assuming a K-Lusin subset of the Baire space of size 𝔠 exists, the dominating number 𝔡 is 𝔠. -/
theorem dominatingNumber_eq_continuum_of_exists_kLusinSet_card_continuum
    (h : ∃ X : Set (ℕ → ℕ), IsKLusinSet X ∧ Cardinal.mk X = Cardinal.continuum) :
    dominatingNumber = Cardinal.continuum := by
  sorry

end Halbeisen
