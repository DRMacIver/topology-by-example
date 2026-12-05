/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.S.fermat_little_recalled: Fermat's little theorem for base 2

This item recalls, without proof, a consequence of Fermat's Little Theorem used in the first example of the
chapter: every prime `p > 2` divides `2 ^ (p - 1) - 1`. The statement is formalized directly, with natural
number subtraction; no truncation occurs because `2 ^ (p - 1) ≥ 1`. The proof is omitted in the book as
obvious and is left to a later stage of this formalization.

No claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 4.S.fermat_little_recalled. For every prime `p > 2`, the number `p` divides `2 ^ (p - 1) - 1`. -/
theorem prime_dvd_two_pow_sub_one (p : ℕ) (hp : p.Prime) (hp2 : 2 < p) :
    p ∣ 2 ^ (p - 1) - 1 := by
  have hne : 2 ≠ p := by omega
  have hcop : Nat.Coprime 2 p := (Nat.coprime_primes Nat.prime_two hp).mpr hne
  exact Nat.dvd_of_mod_eq_zero (Nat.pow_card_sub_one_sub_one_mod_card hp hcop)

end Halbeisen
