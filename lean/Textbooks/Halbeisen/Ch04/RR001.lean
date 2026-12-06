/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen, Related Result 1: Ramsey numbers

This file records the claims that the Related Result makes about the Ramsey numbers `R(n, m)`. Picture a
party: `R(n, m)` is the smallest guest count `N` that forces, whatever the handshakes, either a group of `n`
guests in which everyone has shaken hands with everyone else or a group of `m` guests with no handshake inside
it. Two-colourings of the pairs of people stand for the handshake pattern, colour `1` for
a handshake and colour `0` for none, and the people are the numbers below `N`, so the definitions use
`finSubsets` of `Set.Iio N` from the glossary. The existence of the Ramsey numbers is recorded as a claim
(it follows from the Finite Ramsey Theorem, which the Related Result cites rather than proves here).
The two local definitions `IsRamseyParty` and `partyRamseyNumber` are the Lean rendering of the notion of the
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
none), some `n` of them are joined by colour `1` throughout or some `m` of them by colour `0` throughout. -/
def IsRamseyParty (N n m : ℕ) : Prop :=
  ∀ π : Finset ℕ → Fin 2,
    (∃ H ∈ finSubsets (Set.Iio N) n, ∀ x ∈ finSubsets (H : Set ℕ) 2, π x = 1) ∨
      (∃ H ∈ finSubsets (Set.Iio N) m, ∀ x ∈ finSubsets (H : Set ℕ) 2, π x = 0)

-- LOCAL DEF
/-- Halbeisen, Related Result 1 (the Ramsey number `R(n, m)`). The least number of people `N` for which
`IsRamseyParty N n m` holds. The set of such `N` is nonempty by the existence claim below, so the value is
the least such number and not the junk value of `sInf` on an empty set. Chapter 12's glossary `ramseyNumber q r p`
is the diagonal number `R^q_r(p)`, one size `p` for every colour, so it has no counterpart for `n ≠ m` and this
local definition stays. On the diagonal the two agree for every `n`, degenerate cases included:
`partyRamseyNumber n n = ramseyNumber 2 2 n`, since both are the least `N` such that every two-colouring of the
pairs below `N` has an `n`-element set on whose pairs the colouring is constant. -/
noncomputable def partyRamseyNumber (n m : ℕ) : ℕ :=
  sInf {N : ℕ | IsRamseyParty N n m}

/-- Halbeisen, Related Result 1. Every Ramsey number is defined: for all `n` and `m` some `N` satisfies
`IsRamseyParty N n m` (by the Finite Ramsey Theorem). -/
def RelatedResult.ramsey_numbers_exist : Prop :=
  ∀ n m : ℕ, ∃ N : ℕ, IsRamseyParty N n m

/-- Halbeisen, Related Result 1. The Ramsey number `R(2, 3)` equals `3`; the book calls this easy. -/
def RelatedResult.ramsey_two_three : Prop :=
  partyRamseyNumber 2 3 = 3

/-- Halbeisen, Related Result 1. More generally, `R(2, n)` equals `n` for every `n`. -/
def RelatedResult.ramsey_two_general : Prop :=
  ∀ n : ℕ, partyRamseyNumber 2 n = n

/-- Halbeisen, Related Result 1. The Ramsey number `R(3, 3)` equals `6` (an exercise in the book). -/
def RelatedResult.ramsey_three_three : Prop :=
  partyRamseyNumber 3 3 = 6

end Halbeisen
