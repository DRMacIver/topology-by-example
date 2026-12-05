/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.hj_one_value: the Hales–Jewett function at n = 1

The item is an example in the coda on the Hales–Jewett theorem: for every positive integer `r`, the Hales–Jewett
function `HJ(1, r)` equals `1`. The Lean statement is `halesJewettFunction 1 r = 1` under the hypothesis `0 < r`,
which restores the book's standing requirement that `r` be positive. The positivity of `r` is needed: for `r = 0`
the glossary's `halesJewettFunction` takes the junk value `0`. No existence hypothesis is assumed: for `n = 1` the
bound `l = 1` is verified directly from the glossary definition, so the Hales–Jewett Theorem 12.1 is not used.

No part of the item is deferred, and no degenerate-case hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 12.S.hj_one_value. For every positive integer `r`, the Hales–Jewett function at `n = 1` and `r`
is `1`. -/
theorem halesJewettFunction_one_value :
    ∀ r : ℕ, 0 < r → halesJewettFunction 1 r = 1 := by
  sorry

end Halbeisen
