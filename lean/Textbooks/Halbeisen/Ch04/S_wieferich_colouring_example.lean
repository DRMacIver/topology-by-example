/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.S.wieferich_colouring_example: the Wieferich colouring of the primes

This item colours the primes with two colours, colour `0` for the Wieferich primes and colour `1` for the
other primes, and observes that one of the two colour classes `H₀` (the Wieferich primes) and `H₁` (the
other primes) is infinite, which gives an infinite homogeneous set. The colouring is a colouring of
singletons, so it is recorded as a total function on finite sets (`wieferichColouring`), whose values on
singletons are the book's colours; only its values on `[ℙ]^1` matter. The sets `H₀` and `H₁` are local
definitions, since only this item uses them. The recalled consequence of Fermat's little theorem that the
item relies on is stated in the separate item `4.S.fermat_little_recalled` and is not restated here.

Not formalized: the remark that it is not known which of `H₀` and `H₁` is infinite, and that only `1093` and
`3511` are known to lie in `H₀`. Both are statements about the state of knowledge, the first an open
problem (no formal content, class `NO_FORMAL_CONTENT`); no claim of the item is otherwise deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen 4.S.wieferich_colouring_example. The set `H₀` of Wieferich primes, the primes `p` with
`p ^ 2 ∣ 2 ^ (p - 1) - 1`. new. -/
def wieferichSet : Set ℕ :=
  {p | IsWieferichPrime p}

-- LOCAL DEF
/-- Halbeisen 4.S.wieferich_colouring_example. The set `H₁` of primes that are not Wieferich primes,
namely the primes outside `H₀`. new. -/
def nonWieferichSet : Set ℕ :=
  {p | p.Prime} \ wieferichSet

-- LOCAL DEF
open Classical in
/-- Halbeisen 4.S.wieferich_colouring_example. The colouring `π₁` of the primes, extended to a total
function on finite sets: a finite set gets colour `0` when it contains a Wieferich prime and colour `1`
otherwise. On a singleton `{p}` with `p` prime this is the book's colouring of `p`, and only the values on
`[ℙ]^1` matter. new. -/
noncomputable def wieferichColouring : Finset ℕ → Fin 2 :=
  fun x => if ∃ p ∈ x, IsWieferichPrime p then 0 else 1

/-- Halbeisen 4.S.wieferich_colouring_example. Of the two sets `H₀` and `H₁`, at least one is infinite;
this is the infinite pigeon-hole principle applied to the partition of the primes into these two sets. -/
theorem wieferichSet_or_nonWieferichSet_infinite :
    wieferichSet.Infinite ∨ nonWieferichSet.Infinite := by
  by_contra h
  rw [not_or, Set.not_infinite, Set.not_infinite] at h
  apply Nat.infinite_setOfPred_prime
  refine (h.1.union h.2).subset ?_
  intro p hp
  by_cases hw : IsWieferichPrime p
  · exact Or.inl hw
  · exact Or.inr ⟨hp, hw⟩

/-- Halbeisen 4.S.wieferich_colouring_example. There is an infinite set of primes that is homogeneous for
the Wieferich colouring `π₁` of singletons, that is, on which `π₁` is constant. -/
theorem exists_infinite_homogeneous_wieferich :
    ∃ H : Set ℕ, H ⊆ {p | p.Prime} ∧ H.Infinite ∧ IsHomogeneous wieferichColouring 1 H := by
  rcases wieferichSet_or_nonWieferichSet_infinite with h | h
  · refine ⟨wieferichSet, fun p hp => hp.1, h, ?_⟩
    unfold IsHomogeneous IsMonochromatic
    refine ⟨0, fun x hx => ?_⟩
    obtain ⟨hsub, hcard⟩ := hx
    obtain ⟨a, rfl⟩ := Finset.card_eq_one.mp hcard
    have ha : IsWieferichPrime a := hsub (Finset.mem_coe.mpr (Finset.mem_singleton_self a))
    unfold wieferichColouring
    exact ite_eq_left ⟨a, Finset.mem_singleton_self a, ha⟩
  · refine ⟨nonWieferichSet, fun p hp => hp.1, h, ?_⟩
    unfold IsHomogeneous IsMonochromatic
    refine ⟨1, fun x hx => ?_⟩
    obtain ⟨hsub, hcard⟩ := hx
    obtain ⟨a, rfl⟩ := Finset.card_eq_one.mp hcard
    have ha : a ∈ nonWieferichSet := hsub (Finset.mem_coe.mpr (Finset.mem_singleton_self a))
    have ha' : ¬ IsWieferichPrime a := ha.2
    unfold wieferichColouring
    refine ite_eq_right ?_
    rintro ⟨p, hp, hw⟩
    rw [Finset.mem_singleton] at hp
    subst hp
    exact ha' hw

end Halbeisen
