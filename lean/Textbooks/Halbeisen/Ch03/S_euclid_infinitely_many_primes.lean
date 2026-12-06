/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.euclid_infinitely_many_primes: above every prime there is a larger prime

This item is a remark in the notes, attributing to Euclid the fact that for every prime number there is a
larger prime number. The formalization states exactly that claim for natural numbers, with the hypothesis that
the given number is prime. The book gives no proof, and the attribution to Euclid's Book IX is historical, not a
deferred part of the claim. The claim is a classical theorem, and Mathlib proves it as `Nat.exists_infinite_primes`
(every natural number is at most some prime). The proof here will use that lemma.

This is a natural-number statement, at the level of the plain numbers of the book, so the statement uses `ℕ`
and Lean's `Nat.Prime` rather than any set-level notion. Nothing in the item is deferred, and no
degenerate-case hypothesis is needed.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 3.S.euclid_infinitely_many_primes. For every prime natural number there is a strictly larger
prime natural number. -/
theorem exists_prime_gt_of_prime (p : ℕ) (hp : p.Prime) : ∃ q : ℕ, q.Prime ∧ p < q := by
  -- The argument below works for every natural number `p`; primality of `p` is not needed.
  have _hp_is_prime : p.Prime := hp
  obtain ⟨q, hqp, hq⟩ := Nat.exists_infinite_primes (p + 1)
  exact ⟨q, hq, by omega⟩

end Halbeisen
