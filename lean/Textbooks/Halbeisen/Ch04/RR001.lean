/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen, Related Result 1: Ramsey numbers

This file records the claims that the Related Result makes about the Ramsey numbers `R(n, m)`. The number
`R(n, m)` is the least number of people that must be present so that `n` of them pairwise shook hands or `m`
of them pairwise did not. Two-colourings of the pairs of people stand for the handshake pattern, colour `1` for
a handshake and colour `0` for none, and the people are the numbers below `N`, so the definitions use
`finSubsets` of `Set.Iio N` from the glossary. The existence of the Ramsey numbers is recorded as a claim
(it follows from the Finite Ramsey Theorem, which the Related Result cites rather than proves here).
The two local definitions `IsRamseyParty` and `ramseyNumber` are the Lean rendering of the notion of the
Ramsey number; they are not in the chapter glossary because only this Related Result uses them. The
degenerate cases `n = 0` and `m = 0` need no extra hypothesis: the definitions give the stated values there
too. The Related Result's remarks on which Ramsey numbers are known, and its pointer to Radziszowski's table,
are not stated, since they are a literature pointer and not a mathematical claim.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

-- LOCAL DEF
/-- Halbeisen, Related Result 1 (local rendering of the party condition). `IsRamseyParty N n m` holds when, for
every way of colouring the pairs of the people `0, …, N - 1` with two colours (`1` for a handshake, `0` for
none), there are `n` people who pairwise shook hands or `m` people who pairwise did not. -/
def IsRamseyParty (N n m : ℕ) : Prop :=
  ∀ π : Finset ℕ → Fin 2,
    (∃ H ∈ finSubsets (Set.Iio N) n, ∀ x ∈ finSubsets (H : Set ℕ) 2, π x = 1) ∨
      (∃ H ∈ finSubsets (Set.Iio N) m, ∀ x ∈ finSubsets (H : Set ℕ) 2, π x = 0)

-- LOCAL DEF
/-- Halbeisen, Related Result 1 (the Ramsey number `R(n, m)`). The least number of people `N` for which
`IsRamseyParty N n m` holds. The set of such `N` is nonempty by the existence claim below, so the value is
the least such number and not the junk value of `sInf` on an empty set. -/
noncomputable def ramseyNumber (n m : ℕ) : ℕ :=
  sInf {N : ℕ | IsRamseyParty N n m}

/-- Halbeisen, Related Result 1. Ramsey numbers exist for all `n, m`: for all `n` and `m` there is a number
of people `N` such that `IsRamseyParty N n m` holds. -/
def RelatedResult.ramsey_numbers_exist : Prop :=
  ∀ n m : ℕ, ∃ N : ℕ, IsRamseyParty N n m

/-- Halbeisen, Related Result 1. It is easy to show that `R(2, 3) = 3`. -/
def RelatedResult.ramsey_two_three : Prop :=
  ramseyNumber 2 3 = 3

/-- Halbeisen, Related Result 1. In general `R(2, n) = n`, for every number `n`. -/
def RelatedResult.ramsey_two_general : Prop :=
  ∀ n : ℕ, ramseyNumber 2 n = n

/-- Halbeisen, Related Result 1. The book leaves it as an exercise to show that `R(3, 3) = 6`. -/
def RelatedResult.ramsey_three_three : Prop :=
  ramseyNumber 3 3 = 6

end Halbeisen
