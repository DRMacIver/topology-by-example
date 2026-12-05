/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.leq_reflexive_antisymmetry: the comparison of cardinalities is reflexive and transitive

The item records that the comparison of sizes is reflexive and transitive, and remarks that antisymmetry
(two sets, each no larger than the other, have the same size) also holds, as a consequence of the result
that follows it in the book. The formal statements are the two order properties, for the glossary notion
`CardLE` (Basic's `|A| ≤ |B|`, the sets living in types of one universe). Both are thin: they restate
Mathlib's `le_refl` and `le_trans` under `cardLE_iff`. The antisymmetry remark is not stated here; it is
the content of the following result of the book (Schröder–Bernstein, item 3.14), to be formalized there.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.leq_reflexive_antisymmetry. Every set is no larger than itself: the comparison of
sizes is reflexive. -/
theorem cardLE_refl {α : Type u} (A : Set α) : CardLE A A := by
  rw [cardLE_iff]

/-- Halbeisen 3.S.leq_reflexive_antisymmetry. If the first set is no larger than the second and the
second is no larger than the third, then the first is no larger than the third: the comparison of sizes
is transitive. -/
theorem cardLE_trans {α β γ : Type u} (A : Set α) (B : Set β) (C : Set γ) :
    CardLE A B → CardLE B C → CardLE A C := by
  intro hAB hBC
  rw [cardLE_iff] at hAB hBC ⊢
  exact le_trans hAB hBC

end Halbeisen
