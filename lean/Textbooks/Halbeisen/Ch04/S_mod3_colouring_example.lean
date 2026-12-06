/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.S.mod3_colouring_example: a homogeneous set for a colouring of pairs of multiples of seven

In the second worked example, the 2-element sets of multiples of seven are coloured according to whether
`n ^ m + m ^ n + 1` is prime, and working modulo three produces a homogeneous set: the numbers `42 k + 14`.
In Lean the colouring `pi2Colouring` is a total function `Finset ℕ → Fin 2`. It gives colour `0` to a
finite set exactly when the set can be written as `{n, m}` with `n ^ m + m ^ n + 1` prime, and colour `1`
otherwise. On 2-element sets this is the book's rule (applied to all naturals, not only multiples of seven).
Since `{n, n} = {n}`, a singleton `{n}` gets colour `0` exactly when `2 n ^ n + 1` is prime (so `{0}` and
`{1}` get `0`, while `{2}` gets `1`); the empty set and sets of three or more elements get `1`. Only the
values on 2-element subsets of `mod3H` enter the statements below. The set of numbers `42 k + 14` is
`mod3H`.

The statements: `mod3H` consists of multiples of seven; it is infinite; for every pair `{n, m}` from it,
three divides `n ^ m + m ^ n + 1`, so the pair gets colour `1`; and `mod3H` is homogeneous for the colouring.
Infiniteness is stated on its own because the glossary's `IsHomogeneous` has no size condition, whereas the
book reserves the word for infinite sets here. The remark that a homogeneous set is not easy to spot at
first is motivation and is not formalized.

