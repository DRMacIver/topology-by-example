/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch29

/-!
# Halbeisen 29.3: K-Lusin sets and concentrated sets of size continuum

The statement says that a K-Lusin set of cardinality `𝔠` exists exactly when a concentrated set of
cardinality `𝔠` exists. Both notions are glossary definitions for subsets of the Baire space `ℕ → ℕ`:
`IsKLusinSet` (uncountable, with countable intersection with every compact set) and `IsConcentrated`
(concentrated on some countable dense set). The cardinality is `Cardinal.mk` of the set, compared with
`Cardinal.continuum`. The book's proof, which passes through a homeomorphism between the Baire space
minus a countable dense set and the Baire space, is not formalized here; the statement is recorded with
an unfilled proof for the statement stage.

Only the equivalence is stated. The homeomorphism that the book leaves to the reader is part of the
proof, not a separate claim, and nothing is deferred from this item.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 29.3. Existence of a K-Lusin subset of the Baire space of size `𝔠` is equivalent to
existence of a concentrated subset of size `𝔠`: one witness type yields the other. -/
theorem exists_kLusinSet_card_continuum_iff_exists_concentrated_card_continuum :
    (∃ X : Set (ℕ → ℕ), IsKLusinSet X ∧ Cardinal.mk ↥X = Cardinal.continuum) ↔
      ∃ X : Set (ℕ → ℕ), IsConcentrated X ∧ Cardinal.mk ↥X = Cardinal.continuum := by
  sorry

end Halbeisen
