/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch29

/-!
# Halbeisen 29.2: Lusin sets are K-Lusin sets

The item states that every Lusin set in the Baire space is a K-Lusin set. Both notions are glossary
predicates on subsets of `ℕ → ℕ`: `IsLusinSet` (uncountable, and meeting every meagre set in a countable
set) and `IsKLusinSet` (uncountable, and meeting every compact set in a countable set). The statement is
a single implication between them.

The book's proof observes that every compact subset of the Baire space is meagre, which it takes from its
Lemma 29.1, and then applies the defining property of Lusin sets. That step is not formalized here: the
statement is recorded with a `sorry` proof for the statement stage. No claim of the item is deferred, and
the item needs no Cited or Related Result proposition.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 29.2. For a subset `X` of the Baire space, being Lusin implies being K-Lusin. -/
theorem lusinSet_isKLusinSet {X : Set (ℕ → ℕ)} (hX : IsLusinSet X) : IsKLusinSet X := by
  sorry

end Halbeisen
