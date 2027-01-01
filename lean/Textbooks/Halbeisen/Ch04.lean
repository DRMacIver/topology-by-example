/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib.NumberTheory.LSeries.PrimesInAP
import Mathlib.Tactic.NormNum.Prime
import Halbeisen.Glossary.Ch04

/-!
# `Halbeisen.Ch04`

This module consolidates 36 items of the library, each in its own section, in dependency order:

* `Halbeisen.Ch04.I4_0`: Halbeisen 4.0: Ramsey's theorem
* `Halbeisen.Ch04.S_fermat_little_recalled`: Halbeisen 4.S.fermat_little_recalled: Fermat's little theorem for base 2
* `Halbeisen.Ch04.S_wieferich_colouring_example`: Halbeisen 4.S.wieferich_colouring_example: the Wieferich colouring of the primes
* `Halbeisen.Ch04.S_mod3_colouring_example`: Halbeisen 4.S.mod3_colouring_example: a homogeneous set for a colouring of pairs of multiples of seven
* `Halbeisen.Ch04.I4_1`: Halbeisen 4.1: pairs in an infinite set
* `Halbeisen.Ch04.S_seventeen_colouring_example`: Halbeisen 4.S.seventeen_colouring_example: a 17-colouring of the 9-element sets of primes
* `Halbeisen.Ch04.I4_2`: Halbeisen 4.2: Finite Ramsey theorem
* `Halbeisen.Ch04.I4_3`: Halbeisen 4.3: convex polygons in general position
* `Halbeisen.Ch04.I4_4`: Halbeisen 4.4: Schur's theorem
* `Halbeisen.Ch04.I4_5`: Halbeisen 4.5: large homogeneous sets in finite intervals
* `Halbeisen.Ch04.S_product_mod7_example`: Halbeisen 4.S.product_mod7_example: an infinite monochromatic product of sets of multiples
* `Halbeisen.Ch04.S_product_unbounded_example`: Halbeisen 4.S.product_unbounded_example: a 2-colouring of pairs of singletons with no infinite monochromatic product
* `Halbeisen.Ch04.I4_6`: Halbeisen 4.6: monochromatic products of finite sets
* `Halbeisen.Ch04.S_ramsey_original`: Halbeisen 4 (unnumbered: ramsey_original): Ramsey's original theorem
* `Halbeisen.Ch04.S_finite_colouring_no_infinite_homogeneous`: Halbeisen 4.S.finite_colouring_no_infinite_homogeneous: finite colourings of fin(ω) without infinite homogeneous sets
* `Halbeisen.Ch04.S_no_infinite_all_sizes_homogeneous`: Halbeisen 4.S.no_infinite_all_sizes_homogeneous: no infinite set is homogeneous for every size
* `Halbeisen.Ch04.I4_7`: Halbeisen 4.7: almost homogeneous sets for countably many colourings
* `Halbeisen.Ch04.S_finite_colouring_almost_homogeneous`: Halbeisen 4.S.finite_colouring_almost_homogeneous: one infinite set almost homogeneous for all sizes
* `Halbeisen.Ch04.S_almost_homogeneous_questions`: Halbeisen 4.S.almost_homogeneous_questions: almost homogeneous sets for countably many 2-colourings
* `Halbeisen.Ch04.S_going_to_infinite`: Halbeisen 4.S.going_to_infinite: colourings of pairs with infinitely many colours
* `Halbeisen.Ch04.S_infinite_colouring_no_homogeneous`: Halbeisen 4.S.infinite_colouring_no_homogeneous: a two-colouring of the infinite subsets of ω with no infinite homogeneous set
* `Halbeisen.Ch04.S_almost_equal_equivalence`: Halbeisen 4.S.almost_equal_equivalence: almost equality is an equivalence relation on `[ω]^ω`
* `Halbeisen.Ch04.S_ramsey_implies_doughnut`: Halbeisen 4.S.ramsey_implies_doughnut: the Ramsey property implies the doughnut property
* `Halbeisen.Ch04.S_doughnut_not_ramsey`: Halbeisen 4.S.doughnut_not_ramsey: families with the doughnut property but not the Ramsey property
* `Halbeisen.Ch04.S_schur_mod_p`: Halbeisen 4.S.schur_mod_p: Schur's solvability result for the Fermat equation modulo primes
* `Halbeisen.Ch04.RR000`: Halbeisen, Related Result 0: Canonical Ramsey theorem
* `Halbeisen.Ch04.RR001`: Halbeisen, Related Result 1: Ramsey numbers
* `Halbeisen.Ch04.RR002`: Halbeisen, Related Result 2: Monochromatic triangles in K_6-free graphs
* `Halbeisen.Ch04.RR003`: Halbeisen, Related Result 3: Hindman's theorem and the Milliken–Taylor theorem
* `Halbeisen.Ch04.RR004`: Halbeisen, Related Result 4: colourings of the Euclidean plane
* `Halbeisen.Ch04.RR005`: Halbeisen, Related Result 5: Finite colourings of ℚ
* `Halbeisen.Ch04.RR006`: Halbeisen, Related Result 6: symmetric monochromatic sets in the lattice `ℤ^n`
* `Halbeisen.Ch04.RR007`: Halbeisen, Related Result 7: Wieferich primes
* `Halbeisen.Ch04.RR008`: Halbeisen, Related Result 8: Sums and products
* `Halbeisen.Ch04.RR009`: Halbeisen, Related Result 9: sums and products of pairs of numbers
* `Halbeisen.Ch04.RR011`: Halbeisen, Related Result 11: applications of Ramsey theory to Banach spaces

