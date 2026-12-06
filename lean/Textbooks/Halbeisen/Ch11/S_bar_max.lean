/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.S.bar_max: the bar of a nonempty finite set is its maximum

The item notes that for a nonempty finite set `s` of naturals, the number `s̄` (the union of `s`, viewed as
a number) is the maximum of `s`, and hence the successor `s̄⁺` is the maximum plus one. The glossary's `bar`
is the union notion of the book, and the glossary's `bar_eq_max'` is the bridge to `Finset.max'`. The two
claims are stated separately, each as a theorem about the glossary notions. The successor of a natural
number `n` is `n + 1`, so the second claim reads `bar s + 1 = s.max' hs + 1`.

No degenerate-case hypothesis is added: the item concerns only nonempty sets, and the statements carry
the nonemptiness hypothesis `hs`. The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 11.S.bar_max. For a nonempty finite set `s` of naturals, the bar `s̄` is the maximum of `s`. -/
theorem bar_eq_max_of_nonempty {s : Finset ℕ} (hs : s.Nonempty) :
    bar s = s.max' hs :=
  bar_eq_max' hs

/-- Halbeisen 11.S.bar_max. For a nonempty finite set `s` of naturals, the successor `s̄⁺` of the bar
of `s` is the maximum of `s` plus one. -/
theorem bar_succ_eq_max_add_one_of_nonempty {s : Finset ℕ} (hs : s.Nonempty) :
    bar s + 1 = s.max' hs + 1 := by
  rw [bar_eq_max' hs]

end Halbeisen
