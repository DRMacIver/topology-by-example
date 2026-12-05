/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.2: a dual form of Ramsey's theorem bounding the Hales–Jewett function

The item compares the Hales–Jewett number `HJ(n + 1, r)` with a Ramsey number. Put `l = HJ(n, r)`,
`a = (n + 1)^l - n^l`, `k = r^a` and `m = R^{2l-1}_k(2l)`; the claim is that `HJ(n + 1, r) < m`. The Lean statement
uses the glossary functions `halesJewettFunction` and `ramseyNumber`, with `l`, `a` and `k` as variables fixed by
equations, so that each is exactly the book's value.

Both glossary functions are least-element functions that take the junk value `0` when no bound exists, so the
statement takes the two existence results the book relies on as explicit hypotheses. The first, `hHJ`, is the
Hales–Jewett theorem (Theorem 12.1) for all positive `n` and `r`, with the positive bound it provides; it is needed
for both `HJ(n, r)` and `HJ(n + 1, r)`. The second, `hRam`, is the Finite Ramsey Theorem (Chapter 4) in the form
that a Ramsey bound exists whenever `0 < q ≤ p` and `0 < s`; it is needed for `R^{2l-1}_k(2l)`. The positivity
`0 < n` and `0 < r` is the book's standing hypothesis. The book's proof is not formalized here and is not stated.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 12.2. For positive `n` and `r`, with `l = HJ(n, r)`, `a = (n + 1)^l - n^l` and `k = r^a`, the
Hales–Jewett number `HJ(n + 1, r)` is strictly less than the Ramsey number `R^{2l-1}_k(2l)`. -/
theorem halesJewettFunction_succ_lt_ramseyNumber
    (hHJ : ∀ n s : ℕ, 0 < n → 0 < s → ∃ l : ℕ, 0 < l ∧ IsHalesJewettBound n s l)
    (hRam : ∀ q s p : ℕ, 0 < q → q ≤ p → 0 < s → ∃ m : ℕ, IsRamseyBound q s p m)
    (n r l a k : ℕ) (hn : 0 < n) (hr : 0 < r)
    (hl : l = halesJewettFunction n r)
    (ha : a = (n + 1) ^ l - n ^ l)
    (hk : k = r ^ a) :
    halesJewettFunction (n + 1) r < ramseyNumber (2 * l - 1) k (2 * l) := by
  sorry

end Halbeisen