The items collected here were written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews them and is responsible for them. This file was assembled by
`tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

section I4_0

/-!
## Halbeisen 4.0: Ramsey's theorem

For every number `n`, every positive number `r` of colours, every infinite set `S ⊆ ω`, and every colouring
of the `n`-element subsets of `S` with `r` colours, there is an infinite subset `H ⊆ S` on which the colouring
is constant on the `n`-element subsets of `H`. The colouring is a total function on finite sets, and the statement
only uses its values on `[S]^n`. The infinite sets are `infSubsets` and the homogeneity is `IsHomogeneous`, both
from the chapter glossary. No degenerate-case hypothesis is added: for `n = 0` every set is homogeneous, and the
statement holds as written.

The proof is by induction on `n`. The inductive step builds, for the colouring `π` of `(n+1)`-element sets, a
decreasing sequence of infinite sets together with a strictly increasing sequence of witnesses, and then applies
the pigeonhole principle to a colour attached to each witness.
-/

namespace Halbeisen

/-- The colouring `π` seen from the point `a`: a finite set `x` is sent to the colour of `x ∪ {a}`. -/
private def piAt {κ : Type} (π : Finset ℕ → κ) (a : ℕ) : Finset ℕ → κ :=
  fun x => π (insert a x)

/-- One step of the sequence construction: the next infinite set is the homogeneous set supplied by `Hf`, and the
next witness is the least element of that set above the current witness. -/
private noncomputable def seqStep_I4_0 (Hf : Set ℕ → ℕ → Set ℕ) (p : Set ℕ × ℕ) : Set ℕ × ℕ :=
  (Hf p.1 p.2, sInf {a | a ∈ Hf p.1 p.2 ∧ p.2 < a})

/-- The sequence of pairs `(S_i, a_i)`, starting from `(S, min S)`. -/
private noncomputable def seqPair (Hf : Set ℕ → ℕ → Set ℕ) (S : Set ℕ) : ℕ → Set ℕ × ℕ
  | 0 => (S, sInf S)
  | i + 1 => seqStep_I4_0 Hf (seqPair Hf S i)

/-- The sets of the sequence are infinite and each witness lies in its own set. -/
private theorem seqPair_spec {κ : Type} (π : Finset ℕ → κ) (n : ℕ) (Hf : Set ℕ → ℕ → Set ℕ)
    (hHf : ∀ S' a, S'.Infinite → a ∈ S' →
      Hf S' a ⊆ S' ∧ a ∉ Hf S' a ∧ (Hf S' a).Infinite ∧ IsMonochromatic (piAt π a) n (Hf S' a))
    (S : Set ℕ) (hS : S.Infinite) (i : ℕ) :
    (seqPair Hf S i).1.Infinite ∧ (seqPair Hf S i).2 ∈ (seqPair Hf S i).1 := by
  induction i with
  | zero => exact ⟨hS, Nat.sInf_mem hS.nonempty⟩
  | succ i ih =>
    obtain ⟨hinf, hmem⟩ := ih
    have hH := hHf _ _ hinf hmem
    have hne : {a | a ∈ Hf (seqPair Hf S i).1 (seqPair Hf S i).2 ∧ (seqPair Hf S i).2 < a}.Nonempty := by
      obtain ⟨b, hb, hlt⟩ := hH.2.2.1.exists_gt (seqPair Hf S i).2
      exact ⟨b, hb, hlt⟩
    exact ⟨hH.2.2.1, (Nat.sInf_mem hne).1⟩

/-- The sequence has the properties the book's argument uses: the sets decrease, the witnesses strictly increase,
and the witness of step `i` is not in the next set. -/
private theorem seqPair_succ {κ : Type} (π : Finset ℕ → κ) (n : ℕ) (Hf : Set ℕ → ℕ → Set ℕ)
    (hHf : ∀ S' a, S'.Infinite → a ∈ S' →
      Hf S' a ⊆ S' ∧ a ∉ Hf S' a ∧ (Hf S' a).Infinite ∧ IsMonochromatic (piAt π a) n (Hf S' a))
    (S : Set ℕ) (hS : S.Infinite) (i : ℕ) :
    (seqPair Hf S (i + 1)).1 ⊆ (seqPair Hf S i).1 ∧ (seqPair Hf S i).2 < (seqPair Hf S (i + 1)).2 := by
  have hi := seqPair_spec π n Hf hHf S hS i
  have hH := hHf _ _ hi.1 hi.2
  have hne : {a | a ∈ Hf (seqPair Hf S i).1 (seqPair Hf S i).2 ∧ (seqPair Hf S i).2 < a}.Nonempty := by
    obtain ⟨b, hb, hlt⟩ := hH.2.2.1.exists_gt (seqPair Hf S i).2
    exact ⟨b, hb, hlt⟩
  exact ⟨hH.1, (Nat.sInf_mem hne).2⟩

/-- The abstract core of the inductive step. Given sets `T i` decreasing with `T 0 = S`, witnesses `a i ∈ T i`
strictly increasing, and for each `i` the colouring `π` seen from `a i` constant on the `n`-subsets of `T (i+1)`,
pigeonhole over the colours of the steps yields a homogeneous set `a '' T'` for `π`. -/
private theorem homog_of_sequence {κ : Type} [Finite κ] (π : Finset ℕ → κ) (n : ℕ) (S : Set ℕ)
    (a : ℕ → ℕ) (T : ℕ → Set ℕ) (hT0 : T 0 = S) (hTmem : ∀ i, a i ∈ T i)
    (hTanti : ∀ i, T (i + 1) ⊆ T i) (ha : StrictMono a)
    (hcol : ∀ i, ∃ c : κ, ∀ x ∈ finSubsets (T (i + 1)) n, piAt π (a i) x = c) :
    ∃ H ⊆ S, H.Infinite ∧ IsMonochromatic π (n + 1) H := by
  have hanti : Antitone T := antitone_nat_of_succ_le hTanti
  choose τ hτ using hcol
  obtain ⟨c, hc⟩ := Finite.exists_infinite_fiber τ
  have hT' : (τ ⁻¹' {c}).Infinite := Set.infinite_coe_iff.1 hc
  refine ⟨a '' (τ ⁻¹' {c}), ?_, (Set.infinite_image_iff ha.injective.injOn).2 hT', c, ?_⟩
  · rintro _ ⟨i, -, rfl⟩
    have h := hanti (Nat.zero_le i) (hTmem i)
    rw [hT0] at h
    exact h
  · intro x hx
    have hxcard : x.card = n + 1 := hx.2
    have hxne : x.Nonempty := Finset.card_pos.1 (by omega)
    have hb : x.min' hxne ∈ x := Finset.min'_mem x hxne
    obtain ⟨i, hiT, hib⟩ := hx.1 (Finset.mem_coe.2 hb)
    have hτi : τ i = c := hiT
    have hy : x.erase (x.min' hxne) ∈ finSubsets (T (i + 1)) n := by
      refine ⟨fun e he => ?_, ?_⟩
      · have he' := Finset.mem_erase.1 (Finset.mem_coe.1 he)
        obtain ⟨m, hmT, rfl⟩ := hx.1 (Finset.mem_coe.2 he'.2)
        have hle : a i ≤ a m := by
          rw [hib]
          exact Finset.min'_le x _ he'.2
        have hne : a i ≠ a m := fun h => he'.1 (h.symm.trans hib)
        have him : i < m := ha.lt_iff_lt.1 (lt_of_le_of_ne hle hne)
        exact hanti (Nat.succ_le_of_lt him) (hTmem m)
      · rw [Finset.card_erase_of_mem hb, hxcard]
        rfl
    calc π x = π (insert (x.min' hxne) (x.erase (x.min' hxne))) := by rw [Finset.insert_erase hb]
      _ = piAt π (a i) (x.erase (x.min' hxne)) := by rw [piAt, hib]
      _ = τ i := hτ i _ hy
      _ = c := hτi

/-- Ramsey's theorem for an arbitrary finite set of colours, by induction on `n`. -/
private theorem ramsey_aux_I4_0 {κ : Type} [Finite κ] (n : ℕ) :
    ∀ (π : Finset ℕ → κ) (S : Set ℕ), S.Infinite → ∃ H ⊆ S, H.Infinite ∧ IsMonochromatic π n H := by
  induction n with
  | zero =>
    intro π S hS
    refine ⟨S, subset_rfl, hS, π ∅, fun x hx => ?_⟩
    have hx0 : x.card = 0 := hx.2
    rw [Finset.card_eq_zero.1 hx0]
  | succ n ih =>
    intro π S hS
    have hstep : ∀ S' a, S'.Infinite → a ∈ S' →
        ∃ H, H ⊆ S' ∧ a ∉ H ∧ H.Infinite ∧ IsMonochromatic (piAt π a) n H := by
      intro S' a hS' ha
      obtain ⟨H, hHsub, hHinf, hHmono⟩ :=
        ih (piAt π a) (S' \ {a}) (hS'.sdiff (Set.finite_singleton a))
      exact ⟨H, hHsub.trans Set.sdiff_subset, fun h => (hHsub h).2 rfl, hHinf, hHmono⟩
    choose! Hf hHsub hHnot hHinf hHmono using hstep
    have hHf : ∀ S' a, S'.Infinite → a ∈ S' →
        Hf S' a ⊆ S' ∧ a ∉ Hf S' a ∧ (Hf S' a).Infinite ∧ IsMonochromatic (piAt π a) n (Hf S' a) :=
      fun S' a h1 h2 => ⟨hHsub S' a h1 h2, hHnot S' a h1 h2, hHinf S' a h1 h2, hHmono S' a h1 h2⟩
    have hsp := seqPair_spec π n Hf hHf S hS
    have hsc := seqPair_succ π n Hf hHf S hS
    refine homog_of_sequence π n S (fun i => (seqPair Hf S i).2) (fun i => (seqPair Hf S i).1) rfl
      (fun i => (hsp i).2) (fun i => (hsc i).1)
      (strictMono_nat_of_lt_succ (fun i => (hsc i).2)) (fun i => hHmono _ _ (hsp i).1 (hsp i).2)

/-- Halbeisen 4.0. Ramsey's theorem: for any `n`, any positive number `r` of colours, any infinite `S ⊆ ω`
and any `r`-colouring of the `n`-element subsets of `S`, there is an infinite `H ⊆ S` that is homogeneous for
the colouring. -/
theorem exists_infSubset_homogeneous (n : ℕ) (r : ℕ) (hr : 0 < r) (S : Set ℕ)
    (hS : S ∈ infSubsets (Set.univ : Set ℕ)) (π : Finset ℕ → Fin r) :
    ∃ H ∈ infSubsets S, IsHomogeneous π n H := by
  have _ := hr
  have hSinf : S.Infinite := ((mem_infSubsets_nat Set.univ S).1 hS).2
  obtain ⟨H, hHS, hHinf, hHmono⟩ := ramsey_aux_I4_0 (κ := Fin r) n π S hSinf
  exact ⟨H, (mem_infSubsets_nat S H).2 ⟨hHS, hHinf⟩, hHmono⟩

end Halbeisen

end I4_0

section S_fermat_little_recalled

/-!
## Halbeisen 4.S.fermat_little_recalled: Fermat's little theorem for base 2

This item recalls, without proof, a consequence of Fermat's Little Theorem used in the first example of the
chapter: every prime `p > 2` divides `2 ^ (p - 1) - 1`. The statement is formalized directly, with natural
number subtraction; no truncation occurs because `2 ^ (p - 1) ≥ 1`. The proof is omitted in the book as
obvious and is left to a later stage of this formalization.

No claim of the item is deferred.
-/

namespace Halbeisen

/-- Halbeisen 4.S.fermat_little_recalled. For every prime `p > 2`, the number `p` divides `2 ^ (p - 1) - 1`. -/
theorem prime_dvd_two_pow_sub_one (p : ℕ) (hp : p.Prime) (hp2 : 2 < p) :
    p ∣ 2 ^ (p - 1) - 1 := by
  have hne : 2 ≠ p := by omega
  have hcop : Nat.Coprime 2 p := (Nat.coprime_primes Nat.prime_two hp).mpr hne
  exact Nat.dvd_of_mod_eq_zero (Nat.pow_card_sub_one_sub_one_mod_card hp hcop)

end Halbeisen

end S_fermat_little_recalled

section S_wieferich_colouring_example

/-!
## Halbeisen 4.S.wieferich_colouring_example: the Wieferich colouring of the primes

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

end S_wieferich_colouring_example

section S_mod3_colouring_example

/-!
## Halbeisen 4.S.mod3_colouring_example: a homogeneous set for a colouring of pairs of multiples of seven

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

end S_mod3_colouring_example

section I4_1

/-!
## Halbeisen 4.1: pairs in an infinite set

For every positive number `r`, every infinite subset `S` of `ω`, and every colouring of the
2-element subsets of `S` with `r` colours, there is an infinite subset `H` of `S` whose 2-element
subsets all receive one colour. This is the case `n = 2` of Ramsey's theorem. The colouring is a
total function on finite subsets of `ω`, and the statement mentions only its values on `[S]^2`.
Infinite subsets of `ω` are `Set ℕ` members of `infSubsets`, and monochromatic means
`IsMonochromatic` from the chapter glossary. The proof follows the book's diagonal construction:
a sequence of least elements, each with an infinite tail of constant colour, followed by one
pigeonhole step on the resulting colours.

No claim of this item is deferred.
-/

namespace Halbeisen

open Set

/-- Infinite pigeonhole: an infinite set of naturals splits into finitely many fibres of a colouring,
and one of the fibres is infinite. -/
private lemma exists_infinite_fiber_I4_1 {r : ℕ} {X : Set ℕ} (hX : X.Infinite) (f : ℕ → Fin r) :
    ∃ c : Fin r, (X ∩ f ⁻¹' {c}).Infinite := by
  by_contra h
  simp only [not_exists, Set.not_infinite] at h
  apply hX
  refine Set.Finite.subset (Set.finite_iUnion h) ?_
  intro x hx
  exact Set.mem_iUnion.mpr ⟨f x, hx, rfl⟩

/-- Halbeisen 4.1. For a positive number `r`, an infinite `S ⊆ ω` and an `r`-colouring of the
2-element subsets of `S`, some infinite `H ⊆ S` has all its 2-element subsets of one colour. -/
theorem exists_infinite_monochromatic_pairs (r : ℕ) (hr : 0 < r) (S : Set ℕ)
    (hS : S ∈ infSubsets (Set.univ : Set ℕ)) (π : Finset ℕ → Fin r) :
    ∃ H ∈ infSubsets S, IsMonochromatic π 2 H := by
  have hSinf : S.Infinite := ((mem_infSubsets_nat _ _).mp hS).2
  have : Nonempty (Fin r) := ⟨⟨0, hr⟩⟩
  -- One step of the diagonal construction: pick the least element `sInf S` and thin out the rest
  -- to an infinite set on which its colours to the other elements are constant.
  have step : ∀ T : Set ℕ, T.Infinite → ∃ T' : Set ℕ, ∃ ρ : Fin r,
      T'.Infinite ∧ T' ⊆ T \ {sInf T} ∧ ∀ b ∈ T', π {sInf T, b} = ρ := by
    intro T hT
    obtain ⟨c, hc⟩ := exists_infinite_fiber_I4_1 (hT.sdiff (Set.finite_singleton (sInf T)))
      (fun b => π {sInf T, b})
    exact ⟨_, c, hc, Set.inter_subset_left, fun b hb => hb.2⟩
  choose! f g hf using step
  -- The iterated sequence of infinite sets `S = T₀ ⊇ T₁ ⊇ ⋯`.
  have hinf : ∀ n, (f^[n] S).Infinite := by
    intro n
    induction n with
    | zero => exact hSinf
    | succ n ih => rw [Function.iterate_succ_apply']; exact (hf _ ih).1
  have hsub : ∀ n, f^[n + 1] S ⊆ f^[n] S \ {sInf (f^[n] S)} := by
    intro n
    rw [Function.iterate_succ_apply']
    exact (hf _ (hinf n)).2.1
  have hanti : Antitone (fun n => f^[n] S) :=
    antitone_nat_of_succ_le (fun n => Set.Subset.trans (hsub n) Set.sdiff_subset)
  obtain ⟨a, ha⟩ : ∃ a : ℕ → ℕ, ∀ n, a n = sInf (f^[n] S) := ⟨_, fun n => rfl⟩
  obtain ⟨ρ, hρ⟩ : ∃ ρ : ℕ → Fin r, ∀ n, ρ n = g (f^[n] S) := ⟨_, fun n => rfl⟩
  have hamem : ∀ n, a n ∈ f^[n] S := by
    intro n
    rw [ha n]
    exact Nat.sInf_mem (hinf n).nonempty
  have hstep : ∀ n, ∀ b ∈ f^[n + 1] S, π {a n, b} = ρ n := by
    intro n b hb
    rw [Function.iterate_succ_apply'] at hb
    rw [ha n, hρ n]
    exact (hf _ (hinf n)).2.2 b hb
  have hpair : ∀ m k, m < k → π {a m, a k} = ρ m := fun m k hmk =>
    hstep m (a k) (hanti (show m + 1 ≤ k from hmk) (hamem k))
  have hlt : ∀ m k, m < k → a m < a k := by
    intro m k hmk
    have hk : a k ∈ f^[m + 1] S := hanti (show m + 1 ≤ k from hmk) (hamem k)
    have hk' := hsub m hk
    rw [← ha m] at hk'
    have hne : a k ≠ a m := by simpa using hk'.2
    have hle : a m ≤ a k := by
      rw [ha m]
      exact Nat.sInf_le (hanti (Nat.le_succ m) hk)
    exact lt_of_le_of_ne hle (Ne.symm hne)
  have hmono : StrictMono a := strictMono_nat_of_lt_succ fun n => hlt n (n + 1) (Nat.lt_succ_self n)
  -- The colours `ρ n` of the chosen points, restricted to an infinite set of indices.
  obtain ⟨c, hc⟩ := exists_infinite_fiber_I4_1 (Set.infinite_univ : (univ : Set ℕ).Infinite) ρ
  have hT : ∀ n ∈ univ ∩ ρ ⁻¹' {c}, ρ n = c := fun n hn => hn.2
  have hsubS : a '' (univ ∩ ρ ⁻¹' {c}) ⊆ S := by
    rintro _ ⟨n, _, rfl⟩
    exact hanti (Nat.zero_le n) (hamem n)
  have hinfH : (a '' (univ ∩ ρ ⁻¹' {c})).Infinite :=
    (Set.infinite_image_iff hmono.injective.injOn).mpr hc
  refine ⟨a '' (univ ∩ ρ ⁻¹' {c}), (mem_infSubsets_nat _ _).mpr ⟨hsubS, hinfH⟩, ?_⟩
  unfold IsMonochromatic
  refine ⟨c, fun x hx => ?_⟩
  obtain ⟨hxsub, hxcard⟩ := hx
  obtain ⟨u, v, huv, rfl⟩ := Finset.card_eq_two.mp hxcard
  obtain ⟨m, hm, rfl⟩ : u ∈ a '' (univ ∩ ρ ⁻¹' {c}) := hxsub (by simp)
  obtain ⟨n, hn, rfl⟩ : v ∈ a '' (univ ∩ ρ ⁻¹' {c}) := hxsub (by simp)
  rcases lt_trichotomy m n with h | h | h
  · rw [hpair m n h, hT m hm]
  · subst h
    exact absurd rfl huv
  · rw [Finset.pair_comm, hpair n m h, hT n hn]

end Halbeisen

end I4_1

section S_seventeen_colouring_example

/-!
## Halbeisen 4.S.seventeen_colouring_example: a 17-colouring of the 9-element sets of primes

The example colours each nine-element set of primes by the residue modulo 17 of the product of its elements.
For each `k` with `1 ≤ k ≤ 16`, the set `P_k` of primes congruent to `k` modulo 17 is infinite, by Dirichlet's
theorem on primes in arithmetic progressions, and is homogeneous for this colouring. The colouring is written
as a total function on finite sets of natural numbers, as the glossary convention requires; its values outside
the nine-element sets of primes are not used by the statements. The infinitude of `P_k` corresponds to the Mathlib
result `Nat.infinite_setOfPred_prime_and_eq_mod`, and the statement is kept in the book's form. The item has no
deferred parts.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen 4.S.seventeen_colouring_example. The 17-colouring `π₃`: a finite set of natural numbers receives
the residue modulo 17 of the product of its elements. On the nine-element sets of primes this is the book's
colouring. -/
def seventeenColouring (x : Finset ℕ) : Fin 17 :=
  ⟨(∏ p ∈ x, p) % 17, Nat.mod_lt _ (by norm_num)⟩

-- LOCAL DEF
/-- Halbeisen 4.S.seventeen_colouring_example. The set `P_k` of primes congruent to `k` modulo 17. -/
def primesInResidueClass (k : ℕ) : Set ℕ :=
  {p | p.Prime ∧ p % 17 = k}

/-- Halbeisen 4.S.seventeen_colouring_example. For each `k` with `1 ≤ k ≤ 16`, the set `P_k` of primes
congruent to `k` modulo 17 is infinite (Dirichlet's theorem on primes in arithmetic progressions; Mathlib's
`Nat.infinite_setOfPred_prime_and_eq_mod`). -/
theorem primesInResidueClass_infinite {k : ℕ} (hk₁ : 1 ≤ k) (hk₂ : k ≤ 16) :
    (primesInResidueClass k).Infinite := by
  have h17 : Nat.Prime 17 := by norm_num
  have hcop : Nat.Coprime k 17 :=
    ((Nat.Prime.coprime_iff_not_dvd h17).2 fun h => by
      have := Nat.le_of_dvd (by omega) h
      omega).symm
  have hset : {p : ℕ | p.Prime ∧ ((p : ℕ) : ZMod 17) = (k : ZMod 17)} = primesInResidueClass k := by
    ext p
    simp only [primesInResidueClass, Set.mem_ofPred_eq, ZMod.natCast_eq_natCast_iff',
      Nat.mod_eq_of_lt (show k < 17 by omega)]
  rw [← hset]
  exact Nat.infinite_setOfPred_prime_and_eq_mod (ZMod.unitOfCoprime k hcop).isUnit

/-- Halbeisen 4.S.seventeen_colouring_example. For each `k` with `1 ≤ k ≤ 16`, the set `P_k` is homogeneous
for the colouring `π₃` of nine-element sets: all its nine-element subsets receive one colour. -/
theorem primesInResidueClass_homogeneous {k : ℕ} (hk₁ : 1 ≤ k) (hk₂ : k ≤ 16) :
    IsHomogeneous seventeenColouring 9 (primesInResidueClass k) := by
  -- The colour is the same for every nine-element set, so the bounds on `k` are not needed for the
  -- argument; they are recorded here only so that the binders are used.
  have _range : 1 ≤ k ∧ k ≤ 16 := ⟨hk₁, hk₂⟩
  refine ⟨⟨k ^ 9 % 17, Nat.mod_lt _ (by norm_num)⟩, fun x hx => ?_⟩
  obtain ⟨hsub, hcard⟩ := hx
  apply Fin.ext
  show (∏ p ∈ x, p) % 17 = k ^ 9 % 17
  have hmod : ∀ p ∈ x, p % 17 = k := fun p hp => (hsub (Finset.mem_coe.2 hp)).2
  rw [Finset.prod_nat_mod, Finset.prod_congr rfl hmod, Finset.prod_const, hcard]

end Halbeisen

end S_seventeen_colouring_example

section I4_2

/-!
## Halbeisen 4.2: Finite Ramsey theorem

Corollary 4.2 of the book, the finite form of Ramsey's theorem. For positive `r` and `n ≤ m`
there is a bound `N ≥ m` such that every `r`-colouring of the `n`-element subsets of `N` has an
`m`-element set `H ⊆ N` whose `n`-element subsets all receive one colour. The colourings are total
functions `Finset ℕ → Fin r`; only their values on `[N]^n` affect the statement, since the
homogeneity of `H` is checked on `[H]^n ⊆ [N]^n`. The statement is about finite homogeneous sets,
so no infiniteness is required of `H`. The case `n = 0` is covered by the convention that `[H]^0`
is `{∅}`, which is always monochromatic. No hypothesis is added beyond those of the book.

The proof is by induction on `n`, with the level-`n` statement `RamseyLevel` quantified over all
ground sets of a given size. Each step peels off the least vertex of a shrinking set and applies
the level below to the colouring it induces; a pigeonhole count over the colours then gives a
large monochromatic set.
-/

namespace Halbeisen

/-- The level-`n` statement: for every `K` there is a bound `g` such that every `r`-colouring of the
`n`-element subsets of a set of size at least `g` has a `K`-element subset all of whose `n`-element
subsets get one colour. -/
private def RamseyLevel (r n : ℕ) : Prop :=
  ∀ K : ℕ, ∃ g : ℕ, ∀ T : Finset ℕ, g ≤ T.card → ∀ π : Finset ℕ → Fin r,
    ∃ H ⊆ T, H.card = K ∧ ∃ c : Fin r, ∀ x ⊆ H, x.card = n → π x = c

/-- Level zero: the only `0`-element subset is `∅`, so any colour works. -/
private lemma ramseyLevel_zero (r : ℕ) : RamseyLevel r 0 := by
  unfold RamseyLevel
  intro K
  refine ⟨K, fun T hT π => ?_⟩
  obtain ⟨H, hHT, hHcard⟩ := Finset.exists_subset_card_eq hT
  refine ⟨H, hHT, hHcard, π ∅, fun x _ hx0 => ?_⟩
  rw [Finset.card_eq_zero.mp hx0]

/-- Peeling chains: from level `n`, a large enough ground set contains `L` vertices `v₁ < ⋯` with
colours `c v` such that every `v` gets colour `c v` against all `n`-subsets of later chosen vertices. -/
private lemma chain_bound (r n : ℕ) (hr : 0 < r) (h : RamseyLevel r n) (L : ℕ) :
    ∃ B : ℕ, ∀ T : Finset ℕ, B ≤ T.card → ∀ π : Finset ℕ → Fin r,
      ∃ V ⊆ T, V.card = L ∧ ∃ c : ℕ → Fin r, ∀ v ∈ V, ∀ y ⊆ V, y.card = n →
        (∀ z ∈ y, v < z) → π (insert v y) = c v := by
  unfold RamseyLevel at h
  choose g hg using h
  induction L with
  | zero => exact ⟨0, fun T _ π => ⟨∅, Finset.empty_subset _, rfl, fun _ => ⟨0, hr⟩, by simp⟩⟩
  | succ L ih =>
    obtain ⟨B, hB⟩ := ih
    refine ⟨g B + 1, fun T hT π => ?_⟩
    have hne : T.Nonempty := Finset.card_pos.mp (by omega)
    obtain ⟨v, hvT, hvmin⟩ : ∃ v ∈ T, ∀ w ∈ T, v ≤ w :=
      ⟨T.min' hne, T.min'_mem hne, fun w hw => T.min'_le w hw⟩
    have hT' : g B ≤ (T.erase v).card := by
      rw [Finset.card_erase_of_mem hvT]
      omega
    obtain ⟨H, hHT', hHcard, d, hd⟩ := hg B (T.erase v) hT' (fun y => π (insert v y))
    obtain ⟨V', hV'H, hV'card, c', hc'⟩ := hB H (by omega) π
    have hvH : v ∉ H := fun hh => (Finset.mem_erase.mp (hHT' hh)).1 rfl
    have hV'T : ∀ w ∈ V', w ∈ T.erase v := fun w hw => hHT' (hV'H hw)
    have hvV' : v ∉ V' := fun hh => hvH (hV'H hh)
    refine ⟨insert v V', ?_, ?_, fun w => if w = v then d else c' w, ?_⟩
    · intro w hw
      rcases Finset.mem_insert.mp hw with hwv | hwV'
      · rw [hwv]
        exact hvT
      · exact (Finset.mem_erase.mp (hV'T w hwV')).2
    · rw [Finset.card_insert_of_notMem hvV', hV'card]
    · intro w hw y hyV hyc hy
      rcases Finset.mem_insert.mp hw with hwv | hwV'
      · show π (insert w y) = if w = v then d else c' w
        rw [hwv]
        simp only [↓reduceIte]
        have hyV' : y ⊆ V' := by
          intro z hz
          rcases Finset.mem_insert.mp (hyV hz) with hzv | hzV'
          · have h1 := hy z hz
            omega
          · exact hzV'
        exact hd y (fun z hz => hV'H (hyV' hz)) hyc
      · show π (insert w y) = if w = v then d else c' w
        have hwv : w ≠ v := fun hh => hvV' (hh ▸ hwV')
        have hvw : v < w :=
          lt_of_le_of_ne (hvmin w (Finset.mem_of_mem_erase (hV'T w hwV'))) (Ne.symm hwv)
        have hyV' : y ⊆ V' := by
          intro z hz
          rcases Finset.mem_insert.mp (hyV hz) with hzv | hzV'
          · have h1 := hy z hz
            omega
          · exact hzV'
        simp only [hwv, ↓reduceIte]
        exact hc' w hwV' y hyV' hyc hy

/-- Level `n + 1` from level `n`: run the peeling chain of length `r K + 1`, then a pigeonhole gives
`K` chosen vertices of one colour, and any `n + 1` of them have that colour. -/
private lemma ramseyLevel_succ (r n : ℕ) (hr : 0 < r) (h : RamseyLevel r n) :
    RamseyLevel r (n + 1) := by
  unfold RamseyLevel
  intro K
  obtain ⟨B, hB⟩ := chain_bound r n hr h (r * K + 1)
  refine ⟨B, fun T hT π => ?_⟩
  obtain ⟨V, hVT, hVcard, c, hc⟩ := hB T hT π
  obtain ⟨d, -, hd⟩ := Finset.exists_lt_card_fiber_of_mul_lt_card_of_maps_to
    (s := V) (t := (Finset.univ : Finset (Fin r))) (f := c) (n := K - 1)
    (fun a _ => Finset.mem_univ _) (by
      rw [Finset.card_univ, Fintype.card_fin, hVcard]
      exact Nat.lt_succ_of_le (Nat.mul_le_mul le_rfl (Nat.sub_le K 1)))
  obtain ⟨H, hHF, hHcard⟩ := Finset.exists_subset_card_eq
    (s := {x ∈ V | c x = d}) (n := K) (by omega)
  refine ⟨H, fun x hx => (Finset.mem_filter.mp (hHF hx)).1 |> hVT, hHcard, d, ?_⟩
  intro x hxH hxc
  have hxne : x.Nonempty := Finset.card_pos.mp (by omega)
  obtain ⟨v, hvx, hvmin⟩ : ∃ v ∈ x, ∀ w ∈ x, v ≤ w :=
    ⟨x.min' hxne, x.min'_mem hxne, fun w hw => x.min'_le w hw⟩
  have hyc : (x.erase v).card = n := by
    rw [Finset.card_erase_of_mem hvx]
    omega
  have hxeq : insert v (x.erase v) = x := Finset.insert_erase hvx
  have hyV : x.erase v ⊆ V := fun z hz => (Finset.mem_filter.mp (hHF (hxH (Finset.mem_of_mem_erase hz)))).1
  have hgt : ∀ z ∈ x.erase v, v < z := fun z hz =>
    lt_of_le_of_ne (hvmin z (Finset.mem_of_mem_erase hz)) (Ne.symm (Finset.ne_of_mem_erase hz))
  have hvV : v ∈ V := (Finset.mem_filter.mp (hHF (hxH hvx))).1
  have hcv : c v = d := (Finset.mem_filter.mp (hHF (hxH hvx))).2
  rw [← hxeq, hc v hvV (x.erase v) hyV hyc hgt, hcv]

/-- Level `n` holds for every `n`. -/
private lemma ramseyLevel_all (r : ℕ) (hr : 0 < r) (n : ℕ) : RamseyLevel r n := by
  induction n with
  | zero => exact ramseyLevel_zero r
  | succ n ih => exact ramseyLevel_succ r n hr ih

/-- Halbeisen 4.2. For all `m, n, r` with `0 < r` and `n ≤ m`, there is `N ≥ m` such that every
`r`-colouring of the `n`-element subsets of `N` has an `m`-element set `H ⊆ N` whose `n`-element
subsets all have one colour. -/
theorem finite_ramsey_theorem (m n r : ℕ) (hr : 0 < r) (hnm : n ≤ m) :
    ∃ N : ℕ, m ≤ N ∧
      ∀ π : Finset ℕ → Fin r,
        ∃ H ∈ finSubsets (Set.Iio N) m, IsHomogeneous π n (H : Set ℕ) := by
  have _hnm_unused : n ≤ m := hnm
  have hlev := ramseyLevel_all r hr n
  unfold RamseyLevel at hlev
  obtain ⟨g, hg⟩ := hlev m
  refine ⟨g + m, by omega, fun π => ?_⟩
  obtain ⟨H, hHT, hHcard, c, hc⟩ :=
    hg (Finset.range (g + m)) (by rw [Finset.card_range]; omega) π
  refine ⟨H, ?_, ?_⟩
  · show (H : Set ℕ) ⊆ Set.Iio (g + m) ∧ H.card = m
    refine ⟨fun a ha => ?_, hHcard⟩
    exact Finset.mem_range.mp (hHT (Finset.mem_coe.mp ha))
  · unfold IsHomogeneous IsMonochromatic
    refine ⟨c, fun x hx => ?_⟩
    have hx' : (x : Set ℕ) ⊆ (H : Set ℕ) ∧ x.card = n := hx
    exact hc x (Finset.coe_subset.mp hx'.1) hx'.2

end Halbeisen

end I4_2

section I4_3

/-!
## Halbeisen 4.3: convex polygons in general position

For every positive `n` there is a number `N` such that any `N` points of the plane, no three collinear,
contain `n` points in convex position. The number `N` is a natural number, the points are elements of
`EuclideanSpace ℝ (Fin 2)` forming a finite set `P` with `P.ncard = N`, and "no three collinear" and
"the vertices of a convex polygon" are the glossary notions `NoThreeCollinear` and `IsConvexPolygonVertices`.
The proof follows the book. A private finite Ramsey theorem for two-coloured triples supplies a large
homogeneous set of indices; the orientation of the corresponding points is constant on it, and a
point of such a configuration cannot lie in the convex hull of the others. The Ramsey argument is
carried out in full here rather than cited from the Ramsey corollary of the chapter.

No parts of the item are deferred.
-/

namespace Halbeisen

/-! ### Helper: finite Ramsey theorem for `Bool`-coloured finite sets of naturals -/

/-- A colouring is homogeneous on `H` in size `k` when all `k`-element subsets of `H` share one colour. -/
private def Homog (c : Finset ℕ → Bool) (k : ℕ) (H : Finset ℕ) : Prop :=
  ∃ c0 : Bool, ∀ x ⊆ H, x.card = k → c x = c0

/-- Base case of the Ramsey induction: the empty set is the only subset of size `0`. -/
private theorem ramsey_Q_zero (m : ℕ) :
    ∃ B : ℕ, ∀ (c : Finset ℕ → Bool) (S : Finset ℕ), B ≤ S.card →
      ∃ H ⊆ S, H.card = m ∧ Homog c 0 H := by
  refine ⟨m, fun c S hS => ?_⟩
  obtain ⟨H, hHS, hHcard⟩ := Finset.exists_subset_card_eq hS
  refine ⟨H, hHS, hHcard, c ∅, fun x _ hx => ?_⟩
  rw [Finset.card_eq_zero] at hx
  rw [hx]

/-- The empty-family case of the Ramsey step: the invariant is vacuous on the empty set. -/
private theorem ramsey_P_zero (k : ℕ) :
    ∃ B : ℕ, ∀ (c : Finset ℕ → Bool) (S : Finset ℕ), B ≤ S.card →
      ∃ V ⊆ S, V.card = 0 ∧ ∃ f : ℕ → Bool, ∀ v ∈ V, ∀ x ⊆ V, x.card = k →
        (∀ y ∈ x, v < y) → c (insert v x) = f v := by
  refine ⟨0, fun c S _ => ⟨∅, Finset.empty_subset _, rfl, fun _ => false, ?_⟩⟩
  intro v hv
  simp at hv

/-- One step of the vertex-chain construction: from a large set, take its least vertex `v`,
find a large homogeneous set above `v` for the colouring `x ↦ c (insert v x)`, and recurse. -/
private theorem ramsey_P_succ (k : ℕ)
    (hQ : ∀ m : ℕ, ∃ B : ℕ, ∀ (c : Finset ℕ → Bool) (S : Finset ℕ), B ≤ S.card →
      ∃ H ⊆ S, H.card = m ∧ Homog c k H)
    (t : ℕ) (Bt : ℕ)
    (hBt : ∀ (c : Finset ℕ → Bool) (S : Finset ℕ), Bt ≤ S.card →
      ∃ V ⊆ S, V.card = t ∧ ∃ f : ℕ → Bool, ∀ v ∈ V, ∀ x ⊆ V, x.card = k →
        (∀ y ∈ x, v < y) → c (insert v x) = f v) :
    ∃ B : ℕ, ∀ (c : Finset ℕ → Bool) (S : Finset ℕ), B ≤ S.card →
      ∃ V ⊆ S, V.card = t + 1 ∧ ∃ f : ℕ → Bool, ∀ v ∈ V, ∀ x ⊆ V, x.card = k →
        (∀ y ∈ x, v < y) → c (insert v x) = f v := by
  classical
  obtain ⟨BQ, hBQ⟩ := hQ Bt
  refine ⟨BQ + 1, fun c S hS => ?_⟩
  have hne : S.Nonempty := Finset.card_pos.mp (by omega)
  obtain ⟨v, hvS, hvmin⟩ : ∃ v ∈ S, ∀ u ∈ S, v ≤ u :=
    ⟨S.min' hne, S.min'_mem hne, fun u hu => S.min'_le u hu⟩
  have hcard' : BQ ≤ (S.erase v).card := by
    rw [Finset.card_erase_of_mem hvS]; omega
  obtain ⟨H1, hH1S, hH1card, c0, hc0⟩ := hBQ (fun x => c (insert v x)) (S.erase v) hcard'
  obtain ⟨V', hV'H1, hV'card, f', hf'⟩ := hBt c H1 (by omega)
  have hvH1 : v ∉ H1 := fun h => by simpa using hH1S h
  have hvV' : v ∉ V' := fun h => hvH1 (hV'H1 h)
  have hsub : insert v V' ⊆ S := by
    intro u hu
    rcases Finset.mem_insert.1 hu with h | h
    · rw [h]; exact hvS
    · exact Finset.mem_of_mem_erase (hH1S (hV'H1 h))
  refine ⟨insert v V', hsub, ?_, fun u => if u = v then c0 else f' u, ?_⟩
  · rw [Finset.card_insert_of_notMem hvV', hV'card]
  · intro u hu x hxV hxk hgt
    have hvx : v ∉ x := by
      intro h
      by_cases huv : u = v
      · exact lt_irrefl v (huv ▸ hgt v h)
      · have hvu : v < u := lt_of_le_of_ne (hvmin u (hsub hu)) (Ne.symm huv)
        exact absurd (hgt v h) (lt_asymm hvu)
    have hxV' : x ⊆ V' := by
      intro y hy
      rcases Finset.mem_insert.1 (hxV hy) with h | h
      · exact absurd (h ▸ hy) hvx
      · exact h
    by_cases huv : u = v
    · simp only [huv, ↓reduceIte]
      exact hc0 x (hxV'.trans hV'H1) hxk
    · have hu' : u ∈ V' := (Finset.mem_insert.1 hu).resolve_left huv
      simp only [huv, ↓reduceIte]
      exact hf' u hu' x hxV' hxk hgt

/-- The Ramsey bound for `k`-subsets, for every target size (induction on `k`). -/
private theorem ramsey_P_all (k : ℕ)
    (hQ : ∀ m : ℕ, ∃ B : ℕ, ∀ (c : Finset ℕ → Bool) (S : Finset ℕ), B ≤ S.card →
      ∃ H ⊆ S, H.card = m ∧ Homog c k H) :
    ∀ t : ℕ, ∃ B : ℕ, ∀ (c : Finset ℕ → Bool) (S : Finset ℕ), B ≤ S.card →
      ∃ V ⊆ S, V.card = t ∧ ∃ f : ℕ → Bool, ∀ v ∈ V, ∀ x ⊆ V, x.card = k →
        (∀ y ∈ x, v < y) → c (insert v x) = f v := by
  intro t
  induction t with
  | zero => exact ramsey_P_zero k
  | succ t ih =>
    obtain ⟨Bt, hBt⟩ := ih
    exact ramsey_P_succ k hQ t Bt hBt

/-- Finite Ramsey theorem for `Bool`-colourings of finite sets of naturals. -/
private theorem ramsey_Q (k : ℕ) : ∀ m : ℕ, ∃ B : ℕ, ∀ (c : Finset ℕ → Bool) (S : Finset ℕ),
    B ≤ S.card → ∃ H ⊆ S, H.card = m ∧ Homog c k H := by
  induction k with
  | zero => exact ramsey_Q_zero
  | succ k ih =>
    intro m
    have hP := ramsey_P_all k ih
    obtain ⟨B, hB⟩ := hP (m * 2)
    refine ⟨B, fun c S hS => ?_⟩
    obtain ⟨V, hVS, hVcard, f, hf⟩ := hB c S hS
    obtain ⟨y, -, hy⟩ := Finset.exists_le_card_fiber_of_mul_le_card_of_maps_to
      (s := V) (t := (Finset.univ : Finset Bool)) (f := f) (n := m)
      (fun _ _ => Finset.mem_univ _) Finset.univ_nonempty
      (by rw [Finset.card_univ, Fintype.card_bool, hVcard]; omega)
    obtain ⟨H, hHW, hHcard⟩ := Finset.exists_subset_card_eq hy
    have hHV : ∀ a ∈ H, a ∈ V ∧ f a = y := fun a ha => Finset.mem_filter.1 (hHW ha)
    refine ⟨H, (hHW.trans (Finset.filter_subset _ _)).trans hVS, hHcard, y, fun z hz hzk => ?_⟩
    have hzne : z.Nonempty := Finset.card_pos.mp (by omega)
    obtain ⟨v, hvz, hvmin⟩ : ∃ v ∈ z, ∀ u ∈ z, v ≤ u :=
      ⟨z.min' hzne, z.min'_mem hzne, fun u hu => z.min'_le u hu⟩
    have hvV : v ∈ V := (hHV v (hz hvz)).1
    have hxV : z.erase v ⊆ V := fun a ha => (hHV a (hz (Finset.mem_of_mem_erase ha))).1
    have hxk : (z.erase v).card = k := by
      rw [Finset.card_erase_of_mem hvz]; omega
    have hgt : ∀ u ∈ z.erase v, v < u := fun u hu =>
      lt_of_le_of_ne (hvmin u (Finset.mem_of_mem_erase hu)) (Ne.symm (Finset.ne_of_mem_erase hu))
    have key := hf v hvV (z.erase v) hxV hxk hgt
    rw [← Finset.insert_erase hvz, key, (hHV v (hz hvz)).2]

/-! ### Helper: orientation of triples in the plane -/

/-- Twice the signed area of the triangle `p q r`. -/
private def orient (p q r : EuclideanSpace ℝ (Fin 2)) : ℝ :=
  (q 0 - p 0) * (r 1 - p 1) - (q 1 - p 1) * (r 0 - p 0)

private theorem orient_swap12 (p q r : EuclideanSpace ℝ (Fin 2)) :
    orient p q r = -orient q p r := by
  unfold orient; ring

private theorem orient_swap13 (p q r : EuclideanSpace ℝ (Fin 2)) :
    orient p q r = -orient r q p := by
  unfold orient; ring

private theorem orient_self_right (p q : EuclideanSpace ℝ (Fin 2)) : orient p q q = 0 := by
  unfold orient; ring

/-- Three points with vanishing orientation lie on one line. -/
private theorem collinear_of_orient_eq_zero {p q r : EuclideanSpace ℝ (Fin 2)}
    (h : orient p q r = 0) : Collinear ℝ ({p, q, r} : Set (EuclideanSpace ℝ (Fin 2))) := by
  by_cases hpq : p = q
  · subst hpq
    simp [collinear_pair]
  · have hne : q 0 - p 0 ≠ 0 ∨ q 1 - p 1 ≠ 0 := by
      by_contra hc
      simp only [not_or, ne_eq, not_not] at hc
      apply hpq
      ext i
      fin_cases i
      · simp; linarith [hc.1]
      · simp; linarith [hc.2]
    have key : ∀ y : EuclideanSpace ℝ (Fin 2), orient p q y = 0 →
        ∃ c : ℝ, y = c • (q - p) + p := by
      intro y hy
      unfold orient at hy
      rcases hne with h0 | h1
      · refine ⟨(y 0 - p 0) / (q 0 - p 0), ?_⟩
        ext i
        fin_cases i
        · simp
          field_simp
          ring
        · simp
          field_simp
          linarith [hy]
      · refine ⟨(y 1 - p 1) / (q 1 - p 1), ?_⟩
        ext i
        fin_cases i
        · simp
          field_simp
          linarith [hy]
        · simp
          field_simp
          ring
    rw [collinear_iff_of_mem (p₀ := p) (by simp)]
    refine ⟨q - p, ?_⟩
    intro x hx
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx
    rcases hx with hx | hx | hx
    · exact ⟨0, by rw [hx]; simp⟩
    · exact ⟨1, by rw [hx]; simp⟩
    · obtain ⟨c, hc⟩ := key x (by rw [← hx] at h; exact h)
      exact ⟨c, by rw [vadd_eq_add]; exact hc⟩

/-- Orientation vanishes never on three distinct points of a set with no three collinear. -/
private theorem orient_ne_zero_of_noThree {P : Set (EuclideanSpace ℝ (Fin 2))}
    (hP : NoThreeCollinear P) {p q r : EuclideanSpace ℝ (Fin 2)} (hp : p ∈ P) (hq : q ∈ P)
    (hr : r ∈ P) (hpq : p ≠ q) (hpr : p ≠ r) (hqr : q ≠ r) : orient p q r ≠ 0 :=
  fun h0 => hP p hp q hq r hr hpq hpr hqr (collinear_of_orient_eq_zero h0)

/-! ### Helper: the sum of weighted orientations vanishes at a convex combination -/

private theorem sum_orient_eq_zero (T : Finset (EuclideanSpace ℝ (Fin 2))) (w : EuclideanSpace ℝ (Fin 2) → ℝ)
    (x a : EuclideanSpace ℝ (Fin 2)) (hw1 : ∑ y ∈ T, w y = 1) (hsum : ∑ y ∈ T, w y • y = x) :
    ∑ y ∈ T, w y * orient x a y = 0 := by
  have hc : ∀ i : Fin 2, ∑ y ∈ T, w y * (y i - x i) = 0 := by
    intro i
    have h1 : ∑ y ∈ T, w y * y i = x i := by
      have := congrArg (fun z : EuclideanSpace ℝ (Fin 2) => z i) hsum
      simpa [Finset.sum_apply] using this
    have e : ∑ y ∈ T, w y * (y i - x i) = ∑ y ∈ T, w y * y i - (∑ y ∈ T, w y) * x i := by
      rw [Finset.sum_mul, ← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl (fun y _ => by ring)
    rw [e, h1, hw1]; ring
  have e : ∀ y ∈ T, w y * orient x a y =
      (a 0 - x 0) * (w y * (y 1 - x 1)) - (a 1 - x 1) * (w y * (y 0 - x 0)) :=
    fun y _ => by unfold orient; ring
  rw [Finset.sum_congr rfl e, Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum,
    hc 1, hc 0]
  ring

private theorem sum_mul_scale_eq_zero {T : Finset (EuclideanSpace ℝ (Fin 2))}
    {w O : EuclideanSpace ℝ (Fin 2) → ℝ} (c : ℝ) (h : ∑ y ∈ T, w y * O y = 0) :
    ∑ y ∈ T, w y * (c * O y) = 0 := by
  have e : ∑ y ∈ T, w y * (c * O y) = c * ∑ y ∈ T, w y * O y := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl (fun y _ => by ring)
  rw [e, h, mul_zero]

/-- A convex-combination contradiction: if the weights are nonnegative, the weighted sum of the
positive values `F y` vanishes, and `x` is the barycentre, then `x` cannot equal the point `a`
that carries all the weight. -/
private theorem hull_key (T : Finset (EuclideanSpace ℝ (Fin 2)))
    (w F : EuclideanSpace ℝ (Fin 2) → ℝ) (x a : EuclideanSpace ℝ (Fin 2))
    (hw0 : ∀ y ∈ T, 0 ≤ w y) (hw1 : ∑ y ∈ T, w y = 1) (hsum : ∑ y ∈ T, w y • y = x)
    (haT : a ∈ T) (hax : a ≠ x) (hF0 : F a = 0) (hFpos : ∀ y ∈ T, y ≠ a → 0 < F y)
    (hFsum : ∑ y ∈ T, w y * F y = 0) : False := by
  have hterm : ∀ y ∈ T, 0 ≤ w y * F y := by
    intro y hy
    by_cases hya : y = a
    · subst hya; rw [hF0, mul_zero]
    · exact mul_nonneg (hw0 y hy) (hFpos y hy hya).le
  have hz := (Finset.sum_eq_zero_iff_of_nonneg hterm).1 hFsum
  have hwa : ∀ y ∈ T, y ≠ a → w y = 0 := by
    intro y hy hya
    have h := hz y hy
    have hF := hFpos y hy hya
    rcases mul_eq_zero.1 h with h' | h'
    · exact h'
    · linarith
  have hwa1 : w a = 1 := by
    rw [← hw1, Finset.sum_eq_single a (fun y hy hne => hwa y hy hne) (fun h => absurd haT h)]
  have hxa : x = a := by
    rw [← hsum, Finset.sum_eq_single a
      (fun y hy hne => by rw [hwa y hy hne, zero_smul]) (fun h => absurd haT h), hwa1, one_smul]
  exact hax hxa.symm

/-- A point `g m` of an index-sorted sign-homogeneous configuration is not in the convex hull of the
other points. The witness `a` is the largest earlier index, or else the least later index. -/
private theorem not_mem_hull_of_sign (g : ℕ → EuclideanSpace ℝ (Fin 2)) (H : Finset ℕ) (s : ℝ)
    (hinj : Set.InjOn g (H : Set ℕ))
    (hs : ∀ i ∈ H, ∀ j ∈ H, ∀ k ∈ H, i < j → j < k → 0 < s * orient (g i) (g j) (g k))
    (m : ℕ) (hm : m ∈ H) :
    g m ∉ convexHull ℝ (g '' ((H.erase m : Finset ℕ) : Set ℕ)) := by
  intro hx
  rw [← Finset.coe_image] at hx
  obtain ⟨w, hw0, hw1, hcm⟩ := Finset.mem_convexHull.1 hx
  rw [Finset.centerMass_eq_of_sum_1 (hw := hw1)] at hcm
  simp only [id] at hcm
  by_cases hL : ∃ i ∈ H, i < m
  · obtain ⟨i0, hi0, hi0m⟩ := hL
    have hLne : (H.filter (fun i => i < m)).Nonempty :=
      ⟨i0, Finset.mem_filter.2 ⟨hi0, hi0m⟩⟩
    obtain ⟨a, ⟨haH, ham⟩, hamax⟩ : ∃ a, (a ∈ H ∧ a < m) ∧ ∀ t ∈ H, t < m → t ≤ a :=
      ⟨(H.filter (fun i => i < m)).max' hLne, Finset.mem_filter.1 (Finset.max'_mem _ hLne),
        fun t ht htm => Finset.le_max' _ t (Finset.mem_filter.2 ⟨ht, htm⟩)⟩
    have haT : g a ∈ (H.erase m).image g :=
      Finset.mem_image.2 ⟨a, Finset.mem_erase.2 ⟨ne_of_lt ham, haH⟩, rfl⟩
    have hax : g a ≠ g m := fun h => (ne_of_lt ham) (hinj haH hm h)
    apply hull_key ((H.erase m).image g) w (fun y => (-s) * orient (g m) (g a) y) (g m) (g a)
      hw0 hw1 hcm haT hax
    · simp [orient_self_right]
    · intro y hy hya
      obtain ⟨t, ht, rfl⟩ := Finset.mem_image.1 hy
      have htm : t ≠ m := (Finset.mem_erase.1 ht).1
      have htH : t ∈ H := (Finset.mem_erase.1 ht).2
      have hta : t ≠ a := fun h => hya (by rw [h])
      rcases lt_or_gt_of_ne htm with htlt | htgt
      · have hta' : t < a := lt_of_le_of_ne (hamax t htH htlt) hta
        have hpos := hs t htH a haH m hm hta' ham
        have e : (-s) * orient (g m) (g a) (g t) = s * orient (g t) (g a) (g m) := by
          rw [orient_swap13 (g m) (g a) (g t)]; ring
        show 0 < (-s) * orient (g m) (g a) (g t)
        rw [e]; exact hpos
      · have hpos := hs a haH m hm t htH ham htgt
        have e : (-s) * orient (g m) (g a) (g t) = s * orient (g a) (g m) (g t) := by
          rw [orient_swap12 (g m) (g a) (g t)]; ring
        show 0 < (-s) * orient (g m) (g a) (g t)
        rw [e]; exact hpos
    · exact sum_mul_scale_eq_zero (-s) (sum_orient_eq_zero _ w (g m) (g a) hw1 (by
        simpa using hcm))
  · simp only [not_exists, not_and] at hL
    have hne : ((H.erase m)).Nonempty := by
      by_contra hcon
      rw [Finset.not_nonempty_iff_eq_empty] at hcon
      rw [hcon, Finset.image_empty, Finset.sum_empty] at hw1
      norm_num at hw1
    obtain ⟨a, haT', hamin⟩ : ∃ a ∈ H.erase m, ∀ t ∈ H.erase m, a ≤ t :=
      ⟨(H.erase m).min' hne, Finset.min'_mem _ hne, fun t ht => Finset.min'_le _ t ht⟩
    have haH : a ∈ H := (Finset.mem_erase.1 haT').2
    have ham : m < a := lt_of_le_of_ne (not_lt.1 (hL a haH)) (Ne.symm (Finset.mem_erase.1 haT').1)
    have haT : g a ∈ (H.erase m).image g := Finset.mem_image.2 ⟨a, haT', rfl⟩
    have hax : g a ≠ g m := fun h => (ne_of_lt ham) (hinj haH hm h).symm
    apply hull_key ((H.erase m).image g) w (fun y => s * orient (g m) (g a) y) (g m) (g a)
      hw0 hw1 hcm haT hax
    · simp [orient_self_right]
    · intro y hy hya
      obtain ⟨t, ht, rfl⟩ := Finset.mem_image.1 hy
      have htH : t ∈ H := (Finset.mem_erase.1 ht).2
      have hta : t ≠ a := fun h => hya (by rw [h])
      have hat : a < t := lt_of_le_of_ne (hamin t ht) (Ne.symm hta)
      exact hs m hm a haH t htH ham hat
    · exact sum_mul_scale_eq_zero s (sum_orient_eq_zero _ w (g m) (g a) hw1 (by
        simpa using hcm))

/-- The colour of a finite set of naturals: the orientation of its three elements in increasing
order, read as a sign. Only the values on three-element sets matter. -/
private noncomputable def sortedColour (f : ℕ → EuclideanSpace ℝ (Fin 2)) (s : Finset ℕ) : Bool :=
  if h : s.card = 3 then
    decide (0 < orient (f (s.orderEmbOfFin h 0)) (f (s.orderEmbOfFin h 1)) (f (s.orderEmbOfFin h 2)))
  else false

private theorem sortedColour_triple (f : ℕ → EuclideanSpace ℝ (Fin 2)) (i j k : ℕ)
    (hij : i < j) (hjk : j < k) :
    sortedColour f {i, j, k} = decide (0 < orient (f i) (f j) (f k)) := by
  have hcard : ({i, j, k} : Finset ℕ).card = 3 := by
    rw [Finset.card_eq_three]
    exact ⟨i, j, k, ne_of_lt hij, ne_of_lt (lt_trans hij hjk), ne_of_lt hjk, rfl⟩
  have hmono : StrictMono ![i, j, k] := by
    rw [Fin.strictMono_iff_lt_succ]
    intro a
    fin_cases a
    · exact hij
    · exact hjk
  have hmem : ∀ x, ![i, j, k] x ∈ ({i, j, k} : Finset ℕ) := by
    intro x; fin_cases x <;> simp
  have hu := Finset.orderEmbOfFin_unique hcard hmem hmono
  have h0 : ({i, j, k} : Finset ℕ).orderEmbOfFin hcard 0 = i := by rw [← hu]; rfl
  have h1 : ({i, j, k} : Finset ℕ).orderEmbOfFin hcard 1 = j := by rw [← hu]; rfl
  have h2 : ({i, j, k} : Finset ℕ).orderEmbOfFin hcard 2 = k := by rw [← hu]; rfl
  unfold sortedColour
  simp only [hcard, ↓reduceDIte, h0, h1, h2]

/-- Halbeisen 4.3. Given `n > 0`, some `N` has this property: whenever `N` points of the plane are chosen
with no three on a common line, `n` of them are the vertices of a convex polygon. -/
theorem exists_convex_polygon_of_no_three_collinear (n : ℕ) (hn : 0 < n) :
    ∃ N : ℕ, ∀ P : Set (EuclideanSpace ℝ (Fin 2)), P.Finite → P.ncard = N → NoThreeCollinear P →
      ∃ Q ⊆ P, Q.ncard = n ∧ IsConvexPolygonVertices Q := by
  have _hpos : 0 < n := hn
  obtain ⟨N, hN⟩ := ramsey_Q 3 n
  refine ⟨N, fun P hPfin hPcard hP => ?_⟩
  have : Finite P := hPfin.to_subtype
  have hcardNat : Nat.card P = N := (Nat.card_coe_set_eq P).trans hPcard
  let e : P ≃ Fin N := Finite.equivFinOfCardEq hcardNat
  let f : ℕ → EuclideanSpace ℝ (Fin 2) := fun i =>
    if h : i < N then ((e.symm ⟨i, h⟩ : P) : EuclideanSpace ℝ (Fin 2)) else 0
  have hfP : ∀ i, i < N → f i ∈ P := fun i hi => by
    simp only [f, hi, ↓reduceDIte]
    exact (e.symm ⟨i, hi⟩).2
  have hfinj : ∀ i, i < N → ∀ j, j < N → f i = f j → i = j := by
    intro i hi j hj hij
    simp only [f, hi, hj, ↓reduceDIte] at hij
    have h2 : e.symm ⟨i, hi⟩ = e.symm ⟨j, hj⟩ := Subtype.ext hij
    have h3 := congrArg Fin.val (e.symm.injective h2)
    simpa using h3
  obtain ⟨H, hHS, hHcard, hHom⟩ := hN (sortedColour f) (Finset.range N) (by simp)
  obtain ⟨c0, hc0⟩ := hHom
  have hlt : ∀ i ∈ H, i < N := fun i hi => Finset.mem_range.1 (hHS hi)
  have hsign : ∃ s : ℝ, ∀ i ∈ H, ∀ j ∈ H, ∀ k ∈ H, i < j → j < k →
      0 < s * orient (f i) (f j) (f k) := by
    have hcol : ∀ i ∈ H, ∀ j ∈ H, ∀ k ∈ H, i < j → j < k →
        sortedColour f {i, j, k} = c0 := by
      intro i hi j hj k hk hij hjk
      apply hc0
      · intro x hx
        simp only [Finset.mem_insert, Finset.mem_singleton] at hx
        rcases hx with rfl | rfl | rfl <;> assumption
      · rw [Finset.card_eq_three]
        exact ⟨i, j, k, ne_of_lt hij, ne_of_lt (lt_trans hij hjk), ne_of_lt hjk, rfl⟩
    cases c0 with
    | true =>
      refine ⟨1, fun i hi j hj k hk hij hjk => ?_⟩
      have h := hcol i hi j hj k hk hij hjk
      rw [sortedColour_triple f i j k hij hjk] at h
      have hpos : 0 < orient (f i) (f j) (f k) := by simpa using h
      simpa using hpos
    | false =>
      refine ⟨-1, fun i hi j hj k hk hij hjk => ?_⟩
      have h := hcol i hi j hj k hk hij hjk
      rw [sortedColour_triple f i j k hij hjk] at h
      have hnot : ¬ 0 < orient (f i) (f j) (f k) := by simpa using h
      have hnz : orient (f i) (f j) (f k) ≠ 0 :=
        orient_ne_zero_of_noThree hP (hfP i (hlt i hi)) (hfP j (hlt j hj))
          (hfP k (hlt k hk)) (fun h' => (ne_of_lt hij) (hfinj i (hlt i hi) j (hlt j hj) h'))
          (fun h' => (ne_of_lt (lt_trans hij hjk)) (hfinj i (hlt i hi) k (hlt k hk) h'))
          (fun h' => (ne_of_lt hjk) (hfinj j (hlt j hj) k (hlt k hk) h'))
      have hlt0 : orient (f i) (f j) (f k) < 0 := lt_of_le_of_ne (not_lt.1 hnot) hnz
      linarith
  obtain ⟨s, hs⟩ := hsign
  have hinj : Set.InjOn f (H : Set ℕ) := fun i hi j hj hij =>
    hfinj i (hlt i hi) j (hlt j hj) hij
  refine ⟨f '' (H : Set ℕ), ?_, ?_, ?_⟩
  · rintro _ ⟨i, hi, rfl⟩
    exact hfP i (hlt i hi)
  · rw [hinj.ncard_image, Set.ncard_coe_finset, hHcard]
  · rw [isConvexPolygonVertices_iff]
    rintro _ ⟨m, hm, rfl⟩ hcontra
    apply not_mem_hull_of_sign f H s hinj hs m hm
    have hsub : f '' (H : Set ℕ) \ {f m} ⊆ f '' ((H.erase m : Finset ℕ) : Set ℕ) := by
      rintro y ⟨⟨t, ht, rfl⟩, hne⟩
      refine ⟨t, Finset.mem_coe.2 (Finset.mem_erase.2 ⟨?_, ht⟩), rfl⟩
      intro h
      exact hne (by rw [h]; exact Set.mem_singleton _)
    exact convexHull_mono hsub hcontra

end Halbeisen

end I4_3

section I4_4

/-!
## Halbeisen 4.4: Schur's theorem

Corollary 4.4 (Schur's theorem): however the positive integers are split into finitely many colour classes,
one class contains pairwise distinct `x`, `y`, `z` with `x + y = z`.

A colouring with `r` colours is a function `ℕ → Fin r`; only its values on the positive integers enter
the statement, so the value at `0` plays no role. The degenerate case `r = 0` needs no extra hypothesis,
since no function `ℕ → Fin 0` exists and the statement is then vacuous. The statement is not generalised
and no hypothesis is added beyond the book's.

The proof does not follow the book's route through the finite Ramsey theorem (Corollary 4.2). Instead it
uses Mathlib's Hindman theorem on finite sums: a finite colouring of the
positive integers has a monochromatic stream whose finite sums all share one colour, and two of those
sums already give the required triple.
-/

namespace Halbeisen

private theorem pnat_ne_add_right (a b : ℕ+) : a ≠ a + b := by
  intro h
  have h' := congrArg PNat.val h
  rw [PNat.add_coe] at h'
  have := b.pos
  omega

private theorem pnat_ne_add_left (a b : ℕ+) : b ≠ a + b := by
  intro h
  have h' := congrArg PNat.val h
  rw [PNat.add_coe] at h'
  have := a.pos
  omega

/-- A stream whose finite sums all satisfy a predicate yields a triple of distinct positive sums
`x, y, x + y` satisfying it. -/
private theorem exists_triple_of_FS (b : Stream' ℕ+) (P : ℕ+ → Prop)
    (hP : ∀ m, Hindman.FS b m → P m) :
    ∃ x y z : ℕ+, x ≠ y ∧ x ≠ z ∧ y ≠ z ∧ x + y = z ∧ P x ∧ P y ∧ P z := by
  have hu : Hindman.FS b b.head := Hindman.FS.head b
  have hv : Hindman.FS b.tail b.tail.head := Hindman.FS.head b.tail
  have hvw : Hindman.FS b.tail (b.tail.head + b.tail.tail.head) :=
    Hindman.FS.cons b.tail b.tail.tail.head (Hindman.FS.head b.tail.tail)
  have hPv : P b.tail.head := hP _ (Hindman.FS.of_tail b _ hv)
  have hPvw : P (b.tail.head + b.tail.tail.head) := hP _ (Hindman.FS.of_tail b _ hvw)
  by_cases hvu : b.tail.head = b.head
  · refine ⟨b.head, b.tail.head + b.tail.tail.head, b.head + (b.tail.head + b.tail.tail.head),
      ?_, ?_, ?_, rfl, hP _ hu, hPvw, hP _ (Hindman.FS.cons b _ hvw)⟩
    · rw [hvu]
      exact pnat_ne_add_right _ _
    · exact pnat_ne_add_right _ _
    · exact pnat_ne_add_left _ _
  · refine ⟨b.head, b.tail.head, b.head + b.tail.head, fun h => hvu h.symm,
      (pnat_ne_add_right _ _), (pnat_ne_add_left _ _), rfl, hP _ hu, hPv,
      hP _ (Hindman.FS.cons b _ hv)⟩

/-- Halbeisen 4.4 (Schur's theorem). For any `f : ℕ → Fin r`, some pairwise distinct positive `x`, `y`, `z`
with `x + y = z` all have the same value under `f`. -/
theorem schur_monochromatic_sum (r : ℕ) (f : ℕ → Fin r) :
    ∃ x y z : ℕ, 0 < x ∧ 0 < y ∧ 0 < z ∧ x ≠ y ∧ x ≠ z ∧ y ≠ z ∧ x + y = z ∧
      f x = f y ∧ f y = f z := by
  let s : Set (Set ℕ+) := Set.range (fun i : Fin r => {n : ℕ+ | f (n : ℕ) = i})
  have hs : s.Finite := Set.finite_range _
  have hcov : (⊤ : Set ℕ+) ⊆ ⋃₀ s := by
    intro n _
    exact Set.mem_sUnion.mpr ⟨{m : ℕ+ | f (m : ℕ) = f (n : ℕ)}, ⟨f (n : ℕ), rfl⟩, rfl⟩
  obtain ⟨c, hc, a, ha⟩ := Hindman.exists_FS_of_finite_cover s hs hcov
  obtain ⟨i, rfl⟩ := hc
  obtain ⟨x, y, z, hxy, hxz, hyz, hsum, hx, hy, hz⟩ :=
    exists_triple_of_FS a (fun n : ℕ+ => f (n : ℕ) = i) ha
  refine ⟨(x : ℕ), (y : ℕ), (z : ℕ), x.pos, y.pos, z.pos, fun h => hxy (PNat.eq h),
    fun h => hxz (PNat.eq h), fun h => hyz (PNat.eq h), ?_, hx.trans hy.symm, hy.trans hz.symm⟩
  have h' := congrArg PNat.val hsum
  rw [PNat.add_coe] at h'
  exact h'

end Halbeisen

end I4_4

section I4_5

/-!
## Halbeisen 4.5: large homogeneous sets in finite intervals

The corollary says that for fixed `n`, `k` and a positive number of colours `r`, there is a bound `m` such that
every `r`-colouring of the `k`-element subsets of the interval `[n, m]` has a large set that is homogeneous. The
colourings are total functions on finite sets; only their values on the `k`-element subsets of `[n, m]` matter,
and the homogeneous set is required to lie inside `[n, m]`, so that its colouring is one of the colourings of
`[[n, m]]^k`. Largeness is the glossary notion `IsLarge`, and the statement is about the finite set `[n, m]`.

The book's remark that the corollary is not provable in Peano arithmetic is a remark about provability, not part
of this item, and is not formalized here.

The proof used here has two steps. First, the infinite Ramsey theorem (item 4.0) gives an infinite homogeneous set
above `n`; its first `a + 1` elements, where `a` is its least element, form a finite large homogeneous set. Second,
the bound `m` is found by compactness: if no bound worked, the colourings that defeat every finite interval would
form a decreasing sequence of nonempty closed sets in the compact space of all colourings, and a colouring in their
intersection would defeat the large set just constructed. The compactness is applied to the discrete finite colour
set, where each condition on finitely many values of a colouring is clopen.
-/

namespace Halbeisen

open Set

/-- The colourings that have no large homogeneous set inside `[n, m]`: for every finite `H ⊆ [n, m]` that is
large, the colouring is not homogeneous on `H`. An intersection of these sets over `m` is the target of the
compactness argument. -/
private def badSet (n k r m : ℕ) : Set (Finset ℕ → Fin r) :=
  ⋂ (H : Set ℕ) (_ : H ⊆ Set.Icc n m ∧ H.Finite ∧ IsLarge H), {π | ¬ IsHomogeneous π k H}

private lemma mem_badSet {n k r m : ℕ} {π : Finset ℕ → Fin r} :
    π ∈ badSet n k r m ↔
      ∀ H : Set ℕ, H ⊆ Set.Icc n m → H.Finite → IsLarge H → ¬ IsHomogeneous π k H := by
  simp only [badSet, Set.mem_iInter, Set.mem_ofPred_eq, and_imp]

/-- For a finite `H`, the colourings with no monochromatic `[H]^k` form a closed set, since the condition
depends only on the finitely many values on `[H]^k`, which are all clopen in a discrete colour set. -/
private lemma isClosed_not_homogeneous {r k : ℕ} [TopologicalSpace (Fin r)] [DiscreteTopology (Fin r)]
    {H : Set ℕ} (hH : H.Finite) :
    IsClosed {π : Finset ℕ → Fin r | ¬ IsHomogeneous π k H} := by
  have hF : (finSubsets H k).Finite := by
    refine (hH.toFinset.powerset.finite_toSet).subset fun x hx => ?_
    rw [Finset.mem_coe, Finset.mem_powerset]
    intro a ha
    rw [Set.Finite.mem_toFinset]
    exact hx.1 ha
  have hset : {π : Finset ℕ → Fin r | ¬ IsHomogeneous π k H} =
      ⋂ c : Fin r, ⋃ x ∈ finSubsets H k, {π : Finset ℕ → Fin r | π x ≠ c} := by
    ext π
    simp [IsHomogeneous, IsMonochromatic]
  rw [hset]
  refine isClosed_iInter fun c => hF.isClosed_biUnion fun x _ => ?_
  show IsClosed ((fun p : Finset ℕ → Fin r => p x) ⁻¹' ({c}ᶜ : Set (Fin r)))
  exact (isClosed_discrete ({c}ᶜ : Set (Fin r))).preimage (continuous_apply x)

private lemma isClosed_badSet {n k r m : ℕ} [TopologicalSpace (Fin r)] [DiscreteTopology (Fin r)] :
    IsClosed (badSet n k r m) :=
  isClosed_iInter fun _H => isClosed_iInter fun hH => isClosed_not_homogeneous hH.2.1

private lemma badSet_succ_subset (n k r m : ℕ) : badSet n k r (m + 1) ⊆ badSet n k r m := by
  intro π hπ
  rw [mem_badSet] at hπ ⊢
  intro H hH hHfin hlarge
  exact hπ H (hH.trans (Set.Icc_subset_Icc_right (Nat.le_succ m))) hHfin hlarge

/-- Halbeisen 4.5. For all `n, k` and every positive number `r` of colours there is `m` such that, for every
`r`-colouring of the `k`-element subsets of `[n, m]`, some large set `H ⊆ [n, m]` is homogeneous for it. -/
theorem exists_large_homogeneous_in_interval (n k r : ℕ) (hr : 0 < r) :
    ∃ m : ℕ, ∀ π : Finset ℕ → Fin r,
      ∃ H : Set ℕ, H ⊆ Set.Icc n m ∧ IsLarge H ∧ IsHomogeneous π k H := by
  by_contra hcon
  push Not at hcon
  let _ : TopologicalSpace (Fin r) := ⊥
  have : DiscreteTopology (Fin r) := ⟨rfl⟩
  -- Every bad set is nonempty: a colouring defeating every large homogeneous subset of `[n, m]`.
  have hne : ∀ m, (badSet n k r m).Nonempty := by
    intro m
    obtain ⟨π, hπ⟩ := hcon m
    exact ⟨π, mem_badSet.2 fun H h1 _ h3 => hπ H h1 h3⟩
  -- Compactness gives one colouring that is bad for every bound at once.
  obtain ⟨π, hπ⟩ : (⋂ m, badSet n k r m).Nonempty :=
    IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed (badSet n k r)
      (fun m => badSet_succ_subset n k r m) hne (isClosed_badSet (m := 0)).isCompact
      (fun m => isClosed_badSet)
  have hπ' : ∀ m, π ∈ badSet n k r m := fun m => Set.mem_iInter.1 hπ m
  -- The infinite Ramsey theorem gives an infinite homogeneous set inside `[n, ∞)`.
  have hIci : Set.Ici n ∈ infSubsets (Set.univ : Set ℕ) :=
    (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, Set.Ici_infinite n⟩
  obtain ⟨H, hHinf, hHhom⟩ := exists_infSubset_homogeneous k r hr (Set.Ici n) hIci π
  obtain ⟨hHsub, hHinf'⟩ := (mem_infSubsets_nat _ _).1 hHinf
  obtain ⟨c, hc⟩ : ∃ c, ∀ x ∈ finSubsets H k, π x = c := hHhom
  -- Let `a` be the least element of `H`, and take `a + 1` elements of `H` including `a`.
  have haH : sInf H ∈ H := Nat.sInf_mem hHinf'.nonempty
  obtain ⟨T, hTsub, hTcard⟩ :=
    (hHinf'.sdiff (Set.finite_singleton (sInf H))).exists_subset_card_eq (sInf H)
  have haT : sInf H ∉ T := fun h => (hTsub h).2 rfl
  set S : Finset ℕ := insert (sInf H) T with hS_def
  have hScard : S.card = sInf H + 1 := by
    rw [hS_def, Finset.card_insert_of_notMem haT, hTcard]
  have hSH : (S : Set ℕ) ⊆ H := by
    rw [hS_def, Finset.coe_insert]
    exact Set.insert_subset_iff.2 ⟨haH, fun x hx => (hTsub hx).1⟩
  have hSlarge : IsLarge (S : Set ℕ) := by
    rw [isLarge_coe_finset_iff]
    refine ⟨sInf H, Finset.mem_insert_self _ _, fun x hx => Nat.sInf_le (hSH hx), ?_⟩
    rw [hScard]
    omega
  have hSIcc : (S : Set ℕ) ⊆ Set.Icc n (S.sup id) := by
    intro x hx
    exact ⟨hHsub (hSH hx), Finset.le_sup (f := id) hx⟩
  have hShom : IsHomogeneous π k (S : Set ℕ) :=
    ⟨c, fun x hx => hc x ⟨hx.1.trans hSH, hx.2⟩⟩
  exact (mem_badSet.1 (hπ' (S.sup id))) (S : Set ℕ) hSIcc (Finset.finite_toSet S) hSlarge hShom

end Halbeisen

end I4_5

section S_product_mod7_example

/-!
## Halbeisen 4.S.product_mod7_example: an infinite monochromatic product of sets of multiples

The book's first example of a generalisation of Ramsey's theorem colours the product
`[ω]^2 × [ω]^3 × [ω]^1` with two colours by a primality test on `2 ^ (x₁ · x₂) + 13 ^ (y₁ · y₂ · y₃) + 17 ^ z₁ - 3`.
It then observes that, for the infinite sets `H₁` of multiples of three, `H₂` of multiples of two and `H₃` of
multiples of six, a calculation modulo seven shows that `[H₁]^2 × [H₂]^3 × [H₃]^1` is an infinite monochromatic set.
The colouring is formalized as `pi1Colouring`, a total function on triples of finite sets of naturals
(`Fin 3 → Finset ℕ → Fin 2`), where the product of the elements of a finite set stands for the book's product of
its elements. The sizes `2, 3, 1` and the sets `H₁, H₂, H₃` are `productSizes` and `productSets`. The claims are
that the product `[H₁]^2 × [H₂]^3 × [H₃]^1` is monochromatic for `pi1Colouring`, and that it is infinite.
Both `pi1Colouring` and the two auxiliary sequences are local to this item and are marked `LOCAL DEF` below.
No claim of the item is deferred, and no degenerate-case hypothesis is added.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen 4.S.product_mod7_example. The sizes `2, 3, 1` of the three coordinates of the product
`[ω]^2 × [ω]^3 × [ω]^1`. -/
def productSizes : Fin 3 → ℕ := ![2, 3, 1]

-- LOCAL DEF
/-- Halbeisen 4.S.product_mod7_example. The sets `H₁ = {3 k : k ∈ ω}`, `H₂ = {2 k : k ∈ ω}` and
`H₃ = {6 k : k ∈ ω}` of multiples of three, two and six, in the order of the coordinates. -/
def productSets : Fin 3 → Set ℕ :=
  ![Set.range fun k : ℕ => 3 * k, Set.range fun k : ℕ => 2 * k, Set.range fun k : ℕ => 6 * k]

-- LOCAL DEF
/-- Halbeisen 4.S.product_mod7_example. The colouring `π₁` of the product `[ω]^2 × [ω]^3 × [ω]^1` with two
colours. A triple `x = (x₀, x₁, x₂)` of finite sets, of sizes `2, 3, 1`, gets colour `1` when
`2 ^ (∏ x₀) + 13 ^ (∏ x₁) + 17 ^ (∏ x₂) - 3` is prime and colour `0` otherwise, where `∏ xᵢ` is the product of
the elements of `xᵢ`. On the book's domain this is the book's colouring. The subtraction is harmless: the sum of
the three powers is at least `3`. -/
def pi1Colouring (x : Fin 3 → Finset ℕ) : Fin 2 :=
  if Nat.Prime (2 ^ (∏ a ∈ x 0, a) + 13 ^ (∏ a ∈ x 1, a) + 17 ^ (∏ a ∈ x 2, a) - 3) then 1 else 0

-- The power of two of an exponent divisible by three is congruent to one modulo seven, and similarly for
-- the other bases used in the colouring.
private lemma pow_mod_seven_of_dvd {b k e : ℕ} (hb : b ^ k % 7 = 1) (hk : k ∣ e) : b ^ e % 7 = 1 := by
  obtain ⟨m, rfl⟩ := hk
  rw [pow_mul, Nat.pow_mod, hb, one_pow]
  norm_num

private lemma seven_dvd_sub (A B C : ℕ) (hA : A % 7 = 1) (hB : B % 7 = 1) (hC : C % 7 = 1) :
    7 ∣ A + B + C - 3 := by
  omega

-- A nonempty finite set of multiples of `d` has a member, which is a multiple of `d` and divides the product.
private lemma dvd_prod_of_mem_finSubsets {d n : ℕ} {S : Set ℕ} (hS : ∀ a ∈ S, d ∣ a) {s : Finset ℕ}
    (hs : s ∈ finSubsets S n) (hn : 0 < n) : d ∣ ∏ a ∈ s, a := by
  have hc : 0 < s.card := hs.2 ▸ hn
  obtain ⟨a, ha⟩ := Finset.card_pos.mp hc
  have haS : a ∈ S := hs.1 (Finset.mem_coe.mpr ha)
  exact (hS a haS).trans (Finset.dvd_prod_of_mem (fun a : ℕ => a) ha)

private lemma dvd_of_mem_range_mul {d a : ℕ} (h : a ∈ Set.range fun k : ℕ => d * k) : d ∣ a := by
  obtain ⟨k, rfl⟩ := Set.mem_range.mp h
  exact dvd_mul_right d k

-- A set of two distinct multiples of three has product different from three.
private lemma prod_ne_three_of_pair {s : Finset ℕ} (hs : s ∈ finSubsets (Set.range fun k : ℕ => 3 * k) 2) :
    ∏ a ∈ s, a ≠ 3 := by
  obtain ⟨a, b, hab, rfl⟩ := Finset.card_eq_two.mp hs.2
  have ha3 : 3 ∣ a := dvd_of_mem_range_mul (hs.1 (by simp))
  have hb3 : 3 ∣ b := dvd_of_mem_range_mul (hs.1 (by simp))
  obtain ⟨k, rfl⟩ := ha3
  obtain ⟨j, rfl⟩ := hb3
  rw [Finset.prod_pair hab]
  intro h
  have h' : 9 * (k * j) = 3 := by rw [← h]; ring
  generalize k * j = t at h'
  omega

-- The colour of a triple is `0` whenever the exponents are as in the book's product: the number is
-- divisible by seven and different from seven, hence not prime.
private lemma not_prime_of_pows {P0 P1 P2 : ℕ} (h0 : 3 ∣ P0) (h1 : 2 ∣ P1) (h2 : 6 ∣ P2) (hP0 : P0 ≠ 3) :
    ¬ Nat.Prime (2 ^ P0 + 13 ^ P1 + 17 ^ P2 - 3) := by
  intro hp
  have hA : 2 ^ P0 % 7 = 1 := pow_mod_seven_of_dvd (b := 2) (k := 3) (by norm_num) h0
  have hB : 13 ^ P1 % 7 = 1 := pow_mod_seven_of_dvd (b := 13) (k := 2) (by norm_num) h1
  have hC : 17 ^ P2 % 7 = 1 := pow_mod_seven_of_dvd (b := 17) (k := 6) (by norm_num) h2
  have hA1 : 1 ≤ 2 ^ P0 := Nat.one_le_pow _ _ (by norm_num)
  have hB1 : 1 ≤ 13 ^ P1 := Nat.one_le_pow _ _ (by norm_num)
  have hC1 : 1 ≤ 17 ^ P2 := Nat.one_le_pow _ _ (by norm_num)
  have h7 : 7 ∣ 2 ^ P0 + 13 ^ P1 + 17 ^ P2 - 3 := seven_dvd_sub _ _ _ hA hB hC
  rcases hp.eq_one_or_self_of_dvd 7 h7 with h | h
  · omega
  · have hsum : 2 ^ P0 + 13 ^ P1 + 17 ^ P2 = 10 := by omega
    have hB' : 13 ^ P1 = 1 := by
      rcases Nat.eq_zero_or_pos P1 with h1z | h1p
      · subst h1z
        simp
      · have h13 : 13 ^ 1 ≤ 13 ^ P1 := Nat.pow_le_pow_right (by norm_num) h1p
        rw [pow_one] at h13
        omega
    have hC' : 17 ^ P2 = 1 := by
      rcases Nat.eq_zero_or_pos P2 with h2z | h2p
      · subst h2z
        simp
      · have h17 : 17 ^ 1 ≤ 17 ^ P2 := Nat.pow_le_pow_right (by norm_num) h2p
        rw [pow_one] at h17
        omega
    have h8 : 2 ^ P0 = 2 ^ 3 := by
      have h8' : (2 : ℕ) ^ 3 = 8 := by norm_num
      rw [h8']
      omega
    exact hP0 (Nat.pow_right_injective (le_refl 2) h8)

-- The sets of multiples in the statement are infinite families of the prescribed sizes.
private lemma mem_finSubsets_of_dvd {d n : ℕ} {s : Finset ℕ} (hd : ∀ a ∈ s, d ∣ a) (hc : s.card = n) :
    s ∈ finSubsets (Set.range fun k : ℕ => d * k) n := by
  show (s : Set ℕ) ⊆ Set.range (fun k : ℕ => d * k) ∧ s.card = n
  refine ⟨fun a ha => ?_, hc⟩
  obtain ⟨c, hc'⟩ := hd a (Finset.mem_coe.mp ha)
  exact Set.mem_range.mpr ⟨c, hc'.symm⟩

/-- Halbeisen 4.S.product_mod7_example. The product `[H₁]^2 × [H₂]^3 × [H₃]^1` of the sets of multiples of
three, two and six is monochromatic for the colouring `π₁`: all its triples receive one colour. -/
theorem pi1Colouring_isMonochromaticProduct :
    IsMonochromaticProduct pi1Colouring productSizes productSets := by
  unfold IsMonochromaticProduct
  refine ⟨0, fun x hx => ?_⟩
  have h0 : x 0 ∈ finSubsets (Set.range fun k : ℕ => 3 * k) 2 := hx 0
  have h1 : x 1 ∈ finSubsets (Set.range fun k : ℕ => 2 * k) 3 := hx 1
  have h2 : x 2 ∈ finSubsets (Set.range fun k : ℕ => 6 * k) 1 := hx 2
  have hP0 : 3 ∣ ∏ a ∈ x 0, a :=
    dvd_prod_of_mem_finSubsets (fun a ha => dvd_of_mem_range_mul ha) h0 (by norm_num)
  have hP1 : 2 ∣ ∏ a ∈ x 1, a :=
    dvd_prod_of_mem_finSubsets (fun a ha => dvd_of_mem_range_mul ha) h1 (by norm_num)
  have hP2 : 6 ∣ ∏ a ∈ x 2, a :=
    dvd_prod_of_mem_finSubsets (fun a ha => dvd_of_mem_range_mul ha) h2 (by norm_num)
  unfold pi1Colouring
  rw [ite_eq_right (not_prime_of_pows hP0 hP1 hP2 (prod_ne_three_of_pair h0))]

/-- Halbeisen 4.S.product_mod7_example. The product `[H₁]^2 × [H₂]^3 × [H₃]^1` of the sets of multiples of three,
two and six is an infinite set: it has infinitely many triples of finite sets of the prescribed sizes. -/
theorem productSets_product_infinite :
    {x : Fin 3 → Finset ℕ | ∀ i, x i ∈ finSubsets (productSets i) (productSizes i)}.Infinite := by
  refine Set.infinite_of_injective_forall_mem
    (f := fun n : ℕ => (![{0, 3}, {0, 2, 4}, {6 * n}] : Fin 3 → Finset ℕ)) ?_ ?_
  · intro m n h
    have h2 : ({6 * m} : Finset ℕ) = {6 * n} := congrFun h 2
    have h6 : 6 * m = 6 * n := Finset.singleton_inj.mp h2
    omega
  · intro n
    have mem0 : ({0, 3} : Finset ℕ) ∈ finSubsets (Set.range fun k : ℕ => 3 * k) 2 :=
      mem_finSubsets_of_dvd (by decide) (by decide)
    have mem1 : ({0, 2, 4} : Finset ℕ) ∈ finSubsets (Set.range fun k : ℕ => 2 * k) 3 :=
      mem_finSubsets_of_dvd (by decide) (by decide)
    have mem2 : ({6 * n} : Finset ℕ) ∈ finSubsets (Set.range fun k : ℕ => 6 * k) 1 :=
      mem_finSubsets_of_dvd (by simp) (by simp)
    rw [Set.mem_ofPred_eq]
    intro i
    fin_cases i
    · exact mem0
    · exact mem1
    · exact mem2

end Halbeisen

end S_product_mod7_example

section S_product_unbounded_example

/-!
## Halbeisen 4.S.product_unbounded_example: a 2-colouring of pairs of singletons with no infinite monochromatic product

The item defines a 2-colouring of `[ω]^1 × [ω]^1`, which gives colour `1` to a pair of singletons `({x}, {y})`
exactly when `x < y`. It states two facts about it: for any two infinite sets `H₁, H₂ ⊆ ω` the product
`[H₁]^1 × [H₂]^1` is not monochromatic, and there are arbitrarily large finite sets `M₁, M₂ ⊆ ω` for which the
product `[M₁]^1 × [M₂]^1` is monochromatic. The colouring is formalized as `productOrderColouring`, a total
function on pairs of finite sets of naturals (`(Fin 2 → Finset ℕ) → Fin 2`), and monochromatic products are the
glossary notion `IsMonochromaticProduct`. The colouring is a `LOCAL DEF`: it is used only by this item.
Its values on pairs of singletons are the book's colouring; on other pairs it extends the rule in the obvious
way (colour `1` when the whole first set lies below the second), and no statement uses those values.

Both claims are proved. The item's remark that the two facts are easy to
see is motivation and is not formalized. No claim of the item is deferred, and no degenerate-case hypothesis is
added.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen 4.S.product_unbounded_example. The 2-colouring `π₂` of `[ω]^1 × [ω]^1`: a pair `(s₀, s₁)` of
finite sets gets colour `1` when every element of `s₀` is smaller than every element of `s₁`, and colour `0`
otherwise. On singletons `({x}, {y})` this is the book's rule, colour `1` exactly when `x < y`. -/
def productOrderColouring (x : Fin 2 → Finset ℕ) : Fin 2 :=
  if ∀ a ∈ x 0, ∀ b ∈ x 1, a < b then 1 else 0

/-- A singleton `{a}` is a `1`-element subset of any set containing `a`. -/
private lemma singleton_mem_finSubsets {S : Set ℕ} {a : ℕ} (h : a ∈ S) : ({a} : Finset ℕ) ∈ finSubsets S 1 := by
  simp [finSubsets, h]

/-- The colour of a pair of singletons `({a}, {b})` with `a < b` is `1`. -/
private lemma productOrderColouring_singletons_of_lt {a b : ℕ} (h : a < b) :
    productOrderColouring ![{a}, {b}] = 1 := by
  have hall : ∀ a' ∈ (![{a}, {b}] : Fin 2 → Finset ℕ) 0, ∀ b' ∈ (![{a}, {b}] : Fin 2 → Finset ℕ) 1,
      a' < b' := by
    intro a' ha' b' hb'
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Finset.mem_singleton] at ha' hb'
    subst ha' hb'
    exact h
  unfold productOrderColouring
  split_ifs with hc
  · rfl
  · exact absurd hall hc

/-- The colour of a pair of singletons `({a}, {b})` with `b ≤ a` is `0`. -/
private lemma productOrderColouring_singletons_of_le {a b : ℕ} (h : b ≤ a) :
    productOrderColouring ![{a}, {b}] = 0 := by
  unfold productOrderColouring
  split_ifs with hall
  · exact absurd (hall a (by simp) b (by simp)) (not_lt.2 h)
  · rfl

/-- Halbeisen 4.S.product_unbounded_example. For any two infinite sets `H₁, H₂ ⊆ ω`, the product
`[H₁]^1 × [H₂]^1` is not monochromatic for the colouring `π₂`. -/
theorem not_isMonochromaticProduct_of_infinite (H₁ H₂ : Set ℕ) (h₁ : H₁.Infinite) (h₂ : H₂.Infinite) :
    ¬ IsMonochromaticProduct productOrderColouring ![1, 1] ![H₁, H₂] := by
  unfold IsMonochromaticProduct
  rintro ⟨c, hc⟩
  have key : ∀ a ∈ H₁, ∀ b ∈ H₂, productOrderColouring ![{a}, {b}] = c := by
    intro a ha b hb
    apply hc
    rw [Fin.forall_fin_two]
    exact ⟨singleton_mem_finSubsets ha, singleton_mem_finSubsets hb⟩
  obtain ⟨a₀, ha₀⟩ := h₁.nonempty
  obtain ⟨b₀, hb₀⟩ := h₂.nonempty
  obtain ⟨b₁, hb₁, hlt₁⟩ := h₂.exists_gt a₀
  obtain ⟨a₁, ha₁, hlt₂⟩ := h₁.exists_gt b₀
  have e₁ := key a₀ ha₀ b₁ hb₁
  have e₀ := key a₁ ha₁ b₀ hb₀
  rw [productOrderColouring_singletons_of_lt hlt₁] at e₁
  rw [productOrderColouring_singletons_of_le hlt₂.le] at e₀
  exact absurd (e₁.trans e₀.symm) (by decide)

/-- Halbeisen 4.S.product_unbounded_example. For every `n ∈ ω` there are finite sets `M₁, M₂ ⊆ ω`, each with at
least `n` elements, such that the product `[M₁]^1 × [M₂]^1` is monochromatic for the colouring `π₂`. -/
theorem exists_finite_isMonochromaticProduct (n : ℕ) :
    ∃ M₁ M₂ : Set ℕ, M₁.Finite ∧ M₂.Finite ∧ n ≤ M₁.ncard ∧ n ≤ M₂.ncard ∧
      IsMonochromaticProduct productOrderColouring ![1, 1] ![M₁, M₂] := by
  refine ⟨(Finset.range n : Set ℕ), (Finset.Ico n (2 * n) : Set ℕ), (Finset.range n).finite_toSet,
    (Finset.Ico n (2 * n)).finite_toSet, ?_, ?_, ?_⟩
  · rw [Set.ncard_coe_finset, Finset.card_range]
  · rw [Set.ncard_coe_finset, Nat.card_Ico]
    omega
  · unfold IsMonochromaticProduct
    refine ⟨1, fun x hx => ?_⟩
    have h0 := Finset.mem_powersetCard.1
      ((mem_finSubsets_coe (Finset.range n) 1 (x 0)).1 (hx 0))
    have h1 := Finset.mem_powersetCard.1
      ((mem_finSubsets_coe (Finset.Ico n (2 * n)) 1 (x 1)).1 (hx 1))
    have hall : ∀ a ∈ x 0, ∀ b ∈ x 1, a < b := by
      intro a ha b hb
      have ha' := Finset.mem_range.1 (h0.1 ha)
      have hb' := Finset.mem_Ico.1 (h1.1 hb)
      omega
    unfold productOrderColouring
    split_ifs with hc
    · rfl
    · exact absurd hall hc

end Halbeisen

end S_product_unbounded_example

section I4_6

/-!
## Halbeisen 4.6: monochromatic products of finite sets

The theorem is a product form of the finite Ramsey theorem. Given `r ≥ 1` colours and exponents `n₁, …, nₗ`,
for every bound `m` at least each `nᵢ` there is a finite `N` such that every `r`-colouring of the product of the
families `[N]^{nᵢ}` has, for each `i`, a set `Mᵢ ∈ [N]^m` whose product `[M₁]^{n₁} × ⋯ × [Mₗ]^{nₗ}` is
monochromatic. Colourings of products are total functions on tuples of finite sets, and monochromatic products are
the glossary notion `IsMonochromaticProduct`. The book's `N` and `Mᵢ` are natural numbers and finite subsets of
`ω`, rendered as `ℕ` and `Finset ℕ` with `[N]^m` given by `finSubsets (Set.Iio N) m`. The statement has no extra
hypotheses: the case `l = 0` is covered vacuously by the bound on `m`.

The proof is by induction on `l`, peeling off the first coordinate. The induction step is a product argument:
the colour of a first entry records the tuple of sets given by the induction hypothesis together with the
colour of the remaining product, and the finite Ramsey theorem (Corollary 4.2) applied to these combined colours
yields a set whose first-coordinate sets all share one such tuple and one colour. The colour count is finite
because the candidate tuples are `m`-element subsets of a fixed finite range.
-/

namespace Halbeisen

/-- Membership in `finSubsets` unfolded. -/
private lemma mem_finSubsets_iff'_I4_6 {S : Set ℕ} {x : Finset ℕ} {m : ℕ} :
    x ∈ finSubsets S m ↔ (x : Set ℕ) ⊆ S ∧ x.card = m :=
  Iff.rfl

/-- Enlarging the ambient set keeps membership in `finSubsets`. -/
private lemma finSubsets_mono' {S T : Set ℕ} {x : Finset ℕ} {m : ℕ} (hx : x ∈ finSubsets S m)
    (hST : S ⊆ T) : x ∈ finSubsets T m :=
  mem_finSubsets_iff'_I4_6.2 ⟨((mem_finSubsets_iff'_I4_6.1 hx).1).trans hST, (mem_finSubsets_iff'_I4_6.1 hx).2⟩

/-- An `m`-element subset of `Finset.range K` is an `m`-element subset of `Set.Iio N` when `K ≤ N`. -/
private lemma finSubsets_of_powersetCard {K m N : ℕ} {A : Finset ℕ}
    (hA : A ∈ (Finset.range K).powersetCard m) (hle : K ≤ N) : A ∈ finSubsets (Set.Iio N) m := by
  rw [Finset.mem_powersetCard] at hA
  refine mem_finSubsets_iff'_I4_6.2 ⟨fun a ha => ?_, hA.2⟩
  have h := hA.1 (Finset.mem_coe.1 ha)
  exact Set.mem_Iio.2 (lt_of_lt_of_le (Finset.mem_range.1 h) hle)

/-- An `m`-element subset of `Set.Iio N` with `N ≤ K` is an `m`-element subset of `Finset.range K`. -/
private lemma mem_powersetCard_of_finSubsets {K m N : ℕ} {A : Finset ℕ}
    (hA : A ∈ finSubsets (Set.Iio N) m) (hle : N ≤ K) : A ∈ (Finset.range K).powersetCard m := by
  obtain ⟨h1, h2⟩ := mem_finSubsets_iff'_I4_6.1 hA
  rw [Finset.mem_powersetCard]
  refine ⟨fun a ha => ?_, h2⟩
  have h := h1 (Finset.mem_coe.2 ha)
  exact Finset.mem_range.2 (lt_of_lt_of_le (Set.mem_Iio.1 h) hle)

/-- The colours of the product argument: a tuple of `m`-element subsets of `Finset.range K`, one for each
coordinate, together with one of `r` colours. -/
private abbrev ProdColour (l r K m : ℕ) : Type :=
  (Fin l → ↥((Finset.range K).powersetCard m)) × Fin r

/-- The induction on `l`, quantified over all `r` and all exponent vectors. -/
private theorem product_ramsey_aux (l : ℕ) : ∀ (r : ℕ), 0 < r → ∀ (n : Fin l → ℕ) (m : ℕ),
    (∀ i, n i ≤ m) →
      ∃ N : ℕ, ∀ π : (Fin l → Finset ℕ) → Fin r,
        ∃ M : Fin l → Finset ℕ, (∀ i, M i ∈ finSubsets (Set.Iio N) m) ∧
          IsMonochromaticProduct π n (fun i => (M i : Set ℕ)) := by
  induction l with
  | zero =>
    intro r _ n m _
    refine ⟨0, fun π => ⟨fun i => Fin.elim0 i, fun i => Fin.elim0 i, ?_⟩⟩
    unfold IsMonochromaticProduct
    exact ⟨π (fun i => Fin.elim0 i), fun x _ => congrArg π (Subsingleton.elim _ _)⟩
  | succ l ih =>
    intro r hr n m hn
    obtain ⟨Nl, hNl⟩ := ih r hr (fun i => n i.succ) m (fun i => hn i.succ)
    obtain ⟨K, hKl, hKm⟩ : ∃ K, Nl ≤ K ∧ m ≤ K := ⟨Nl + m, by omega, by omega⟩
    have hPne : ((Finset.range K).powersetCard m).Nonempty := by
      obtain ⟨A, hAs, hA⟩ := Finset.exists_subset_card_eq (s := Finset.range K) (n := m)
        (by rw [Finset.card_range]; exact hKm)
      exact ⟨A, Finset.mem_powersetCard.2 ⟨hAs, hA⟩⟩
    have hκpos : 0 < Fintype.card (ProdColour l r K m) := by
      obtain ⟨A, hA⟩ := hPne
      exact Fintype.card_pos_iff.2 ⟨((fun _ => ⟨A, hA⟩), ⟨0, hr⟩)⟩
    obtain ⟨NR, _, hRam⟩ :=
      finite_ramsey_theorem m (n 0) (Fintype.card (ProdColour l r K m)) hκpos (hn 0)
    refine ⟨max K NR, fun π => ?_⟩
    have hchoice : ∀ F : Finset ℕ, ∃ M' : Fin l → ↥((Finset.range K).powersetCard m),
        ∃ c : Fin r, ∀ X : Fin l → Finset ℕ,
          (∀ i, X i ∈ finSubsets ((M' i : Finset ℕ) : Set ℕ) (n i.succ)) →
            π (Fin.cons F X : Fin (l + 1) → Finset ℕ) = c := by
      intro F
      obtain ⟨M, hMmem, hmono⟩ := hNl (fun X => π (Fin.cons F X : Fin (l + 1) → Finset ℕ))
      unfold IsMonochromaticProduct at hmono
      obtain ⟨c, hc⟩ := hmono
      exact ⟨fun i => ⟨M i, mem_powersetCard_of_finSubsets (hMmem i) hKl⟩, c,
        fun X hX => hc X hX⟩
    choose M' cF hF using hchoice
    let G : Finset ℕ → ProdColour l r K m := fun F => (M' F, cF F)
    obtain ⟨M0, hM0, hcol⟩ := hRam (fun F => (Fintype.equivFin (ProdColour l r K m)) (G F))
    unfold IsHomogeneous IsMonochromatic at hcol
    obtain ⟨c0, hc0⟩ := hcol
    obtain ⟨F0, hF0M0, hF0card⟩ := Finset.exists_subset_card_eq (s := M0) (n := n 0)
      (by rw [(mem_finSubsets_iff'_I4_6.1 hM0).2]; exact hn 0)
    have hF0mem : F0 ∈ finSubsets (M0 : Set ℕ) (n 0) :=
      mem_finSubsets_iff'_I4_6.2 ⟨Finset.coe_subset.2 hF0M0, hF0card⟩
    have hkey : ∀ x ∈ finSubsets (M0 : Set ℕ) (n 0), G x = G F0 := by
      intro x hx
      apply (Fintype.equivFin (ProdColour l r K m)).injective
      exact (hc0 x hx).trans (hc0 F0 hF0mem).symm
    refine ⟨(Fin.cons M0 (fun j => ((M' F0 j : Finset ℕ))) : Fin (l + 1) → Finset ℕ), ?_, ?_⟩
    · intro i
      induction i using Fin.cases with
      | zero =>
        simp only [Fin.cons_zero]
        exact finSubsets_mono' hM0 (Set.Iio_subset_Iio (le_max_right K _))
      | succ j =>
        simp only [Fin.cons_succ]
        exact finSubsets_of_powersetCard (M' F0 j).2 (le_max_left K _)
    · unfold IsMonochromaticProduct
      refine ⟨cF F0, fun x hx => ?_⟩
      have hx0 : x 0 ∈ finSubsets (M0 : Set ℕ) (n 0) := by
        have h := hx 0
        simpa using h
      have hG : G (x 0) = G F0 := hkey (x 0) hx0
      have hM'eq : M' (x 0) = M' F0 := congrArg Prod.fst hG
      have hc_eq : cF (x 0) = cF F0 := congrArg Prod.snd hG
      have hxt : ∀ j : Fin l,
          Fin.tail x j ∈ finSubsets (((M' (x 0) j : Finset ℕ)) : Set ℕ) (n j.succ) := by
        intro j
        rw [hM'eq]
        have h := hx j.succ
        simp only [Fin.cons_succ] at h
        exact h
      have hpi := hF (x 0) (Fin.tail x) hxt
      rw [Fin.cons_self_tail] at hpi
      rw [hpi, hc_eq]

/-- Halbeisen 4.6. For every `m` with `m ≥ nᵢ` for all `i`, there is `N` such that every `r`-colouring of
the product `[N]^{n₁} × ⋯ × [N]^{nₗ}` admits sets `Mᵢ ∈ [N]^m` with `[M₁]^{n₁} × ⋯ × [Mₗ]^{nₗ}`
monochromatic. -/
theorem finite_product_ramsey (r l : ℕ) (hr : 0 < r) (n : Fin l → ℕ) :
    ∀ m : ℕ, (∀ i, n i ≤ m) →
      ∃ N : ℕ, ∀ π : (Fin l → Finset ℕ) → Fin r,
        ∃ M : Fin l → Finset ℕ, (∀ i, M i ∈ finSubsets (Set.Iio N) m) ∧
          IsMonochromaticProduct π n (fun i => (M i : Set ℕ)) :=
  fun m hm => product_ramsey_aux l r hr n m hm

end Halbeisen

end I4_6

section S_ramsey_original

/-!
## Halbeisen 4 (unnumbered: ramsey_original): Ramsey's original theorem

This item states Ramsey's original theorem, in which the set being coloured is an arbitrary infinite set `A`
rather than a subset of `ω`: for every `n`, every positive number `r` of colours and every `r`-colouring of the
`n`-element subsets of `A`, there is an infinite `H ⊆ A` whose `n`-element subsets all have one colour. The
statement is universe-polymorphic in the type of `A`, and the colouring is a total function on finite sets whose
values on `[A]^n` alone matter, as in the chapter glossary. The infinite set `H` is written out as `H ⊆ A` with
`H.Infinite`, because the glossary's `infSubsets` requires countability, which the book's statement does not.
No degenerate-case hypothesis is added: for `n = 0` every set is homogeneous, and the statement holds as written.

The second theorem records the book's remark that, under the Axiom of Choice, every infinite set has a countably
infinite subset, so that Ramsey's theorem for subsets of `ω` (Halbeisen 4.0) implies the original version. Lean
works with classical logic and choice throughout, so the first result is what the choice remark gives; the
second is stated with the countable case as an explicit hypothesis. The remark that the original theorem cannot
be proved without some choice principle is a metamathematical claim (the book's Proposition 8.9 is cited there)
and is not formalized here.
-/

namespace Halbeisen

universe u

/-- A subset of `ω` is a membership in `fin(S)` precisely when it is a subset of `S` of the right size. -/
private theorem mem_finSubsets_iff'_S_ramsey_original {α : Type u} (S : Set α) (n : ℕ) (x : Finset α) :
    x ∈ finSubsets S n ↔ (x : Set α) ⊆ S ∧ x.card = n :=
  Iff.rfl

/-- An embedding of `ℕ` into the infinite set `A`, viewed as a map into `α`. -/
private noncomputable def infEmbedding {α : Type u} (A : Set α) (hA : A.Infinite) : ℕ ↪ α :=
  (Set.Infinite.natEmbedding A hA).trans (Function.Embedding.subtype (· ∈ A))

/-- The image of `ℕ` under `infEmbedding` lies in `A`. -/
private theorem infEmbedding_mem {α : Type u} (A : Set α) (hA : A.Infinite) (k : ℕ) :
    infEmbedding A hA k ∈ A :=
  (Set.Infinite.natEmbedding A hA k).2

/-- Transfer of Ramsey's theorem for `ℕ` to an infinite set `A`: pull the colouring back along an
embedding of `ℕ` into `A`, take an infinite homogeneous set of naturals, and push it forward. -/
private theorem transfer_to_infinite {α : Type u} (A : Set α) (hA : A.Infinite) (n r : ℕ)
    (π : Finset α → Fin r)
    (hω : ∀ π' : Finset ℕ → Fin r, ∃ H : Set ℕ, H.Infinite ∧ IsHomogeneous π' n H) :
    ∃ H : Set α, H ⊆ A ∧ H.Infinite ∧ IsHomogeneous π n H := by
  classical
  set g : ℕ ↪ α := infEmbedding A hA with hgdef
  obtain ⟨H', hH'inf, hH'hom⟩ := hω (fun s => π (s.map g))
  obtain ⟨c, hc⟩ := hH'hom
  have hginj : Function.Injective g := g.injective
  refine ⟨g '' H', ?_, ?_, ?_⟩
  · rintro _ ⟨k, _, rfl⟩
    exact infEmbedding_mem A hA k
  · exact (Set.infinite_image_iff hginj.injOn).2 hH'inf
  · unfold IsHomogeneous IsMonochromatic
    refine ⟨c, fun y hy => ?_⟩
    obtain ⟨hyH, hycard⟩ := (mem_finSubsets_iff'_S_ramsey_original _ _ _).1 hy
    have hx : (y.preimage g hginj.injOn).map g = y := by
      ext a
      rw [Finset.mem_map]
      constructor
      · rintro ⟨k, hk, rfl⟩
        exact Finset.mem_preimage.1 hk
      · intro ha
        obtain ⟨k, _, rfl⟩ := hyH (Finset.mem_coe.2 ha)
        exact ⟨k, Finset.mem_preimage.2 ha, rfl⟩
    have hxH : ((y.preimage g hginj.injOn : Finset ℕ) : Set ℕ) ⊆ H' := by
      intro k hk
      have hk' : g k ∈ y := Finset.mem_preimage.1 (Finset.mem_coe.1 hk)
      obtain ⟨k', hk'H, hk'eq⟩ := hyH (Finset.mem_coe.2 hk')
      rw [hginj hk'eq] at hk'H
      exact hk'H
    have hxc : (y.preimage g hginj.injOn).card = n := by
      rw [← Finset.card_map g, hx, hycard]
    have hcx := hc (y.preimage g hginj.injOn) ((mem_finSubsets_iff'_S_ramsey_original _ _ _).2 ⟨hxH, hxc⟩)
    rw [← hx]
    exact hcx

/-- Halbeisen 4.S.ramsey_original. Ramsey's original theorem: for any infinite set `A`, any number `n`,
any positive number `r` of colours and any colouring of the `n`-element subsets of `A` with `r` colours,
there is an infinite `H ⊆ A` on which the colouring is constant on the `n`-element subsets of `H`. -/
theorem ramsey_original {α : Type u} (A : Set α) (hA : A.Infinite) (n r : ℕ) (hr : 0 < r)
    (π : Finset α → Fin r) :
    ∃ H : Set α, H ⊆ A ∧ H.Infinite ∧ IsHomogeneous π n H := by
  have hUniv : (Set.univ : Set ℕ) ∈ infSubsets (Set.univ : Set ℕ) :=
    (mem_infSubsets_nat _ _).2 ⟨Set.Subset.rfl, Set.infinite_univ⟩
  refine transfer_to_infinite A hA n r π fun π' => ?_
  obtain ⟨H, hH, hHom⟩ := exists_infSubset_homogeneous n r hr Set.univ hUniv π'
  exact ⟨H, ((mem_infSubsets_nat _ _).1 hH).2, hHom⟩

/-- Halbeisen 4.S.ramsey_original (choice remark). Under the Axiom of Choice every infinite set has a
countably infinite subset; the choice principle used is Lean's classical choice. -/
theorem exists_countably_infinite_subset {α : Type u} (A : Set α) (hA : A.Infinite) :
    ∃ B : Set α, B ⊆ A ∧ B.Infinite ∧ B.Countable := by
  refine ⟨Set.range (infEmbedding A hA), ?_, Set.infinite_range_of_injective (infEmbedding A hA).injective,
    Set.countable_range _⟩
  rintro _ ⟨k, rfl⟩
  exact infEmbedding_mem A hA k

/-- Halbeisen 4.S.ramsey_original (choice remark). Assuming Ramsey's theorem for subsets of `ω` in the
form of Halbeisen 4.0 (the hypothesis `hR`), Ramsey's original theorem holds for every infinite set `A`: a
countably infinite subset of `A` is coloured, and the countable case gives the required infinite set. -/
theorem ramsey_original_of_countable_ramsey
    (hR : ∀ (n r : ℕ), 0 < r → ∀ S : Set ℕ, S ∈ infSubsets (Set.univ : Set ℕ) →
      ∀ π : Finset ℕ → Fin r, ∃ H ∈ infSubsets S, IsHomogeneous π n H)
    {α : Type u} (A : Set α) (hA : A.Infinite) (n r : ℕ) (hr : 0 < r) (π : Finset α → Fin r) :
    ∃ H : Set α, H ⊆ A ∧ H.Infinite ∧ IsHomogeneous π n H := by
  have hUniv : (Set.univ : Set ℕ) ∈ infSubsets (Set.univ : Set ℕ) :=
    (mem_infSubsets_nat _ _).2 ⟨Set.Subset.rfl, Set.infinite_univ⟩
  refine transfer_to_infinite A hA n r π fun π' => ?_
  obtain ⟨H, hH, hHom⟩ := hR n r hr Set.univ hUniv π'
  exact ⟨H, ((mem_infSubsets_nat _ _).1 hH).2, hHom⟩

end Halbeisen

end S_ramsey_original

section S_finite_colouring_no_infinite_homogeneous

/-!
## Halbeisen 4.S.finite_colouring_no_infinite_homogeneous: finite colourings of fin(ω) without infinite homogeneous sets

Is there, for any colouring of the finite subsets of `ω` with two colours, an infinite `H ⊆ ω` on whose
finite subsets the colouring is constant? The book says no and gives a witness: colour a finite set by
the parity of its size. That colouring is the local construction `parityColouring` (`0`, blue, for even
size; `1`, red, for odd size), a total function `Finset ℕ → Fin 2`. The claim about it,
`parityColouring_not_constant_on_finSets`, is that for no infinite `H` is it constant on `finSets H`
(the book's `fin(H)`, which contains the empty set). The bare existence of such a colouring is then
derived as `exists_finite_colouring_no_infinite_homogeneous`. Already the empty set and a singleton
inside `H` get different colours, so the proof uses only that `H` is nonempty; the statement keeps the
infiniteness hypothesis because the book asks about infinite sets.

No claim of the item is deferred and no degenerate-case hypothesis is added.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen 4.S.finite_colouring_no_infinite_homogeneous (local construction). The book's witness:
a finite subset of `ω` is coloured `0` (blue) when it has an even number of elements and `1` (red) when
the number is odd. new. -/
def parityColouring (x : Finset ℕ) : Fin 2 :=
  if Even x.card then 0 else 1

/-- Halbeisen 4.S.finite_colouring_no_infinite_homogeneous. For the parity colouring there is no
infinite `H ⊆ ω` on all of whose finite subsets it takes a single colour. -/
theorem parityColouring_not_constant_on_finSets :
    ∀ H : Set ℕ, H.Infinite → ¬ ∃ c : Fin 2, ∀ x ∈ finSets H, parityColouring x = c := by
  intro H hH ⟨c, hc⟩
  -- The empty set (even size) and a singleton from `H` (odd size) get different colours.
  obtain ⟨h, hh⟩ := hH.nonempty
  have h0 := hc ∅ (by simp [finSets])
  have h1 := hc {h} (by simp [finSets, hh])
  simp [parityColouring] at h0 h1
  rw [← h0] at h1
  exact absurd h1 (by decide)

/-- Halbeisen 4.S.finite_colouring_no_infinite_homogeneous. Some colouring of the finite subsets of `ω`
with two colours is constant on the finite subsets of no infinite `H ⊆ ω`; the parity colouring is one. -/
theorem exists_finite_colouring_no_infinite_homogeneous :
    ∃ π : Finset ℕ → Fin 2, ∀ H : Set ℕ, H.Infinite → ¬ ∃ c : Fin 2, ∀ x ∈ finSets H, π x = c :=
  ⟨parityColouring, parityColouring_not_constant_on_finSets⟩

end Halbeisen

end S_finite_colouring_no_infinite_homogeneous

section S_no_infinite_all_sizes_homogeneous

/-!
## Halbeisen 4.S.no_infinite_all_sizes_homogeneous: no infinite set is homogeneous for every size

This unnumbered passage of the overture asks whether some infinite set is homogeneous for every
`n` at once, for a two-colouring of the finite subsets of `ω`, and answers no. The explicit colouring
gives a non-empty finite set the colour red (0) when it is large and blue (1) otherwise. For an
infinite `I` with least element `n`, the `(n + 1)`-element subsets of `I` take both colours. The
book leaves this verification to the reader; it is formalized here as a claim of the item. The
colouring is the local construction `redBlueColouring`, a total function on `Finset ℕ`. The empty
set, which the book does not colour, is given blue; this is harmless, since the emptiness of the set
makes it non-large.

The claim that no infinite set is homogeneous for all sizes at once is stated as a corollary of the
dichromatic claim. No claim of the item is deferred.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
open Classical in
/-- Halbeisen 4.S.no_infinite_all_sizes_homogeneous (local construction). The two-colouring of the
finite subsets of `ω` used in the passage: a set is red (`0`) when it is large, and blue (`1`)
otherwise. Only its values on non-empty finite sets are described by the book. new. -/
noncomputable def redBlueColouring (x : Finset ℕ) : Fin 2 :=
  if IsLarge (x : Set ℕ) then 0 else 1

/-- Halbeisen 4.S.no_infinite_all_sizes_homogeneous. For an infinite `I ⊆ ω` whose least element is
`n`, the `(n + 1)`-element subsets of `I` receive both colours under `redBlueColouring`. -/
theorem dichromatic_finSubsets_succ_of_isLeast (I : Set ℕ) (hI : I.Infinite) (n : ℕ)
    (hn : IsLeast I n) :
    ∃ x ∈ finSubsets I (n + 1), ∃ y ∈ finSubsets I (n + 1),
      redBlueColouring x ≠ redBlueColouring y := by
  have hA : (I \ Set.Iic n).Infinite := hI.sdiff (Set.finite_Iic n)
  obtain ⟨s, hs, hscard⟩ := hA.exists_subset_card_eq (n + 1)
  obtain ⟨t, ht, htcard⟩ := hA.exists_subset_card_eq n
  have hgt : ∀ z ∈ I \ Set.Iic n, n < z := fun z hz => not_le.mp hz.2
  have hnt : n ∉ t := fun h => lt_irrefl n (hgt n (ht h))
  have hxcard : (insert n t).card = n + 1 := by
    rw [Finset.card_insert_of_notMem hnt, htcard]
  have hxmem : insert n t ∈ finSubsets I (n + 1) := by
    refine ⟨?_, hxcard⟩
    intro z hz
    rw [Finset.coe_insert, Set.mem_insert_iff] at hz
    rcases hz with rfl | hz
    · exact hn.1
    · exact (ht hz).1
  have hymem : s ∈ finSubsets I (n + 1) := ⟨fun z hz => (hs hz).1, hscard⟩
  have hxL : IsLarge ((insert n t : Finset ℕ) : Set ℕ) := by
    rw [isLarge_coe_finset_iff]
    refine ⟨n, Finset.mem_insert_self _ _, ?_, ?_⟩
    · intro z hz
      rw [Finset.mem_insert] at hz
      rcases hz with rfl | hz
      · exact le_rfl
      · exact (hgt z (ht hz)).le
    · rw [hxcard]
      omega
  have hyL : ¬ IsLarge (s : Set ℕ) := by
    rw [isLarge_coe_finset_iff]
    rintro ⟨m, hm, _, hlt⟩
    have := hgt m (hs hm)
    omega
  have hxc : redBlueColouring (insert n t) = 0 := by
    simp only [redBlueColouring, hxL, ↓reduceIte]
  have hyc : redBlueColouring s = 1 := by
    simp only [redBlueColouring, hyL, ↓reduceIte]
  exact ⟨insert n t, hxmem, s, hymem, by rw [hxc, hyc]; decide⟩

/-- Halbeisen 4.S.no_infinite_all_sizes_homogeneous. No infinite `I ⊆ ω` is homogeneous for
`redBlueColouring` on all of its `n`-element subsets, for every `n ∈ ω` at once. -/
theorem not_exists_infinite_all_sizes_homogeneous :
    ¬ ∃ I : Set ℕ, I.Infinite ∧ ∀ m : ℕ, IsHomogeneous redBlueColouring m I := by
  rintro ⟨I, hI, hhom⟩
  have hmem : sInf I ∈ I := Nat.sInf_mem hI.nonempty
  obtain ⟨c, hc⟩ : ∃ c, ∀ x ∈ finSubsets I (sInf I + 1), redBlueColouring x = c :=
    hhom (sInf I + 1)
  obtain ⟨x, hx, y, hy, hxy⟩ :=
    dichromatic_finSubsets_succ_of_isLeast I hI (sInf I) ⟨hmem, fun z hz => Nat.sInf_le hz⟩
  exact hxy ((hc x hx).trans (hc y hy).symm)

end Halbeisen

end S_no_infinite_all_sizes_homogeneous

section I4_7

/-!
## Halbeisen 4.7: almost homogeneous sets for countably many colourings

The proposition says that, given a sequence of positive numbers of colours `r k` and a sequence of positive
arities `n k`, together with a colouring `π k` of the `n k`-element subsets of `ω` with `r k` colours for each
`k`, there is an infinite set `H ⊆ ω` that is almost homogeneous for every `π k` at once. The colourings are
total functions on finite sets with values in `Fin (r k)`, and only their values on `[ω]^(n k)` matter. Almost
homogeneity is the glossary notion `IsAlmostHomogeneous`, and the infinite set is stated with `Set.Infinite`.

The book's remark that the index sets may be finite is covered by indexing with all of `ω`: a finite family of
colourings can be padded to an infinite one, so the sequences `r`, `n` and `π` are taken on `ℕ`. The book's proof
is by diagonalisation and uses Ramsey's Theorem 4.0 (Halbeisen 4.0), which is not restated here. The proof below
follows it: a decreasing sequence of infinite sets `H k`, each homogeneous for `π k`, is chosen by Ramsey's
theorem, the least element of each is taken, and the set of these least elements is almost homogeneous for every
colouring.
-/

namespace Halbeisen

open Set

/-- A homogeneous set is homogeneous for any subset of it. -/
private theorem isHomogeneous_of_subset {κ : Type*} {π : Finset ℕ → κ} {n : ℕ} {H H' : Set ℕ}
    (hsub : H' ⊆ H) (h : IsHomogeneous π n H) : IsHomogeneous π n H' := by
  obtain ⟨c, hc⟩ := h
  refine ⟨c, fun x hx => hc x ?_⟩
  simp only [finSubsets, Set.mem_ofPred_eq] at hx ⊢
  exact ⟨hx.1.trans hsub, hx.2⟩

/-- The diagonal sequence: `diagSeq hom k` is the `k`-th set chosen by repeatedly applying `hom` to the
previous set with its least element removed. -/
private noncomputable def diagSeq_I4_7 (hom : ℕ → Set ℕ → Set ℕ) : ℕ → Set ℕ
  | 0 => hom 0 Set.univ
  | k + 1 => hom (k + 1) (diagSeq_I4_7 hom k \ {sInf (diagSeq_I4_7 hom k)})

/-- The least element of the `k`-th set of the diagonal sequence. -/
private noncomputable def diagPt (hom : ℕ → Set ℕ → Set ℕ) (k : ℕ) : ℕ :=
  sInf (diagSeq_I4_7 hom k)

private theorem diagSeq_infinite (hom : ℕ → Set ℕ → Set ℕ)
    (hinf : ∀ k S, S.Infinite → (hom k S).Infinite) : ∀ k, (diagSeq_I4_7 hom k).Infinite := by
  intro k
  induction k with
  | zero => exact hinf 0 _ Set.infinite_univ
  | succ k ih => exact hinf (k + 1) _ (ih.sdiff (Set.finite_singleton _))

private theorem diagSeq_succ_subset (hom : ℕ → Set ℕ → Set ℕ)
    (hsub : ∀ k S, S.Infinite → hom k S ⊆ S) (hinf : ∀ k S, S.Infinite → (hom k S).Infinite)
    (k : ℕ) : diagSeq_I4_7 hom (k + 1) ⊆ diagSeq_I4_7 hom k \ {diagPt hom k} :=
  hsub (k + 1) _ ((diagSeq_infinite hom hinf k).sdiff (Set.finite_singleton _))

private theorem diagSeq_anti (hom : ℕ → Set ℕ → Set ℕ)
    (hsub : ∀ k S, S.Infinite → hom k S ⊆ S) (hinf : ∀ k S, S.Infinite → (hom k S).Infinite) :
    Antitone (diagSeq_I4_7 hom) := by
  refine antitone_nat_of_succ_le fun k => ?_
  exact (diagSeq_succ_subset hom hsub hinf k).trans Set.sdiff_subset

private theorem diagPt_mem (hom : ℕ → Set ℕ → Set ℕ) (hinf : ∀ k S, S.Infinite → (hom k S).Infinite)
    (k : ℕ) : diagPt hom k ∈ diagSeq_I4_7 hom k :=
  Nat.sInf_mem (diagSeq_infinite hom hinf k).nonempty

private theorem diagPt_strictMono (hom : ℕ → Set ℕ → Set ℕ)
    (hsub : ∀ k S, S.Infinite → hom k S ⊆ S) (hinf : ∀ k S, S.Infinite → (hom k S).Infinite) :
    StrictMono (diagPt hom) := by
  refine strictMono_nat_of_lt_succ fun k => ?_
  have hmem := diagSeq_succ_subset hom hsub hinf k (diagPt_mem hom hinf (k + 1))
  have hne : diagPt hom (k + 1) ≠ diagPt hom k := fun h => hmem.2 (Set.mem_singleton_iff.2 h)
  exact lt_of_le_of_ne (Nat.sInf_le hmem.1) hne.symm

private theorem diagSeq_homog {r n : ℕ → ℕ} (π : ∀ k, Finset ℕ → Fin (r k)) (hom : ℕ → Set ℕ → Set ℕ)
    (hinf : ∀ k S, S.Infinite → (hom k S).Infinite)
    (hhom : ∀ k S, S.Infinite → IsHomogeneous (π k) (n k) (hom k S)) (k : ℕ) :
    IsHomogeneous (π k) (n k) (diagSeq_I4_7 hom k) := by
  cases k with
  | zero => exact hhom 0 _ Set.infinite_univ
  | succ k => exact hhom (k + 1) _ ((diagSeq_infinite hom hinf k).sdiff (Set.finite_singleton _))

/-- Halbeisen 4.7. For positive numbers `r k` of colours and positive arities `n k`, and for colourings
`π k` of the `n k`-element subsets of `ω` with `r k` colours, there is an infinite `H ⊆ ω` which is almost
homogeneous for every `π k`. -/
theorem exists_infinite_almost_homogeneous_forall (r n : ℕ → ℕ) (hr : ∀ k, 0 < r k)
    (hn : ∀ k, 0 < n k) (π : ∀ k, Finset ℕ → Fin (r k)) :
    ∃ H : Set ℕ, H.Infinite ∧ ∀ k, IsAlmostHomogeneous (π k) (n k) H := by
  have _ := hn
  -- Ramsey's theorem (Halbeisen 4.0) gives, for each colour index and each infinite set, an infinite
  -- homogeneous subset.
  have key : ∀ k (S : Set ℕ), S.Infinite →
      ∃ H : Set ℕ, H ⊆ S ∧ H.Infinite ∧ IsHomogeneous (π k) (n k) H := by
    intro k S hS
    obtain ⟨H, hH, hHh⟩ := exists_infSubset_homogeneous (n k) (r k) (hr k) S
      ((mem_infSubsets_nat _ S).2 ⟨subset_univ S, hS⟩) (π k)
    exact ⟨H, ((mem_infSubsets_nat S H).1 hH).1, ((mem_infSubsets_nat S H).1 hH).2, hHh⟩
  choose! hom hsub hinf hhom using key
  have hanti := diagSeq_anti hom hsub hinf
  have hmono := diagPt_strictMono hom hsub hinf
  -- The set of least elements `H = {a k}` is infinite, and removing the first `k` of them leaves a subset
  -- of the `k`-th set of the diagonal sequence.
  refine ⟨Set.range (diagPt hom), Set.infinite_range_of_injective hmono.injective, fun k => ?_⟩
  unfold IsAlmostHomogeneous
  refine ⟨Set.infinite_range_of_injective hmono.injective, diagPt hom '' Set.Iio k,
    (Set.finite_Iio k).image _, ?_⟩
  refine isHomogeneous_of_subset ?_ (diagSeq_homog π hom hinf hhom k)
  rintro x ⟨⟨j, rfl⟩, hj⟩
  rcases le_or_gt k j with hkj | hjk
  · exact (hanti hkj : diagSeq_I4_7 hom j ⊆ diagSeq_I4_7 hom k) (diagPt_mem hom hinf j)
  · exact (hj ⟨j, hjk, rfl⟩).elim

end Halbeisen

end I4_7

section S_finite_colouring_almost_homogeneous

/-!
## Halbeisen 4.S.finite_colouring_almost_homogeneous: one infinite set almost homogeneous for all sizes

Colour all finite subsets of `ω` with `r ≥ 1` colours. The claim is that a single infinite set can be
found that is almost homogeneous, simultaneously for every size `n`, for the colouring cut down to `[ω]^n`. The restriction `π_n` is not a separate object here: the colouring is the total
function `π : Finset ℕ → Fin r`, and `IsAlmostHomogeneous π n H` only looks at its values on `[ω]^n`. The book
obtains the answer from Proposition 4.7. Here the proof is direct: Ramsey's theorem (4.0) gives a decreasing
sequence of infinite sets, the `k`-th homogeneous for `k`-element sets, and a diagonal set is taken from it.

Degenerate-case hypotheses: none were added.

Not formalized: nothing. The item has no deferred parts.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 4.S.finite_colouring_almost_homogeneous. If `r > 0` and `π` assigns one of `r` colours to each
finite subset of `ω`, then one infinite `H ⊆ ω` is almost homogeneous for `π` in every size `n`. -/
theorem exists_infinite_almost_homogeneous_all_sizes (r : ℕ) (hr : 0 < r) (π : Finset ℕ → Fin r) :
    ∃ H : Set ℕ, H.Infinite ∧ ∀ n : ℕ, IsAlmostHomogeneous π n H := by
  -- For each arity `k` and each set `S`, pass to an infinite subset of `S` that is homogeneous for `k`-sets.
  have step : ∀ (k : ℕ) (S : Set ℕ), ∃ T : Set ℕ, T ⊆ S ∧
      (S.Infinite → T.Infinite ∧ IsHomogeneous π k T) := by
    intro k S
    by_cases hS : S.Infinite
    · obtain ⟨H, hH, hHom⟩ := exists_infSubset_homogeneous k r hr S
        ((mem_infSubsets_nat univ S).2 ⟨subset_univ S, hS⟩) π
      obtain ⟨hHS, hHinf⟩ := (mem_infSubsets_nat S H).1 hH
      exact ⟨H, hHS, fun _ => ⟨hHinf, hHom⟩⟩
    · exact ⟨S, subset_rfl, fun h => absurd h hS⟩
  choose g hgsub hginf using step
  -- The decreasing sequence `D 0 ⊇ D 1 ⊇ ⋯`, where `D (k + 1)` is homogeneous for `k`-sets.
  obtain ⟨D, hD0, hDs⟩ : ∃ D : ℕ → Set ℕ, D 0 = univ ∧ ∀ k, D (k + 1) = g k (D k) :=
    ⟨fun k => Nat.rec (motive := fun _ => Set ℕ) univ (fun j S => g j S) k, rfl, fun k => rfl⟩
  have hDinf : ∀ k, (D k).Infinite := by
    intro k
    induction k with
    | zero => rw [hD0]; exact Set.infinite_univ
    | succ k ih => rw [hDs]; exact (hginf k (D k) ih).1
  have hDsub : ∀ k, D (k + 1) ⊆ D k := by
    intro k
    rw [hDs]
    exact hgsub k (D k)
  have hDhom : ∀ k, IsHomogeneous π k (D (k + 1)) := by
    intro k
    rw [hDs]
    exact (hginf k (D k) (hDinf k)).2
  have hanti : Antitone D := antitone_nat_of_succ_le fun k => hDsub k
  -- A diagonal sequence `h k ∈ D k`, strictly increasing.
  have hnext : ∀ (k : ℕ) (a : ℕ), ∃ b ∈ D (k + 1), a < b :=
    fun k a => (hDinf (k + 1)).exists_gt a
  choose b hbD hba using hnext
  obtain ⟨h, hh0, hhs⟩ : ∃ h : ℕ → ℕ, h 0 = 0 ∧ ∀ k, h (k + 1) = b k (h k) :=
    ⟨fun k => Nat.rec (motive := fun _ => ℕ) 0 (fun j x => b j x) k, rfl, fun k => rfl⟩
  have hhD : ∀ k, h k ∈ D k := by
    intro k
    induction k with
    | zero => rw [hh0, hD0]; exact Set.mem_univ _
    | succ k _ => rw [hhs]; exact hbD k (h k)
  have hlt : ∀ k, h k < h (k + 1) := fun k => by
    rw [hhs]
    exact hba k (h k)
  have hmono : StrictMono h := strictMono_nat_of_lt_succ hlt
  have hHinf : (Set.range h).Infinite := Set.infinite_range_of_injective hmono.injective
  refine ⟨Set.range h, hHinf, fun n => ⟨hHinf, h '' Set.Iic n, (Set.finite_Iic n).image h, ?_⟩⟩
  -- Off the first `n + 1` diagonal points, `range h` lies in `D (n + 1)`, which is homogeneous for `n`-sets.
  obtain ⟨c, hc⟩ := hDhom n
  refine ⟨c, fun x hx => hc x ?_⟩
  refine ⟨fun y hy => ?_, hx.2⟩
  have hy' := hx.1 hy
  obtain ⟨k, rfl⟩ := hy'.1
  by_cases hk : k ≤ n
  · exact absurd ⟨k, hk, rfl⟩ hy'.2
  · exact hanti (by omega : n + 1 ≤ k) (hhD k)

end Halbeisen

end S_finite_colouring_almost_homogeneous

section S_almost_homogeneous_questions

/-!
## Halbeisen 4.S.almost_homogeneous_questions: almost homogeneous sets for countably many 2-colourings

The remark opens with two questions about how many 2-colourings of the 2-element subsets of `ω` are needed
to destroy all almost homogeneous infinite sets, and the dual question about families of infinite sets. The
one claim of the item with formal content is the one the remark cites from Proposition 4.7: for any countable
family of 2-colourings of the 2-element subsets of `ω`, some infinite set is almost homogeneous for every
colouring in the family. Here a countable family is indexed by a type `ι` with `Countable ι`, which covers
finite and countably infinite families alike. The colourings are total functions `Finset ℕ → Fin 2`, as the
glossary convention requires, and `IsAlmostHomogeneous` is the glossary notion. This is the instance of
Proposition 4.7 with every `r_k` and `n_k` equal to `2`; it is stated directly here, and it is not derived
from the formalization of Proposition 4.7.

Not formalized: the remark that the size asked for in the first question, and likewise in the dual one, is
independent of ZFC; both are meta-mathematical and deferred (class DEFERRED_META, cf. Chapter 18). The two questions themselves are open questions rather than claims
(class NO_FORMAL_CONTENT), so no statement is made for them. No degenerate-case hypothesis is added.
-/

namespace Halbeisen

open Set

/-- A chosen infinite subset of `S` that is homogeneous for `c k` (Ramsey's theorem, Halbeisen 4.0).
Its value is arbitrary when no such subset exists. -/
private noncomputable def hbHom (c : ℕ → Finset ℕ → Fin 2) (k : ℕ) (S : Set ℕ) : Set ℕ :=
  Classical.epsilon fun H : Set ℕ => H ⊆ S ∧ H.Infinite ∧ IsHomogeneous (c k) 2 H

private theorem hbHom_spec (c : ℕ → Finset ℕ → Fin 2) (k : ℕ) (S : Set ℕ) (hS : S.Infinite) :
    hbHom c k S ⊆ S ∧ (hbHom c k S).Infinite ∧ IsHomogeneous (c k) 2 (hbHom c k S) := by
  have key : ∃ H : Set ℕ, H ⊆ S ∧ H.Infinite ∧ IsHomogeneous (c k) 2 H := by
    have hS' : S ∈ infSubsets (Set.univ : Set ℕ) :=
      (mem_infSubsets_nat Set.univ S).2 ⟨Set.subset_univ S, hS⟩
    obtain ⟨H, hH, hhom⟩ := exists_infSubset_homogeneous 2 2 two_pos S hS' (c k)
    obtain ⟨hHS, hHinf⟩ := (mem_infSubsets_nat S H).1 hH
    exact ⟨H, hHS, hHinf, hhom⟩
  exact Classical.epsilon_spec key

/-- The diagonal construction of the book: `hbSeq c (k+1)` is homogeneous for `c (k+1)` inside
`hbSeq c k` with its least element removed. -/
private noncomputable def hbSeq (c : ℕ → Finset ℕ → Fin 2) : ℕ → Set ℕ
  | 0 => hbHom c 0 Set.univ
  | k + 1 => hbHom c (k + 1) (hbSeq c k \ {sInf (hbSeq c k)})

private theorem hbSeq_spec (c : ℕ → Finset ℕ → Fin 2) (k : ℕ) :
    (hbSeq c k).Infinite ∧ IsHomogeneous (c k) 2 (hbSeq c k) := by
  induction k with
  | zero =>
    obtain ⟨-, h1, h2⟩ := hbHom_spec c 0 Set.univ Set.infinite_univ
    exact ⟨h1, h2⟩
  | succ k ih =>
    have hS : (hbSeq c k \ {sInf (hbSeq c k)}).Infinite :=
      ih.1.sdiff (Set.finite_singleton (sInf (hbSeq c k)))
    obtain ⟨-, h1, h2⟩ := hbHom_spec c (k + 1) _ hS
    exact ⟨h1, h2⟩

private theorem hbSeq_succ_sub (c : ℕ → Finset ℕ → Fin 2) (k : ℕ) :
    hbSeq c (k + 1) ⊆ hbSeq c k \ {sInf (hbSeq c k)} :=
  (hbHom_spec c (k + 1) (hbSeq c k \ {sInf (hbSeq c k)})
    ((hbSeq_spec c k).1.sdiff (Set.finite_singleton (sInf (hbSeq c k))))).1

private theorem hbSeq_anti (c : ℕ → Finset ℕ → Fin 2) : Antitone (hbSeq c) :=
  antitone_nat_of_succ_le fun k => (hbSeq_succ_sub c k).trans Set.sdiff_subset

private theorem hbSeq_min_mem (c : ℕ → Finset ℕ → Fin 2) (k : ℕ) :
    sInf (hbSeq c k) ∈ hbSeq c k :=
  Nat.sInf_mem (hbSeq_spec c k).1.nonempty

private theorem hbSeq_min_strict (c : ℕ → Finset ℕ → Fin 2) (k : ℕ) :
    sInf (hbSeq c k) < sInf (hbSeq c (k + 1)) := by
  have hmem : sInf (hbSeq c (k + 1)) ∈ hbSeq c (k + 1) := hbSeq_min_mem c (k + 1)
  obtain ⟨h1, h2⟩ := hbSeq_succ_sub c k hmem
  exact lt_of_le_of_ne (Nat.sInf_le h1) (fun h => h2 (Set.mem_singleton_iff.2 h.symm))

private theorem finSubsets_mono_nat {A B : Set ℕ} (hAB : A ⊆ B) {n : ℕ} {x : Finset ℕ}
    (hx : x ∈ finSubsets A n) : x ∈ finSubsets B n :=
  ⟨fun _ ha => hAB (hx.1 ha), hx.2⟩

/-- The countable-sequence core: a single infinite set almost homogeneous for every `c k`. -/
private theorem hbSeq_almost (c : ℕ → Finset ℕ → Fin 2) :
    ∃ H : Set ℕ, H.Infinite ∧ ∀ k, IsAlmostHomogeneous (c k) 2 H := by
  have hmono : StrictMono (fun k => sInf (hbSeq c k)) :=
    strictMono_nat_of_lt_succ (hbSeq_min_strict c)
  refine ⟨Set.range (fun k => sInf (hbSeq c k)), Set.infinite_range_of_injective hmono.injective,
    fun k => ?_⟩
  have hsub : Set.range (fun j => sInf (hbSeq c j)) \
      ↑((Finset.range k).image (fun j => sInf (hbSeq c j))) ⊆ hbSeq c k := by
    rintro y ⟨⟨j, rfl⟩, hy⟩
    by_cases hjk : k ≤ j
    · have hh : hbSeq c j ⊆ hbSeq c k := hbSeq_anti c hjk
      exact hh (hbSeq_min_mem c j)
    · exact absurd (Finset.mem_coe.2 (Finset.mem_image.2 ⟨j, Finset.mem_range.2 (by omega), rfl⟩))
        hy
  obtain ⟨c0, hc0⟩ := (hbSeq_spec c k).2
  exact ⟨Set.infinite_range_of_injective hmono.injective,
    ↑((Finset.range k).image (fun j => sInf (hbSeq c j))), Finset.finite_toSet _,
    ⟨c0, fun x hx => hc0 x (finSubsets_mono_nat hsub hx)⟩⟩

/-- Halbeisen 4.S.almost_homogeneous_questions. For any countable family of 2-colourings of the
2-element subsets of `ω`, there is an infinite `H ⊆ ω` that is almost homogeneous for every colouring in
the family simultaneously. -/
theorem countable_family_common_almost_homogeneous (ι : Type) [Countable ι]
    (π : ι → Finset ℕ → Fin 2) :
    ∃ H : Set ℕ, H.Infinite ∧ ∀ i, IsAlmostHomogeneous (π i) 2 H := by
  rcases isEmpty_or_nonempty ι with hι | hι
  · exact ⟨Set.univ, Set.infinite_univ, fun i => isEmptyElim i⟩
  · obtain ⟨f, hf⟩ := exists_surjective_nat ι
    obtain ⟨H, hH, hall⟩ := hbSeq_almost (fun k => π (f k))
    refine ⟨H, hH, fun i => ?_⟩
    obtain ⟨k, rfl⟩ := hf i
    exact hall k

end Halbeisen

end S_almost_homogeneous_questions

section S_going_to_infinite

/-!
## Halbeisen 4.S.going_to_infinite: colourings of pairs with infinitely many colours

The passage opens the discussion of colourings with infinitely many colours and with infinitely many
elements in the homogeneous sets. Its one definite claim is the case of pairs coloured with infinitely
many colours: there is a colouring of the 2-element subsets of `ω` such that no infinite set is homogeneous
for it, and no infinite set is almost homogeneous for it. This is formalized as
`exists_colouring_pairs_no_infinite_homogeneous`, with the colouring a total function `Finset ℕ → ℕ`
(the colours are the natural numbers) and the notions `IsHomogeneous` and `IsAlmostHomogeneous` of the
chapter glossary.

Not formalized, as the item's deferred parts record. The remark that the Canonical Ramsey Theorem gives
further infinite sets homogeneous in a broader sense is a pointer to a result not discussed in the book
(no formal content). The statement for colourings of infinite subsets of `ω` with two colours, which the
passage introduces with an example, is the next item, 4.S.infinite_colouring_no_homogeneous, and is not
stated here. The remaining text is motivation.

No degenerate-case hypothesis is added.
-/

namespace Halbeisen

open Set

/-- The colouring of finite sets of naturals by the sum of the powers of two of their elements. It is
injective on all finite sets, so distinct pairs receive distinct colours. -/
private def binaryColour (x : Finset ℕ) : ℕ :=
  ∑ i ∈ x, 2 ^ i

/-- Distinct finite sets have distinct binary colours. -/
private theorem binaryColour_injective : Function.Injective binaryColour :=
  Finset.geomSum_injective (le_refl 2)

/-- No infinite set of naturals is homogeneous for the binary colouring of pairs. -/
private theorem not_isHomogeneous_binaryColour (H : Set ℕ) (hH : H.Infinite) :
    ¬ IsHomogeneous binaryColour 2 H := by
  rintro ⟨c, hc⟩
  obtain ⟨a, haH, ha0⟩ := hH.exists_gt 0
  obtain ⟨b, hbH, hab⟩ := hH.exists_gt a
  obtain ⟨d, hdH, hbd⟩ := hH.exists_gt b
  have hne₁ : a ≠ b := ne_of_lt hab
  have hne₂ : a ≠ d := ne_of_lt (lt_trans hab hbd)
  have hne₃ : b ≠ d := ne_of_lt hbd
  have hx : ({a, b} : Finset ℕ) ∈ finSubsets H 2 := by
    simp only [finSubsets, Set.mem_ofPred_eq]
    refine ⟨?_, Finset.card_pair_eq_two_iff.mpr hne₁⟩
    simp [Set.insert_subset_iff, haH, hbH]
  have hy : ({a, d} : Finset ℕ) ∈ finSubsets H 2 := by
    simp only [finSubsets, Set.mem_ofPred_eq]
    refine ⟨?_, Finset.card_pair_eq_two_iff.mpr hne₂⟩
    simp [Set.insert_subset_iff, haH, hdH]
  have h1 : binaryColour {a, b} = c := hc _ hx
  have h2 : binaryColour {a, d} = c := hc _ hy
  have h3 : ({a, b} : Finset ℕ) = {a, d} := binaryColour_injective (h1.trans h2.symm)
  have hb_mem : b ∈ ({a, d} : Finset ℕ) := h3 ▸ Finset.mem_insert_of_mem (Finset.mem_singleton_self b)
  simp only [Finset.mem_insert, Finset.mem_singleton] at hb_mem
  rcases hb_mem with h | h
  · exact hne₁ h.symm
  · exact hne₃ h

/-- Halbeisen 4.S.going_to_infinite. There is a colouring of the 2-element subsets of `ω` with infinitely
many colours such that no infinite set is homogeneous for it and no infinite set is almost homogeneous for
it. -/
theorem exists_colouring_pairs_no_infinite_homogeneous :
    ∃ π : Finset ℕ → ℕ,
      (∀ H : Set ℕ, H.Infinite → ¬ IsHomogeneous π 2 H) ∧
      ∀ H : Set ℕ, H.Infinite → ¬ IsAlmostHomogeneous π 2 H := by
  refine ⟨binaryColour, fun H hH => not_isHomogeneous_binaryColour H hH, ?_⟩
  rintro H hH ⟨-, K, hK, hhom⟩
  exact not_isHomogeneous_binaryColour (H \ K) (hH.sdiff hK) hhom

end Halbeisen

end S_going_to_infinite

section S_infinite_colouring_no_homogeneous

/-!
## Halbeisen 4.S.infinite_colouring_no_homogeneous: a two-colouring of the infinite subsets of ω with no infinite homogeneous set

This unnumbered example of the overture gives, in the presence of the Axiom of Choice, a two-colouring
of the infinite subsets of `ω` such that no infinite set has all of its infinite subsets of one colour.
The claim is formalized as a single theorem. The colouring is a total function `Set ℕ → Fin 2`, and the
statement mentions only its values on the infinite subsets of `ω`, through the glossary's `infSubsets`.
The book's background hypothesis, the Axiom of Choice, needs no explicit assumption here: the logic of
Lean is classical and includes the choice principle, so the theorem is stated without any hypothesis.
No degenerate-case hypothesis is added.

The construction follows the book's idea. Two subsets of `ω` are equivalent when their symmetric difference
is finite; a choice of representatives of the classes is fixed with `Quotient.out`. A subset is coloured by
the parity of the size of its symmetric difference with its representative. Removing one point from an
infinite set changes that parity, so an infinite set and one of its infinite subsets always get different
colours.

No claim of the item is deferred.
-/

namespace Halbeisen

open Set

/-- The relation of finite symmetric difference on subsets of `ω`, as a setoid. -/
private def finSymmSetoid : Setoid (Set ℕ) where
  r x y := (symmDiff x y).Finite
  iseqv := by
    refine ⟨fun x => ?_, fun {x y} h => ?_, fun {x y z} hxy hyz => ?_⟩
    · simp
    · rw [symmDiff_comm]
      exact h
    · exact (hxy.union hyz).subset (symmDiff_triangle x y z)

/-- A chosen representative of the class of `x` under finite symmetric difference. -/
private noncomputable def symmRep (x : Set ℕ) : Set ℕ :=
  Quotient.out (Quotient.mk finSymmSetoid x)

private theorem symmRep_finite (x : Set ℕ) : (symmDiff (symmRep x) x).Finite :=
  Quotient.exact (Quotient.out_eq (Quotient.mk finSymmSetoid x))

private theorem symmRep_eq {x y : Set ℕ} (h : (symmDiff x y).Finite) : symmRep x = symmRep y := by
  unfold symmRep
  rw [Quotient.sound (s := finSymmSetoid) h]

/-- The colouring: the parity of the size of the symmetric difference with the representative. -/
private noncomputable def parityColour (x : Set ℕ) : Fin 2 :=
  if (symmDiff x (symmRep x)).ncard % 2 = 0 then 0 else 1

/-- Toggling one point of a finite set changes the parity of its size. -/
private theorem ncard_toggle_parity (S : Set ℕ) (hS : S.Finite) (a : ℕ) :
    (symmDiff S {a}).ncard % 2 ≠ S.ncard % 2 := by
  by_cases ha : a ∈ S
  · have heq : symmDiff S {a} = S \ {a} := by
      ext z
      rw [Set.mem_symmDiff]
      by_cases hz : z = a
      · subst hz
        simp [ha]
      · simp [hz]
    rw [heq, ncard_sdiff_singleton_of_mem ha]
    have hpos : 0 < S.ncard := (Set.ncard_pos hS).2 ⟨a, ha⟩
    omega
  · have heq : symmDiff S {a} = insert a S := by
      ext z
      rw [Set.mem_symmDiff]
      by_cases hz : z = a
      · subst hz
        simp [ha]
      · simp [hz]
    rw [heq, ncard_insert_of_notMem ha hS]
    omega

/-- Halbeisen 4.S.infinite_colouring_no_homogeneous. Some map `π` from the subsets of `ω` to two colours
has no infinite `x ⊆ ω` on whose infinite subsets it is constant. -/
theorem exists_colouring_no_infinite_homogeneous :
    ∃ π : Set ℕ → Fin 2, ∀ x : Set ℕ, x.Infinite → ¬ ∃ c : Fin 2, ∀ y ∈ infSubsets x, π y = c := by
  refine ⟨parityColour, ?_⟩
  rintro x hx ⟨c, hc⟩
  obtain ⟨a, ha⟩ := hx.nonempty
  have hsub : x \ {a} ∈ infSubsets x := by
    rw [mem_infSubsets_nat]
    exact ⟨sdiff_subset, hx.sdiff (finite_singleton a)⟩
  have hself : x ∈ infSubsets x := by
    rw [mem_infSubsets_nat]
    exact ⟨subset_rfl, hx⟩
  have h1 : parityColour x = c := hc x hself
  have h2 : parityColour (x \ {a}) = c := hc _ hsub
  -- the symmetric difference of `x \ {a}` with `x` lies in `{a}`
  have hfinD : symmDiff (x \ {a}) x ⊆ {a} := by
    intro z hz
    rw [Set.mem_symmDiff] at hz
    rcases hz with ⟨⟨h1', _⟩, h2'⟩ | ⟨h1', h2'⟩
    · exact absurd h1' h2'
    · by_contra hne
      exact h2' ⟨h1', hne⟩
  have hrep : symmRep (x \ {a}) = symmRep x := symmRep_eq ((finite_singleton a).subset hfinD)
  have hfin : (symmDiff x (symmRep x)).Finite := by
    rw [symmDiff_comm]
    exact symmRep_finite x
  -- removing `a` from `x` is toggling `a` in the symmetric difference with the representative
  have hsymm : symmDiff (x \ {a}) (symmRep x) = symmDiff (symmDiff x (symmRep x)) {a} := by
    ext z
    rw [Set.mem_symmDiff, Set.mem_symmDiff, Set.mem_symmDiff]
    by_cases hz : z = a
    · subst hz
      simp [ha]
    · simp [hz]
  have hpar := ncard_toggle_parity _ hfin a
  rw [← hsymm] at hpar
  have hne : parityColour (x \ {a}) ≠ parityColour x := by
    unfold parityColour
    rw [hrep]
    split_ifs <;> first | decide | (exfalso; omega)
  exact hne (h2.trans h1.symm)

end Halbeisen

end S_infinite_colouring_no_homogeneous

section S_almost_equal_equivalence

/-!
## Halbeisen 4.S.almost_equal_equivalence: almost equality is an equivalence relation on `[ω]^ω`

This item asserts, without proof, that the relation `x ∼ y` (the symmetric difference `x △ y` is finite) is
an equivalence relation on the infinite subsets of `ω`. The statement is formalized as reflexivity, symmetry
and transitivity on `[ω]^ω`, using the glossary's `IsEquivalenceOn`, `infSubsets` and `almostEqRel`. The
glossary already records the same claim as its basic API lemma `almostEqRel_isEquivalenceOn`; the item is
restated here under its own name.

No claim of the item is deferred.
-/

namespace Halbeisen

open Set

/-- Halbeisen 4.S.almost_equal_equivalence. The relation `∼` of almost equality, where `x ∼ y` means that
`x △ y` is finite, is an equivalence relation on `[ω]^ω`, the family of infinite subsets of `ω`. -/
theorem almost_equal_isEquivalenceOn :
    IsEquivalenceOn (infSubsets (univ : Set ℕ)) almostEqRel := by
  refine ⟨fun x _ => ?_, fun x _ y _ => ?_, fun x _ y _ z _ hxy hyz => ?_⟩
  · -- `x △ x = ∅` is finite.
    show (symmDiff x x).Finite
    simp
  · -- `x △ y = y △ x`, so the two finiteness conditions agree.
    show (symmDiff x y).Finite ↔ (symmDiff y x).Finite
    rw [symmDiff_comm]
  · -- `x △ z ⊆ (x △ y) ∪ (y △ z)`, and a finite union of finite sets is finite.
    have h1 : (symmDiff x y).Finite := hxy
    have h2 : (symmDiff y z).Finite := hyz
    show (symmDiff x z).Finite
    exact (h1.union h2).subset (symmDiff_triangle x y z)

end Halbeisen

end S_almost_equal_equivalence

section S_ramsey_implies_doughnut

/-!
## Halbeisen 4.S.ramsey_implies_doughnut: the Ramsey property implies the doughnut property

The Ramsey property is at least as strong as the doughnut property: a family of infinite subsets of `ω`
that has the first has the second. The reason is one line: if `[b]^ω` lies inside the family or misses it,
then so does the doughnut `[∅, b]^ω`, which is the same set. The statement is recorded for families `𝒜 ⊆ [ω]^ω`, as
in the book's standing setting, through the chapter glossary's `HasRamseyProperty` and `HasDoughnutProperty`.
The standing hypothesis `𝒜 ⊆ [ω]^ω` is kept as an explicit, otherwise unused hypothesis, so the statement
is exactly the book's; the glossary's basic API lemma `HasRamseyProperty.hasDoughnutProperty` proves the
claim for all families and is not restated here.

No degenerate-case hypothesis is added. Nothing in this item is deferred.
-/

namespace Halbeisen

open Set

/-- Halbeisen 4.S.ramsey_implies_doughnut. Every family `𝒜 ⊆ [ω]^ω` with the Ramsey property has the
doughnut property. -/
theorem ramsey_implies_doughnut (𝒜 : Set (Set ℕ)) (_hsub : 𝒜 ⊆ infSubsets (univ : Set ℕ))
    (h : HasRamseyProperty 𝒜) : HasDoughnutProperty 𝒜 :=
  h.hasDoughnutProperty

end Halbeisen

end S_ramsey_implies_doughnut

section S_doughnut_not_ramsey

/-!
## Halbeisen 4.S.doughnut_not_ramsey: families with the doughnut property but not the Ramsey property

The remark, which follows the definitions of the Ramsey property and the doughnut property, says that
under the Axiom of Choice there are families `𝒜 ⊆ [ω]^ω` with the doughnut property that do not have the
Ramsey property. The remark is stated without a proof, and it refers to the example given above it.
The one claim of the item is this existence statement, and it is stated here as the existence of such a
family in `Set (Set ℕ)`, with `HasDoughnutProperty` and `¬ HasRamseyProperty` from the chapter glossary.
Lean's logic includes choice, so the existence claim is stated without any extra hypothesis.

Not formalized: the item does not add any further claim, so no deferred parts are recorded. The
example that the remark refers to is not restated as a separate statement here.

No degenerate-case hypothesis is added, and no local definition is needed.
-/

namespace Halbeisen

open Set

/-- In `Fin 2`, a value other than `0` is `1`. -/
private theorem fin2_eq_one_of_ne_zero {u : Fin 2} (h : u ≠ 0) : u = 1 := by
  fin_cases u <;> simp_all

/-- Halbeisen 4.S.doughnut_not_ramsey. There is a family `𝒜 ⊆ [ω]^ω` which has the doughnut property
but does not have the Ramsey property. -/
theorem exists_doughnut_property_without_ramsey_property :
    ∃ 𝒜 : Set (Set ℕ), 𝒜 ⊆ infSubsets (univ : Set ℕ) ∧ HasDoughnutProperty 𝒜 ∧ ¬ HasRamseyProperty 𝒜 := by
  obtain ⟨π, hπ⟩ := exists_colouring_no_infinite_homogeneous
  -- the family: the infinite sets avoiding `0` to which the colouring `π` gives the colour `1`
  set 𝒜 : Set (Set ℕ) := {x | x ∈ infSubsets (univ : Set ℕ) ∧ (0 : ℕ) ∉ x ∧ π x = 1} with h𝒜
  have hmem : ∀ x : Set ℕ, x ∈ 𝒜 ↔ x.Infinite ∧ (0 : ℕ) ∉ x ∧ π x = 1 := by
    intro x
    rw [h𝒜, mem_ofPred_eq, mem_infSubsets_nat]
    exact ⟨fun hx => ⟨hx.1.2, hx.2.1, hx.2.2⟩, fun hx => ⟨⟨subset_univ _, hx.1⟩, hx.2.1, hx.2.2⟩⟩
  refine ⟨𝒜, fun x hx => ?_, ?_, ?_⟩
  · rw [hmem] at hx
    exact (mem_infSubsets_nat univ x).2 ⟨subset_univ _, hx.1⟩
  · -- the doughnut `[{0}, ω]^ω` consists of sets containing `0`, so it misses the family
    refine ⟨{0}, univ, ⟨subset_univ _, Infinite.sdiff infinite_univ (finite_singleton 0)⟩, Or.inr ?_⟩
    refine eq_empty_iff_forall_notMem.2 fun x hx => ?_
    obtain ⟨hd, hA⟩ := hx
    rw [mem_doughnut_iff] at hd
    rw [hmem] at hA
    exact hA.2.1 (hd.2.1 (mem_singleton 0))
  · rintro ⟨h, hh, c, hc⟩
    have hhinf : h.Infinite := ((mem_infSubsets_nat univ h).1 hh).2
    -- the infinite set `h \ {0}` avoids `0` and lies inside `h`
    have hh' : (h \ {0}).Infinite := hhinf.sdiff (finite_singleton 0)
    have hsub : h \ {0} ⊆ h := sdiff_subset
    -- by the choice of `π`, the infinite subsets of `h \ {0}` take both colours under `π`
    have hone : ∃ y ∈ infSubsets (h \ {0}), π y ≠ 0 := by
      by_contra hne
      exact hπ (h \ {0}) hh' ⟨0, fun y hy => by_contra fun h0 => hne ⟨y, hy, h0⟩⟩
    have hzero : ∃ y ∈ infSubsets (h \ {0}), π y ≠ 1 := by
      by_contra hne
      exact hπ (h \ {0}) hh' ⟨1, fun y hy => by_contra fun h1 => hne ⟨y, hy, h1⟩⟩
    obtain ⟨y1, hy1, hy1ne⟩ := hone
    obtain ⟨y0, hy0, hy0ne⟩ := hzero
    rw [mem_infSubsets_nat] at hy1 hy0
    have hy1h : y1 ∈ infSubsets h := (mem_infSubsets_nat h y1).2 ⟨hy1.1.trans hsub, hy1.2⟩
    have hy0h : y0 ∈ infSubsets h := (mem_infSubsets_nat h y0).2 ⟨hy0.1.trans hsub, hy0.2⟩
    have hy1zero : (0 : ℕ) ∉ y1 := fun h0 => (hy1.1 h0).2 rfl
    have hy0zero : (0 : ℕ) ∉ y0 := fun h0 => (hy0.1 h0).2 rfl
    have hm1 : y1 ∈ 𝒜 := (hmem y1).2 ⟨hy1.2, hy1zero, fin2_eq_one_of_ne_zero hy1ne⟩
    have hn0 : y0 ∉ 𝒜 := fun hm => hy0ne ((hmem y0).1 hm).2.2
    have e1 : ramseyColouring 𝒜 y1 = 1 := (ramseyColouring_eq_one_iff 𝒜 y1).2 hm1
    have e0 : ramseyColouring 𝒜 y0 = 0 := (ramseyColouring_eq_zero_iff 𝒜 y0).2 hn0
    have hc1 : ramseyColouring 𝒜 y1 = c := hc y1 hy1h
    have hc0 : ramseyColouring 𝒜 y0 = c := hc y0 hy0h
    have h10 : (1 : Fin 2) = 0 := by rw [← e1, hc1, ← e0, hc0]
    exact absurd h10 (by decide)

end Halbeisen

end S_doughnut_not_ramsey

section S_schur_mod_p

/-!
## Halbeisen 4.S.schur_mod_p: Schur's solvability result for the Fermat equation modulo primes

This item records, without proof, a result of Schur mentioned in the notes to the chapter: fix an exponent
`m`; then once the prime `p` is large enough, the Fermat equation `x ^ m + y ^ m = z ^ m` can be solved modulo
`p` with none of `x`, `y`, `z` equal to zero. The book gives no proof and cites the literature. The
statement is formalized as a `Prop`-valued definition, with `ZMod p` for the integers modulo `p`.

A "non-zero solution" is read, as is usual for Fermat-type equations, as one in which none of `x`, `y`, `z`
is zero. The weaker reading `(x, y, z) ≠ (0, 0, 0)` would make the statement trivial, since `(0, 1, 1)`
is always a solution.

Degenerate case (S3): for `m = 0` the equation reads `1 + 1 = 1` in every `ZMod p`, which is false, so
the literal statement fails for `m = 0`. The item plainly concerns positive exponents, so the formalization
adds the hypothesis `0 < m`. This is the only addition to the book's statement.

No claim of the item is deferred.
-/

namespace Halbeisen

/-- Halbeisen 4.S.schur_mod_p (cited, not proved in the book). Given `m > 0`, some
bound `N` has the property that for each prime `p ≥ N` there are nonzero `x`, `y`, `z` in `ZMod p` with
`x ^ m + y ^ m = z ^ m`. The degenerate case `m = 0` is excluded (see the module
docstring). -/
def Cited.schur_mod_p_nontrivial_solution : Prop :=
  ∀ m : ℕ, 0 < m → ∃ N : ℕ, ∀ p : ℕ, p.Prime → N ≤ p →
    ∃ x y z : ZMod p, x ≠ 0 ∧ y ≠ 0 ∧ z ≠ 0 ∧ x ^ m + y ^ m = z ^ m

end Halbeisen

end S_schur_mod_p

section RR000

/-!
## Halbeisen, Related Result 0: Canonical Ramsey theorem

This file records the claims the Related Result makes about colourings of the `n`-element subsets of `ω` with
an arbitrary set of colours: the Canonical Ramsey theorem itself, the book's remark that a finite colouring
always falls in the first case (which gives Ramsey's theorem), and the case analysis for `n = 2`. The
`n`-element subsets are the glossary's `finSubsets`, and the increasing enumeration of a finite set of numbers
is the local definition `ithElem`, counted from `0` (so the book's positions `1, …, n` are the indices
`0, …, n - 1`). The colouring is a total function on finite sets, as the glossary convention requires. The
book's remark that the `2^n` choices of `I` are the canonical colourings is an interpretation, not a claim, and
is not stated. Nothing here is proved in this formalization.
-/

namespace Halbeisen

open Set

universe u

-- LOCAL DEF
/-- Halbeisen, Related Result 0 (local notion). The `i`-th element of a finite set of numbers in increasing order, counting from `0`. The value is
only used for `i` below the cardinality of the set. -/
def ithElem (x : Finset ℕ) (i : ℕ) : ℕ :=
  (x.sort).getD i 0

/-- Halbeisen, Related Result 0. For every `n` and every colouring of the `n`-element subsets of `ω` with
an arbitrary set of colours, there are an infinite `H ⊆ ω` and a set `I` of positions below `n` such that
two `n`-element subsets of `H` receive the same colour exactly when they agree at every position in `I`.
The second conjunct is the book's remark on finite colourings: for a finite set of colours, any infinite `H`
and any `I` with this property have `I = ∅`, so the colour is constant on the `n`-element subsets of `H`
(Ramsey's theorem). -/
def RelatedResult.canonicalRamsey : Prop :=
  (∀ (n : ℕ) {κ : Type u} (π : Finset ℕ → κ), ∃ (H : Set ℕ) (I : Set (Fin n)),
    H ∈ infSubsets (univ : Set ℕ) ∧
      ∀ x ∈ finSubsets H n, ∀ y ∈ finSubsets H n,
        (π x = π y ↔ ∀ i ∈ I, ithElem x (i : ℕ) = ithElem y (i : ℕ))) ∧
  (∀ (n : ℕ) {κ : Type u} [Finite κ] (π : Finset ℕ → κ) (H : Set ℕ) (I : Set (Fin n)),
    H ∈ infSubsets (univ : Set ℕ) →
    (∀ x ∈ finSubsets H n, ∀ y ∈ finSubsets H n,
        (π x = π y ↔ ∀ i ∈ I, ithElem x (i : ℕ) = ithElem y (i : ℕ))) →
      I = ∅ ∧ ∀ x ∈ finSubsets H n, ∀ y ∈ finSubsets H n, π x = π y)

/-- Halbeisen, Related Result 0, the case `n = 2`. Let a colouring of the pairs of `ω` be given, together
with an infinite `H ⊆ ω` and a set `I` of positions below `2` that satisfy the conclusion of the Canonical
Ramsey theorem for it. Then `I` is one of the four sets `∅`, `{0, 1}`, `{0}`, `{1}` (positions `1, 2` of the
book), and the colour condition takes the corresponding form on all pairs in `[H]^2`: constant colour for
`∅`; equality of the pairs for both positions; agreement at the first position; agreement at the second
position. If the colouring has finitely many colours, then `I = ∅` (the book's remark that we are always in the
first case). -/
def RelatedResult.canonicalRamsey_two : Prop :=
  ∀ {κ : Type u} (π : Finset ℕ → κ) (H : Set ℕ) (I : Set (Fin 2)),
    H ∈ infSubsets (univ : Set ℕ) →
    (∀ x ∈ finSubsets H 2, ∀ y ∈ finSubsets H 2,
        (π x = π y ↔ ∀ i ∈ I, ithElem x (i : ℕ) = ithElem y (i : ℕ))) →
      (I = ∅ ∨ I = univ ∨ I = {0} ∨ I = {1}) ∧
      (I = ∅ → ∀ x ∈ finSubsets H 2, ∀ y ∈ finSubsets H 2, π x = π y) ∧
      (I = univ → ∀ x ∈ finSubsets H 2, ∀ y ∈ finSubsets H 2, (π x = π y ↔ x = y)) ∧
      (I = {0} → ∀ x ∈ finSubsets H 2, ∀ y ∈ finSubsets H 2,
        (π x = π y ↔ ithElem x 0 = ithElem y 0)) ∧
      (I = {1} → ∀ x ∈ finSubsets H 2, ∀ y ∈ finSubsets H 2,
        (π x = π y ↔ ithElem x 1 = ithElem y 1)) ∧
      (Finite κ → I = ∅)

end Halbeisen

end RR000

section RR001

/-!
## Halbeisen, Related Result 1: Ramsey numbers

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

end RR001

section RR002

/-!
## Halbeisen, Related Result 2: Monochromatic triangles in K_6-free graphs

The related result records a graph without a six-vertex complete subgraph that forces a monochromatic
triangle in every 2-colouring of its edges, and shows that on seven vertices no such graph exists. The
graphs are Mathlib `SimpleGraph`s on `Fin 7` and `Fin 8`; a colouring of the edges is a total function
`Finset _ → Fin 2` as in the chapter conventions, and only its values on pairs that are edges matter.
A triangle is a three-element clique (`SimpleGraph.IsNClique 3`), and "monochromatic" is the glossary
notion `IsMonochromatic` with `n = 2`. The graph of the first claim is the complete graph on eight
vertices with the five edges of a 5-cycle deleted; the cycle is given by an injective map from `Fin 5`,
which is the book's notion of a 5-cycle on the eight vertices. Reading "deleted" as removing the edges
of the cycle is forced: removing its vertices would leave only three vertices.

The claims are Related Results, so they are stated as propositions and not proved here. The book's
history (Erdős and Hajnal's question, and the attribution to Graham) is not formalised.
-/

namespace Halbeisen

-- LOCAL DEF
/-- Halbeisen, Related Result 2 (construction). The complete graph on eight vertices with the five
edges of the 5-cycle `f 0, f 1, f 2, f 3, f 4` deleted. new. -/
def cycleDeletedFromK8 (f : Fin 5 → Fin 8) : SimpleGraph (Fin 8) :=
  ⊤ \ SimpleGraph.fromEdgeSet
    ({s(f 0, f 1), s(f 1, f 2), s(f 2, f 3), s(f 3, f 4), s(f 4, f 0)} : Set (Sym2 (Fin 8)))

/-- Halbeisen, Related Result 2 (first claim, no `K_6`). For every 5-cycle, given by an injective map
`f : Fin 5 → Fin 8`, deleting its edges from the complete graph on eight vertices leaves a graph with no
complete subgraph on six vertices. new. -/
def RelatedResult.cycleDeletedFromK8_cliqueFree_six : Prop :=
  ∀ f : Fin 5 → Fin 8, Function.Injective f → (cycleDeletedFromK8 f).CliqueFree 6

/-- Halbeisen, Related Result 2 (first claim, monochromatic triangle). For every 5-cycle, given by an
injective map `f : Fin 5 → Fin 8`, deleting its edges from the complete graph on eight vertices leaves a
graph such that every 2-colouring of its edges has a triangle whose three edges all receive the same
colour. new. -/
def RelatedResult.cycleDeletedFromK8_monochromatic_triangle : Prop :=
  ∀ f : Fin 5 → Fin 8, Function.Injective f → ∀ π : Finset (Fin 8) → Fin 2,
    ∃ T : Finset (Fin 8), (cycleDeletedFromK8 f).IsNClique 3 T ∧ IsMonochromatic π 2 (T : Set (Fin 8))

/-- Halbeisen, Related Result 2 (second claim, minimality). Every graph on seven vertices with no
complete subgraph on six vertices admits a 2-colouring of its edges with no monochromatic triangle. new. -/
def RelatedResult.sevenVertex_cliqueFree_six_colouring : Prop :=
  ∀ G : SimpleGraph (Fin 7), G.CliqueFree 6 → ∃ π : Finset (Fin 7) → Fin 2,
    ∀ T : Finset (Fin 7), G.IsNClique 3 T → ¬ IsMonochromatic π 2 (T : Set (Fin 7))

end Halbeisen

end RR002

section RR003

/-!
## Halbeisen, Related Result 3: Hindman's theorem and the Milliken–Taylor theorem

Two claims are recorded. Hindman's theorem: colour `ω` with finitely many colours; then some infinite
`x ⊆ ω` is such that adding up the elements of any nonempty finite subset of `x` always lands in one
colour class. The Milliken–Taylor theorem extends Ramsey's theorem from numbers to blocks, that is,
nonempty finite subsets of `ω` any two of which lie one wholly before the other ("unmeshed"). Fix `n` and
give each `n`-element family of pairwise unmeshed blocks one of finitely many colours; then some infinite
pairwise unmeshed family `H` has all of `⟨H⟩^n` in a single colour, where `⟨H⟩^n` consists of the
`n`-element families whose members are unions of members of `H`.

The notions of unmeshed sets, of the relation `I ⊑ H`, of `⟨ω⟩^ω` and of `⟨H⟩^n` are defined here, since
the glossary does not contain them and only this related result uses them. Both claims are stated as
propositions, not proved. Colourings are total functions, as in the glossary's conventions; a
degenerate-case convention is recorded in the flags of the translation: the finite sets involved are
required to be nonempty, since `max` and `min` are needed to make sense of the book's definition of
unmeshed.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen, Related Result 3 (local notion, used only by this related result). Two nonempty finite
sets `K₁, K₂ ⊆ ω` are unmeshed when one lies entirely below the other. The book's wording
`max K₁ < min K₂` or `max K₂ < min K₁` is stated here without `max` and `min`; for nonempty sets the
two forms agree. The nonemptiness clauses are the degenerate-case convention of the translation. -/
def Unmeshed (K₁ K₂ : Finset ℕ) : Prop :=
  K₁.Nonempty ∧ K₂.Nonempty ∧
    ((∀ a ∈ K₁, ∀ b ∈ K₂, a < b) ∨ (∀ a ∈ K₁, ∀ b ∈ K₂, b < a))

-- LOCAL DEF
/-- Halbeisen, Related Result 3 (local notion). A family `H` of finite subsets of `ω` is pairwise
unmeshed when each of its members is a nonempty finite set and any two distinct members are unmeshed. -/
def PairwiseUnmeshed (H : Set (Finset ℕ)) : Prop :=
  (∀ K ∈ H, K.Nonempty) ∧ ∀ K₁ ∈ H, ∀ K₂ ∈ H, K₁ ≠ K₂ → Unmeshed K₁ K₂

-- LOCAL DEF
/-- Halbeisen, Related Result 3 (local notion). `⟨ω⟩^ω`: the set of all infinite families of pairwise
unmeshed finite subsets of `ω`. -/
def unmeshedFamilies : Set (Set (Finset ℕ)) :=
  {H | H.Infinite ∧ PairwiseUnmeshed H}

-- LOCAL DEF
/-- Halbeisen, Related Result 3 (local notion). For two families `I` and `H` of pairwise unmeshed finite
subsets of `ω`, `I ⊑ H` says that each member of `I` can be obtained by joining together finitely many members of `H`
(a nonempty finite subfamily, in line with the nonemptiness of the blocks). -/
def UnmeshedSubseteq (I H : Set (Finset ℕ)) : Prop :=
  PairwiseUnmeshed I ∧ PairwiseUnmeshed H ∧
    ∀ i ∈ I, ∃ F : Finset (Finset ℕ), F.Nonempty ∧ (F : Set (Finset ℕ)) ⊆ H ∧ i = F.sup id

-- LOCAL DEF
/-- Halbeisen, Related Result 3 (local notion). `⟨H⟩^n`: the family of `n`-element sets `I` of finite
subsets of `ω` with `I ⊑ H`. Members are finite sets of finite sets, so they are `Finset`s. -/
def unmeshedNSets (H : Set (Finset ℕ)) (n : ℕ) : Set (Finset (Finset ℕ)) :=
  {I | I.card = n ∧ UnmeshedSubseteq (I : Set (Finset ℕ)) H}

/-- Halbeisen, Related Result 3, Hindman's theorem. Given a colouring `π` of `ω` with finitely many
colours, some infinite `x ⊆ ω` has `π (∑ F)` the same for every nonempty finite `F ⊆ x`. -/
def RelatedResult.hindman_theorem : Prop :=
  ∀ (r : ℕ) (π : ℕ → Fin r), ∃ x ∈ infSubsets (univ : Set ℕ), ∃ c : Fin r,
    ∀ s ∈ {s : ℕ | ∃ F ∈ finSets x, F.Nonempty ∧ s = ∑ a ∈ F, a}, π s = c

/-- Halbeisen, Related Result 3, the Milliken–Taylor theorem. Let `n` be given and let `π` colour the
finite families of finite subsets of `ω` with finitely many colours. Then some `H ∈ ⟨ω⟩^ω` (an infinite,
pairwise unmeshed family of blocks) is such that `π` is constant on `⟨H⟩^n`. -/
def RelatedResult.milliken_taylor_theorem : Prop :=
  ∀ (n r : ℕ) (π : Finset (Finset ℕ) → Fin r), ∃ H ∈ unmeshedFamilies, ∃ c : Fin r,
    ∀ I ∈ unmeshedNSets H n, π I = c

end Halbeisen

end RR003

section RR004

/-!
## Halbeisen, Related Result 4: colourings of the Euclidean plane

This file records the two claims of the Related Result. The first is Erdős's colouring of the plane with
countably many colours, in which two distinct points at rational distance receive different colours. The
second is Komjáth's strengthening: a colouring with countably many colours such that, for every rigid motion
of the plane, each colour occurs exactly once on the image of a fixed copy `Q` of the rationals. The plane is
`EuclideanSpace ℝ (Fin 2)`, a colouring with countably many colours is a function into a countable type, and
rigid motions are taken to be the isometries `EuclideanSpace ℝ (Fin 2) ≃ᵢ EuclideanSpace ℝ (Fin 2)`. Allowing
reflections changes nothing: the reflection in the horizontal axis fixes `Q` pointwise, so every isometry sends `Q`
onto the same set as some orientation-preserving one. In the
first claim the two points are required to be distinct: the degenerate case `p = q` (a point and itself have
the same colour, and `0` is rational) is excluded by the obvious hypothesis. In the second claim the colours
are those the colouring uses, so the range of the colouring is the set of colours that must each occur. The
Related Result cites both claims without proof.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen, Related Result 4. The copy `Q` of the rational numbers in the plane: the points `(q, 0)` for
rational `q`, on the horizontal axis. -/
def rationalAxis : Set (EuclideanSpace ℝ (Fin 2)) :=
  Set.range fun q : ℚ => !₂[(q : ℝ), 0]

/-- Halbeisen, Related Result 4 (Erdős). Some map `c` from the plane to a countable type separates every
pair of distinct points whose distance is a rational number: such points never share a value of `c`. -/
def RelatedResult.erdos_rational_distance_colouring : Prop :=
  ∃ (κ : Type) (_ : Countable κ) (c : EuclideanSpace ℝ (Fin 2) → κ),
    ∀ p q : EuclideanSpace ℝ (Fin 2), p ≠ q → (∃ r : ℚ, dist p q = (r : ℝ)) → c p ≠ c q

/-- Halbeisen, Related Result 4 (Komjáth). Some map `c` from the plane to a countable type has the
following property: whatever isometry `σ` of the plane is applied to the rational points `Q` of the
horizontal axis (`rationalAxis`), each value taken by `c` is taken at exactly one point of `σ[Q]`. -/
def RelatedResult.komjath_rigid_motion_copy : Prop :=
  ∃ (κ : Type) (_ : Countable κ) (c : EuclideanSpace ℝ (Fin 2) → κ),
    ∀ σ : EuclideanSpace ℝ (Fin 2) ≃ᵢ EuclideanSpace ℝ (Fin 2),
      ∀ k ∈ Set.range c, ∃! p : EuclideanSpace ℝ (Fin 2), p ∈ (⇑σ) '' rationalAxis ∧ c p = k

end Halbeisen

end RR004

section RR005

/-!
## Halbeisen, Related Result 5: Finite colourings of ℚ

This file records the claims the Related Result makes about finite colourings of the rational numbers. The first
is that an explicit 2-colouring of the pairs of rationals, built from an enumeration of `ℚ`, has no infinite
homogeneous set order-isomorphic to `ℚ`. The second is that for each positive `n` there is a least number `t_n`
such that every finite colouring of `[ℚ]^n` has an infinite subset order-isomorphic to `ℚ` on which `[X]^n` takes
at most `t_n` colours, together with the recurrence the Related Result gives for these numbers. The recurrence is
stated conditionally on the existence of the least numbers, so that the value of the auxiliary `sInf` is never
read on its own. The identification of the numbers with the tangent numbers (a pointer to an integer sequence in
the literature) is not stated, since the glossary has no definition of tangent numbers. The citations of Devlin
and Vuksanović are not formalised.
-/

namespace Halbeisen

open Set

open Classical in
-- LOCAL DEF
/-- Halbeisen, Related Result 5. The colouring of the finite subsets of `ℚ` built from an enumeration `e`
of `ℚ`: a finite set gets colour `0` when every two of its elements that are in increasing order also
have increasing indices under `e`, and colour `1` otherwise. On two-element sets this is the colouring of
pairs described in the Related Result; its values on other finite sets play no role in the claim. -/
noncomputable def enumColouring (e : ℕ ≃ ℚ) : Finset ℚ → Fin 2 :=
  fun x => if ∀ a ∈ x, ∀ b ∈ x, a < b → e.symm a < e.symm b then 0 else 1

-- LOCAL DEF
/-- Halbeisen, Related Result 5. A number `t` is a colour bound for `n` when every finite colouring
(with any number of colours) of `[ℚ]^n` has an infinite subset `X` order-isomorphic to `ℚ` such that
`[X]^n` takes at most `t` colours. -/
def IsColourBound (n t : ℕ) : Prop :=
  ∀ (r : ℕ) (π : Finset ℚ → Fin r), ∃ X : Set ℚ, Nonempty (X ≃o ℚ) ∧
    (π '' finSubsets X n).encard ≤ (t : ENat)

-- LOCAL DEF
/-- Halbeisen, Related Result 5. The number `t_n`, the least colour bound for `n`, taken as an infimum.
Its identification with the least colour bound is the claim `RelatedResult.colour_bound_least`. -/
noncomputable def colourBoundNumber (n : ℕ) : ℕ :=
  sInf {t | IsColourBound n t}

/-- Halbeisen, Related Result 5. For the enumeration `e` of `ℚ`, the colouring `enumColouring e` has no
infinite homogeneous set order-isomorphic to `ℚ`. -/
def RelatedResult.enum_colouring_no_homogeneous_copy : Prop :=
  ∀ e : ℕ ≃ ℚ, ∀ H : Set ℚ, Nonempty (H ≃o ℚ) → ¬ IsHomogeneous (enumColouring e) 2 H

/-- Halbeisen, Related Result 5. For every positive `n`, the least colour bound `t_n` for `n` exists,
that is, `t_n` is the least `t` such that `IsColourBound n t`. -/
def RelatedResult.colour_bound_least : Prop :=
  ∀ n : ℕ, 0 < n → IsLeast {t | IsColourBound n t} (colourBoundNumber n)

/-- Halbeisen, Related Result 5. Assuming the least colour bounds exist, `t_1 = 1` and, for `n ≥ 2`,
`t_n` is the sum over `i` from `1` to `n - 1` of the binomial coefficient `C(2n - 2, 2i - 1)` times
`t_i · t_{n - i}`. -/
def RelatedResult.colour_bound_recurrence : Prop :=
  (∀ n : ℕ, 0 < n → IsLeast {t | IsColourBound n t} (colourBoundNumber n)) →
    colourBoundNumber 1 = 1 ∧ ∀ n : ℕ, 2 ≤ n →
      colourBoundNumber n = ∑ i ∈ Finset.Icc 1 (n - 1),
        Nat.choose (2 * n - 2) (2 * i - 1) * colourBoundNumber i * colourBoundNumber (n - i)

end Halbeisen

end RR005

section RR006

/-!
## Halbeisen, Related Result 6: symmetric monochromatic sets in the lattice `ℤ^n`

The lattice `ℤ^n` is rendered as `Fin n → ℤ`, and a colouring with `n` colours as a total function
`(Fin n → ℤ) → Fin n`. A set is symmetric about a central reflection when it is invariant under some
map `x ↦ c - x` with `c ∈ ℤ^n`; such a map is exactly a reflection of `ℤ^n` into itself, with centre
`c / 2`. The related result records that every `n`-colouring of `ℤ^n` has an infinite monochromatic
symmetric set (the question of Banakh and Protasov, answered positively for all `n`), and that some
4-colouring of `ℤ^3` has none. Both claims are stated without proof. The item's further results,
which it attributes to Banakh, Verbitski and Vorobets, are not stated.

No degenerate-case hypothesis is needed: for `n = 0` there is no colouring `(Fin 0 → ℤ) → Fin 0`, so the
positive claim holds vacuously there.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen, Related Result 6 (local notion). A set `H ⊆ ℤ^n` is symmetric about a central reflection
when some `c ∈ ℤ^n` makes `x ↦ c - x` map `H` onto itself. -/
def IsCentrallySymmetric {n : ℕ} (H : Set (Fin n → ℤ)) : Prop :=
  ∃ c : Fin n → ℤ, ∀ x : Fin n → ℤ, x ∈ H ↔ c - x ∈ H

-- LOCAL DEF
/-- Halbeisen, Related Result 6 (local notion). A set `H ⊆ ℤ^n` is monochromatic for a colouring `π` when
`π` is constant on `H`. -/
def IsMonochromaticSubset {n : ℕ} {κ : Type*} (π : (Fin n → ℤ) → κ) (H : Set (Fin n → ℤ)) : Prop :=
  ∃ col : κ, ∀ x ∈ H, π x = col

/-- Halbeisen, Related Result 6. For every `n`, every `n`-colouring of `ℤ^n` has an infinite monochromatic
subset of `ℤ^n` that is symmetric about a central reflection. -/
def RelatedResult.symmetric_monochromatic_positive : Prop :=
  ∀ (n : ℕ) (π : (Fin n → ℤ) → Fin n), ∃ H : Set (Fin n → ℤ),
    H.Infinite ∧ IsCentrallySymmetric H ∧ IsMonochromaticSubset π H

/-- Halbeisen, Related Result 6. There is a 4-colouring of `ℤ^3` with no infinite, symmetric, monochromatic
subset of `ℤ^3`. -/
def RelatedResult.symmetric_monochromatic_counterexample_dim3 : Prop :=
  ∃ π : (Fin 3 → ℤ) → Fin 4, ∀ H : Set (Fin 3 → ℤ),
    H.Infinite → IsCentrallySymmetric H → ¬ IsMonochromaticSubset π H

end Halbeisen

end RR006

section RR007

/-!
## Halbeisen, Related Result 7: Wieferich primes

This file records the claim the Related Result makes about the Wieferich primes: the two known ones, 1093 and
3511, are Wieferich primes, and no others are known below the bound `1.25 · 10^15`. The bound is written as a
natural number literal and the glossary predicate `IsWieferichPrime` is used unchanged. The Related Result's
open questions (whether there are infinitely many Wieferich primes, and whether there are infinitely many
non-Wieferich primes) and its historical remarks are not stated here. The "known" qualifier is read as the
claim that the two primes are the only ones below the bound, which rests on a computer search and is not proved
in this formalization.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 7. The Wieferich primes 1093 and 3511 are the only ones known below
`1.25 · 10^15`: both are Wieferich primes, and every Wieferich prime below that bound is one of them. -/
def RelatedResult.wieferich_primes_below_bound : Prop :=
  (IsWieferichPrime 1093 ∧ IsWieferichPrime 3511) ∧
    ∀ p : ℕ, IsWieferichPrime p → p < 1250000000000000 → p = 1093 ∨ p = 3511

end Halbeisen

end RR007

section RR008

/-!
## Halbeisen, Related Result 8: Sums and products

The related result states two claims about finite colourings of the natural numbers and sums and
products of sequences. The first says that, for every finite colouring, there are infinite sequences
of positive integers whose pairwise sums and whose pairwise products, respectively, are each
monochromatic; the two monochromatic sets may have different colours. The second says that some finite
colouring of the positive integers admits no infinite sequence whose pairwise sums together with its
pairwise products are monochromatic. Colourings are total functions `ℕ → Fin r`, and the sequences are
injective functions `ℕ → ℕ` whose values are positive. The book does not say explicitly that the terms of
an infinite sequence are distinct, but it must be meant: the constant sequence with value `2` has all its
pairwise sums and pairwise products equal to `4`, so without distinct terms the second claim would fail
for every colouring (and the first would be trivial). We read "infinite sequence" as an injective
sequence in both claims.

Both claims are stated as propositions, not proved. The first is presented in the book as a consequence
of Ramsey's theorem, and the second is cited by the book to Hindman and Strauss.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 8. For every finite colouring `c` of the natural numbers there are infinite
injective sequences `x` and `y` of positive integers such that the sums `x i + x j` for `i < j` form a monochromatic
set, and the products `y i * y j` for `i < j` form a monochromatic set, the two colours possibly differing. -/
def RelatedResult.sums_and_products_monochromatic : Prop :=
  ∀ (r : ℕ) (c : ℕ → Fin r), ∃ x y : ℕ → ℕ,
    Function.Injective x ∧ Function.Injective y ∧ (∀ i, 0 < x i) ∧ (∀ i, 0 < y i) ∧
      (∃ κ : Fin r, ∀ i j, i < j → c (x i + x j) = κ) ∧
      (∃ κ : Fin r, ∀ i j, i < j → c (y i * y j) = κ)

/-- Halbeisen, Related Result 8 (cited in the book to Hindman and Strauss). There is a finite colouring `c`
of the positive integers such that no injective sequence `x` of positive integers has the set of its
pairwise sums together with its pairwise products monochromatic. The book's statement omits that the
terms are distinct; we assume it, since a constant sequence with value `2` would otherwise be a
monochromatic witness for every colouring. -/
def RelatedResult.finite_colouring_no_monochromatic_sums_and_products : Prop :=
  ∃ (r : ℕ) (c : ℕ → Fin r), ∀ x : ℕ → ℕ, Function.Injective x → (∀ i, 0 < x i) →
    ¬ ∃ κ : Fin r, ∀ i j, i < j → c (x i + x j) = κ ∧ c (x i * x j) = κ

end Halbeisen

end RR008

section RR009

/-!
## Halbeisen, Related Result 9: sums and products of pairs of numbers

The item makes two claims, and each is stated here as a proposition without proof. The first: however `ω`
is split into two colour classes, the sum `x + y` and the product `x · y` fall in the same class for
infinitely many ordered pairs `(x, y)` of different positive integers. The second is Moreira's theorem: with
any finite number of colours, `x`, its product with `y` and its sum with `y` share a colour for infinitely many
ordered pairs `(x, y)` of positive integers. Colourings are
total functions from `ℕ` to `Fin r`. The item's reduction of the first claim to triangles in a graph of pairwise
sums and products is a pointer to a proof of that reduction and is not stated here.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 9. Whatever the colouring `π : ℕ → Fin 2`, the ordered pairs `(x, y)` of
positive integers with `x ≠ y` and `π (x + y) = π (x · y)` form an infinite set. -/
def RelatedResult.infinitely_many_sum_product_same_colour : Prop :=
  ∀ π : ℕ → Fin 2,
    {p : ℕ × ℕ | 0 < p.1 ∧ 0 < p.2 ∧ p.1 ≠ p.2 ∧ π (p.1 + p.2) = π (p.1 * p.2)}.Infinite

/-- Halbeisen, Related Result 9 (Moreira's theorem, as cited there). Whatever the colouring `π : ℕ → Fin r`,
the ordered pairs `(x, y)` of positive integers for which `x`, `x · y` and `x + y` all get the colour of `x`
form an infinite set; that is, `{x, x · y, x + y}` is monochromatic for infinitely many such pairs. -/
def RelatedResult.moreira_monochromatic_triples : Prop :=
  ∀ (r : ℕ) (π : ℕ → Fin r),
    {p : ℕ × ℕ | 0 < p.1 ∧ 0 < p.2 ∧ π p.1 = π (p.1 * p.2) ∧ π p.1 = π (p.1 + p.2)}.Infinite

end Halbeisen

end RR009

section RR011

/-!
## Halbeisen, Related Result 11: applications of Ramsey theory to Banach spaces

The item mentions several applications and states two of them as claims about Banach spaces. The first is the
Brunel–Sucheston theorem on infinite subsequences of normalised basic sequences, recorded for real scalars because
the scalars in the book's statement range over the interval from -1 to 1. The second is Gowers's Dichotomy Theorem,
recorded for real or complex scalars because the book does not fix the scalar field; a subspace in it is an
infinite dimensional closed linear subspace, and the ambient space is assumed infinite dimensional. The notions of basic sequence, unconditional basis, decomposable subspace and hereditary
indecomposability are not in the glossary and are defined locally below, in the form the book's claims need. The
book's parenthetical gloss of hereditary indecomposability is read in its standard form, in which the two pieces of
a decomposition are infinite dimensional. The remaining material (spreading models, the Block Ramsey Theorem, and the
literature pointers) is not stated here. Each claim is a proposition without proof.
-/

namespace Halbeisen

universe u

-- LOCAL DEF
/-- Halbeisen, Related Result 11 (local notion). A sequence in a normed space is a basic sequence when its terms are nonzero and there is a uniform constant
bounding every finite partial sum of an expansion by a constant times any later partial sum of the same expansion. -/
def IsBasicSeq {𝕜 X : Type*} [RCLike 𝕜] [NormedAddCommGroup X] [NormedSpace 𝕜 X] (x : ℕ → X) : Prop :=
  (∀ n, x n ≠ 0) ∧
    ∃ K : ℝ, ∀ (m n : ℕ) (a : ℕ → 𝕜), m ≤ n →
      ‖∑ k ∈ Finset.range m, a k • x k‖ ≤ K * ‖∑ k ∈ Finset.range n, a k • x k‖

-- LOCAL DEF
/-- Halbeisen, Related Result 11 (local notion). A closed linear subspace `Y` has an unconditional basis when there is a basic sequence of vectors of `Y` whose
closed linear span is `Y`, and whose expansions are unconditionally convergent in the sense that changing the signs
of the coefficients changes the norm of each finite partial sum by at most a fixed factor. -/
def HasUnconditionalBasis {𝕜 X : Type*} [RCLike 𝕜] [NormedAddCommGroup X] [NormedSpace 𝕜 X]
    (Y : Submodule 𝕜 X) : Prop :=
  ∃ e : ℕ → X, (∀ n, e n ∈ Y) ∧ IsBasicSeq (𝕜 := 𝕜) e ∧
    (Submodule.span 𝕜 (Set.range e)).topologicalClosure = Y ∧
    ∃ C : ℝ, ∀ (m : ℕ) (a s : ℕ → 𝕜), (∀ k, s k = 1 ∨ s k = -1) →
      ‖∑ k ∈ Finset.range m, s k • a k • e k‖ ≤ C * ‖∑ k ∈ Finset.range m, a k • e k‖

-- LOCAL DEF
/-- Halbeisen, Related Result 11 (local notion). A subspace `Z` of a normed space is decomposable when it is the algebraic direct sum of two closed subspaces,
each of which is infinite dimensional. -/
def IsDecomposableSubspace {𝕜 X : Type*} [RCLike 𝕜] [NormedAddCommGroup X] [NormedSpace 𝕜 X]
    (Z : Submodule 𝕜 X) : Prop :=
  ∃ W V : Submodule 𝕜 X, IsClosed (W : Set X) ∧ IsClosed (V : Set X) ∧ W ≤ Z ∧ V ≤ Z ∧ W ⊔ V = Z ∧
    Disjoint W V ∧ ¬ FiniteDimensional 𝕜 W ∧ ¬ FiniteDimensional 𝕜 V

-- LOCAL DEF
/-- Halbeisen, Related Result 11 (local notion). A closed subspace `Y` is hereditarily indecomposable when no closed subspace of `Y` is decomposable. -/
def IsHereditarilyIndecomposable {𝕜 X : Type*} [RCLike 𝕜] [NormedAddCommGroup X] [NormedSpace 𝕜 X]
    (Y : Submodule 𝕜 X) : Prop :=
  ∀ Z : Submodule 𝕜 X, IsClosed (Z : Set X) → Z ≤ Y → ¬ IsDecomposableSubspace Z

/-- Halbeisen, Related Result 11, the Brunel–Sucheston theorem for real scalars. Let `x` be an infinite normalised
basic sequence in a real Banach space and let `ε` be a non-increasing sequence of positive reals tending to zero.
Then there is an infinite subsequence `y` of `x` with the following property: for every positive `n`, every
scalars `a_1, …, a_n` in the interval from -1 to 1, and all index tuples of length `n` in which each tuple's
first index is at least `n` when positions are counted from one, the difference between the norms of the two
corresponding combinations of `y` is below `ε n` in absolute value. Lean counts positions from zero, so the first position of
each tuple is `i 0 + 1` and the condition reads `n ≤ i 0 + 1`. The index tuples are the strictly increasing
tuples `i` and `j` of length `n`. The book names its tuples from `i_0` but its sums and sequences count from one;
the one-based reading is the one taken here, and the owner should confirm it. -/
def RelatedResult.brunel_sucheston_subsequence : Prop :=
  ∀ (X : Type u) [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X] (x : ℕ → X) (ε : ℕ → ℝ),
    IsBasicSeq (𝕜 := ℝ) x → (∀ n, ‖x n‖ = 1) → (∀ n, 0 < ε n) → Antitone ε →
    Filter.Tendsto ε Filter.atTop (nhds 0) →
    ∃ φ : ℕ → ℕ, StrictMono φ ∧
      ∀ n : ℕ, 0 < n → ∀ a : Fin n → ℝ, (∀ k, a k ∈ Set.Icc (-1 : ℝ) 1) →
        ∀ i j : Fin n → ℕ, StrictMono i → StrictMono j →
          (∀ hn : 0 < n, n ≤ i ⟨0, hn⟩ + 1) → (∀ hn : 0 < n, n ≤ j ⟨0, hn⟩ + 1) →
            |‖∑ k, a k • x (φ (i k))‖ - ‖∑ k, a k • x (φ (j k))‖| < ε n

/-- Halbeisen, Related Result 11, Gowers's Dichotomy Theorem. Let `X` be a real or complex Banach space of
infinite dimension. Then some closed subspace `Y` of `X`, itself of infinite dimension, admits an unconditional
basis or is hereditarily indecomposable (or both). As usual in Banach space theory, a subspace here is an infinite dimensional closed
linear subspace; without this the zero subspace would witness the claim trivially. The book does not say that the
space is infinite dimensional; we assume it, since a finite dimensional space has no such subspace. -/
def RelatedResult.gowers_dichotomy : Prop :=
  ∀ (𝕜 : Type) [RCLike 𝕜] (X : Type u) [NormedAddCommGroup X] [NormedSpace 𝕜 X] [CompleteSpace X],
    ¬ FiniteDimensional 𝕜 X →
    ∃ Y : Submodule 𝕜 X, IsClosed (Y : Set X) ∧ ¬ FiniteDimensional 𝕜 Y ∧
      (HasUnconditionalBasis Y ∨ IsHereditarilyIndecomposable Y)

end Halbeisen

end RR011
