/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.n_star_small_values: small values of the counting function n-star

The item lists the first five values of the sequence `n*` (the number of repetition-free finite
sequences built from `n` distinct objects), namely `0* = 1`, `1* = 2`, `2* = 5`, `3* = 16` and
`4* = 65`, and then gives two decimal approximations, for `100*` and `256*`. The Lean glossary's
`nStar` is the count of repetition-free lists over `Fin n`, so each exact value is a statement
about `nStar` at a numeral.

Reading choice: the book's approximation sign is taken to mean that the value is correct to the
six significant figures printed, that is, the mantissa `2.53687` (resp. `2.33179`) is within
`5 * 10^-6` of the true mantissa. A stricter reading, that the printed digits are truncated, would
give a different statement and is not formalized here.

No claim of the item is deferred. The item's proof is omitted in the book as obvious and is left for
the proof stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 5.S.n_star_small_values. The value `0*` is `1`. -/
theorem nStar_value_zero : nStar 0 = 1 := by
  sorry

/-- Halbeisen 5.S.n_star_small_values. The value `1*` is `2`. -/
theorem nStar_value_one : nStar 1 = 2 := by
  sorry

/-- Halbeisen 5.S.n_star_small_values. The value `2*` is `5`. -/
theorem nStar_value_two : nStar 2 = 5 := by
  sorry

/-- Halbeisen 5.S.n_star_small_values. The value `3*` is `16`. -/
theorem nStar_value_three : nStar 3 = 16 := by
  sorry

/-- Halbeisen 5.S.n_star_small_values. The value `4*` is `65`. -/
theorem nStar_value_four : nStar 4 = 65 := by
  sorry

/-- Halbeisen 5.S.n_star_small_values. The value `100*` is approximately `2.53687 * 10^158`,
correct to the six significant figures printed (reading choice, see the module docstring). -/
theorem nStar_value_hundred_approx :
    |((nStar 100 : ℝ) / (10 : ℝ) ^ 158) - 2.53687| ≤ 5 / (10 : ℝ) ^ 6 := by
  sorry

/-- Halbeisen 5.S.n_star_small_values. The value `256*` is approximately `2.33179 * 10^507`,
correct to the six significant figures printed (reading choice, see the module docstring). -/
theorem nStar_value_two_hundred_fifty_six_approx :
    |((nStar 256 : ℝ) / (10 : ℝ) ^ 507) - 2.33179| ≤ 5 / (10 : ℝ) ^ 6 := by
  sorry

end Halbeisen
