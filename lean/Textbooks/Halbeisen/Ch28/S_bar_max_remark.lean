/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch28

/-!
# Halbeisen 28.S.bar_max_remark: the bar of a nonempty finite set is its maximum

The remark records, for a nonempty finite set `s` of naturals, that the bar `s̄` equals the maximum of `s`
and that the successor `s̄⁺` equals that maximum plus one. Both claims are stated as theorems about the
glossary notion `bar` (from Chapter 11) and `Finset.max'`, and the successor of a natural number is `n + 1`.
The same two claims already appear as the remark 11.S.bar_max; the statements here are separate theorems
with their own names, restating the Chapter 28 remark.

No notion of the item is dropped, and no degenerate-case hypothesis is needed: the nonemptiness hypothesis
is the book's own condition. The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 28.S.bar_max_remark. For a nonempty finite set `s` of naturals, the bar `s̄` is the maximum
of `s`. -/
theorem bar_eq_max_for_nonempty {s : Finset ℕ} (hs : s.Nonempty) :
    bar s = s.max' hs :=
  bar_eq_max' hs

/-- Halbeisen 28.S.bar_max_remark. For a nonempty finite set `s` of naturals, the successor `s̄⁺` of the bar
of `s` is the maximum of `s` plus one. -/
theorem bar_succ_eq_max_add_one_for_nonempty {s : Finset ℕ} (hs : s.Nonempty) :
    bar s + 1 = s.max' hs + 1 := by
  rw [bar_eq_max_for_nonempty hs]

end Halbeisen
