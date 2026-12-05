/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch20

/-!
# Halbeisen 20.S.t_omega1_aronszajn: the tree T_ω₁ has height ω₁ and countable branches and levels

The item states that, for the sequence of Lemma 20.5, the ordered set `(T_ω₁, <)` is a tree of height
`ω₁`, all of whose branches and all of whose levels are countable. The Lean takes the sequence as a
hypothesis `he : IsLemma205Sequence e`, and states the four clauses as four theorems about the
glossary's `TOmega1 e` with its order `tOmega1Lt e`: the tree property `OrderTree.IsOrderTree` (which
includes the chapter's standing root requirement), the height `OrderTree.height` being `omegaOneAt`,
the countability of every branch, and the countability of every level `OrderTree.level` (for every
ordinal index, as in the glossary's notion of an Aronszajn tree).

The book leaves the claim that `T_ω₁` is a tree to the reader; it is part of the statement and is
formalized here as well. Nothing is deferred. No degenerate-case hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 20.S.t_omega1_aronszajn. For the sequence of Lemma 20.5, `(T_ω₁, <)` is a tree. -/
theorem tOmega1_isOrderTree (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e) :
    OrderTree.IsOrderTree (tOmega1Lt e) := by
  sorry

/-- Halbeisen 20.S.t_omega1_aronszajn. For the sequence of Lemma 20.5, the tree `(T_ω₁, <)` has
height `ω₁`. -/
theorem tOmega1_height (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e) :
    OrderTree.height (tOmega1Lt e) = omegaOneAt := by
  sorry

/-- Halbeisen 20.S.t_omega1_aronszajn. For the sequence of Lemma 20.5, every branch of `(T_ω₁, <)` is
countable. -/
theorem tOmega1_branches_countable (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e) :
    ∀ b : Set (TOmega1 e), OrderTree.IsBranch (tOmega1Lt e) b →
      OrderTree.IsCountableBranch (tOmega1Lt e) b := by
  sorry

/-- Halbeisen 20.S.t_omega1_aronszajn. For the sequence of Lemma 20.5, every level of `(T_ω₁, <)` is
countable. -/
theorem tOmega1_levels_countable (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e) :
    ∀ α : Ordinal.{1}, (OrderTree.level (tOmega1Lt e) α).Countable := by
  sorry

end Halbeisen