`pi2Colouring` and `mod3H` are constructions used only by this example and are marked `LOCAL DEF`. No claim
of the item is deferred and no degenerate-case hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen 4.S.mod3_colouring_example. The colouring `π₂`, made total on `Finset ℕ`: a finite set gets
colour `0` when it equals `{n, m}` for some naturals with `n ^ m + m ^ n + 1` prime, and colour `1` otherwise.
On 2-element sets (in particular on pairs of multiples of seven, the book's domain) this is the book's
colouring; the condition is symmetric in `n` and `m`. Because `n = m` is allowed, a singleton `{n}` gets
colour `0` when `2 n ^ n + 1` is prime; the empty set and sets with three or more elements get colour `1`.
These extra values play no role in the statements. -/
noncomputable def pi2Colouring (s : Finset ℕ) : Fin 2 :=
  by
    classical
    exact if ∃ n m : ℕ, s = {n, m} ∧ Nat.Prime (n ^ m + m ^ n + 1) then 0 else 1

-- LOCAL DEF
/-- Halbeisen 4.S.mod3_colouring_example. The set `H` of all numbers `42 k + 14` with `k ∈ ω`, the
homogeneous set of the example. -/
def mod3H : Set ℕ :=
  Set.range fun k : ℕ => 42 * k + 14

/-- Every member of `mod3H` is `42 k + 14` for some `k`, so it is congruent to `2` modulo `3`, even, and at
least `14`. -/
private theorem mod3H_props {x : ℕ} (hx : x ∈ mod3H) : x % 3 = 2 ∧ x % 2 = 0 ∧ 14 ≤ x := by
  obtain ⟨k, hk⟩ : ∃ k : ℕ, 42 * k + 14 = x := hx
  omega

/-- A power of a number congruent to `2` modulo `3`, with an even exponent, is congruent to `1` modulo `3`. -/
private theorem pow_mod_three_of_even {n m : ℕ} (hn : n % 3 = 2) (hm : m % 2 = 0) :
    n ^ m % 3 = 1 := by
  obtain ⟨t, rfl⟩ : ∃ t, m = 2 * t := ⟨m / 2, by omega⟩
  have h2 : n ^ 2 % 3 = 1 := by
    rw [Nat.pow_mod, hn]
  rw [pow_mul, Nat.pow_mod, h2, one_pow]
  norm_num

/-- For two members of `mod3H`, the number `n ^ m + m ^ n + 1` is divisible by three. -/
private theorem three_dvd_of_mem_mod3H {n m : ℕ} (hn : n ∈ mod3H) (hm : m ∈ mod3H) :
    3 ∣ n ^ m + m ^ n + 1 := by
  obtain ⟨hn3, hn2, _⟩ := mod3H_props hn
  obtain ⟨hm3, hm2, _⟩ := mod3H_props hm
  apply Nat.dvd_of_mod_eq_zero
  have h1 := pow_mod_three_of_even hn3 hm2
  have h2 := pow_mod_three_of_even hm3 hn2
  omega

/-- For two members of `mod3H`, the number `n ^ m + m ^ n + 1` is not prime, since it is divisible by three
and is larger than three. -/
private theorem not_prime_of_mem_mod3H {n m : ℕ} (hn : n ∈ mod3H) (hm : m ∈ mod3H) :
    ¬ Nat.Prime (n ^ m + m ^ n + 1) := by
  intro hp
  obtain ⟨_, _, hn14⟩ := mod3H_props hn
  obtain ⟨_, _, hm14⟩ := mod3H_props hm
  have hd := three_dvd_of_mem_mod3H hn hm
  have hle1 : n ≤ n ^ m := le_self_pow (by omega) (by omega)
  have hle2 : m ≤ m ^ n := le_self_pow (by omega) (by omega)
  rcases hp.eq_one_or_self_of_dvd 3 hd with h | h <;> omega

/-- Halbeisen 4.S.mod3_colouring_example. Every number `42 k + 14` is a multiple of seven, so `H` lies in
the domain `{7 l : l ∈ ω}` of the book's colouring. -/
theorem mod3H_subset_multiples_of_seven :
    mod3H ⊆ Set.range fun l : ℕ => 7 * l := by
  intro x hx
  obtain ⟨k, hk⟩ : ∃ k : ℕ, 42 * k + 14 = x := hx
  exact ⟨6 * k + 2, by show 7 * (6 * k + 2) = x; omega⟩

/-- Halbeisen 4.S.mod3_colouring_example. The set `H` of numbers `42 k + 14` is infinite (part of the
book's claim that it is homogeneous, since the book uses the word for infinite sets). -/
theorem mod3H_infinite : mod3H.Infinite :=
  Set.infinite_range_of_injective fun a b (h : 42 * a + 14 = 42 * b + 14) => by omega

/-- Halbeisen 4.S.mod3_colouring_example. Whenever `{n, m}` is a 2-element subset of `H`, three divides
`n ^ m + m ^ n + 1`. -/
theorem three_dvd_of_pair_mem_finSubsets_mod3H :
    ∀ n m : ℕ, ({n, m} : Finset ℕ) ∈ finSubsets mod3H 2 → 3 ∣ n ^ m + m ^ n + 1 := by
  intro n m hmem
  have hsub : (({n, m} : Finset ℕ) : Set ℕ) ⊆ mod3H := hmem.1
  exact three_dvd_of_mem_mod3H (hsub (by simp)) (hsub (by simp))

/-- Halbeisen 4.S.mod3_colouring_example. Every 2-element subset `{n, m}` of `H` gets colour `1` from
`pi2Colouring`. -/
theorem pi2Colouring_eq_one_of_pair_mem_finSubsets_mod3H :
    ∀ n m : ℕ, ({n, m} : Finset ℕ) ∈ finSubsets mod3H 2 → pi2Colouring {n, m} = 1 := by
  intro n m hmem
  have hsub : (({n, m} : Finset ℕ) : Set ℕ) ⊆ mod3H := hmem.1
  unfold pi2Colouring
  split_ifs with h
  · exfalso
    obtain ⟨a, b, hab, hp⟩ := h
    have haS : a ∈ ({n, m} : Finset ℕ) := by rw [hab]; simp
    have hbS : b ∈ ({n, m} : Finset ℕ) := by rw [hab]; simp
    exact not_prime_of_mem_mod3H (hsub (Finset.mem_coe.2 haS)) (hsub (Finset.mem_coe.2 hbS)) hp
  · rfl

/-- Halbeisen 4.S.mod3_colouring_example. `H` is homogeneous for `pi2Colouring` in size `2`: its 2-element
subsets all share one colour (namely `1`). Together with `mod3H_infinite` this is the book's claim. -/
theorem mod3H_isHomogeneous_pi2Colouring :
    IsHomogeneous pi2Colouring 2 mod3H := by
  unfold IsHomogeneous IsMonochromatic
  refine ⟨1, fun x hx => ?_⟩
  obtain ⟨n, m, _hnm, rfl⟩ := Finset.card_eq_two.1 hx.2
  exact pi2Colouring_eq_one_of_pair_mem_finSubsets_mod3H n m hx

end Halbeisen
