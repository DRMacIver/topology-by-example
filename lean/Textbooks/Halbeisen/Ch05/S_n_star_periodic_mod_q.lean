/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.n_star_periodic_mod_q: the numbers n* are periodic modulo q

The item is a remark in the main text about the numbers `n*`. For a positive integer `q` and every natural number `n`,
the numbers `n*` and `(n + q)*` are congruent modulo `q`. In particular, if `q` divides `n*`, then `q` divides `(n + q)*`.
The glossary's `nStar : ℕ → ℕ` is the counting function of `n*`, so each claim is stated about `nStar` with `q` a positive
natural number (the book's hypothesis `q > 0`). The two claims are stated as two theorems; the second is the
"in particular" clause. No degenerate-case hypothesis is added. Proofs are left for the proof stage. The item has no
deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 5.S.n_star_periodic_mod_q. For a positive integer `q` and every `n`, the numbers
`n*` and `(n + q)*` are congruent modulo `q`. -/
theorem nStar_modEq_nStar_add (q : ℕ) (hq : 0 < q) (n : ℕ) :
    Nat.ModEq q (nStar n) (nStar (n + q)) := by
  sorry

/-- Halbeisen 5.S.n_star_periodic_mod_q (the "in particular" clause). For a positive integer `q`
and every `n`, if `q` divides `n*`, then `q` divides `(n + q)*`. -/
theorem dvd_nStar_add_of_dvd_nStar (q : ℕ) (hq : 0 < q) (n : ℕ) (h : q ∣ nStar n) :
    q ∣ nStar (n + q) := by
  sorry

end Halbeisen
