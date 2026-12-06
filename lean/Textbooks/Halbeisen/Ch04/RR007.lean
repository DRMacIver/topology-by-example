/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen, Related Result 7: Wieferich primes

This file records the claim the Related Result makes about the Wieferich primes: the two known ones, 1093 and
3511, are Wieferich primes, and no others are known below the bound `1.25 · 10^15`. The bound is written as a
natural number literal and the glossary predicate `IsWieferichPrime` is used unchanged. The Related Result's
open questions (whether there are infinitely many Wieferich primes, and whether there are infinitely many
non-Wieferich primes) and its historical remarks are not stated here. The "known" qualifier is read as the
claim that the two primes are the only ones below the bound, which rests on a computer search and is not proved
in this formalization.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 7. The Wieferich primes 1093 and 3511 are the only ones known below
`1.25 · 10^15`: both are Wieferich primes, and every Wieferich prime below that bound is one of them. -/
def RelatedResult.wieferich_primes_below_bound : Prop :=
  (IsWieferichPrime 1093 ∧ IsWieferichPrime 3511) ∧
    ∀ p : ℕ, IsWieferichPrime p → p < 1250000000000000 → p = 1093 ∨ p = 3511

end Halbeisen
