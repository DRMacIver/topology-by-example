/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# `Halbeisen.Ch05`

This module consolidates 42 items of the library, each in its own section, in dependency order:

* `Halbeisen.Ch05.S_transfinite_cardinal_infinite`: Halbeisen 5.S.transfinite_cardinal_infinite: transfinite cardinals are infinite
* `Halbeisen.Ch05.S_transfinite_set_injection`: Halbeisen 5.S.transfinite_set_injection: transfinite sets contain a copy of the naturals
* `Halbeisen.Ch05.S_finite_is_d_finite`: Halbeisen 5.S.finite_is_d_finite: every finite set is D-finite
* `Halbeisen.Ch05.I5_0`: Halbeisen 5.0: countably infinite basic sets
* `Halbeisen.Ch05.S_fin_equals_power_iff_finite`: Halbeisen 5.S.fin_equals_power_iff_finite: finite subsets against the power set
* `Halbeisen.Ch05.I5_1`: Halbeisen 5.1: countable cardinalities of some families of finite objects and of the algebraic numbers
* `Halbeisen.Ch05.I5_2`: Halbeisen 5.2: sets with the same cardinality as the reals
* `Halbeisen.Ch05.S_complement_countable_reals`: Halbeisen 5.S.complement_countable_reals: complements of countable sets of reals
* `Halbeisen.Ch05.S_cardinal_arithmetic_laws`: Halbeisen 5.S.cardinal_arithmetic_laws: laws of cardinal arithmetic
* `Halbeisen.Ch05.I5_4`: Halbeisen 5.4: squares of cardinals below a double power
* `Halbeisen.Ch05.S_cardinal_bracket_bounds`: Halbeisen 5.S.cardinal_bracket_bounds: bounds on the pair and finite-subset cardinals
* `Halbeisen.Ch05.S_square_infinite_exercise`: Halbeisen 5.S.square_infinite_exercise: infinite squares of cardinals
* `Halbeisen.Ch05.S_fin_power_bound`: Halbeisen 5.S.fin_power_bound: a power of the number of finite subsets is bounded by a double power
* `Halbeisen.Ch05.S_star_leq_basic`: Halbeisen 5.S.star_leq_basic: basic facts about the cardinal relations `≤` and `≤*`
* `Halbeisen.Ch05.S_bracket_star_square`: Halbeisen 5.S.bracket_star_square: the pair cardinal is below the square
* `Halbeisen.Ch05.S_cantor_star`: Halbeisen 5.S.cantor_star: power sets against the relation `≤*`
* `Halbeisen.Ch05.S_power_star_square_small`: Halbeisen 5.S.power_star_square_small: a small power is star-bounded by a square
* `Halbeisen.Ch05.S_aleph_one_small_subsets`: Halbeisen 5.S.aleph_one_small_subsets: an uncountable well-orderable subset of ℵ₁ whose small subsets are countable
* `Halbeisen.Ch05.S_omega_one_cardinality`: Halbeisen 5.S.omega_one_cardinality: cardinality of the first uncountable ordinal
* `Halbeisen.Ch05.S_continuum_aleph_bound`: Halbeisen 5.S.continuum_aleph_bound: the continuum bounds the first uncountable aleph from above
* `Halbeisen.Ch05.S_ch_subsets_of_reals`: Halbeisen 5.S.ch_subsets_of_reals: the Continuum Hypothesis and subsets of the reals
* `Halbeisen.Ch05.I5_9`: Halbeisen 5.9: embedding the countable ordinals into the rationals in (0, 1)
* `Halbeisen.Ch05.I5_13`: Halbeisen 5.13: the unique exponent of ω below a positive ordinal
* `Halbeisen.Ch05.I5_14`: Halbeisen 5.14: the leading decomposition of an infinite ordinal
* `Halbeisen.Ch05.I5_15`: Halbeisen 5.15: Cantor's normal form theorem
* `Halbeisen.Ch05.I5_16`: Halbeisen 5.16: absorption of a lower power of omega into a higher one
* `Halbeisen.Ch05.I5_17`: Halbeisen 5.17: a nonzero ordinal and its leading Cantor normal form term are in bijection
* `Halbeisen.Ch05.I5_18`: Halbeisen 5.18: cardinalities of finite subsets and finite sequences of an infinite ordinal
* `Halbeisen.Ch05.I5_19`: Halbeisen 5.19: when the power set of a cardinal is at most its square
* `Halbeisen.Ch05.I5_24`: Halbeisen 5.24: divisibility by a power of two of the counts `n*`
* `Halbeisen.Ch05.S_n_star_formulas`: Halbeisen 5.S.n_star_formulas: closed formulas for the count of repetition-free lists
* `Halbeisen.Ch05.S_n_star_recurrence`: Halbeisen 5.S.n_star_recurrence: a recurrence for the count of repetition-free lists
* `Halbeisen.Ch05.S_n_star_paths`: Halbeisen 5.S.n_star_paths: paths in complete graphs and n*
* `Halbeisen.Ch05.S_n_star_small_values`: Halbeisen 5.S.n_star_small_values: small values of the counting function n-star
* `Halbeisen.Ch05.S_n_star_periodic_mod_q`: Halbeisen 5.S.n_star_periodic_mod_q: the numbers n* are periodic modulo q
* `Halbeisen.Ch05.I5_25`: Halbeisen 5.25: the injective sequence count of a cardinal is never its power
* `Halbeisen.Ch05.S_dedekind_finite_note`: Halbeisen 5.S.dedekind_finite_note: D-finite and transfinite sets
* `Halbeisen.Ch05.RR012`: Halbeisen, Related Result 12: finiteness in the sense of von Neumann
* `Halbeisen.Ch05.RR014`: Halbeisen, Related Result 14: Goodstein sequences
* `Halbeisen.Ch05.RR015`: Halbeisen, Related Result 15: division with remainder for ordinals
* `Halbeisen.Ch05.RR018`: Halbeisen, Related Result 18: the hierarchy of alephs
* `Halbeisen.Ch05.RR022`: Halbeisen, Related Result 22: the cardinality of the set of permutations

The items collected here were written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews them and is responsible for them. This file was assembled by
`tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

section S_transfinite_cardinal_infinite

/-!
## Halbeisen 5.S.transfinite_cardinal_infinite: transfinite cardinals are infinite

The item is a remark: every transfinite cardinal is infinite, in the book's sense that a cardinal is
infinite when it is not finite. The single claim is stated as an implication from the glossary's
`IsTransfiniteCardinal` (the book's `ℵ₀ ≤ 𝔪`) to the glossary's `IsInfiniteCardinal`, for cardinals in an
arbitrary universe. The item has no deferred parts, and no degenerate-case hypothesis is needed.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.S.transfinite_cardinal_infinite. Every transfinite cardinal is infinite: if `ℵ₀ ≤ 𝔪`,
then `𝔪` is not finite. -/
theorem transfinite_cardinal_infinite (κ : Cardinal.{u}) (h : IsTransfiniteCardinal κ) :
    IsInfiniteCardinal κ :=
  (isTransfiniteCardinal_iff_isInfiniteCardinal κ).1 h

end Halbeisen

end S_transfinite_cardinal_infinite

section S_transfinite_set_injection

/-!
## Halbeisen 5.S.transfinite_set_injection: transfinite sets contain a copy of the naturals

The item is a remark in the main text: every transfinite set admits a one-to-one embedding of the
naturals. The natural numbers are `ℕ`, and an injection into `A` is a function `f : ℕ → α` that
maps every natural number into `A` and takes distinct values on distinct arguments. The statement
uses the glossary's notion `IsTransfiniteSet`, which is the book's notion of a set whose cardinality
is `ℵ₀ ≤ 𝔪`.

The item is classed as obvious and carries no deferred parts, so the statement is formalized in
full. The book's remark is a ZF argument. In the choice-based setting of the glossary the proof passes
through the glossary's bridge `isTransfiniteSet_iff_not_finite`, which makes `A` an infinite set,
and then takes the canonical embedding of the naturals into an infinite set.

No degenerate-case hypothesis is added. The statement is about an arbitrary set `A` of any type in
universe `u`, so it is universe-polymorphic.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.S.transfinite_set_injection. For every transfinite set `A` there is an injection
from the natural numbers into `A`. -/
theorem exists_nat_injection_of_isTransfiniteSet {α : Type u} (A : Set α)
    (hA : IsTransfiniteSet A) :
    ∃ f : ℕ → α, Set.MapsTo f Set.univ A ∧ Function.Injective f := by
  have h : A.Infinite := (isTransfiniteSet_iff_not_finite A).mp hA
  refine ⟨fun n => (Set.Infinite.natEmbedding A h n : α), ?_, ?_⟩
  · intro n _
    exact (Set.Infinite.natEmbedding A h n).2
  · intro m n hmn
    exact (Set.Infinite.natEmbedding A h).injective (Subtype.ext hmn)

end Halbeisen

end S_transfinite_set_injection

section S_finite_is_d_finite

/-!
## Halbeisen 5.S.finite_is_d_finite: every finite set is D-finite

The item is a remark in the main text: every finite set is D-finite, that is, its cardinality is
not transfinite. The statement is the glossary's notion `IsDFiniteSet` applied to a set `A` of an
arbitrary type that is finite in Mathlib's sense (`Set.Finite`). The glossary bridge
`isDFiniteSet_iff` identifies D-finiteness with finiteness under the choice-based reading, so the
statement is a direct consequence of that bridge.

The same passage also remarks that D-finite sets need not be finite. That is a ZF claim that the
choice-based glossary cannot express, and it is not part of this item's statement, so it is not
formalized here (see the dropped condition for D-finite in the chapter glossary).

No degenerate-case hypothesis is added.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.S.finite_is_d_finite. Every finite set is D-finite. -/
theorem isDFiniteSet_of_finite {α : Type u} (A : Set α) (hA : A.Finite) : IsDFiniteSet A :=
  (isDFiniteSet_iff A).2 hA

end Halbeisen

end S_finite_is_d_finite

section I5_0

/-!
## Halbeisen 5.0: countably infinite basic sets

The item says that the cardinality of `ℵ₀` equals the cardinality of each of four basic sets: the prime numbers,
the integers, the square of the integers (ordered pairs of integers), and the rational numbers. Each equality is
stated as its own theorem, with the cardinalities written as `Cardinal.mk` and `Cardinal.aleph0` from the chapter
glossary. The prime numbers are the set `primeNumbers` of natural numbers, defined locally in this file; the
integers, the pairs of integers and the rationals are Lean's types `ℤ`, `ℤ × ℤ` and `ℚ`. The book's chain of
equalities is the conjunction of the four theorems.

No degenerate-case hypothesis is needed, and no notion of the item is dropped. Each equality is proved by
showing that the set is countable and infinite, and then applying Mathlib's theorem that a countable infinite type
has cardinality `ℵ₀`. The statements below carry no hypothesis beyond the sets themselves.
-/

namespace Halbeisen

open Set

-- LOCAL DEF

/-- The set of prime numbers, as a set of natural numbers. -/
def primeNumbers : Set ℕ :=
  {p | p.Prime}

/-- Halbeisen 5.0. The cardinality of the prime numbers is `ℵ₀`. -/
theorem aleph0_eq_mk_primeNumbers :
    Cardinal.aleph0 = Cardinal.mk primeNumbers := by
  have : Infinite primeNumbers := Set.infinite_coe_iff.2 Nat.infinite_setOfPred_prime
  exact (Cardinal.mk_eq_aleph0 primeNumbers).symm

/-- Halbeisen 5.0. The cardinality of the integers is `ℵ₀`. -/
theorem aleph0_eq_mk_int :
    Cardinal.aleph0 = Cardinal.mk ℤ := by
  exact (Cardinal.mk_eq_aleph0 ℤ).symm

/-- Halbeisen 5.0. The cardinality of the set of pairs of integers is `ℵ₀`. -/
theorem aleph0_eq_mk_int_square :
    Cardinal.aleph0 = Cardinal.mk (ℤ × ℤ) := by
  exact (Cardinal.mk_eq_aleph0 (ℤ × ℤ)).symm

/-- Halbeisen 5.0. The cardinality of the rational numbers is `ℵ₀`. -/
theorem aleph0_eq_mk_rat :
    Cardinal.aleph0 = Cardinal.mk ℚ := by
  exact (Cardinal.mk_eq_aleph0 ℚ).symm

end Halbeisen

end I5_0

section S_fin_equals_power_iff_finite

/-!
## Halbeisen 5.S.fin_equals_power_iff_finite: finite subsets against the power set

The item is a remark in the main text: the family of finite subsets of a set `A` coincides with the
power set of `A` exactly when `A` is finite. The glossary's `finSets A` is a family of `Finset`s,
while the power set consists of `Set`s, so the comparison is made through the coercion from finite
sets to sets. The statement says that the image of `finSets A` under this coercion is
`Set.powerset A` if and only if `A.Finite`.

The reading chosen identifies a finite set with its underlying set, which is the only way to compare
the two families as the book does. No degenerate-case hypothesis is added: the statement holds for
every set, including the empty one.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.S.fin_equals_power_iff_finite. The finite subsets of `A`, viewed as sets, exhaust
the power set of `A` exactly when `A` is finite. -/
theorem fin_image_eq_powerset_iff_finite {α : Type u} (A : Set α) :
    (fun x : Finset α => (x : Set α)) '' finSets A = Set.powerset A ↔ A.Finite := by
  constructor
  · intro h
    -- The whole set `A` is a subset of itself, so it lies in the power set and hence in the image.
    have hA : A ∈ Set.powerset A := Set.mem_powerset subset_rfl
    rw [← h] at hA
    obtain ⟨x, hx, hxA⟩ := hA
    rw [← hxA]
    exact x.finite_toSet
  · intro hA
    ext B
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact Set.mem_powerset hx
    · intro hB
      have hBA : B ⊆ A := (Set.mem_powerset_iff _ _).mp hB
      have hBfin : B.Finite := hA.subset hBA
      refine ⟨hBfin.toFinset, ?_, by simp⟩
      show ((hBfin.toFinset : Finset α) : Set α) ⊆ A
      rw [Set.Finite.coe_toFinset]
      exact hBA

end Halbeisen

end S_fin_equals_power_iff_finite

section I5_1

/-!
## Halbeisen 5.1: countable cardinalities of some families of finite objects and of the algebraic numbers

The item is a chain of equalities between cardinalities, all equal to `ℵ₀`: the two-element subsets of
`ω`, the finite subsets of `ω`, the finite sequences of natural numbers without repetition, all finite
sequences of natural numbers, and the algebraic real numbers. Each link of the chain is stated as its own
theorem, and the whole chain is stated once more as a conjunction. The families are the glossary's
`finSubsets`, `finSets`, `injFiniteSeqs` and `finiteSeqs` on the whole of `ℕ`, so every member of
`[ω]^2` and `fin(ω)` is a `Finset ℕ`, and every sequence is a Lean list. The algebraic numbers are
`algebraicNumbers`, the real numbers that are roots of nonzero integer polynomials, which is the
glossary's `IsAlgebraic ℤ`.

Each of the five families is countable and infinite, so each has cardinality `ℵ₀`. The proofs use this
directly, rather than the book's chain of injections through the Cantor–Bernstein theorem and prime
factorisation; the book's Fact 5.0 is not needed and is not formalized as a separate item.

Degenerate-case hypotheses: none are needed; every statement is true as written.
-/

namespace Halbeisen

/-- A countable infinite set has cardinality `ℵ₀`. -/
private lemma mk_eq_aleph0_of_countable_infinite {α : Type} {S : Set α} (hc : S.Countable)
    (hi : S.Infinite) : Cardinal.mk S = Cardinal.aleph0 := by
  have := hc.to_subtype
  have := hi.to_subtype
  exact Cardinal.mk_eq_aleph0 _

/-- The two-element subsets of `ℕ` form an infinite family: the pairs `{0, n + 1}` are distinct. -/
private lemma pairs_nat_infinite : (finSubsets (Set.univ : Set ℕ) 2).Infinite := by
  refine Set.infinite_of_injective_forall_mem (f := fun n : ℕ => ({0, n + 1} : Finset ℕ)) ?_ ?_
  · intro n m h
    dsimp only at h
    have h1 : n + 1 ∈ ({0, m + 1} : Finset ℕ) := by
      rw [← h]
      simp
    simp only [Finset.mem_insert, Finset.mem_singleton] at h1
    omega
  · intro n
    show ({0, n + 1} : Finset ℕ) ∈ finSubsets (Set.univ : Set ℕ) 2
    exact ⟨Set.subset_univ _, Finset.card_pair (Nat.succ_ne_zero n).symm⟩

/-- The finite subsets of `ℕ` form an infinite family: the singletons are distinct. -/
private lemma finSets_nat_infinite : (finSets (Set.univ : Set ℕ)).Infinite :=
  Set.infinite_of_injective_forall_mem (f := fun n : ℕ => ({n} : Finset ℕ))
    (fun _ _ h => Finset.singleton_injective h) (fun _ => Set.subset_univ _)

/-- The repetition-free lists over `ℕ` form an infinite family: the singleton lists are distinct. -/
private lemma injFiniteSeqs_nat_infinite : (injFiniteSeqs (Set.univ : Set ℕ)).Infinite :=
  Set.infinite_of_injective_forall_mem (f := fun n : ℕ => [n])
    (fun n m h => by simpa using h) (fun n => ⟨fun a _ => Set.mem_univ a, List.nodup_singleton n⟩)

/-- The finite lists over `ℕ` form an infinite family: the singleton lists are distinct. -/
private lemma finiteSeqs_nat_infinite : (finiteSeqs (Set.univ : Set ℕ)).Infinite :=
  Set.infinite_of_injective_forall_mem (f := fun n : ℕ => [n])
    (fun n m h => by simpa using h) (fun n a _ => Set.mem_univ a)

private lemma mk_pairs_nat : Cardinal.mk (finSubsets (Set.univ : Set ℕ) 2) = Cardinal.aleph0 :=
  mk_eq_aleph0_of_countable_infinite (Set.to_countable _) pairs_nat_infinite

private lemma mk_finSets_nat : Cardinal.mk (finSets (Set.univ : Set ℕ)) = Cardinal.aleph0 :=
  mk_eq_aleph0_of_countable_infinite (Set.to_countable _) finSets_nat_infinite

private lemma mk_injFiniteSeqs_nat :
    Cardinal.mk (injFiniteSeqs (Set.univ : Set ℕ)) = Cardinal.aleph0 :=
  mk_eq_aleph0_of_countable_infinite (Set.to_countable _) injFiniteSeqs_nat_infinite

private lemma mk_finiteSeqs_nat : Cardinal.mk (finiteSeqs (Set.univ : Set ℕ)) = Cardinal.aleph0 :=
  mk_eq_aleph0_of_countable_infinite (Set.to_countable _) finiteSeqs_nat_infinite

/-- The algebraic reals are countable (Mathlib's count of algebraic elements over a countable
domain) and infinite (they contain the integers). -/
private lemma mk_algebraicNumbers : Cardinal.mk algebraicNumbers = Cardinal.aleph0 :=
  mk_eq_aleph0_of_countable_infinite (Algebraic.countable ℤ ℝ) (Algebraic.infinite_of_charZero ℤ ℝ)

/-- Halbeisen 5.1. The cardinality of the two-element subsets of `ω` is `ℵ₀`. variant: the family
`[ω]^2` is the glossary's `finSubsets` at `n = 2`. -/
theorem aleph0_eq_card_pairs_nat :
    Cardinal.aleph0 = Cardinal.mk (finSubsets (Set.univ : Set ℕ) 2) := by
  rw [mk_pairs_nat]

/-- Halbeisen 5.1. The cardinality of the two-element subsets of `ω` equals the cardinality of the
family `fin(ω)` of all finite subsets of `ω`. variant: `finSets` on `Set.univ`. -/
theorem card_pairs_nat_eq_card_finSets_nat :
    Cardinal.mk (finSubsets (Set.univ : Set ℕ) 2) = Cardinal.mk (finSets (Set.univ : Set ℕ)) := by
  rw [mk_pairs_nat, mk_finSets_nat]

/-- Halbeisen 5.1. The cardinality of the family `fin(ω)` of finite subsets of `ω` equals the
cardinality of the family `seq^{1-1}(ω)` of repetition-free finite sequences of natural numbers.
variant: `injFiniteSeqs` on `Set.univ`, the lists in which no term repeats. -/
theorem card_finSets_nat_eq_card_injFiniteSeqs_nat :
    Cardinal.mk (finSets (Set.univ : Set ℕ)) = Cardinal.mk (injFiniteSeqs (Set.univ : Set ℕ)) := by
  rw [mk_finSets_nat, mk_injFiniteSeqs_nat]

/-- Halbeisen 5.1. The cardinality of the family `seq^{1-1}(ω)` of repetition-free finite sequences
equals the cardinality of the family `seq(ω)` of all finite sequences of natural numbers. variant:
`injFiniteSeqs` and `finiteSeqs` on `Set.univ`. -/
theorem card_injFiniteSeqs_nat_eq_card_finiteSeqs_nat :
    Cardinal.mk (injFiniteSeqs (Set.univ : Set ℕ)) = Cardinal.mk (finiteSeqs (Set.univ : Set ℕ)) := by
  rw [mk_injFiniteSeqs_nat, mk_finiteSeqs_nat]

/-- Halbeisen 5.1. The cardinality of the family `seq(ω)` of all finite sequences of natural numbers
equals the cardinality of the set `𝔸` of algebraic real numbers. variant: `finiteSeqs` on
`Set.univ` and `algebraicNumbers`. -/
theorem card_finiteSeqs_nat_eq_card_algebraicNumbers :
    Cardinal.mk (finiteSeqs (Set.univ : Set ℕ)) = Cardinal.mk algebraicNumbers := by
  rw [mk_finiteSeqs_nat, mk_algebraicNumbers]

/-- Halbeisen 5.1. The whole chain: `ℵ₀` equals the cardinality of `[ω]^2`, of `fin(ω)`, of
`seq^{1-1}(ω)`, of `seq(ω)`, and of the algebraic numbers `𝔸`. variant: the five links above as one
conjunction. -/
theorem aleph0_chain_algebraic_numbers :
    Cardinal.aleph0 = Cardinal.mk (finSubsets (Set.univ : Set ℕ) 2) ∧
      Cardinal.mk (finSubsets (Set.univ : Set ℕ) 2) = Cardinal.mk (finSets (Set.univ : Set ℕ)) ∧
      Cardinal.mk (finSets (Set.univ : Set ℕ)) = Cardinal.mk (injFiniteSeqs (Set.univ : Set ℕ)) ∧
      Cardinal.mk (injFiniteSeqs (Set.univ : Set ℕ)) = Cardinal.mk (finiteSeqs (Set.univ : Set ℕ)) ∧
      Cardinal.mk (finiteSeqs (Set.univ : Set ℕ)) = Cardinal.mk algebraicNumbers := by
  exact ⟨mk_pairs_nat.symm, mk_pairs_nat.trans mk_finSets_nat.symm,
    mk_finSets_nat.trans mk_injFiniteSeqs_nat.symm, mk_injFiniteSeqs_nat.trans mk_finiteSeqs_nat.symm,
    mk_finiteSeqs_nat.trans mk_algebraicNumbers.symm⟩

end Halbeisen

end I5_1

section I5_2

/-!
## Halbeisen 5.2: sets with the same cardinality as the reals

This item lists several sets that have the same cardinality as the reals: a bounded interval, the
sets of binary and of natural-number sequences, the sequences of naturals and of reals, the plane,
the continuous real functions on the unit interval, and the transcendental numbers. The book's
chain of equalities is rendered as one theorem per pair, each comparing a set with `ℝ`, since
equality is transitive. The interval `[0, ε]` for `ε > 0` is `Set.Icc 0 ε`; the sequence spaces are
`ℕ → Fin 2`, `ℕ → ℕ` and `ℕ → ℝ`; the continuous functions from `[0, 1]` to `ℝ` are
`C(↥(Set.Icc 0 1), ℝ)`; and the transcendental numbers are the complement `algebraicNumbersᶜ` of the
algebraic numbers in `ℝ`. Nothing in the statement is deferred. Each comparison is proved below
from Mathlib's cardinal arithmetic, together with the countability of the algebraic numbers: the
continuous functions are bounded by their values on a countable dense set of points.
-/

namespace Halbeisen

open Set

/-- The rational points of the unit interval, as a subset of the subtype `[0, 1]`. -/
private def ratPointsIcc : Set (Set.Icc (0 : ℝ) 1) :=
  {x | ∃ q : ℚ, (q : ℝ) = x}

private theorem ratPointsIcc_countable : Set.Countable ratPointsIcc := by
  show Set.Countable (Subtype.val ⁻¹' Set.range (Rat.cast : ℚ → ℝ))
  exact (Set.countable_range (Rat.cast : ℚ → ℝ)).preimage Subtype.val_injective

private theorem ratPointsIcc_dense : Dense ratPointsIcc := by
  rw [Subtype.dense_iff]
  intro x hx
  have h1 : Ioo (0 : ℝ) 1 ⊆ closure (Ioo (0 : ℝ) 1 ∩ Set.range (Rat.cast : ℚ → ℝ)) :=
    (Rat.denseRange_cast : Dense (Set.range (Rat.cast : ℚ → ℝ))).open_subset_closure_inter
      isOpen_Ioo
  have h2 : closure (Ioo (0 : ℝ) 1 ∩ Set.range (Rat.cast : ℚ → ℝ)) ⊆
      closure (Subtype.val '' ratPointsIcc) := by
    apply closure_mono
    rintro y ⟨hy, q, rfl⟩
    exact ⟨⟨(q : ℝ), ⟨hy.1.le, hy.2.le⟩⟩, ⟨q, rfl⟩, rfl⟩
  have hx' : x ∈ closure (Ioo (0 : ℝ) 1) := by
    rw [closure_Ioo zero_ne_one]
    exact hx
  exact closure_minimal (h1.trans h2) isClosed_closure hx'

/-- Two continuous functions on `[0, 1]` that agree on the rational points are equal. -/
private theorem continuous_ext_ratPointsIcc (f g : C(↥(Set.Icc (0 : ℝ) 1), ℝ))
    (h : ∀ t ∈ ratPointsIcc, f t = g t) : f = g := by
  have heq : (⇑f : ↥(Set.Icc (0 : ℝ) 1) → ℝ) = ⇑g :=
    Continuous.ext_on ratPointsIcc_dense f.continuous g.continuous (fun t ht => h t ht)
  exact ContinuousMap.ext fun x => congrFun heq x

/-- The cardinality of the continuous functions on `[0, 1]` is at most the continuum. -/
private theorem mk_continuous_Icc_le :
    Cardinal.mk C(↥(Set.Icc (0 : ℝ) 1), ℝ) ≤ Cardinal.mk (ratPointsIcc → ℝ) := by
  refine Cardinal.mk_le_of_injective (f := fun f : C(↥(Set.Icc (0 : ℝ) 1), ℝ) =>
    fun t : ratPointsIcc => f t.1) ?_
  intro f g hfg
  exact continuous_ext_ratPointsIcc f g fun t ht => congrFun hfg ⟨t, ht⟩

private theorem mk_ratPoints_arrow_le :
    Cardinal.mk (ratPointsIcc → ℝ) ≤ Cardinal.mk ℝ := by
  have hne : Cardinal.mk ℝ ≠ 0 := by
    rw [Cardinal.mk_real]
    exact (Cardinal.aleph0_pos.trans Cardinal.aleph0_lt_continuum).ne'
  calc Cardinal.mk (ratPointsIcc → ℝ) = Cardinal.mk ℝ ^ Cardinal.mk ratPointsIcc :=
        (Cardinal.power_def ℝ ratPointsIcc).symm
    _ ≤ Cardinal.mk ℝ ^ Cardinal.aleph0 :=
        Cardinal.power_le_power_left hne (Cardinal.le_aleph0_iff_set_countable.2 ratPointsIcc_countable)
    _ = Cardinal.mk ℝ := by
        rw [Cardinal.mk_real, Cardinal.continuum_power_aleph0]

/-- Halbeisen 5.2. For every positive real `ε`, the closed interval `[0, ε]` has the cardinality of
the reals. -/
theorem card_Icc_zero_eq_real (ε : ℝ) (hε : 0 < ε) :
    Cardinal.mk (Set.Icc (0 : ℝ) ε) = Cardinal.mk ℝ := by
  rw [Cardinal.mk_Icc_real hε, Cardinal.mk_real]

/-- Halbeisen 5.2. The space of functions from `ℕ` to `{0, 1}` has the cardinality of the reals. -/
theorem card_nat_two_eq_real : Cardinal.mk (ℕ → Fin 2) = Cardinal.mk ℝ := by
  rw [← Cardinal.power_def (Fin 2) ℕ, Cardinal.mk_fin, Cardinal.mk_nat, Nat.cast_ofNat,
    Cardinal.two_power_aleph0, Cardinal.mk_real]

/-- Halbeisen 5.2. The space of functions from `ℕ` to `ℕ` has the cardinality of the reals. -/
theorem card_nat_nat_eq_real : Cardinal.mk (ℕ → ℕ) = Cardinal.mk ℝ := by
  rw [← Cardinal.power_def ℕ ℕ, Cardinal.mk_nat, Cardinal.aleph0_power_aleph0, Cardinal.mk_real]

/-- Halbeisen 5.2. The plane `ℝ × ℝ` has the cardinality of the reals. -/
theorem card_real_prod_real_eq : Cardinal.mk (ℝ × ℝ) = Cardinal.mk ℝ := by
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_real, Cardinal.continuum_mul_self]

/-- Halbeisen 5.2. The space of real sequences `ℕ → ℝ` has the cardinality of the reals. -/
theorem card_nat_real_eq : Cardinal.mk (ℕ → ℝ) = Cardinal.mk ℝ := by
  rw [← Cardinal.power_def ℝ ℕ, Cardinal.mk_nat, Cardinal.mk_real, Cardinal.continuum_power_aleph0]

/-- Halbeisen 5.2. The continuous real-valued functions on the closed unit interval have the
cardinality of the reals. -/
theorem card_continuous_Icc_eq_real :
    Cardinal.mk C(↥(Set.Icc (0 : ℝ) 1), ℝ) = Cardinal.mk ℝ := by
  apply le_antisymm
  · exact (mk_continuous_Icc_le).trans mk_ratPoints_arrow_le
  · refine Cardinal.mk_le_of_injective (f := fun r : ℝ => ContinuousMap.const _ r) ?_
    intro r s h
    have := congrArg (fun f : C(↥(Set.Icc (0 : ℝ) 1), ℝ) =>
      f ⟨0, Set.left_mem_Icc.2 zero_le_one⟩) h
    simpa using this

/-- Halbeisen 5.2. The transcendental numbers, that is the complement of the algebraic numbers in
`ℝ`, have the cardinality of the reals. -/
theorem card_compl_algebraicNumbers_eq_real :
    Cardinal.mk ↥(algebraicNumbersᶜ) = Cardinal.mk ℝ := by
  have hc : Cardinal.mk algebraicNumbers ≤ Cardinal.aleph0 :=
    Cardinal.le_aleph0_iff_set_countable.2 (Algebraic.countable ℤ ℝ)
  have hlt : Cardinal.mk algebraicNumbers < Cardinal.mk ℝ := by
    rw [Cardinal.mk_real]
    exact lt_of_le_of_lt hc Cardinal.aleph0_lt_continuum
  exact Cardinal.mk_compl_of_infinite algebraicNumbers hlt

end Halbeisen

end I5_2

section S_complement_countable_reals

/-!
## Halbeisen 5.S.complement_countable_reals: complements of countable sets of reals

The item states, as an exercise left to the reader, that removing a countable set of reals from the reals leaves a
set of the same cardinality as the reals. The Lean statement takes "countable" in the book's sense, finite or
countably infinite, as `Set.Countable`, and writes the complement as `Set.univ \ A`. Both cardinalities are
`Cardinal.mk` values in universe `0`. The proof splits the reals into the complement and the countable set, notes
that the complement is uncountable and so infinite, and uses that an infinite cardinal absorbs a countable one.
-/

namespace Halbeisen

open Set

/-- Halbeisen 5.S.complement_countable_reals. For every countable set `A` of reals, the set of reals not in `A`
has the same cardinality as the set of all reals. -/
theorem complement_countable_reals_mk_eq (A : Set ℝ) (hA : A.Countable) :
    Cardinal.mk ↥(Set.univ \ A) = Cardinal.mk ℝ := by
  -- The reals split into the complement of `A` and `A` itself, so their cardinalities add up.
  have hsplit : Cardinal.mk ↥(univ \ A) + Cardinal.mk ↥A = Cardinal.mk ↥(univ : Set ℝ) :=
    Cardinal.mk_sdiff_add_mk (subset_univ A)
  rw [Cardinal.mk_univ] at hsplit
  -- A countable set has cardinality at most aleph_0.
  have hAle : Cardinal.mk ↥A ≤ Cardinal.aleph0 := Cardinal.le_aleph0_iff_set_countable.mpr hA
  -- The complement is uncountable: otherwise the reals would be a union of two countable sets.
  have hB : Cardinal.aleph0 ≤ Cardinal.mk ↥(univ \ A) := by
    by_contra h
    have hBc : (univ \ A).Countable :=
      Cardinal.le_aleph0_iff_set_countable.mp (le_of_lt (not_le.mp h))
    have hcover : (univ : Set ℝ) ⊆ (univ \ A) ∪ A := by
      intro x _
      by_cases hx : x ∈ A
      · exact Or.inr hx
      · exact Or.inl ⟨trivial, hx⟩
    exact Cardinal.not_countable_real ((hBc.union hA).mono hcover)
  -- An infinite cardinal absorbs a countable one.
  have habsorb : Cardinal.mk ↥(univ \ A) + Cardinal.mk ↥A = Cardinal.mk ↥(univ \ A) :=
    Cardinal.add_eq_left hB (hAle.trans hB)
  rw [← hsplit, habsorb]

end Halbeisen

end S_complement_countable_reals

section S_cardinal_arithmetic_laws

/-!
## Halbeisen 5.S.cardinal_arithmetic_laws: laws of cardinal arithmetic

The item lists, as examples, six laws of cardinal arithmetic for arbitrary cardinals: commutativity of addition and
of multiplication, monotonicity of addition and of multiplication in the right-hand argument (with the left factor
fixed), and the two exponent laws for `2 ^ _`. Each law becomes one theorem below, stated on Mathlib's `Cardinal`
with the book's operations (cardinal addition, multiplication and exponentiation, Basic and Chapter 3). The book
gives the exponent law `2^(m+n) = 2^m · 2^n` a proof by splitting a power set along a disjoint union. Here each law
is proved by the Mathlib lemma of the same content (`add_comm`, `mul_comm`, the monotonicity of `+` and `*` in the
right argument, `Cardinal.power_add` and `Cardinal.power_mul`), not by reproducing that argument.

The statements are universe-polymorphic, since they concern arbitrary cardinals. The Lean numeral `2` is the
cardinal `2`. The book's ZF setting is not restricted here: Lean's choice is available, and every cardinal is
well-orderable, so no hypothesis is added.

The book's sentence is an open-ended list of examples. Each displayed law is stated; the list is not extended.
Nothing from the item is deferred.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.S.cardinal_arithmetic_laws. Addition of cardinals is commutative. -/
theorem add_comm_of_cardinals (m n : Cardinal.{u}) : m + n = n + m :=
  add_comm m n

/-- Halbeisen 5.S.cardinal_arithmetic_laws. Multiplication of cardinals is commutative. -/
theorem mul_comm_of_cardinals (m n : Cardinal.{u}) : m * n = n * m :=
  mul_comm m n

/-- Halbeisen 5.S.cardinal_arithmetic_laws. Addition of cardinals is monotone in the right argument. -/
theorem add_le_add_left_of_cardinal_le (m n p : Cardinal.{u}) (h : m ≤ n) : p + m ≤ p + n :=
  add_le_add_right h p

/-- Halbeisen 5.S.cardinal_arithmetic_laws. Multiplication of cardinals is monotone in the right argument. -/
theorem mul_le_mul_left_of_cardinal_le (m n p : Cardinal.{u}) (h : m ≤ n) : p * m ≤ p * n := by
  gcongr

/-- Halbeisen 5.S.cardinal_arithmetic_laws. The exponent law for a sum: `2` to the power `m + n` is the product of
`2` to the power `m` and `2` to the power `n`. -/
theorem two_pow_add_cardinal (m n : Cardinal.{u}) :
    (2 : Cardinal.{u}) ^ (m + n) = (2 : Cardinal.{u}) ^ m * (2 : Cardinal.{u}) ^ n :=
  Cardinal.power_add 2 m n

/-- Halbeisen 5.S.cardinal_arithmetic_laws. The exponent law for a product: `2` to the power `m * n` is `2` to the
power `m`, raised to the power `n`. -/
theorem two_pow_mul_cardinal (m n : Cardinal.{u}) :
    (2 : Cardinal.{u}) ^ (m * n) = ((2 : Cardinal.{u}) ^ m) ^ n :=
  Cardinal.power_mul

end Halbeisen

end S_cardinal_arithmetic_laws

section I5_4

/-!
## Halbeisen 5.4: squares of cardinals below a double power

For every cardinal `m`, the product `m * m`, which is the book's `m²`, is at most `2 ^ (2 ^ m)`. The statement is
a plain inequality in Mathlib's `Cardinal.{u}`, universe-polymorphic as the chapter glossary requires for arbitrary
cardinals. Nothing is dropped and no hypothesis is added: the book's claim holds for every cardinal, including `0`.

The argument is an injection of `A × A` into `𝒫(𝒫(A))` for a set `A` of cardinality `m`, sending a pair `(a, b)`
to the two-element family `{{a}, {a, b}}`. Injectivity is checked by comparing memberships, and the cardinality
computations use Mathlib's product and power-set formulas.
-/

namespace Halbeisen

universe u

/-- The map sending a pair `(a, b)` to the two-element family `{{a}, {a, b}}` is injective. -/
private theorem pairSet_injective {A : Type u} :
    Function.Injective (fun p : A × A => ({({p.1} : Set A), {p.1, p.2}} : Set (Set A))) := by
  rintro ⟨a, b⟩ ⟨c, d⟩ h
  dsimp only at h
  rw [Set.pair_eq_pair_iff] at h
  rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · rw [Set.singleton_eq_singleton_iff] at h1
    subst h1
    rw [Set.pair_eq_pair_iff] at h2
    rcases h2 with ⟨_, h3⟩ | ⟨h3, h4⟩
    · subst h3
      rfl
    · subst h3
      subst h4
      rfl
  · have hc : c ∈ ({a} : Set A) := by
      rw [h1]
      exact Set.mem_insert _ _
    have hd : d ∈ ({a} : Set A) := by
      rw [h1]
      exact Set.mem_insert_of_mem _ (Set.mem_singleton _)
    have hb : b ∈ ({c} : Set A) := by
      rw [← h2]
      exact Set.mem_insert_of_mem _ (Set.mem_singleton _)
    rw [Set.mem_singleton_iff] at hc hd hb
    subst hc
    subst hd
    subst hb
    rfl

/-- For a type `A`, the cardinal `#A * #A` is at most `2 ^ (2 ^ #A)`. -/
private theorem card_mul_self_le {A : Type u} :
    Cardinal.mk A * Cardinal.mk A ≤ (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ Cardinal.mk A) := by
  have h1 : Cardinal.mk (A × A) = Cardinal.mk A * Cardinal.mk A := by
    rw [Cardinal.mk_prod, Cardinal.lift_id]
  have h2 : Cardinal.mk (Set (Set A)) = (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ Cardinal.mk A) := by
    rw [Cardinal.mk_set, Cardinal.mk_set]
  rw [← h1, ← h2]
  exact Cardinal.mk_le_of_injective pairSet_injective

/-- Halbeisen 5.4. For every cardinal `m`, `m · m ≤ 2 ^ (2 ^ m)`. -/
theorem mul_self_le_two_pow_two_pow (m : Cardinal.{u}) :
    m * m ≤ (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ m) := by
  have h := card_mul_self_le (A := m.out)
  rwa [Cardinal.mk_out] at h

end Halbeisen

end I5_4

section S_cardinal_bracket_bounds

/-!
## Halbeisen 5.S.cardinal_bracket_bounds: bounds on the pair and finite-subset cardinals

The item records a chain of two inequalities for cardinals above two: the cardinal is at most its pair cardinal
`[𝔪]²`, and the pair cardinal is at most the finite-subset cardinal `fin(𝔪)`. Each inequality becomes one theorem
below, stated with the glossary operators `pairCard` and `finCard` (Chapter 5, `fin_cardinal_notation`), which are
defined through a representative of the cardinal. The hypothesis `2 < 𝔪` is the book's, and is kept in both
theorems. Nothing is added to the book's statement, and no degenerate case is excluded: the hypothesis is the book's
own. The book's remark that `ℵ₀ ≤ 𝔪²` implies `ℵ₀ ≤ 𝔪` in ZF, and the independence of the converse, belong to a
different item and are not formalized here.

The item is a one-line claim whose proof the book omits as obvious. The proofs below are complete: the first
inequality splits into the finite case, where the count of two-element subsets is a binomial coefficient, and the
infinite case, where a copy of the type is embedded in the two-element subsets; the second is an inclusion of
families.
-/

namespace Halbeisen

universe u

/-- For a natural number above two, it is at most its number of two-element subsets. -/
private theorem le_choose_two_of_two_lt (n : ℕ) (h : 2 < n) : n ≤ n.choose 2 := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 3 := ⟨n - 3, by omega⟩
  have hrec : (k + 3).choose 2 = (k + 2) + (k + 2).choose 2 := by
    rw [show k + 3 = (k + 2) + 1 from rfl, Nat.choose_succ_succ, Nat.choose_one_right]
  have hpos : 0 < (k + 2).choose 2 := Nat.choose_pos (by omega)
  omega

/-- The two-element subsets of a type with more than two elements are at least as many as its
elements. For an infinite type a point `y` is sent to the pair of the two points `e (0, y)` and
`e (1, y)`, where `e` identifies the natural numbers times the type with the type. -/
private theorem le_finSubsets_two_of_two_lt (α : Type u) (h : 2 < Cardinal.mk α) :
    Cardinal.mk α ≤ Cardinal.mk (finSubsets (Set.univ : Set α) 2) := by
  classical
  rcases finite_or_infinite α with hf | hi
  · have := Fintype.ofFinite α
    have hcard : Cardinal.mk (finSubsets (Set.univ : Set α) 2) =
        (((Fintype.card α).choose 2 : ℕ) : Cardinal.{u}) := by
      rw [← Fintype.card_finset_len, ← Cardinal.mk_fintype]
      refine Cardinal.mk_congr (Equiv.subtypeEquivRight (fun x => ?_))
      simp [finSubsets]
    rw [hcard, Cardinal.mk_fintype α]
    rw [Cardinal.mk_fintype α] at h
    have h' : 2 < Fintype.card α := by exact_mod_cast h
    exact_mod_cast le_choose_two_of_two_lt _ h'
  · have := hi
    have hmk : Cardinal.mk (ℕ × α) = Cardinal.mk α := by
      rw [Cardinal.mk_prod, Cardinal.mk_nat, Cardinal.lift_aleph0, Cardinal.lift_uzero]
      exact Cardinal.aleph0_mul_mk_eq
    obtain ⟨e⟩ := Cardinal.eq.1 hmk
    have hne : ∀ y : α, e (0, y) ≠ e (1, y) := fun y hy => by
      have := e.injective hy
      exact absurd (congrArg Prod.fst this) (by norm_num)
    refine Cardinal.mk_le_of_injective (f := fun y : α =>
      (⟨{e (0, y), e (1, y)}, by simp [finSubsets, Finset.card_pair (hne y)]⟩ :
        ↥(finSubsets (Set.univ : Set α) 2))) ?_
    intro y y' hyy
    have h1 : ({e (0, y), e (1, y)} : Finset α) = {e (0, y'), e (1, y')} :=
      congrArg Subtype.val hyy
    have h2 : e (0, y) ∈ ({e (0, y'), e (1, y')} : Finset α) := by
      rw [← h1]
      simp
    simp only [Finset.mem_insert, Finset.mem_singleton] at h2
    rcases h2 with h2 | h2
    · exact congrArg Prod.snd (e.injective h2)
    · exact absurd (congrArg Prod.fst (e.injective h2)) (by norm_num)

/-- Halbeisen 5.S.cardinal_bracket_bounds. For a cardinal `𝔪` above two, `𝔪` is at most its pair
cardinal `[𝔪]²`. -/
theorem le_pairCard_of_two_lt {m : Cardinal.{u}} (hm : 2 < m) : m ≤ pairCard m := by
  have key := le_finSubsets_two_of_two_lt m.out (by rwa [Cardinal.mk_out])
  rw [Cardinal.mk_out] at key
  unfold pairCard
  exact key

/-- Halbeisen 5.S.cardinal_bracket_bounds. For a cardinal `𝔪` above two, its pair cardinal `[𝔪]²` is at
most its finite-subset cardinal `fin(𝔪)`. -/
theorem pairCard_le_finCard_of_two_lt {m : Cardinal.{u}} (hm : 2 < m) : pairCard m ≤ finCard m := by
  have _hm' := hm
  unfold pairCard finCard
  exact Cardinal.mk_le_of_injective (f := fun s : ↥(finSubsets (Set.univ : Set m.out) 2) =>
    (s : Finset m.out)) (fun s t h => Subtype.ext h)

end Halbeisen

end S_cardinal_bracket_bounds

section S_square_infinite_exercise

/-!
## Halbeisen 5.S.square_infinite_exercise: infinite squares of cardinals

The item leaves to the reader the claim that, for a cardinal `m`, if `ℵ₀ ≤ m²` then `ℵ₀ ≤ m`, where `m²` is the
product `m · m` of cardinals (Basic and Chapter 5, the cardinal double and square). This is the one claim stated
here, as a theorem about arbitrary cardinals. The proof is by contradiction: a cardinal below `ℵ₀` has a product with
itself below `ℵ₀`, since a product of two finite cardinals is finite.

The item's second sentence says that the analogous implication for `[m]²`, the cardinality of the two-element
subsets, is not provable in ZF, citing Theorem 8.7.(b). That sentence is a statement about provability in ZF, a
deferred meta claim. It is not formalized here, and the Lean statement does not state it.

The statement is universe-polymorphic, since it concerns arbitrary cardinals. Lean's choice is available, and every
cardinal is well-orderable, so no hypothesis is added. The reading is the book's: `ℵ₀` is `Cardinal.aleph0` and
`m²` is the product `m * m` of Mathlib's cardinal arithmetic.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.S.square_infinite_exercise. For a cardinal `m`, if the square `m · m` is infinite
(at least `ℵ₀`), then `m` is infinite. -/
theorem aleph0_le_of_aleph0_le_mul_self (m : Cardinal.{u}) (h : Cardinal.aleph0 ≤ m * m) :
    Cardinal.aleph0 ≤ m := by
  by_contra hlt
  have hm : m < Cardinal.aleph0 := not_le.1 hlt
  exact absurd h (not_le.2 (Cardinal.mul_lt_aleph0 hm hm))

end Halbeisen

end S_square_infinite_exercise

section S_fin_power_bound

/-!
## Halbeisen 5.S.fin_power_bound: a power of the number of finite subsets is bounded by a double power

The item is a remark in the main text, made in the course of the discussion of infinite cardinals: for every
infinite cardinal `m`, the power `2` to the power `fin(m)` is at most the power `2` to the power `2^m`. Here
`fin(m)` is the glossary's `finCard m`, the cardinality of the family of finite subsets of a set of size `m`, and
`2^m` is the cardinal power `(2 : Cardinal) ^ m`. The statement is one theorem, universe-polymorphic in `m` since
it concerns an arbitrary cardinal, under the hypothesis that `m` is infinite, as in the book's sentence. The
inequality rests on the fact that the finite subsets of a set are among its subsets. The proof counts the finite subsets of a set
of size `m` by injecting them into all subsets, whose number is `2` to the power `m`, and then
raises `2` to these two cardinals.

Nothing from the item is deferred.
-/

namespace Halbeisen

universe u

/-- The family of finite subsets of a set of size `m` has at most `2^m` members: a finite subset is in
particular a subset, and the subsets of a set of size `m` number `2^m`. -/
private theorem finCard_le_two_pow (m : Cardinal.{u}) : finCard m ≤ (2 : Cardinal.{u}) ^ m := by
  unfold finCard
  calc Cardinal.mk (Finset m.out) ≤ Cardinal.mk (Set m.out) :=
        Cardinal.mk_le_of_injective (f := fun s : Finset m.out => (s : Set m.out))
          (fun s t h => Finset.coe_injective h)
    _ = (2 : Cardinal.{u}) ^ Cardinal.mk m.out := Cardinal.mk_set
    _ = (2 : Cardinal.{u}) ^ m := by rw [Cardinal.mk_out]

/-- Halbeisen 5.S.fin_power_bound. For every infinite cardinal `m`, `2` raised to `fin(m)` is at most `2` raised
to `2^m`. -/
theorem two_pow_finCard_le_two_pow_two_pow (m : Cardinal.{u}) (hm : IsInfiniteCardinal m) :
    (2 : Cardinal.{u}) ^ finCard m ≤ (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ m) := by
  -- The bound holds for every cardinal, so the infinitude hypothesis is not used. It is kept in the
  -- statement as the book states it; the auxiliary `have` only consumes it to silence the linter.
  have _unused : IsInfiniteCardinal m → True := fun _ => trivial
  have _ := _unused hm
  exact Cardinal.power_le_power_left two_ne_zero (finCard_le_two_pow m)

end Halbeisen

end S_fin_power_bound

section S_star_leq_basic

/-!
## Halbeisen 5.S.star_leq_basic: basic facts about the cardinal relations `≤` and `≤*`

The item records three elementary facts about the cardinal relations: the ordering `≤` of cardinals is reflexive,
it is transitive, and a cardinal inequality `𝔪 ≤ 𝔫` implies `𝔪 ≤* 𝔫`. Each fact becomes one theorem below. The
relation `≤` is Mathlib's order on `Cardinal.{u}`, and `≤*` is the glossary notion `CardStarLE` (Chapter 5). The
inclusion of `≤` in `≤*` is the glossary bridge `cardStarLE_of_le`, which states it for every cardinal inequality;
the theorem below restates it as the item's claim.

The statements are universe-polymorphic, since they concern arbitrary cardinals. No degenerate-case hypothesis is
needed, and no hypothesis is added. The item's remarks that `≤*` is not in general antisymmetric and that the
converse of the inclusion fails in ZF are not stated here, since the item does not claim them.

Nothing from the item is deferred. Reflexivity and transitivity are Mathlib's order facts for cardinals, and the
inclusion is the glossary bridge, so each proof is a single term.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.S.star_leq_basic. The cardinal relation `≤` is reflexive. -/
theorem cardinal_le_refl (m : Cardinal.{u}) : m ≤ m :=
  le_rfl

/-- Halbeisen 5.S.star_leq_basic. The cardinal relation `≤` is transitive. -/
theorem cardinal_le_trans {m n k : Cardinal.{u}} (h₁ : m ≤ n) (h₂ : n ≤ k) : m ≤ k :=
  le_trans h₁ h₂

/-- Halbeisen 5.S.star_leq_basic. If `𝔪 ≤ 𝔫` for cardinals `𝔪` and `𝔫`, then `𝔪 ≤* 𝔫`. -/
theorem cardStarLE_of_cardinal_le {m n : Cardinal.{u}} (h : m ≤ n) : CardStarLE m n :=
  cardStarLE_of_le h

end Halbeisen

end S_star_leq_basic

section S_bracket_star_square

/-!
## Halbeisen 5.S.bracket_star_square: the pair cardinal is below the square

The item asserts, for every cardinal, that the pair cardinal `[𝔪]²` is `≤*` the square `𝔪²`, and leaves the
verification to the reader. It is stated as one theorem below, using the glossary's `pairCard` for `[𝔪]²`,
`CardStarLE` for `≤*`, and the cardinal product `m * m` for `𝔪²` (Chapter 5, `cardinal_double_square`). The
statement is about arbitrary cardinals, so it is universe-polymorphic. The book's remark comparing the claim with
its Proposition 8.32 is a reference only and is not formalized. No hypothesis is added, and no degenerate case
needs one: the empty cardinal is covered by the empty-set clause of `≤*`.

The proof goes through a linear order on the underlying set: a two-element subset is determined by its two
elements in increasing order, which gives an injection of `[𝔪]²` into the product `𝔪 × 𝔪`. The relation
`≤*` then reduces to the ordinary cardinal inequality (`cardStarLE_iff_le`).
-/

namespace Halbeisen

universe u

/-- Two finite sets of size `2` in a linear order with the same two increasing elements are equal: a
two-element set is the range of its increasing enumeration. -/
private theorem finset_eq_of_orderEmbOfFin_eq {α : Type u} [LinearOrder α] (s t : Finset α)
    (hs : s.card = 2) (ht : t.card = 2)
    (h0 : s.orderEmbOfFin hs 0 = t.orderEmbOfFin ht 0)
    (h1 : s.orderEmbOfFin hs 1 = t.orderEmbOfFin ht 1) : s = t := by
  apply Finset.coe_injective
  rw [← s.range_orderEmbOfFin hs, ← t.range_orderEmbOfFin ht]
  ext x
  simp only [Set.mem_range, Fin.exists_fin_two, h0, h1]

/-- A member of `finSubsets univ 2` has exactly two elements. -/
private theorem card_eq_two_of_mem_finSubsets {α : Type u} {s : Finset α}
    (hs : s ∈ finSubsets (Set.univ : Set α) 2) : s.card = 2 :=
  hs.2

/-- The two-element subsets of a linearly ordered type inject into its ordered pairs, by sending a subset
to its increasing enumeration. -/
private theorem card_finSubsets_two_le_mk_prod {α : Type u} [LinearOrder α] :
    Cardinal.mk (finSubsets (Set.univ : Set α) 2) ≤ Cardinal.mk (α × α) := by
  refine Cardinal.mk_le_of_injective
    (f := fun s => (s.1.orderEmbOfFin (card_eq_two_of_mem_finSubsets s.2) 0,
      s.1.orderEmbOfFin (card_eq_two_of_mem_finSubsets s.2) 1)) ?_
  rintro ⟨s, hs⟩ ⟨t, ht⟩ h
  obtain ⟨h0, h1⟩ := Prod.mk.inj h
  exact Subtype.ext (finset_eq_of_orderEmbOfFin_eq s t (card_eq_two_of_mem_finSubsets hs)
    (card_eq_two_of_mem_finSubsets ht) h0 h1)

/-- Halbeisen 5.S.bracket_star_square. For every cardinal `𝔪`, the pair cardinal `[𝔪]²` is `≤*` the
square `𝔪²`. -/
theorem cardStarLE_pairCard_mul_self (m : Cardinal.{u}) : CardStarLE (pairCard m) (m * m) := by
  rw [cardStarLE_iff_le]
  classical
  let _ : LinearOrder m.out := linearOrderOfSTO (WellOrderingRel : m.out → m.out → Prop)
  have h1 : pairCard m ≤ Cardinal.mk (m.out × m.out) := card_finSubsets_two_le_mk_prod
  have h2 : Cardinal.mk (m.out × m.out) = m * m := by
    simp only [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_out]
  exact h1.trans h2.le

end Halbeisen

end S_bracket_star_square

section S_cantor_star

/-!
## Halbeisen 5.S.cantor_star: power sets against the relation `≤*`

The item is a remark in the main text. The argument that proves Cantor's theorem already shows
that, for every cardinal `m`, the cardinal `2 ^ m` is not `≤*` the cardinal `m`. The statement
uses the glossary's `CardStarLE` where the book writes `≤*`, so the claim is that
`CardStarLE (2 ^ m) m` fails for every cardinal `m`. The item is stated over cardinals in an
arbitrary universe, and the claim needs no degenerate-case hypothesis. The proof rewrites
`CardStarLE` to the cardinal order through the glossary bridge `cardStarLE_iff_le`, and then
applies Cantor's strict inequality `m < 2 ^ m`. The item has no deferred parts.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.S.cantor_star. For every cardinal `m`, the cardinal `2 ^ m` is not `≤*` the
cardinal `m`. -/
theorem not_cardStarLE_two_pow (m : Cardinal.{u}) : ¬ CardStarLE (2 ^ m) m := by
  rw [cardStarLE_iff_le]
  exact not_le.2 (Cardinal.cantor m)

end Halbeisen

end S_cantor_star

section S_power_star_square_small

/-!
## Halbeisen 5.S.power_star_square_small: a small power is star-bounded by a square

The item records that, for cardinals up to four, the power `2 ^ m` is at most `m ^ 2` in the star order
`≤*` (the relation `CardStarLE`), and remarks that it is open whether this bound forces `m ≤ 4` in ZF.
The first claim is formalized below as one theorem. The open question is Related Result 20 and carries no
formal claim, so it is not formalized here.

The book's statement places no lower bound on `m`, but read literally it is false for `m = 0` and `m = 1`:
then `2 ^ m` is `1` or `2` while `m ^ 2` is `0` or `1`, and no set of size `m ^ 2` maps onto a non-empty set of
size `2 ^ m`. The book plainly has the cardinals `2`, `3` and `4` in mind, where the claim reads `4 ≤* 4`,
`8 ≤* 9` and `16 ≤* 16`. We therefore assume `2 ≤ m` in addition to the book's `m ≤ 4`.

The statement is universe-polymorphic, since it concerns arbitrary cardinals.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.S.power_star_square_small. For a cardinal `m` with `2 ≤ m ≤ 4`, the cardinal `2 ^ m` is at
most `m ^ 2` in the star order. The book omits the lower bound `2 ≤ m`, without which the claim fails at
`m = 0` and `m = 1`; see the module docstring. -/
theorem cardStarLE_two_pow_le_sq_of_le_four {m : Cardinal.{u}} (hm₂ : 2 ≤ m) (hm : m ≤ 4) :
    CardStarLE ((2 : Cardinal.{u}) ^ m) (m ^ (2 : Cardinal.{u})) := by
  rw [cardStarLE_iff_le]
  have h4lt : (4 : Cardinal.{u}) < Cardinal.aleph0 := Cardinal.lt_aleph0.2 ⟨4, by norm_num⟩
  obtain ⟨n, rfl⟩ := Cardinal.lt_aleph0.1 (lt_of_le_of_lt hm h4lt)
  have h2 : 2 ≤ n := by exact_mod_cast hm₂
  have h4 : n ≤ 4 := by exact_mod_cast hm
  have e : ((n : ℕ) : Cardinal.{u}) ^ (2 : Cardinal.{u}) = ((n : ℕ) : Cardinal.{u}) ^ (2 : ℕ) := by
    rw [← Cardinal.power_natCast]
    norm_num
  rw [e, Cardinal.power_natCast]
  have key : 2 ^ n ≤ n ^ 2 := by
    interval_cases n <;> norm_num
  exact_mod_cast key

end Halbeisen

end S_power_star_square_small

section S_aleph_one_small_subsets

/-!
## Halbeisen 5.S.aleph_one_small_subsets: an uncountable well-orderable subset of ℵ₁ whose small subsets are countable

The item asserts that the set ℵ₁ has an uncountable well-orderable subset A with the following property: each
subset B of A whose cardinal is below the cardinal of A is itself countable. The set ℵ₁ is rendered as the set of ordinals below the
initial ordinal ω₁ (Basic's convention for an ordinal used as a set), and the subsets are Set Ordinal.{0}.
Well-orderability is Chapter 3's `IsWellOrderableSet`, uncountability is the negation of `Set.Countable`, and
cardinalities are `Cardinal.mk`. The statement is an existential, with the set A not named; the book's
"say A" introduces only a name for the witness. No hypothesis is added, and no claim is deferred.
-/

namespace Halbeisen

open Set

/-- The cardinality of the set of ordinals below `ω₁` is `ℵ₁`, lifted to universe `1`. -/
private theorem mk_Iio_omegaOne : Cardinal.mk (Set.Iio omegaOne) = Cardinal.aleph.{1} 1 := by
  rw [Ordinal.cardinalMk_Iio, card_omegaOne, Cardinal.lift_aleph, Ordinal.lift_one]

/-- The set of ordinals below `ω₁` is well-orderable: it carries the restriction of the ordinal order,
which is a well-ordering. -/
private theorem isWellOrderableSet_Iio_omegaOne : IsWellOrderableSet (Set.Iio omegaOne) := by
  refine ⟨{p : Ordinal.{0} × Ordinal.{0} | p.1 < p.2}, ?_⟩
  rw [isWellOrderingOn_iff]
  have h : IsWellOrder (Set.Iio omegaOne) (· < ·) := inferInstance
  exact h

/-- A subset of `ω₁` (as a set of ordinals) of cardinality below `ℵ₁` is countable: if it were
uncountable, its cardinality would be above `ℵ₀`, hence at least its successor `ℵ₁`. -/
private theorem countable_of_mk_lt_mk_Iio_omegaOne {B : Set Ordinal.{0}}
    (h : Cardinal.mk B < Cardinal.mk (Set.Iio omegaOne)) : B.Countable := by
  by_contra hB
  have h1 : Cardinal.aleph0.{1} < Cardinal.mk B :=
    not_le.1 fun hle => hB (Cardinal.le_aleph0_iff_set_countable.1 hle)
  have h2 : Cardinal.aleph.{1} 1 ≤ Cardinal.mk B := by
    rw [← Cardinal.succ_aleph0]
    exact Order.succ_le_of_lt h1
  rw [mk_Iio_omegaOne] at h
  exact absurd h (not_lt.2 h2)

/-- Halbeisen 5.S.aleph_one_small_subsets. There is a well-orderable, uncountable subset `A` of ℵ₁ such that
every subset of `A` of strictly smaller cardinality is countable. -/
theorem exists_uncountable_wellorderable_subset_aleph_one_small_countable :
    ∃ A : Set Ordinal.{0}, A ⊆ Set.Iio omegaOne ∧ IsWellOrderableSet A ∧ ¬ A.Countable ∧
      ∀ B : Set Ordinal.{0}, B ⊆ A → Cardinal.mk B < Cardinal.mk A → B.Countable := by
  refine ⟨Set.Iio omegaOne, subset_rfl, isWellOrderableSet_Iio_omegaOne,
    not_countable_Iio_omegaOne, fun B _ hB => ?_⟩
  exact countable_of_mk_lt_mk_Iio_omegaOne hB

end Halbeisen

end S_aleph_one_small_subsets

section S_omega_one_cardinality

/-!
## Halbeisen 5.S.omega_one_cardinality: cardinality of the first uncountable ordinal

The item records two consequences of the description of `ω₁` as the least uncountable ordinal: the
set of ordinals below `ω₁` has cardinality `ℵ₁`, and every member of `ω₁` is countable. The first is
stated as written, with `ω₁` the glossary's `omegaOne` and `ℵ₁` as `Cardinal.aleph 1`.

The book's statement of the second part says that every `β ∈ ω₁` has cardinality exactly `ℵ₀`, which
fails for the finite ordinals (for `β = 0` the set of smaller ordinals is empty). The book's own
proof uses the test to separate the countable ordinals from the uncountable ones, so we assume the
intended claim is `|β| ≤ ℵ₀`. (Restricting to infinite `β` and keeping `|β| = ℵ₀` says the same
thing about ordinals below `ω₁`.)

The item has no deferred parts.
-/

namespace Halbeisen

/-- Halbeisen 5.S.omega_one_cardinality. The set of ordinals below `ω₁` has cardinality `ℵ₁`. -/
theorem mk_Iio_omegaOne_eq_aleph_one : Cardinal.mk (Set.Iio omegaOne) = Cardinal.aleph 1 := by
  rw [Ordinal.cardinalMk_Iio, card_omegaOne, Cardinal.lift_aleph, Ordinal.lift_one]

/-- Halbeisen 5.S.omega_one_cardinality (repaired, see the module docstring). Every member `β` of
`ω₁`, read as the set of ordinals below `β`, has cardinality at most `ℵ₀`. -/
theorem mk_Iio_le_aleph0_of_mem_Iio_omegaOne :
    ∀ β ∈ Set.Iio omegaOne, Cardinal.mk (Set.Iio β) ≤ Cardinal.aleph0 := by
  intro β hβ
  have hβ' : β < omegaOne := hβ
  unfold omegaOne at hβ'
  rw [Cardinal.ord_aleph] at hβ'
  exact Cardinal.le_aleph0_iff_set_countable.2 (Cardinal.countable_Iio_of_lt_omega_one hβ')

end Halbeisen

end S_omega_one_cardinality

section S_continuum_aleph_bound

/-!
## Halbeisen 5.S.continuum_aleph_bound: the continuum bounds the first uncountable aleph from above

The item is a remark in the discussion of `2^ℵ₀` and `ℵ₁`. It records that `ℵ₀` lies strictly below the continuum
and strictly below `ℵ₁`, and that if the continuum is an aleph then `ℵ₁` is at most the continuum. Each of these
becomes one theorem below, stated with the glossary notions `IsAleph` (Chapter 3) and the continuum
`Cardinal.continuum` at universe `0`. The aleph hypothesis of the last claim is the book's and is kept, although
the conclusion holds without it. Nothing is added to the book's statement, and no degenerate case is excluded.

The item's proof is omitted in the book as obvious. Each claim is proved here from Mathlib's facts about `ℵ₀`, `ℵ₁`
and the continuum, which are the same bounds the remark invokes.
-/

namespace Halbeisen

/-- Halbeisen 5.S.continuum_aleph_bound. The countably infinite cardinal lies strictly below the continuum,
which is the cardinality of the power set of the naturals. -/
theorem aleph0_lt_continuum_of_bound : Cardinal.aleph0.{0} < Cardinal.continuum.{0} :=
  Cardinal.aleph0_lt_continuum

/-- Halbeisen 5.S.continuum_aleph_bound. The countably infinite cardinal lies strictly below the first
uncountable aleph. -/
theorem aleph0_lt_aleph_one_of_bound : Cardinal.aleph0.{0} < Cardinal.aleph.{0} 1 :=
  Cardinal.aleph0_lt_aleph_one

/-- Halbeisen 5.S.continuum_aleph_bound. If the continuum is an aleph, then the first uncountable aleph is at
most the continuum. The aleph hypothesis is the book's; the conclusion does not use it. -/
theorem aleph_one_le_continuum_of_isAleph (h : IsAleph Cardinal.continuum.{0}) :
    Cardinal.aleph.{0} 1 ≤ Cardinal.continuum.{0} := by
  exact (fun _ => Cardinal.aleph_one_le_continuum) h

end Halbeisen

end S_continuum_aleph_bound

section S_ch_subsets_of_reals

/-!
## Halbeisen 5.S.ch_subsets_of_reals: the Continuum Hypothesis and subsets of the reals

The item observes that, provided the continuum `𝔠 = 2^ℵ₀` is an aleph, the Continuum Hypothesis `CH`
(`ℵ₁ = 𝔠`) is equivalent to the statement that every set of reals is either countable or has cardinality
`𝔠`. The Lean statement takes the hypothesis that `𝔠` is an aleph as an explicit assumption, takes
"countable" in the book's sense as `Set.Countable`, and writes cardinalities as `Cardinal.mk` in
universe `0`. The hypothesis is not used by the argument, since the statement is a ZFC fact in this
formalization. The proof compares the cardinality of a set of reals with `ℵ₁` and `𝔠`: an uncountable
set of reals has cardinality at least `ℵ₁`, and every set of reals has cardinality at most `𝔠`. Under
the Continuum Hypothesis these bounds coincide. Conversely, a subset of the reals of cardinality `ℵ₁`
exists, since `ℵ₁ ≤ 𝔠`; it is not countable, so the dichotomy forces `ℵ₁ = 𝔠`.
-/

namespace Halbeisen

/-- Halbeisen 5.S.ch_subsets_of_reals. If the continuum is an aleph, then the Continuum Hypothesis holds
exactly when every set of reals is countable or has cardinality equal to the continuum. -/
theorem ch_iff_subsets_of_reals_countable_or_continuum
    (h : IsAleph Cardinal.continuum.{0}) :
    CH ↔ ∀ A : Set ℝ, A.Countable ∨ Cardinal.mk A = Cardinal.continuum.{0} := by
  -- The argument below is a ZFC argument and does not use the hypothesis that the continuum is an aleph.
  -- The binding is referenced here only so that the unused-variable linter stays quiet.
  have _hAleph : IsAleph Cardinal.continuum.{0} := h
  constructor
  · intro hCH A
    unfold CH at hCH
    by_cases hA : A.Countable
    · exact Or.inl hA
    · right
      have hlow : Cardinal.aleph 1 ≤ Cardinal.mk A :=
        Cardinal.aleph_one_le_iff.2 (Cardinal.aleph0_lt_mk_iff.2 ⟨hA⟩)
      have hup : Cardinal.mk A ≤ Cardinal.continuum.{0} := by
        rw [← Cardinal.mk_real]
        exact Cardinal.mk_set_le A
      refine le_antisymm hup ?_
      rw [← hCH]
      exact hlow
  · intro H
    unfold CH
    have hle : Cardinal.aleph 1 ≤ Cardinal.mk (Set.univ : Set ℝ) := by
      rw [Cardinal.mk_univ, Cardinal.mk_real]
      exact Cardinal.aleph_one_le_continuum
    obtain ⟨p, -, hp⟩ := Cardinal.le_mk_iff_exists_subset.1 hle
    rcases H p with hc | hc
    · have hcount := Cardinal.mk_le_aleph0_iff.2 hc
      rw [hp] at hcount
      exact absurd hcount (not_le.2 Cardinal.aleph0_lt_aleph_one)
    · exact hp.symm.trans hc

end Halbeisen

end S_ch_subsets_of_reals

section I5_9

/-!
## Halbeisen 5.9: embedding the countable ordinals into the rationals in (0, 1)

For every ordinal `α` below `ω₁` (the glossary's `omegaOne`, the least uncountable ordinal) there is a set `Q`
of rationals lying in the open interval `(0, 1)` and a bijection `h` from `α` onto `Q` such that, for all
`β, β' < α`, the ordinal `β` is below `β'` exactly when `h β < h β'`. Here membership of ordinals is the order
of Mathlib's `Ordinal.{0}`, and `α` as a set is `Set.Iio α`. The bijection is a total function `Ordinal.{0} → ℚ`
of which only its values on `Set.Iio α` matter, so the statement asks for `Set.BijOn h (Set.Iio α) Q`.

No hypothesis is added and nothing is dropped: the claim holds for every ordinal below `ω₁`, including
`0` (where `Q = ∅`) and the finite ordinals. The proof uses that an ordinal below `ω₁` is countable, and that a
countable linear order embeds order-preservingly into any nontrivial dense linear order, here the rationals in
`(0, 1)`. Taking `Q` to be the image of the embedding and `h` its extension by zero gives the bijection.
-/

namespace Halbeisen

/-- An ordinal below `ω₁` has countably many predecessors. -/
private theorem countable_Iio_of_lt_omegaOne' {α : Ordinal.{0}} (hα : α < omegaOne) :
    (Set.Iio α).Countable := by
  unfold omegaOne at hα
  rw [Cardinal.ord_aleph] at hα
  exact Cardinal.countable_Iio_of_lt_omega_one hα

/-- The rationals strictly between `0` and `1` form a nontrivial dense linear order. -/
private instance nontrivial_Ioo_rat : Nontrivial (Set.Ioo (0 : ℚ) 1) :=
  ⟨⟨⟨1 / 3, by norm_num, by norm_num⟩, ⟨2 / 3, by norm_num, by norm_num⟩, fun h => by
    have := congrArg Subtype.val h
    norm_num at this⟩⟩

/-- Every ordinal below `ω₁` embeds order-preservingly into the rationals in `(0, 1)`. -/
private theorem nonempty_embed_Iio_omegaOne (α : Ordinal.{0}) (hα : α < omegaOne) :
    Nonempty (Set.Iio α ↪o Set.Ioo (0 : ℚ) 1) := by
  have : Countable (Set.Iio α) := (countable_Iio_of_lt_omegaOne' hα).to_subtype
  exact Order.embedding_from_countable_to_dense (Set.Iio α) (Set.Ioo (0 : ℚ) 1)

/-- Halbeisen 5.9. Each ordinal `α` below `ω₁` admits a subset `Q` of the rationals in the open unit
interval, and a function `h` mapping `α` bijectively onto `Q`, which turns the order of `α` into the
order of `ℚ`. -/
theorem exists_rat_set_bijection_lt_omegaOne :
    ∀ α ∈ Set.Iio omegaOne, ∃ (Q : Set ℚ) (h : Ordinal.{0} → ℚ),
      Q ⊆ Set.Ioo (0 : ℚ) 1 ∧ Set.BijOn h (Set.Iio α) Q ∧
        ∀ β ∈ Set.Iio α, ∀ β' ∈ Set.Iio α, β < β' ↔ h β < h β' := by
  intro α hα
  obtain ⟨f⟩ := nonempty_embed_Iio_omegaOne α hα
  classical
  let g : Ordinal.{0} → ℚ := fun x => if hx : x ∈ Set.Iio α then (f ⟨x, hx⟩ : ℚ) else 0
  have hg : ∀ x (hx : x ∈ Set.Iio α), g x = (f ⟨x, hx⟩ : ℚ) := fun x hx => by
    dsimp only [g]
    split_ifs
    rfl
  refine ⟨g '' Set.Iio α, g, ?_, ?_, ?_⟩
  · rintro _ ⟨x, hx, rfl⟩
    rw [hg x hx]
    exact (f ⟨x, hx⟩).2
  · refine ⟨fun x hx => Set.mem_image_of_mem g hx, ?_, Set.surjOn_image g _⟩
    intro x hx y hy hxy
    rw [hg x hx, hg y hy] at hxy
    have h1 : f ⟨x, hx⟩ = f ⟨y, hy⟩ := Subtype.ext hxy
    exact congrArg Subtype.val (f.injective h1)
  · intro β hβ β' hβ'
    rw [hg β hβ, hg β' hβ']
    exact Subtype.mk_lt_mk.symm.trans (f.lt_iff_lt.symm.trans Subtype.coe_lt_coe.symm)

end Halbeisen

end I5_9

section I5_13

/-!
## Halbeisen 5.13: the unique exponent of ω below a positive ordinal

For every positive ordinal `α` there is exactly one ordinal `α₀` such that `ω ^ α₀ ≤ α` and
`α < ω ^ (α₀ + 1)`. Here `ω` is `Ordinal.omega0` and the power is Mathlib's ordinal exponentiation,
whose base is non-zero, so no convention at base zero is involved. The positivity hypothesis is the
book's `α > 0`; it cannot be dropped, since `ω ^ α₀ ≤ 0` is impossible.

The item has a single claim, which is stated here in full; nothing is deferred from it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.13. For every positive ordinal `α` there is a unique ordinal `α₀` with
`ω ^ α₀ ≤ α` and `α < ω ^ (α₀ + 1)`. -/
theorem exists_unique_omega_exponent_of_pos {α : Ordinal.{u}} (hα : 0 < α) :
    ∃! α₀ : Ordinal.{u}, Ordinal.omega0 ^ α₀ ≤ α ∧ α < Ordinal.omega0 ^ (α₀ + 1) := by
  -- The set of exponents `β` with `α < ω ^ β` is nonempty, since `α < α + 1 ≤ ω ^ (α + 1)`.
  -- Its least element `β` satisfies `ω ^ γ ≤ α` for every `γ < β`, and `β` cannot be `0`
  -- (that would give `α < 1`) nor a limit (then `ω ^ β` would be the supremum of the
  -- smaller powers, all `≤ α`). So `β = γ + 1`, and `γ` is the required exponent.
  -- Uniqueness follows from strict monotonicity of `ω ^ ·`: two distinct candidates `δ < γ`
  -- or `γ < δ` would make `α < ω ^ (δ + 1) ≤ ω ^ γ ≤ α` or the symmetric contradiction.
  have hne : {β : Ordinal.{u} | α < Ordinal.omega0 ^ β}.Nonempty :=
    ⟨α + 1, lt_of_lt_of_le (lt_add_one α) (Ordinal.right_le_opow _ Ordinal.one_lt_omega0)⟩
  have hmem : α < Ordinal.omega0 ^ sInf {β : Ordinal.{u} | α < Ordinal.omega0 ^ β} :=
    csInf_mem hne
  have hmin : ∀ γ < sInf {β : Ordinal.{u} | α < Ordinal.omega0 ^ β},
      Ordinal.omega0 ^ γ ≤ α := fun γ hγ =>
    not_lt.1 (notMem_of_lt_csInf' hγ)
  have hex : ∃ α₀ : Ordinal.{u}, Ordinal.omega0 ^ α₀ ≤ α ∧ α < Ordinal.omega0 ^ (α₀ + 1) := by
    generalize hβ : sInf {β : Ordinal.{u} | α < Ordinal.omega0 ^ β} = β at hmem hmin
    rcases Ordinal.zero_or_succ_or_isSuccLimit β with h0 | ⟨γ, hγ⟩ | hl
    · exfalso
      rw [h0, Ordinal.opow_zero] at hmem
      exact hα.ne' (Order.lt_one_iff.1 hmem)
    · have hlt : γ < β := hγ ▸ Order.lt_succ γ
      refine ⟨γ, hmin γ hlt, ?_⟩
      rw [← hγ, Order.succ_eq_add_one] at hmem
      exact hmem
    · exfalso
      have hle : Ordinal.omega0 ^ β ≤ α :=
        (Ordinal.opow_le_of_isSuccLimit Ordinal.omega0_pos.ne' hl).2 hmin
      exact absurd hmem (not_lt.2 hle)
  obtain ⟨γ, hγ1, hγ2⟩ := hex
  refine ⟨γ, ⟨hγ1, hγ2⟩, ?_⟩
  rintro δ ⟨h1, h2⟩
  rcases lt_trichotomy δ γ with h | h | h
  · exfalso
    have : Ordinal.omega0 ^ (δ + 1) ≤ Ordinal.omega0 ^ γ :=
      Ordinal.opow_le_opow_right Ordinal.omega0_pos (Order.add_one_le_of_lt h)
    exact absurd (lt_of_lt_of_le h2 (this.trans hγ1)) (lt_irrefl α)
  · exact h
  · exfalso
    have : Ordinal.omega0 ^ (γ + 1) ≤ Ordinal.omega0 ^ δ :=
      Ordinal.opow_le_opow_right Ordinal.omega0_pos (Order.add_one_le_of_lt h)
    exact absurd (lt_of_lt_of_le hγ2 (this.trans h1)) (lt_irrefl α)

end Halbeisen

end I5_13

section I5_14

/-!
## Halbeisen 5.14: the leading decomposition of an infinite ordinal

Every ordinal `α ≥ ω` can be written as `ω ^ α₀ · k + α'`, where `k` is a positive natural number and
the remainder `α'` is below `ω ^ α₀`. The two theorems below state this existence claim and the
claim that the exponent, the coefficient and the remainder are determined by `α`. Ordinal
exponentiation and multiplication are Mathlib's, with base `Ordinal.omega0`; the coefficient `k` is
a natural number cast to an ordinal, as in the book. The book's hypothesis `α ≥ ω` is carried by
both theorems.

Nothing is dropped and no hypothesis is added. The exponent `α₀` is the one given by Halbeisen 5.13
(`Halbeisen.Ch05.I5_13`), which the proofs use. The uniqueness claim is stated in full, and its
verification is given here as well.

No claim is deferred from this item.
-/

namespace Halbeisen

universe u

/-- In a decomposition `α = ω ^ e · k + β` with `k ≥ 1` and `β < ω ^ e`, the exponent `e` is the
one of Halbeisen 5.13: `ω ^ e ≤ α < ω ^ (e + 1)`. -/
private theorem decomp_bounds {α e β : Ordinal.{u}} {k : ℕ} (hk : 0 < k)
    (hβ : β < Ordinal.omega0 ^ e) (h : α = Ordinal.omega0 ^ e * (k : Ordinal.{u}) + β) :
    Ordinal.omega0 ^ e ≤ α ∧ α < Ordinal.omega0 ^ (e + 1) := by
  constructor
  · have h1 : Ordinal.omega0 ^ e * 1 ≤ Ordinal.omega0 ^ e * (k : Ordinal.{u}) :=
      mul_le_mul_right (Nat.one_le_cast.2 hk) _
    rw [mul_one] at h1
    rw [h]
    exact h1.trans (le_add_of_nonneg_right zero_le)
  · have hk1 : (k : Ordinal.{u}) + 1 ≤ Ordinal.omega0 := by
      rw [← Nat.cast_succ]
      exact (Ordinal.natCast_lt_omega0 _).le
    have hle : Ordinal.omega0 ^ e * ((k : Ordinal.{u}) + 1) ≤
        Ordinal.omega0 ^ e * Ordinal.omega0 := mul_le_mul_right hk1 _
    have hw : Ordinal.omega0 ^ e * Ordinal.omega0 = Ordinal.omega0 ^ (e + 1) :=
      (Ordinal.opow_add_one _ _).symm
    calc α = Ordinal.omega0 ^ e * (k : Ordinal.{u}) + β := h
      _ < Ordinal.omega0 ^ e * (k : Ordinal.{u}) + Ordinal.omega0 ^ e :=
          (add_lt_add_iff_left _).2 hβ
      _ = Ordinal.omega0 ^ e * ((k : Ordinal.{u}) + 1) := (mul_add_one _ _).symm
      _ ≤ Ordinal.omega0 ^ e * Ordinal.omega0 := hle
      _ = Ordinal.omega0 ^ (e + 1) := hw

/-- If `β₂ < b` and `b · k₁ + β₁ = b · k₂ + β₂`, then `k₁ ≤ k₂`. -/
private theorem nat_le_of_decomp {b β₁ β₂ : Ordinal.{u}} {k₁ k₂ : ℕ} (hβ : β₂ < b)
    (h : b * (k₁ : Ordinal.{u}) + β₁ = b * (k₂ : Ordinal.{u}) + β₂) : k₁ ≤ k₂ := by
  by_contra hlt
  have h1 : (k₂ : Ordinal.{u}) + 1 ≤ (k₁ : Ordinal.{u}) := by
    rw [← Nat.cast_succ]
    exact_mod_cast Nat.succ_le_of_lt (not_le.1 hlt)
  have h2 : b * ((k₂ : Ordinal.{u}) + 1) ≤ b * (k₁ : Ordinal.{u}) := mul_le_mul_right h1 _
  have h3 : b * (k₂ : Ordinal.{u}) + β₂ < b * ((k₂ : Ordinal.{u}) + 1) := by
    rw [mul_add_one]
    exact (add_lt_add_iff_left _).2 hβ
  have h4 : b * (k₁ : Ordinal.{u}) ≤ b * (k₁ : Ordinal.{u}) + β₁ :=
    le_add_of_nonneg_right zero_le
  exact lt_irrefl _ (h3.trans_le (h2.trans (h4.trans_eq h)))

/-- Halbeisen 5.14. Every ordinal `α ≥ ω` is `ω ^ α₀ · k + α'` for some positive natural number `k`
and some ordinals `α₀` and `α'` with `α' < ω ^ α₀`. -/
theorem exists_omega_pow_mul_add_of_omega_le {α : Ordinal.{u}} (hα : Ordinal.omega0 ≤ α) :
    ∃ (k : ℕ) (α₀ α' : Ordinal.{u}), 0 < k ∧ α' < Ordinal.omega0 ^ α₀ ∧
      α = Ordinal.omega0 ^ α₀ * (k : Ordinal.{u}) + α' := by
  have hpos : 0 < α := lt_of_lt_of_le Ordinal.omega0_pos hα
  obtain ⟨α₀, ⟨h1, h2⟩, -⟩ := exists_unique_omega_exponent_of_pos hpos
  have hb0 : Ordinal.omega0 ^ α₀ ≠ 0 := (Ordinal.opow_pos α₀ Ordinal.omega0_pos).ne'
  have hdm := Ordinal.div_add_mod α (Ordinal.omega0 ^ α₀)
  have hrb := Ordinal.mod_lt α hb0
  have hq : α / Ordinal.omega0 ^ α₀ < Ordinal.omega0 := by
    by_contra hq
    have hq' : Ordinal.omega0 ≤ α / Ordinal.omega0 ^ α₀ := not_lt.1 hq
    have h3 : Ordinal.omega0 ^ α₀ * Ordinal.omega0 ≤
        Ordinal.omega0 ^ α₀ * (α / Ordinal.omega0 ^ α₀) := mul_le_mul_right hq' _
    have h5 : Ordinal.omega0 ^ α₀ * Ordinal.omega0 = Ordinal.omega0 ^ (α₀ + 1) :=
      (Ordinal.opow_add_one _ _).symm
    have h4 : Ordinal.omega0 ^ (α₀ + 1) ≤ α :=
      (h5 ▸ h3).trans ((le_add_of_nonneg_right zero_le).trans_eq hdm)
    exact lt_irrefl α (h2.trans_le h4)
  obtain ⟨n, hn⟩ := Ordinal.lt_omega0.1 hq
  have hn0 : 0 < n := by
    by_contra hzero
    have hn' : n = 0 := Nat.eq_zero_of_not_pos hzero
    subst hn'
    rw [hn, Nat.cast_zero, mul_zero, zero_add] at hdm
    rw [hdm] at hrb
    exact absurd h1 (not_le.2 hrb)
  refine ⟨n, α₀, α % Ordinal.omega0 ^ α₀, hn0, hrb, ?_⟩
  rw [hn] at hdm
  exact hdm.symm

/-- Halbeisen 5.14. For an ordinal `α ≥ ω`, the positive natural number `k`, the ordinal `α₀` and
the remainder `α'` in a decomposition `α = ω ^ α₀ · k + α'` with `α' < ω ^ α₀` are determined by
`α`: any two such decompositions agree in all three. -/
theorem omega_pow_mul_add_decomposition_unique {α : Ordinal.{u}} (hα : Ordinal.omega0 ≤ α)
    {k₁ k₂ : ℕ} {α₁ α₂ β₁ β₂ : Ordinal.{u}} (hk₁ : 0 < k₁) (hk₂ : 0 < k₂)
    (hβ₁ : β₁ < Ordinal.omega0 ^ α₁) (hβ₂ : β₂ < Ordinal.omega0 ^ α₂)
    (h₁ : α = Ordinal.omega0 ^ α₁ * (k₁ : Ordinal.{u}) + β₁)
    (h₂ : α = Ordinal.omega0 ^ α₂ * (k₂ : Ordinal.{u}) + β₂) :
    k₁ = k₂ ∧ α₁ = α₂ ∧ β₁ = β₂ := by
  have hpos : 0 < α := lt_of_lt_of_le Ordinal.omega0_pos hα
  obtain ⟨e, -, huniq⟩ := exists_unique_omega_exponent_of_pos hpos
  have he₁ := huniq α₁ (decomp_bounds hk₁ hβ₁ h₁)
  have he₂ := huniq α₂ (decomp_bounds hk₂ hβ₂ h₂)
  have hα12 : α₁ = α₂ := he₁.trans he₂.symm
  subst hα12
  have hk : k₁ ≤ k₂ := nat_le_of_decomp hβ₂ (h₁.symm.trans h₂)
  have hk' : k₂ ≤ k₁ := nat_le_of_decomp hβ₁ (h₂.symm.trans h₁)
  have hkeq : k₁ = k₂ := le_antisymm hk hk'
  subst hkeq
  exact ⟨rfl, rfl, add_left_cancel (h₁.symm.trans h₂)⟩

end Halbeisen

end I5_14

section I5_15

/-!
## Halbeisen 5.15: Cantor's normal form theorem

This item says that every positive ordinal can be written, in exactly one way, as a finite sum of
terms `ω^e · k` in which the exponents strictly decrease, the first exponent is at most the ordinal,
and each coefficient `k` is a positive integer. A representation is rendered as a finite list of
pairs `(e, k)` with `e : Ordinal` and `k : ℕ`, listed in the book's order, so the first pair is the
leading term; the length of the list is the number of terms `n + 1`. The condition
`α ≥ α₀ > α₁ > … > αₙ ≥ 0` becomes four clauses on that list: the list is non-empty, its exponents
strictly decrease, the first exponent is at most `α`, and every exponent is non-negative. The sum is
the right fold of `ω^e · k` with ordinal addition. Ordinal addition is associative, so the grouping of
the book's sum does not matter.

The representation is given by the local predicate `CantorNormalFormOf`; the book's uniqueness claim
is that exactly one list satisfies it. The statement is the glossary's `Halbeisen.cnf` with its
positivity and integrality conditions made explicit. Nothing in this item is deferred. The proof
goes through Mathlib's base-`ω` expansion: existence is read off that expansion, and uniqueness
shows that any representation is that expansion, by induction on the list.
-/

namespace Halbeisen

universe u

-- LOCAL DEF

/-- Halbeisen 5.15 (local). The list `l` of pairs `(αᵢ, kᵢ)` is a representation of `α` in the
form `ω^{α₀} · k₀ + … + ω^{αₙ} · kₙ` of the theorem: the list is non-empty, the exponents strictly
decrease, the first exponent is at most `α`, the exponents are non-negative, the coefficients are
positive natural numbers, and the sum of the terms `ω^e · k` is `α`. -/
def CantorNormalFormOf (α : Ordinal.{u}) (l : List (Ordinal.{u} × ℕ)) : Prop :=
  l ≠ [] ∧
  (l.map Prod.fst).Pairwise (· > ·) ∧
  (∀ p ∈ l.head?, p.1 ≤ α) ∧
  (∀ p ∈ l, 0 ≤ p.1) ∧
  (∀ p ∈ l, 0 < p.2) ∧
  l.foldr (fun p r => Ordinal.omega0 ^ p.1 * (p.2 : Ordinal.{u}) + r) 0 = α

/-- Lift a pair with a natural-number coefficient to a pair with an ordinal coefficient. -/
private def liftCoeff (p : Ordinal.{u} × ℕ) : Ordinal.{u} × Ordinal.{u} :=
  (p.1, (p.2 : Ordinal.{u}))

/-- A positive natural number is a positive ordinal. -/
private theorem natCast_pos_aux {n : ℕ} (h : 0 < n) : (0 : Ordinal.{u}) < (n : Ordinal.{u}) := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  rw [Nat.cast_succ, ← Order.succ_eq_add_one]
  exact Order.lt_succ_of_le zero_le

private theorem liftCoeff_injective : Function.Injective (liftCoeff.{u}) := by
  intro p q h
  simp only [liftCoeff, Prod.mk.injEq] at h
  exact Prod.ext h.1 (Nat.cast_injective h.2)

/-- A list of terms with strictly decreasing exponents, all below `e`, and with coefficients
in `(0, ω)` sums to less than `ω ^ e`. The induction peels off the leading term, whose coefficient
is below `ω`, and uses the bound for the rest of the list at the next exponent. -/
private theorem foldr_lt_opow :
    ∀ (M : List (Ordinal.{u} × Ordinal.{u})) (e : Ordinal.{u}),
      (M.map Prod.fst).Pairwise (· > ·) → (∀ p ∈ M, 0 < p.2 ∧ p.2 < Ordinal.omega0) →
      (∀ p ∈ M, p.1 < e) →
      M.foldr (fun p s => Ordinal.omega0 ^ p.1 * p.2 + s) 0 < Ordinal.omega0 ^ e
  | [], e, _, _, _ => by
      show (0 : Ordinal.{u}) < Ordinal.omega0 ^ e
      exact Ordinal.opow_pos e Ordinal.omega0_pos
  | (e', k) :: r, e, hs, hc, hl => by
      rw [List.map_cons, List.pairwise_cons] at hs
      have hr_lt : ∀ q ∈ r, q.1 < e' := fun q hq => hs.1 q.1 (List.mem_map_of_mem hq)
      have hk := hc (e', k) List.mem_cons_self
      have hS := foldr_lt_opow r e' hs.2 (fun q hq => hc q (List.mem_cons_of_mem _ hq)) hr_lt
      have he : e' < e := hl (e', k) List.mem_cons_self
      show Ordinal.omega0 ^ e' * k + r.foldr (fun p s => Ordinal.omega0 ^ p.1 * p.2 + s) 0
        < Ordinal.omega0 ^ e
      calc Ordinal.omega0 ^ e' * k + r.foldr (fun p s => Ordinal.omega0 ^ p.1 * p.2 + s) 0
          < Ordinal.omega0 ^ e' * k + Ordinal.omega0 ^ e' := (add_lt_add_iff_left _).2 hS
        _ = Ordinal.omega0 ^ e' * Order.succ k := (Ordinal.mul_succ _ _).symm
        _ ≤ Ordinal.omega0 ^ e' * Ordinal.omega0 :=
            mul_le_mul_right (Order.succ_le_of_lt hk.2) _
        _ = Ordinal.omega0 ^ (e' + 1) := (Ordinal.opow_add_one _ _).symm
        _ ≤ Ordinal.omega0 ^ e :=
            Ordinal.opow_le_opow_right Ordinal.omega0_pos (Order.add_one_le_of_lt he)

/-- A list of terms with strictly decreasing exponents and coefficients in `(0, ω)` is exactly the
base-`ω` expansion of the ordinal it sums to. The induction adds the leading term, using that the
rest of the list sums to less than the leading power of `ω`, which is the content of
`Ordinal.CNF.opow_mul_add`. -/
private theorem eq_cnf_of_sorted :
    ∀ M : List (Ordinal.{u} × Ordinal.{u}),
      (M.map Prod.fst).Pairwise (· > ·) → (∀ p ∈ M, 0 < p.2 ∧ p.2 < Ordinal.omega0) →
      M = Ordinal.CNF Ordinal.omega0 (M.foldr (fun p s => Ordinal.omega0 ^ p.1 * p.2 + s) 0)
  | [], _, _ => by simp
  | (e, k) :: r, hs, hc => by
      rw [List.map_cons, List.pairwise_cons] at hs
      have hr_lt : ∀ q ∈ r, q.1 < e := fun q hq => hs.1 q.1 (List.mem_map_of_mem hq)
      have hk := hc (e, k) List.mem_cons_self
      have hS := foldr_lt_opow r e hs.2 (fun q hq => hc q (List.mem_cons_of_mem _ hq)) hr_lt
      have ih := eq_cnf_of_sorted r hs.2 (fun q hq => hc q (List.mem_cons_of_mem _ hq))
      show (e, k) :: r = Ordinal.CNF Ordinal.omega0
        (Ordinal.omega0 ^ e * k + r.foldr (fun p s => Ordinal.omega0 ^ p.1 * p.2 + s) 0)
      rw [Ordinal.CNF.opow_mul_add Ordinal.one_lt_omega0 hk.1.ne' hk.2 hS, ← ih]

/-- The coefficient-lifted list of a representation is the base-`ω` expansion of `α`. -/
private theorem map_lift_eq_cnf {α : Ordinal.{u}} {L : List (Ordinal.{u} × ℕ)}
    (hL : CantorNormalFormOf α L) : L.map liftCoeff = Ordinal.CNF Ordinal.omega0 α := by
  obtain ⟨-, hpw, -, -, hpos, hsum⟩ := hL
  have hfst : (L.map liftCoeff).map Prod.fst = L.map Prod.fst := by
    simp [List.map_map, Function.comp_def, liftCoeff]
  have hcoef : ∀ q ∈ L.map liftCoeff, 0 < q.2 ∧ q.2 < Ordinal.omega0 := by
    intro q hq
    obtain ⟨p, hp, rfl⟩ := List.mem_map.1 hq
    exact ⟨natCast_pos_aux (hpos p hp), Ordinal.natCast_lt_omega0 _⟩
  have hsum' : (L.map liftCoeff).foldr (fun p s => Ordinal.omega0 ^ p.1 * p.2 + s) 0 = α := by
    rw [List.foldr_map]
    exact hsum
  have key := eq_cnf_of_sorted (L.map liftCoeff) (by rw [hfst]; exact hpw) hcoef
  rw [hsum'] at key
  exact key

/-- Every list of natural-number coefficients lifts to any list whose coefficients are natural
numbers. -/
private theorem exists_lift_of_nat :
    ∀ (N : List (Ordinal.{u} × Ordinal.{u})), (∀ p ∈ N, ∃ n : ℕ, p.2 = n) →
      ∃ L : List (Ordinal.{u} × ℕ), L.map liftCoeff = N
  | [], _ => ⟨[], rfl⟩
  | p :: N, h => by
      obtain ⟨n, hn⟩ := h p List.mem_cons_self
      obtain ⟨L, hL⟩ := exists_lift_of_nat N (fun q hq => h q (List.mem_cons_of_mem _ hq))
      refine ⟨(p.1, n) :: L, ?_⟩
      rw [List.map_cons, hL]
      congr 1
      exact Prod.ext rfl hn.symm

/-- A list whose lift is the base-`ω` expansion of a positive `α` is a representation of `α`. -/
private theorem cantorNormalFormOf_of_map {α : Ordinal.{u}} (hα : 0 < α)
    {L : List (Ordinal.{u} × ℕ)} (hL : L.map liftCoeff = Ordinal.CNF Ordinal.omega0 α) :
    CantorNormalFormOf α L := by
  have hne : Ordinal.CNF Ordinal.omega0 α ≠ [] := by
    rw [Ordinal.CNF.ne_zero hα.ne']
    simp
  have hfst : L.map Prod.fst = (Ordinal.CNF Ordinal.omega0 α).map Prod.fst := by
    rw [← hL]
    simp [List.map_map, Function.comp_def, liftCoeff]
  have hmem : ∀ p ∈ L, liftCoeff p ∈ Ordinal.CNF Ordinal.omega0 α := fun p hp => by
    rw [← hL]
    exact List.mem_map_of_mem hp
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · rintro rfl
    exact hne (hL.symm.trans (by simp))
  · rw [hfst]
    exact (Ordinal.CNF.sortedGT _ _).pairwise
  · intro p hp
    have hpL : p ∈ L := List.mem_of_mem_head? hp
    exact (Ordinal.CNF.fst_le_log (hmem p hpL)).trans (Ordinal.log_le_self _ _)
  · intro p _
    exact zero_le
  · intro p hp
    have h := Ordinal.CNF.snd_pos (hmem p hp)
    simp only [liftCoeff] at h
    refine Nat.pos_of_ne_zero fun h0 => ?_
    rw [h0, Nat.cast_zero] at h
    exact lt_irrefl _ h
  · have h := Ordinal.CNF.foldr Ordinal.omega0 α
    rw [← hL, List.foldr_map] at h
    exact h

/-- Halbeisen 5.15. Every positive ordinal `α` has exactly one representation as a finite sum of
terms `ω^e · k` with strictly decreasing exponents, the leading exponent at most `α`, and positive
integer coefficients. -/
theorem cantorNormalForm_existsUnique (α : Ordinal.{u}) (hα : 0 < α) :
    ∃! l : List (Ordinal.{u} × ℕ), CantorNormalFormOf α l := by
  obtain ⟨L, hL⟩ := exists_lift_of_nat (Ordinal.CNF Ordinal.omega0 α) fun p hp =>
    Ordinal.lt_omega0.1 (Ordinal.CNF.snd_lt Ordinal.one_lt_omega0 hp)
  refine ⟨L, cantorNormalFormOf_of_map hα hL, fun L' hL' => ?_⟩
  apply List.map_injective_iff.2 liftCoeff_injective
  rw [map_lift_eq_cnf hL', hL]

end Halbeisen

end I5_15

section I5_16

/-!
## Halbeisen 5.16: absorption of a lower power of omega into a higher one

For ordinals `α₀ > α₁` and ordinals `k₀`, `k₁` lying strictly between `0` and `ω`, the sum
`ω^α₁ · k₁ + ω^α₀ · k₀` equals `ω^α₀ · k₀`. The exponentiation is Mathlib's ordinal power
`Ordinal.omega0 ^ _`, whose base `ω` is non-zero, so the convention for base `0` recorded in the
chapter's dropped conditions does not arise. The coefficients `k₀`, `k₁` are kept as ordinals, as in
the book's statement, rather than being replaced by natural numbers. Nothing is dropped and no
hypothesis is added.

The proof writes `α₀` as `α₁ + γ` with `γ = α₀ - α₁ ≠ 0`, so that `ω^α₀ = ω^α₁ · ω^γ`. Distributivity
then reduces the claim to `k₁ + ω^γ · k₀ = ω^γ · k₀`, which holds because `k₁` is below `ω^γ`, and
`ω^γ · k₀` is at least `ω^γ`.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.16. If `α₁ < α₀` and `k₀`, `k₁` are ordinals with `0 < k < ω`, then
`ω^α₁ · k₁ + ω^α₀ · k₀ = ω^α₀ · k₀`. -/
theorem omega_pow_mul_add_eq_of_lt {α₀ α₁ k₀ k₁ : Ordinal.{u}} (hα : α₁ < α₀)
    (hk₀ : 0 < k₀ ∧ k₀ < Ordinal.omega0) (hk₁ : 0 < k₁ ∧ k₁ < Ordinal.omega0) :
    Ordinal.omega0 ^ α₁ * k₁ + Ordinal.omega0 ^ α₀ * k₀ = Ordinal.omega0 ^ α₀ * k₀ := by
  have hle : α₁ ≤ α₀ := hα.le
  have hsplit : Ordinal.omega0 ^ α₀ = Ordinal.omega0 ^ α₁ * Ordinal.omega0 ^ (α₀ - α₁) := by
    rw [← Ordinal.opow_add, Ordinal.add_sub_cancel_of_le hle]
  have hγ : α₀ - α₁ ≠ 0 := by
    intro h
    have h' := Ordinal.add_sub_cancel_of_le hle
    rw [h, add_zero] at h'
    exact (ne_of_lt hα) h'
  have hω : Ordinal.omega0 ≤ Ordinal.omega0 ^ (α₀ - α₁) := by
    calc Ordinal.omega0 = Ordinal.omega0 ^ (1 : Ordinal.{u}) := (Ordinal.opow_one _).symm
      _ ≤ Ordinal.omega0 ^ (α₀ - α₁) :=
        Ordinal.opow_le_opow_right Ordinal.omega0_pos (Order.one_le_iff_ne_zero.2 hγ)
  have hk₁ω : k₁ < Ordinal.omega0 ^ (α₀ - α₁) := lt_of_lt_of_le hk₁.2 hω
  have hpow : Ordinal.omega0 ^ (α₀ - α₁) ≤ Ordinal.omega0 ^ (α₀ - α₁) * k₀ := by
    exact Ordinal.le_mul_left _ hk₀.1
  have habs : k₁ + Ordinal.omega0 ^ (α₀ - α₁) * k₀ = Ordinal.omega0 ^ (α₀ - α₁) * k₀ :=
    Ordinal.add_of_omega0_opow_le hk₁ω hpow
  rw [hsplit, mul_assoc, ← mul_add, habs]

end Halbeisen

end I5_16

section I5_17

/-!
## Halbeisen 5.17: a nonzero ordinal and its leading Cantor normal form term are in bijection

For every nonzero ordinal `α`, the set of ordinals below `α` (the book's `α` as a set, `Set.Iio α`) is in
bijection with the set of ordinals below `cnf₀(α)` (the glossary's `cnfZero α`, the first term of the Cantor
normal form of `α`). The statement asks for the existence of such a bijection as `Nonempty` of an equivalence.

The book takes `α > 0` for `cnf₀`; the Lean `cnfZero` is total with junk value `0` at `α = 0`, so the
hypothesis `0 < α` is restored explicitly. The book's proof uses its Lemma 5.16, which is an item of its own
with a given proof; the statement here does not depend on it, so no Cited hypothesis is needed.
-/

namespace Halbeisen

universe u

/-- Splitting a nonzero ordinal at its leading power of `ω`: the leading term `cnf₀(α)` followed by the
remainder `α % ω^e`, which lies below `ω^e` and so below `cnf₀(α)`. -/
private theorem cnfZero_add_mod {α : Ordinal.{u}} (hα : α ≠ 0) :
    α = cnfZero α + α % Ordinal.omega0 ^ Ordinal.log Ordinal.omega0 α := by
  rw [cnfZero_eq_of_ne_zero hα]
  exact (Ordinal.div_add_mod _ _).symm

/-- The remainder of a division by a power of `ω` lies below that power. -/
private theorem mod_lt_opow (α e : Ordinal.{u}) :
    α % Ordinal.omega0 ^ e < Ordinal.omega0 ^ e :=
  Ordinal.mod_lt α (Ordinal.opow_ne_zero e Ordinal.omega0_ne_zero)

/-- A nonzero ordinal and its leading term `cnf₀(α)` have the same cardinality. The argument: if the
leading exponent is `0`, then `cnf₀(α) = α`; otherwise the leading term is infinite and bounds the
remainder, so adding the remainder does not change the cardinality. -/
private theorem card_eq_card_cnfZero {α : Ordinal.{u}} (hα : α ≠ 0) :
    α.card = (cnfZero α).card := by
  rcases eq_or_ne (Ordinal.log Ordinal.omega0 α) 0 with h0 | h0
  · have h : cnfZero α = α := by
      rw [cnfZero_eq_of_ne_zero hα, h0]
      simp
    rw [h]
  · have hωe : Ordinal.omega0 ≤ Ordinal.omega0 ^ Ordinal.log Ordinal.omega0 α := by
      calc Ordinal.omega0 = Ordinal.omega0 ^ (1 : Ordinal.{u}) := (Ordinal.opow_one _).symm
        _ ≤ Ordinal.omega0 ^ Ordinal.log Ordinal.omega0 α :=
          Ordinal.opow_le_opow_right Ordinal.omega0_pos (Order.one_le_iff_ne_zero.2 h0)
    have hk : α / Ordinal.omega0 ^ Ordinal.log Ordinal.omega0 α ≠ 0 := by
      intro hk
      have h1 := Ordinal.div_add_mod α (Ordinal.omega0 ^ Ordinal.log Ordinal.omega0 α)
      rw [hk, mul_zero, zero_add] at h1
      have h2 := Ordinal.opow_log_le_self Ordinal.omega0 hα
      have h3 := mod_lt_opow α (Ordinal.log Ordinal.omega0 α)
      rw [h1] at h3
      exact absurd h2 (not_le.2 h3)
    have hb : Ordinal.omega0 ^ Ordinal.log Ordinal.omega0 α ≤ cnfZero α := by
      rw [cnfZero_eq_of_ne_zero hα]
      calc Ordinal.omega0 ^ Ordinal.log Ordinal.omega0 α
          = Ordinal.omega0 ^ Ordinal.log Ordinal.omega0 α * 1 := (mul_one _).symm
        _ ≤ Ordinal.omega0 ^ Ordinal.log Ordinal.omega0 α *
              (α / Ordinal.omega0 ^ Ordinal.log Ordinal.omega0 α) :=
          mul_le_mul_right (Order.one_le_iff_ne_zero.2 hk) _
    have hr : α % Ordinal.omega0 ^ Ordinal.log Ordinal.omega0 α ≤ cnfZero α :=
      (mod_lt_opow α (Ordinal.log Ordinal.omega0 α)).le.trans hb
    have hinf : Ordinal.omega0 ≤ cnfZero α := hωe.trans hb
    calc α.card = (cnfZero α + α % Ordinal.omega0 ^ Ordinal.log Ordinal.omega0 α).card :=
          congrArg Ordinal.card (cnfZero_add_mod hα)
      _ = (cnfZero α).card + (α % Ordinal.omega0 ^ Ordinal.log Ordinal.omega0 α).card :=
          Ordinal.card_add _ _
      _ = (cnfZero α).card := by
          apply Cardinal.add_eq_left
          · rw [← Ordinal.card_omega0]
            exact Ordinal.card_le_card hinf
          · exact Ordinal.card_le_card hr

/-- Halbeisen 5.17. For every nonzero ordinal `α`, there is a bijection between the ordinals below `α`
and the ordinals below the leading Cantor normal form term `cnf₀(α)`. -/
theorem nonempty_equiv_iio_cnfZero {α : Ordinal.{u}} (hα : 0 < α) :
    Nonempty (Set.Iio α ≃ Set.Iio (cnfZero α)) := by
  have h : Cardinal.mk (Set.Iio α) = Cardinal.mk (Set.Iio (cnfZero α)) := by
    rw [Ordinal.cardinalMk_Iio, Ordinal.cardinalMk_Iio, card_eq_card_cnfZero hα.ne']
  exact Cardinal.eq.1 h

end Halbeisen

end I5_17

section I5_18

/-!
## Halbeisen 5.18: cardinalities of finite subsets and finite sequences of an infinite ordinal

For an infinite ordinal `α`, meaning `ω ≤ α`, the ordinal read as the set `Set.Iio α` has the same
cardinality as the family of its finite subsets, as the family of its finite lists without
repetitions, and as the family of all its finite lists. The families are the glossary's `finSets`,
`injFiniteSeqs` and `finiteSeqs` applied to `Set.Iio α`, and cardinalities are `Cardinal.mk`. The
three equalities are stated as three theorems, and the existence of an injection from the finite
sequences into `α` is stated as a fourth.

The second sentence of the item asks for one class function, defined uniformly for all infinite
ordinals, whose restriction to each `{α} × seq(α)` induces an injection into `α`. The uniform
choice of these injections is a deferred statement (class DEFERRED_CHOICE: with choice, a
pointwise injection can be picked for each ordinal separately, so the uniformity is not a
mathematical content of the Lean). No such uniform function appears in this file. The pointwise injection that the
uniform function would supply is stated as `exists_injective_finiteSeqs_Iio`.

No hypothesis is added and no glossary notion drops a condition that this item uses. The proofs
do not follow the book's construction of an injection of the finite sequences into `α` through the
Cantor normal form. They use cardinal arithmetic instead: for an infinite set `A`, the lists over
`A` have the cardinality of `A`, and the finite sets and the repetition-free lists are squeezed
between `A` and the lists. This gives the same cardinal equalities and the same pointwise
injection.
-/

namespace Halbeisen

universe u

/-- The ordinal `α` read as a set is infinite when `ω ≤ α`: the natural numbers, read as ordinals,
are distinct members of `Set.Iio α`. -/
private theorem infinite_Iio_of_omega0_le {α : Ordinal.{u}} (hα : Ordinal.omega0 ≤ α) :
    Infinite (Set.Iio α) := by
  refine Infinite.of_injective (fun n : ℕ => (⟨(n : Ordinal.{u}), ?_⟩ : Set.Iio α)) ?_
  · exact lt_of_lt_of_le (Ordinal.natCast_lt_omega0 n) hα
  · intro m n h
    have := congrArg Subtype.val h
    exact Nat.cast_injective this

/-- Pairing a list with its membership proofs and then forgetting the proofs gives back the list. -/
private theorem map_val_pmap_mk_I5_18 (A : Set Ordinal.{u}) :
    ∀ (l : List Ordinal.{u}) (hl : ∀ a ∈ l, a ∈ A),
      (List.pmap (fun a h => (⟨a, h⟩ : A)) l hl).map Subtype.val = l := by
  intro l
  induction l with
  | nil => intro _; rfl
  | cons a l ih =>
    intro hl
    simp only [List.pmap, List.map_cons, ih]

/-- For an infinite set `A` of ordinals, the family of finite lists with terms in `A` has no more
elements than `A`: the lists over `A` have the cardinality of `A`, and every finite list in the
family is the image of one of them. -/
private theorem card_finiteSeqs_le (A : Set Ordinal.{u}) [Infinite A] :
    Cardinal.mk (finiteSeqs A) ≤ Cardinal.mk A := by
  have hsurj : Function.Surjective
      (fun l : List A => (⟨l.map Subtype.val, fun a ha => by
        obtain ⟨b, _, rfl⟩ := List.mem_map.1 ha
        exact b.2⟩ : finiteSeqs A)) := by
    rintro ⟨l, hl⟩
    refine ⟨List.pmap (fun a h => (⟨a, h⟩ : A)) l hl, ?_⟩
    exact Subtype.ext (map_val_pmap_mk_I5_18 A l hl)
  calc Cardinal.mk (finiteSeqs A) ≤ Cardinal.mk (List A) := Cardinal.mk_le_of_surjective hsurj
    _ = Cardinal.mk A := Cardinal.mk_list_eq_mk A

/-- Repetition-free lists are finite lists, so the family of repetition-free lists over `A` is no
larger than the family of all finite lists over `A`. -/
private theorem card_injFiniteSeqs_le_finiteSeqs (A : Set Ordinal.{u}) :
    Cardinal.mk (injFiniteSeqs A) ≤ Cardinal.mk (finiteSeqs A) :=
  Cardinal.mk_le_mk_of_subset (s := injFiniteSeqs A) (t := finiteSeqs A) fun _ hl => hl.1

/-- Each finite set inside `A` gives a repetition-free list inside `A`, namely a listing of its
elements, and distinct finite sets give distinct listings. So the family of finite sets is no larger
than the family of repetition-free lists. -/
private theorem card_finSets_le_injFiniteSeqs (A : Set Ordinal.{u}) :
    Cardinal.mk (finSets A) ≤ Cardinal.mk (injFiniteSeqs A) := by
  refine Cardinal.mk_le_of_injective (f := fun s : finSets A =>
    (⟨s.1.toList, fun a ha => s.2 (Finset.mem_coe.2 (Finset.mem_toList.1 ha)),
      Finset.nodup_toList s.1⟩ : injFiniteSeqs A)) ?_
  intro s t h
  have hl : s.1.toList = t.1.toList := congrArg (fun x => x.1) h
  apply Subtype.ext
  apply Finset.ext
  intro a
  rw [← Finset.mem_toList, ← Finset.mem_toList, hl]

/-- Each point of `A` gives a singleton finite set inside `A`, and distinct points give distinct
singletons, so `A` is no larger than the family of finite sets. -/
private theorem card_le_finSets (A : Set Ordinal.{u}) :
    Cardinal.mk A ≤ Cardinal.mk (finSets A) := by
  refine Cardinal.mk_le_of_injective (f := fun x : A =>
    (⟨{x.1}, fun a ha => ?_⟩ : finSets A)) ?_
  · rw [Finset.mem_coe, Finset.mem_singleton] at ha
    rw [ha]
    exact x.2
  · intro x y h
    have := congrArg (fun z => z.1) h
    exact Subtype.ext (Finset.singleton_inj.1 this)

/-- Halbeisen 5.18. For an infinite ordinal `α`, the cardinality of `α` equals the cardinality of
the family of its finite subsets. -/
theorem card_Iio_eq_card_finSets {α : Ordinal.{u}} (hα : Ordinal.omega0 ≤ α) :
    Cardinal.mk (Set.Iio α) = Cardinal.mk (finSets (Set.Iio α)) := by
  have := infinite_Iio_of_omega0_le hα
  refine le_antisymm (card_le_finSets _) ?_
  exact (card_finSets_le_injFiniteSeqs _).trans
    ((card_injFiniteSeqs_le_finiteSeqs _).trans (card_finiteSeqs_le _))

/-- Halbeisen 5.18. For an infinite ordinal `α`, the cardinality of the family of its finite subsets
equals the cardinality of the family of its finite sequences without repetitions. -/
theorem card_finSets_eq_card_injFiniteSeqs_Iio {α : Ordinal.{u}} (hα : Ordinal.omega0 ≤ α) :
    Cardinal.mk (finSets (Set.Iio α)) = Cardinal.mk (injFiniteSeqs (Set.Iio α)) := by
  have := infinite_Iio_of_omega0_le hα
  refine le_antisymm (card_finSets_le_injFiniteSeqs _) ?_
  exact ((card_injFiniteSeqs_le_finiteSeqs _).trans (card_finiteSeqs_le _)).trans
    (card_le_finSets _)

/-- Halbeisen 5.18. For an infinite ordinal `α`, the cardinality of the family of finite sequences
without repetitions over `α` equals the cardinality of the family of all finite sequences over `α`. -/
theorem card_injFiniteSeqs_eq_card_finiteSeqs_Iio {α : Ordinal.{u}} (hα : Ordinal.omega0 ≤ α) :
    Cardinal.mk (injFiniteSeqs (Set.Iio α)) = Cardinal.mk (finiteSeqs (Set.Iio α)) := by
  have := infinite_Iio_of_omega0_le hα
  refine le_antisymm (card_injFiniteSeqs_le_finiteSeqs _) ?_
  exact (card_finiteSeqs_le _).trans ((card_le_finSets _).trans (card_finSets_le_injFiniteSeqs _))

/-- Halbeisen 5.18 (pointwise form of the injection statement). For an infinite ordinal `α`, there is
an injection from the family of finite sequences over `α` into `α`. -/
theorem exists_injective_finiteSeqs_Iio {α : Ordinal.{u}} (hα : Ordinal.omega0 ≤ α) :
    ∃ f : finiteSeqs (Set.Iio α) → Set.Iio α, Function.Injective f := by
  have := infinite_Iio_of_omega0_le hα
  obtain ⟨e⟩ := (Cardinal.le_def (finiteSeqs (Set.Iio α)) (Set.Iio α)).1
    (card_finiteSeqs_le (Set.Iio α))
  exact ⟨e, e.injective⟩

end Halbeisen

end I5_18

section I5_19

/-!
## Halbeisen 5.19: when the power set of a cardinal is at most its square

For every cardinal `𝔪`, if `2 ^ 𝔪 ≤ 𝔪 ^ 2` then `𝔪 ≤ 4`. The statement is about arbitrary cardinals
`Cardinal.{u}`, with cardinal exponentiation and squaring as in Mathlib. The hypothesis forces
the cardinal to be `2`, `3` or `4` by a finite calculation; the infinite case is excluded by Cantor's
theorem together with the absorption of an infinite cardinal by its square.

The formal proof does not follow the book's route for the infinite case, which builds an injection of
the class of ordinals into the set and appeals to Replacement and Hartogs' theorem. Instead it uses
Cantor's theorem directly: an infinite cardinal satisfies `𝔪 * 𝔪 = 𝔪`, so the hypothesis would give
`2 ^ 𝔪 ≤ 𝔪`, contradicting `𝔪 < 2 ^ 𝔪`. No Cited or Unproved proposition is taken.
-/

namespace Halbeisen

universe u

/-- For `n ≥ 5` the square `n ^ 2` is strictly below `2 ^ n`. -/
private lemma sq_lt_two_pow_of_five_le (n : ℕ) (hn : 5 ≤ n) : n ^ 2 < 2 ^ n := by
  induction n, hn using Nat.le_induction with
  | base => norm_num
  | succ k hk ih =>
    have h2 : (k + 1) ^ 2 ≤ 2 * k ^ 2 := by nlinarith
    calc (k + 1) ^ 2 ≤ 2 * k ^ 2 := h2
      _ < 2 * 2 ^ k := by linarith
      _ = 2 ^ (k + 1) := (pow_succ' 2 k).symm

/-- A natural number with `2 ^ n ≤ n ^ 2` is at most `4`. -/
private lemma private_nat_le_four_of_two_pow_le_sq {n : ℕ} (h : 2 ^ n ≤ n ^ 2) : n ≤ 4 := by
  by_contra hc
  have h5 : 5 ≤ n := by omega
  exact absurd h (not_le.2 (sq_lt_two_pow_of_five_le n h5))

/-- Halbeisen 5.19. If the power set of a cardinal `𝔪` has cardinality at most `𝔪 ^ 2`, then `𝔪 ≤ 4`. -/
theorem le_four_of_two_pow_le_sq {m : Cardinal.{u}} (h : (2 : Cardinal.{u}) ^ m ≤ m ^ (2 : ℕ)) :
    m ≤ 4 := by
  rcases lt_or_ge m Cardinal.aleph0 with hm | hm
  · obtain ⟨n, rfl⟩ := Cardinal.lt_aleph0.1 hm
    rw [Cardinal.power_natCast] at h
    have hn : 2 ^ n ≤ n ^ 2 := by exact_mod_cast h
    have h4 : n ≤ 4 := private_nat_le_four_of_two_pow_le_sq hn
    exact_mod_cast h4
  · exfalso
    rw [pow_two, Cardinal.mul_eq_self hm] at h
    exact absurd h (not_le.2 (Cardinal.cantor m))

end Halbeisen

end I5_19

section I5_24

/-!
## Halbeisen 5.24: divisibility by a power of two of the counts `n*`

The item says that if `2^k` divides both `n*` and `(n + t)*` for natural numbers `k`, `n`, `t`, then
`2^k` divides `t`. Here `n*` is the glossary's `nStar n`, the number of repetition-free lists over an
`n`-element set, and the statement is one theorem about all natural numbers `k`, `n`, `t`. The
glossary gives `nStar` as a natural number, so divisibility is Mathlib's `∣` on `ℕ`.

The claim is read with `t` universally quantified: for all `k`, `n`, `t`, the two divisibility
hypotheses imply `2^k ∣ t`. The phrase "for some `t ∈ ω`" in the book is read this way, since the
proof argues for an arbitrary `t`. No degenerate-case hypothesis is added: the case `t = 0` holds
trivially, and the statement is not restricted in `k` or `n`.

The proof works from a recurrence. The count `n*` satisfies `0* = 1` and `(m+1)* = (m+1) · m* + 1`,
which is proved from the counting definition by sorting the repetition-free lists by their length.
From the recurrence:

* `m*` is even exactly when `m` is odd.
* For `q ≥ 1`, `(m + q)* - m*` is `q` times an integer `e_m`, and these integers satisfy
  `e_{m+1} = (m+1) e_m + (m+q)*`.
* For even `q` and `m ≥ 2`, `e_m` is even exactly when `m` is even. So for odd `m ≥ 3` the difference
  `(m + q)* - m*` is an odd multiple of `q`, and `2q` cannot divide both `m*` and `(m + q)*`.

These give the theorem by induction on `k`. The case `k = 1` is a parity argument. For the step from
`k` to `k + 1`, the shift `t` is reduced modulo `2^(k+1)`, using that `m*` is periodic modulo
`2^(k+1)`. The induction hypothesis then forces the reduced shift to be `0` or `2^k`, and the case
`2^k` is excluded by the last fact above.
-/

namespace Halbeisen

/-- The count of repetition-free lists over `Fin n`, sorted by length: it is the sum of the falling
factorials `n.descFactorial k` over `k ≤ n`. The lists of length `k` correspond to the embeddings
`Fin k ↪ Fin n`. -/
private theorem i524_card_nodup_lists (n : ℕ) :
    Nat.card {l : List (Fin n) // l.Nodup} = ∑ k ∈ Finset.range (n + 1), n.descFactorial k := by
  let Ψ : (Σ k : Fin (n + 1), (Fin k.1 ↪ Fin n)) → {l : List (Fin n) // l.Nodup} :=
    fun p => ⟨List.ofFn (⇑p.2), List.nodup_ofFn.2 p.2.injective⟩
  have hΨ : Function.Bijective Ψ := by
    constructor
    · rintro ⟨⟨k, hk⟩, f⟩ ⟨⟨k', hk'⟩, g⟩ h
      have hl : List.ofFn (⇑f) = List.ofFn (⇑g) := congrArg Subtype.val h
      have hkk : k = k' := by
        have := congrArg List.length hl
        simpa using this
      subst hkk
      have hfg : (⇑f) = ⇑g := List.ofFn_injective hl
      have hfg' : f = g := DFunLike.coe_injective hfg
      subst hfg'
      rfl
    · rintro ⟨l, hl⟩
      refine ⟨⟨⟨l.length, Nat.lt_succ_of_le (by simpa using hl.length_le_card)⟩,
        ⟨fun i => l.get i, fun i j hij => hl.get_inj_iff.1 hij⟩⟩, ?_⟩
      apply Subtype.ext
      simp only [Ψ]
      exact List.ofFn_get l
  rw [← Nat.card_congr (Equiv.ofBijective Ψ hΨ), Nat.card_eq_fintype_card, Fintype.card_sigma]
  simp only [Fintype.card_embedding_eq, Fintype.card_fin]
  exact Fin.sum_univ_eq_sum_range (fun k => n.descFactorial k) (n + 1)

private theorem i524_nStar_eq_sum (n : ℕ) :
    nStar n = ∑ k ∈ Finset.range (n + 1), n.descFactorial k :=
  i524_card_nodup_lists n

private theorem i524_nStar_zero : nStar 0 = 1 := by
  rw [i524_nStar_eq_sum]
  simp

/-- The recurrence `(m+1)* = (m+1) · m* + 1`. -/
private theorem i524_nStar_succ (m : ℕ) : nStar (m + 1) = (m + 1) * nStar m + 1 := by
  rw [i524_nStar_eq_sum, i524_nStar_eq_sum, Finset.sum_range_succ', Finset.mul_sum]
  simp only [Nat.descFactorial_zero, Nat.succ_descFactorial_succ]

private theorem i524_nStar_one : nStar 1 = 2 := by
  have h := i524_nStar_succ 0
  rw [i524_nStar_zero] at h
  norm_num at h
  exact h

private theorem i524_nStar_two : nStar 2 = 5 := by
  have h := i524_nStar_succ 1
  rw [i524_nStar_one] at h
  norm_num at h
  exact h

/-- `m*` is even exactly when `m` is odd. -/
private theorem i524_even_nStar_iff (x : ℕ) : Even (nStar x) ↔ Odd x := by
  induction x with
  | zero => simp [i524_nStar_zero]
  | succ m ih =>
    rw [i524_nStar_succ, Nat.even_add_one, Nat.even_mul, ih, Nat.odd_add_one]
    rw [Nat.even_add_one, Nat.not_even_iff_odd]
    simp

/-- Each difference `(m + q)* - m*` is `q` times an integer. -/
private theorem i524_seq (q : ℕ) (hq : 0 < q) (m : ℕ) :
    ∃ e : ℤ, (nStar (m + q) : ℤ) = nStar m + q * e := by
  induction m with
  | zero =>
    obtain ⟨q', rfl⟩ : ∃ q', q = q' + 1 := ⟨q - 1, by omega⟩
    refine ⟨nStar q', ?_⟩
    rw [zero_add, i524_nStar_succ, i524_nStar_zero]
    push_cast
    ring
  | succ m ih =>
    obtain ⟨e, he⟩ := ih
    refine ⟨((m : ℤ) + 1) * e + nStar (m + q), ?_⟩
    have h1 : nStar (m + 1 + q) = (m + q + 1) * nStar (m + q) + 1 := by
      rw [show m + 1 + q = (m + q) + 1 by omega]
      exact i524_nStar_succ (m + q)
    have h2 : nStar (m + 1) = (m + 1) * nStar m + 1 := i524_nStar_succ m
    have h1' : (nStar (m + 1 + q) : ℤ) = ((m : ℤ) + q + 1) * (nStar (m + q) : ℤ) + 1 := by
      exact_mod_cast h1
    have h2' : (nStar (m + 1) : ℤ) = ((m : ℤ) + 1) * (nStar m : ℤ) + 1 := by
      exact_mod_cast h2
    rw [h1', h2', he]
    ring

/-- Divisibility by `q` is preserved by shifting `x` by multiples of `q`. -/
private theorem i524_lift (q : ℕ) (hq : 0 < q) (x u : ℕ) :
    (q : ℤ) ∣ (nStar (x + q * u) : ℤ) - nStar x := by
  induction u with
  | zero => simp
  | succ u ih =>
    obtain ⟨e, he⟩ := i524_seq q hq (x + q * u)
    rw [show x + q * (u + 1) = (x + q * u) + q by ring, he]
    have : (nStar (x + q * u) : ℤ) + q * e - nStar x
        = ((nStar (x + q * u) : ℤ) - nStar x) + q * e := by ring
    rw [this]
    exact dvd_add ih (dvd_mul_right _ _)

/-- For even `q` and `m ≥ 2`, the cofactor `e_m` of `(m + q)* = m* + q e_m` has the parity of `m`. -/
private theorem i524_core_seq (q : ℕ) (hq : 0 < q) (hq2 : 2 ∣ q) (m : ℕ) (hm : 2 ≤ m) :
    ∃ e : ℤ, (nStar (m + q) : ℤ) = nStar m + q * e ∧ (Even m ↔ Even e) := by
  induction m, hm using Nat.le_induction with
  | base =>
    obtain ⟨e1, he1⟩ := i524_seq q hq 1
    rw [i524_nStar_one] at he1
    push_cast at he1
    refine ⟨2 * e1 + (nStar (1 + q) : ℤ), ?_, ?_⟩
    · rw [show 2 + q = 1 + q + 1 by ring, i524_nStar_succ (1 + q), i524_nStar_two]
      push_cast
      rw [he1]
      ring
    · obtain ⟨j, hj⟩ := hq2
      have hodd : Odd (1 + q) := ⟨j, by omega⟩
      have hX : Even (nStar (1 + q)) := (i524_even_nStar_iff (1 + q)).2 hodd
      have hXz : Even ((nStar (1 + q) : ℕ) : ℤ) := (Int.even_natCast _).2 hX
      exact iff_of_true even_two ((even_two_mul e1).add hXz)
  | succ m hm ih =>
    obtain ⟨e, he, hpar⟩ := ih
    obtain ⟨j, hj⟩ := hq2
    refine ⟨((m : ℤ) + 1) * e + (nStar (m + q) : ℤ), ?_, ?_⟩
    · have h1 : nStar (m + 1 + q) = (m + q + 1) * nStar (m + q) + 1 := by
        rw [show m + 1 + q = (m + q) + 1 by omega]
        exact i524_nStar_succ (m + q)
      have h2 : nStar (m + 1) = (m + 1) * nStar m + 1 := i524_nStar_succ m
      have h1' : (nStar (m + 1 + q) : ℤ) = ((m : ℤ) + q + 1) * (nStar (m + q) : ℤ) + 1 := by
        exact_mod_cast h1
      have h2' : (nStar (m + 1) : ℤ) = ((m : ℤ) + 1) * (nStar m : ℤ) + 1 := by
        exact_mod_cast h2
      rw [h1', h2', he]
      ring
    · have hA : Even ((nStar (m + q) : ℕ) : ℤ) ↔ Odd (m + q) := by
        rw [Int.even_natCast]
        exact i524_even_nStar_iff (m + q)
      have hq_even : Even q := ⟨j, by omega⟩
      rcases Nat.even_or_odd m with hm' | hm'
      · have hE : Even e := hpar.1 hm'
        have hmq : Even (m + q) := hm'.add hq_even
        have hnX : ¬ Even ((nStar (m + q) : ℕ) : ℤ) := fun h =>
          (Nat.not_odd_iff_even.2 hmq) (hA.1 h)
        have hEA : Even (((m : ℤ) + 1) * e) := hE.mul_left _
        have hnot : ¬ Even (((m : ℤ) + 1) * e + (nStar (m + q) : ℤ)) := fun h =>
          hnX ((Int.even_add.1 h).1 hEA)
        have hm1 : ¬ Even (m + 1) := by
          rw [Nat.even_add_one]
          exact not_not.2 hm'
        exact iff_of_false hm1 hnot
      · have hE : ¬ Even e := fun h => (Nat.not_even_iff_odd.2 hm') (hpar.2 h)
        have hmq : Odd (m + q) := hm'.add_even hq_even
        have hX : Even ((nStar (m + q) : ℕ) : ℤ) := hA.2 hmq
        have hm1 : Even (m + 1) := by
          rw [Nat.even_add_one]
          exact Nat.not_even_iff_odd.2 hm'
        have hm1z : Even ((m : ℤ) + 1) := by
          have : ((m : ℤ) + 1) = ((m + 1 : ℕ) : ℤ) := by push_cast; ring
          rw [this]
          exact (Int.even_natCast _).2 hm1
        exact iff_of_true hm1 ((hm1z.mul_right e).add hX)

/-- If `2q` divides `n*` for an odd `n ≥ 3`, then `2q` does not divide `(n + q)*`. -/
private theorem i524_core (q : ℕ) (hq : 0 < q) (hq2 : 2 ∣ q) (n : ℕ) (hn3 : 3 ≤ n)
    (hodd : Odd n) (h : 2 * q ∣ nStar n) : ¬ 2 * q ∣ nStar (n + q) := by
  obtain ⟨e, he, hpar⟩ := i524_core_seq q hq hq2 n (by omega)
  have hnotE : ¬ Even e := fun h' => (Nat.not_even_iff_odd.2 hodd) (hpar.2 h')
  intro h2
  have hq0 : (q : ℤ) ≠ 0 := by exact_mod_cast hq.ne'
  have hz1 : ((2 * q : ℕ) : ℤ) ∣ (nStar n : ℤ) := Int.natCast_dvd_natCast.2 h
  have hz2 : ((2 * q : ℕ) : ℤ) ∣ (nStar (n + q) : ℤ) := Int.natCast_dvd_natCast.2 h2
  push_cast at hz1 hz2
  have hd : (2 * (q : ℤ)) ∣ (q : ℤ) * e := by
    have := dvd_sub hz2 hz1
    rw [he, show (nStar n : ℤ) + q * e - nStar n = q * e by ring] at this
    exact this
  have h2e : (2 : ℤ) ∣ e := by
    refine (mul_dvd_mul_iff_left hq0).1 ?_
    rw [show (q : ℤ) * 2 = 2 * q by ring]
    exact hd
  exact hnotE (even_iff_two_dvd.2 h2e)

/-- Halbeisen 5.24, for `k ≥ 1`, by induction on `k`. -/
private theorem i524_main (k : ℕ) (hk : 1 ≤ k) :
    ∀ n t : ℕ, 2 ^ k ∣ nStar n → 2 ^ k ∣ nStar (n + t) → 2 ^ k ∣ t := by
  induction k, hk using Nat.le_induction with
  | base =>
    intro n t h1 h2
    have e1 : Even (nStar n) := even_iff_two_dvd.2 (by simpa using h1)
    have e2 : Even (nStar (n + t)) := even_iff_two_dvd.2 (by simpa using h2)
    have o1 := (i524_even_nStar_iff n).1 e1
    have o2 := (i524_even_nStar_iff (n + t)).1 e2
    rw [Nat.odd_iff] at o1 o2
    norm_num
    omega
  | succ k hk ih =>
    intro n t hn ht
    obtain ⟨Q, hQ⟩ : ∃ Q, Q = 2 ^ (k + 1) := ⟨_, rfl⟩
    rw [← hQ] at hn ht ⊢
    have hQpos : 0 < Q := by rw [hQ]; positivity
    have hQk : 2 ^ k ∣ Q := by
      rw [hQ]
      exact pow_dvd_pow 2 (Nat.le_succ k)
    -- Reduce the shift modulo Q.
    have hsplit : n + t % Q + Q * (t / Q) = n + t := by
      rw [add_assoc, Nat.mod_add_div]
    have hlift := i524_lift Q hQpos (n + t % Q) (t / Q)
    rw [hsplit] at hlift
    have hQt : (Q : ℤ) ∣ (nStar (n + t) : ℤ) := Int.natCast_dvd_natCast.2 ht
    have hQr : Q ∣ nStar (n + t % Q) := by
      have := dvd_sub hQt hlift
      rw [sub_sub_cancel] at this
      exact Int.natCast_dvd_natCast.1 this
    have hr2k : 2 ^ k ∣ t % Q := ih n (t % Q) (dvd_trans hQk hn) (dvd_trans hQk hQr)
    have hrlt : t % Q < Q := Nat.mod_lt t hQpos
    obtain ⟨s, hs⟩ := hr2k
    have hs2 : s < 2 := by
      have hlt : 2 ^ k * s < 2 ^ k * 2 := by
        rw [← pow_succ, ← hQ, ← hs]
        exact hrlt
      exact Nat.lt_of_mul_lt_mul_left hlt
    interval_cases s
    · simp at hs
      exact Nat.dvd_of_mod_eq_zero hs
    · exfalso
      rw [mul_one] at hs
      rw [hs] at hQr
      have hQeq : Q = 2 * 2 ^ k := by
        rw [hQ]
        ring
      rw [hQeq] at hn hQr
      have hn2 : 2 ∣ nStar n := dvd_trans (dvd_mul_right 2 _) hn
      have hnodd : Odd n := (i524_even_nStar_iff n).1 (even_iff_two_dvd.2 hn2)
      have hn3 : 3 ≤ n := by
        rcases hnodd with ⟨j, rfl⟩
        by_contra hlt
        have hj0 : j = 0 := by omega
        subst hj0
        have h2 : 2 * 2 ^ k ∣ 2 := by simpa [i524_nStar_one] using hn
        have hle := Nat.le_of_dvd (by norm_num) h2
        have hpow : 2 ≤ 2 ^ k := by
          calc 2 = 2 ^ 1 := by norm_num
            _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) hk
        omega
      have hq2 : 2 ∣ 2 ^ k := dvd_pow_self 2 (by omega)
      exact i524_core (2 ^ k) (by positivity) hq2 n hn3 hnodd hn hQr

theorem two_pow_dvd_of_two_pow_dvd_nStar (k n t : ℕ)
    (h₁ : 2 ^ k ∣ nStar n) (h₂ : 2 ^ k ∣ nStar (n + t)) :
    2 ^ k ∣ t := by
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · simp
  · exact i524_main k (by omega) n t h₁ h₂

end Halbeisen

end I5_24

section S_n_star_formulas

/-!
## Halbeisen 5.S.n_star_formulas: closed formulas for the count of repetition-free lists

This file states three formulas for the number `n*` of repetition-free lists over an `n`-element
set, the function `Halbeisen.nStar` of the glossary. The first is a sum over the number `k` of
elements used, with binomial coefficients and factorials. The second is a sum of quotients of
factorials. The third says that, for every positive `n`, `n*` is the integer part of `e · n!`,
where `e` is Euler's number, written `Real.exp 1`. All three are stated for `nStar : ℕ → ℕ`, and
the book's sums are taken over `k, j ∈ {0, …, n}` as written. The second formula is stated in the
rationals, so that each quotient `n! / j!` is the real quotient the book writes; it is an integer
since `j ≤ n`, but no integer division is involved.

The item's claims are all stated here; none is deferred.
-/

namespace Halbeisen

open Set

/-- The repetition-free lists over `Fin n` of length `k` are exactly the injections `Fin k → Fin n`,
so there are `n.descFactorial k` of them. -/
private theorem card_nodup_length_eq (n k : ℕ) :
    Fintype.card {l : {l : List (Fin n) // l.Nodup} // l.1.length = k} = n.descFactorial k := by
  have h : Fintype.card (Fin k ↪ Fin n) = n.descFactorial k := by
    simp [Fintype.card_embedding_eq]
  rw [← h]
  symm
  refine Fintype.card_of_bijective
    (f := fun e : Fin k ↪ Fin n =>
      (⟨⟨List.ofFn e, List.nodup_ofFn.2 e.injective⟩, List.length_ofFn⟩ :
        {l : {l : List (Fin n) // l.Nodup} // l.1.length = k})) ⟨?_, ?_⟩
  · intro e₁ e₂ he
    have h1 : List.ofFn e₁ = List.ofFn e₂ := congrArg (fun x => x.1.1) he
    exact Function.Embedding.ext (fun i => congrFun (List.ofFn_injective h1) i)
  · rintro ⟨⟨l, hl⟩, hlen⟩
    subst hlen
    refine ⟨⟨l.get, List.nodup_iff_injective_get.1 hl⟩, ?_⟩
    apply Subtype.ext
    apply Subtype.ext
    simp

/-- The number of repetition-free lists over `Fin n`, counted by length, is the sum of the
descending factorials `n.descFactorial k` for `k ≤ n`. -/
private theorem nStar_eq_sum_descFactorial_S_n_star_formulas (n : ℕ) :
    nStar n = ∑ k ∈ Finset.range (n + 1), n.descFactorial k := by
  have hmem : ∀ l : {l : List (Fin n) // l.Nodup}, l.1.length ∈ Finset.range (n + 1) := by
    intro l
    rw [Finset.mem_range]
    have := List.Nodup.length_le_card l.2
    simp only [Fintype.card_fin] at this
    omega
  unfold nStar
  rw [Nat.card_eq_fintype_card, ← Finset.card_univ,
    Finset.card_eq_sum_card_fiberwise (f := fun l : {l : List (Fin n) // l.Nodup} => l.1.length)
      (fun l _ => hmem l)]
  refine Finset.sum_congr rfl (fun k _ => ?_)
  rw [← card_nodup_length_eq n k, Fintype.card_subtype]

/-- The sum of the quotients `n! / j!` over `j ≤ n`, as an identity in any field of
characteristic zero, equals `n*` (the count of repetition-free lists). -/
private theorem nStar_eq_sum_div (K : Type*) [Field K] [CharZero K] (n : ℕ) :
    (nStar n : K) = ∑ j ∈ Finset.range (n + 1), (n.factorial : K) / (j.factorial : K) := by
  rw [nStar_eq_sum_descFactorial_S_n_star_formulas]
  push_cast
  rw [← Finset.sum_range_reflect]
  refine Finset.sum_congr rfl (fun j hj => ?_)
  have hj' : j ≤ n := by
    rw [Finset.mem_range] at hj
    omega
  have h1 : (n - (n - j)).factorial * n.descFactorial (n - j) = n.factorial :=
    Nat.factorial_mul_descFactorial (Nat.sub_le n j)
  rw [Nat.sub_sub_self hj'] at h1
  have h2 : (j.factorial : K) * (n.descFactorial (n - j) : K) = (n.factorial : K) := by
    exact_mod_cast h1
  rw [eq_div_iff (Nat.cast_ne_zero.2 (Nat.factorial_ne_zero j))]
  rw [mul_comm]
  exact h2

/-- Halbeisen 5.S.n_star_formulas. The number `n*` of repetition-free lists over an `n`-element
set equals the sum, over `k` from `0` to `n`, of the binomial coefficient `n choose k` times `k!`. -/
theorem nStar_eq_sum_choose_mul_factorial (n : ℕ) :
    nStar n = ∑ k ∈ Finset.range (n + 1), n.choose k * k.factorial := by
  rw [nStar_eq_sum_descFactorial_S_n_star_formulas]
  refine Finset.sum_congr rfl (fun k _ => ?_)
  rw [Nat.descFactorial_eq_factorial_mul_choose, mul_comm]

/-- Halbeisen 5.S.n_star_formulas. The number `n*` of repetition-free lists over an `n`-element
set equals the sum, over `j` from `0` to `n`, of `n! / j!`, computed in the rationals. -/
theorem nStar_eq_sum_factorial_div (n : ℕ) :
    (nStar n : ℚ) = ∑ j ∈ Finset.range (n + 1), (n.factorial : ℚ) / (j.factorial : ℚ) :=
  nStar_eq_sum_div ℚ n

/-- Halbeisen 5.S.n_star_formulas. For every positive natural number `n`, `n*` is the integer part
of `e` times `n!`, where `e` is Euler's number. -/
theorem nStar_eq_floor_exp_one_mul_factorial (n : ℕ) (hn : 0 < n) :
    (nStar n : ℤ) = ⌊Real.exp 1 * (n.factorial : ℝ)⌋ := by
  have hS : (nStar n : ℝ) = (n.factorial : ℝ) * ∑ j ∈ Finset.range (n + 1), 1 / (j.factorial : ℝ) := by
    rw [nStar_eq_sum_div ℝ n, Finset.mul_sum]
    refine Finset.sum_congr rfl (fun j _ => ?_)
    ring
  have hlow : ∑ j ∈ Finset.range (n + 1), 1 / (j.factorial : ℝ) ≤ Real.exp 1 := by
    have := Real.sum_le_exp_of_nonneg (zero_le_one' ℝ) (n + 1)
    simpa using this
  have hup := Real.exp_bound (x := 1) (by simp) (n := n + 1) (by omega)
  simp only [one_pow, abs_one, one_mul] at hup
  have hup' := (abs_le.1 hup).2
  have hF : (0 : ℝ) < n.factorial := by exact_mod_cast Nat.factorial_pos n
  have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast hn
  symm
  rw [Int.floor_eq_iff]
  push_cast
  rw [hS]
  refine ⟨?_, ?_⟩
  · have := mul_le_mul_of_nonneg_left hlow hF.le
    linarith
  · have h3 := mul_le_mul_of_nonneg_left hup' hF.le
    have hX : (n.factorial : ℝ) * (((n + 1).succ : ℕ) : ℝ) / (((n + 1).factorial : ℝ) * ((n + 1 : ℕ) : ℝ))
        = ((n : ℝ) + 2) / (((n : ℝ) + 1) * ((n : ℝ) + 1)) := by
      rw [Nat.factorial_succ]
      push_cast
      field_simp
      ring
    have hlt : ((n : ℝ) + 2) / (((n : ℝ) + 1) * ((n : ℝ) + 1)) < 1 := by
      rw [div_lt_one (by positivity)]
      nlinarith
    have h4 : (n.factorial : ℝ) * (Real.exp 1 - ∑ j ∈ Finset.range (n + 1), 1 / (j.factorial : ℝ))
        ≤ ((n : ℝ) + 2) / (((n : ℝ) + 1) * ((n : ℝ) + 1)) := by
      rw [← hX]
      refine h3.trans (le_of_eq ?_)
      ring
    nlinarith

end Halbeisen

end S_n_star_formulas

section S_n_star_recurrence

/-!
## Halbeisen 5.S.n_star_recurrence: a recurrence for the count of repetition-free lists

The item records two elementary values of the counting function `n ↦ n*`: the value at zero is one, and for
positive `n` the value at `n` is `n` times the value at `n - 1`, plus one. Each fact becomes one theorem below,
stated about the glossary's `nStar` (the number of repetition-free lists over `Fin n`, as a natural number).

The recurrence is stated for positive `n` only. The book's expression `n - 1` needs `n ≥ 1` to lie in `ω`, so the
hypothesis `0 < n` is the book's own side condition and is not an added hypothesis. The Lean subtraction `n - 1`
is the natural-number subtraction, which agrees with the book's `n - 1` for `n ≥ 1`.

No degenerate-case hypothesis is added, and nothing from the item is deferred. The item omits its proof as
obvious; the proofs here count repetition-free lists by their first entry. A nonempty repetition-free list is
an entry `x` followed by a repetition-free list avoiding `x`, and the lists avoiding `x` over `n` entries are
counted by `(n - 1)*`, which gives the recurrence. The helper lemmas below are private.
-/

namespace Halbeisen

/-- Relabelling along an equivalence preserves the count of repetition-free lists. -/
private theorem recur_card_nodup_congr {α β : Type} (e : α ≃ β) :
    Nat.card {l : List α // l.Nodup} = Nat.card {l : List β // l.Nodup} :=
  Nat.card_congr
    { toFun := fun l => ⟨l.1.map e, List.Nodup.map e.injective l.2⟩
      invFun := fun l => ⟨l.1.map e.symm, List.Nodup.map e.symm.injective l.2⟩
      left_inv := fun l => Subtype.ext (by simp [List.map_map])
      right_inv := fun l => Subtype.ext (by simp [List.map_map]) }

/-- The count `nStar` of a finite type's repetition-free lists, read at its cardinality. -/
private theorem recur_nStar_eq_card (α : Type) [Fintype α] :
    nStar (Fintype.card α) = Nat.card {l : List α // l.Nodup} := by
  rw [nStar]
  exact recur_card_nodup_congr (Fintype.equivFin α).symm

/-- Lists avoiding a fixed entry form a finite type, being a subtype of the finite type of
repetition-free lists. -/
private instance recur_finite_avoid {α : Type} [Fintype α] (x : α) :
    Finite {l : List α // l.Nodup ∧ x ∉ l} :=
  Finite.of_injective
    (fun t : {l : List α // l.Nodup ∧ x ∉ l} => (⟨t.1, t.2.1⟩ : {l : List α // l.Nodup}))
    (fun _ _ h => Subtype.ext (congrArg (fun u : {l : List α // l.Nodup} => u.1) h))

/-- A list over `α` that avoids `x` is a list over the subtype of entries different from `x`. -/
private theorem recur_exists_map_val {α : Type} {x : α} :
    ∀ l : List α, x ∉ l → ∃ l' : List {y : α // y ≠ x}, l'.map Subtype.val = l
  | [], _ => ⟨[], rfl⟩
  | a :: t, h => by
    obtain ⟨t', ht'⟩ := recur_exists_map_val t (fun hm => h (List.mem_cons_of_mem a hm))
    have ha : a ≠ x := fun e => h (by simp [e])
    exact ⟨⟨a, ha⟩ :: t', by simp [ht']⟩

/-- Repetition-free lists avoiding `x` are counted by the subtype of the other entries. -/
private theorem recur_card_avoid {α : Type} (x : α) :
    Nat.card {l : List {y : α // y ≠ x} // l.Nodup} =
      Nat.card {l : List α // l.Nodup ∧ x ∉ l} := by
  let f : {l : List {y : α // y ≠ x} // l.Nodup} → {l : List α // l.Nodup ∧ x ∉ l} := fun l =>
    ⟨l.1.map Subtype.val, List.Nodup.map Subtype.val_injective l.2, fun hm => by
      obtain ⟨a, _, ha⟩ := List.mem_map.1 hm
      exact a.2 ha⟩
  have hf : Function.Bijective f := by
    constructor
    · rintro ⟨l1, _⟩ ⟨l2, _⟩ h
      exact Subtype.ext (List.map_injective_iff.2 Subtype.val_injective (congrArg Subtype.val h))
    · rintro ⟨l, hn, hx⟩
      obtain ⟨l', hl'⟩ := recur_exists_map_val l hx
      have hn' : (l'.map Subtype.val).Nodup := by rw [hl']; exact hn
      exact ⟨⟨l', List.Nodup.of_map Subtype.val hn'⟩, Subtype.ext hl'⟩
  exact Nat.card_eq_of_bijective f hf

/-- Splitting a repetition-free list by its first entry, with the rest avoiding that entry. -/
private def recur_split (α : Type) :
    {l : List α // l.Nodup} ≃ Option (Σ x : α, {l : List α // l.Nodup ∧ x ∉ l}) where
  toFun l := match l with
    | ⟨[], _⟩ => none
    | ⟨x :: t, h⟩ => some ⟨x, ⟨t, (List.nodup_cons.1 h).2, (List.nodup_cons.1 h).1⟩⟩
  invFun o := match o with
    | none => ⟨[], List.nodup_nil⟩
    | some ⟨x, t⟩ => ⟨x :: t.1, List.nodup_cons.2 ⟨t.2.2, t.2.1⟩⟩
  left_inv := by
    rintro ⟨_ | ⟨x, t⟩, h⟩ <;> rfl
  right_inv := by
    rintro (_ | ⟨x, t⟩) <;> rfl

/-- The count of repetition-free lists over `Fin (n + 1)` is `1 + (n + 1) · n*`. -/
private theorem recur_card_fin_succ (n : ℕ) :
    Nat.card {l : List (Fin (n + 1)) // l.Nodup} = 1 + (n + 1) * nStar n := by
  have key : ∀ x : Fin (n + 1),
      Nat.card {l : List (Fin (n + 1)) // l.Nodup ∧ x ∉ l} = nStar n := by
    intro x
    have hc : Fintype.card {y : Fin (n + 1) // y ≠ x} = n := by
      rw [Fintype.card_subtype, Finset.filter_ne', Finset.card_erase_of_mem (Finset.mem_univ x)]
      simp
    rw [← recur_card_avoid x, ← recur_nStar_eq_card, hc]
  rw [Nat.card_congr (recur_split (Fin (n + 1))), Finite.card_option, Nat.card_sigma]
  simp only [key, Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul]
  ring

/-- The count `(n + 1)*` satisfies the recurrence at `n + 1`. -/
private theorem recur_nStar_succ (n : ℕ) : nStar (n + 1) = (n + 1) * nStar n + 1 := by
  rw [nStar, recur_card_fin_succ]
  ring

private theorem recur_eq_nil_of_fin_zero : ∀ l : List (Fin 0), l = []
  | [] => rfl
  | a :: _ => a.elim0

/-- Halbeisen 5.S.n_star_recurrence. The count `0*` of repetition-free sequences built from no objects is one. -/
theorem nStar_zero : nStar 0 = 1 := by
  rw [nStar, Nat.card_eq_one_iff_unique]
  exact ⟨⟨fun a b => Subtype.ext ((recur_eq_nil_of_fin_zero a.1).trans
    (recur_eq_nil_of_fin_zero b.1).symm)⟩, ⟨⟨[], List.nodup_nil⟩⟩⟩

/-- Halbeisen 5.S.n_star_recurrence. For positive `n`, the count `n*` equals `n · (n - 1)* + 1`. -/
theorem nStar_recurrence (n : ℕ) (hn : 0 < n) : nStar n = n * nStar (n - 1) + 1 := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  rw [Nat.add_sub_cancel, recur_nStar_succ]

end Halbeisen

end S_n_star_recurrence

section S_n_star_paths

/-!
## Halbeisen 5.S.n_star_paths: paths in complete graphs and n*

The item asserts that n* is a count of simple routes between two vertices of a complete graph with
n + 2 vertices, where the route may not revisit a vertex. The Lean statement reads "path" as a walk with
no repeated vertex (Mathlib's `SimpleGraph.Walk.IsPath`), and quantifies over every ordered pair of
distinct endpoints, which is the reading the item's wording admits; the count is the same for every such
pair. The graph is Mathlib's `SimpleGraph.completeGraph` on `Fin (n + 2)`, and the count is stated as a
cardinal via `Cardinal.mk`, with `nStar` the glossary's value of n*. The Chapter 5 glossary has no graph
notion, so Mathlib's `SimpleGraph` is used directly.

The proof has two parts. A path from `a` to `b` is determined by its intermediate vertices, which form a
repetition-free list over the remaining `n` vertices; conversely every such list is the list of
intermediate vertices of exactly one path, namely the walk through `a`, the list and `b`. Each direction
gives an injection, so the two cardinals agree, and the list count over the remaining vertices is `n*`.

Not formalized: none.
-/

namespace Halbeisen

open SimpleGraph

/-- The walk in the complete graph that runs through `x :: l ++ [y]` in order. Its vertices are
distinct, so consecutive ones are adjacent. -/
private def pathThrough {V : Type} : (x : V) → (l : List V) → (y : V) →
    (x :: l ++ [y]).Nodup → (completeGraph V).Walk x y
  | x, [], y, h =>
      SimpleGraph.Walk.cons ((top_adj _ _).2 (fun e => by
        subst e
        simp at h)) SimpleGraph.Walk.nil
  | x, v :: l, y, h =>
      have h1 : x ∉ v :: (l ++ [y]) ∧ (v :: (l ++ [y])).Nodup :=
        List.nodup_cons.1 (by simpa using h)
      SimpleGraph.Walk.cons ((top_adj _ _).2 (fun e => h1.1 (by simp [e])))
        (pathThrough v l y h1.2)

/-- The support of `pathThrough` is the list of its vertices. -/
private lemma support_pathThrough {V : Type} :
    ∀ (x : V) (l : List V) (y : V) (h : (x :: l ++ [y]).Nodup),
      (pathThrough x l y h).support = x :: l ++ [y]
  | x, [], y, h => by simp [pathThrough]
  | x, v :: l, y, h => by simp [pathThrough, support_pathThrough v l y]

/-- The walk `pathThrough` is a path, since its support is repetition-free. -/
private lemma isPath_pathThrough {V : Type} (x : V) (l : List V) (y : V)
    (h : (x :: l ++ [y]).Nodup) : (pathThrough x l y h).IsPath := by
  rw [SimpleGraph.Walk.isPath_def, support_pathThrough]
  exact h

/-- The vertices of a walk strictly between its two endpoints. -/
private def pathMid {V : Type} {a b : V} (p : (completeGraph V).Walk a b) : List V :=
  p.support.tail.dropLast

/-- The support of a walk between distinct endpoints is the start, then the middle, then the end. -/
private lemma support_eq_pathMid {V : Type} {a b : V} (hab : a ≠ b)
    (p : (completeGraph V).Walk a b) : p.support = a :: (pathMid p ++ [b]) := by
  cases p with
  | nil => exact absurd rfl hab
  | cons h q =>
    have hne : q.support ≠ [] := by simp
    have h2 := List.dropLast_append_getLast hne
    simp only [pathMid, SimpleGraph.Walk.support_cons, List.tail_cons]
    congr 1
    simp

/-- The middle of a path has no repetitions. -/
private lemma nodup_pathMid {V : Type} {a b : V} (hab : a ≠ b)
    (p : {p : (completeGraph V).Walk a b // p.IsPath}) : (pathMid p.1).Nodup := by
  have h : (a :: (pathMid p.1 ++ [b])).Nodup := by
    rw [← support_eq_pathMid hab p.1]
    exact (SimpleGraph.Walk.isPath_def p.1).1 p.2
  exact (List.nodup_append.1 (List.nodup_cons.1 h).2).1

/-- The middle of a path avoids both endpoints. -/
private lemma mem_pathMid_ne {V : Type} {a b : V} (hab : a ≠ b)
    (p : {p : (completeGraph V).Walk a b // p.IsPath}) :
    ∀ x ∈ pathMid p.1, x ≠ a ∧ x ≠ b := by
  intro x hx
  have h : (a :: (pathMid p.1 ++ [b])).Nodup := by
    rw [← support_eq_pathMid hab p.1]
    exact (SimpleGraph.Walk.isPath_def p.1).1 p.2
  have h1 := (List.nodup_cons.1 h).1
  have h3 := List.nodup_append.1 (List.nodup_cons.1 h).2
  constructor
  · intro e
    exact h1 (List.mem_append_left _ (e ▸ hx))
  · exact h3.2.2 x hx b (by simp)

/-- Mapping a list through `Subtype.mk` and then projecting back gives the list. -/
private lemma map_val_pmap' {V : Type} {P : V → Prop} : ∀ (l : List V) (H : ∀ x ∈ l, P x),
    (l.pmap (fun v hv => (⟨v, hv⟩ : {v // P v})) H).map Subtype.val = l
  | [], _ => rfl
  | x :: l, H => by simp [map_val_pmap' l]

/-- The intermediate vertices of a path, as a repetition-free list over the other vertices. -/
private def pathToList {V : Type} {a b : V} (hab : a ≠ b)
    (p : {p : (completeGraph V).Walk a b // p.IsPath}) :
    {l : List {v : V // v ≠ a ∧ v ≠ b} // l.Nodup} :=
  ⟨(pathMid p.1).pmap (fun v hv => (⟨v, hv⟩ : {v : V // v ≠ a ∧ v ≠ b}))
      (mem_pathMid_ne hab p),
    List.Nodup.of_map Subtype.val (by
      rw [map_val_pmap']
      exact nodup_pathMid hab p)⟩

/-- A repetition-free list over the other vertices gives a path through `a`, the list, and `b`. -/
private lemma nodup_listOfPath {V : Type} {a b : V} (hab : a ≠ b)
    (l : {l : List {v : V // v ≠ a ∧ v ≠ b} // l.Nodup}) :
    (a :: (l.1.map Subtype.val ++ [b])).Nodup := by
  have hmap : (l.1.map Subtype.val).Nodup := l.2.map Subtype.val_injective
  have hmem : ∀ x ∈ l.1.map Subtype.val, x ≠ a ∧ x ≠ b := by
    intro x hx
    obtain ⟨y, _, rfl⟩ := List.mem_map.1 hx
    exact y.2
  refine List.nodup_cons.2 ⟨fun h => ?_,
    List.nodup_append.2 ⟨hmap, List.nodup_singleton b, fun x hx y hy => ?_⟩⟩
  · rcases List.mem_append.1 h with h' | h'
    · exact (hmem a h').1 rfl
    · exact hab (List.mem_singleton.1 h')
  · rw [List.mem_singleton.1 hy]
    exact (hmem x hx).2

/-- Halbeisen 5.S.n_star_paths. For `n ∈ ω`, and any two distinct vertices `a` and `b` of the complete
graph on `n + 2` vertices, the number of paths (walks with no repeated vertex) from `a` to `b` is `n*`. -/
theorem completeGraph_card_isPath_walk_eq_nStar (n : ℕ) (a b : Fin (n + 2)) (hab : a ≠ b) :
    Cardinal.mk {p : (SimpleGraph.completeGraph (Fin (n + 2))).Walk a b // p.IsPath} =
      (nStar n : Cardinal.{0}) := by
  -- The vertices other than `a` and `b`: there are `n` of them.
  have hW : Fintype.card {v : Fin (n + 2) // v ≠ a ∧ v ≠ b} = n := by
    rw [Fintype.card_subtype]
    have hset : (Finset.univ.filter fun v : Fin (n + 2) => v ≠ a ∧ v ≠ b) =
        Finset.univ \ {a, b} := by
      ext v
      simp
    rw [hset, Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ,
      Fintype.card_fin, Finset.card_pair hab]
    omega
  let e : Fin n ≃ {v : Fin (n + 2) // v ≠ a ∧ v ≠ b} := (Fintype.equivFinOfCardEq hW).symm
  -- Lists without repetitions over equivalent types are equinumerous.
  let nodupEquiv : {l : List (Fin n) // l.Nodup} ≃
      {l : List {v : Fin (n + 2) // v ≠ a ∧ v ≠ b} // l.Nodup} :=
    { toFun := fun l => ⟨l.1.map e, List.Nodup.map e.injective l.2⟩
      invFun := fun l => ⟨l.1.map e.symm, List.Nodup.map e.symm.injective l.2⟩
      left_inv := fun l => Subtype.ext (by simp)
      right_inv := fun l => Subtype.ext (by simp) }
  have hInj : Function.Injective
      (pathToList hab : {p : (completeGraph (Fin (n + 2))).Walk a b // p.IsPath} → _) := by
    intro p q h
    have hm : pathMid p.1 = pathMid q.1 := by
      have h1 := congrArg (fun l => l.1.map Subtype.val) h
      simp only [pathToList] at h1
      rw [map_val_pmap', map_val_pmap'] at h1
      exact h1
    apply Subtype.ext
    apply SimpleGraph.Walk.ext_support
    rw [support_eq_pathMid hab p.1, support_eq_pathMid hab q.1, hm]
  have hInj' : Function.Injective
      (fun l : {l : List {v : Fin (n + 2) // v ≠ a ∧ v ≠ b} // l.Nodup} =>
        (⟨pathThrough a (l.1.map Subtype.val) b (nodup_listOfPath hab l),
          isPath_pathThrough _ _ _ _⟩ :
          {p : (completeGraph (Fin (n + 2))).Walk a b // p.IsPath})) := by
    intro l₁ l₂ h
    have hs := congrArg (fun p : {p : (completeGraph (Fin (n + 2))).Walk a b // p.IsPath} =>
      p.1.support) h
    simp only [support_pathThrough, List.cons.injEq, true_and, List.append_cancel_right_eq] at hs
    exact Subtype.ext (List.map_injective_iff.2 Subtype.val_injective hs)
  have hcard : Cardinal.mk {p : (completeGraph (Fin (n + 2))).Walk a b // p.IsPath} =
      Cardinal.mk {l : List {v : Fin (n + 2) // v ≠ a ∧ v ≠ b} // l.Nodup} :=
    le_antisymm (Cardinal.mk_le_of_injective hInj) (Cardinal.mk_le_of_injective hInj')
  rw [natCast_nStar, hcard]
  exact Cardinal.mk_congr nodupEquiv.symm

end Halbeisen

end S_n_star_paths

section S_n_star_small_values

/-!
## Halbeisen 5.S.n_star_small_values: small values of the counting function n-star

The item lists the first five values of the sequence `n*` (the number of repetition-free finite
sequences built from `n` distinct objects), namely `0* = 1`, `1* = 2`, `2* = 5`, `3* = 16` and
`4* = 65`, and then gives two decimal approximations, for `100*` and `256*`. The Lean glossary's
`nStar` is the count of repetition-free lists over `Fin n`, so each exact value is a statement
about `nStar` at a numeral.

Reading choice: the book's approximation sign is taken to mean that the value is correct to the
six significant figures printed, that is, the mantissa `2.53687` (resp. `2.33179`) is within
`5 * 10^-6` of the true mantissa. A stricter reading, that the printed digits are truncated, would
give a different statement and is not formalized here.

Proof method. The book leaves the small values to the reader. Here they are obtained from a
counting formula that is proved in this file: a repetition-free list of length `k` over `Fin n` is
the same thing as an injection `Fin k ↪ Fin n`, and there are `n.descFactorial k` of those, so
`n*` is the sum of `n.descFactorial k` over `k ≤ n`. That sum is a computation with natural
numbers at each numeral, and the exact values at `100` and `256` are checked by kernel evaluation
of the same sum; the approximations then follow from those exact values by rational arithmetic.
-/

namespace Halbeisen

open Finset

/-- The repetition-free lists over `Fin n`, indexed by the injections from an initial segment
`Fin k` of the naturals into `Fin n`, with `k ≤ n` recorded in the index. -/
private abbrev EmbSigma (n : ℕ) : Type := Σ k : Fin (n + 1), (Fin k.val ↪ Fin n)

/-- Map an index to the list of values of its injection. -/
private def embSigmaToList {n : ℕ} (x : EmbSigma n) : {l : List (Fin n) // l.Nodup} :=
  ⟨List.ofFn (fun i => x.2 i), List.nodup_ofFn.2 x.2.injective⟩

/-- The map `embSigmaToList` is a bijection, so the repetition-free lists are counted by the
indexed injections. -/
private theorem card_nodup_lists_eq_card_embSigma (n : ℕ) :
    Nat.card {l : List (Fin n) // l.Nodup} = Nat.card (EmbSigma n) := by
  refine (Nat.card_congr (Equiv.ofBijective embSigmaToList ⟨?_, ?_⟩)).symm
  · rintro ⟨k₁, e₁⟩ ⟨k₂, e₂⟩ h
    have hlen : (List.ofFn (fun i => e₁ i)).length = (List.ofFn (fun i => e₂ i)).length :=
      congrArg (fun l : {l : List (Fin n) // l.Nodup} => l.1.length) h
    have hk : k₁ = k₂ := Fin.ext (by simpa using hlen)
    subst hk
    have h1 : List.ofFn (fun i => e₁ i) = List.ofFn (fun i => e₂ i) := congrArg Subtype.val h
    have h2 : (fun i => e₁ i) = (fun i => e₂ i) := List.ofFn_injective h1
    have h3 : e₁ = e₂ := Function.Embedding.ext (fun i => congrFun h2 i)
    subst h3
    rfl
  · rintro ⟨l, hl⟩
    have hlen : l.length ≤ n := by
      have := hl.length_le_card
      simpa using this
    exact ⟨⟨⟨l.length, Nat.lt_succ_of_le hlen⟩, ⟨fun i => l.get i, List.nodup_iff_injective_get.1 hl⟩⟩,
      Subtype.ext (List.ofFn_get l)⟩

/-- The count `n*` is the sum of the falling factorials `n (n-1) ⋯ (n-k+1)` over `k ≤ n`. -/
private theorem nStar_eq_sum_descFactorial_S_n_star_small_values (n : ℕ) :
    nStar n = ∑ k ∈ range (n + 1), n.descFactorial k := by
  unfold nStar
  rw [card_nodup_lists_eq_card_embSigma, Nat.card_eq_fintype_card, Fintype.card_sigma]
  simp only [Fintype.card_embedding_eq, Fintype.card_fin]
  exact Fin.sum_univ_eq_sum_range (fun k => n.descFactorial k) (n + 1)

/-- Halbeisen 5.S.n_star_small_values. The value `0*` is `1`. -/
theorem nStar_value_zero : nStar 0 = 1 := by
  rw [nStar_eq_sum_descFactorial_S_n_star_small_values]
  simp

/-- Halbeisen 5.S.n_star_small_values. The value `1*` is `2`. -/
theorem nStar_value_one : nStar 1 = 2 := by
  rw [nStar_eq_sum_descFactorial_S_n_star_small_values]
  simp [Finset.sum_range_succ]

/-- Halbeisen 5.S.n_star_small_values. The value `2*` is `5`. -/
theorem nStar_value_two : nStar 2 = 5 := by
  rw [nStar_eq_sum_descFactorial_S_n_star_small_values]
  simp [Finset.sum_range_succ]

/-- Halbeisen 5.S.n_star_small_values. The value `3*` is `16`. -/
theorem nStar_value_three : nStar 3 = 16 := by
  rw [nStar_eq_sum_descFactorial_S_n_star_small_values]
  simp [Finset.sum_range_succ]

/-- Halbeisen 5.S.n_star_small_values. The value `4*` is `65`. -/
theorem nStar_value_four : nStar 4 = 65 := by
  rw [nStar_eq_sum_descFactorial_S_n_star_small_values]
  simp [Finset.sum_range_succ]

/-- The exact value of `100*`, obtained from the counting formula by kernel evaluation. -/
private theorem nStar_hundred_exact :
    nStar 100 = 253686955560127297415270748212280220445147578566298142232775185987449253908386446518940485425152049793267407732328003493609513499849694176709764490323163992001 := by
  rw [nStar_eq_sum_descFactorial_S_n_star_small_values]
  decide +kernel

/-- The exact value of `256*`, obtained from the counting formula by kernel evaluation. -/
private theorem nStar_two_hundred_fifty_six_exact :
    nStar 256 = 2331790470843612819133684096035810590071842238162401525283660965771173806393532385687179646070527149847551855026814388294772741114250710244653786339514841785720572738766330995066470237703023428384406209175792207133687889558267187072210499302586079355663394762174497419804665116156959081622683064949998614449453994728844661027173130511421741150635849676264679053333304179766766248993943738940638327188693712039744871163006032240468294857474844963839392731674554723521568228045464060405899532209024691848723457 := by
  rw [nStar_eq_sum_descFactorial_S_n_star_small_values]
  decide +kernel

/-- Halbeisen 5.S.n_star_small_values. The value `100*` is approximately `2.53687 * 10^158`,
correct to the six significant figures printed (reading choice, see the module docstring). -/
theorem nStar_value_hundred_approx :
    |((nStar 100 : ℝ) / (10 : ℝ) ^ 158) - 2.53687| ≤ 5 / (10 : ℝ) ^ 6 := by
  rw [nStar_hundred_exact, abs_le]
  constructor <;> norm_num

/-- Halbeisen 5.S.n_star_small_values. The value `256*` is approximately `2.33179 * 10^507`,
correct to the six significant figures printed (reading choice, see the module docstring). -/
theorem nStar_value_two_hundred_fifty_six_approx :
    |((nStar 256 : ℝ) / (10 : ℝ) ^ 507) - 2.33179| ≤ 5 / (10 : ℝ) ^ 6 := by
  rw [nStar_two_hundred_fifty_six_exact, abs_le, show (10 : ℝ) ^ 507 = (10 ^ 3) ^ 169 by rw [← pow_mul]]
  constructor <;> norm_num

end Halbeisen

end S_n_star_small_values

section S_n_star_periodic_mod_q

/-!
## Halbeisen 5.S.n_star_periodic_mod_q: the numbers n* are periodic modulo q

The item is a remark in the main text about the numbers `n*`. For a positive integer `q` and every natural number `n`,
the numbers `n*` and `(n + q)*` are congruent modulo `q`. In particular, if `q` divides `n*`, then `q` divides `(n + q)*`.
The glossary's `nStar : ℕ → ℕ` is the counting function of `n*`, so each claim is stated about `nStar` with `q` a positive
natural number (the book's hypothesis `q > 0`). The two claims are stated as two theorems; the second is the
"in particular" clause. No degenerate-case hypothesis is added.

The proof rests on a recurrence. Splitting a repetition-free list over an `(n + 1)`-element set by its first entry
gives `(n + 1)* = 1 + (n + 1) · n*`: the empty list, or a first entry (`n + 1` choices) followed by a repetition-free
list over the remaining `n` elements. Reducing this recurrence modulo `q` gives `q* ≡ 1`, and an induction on `n`
then transports the congruence from `0` to every shift by `q`. The second claim follows from the first.
-/

namespace Halbeisen

/-! ### Repetition-free lists and the first-entry splitting -/

/-- The cardinality of the repetition-free lists over a finite type is unchanged by a bijection of the type. -/
private theorem card_nodup_congr {α β : Type} [Fintype α] [Fintype β] (e : α ≃ β) :
    Fintype.card {l : List α // l.Nodup} = Fintype.card {l : List β // l.Nodup} := by
  refine Fintype.card_congr
    { toFun := fun l => ⟨l.1.map e, l.2.map e.injective⟩
      invFun := fun l => ⟨l.1.map e.symm, l.2.map e.symm.injective⟩
      left_inv := fun l => Subtype.ext (by simp [List.map_map])
      right_inv := fun l => Subtype.ext (by simp [List.map_map]) }

/-- The elements of a list over `α` different from `a`, as elements of `{x // x ≠ a}`. -/
private def pmapSub {α : Type} {a : α} (t : List α) (H : ∀ x ∈ t, x ≠ a) : List {x : α // x ≠ a} :=
  t.pmap (fun x (hx : x ≠ a) => (⟨x, hx⟩ : {y : α // y ≠ a})) H

/-- A repetition-free list stays repetition-free after `pmapSub`. -/
private theorem nodup_pmapSub {α : Type} {a : α} (t : List α) (H : ∀ x ∈ t, x ≠ a) (ht : t.Nodup) :
    (pmapSub t H).Nodup :=
  List.Nodup.pmap (fun _ _ _ _ hab => congrArg Subtype.val hab) ht

/-- Splitting a repetition-free list by its first entry `a`: the empty list, or `a` together with a
repetition-free list over the elements different from `a`. -/
private def nodupSplit {α : Type} [DecidableEq α] :
    {l : List α // l.Nodup} → Option (Σ a : α, {l : List {x : α // x ≠ a} // l.Nodup})
  | ⟨[], _⟩ => none
  | ⟨a :: t, h⟩ =>
    some ⟨a, ⟨pmapSub t (fun _ hx hxa => (List.nodup_cons.mp h).1 (hxa ▸ hx)),
      nodup_pmapSub t _ (List.nodup_cons.mp h).2⟩⟩

/-- The inverse of `nodupSplit`: prepend the first entry to the tail. -/
private def nodupJoin {α : Type} :
    Option (Σ a : α, {l : List {x : α // x ≠ a} // l.Nodup}) → {l : List α // l.Nodup}
  | none => ⟨[], List.nodup_nil⟩
  | some ⟨a, t⟩ =>
    ⟨a :: t.1.map Subtype.val, List.nodup_cons.mpr
      ⟨fun hmem => by
        obtain ⟨x, _, hx⟩ := List.mem_map.mp hmem
        exact x.2 hx,
       t.2.map Subtype.val_injective⟩⟩

/-- Taking the elements of `pmapSub t H` back to `α` recovers `t`. -/
private theorem map_val_pmapSub {α : Type} {a : α} :
    ∀ (t : List α) (H : ∀ x ∈ t, x ≠ a), (pmapSub t H).map Subtype.val = t
  | [], _ => rfl
  | x :: t, H => by
    have ih := map_val_pmapSub t (fun y hy => H y (List.mem_cons_of_mem _ hy))
    simp only [pmapSub, List.pmap, List.map_cons] at ih ⊢
    rw [ih]

/-- Taking the elements of `s` back to `pmapSub` recovers `s`. -/
private theorem pmapSub_map_val {α : Type} {a : α} :
    ∀ (s : List {x : α // x ≠ a}) (H : ∀ x ∈ s.map Subtype.val, x ≠ a),
      pmapSub (s.map Subtype.val) H = s
  | [], _ => rfl
  | x :: s, H => by
    have ih := pmapSub_map_val s (fun y hy => H y (List.mem_cons_of_mem _ hy))
    simp only [pmapSub, List.map_cons, List.pmap] at ih ⊢
    rw [ih]

private def nodupEquiv_S_n_star_periodic_mod_q {α : Type} [DecidableEq α] :
    {l : List α // l.Nodup} ≃ Option (Σ a : α, {l : List {x : α // x ≠ a} // l.Nodup}) where
  toFun := nodupSplit
  invFun := nodupJoin
  left_inv := by
    rintro ⟨_ | ⟨a, t⟩, h⟩
    · rfl
    · simp only [nodupSplit, nodupJoin, map_val_pmapSub]
  right_inv := by
    rintro (_ | ⟨a, t, ht⟩)
    · rfl
    · simp only [nodupSplit, nodupJoin, pmapSub_map_val]

/-- The cardinality of repetition-free lists over `α`: the empty list, or a first entry `a` followed by
a repetition-free list over the other elements. -/
private theorem card_nodup_split {α : Type} [Fintype α] [DecidableEq α] :
    Fintype.card {l : List α // l.Nodup} =
      1 + ∑ a : α, Fintype.card {l : List {x : α // x ≠ a} // l.Nodup} := by
  rw [Fintype.card_congr nodupEquiv_S_n_star_periodic_mod_q, Fintype.card_option, Fintype.card_sigma]
  omega

/-- The recurrence for the number of repetition-free lists over `Fin (n + 1)`. -/
private theorem card_nodup_fin_succ (n : ℕ) :
    Fintype.card {l : List (Fin (n + 1)) // l.Nodup} =
      1 + (n + 1) * Fintype.card {l : List (Fin n) // l.Nodup} := by
  rw [card_nodup_split]
  congr 1
  have h : ∀ a : Fin (n + 1),
      Fintype.card {l : List {x : Fin (n + 1) // x ≠ a} // l.Nodup} =
        Fintype.card {l : List (Fin n) // l.Nodup} := by
    intro a
    have hcard : Fintype.card {x : Fin (n + 1) // x ≠ a} = n := by
      simp [Fintype.card_subtype_compl]
    exact card_nodup_congr (Fintype.equivFinOfCardEq hcard)
  simp only [h, Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul]

/-- The number `n*` as the cardinality of repetition-free lists over `Fin n`. -/
private theorem nStar_eq_card (n : ℕ) :
    nStar n = Fintype.card {l : List (Fin n) // l.Nodup} := by
  rw [nStar, Nat.card_eq_fintype_card]

/-- The recurrence `(n + 1)* = 1 + (n + 1) · n*`. -/
private theorem nStar_succ (n : ℕ) : nStar (n + 1) = 1 + (n + 1) * nStar n := by
  rw [nStar_eq_card, nStar_eq_card]
  exact card_nodup_fin_succ n

/-- The base value `0* = 1`: the only repetition-free list over the empty type is the empty list. -/
private theorem nStar_zero_S_n_star_periodic_mod_q : nStar 0 = 1 := by
  rw [nStar_eq_card]
  refine Fintype.card_eq_one_iff.mpr ⟨⟨[], List.nodup_nil⟩, ?_⟩
  rintro ⟨l, _⟩
  apply Subtype.ext
  cases l with
  | nil => rfl
  | cons a _ => exact a.elim0

/-- Halbeisen 5.S.n_star_periodic_mod_q. For a positive integer `q` and every `n`, the numbers
`n*` and `(n + q)*` are congruent modulo `q`. -/
theorem nStar_modEq_nStar_add (q : ℕ) (hq : 0 < q) (n : ℕ) :
    Nat.ModEq q (nStar n) (nStar (n + q)) := by
  obtain ⟨m, rfl⟩ : ∃ m, q = m + 1 := ⟨q - 1, by omega⟩
  -- `(m + 1)* ≡ 1` modulo `m + 1`, by the recurrence.
  have hbase : nStar (m + 1) ≡ 1 [MOD m + 1] := by
    rw [nStar_succ]
    unfold Nat.ModEq
    simp [Nat.add_mul_mod_self_left]
  -- Shifting by `q` preserves the congruence, by induction on `n`.
  have key : ∀ k : ℕ, Nat.ModEq (m + 1) (nStar (k + (m + 1))) (nStar k) := by
    intro k
    induction k with
    | zero =>
      rw [zero_add, nStar_zero_S_n_star_periodic_mod_q]
      exact hbase
    | succ k ih =>
      have hc : k + (m + 1) + 1 ≡ k + 1 [MOD m + 1] := by
        rw [show k + (m + 1) + 1 = (k + 1) + (m + 1) by ring]
        exact Nat.add_modEq_right
      have hstep : nStar (k + 1 + (m + 1)) = nStar (k + (m + 1) + 1) := by
        congr 1
        ring
      rw [hstep, nStar_succ, nStar_succ]
      exact (hc.mul ih).add_left 1
  exact (key n).symm

/-- Halbeisen 5.S.n_star_periodic_mod_q (the "in particular" clause). For a positive integer `q`
and every `n`, if `q` divides `n*`, then `q` divides `(n + q)*`. -/
theorem dvd_nStar_add_of_dvd_nStar (q : ℕ) (hq : 0 < q) (n : ℕ) (h : q ∣ nStar n) :
    q ∣ nStar (n + q) := by
  have h1 := nStar_modEq_nStar_add q hq n
  exact Nat.modEq_zero_iff_dvd.mp (h1.symm.trans (Nat.modEq_zero_iff_dvd.mpr h))

end Halbeisen

end S_n_star_periodic_mod_q

section I5_25

/-!
## Halbeisen 5.25: the injective sequence count of a cardinal is never its power

For every cardinal `𝔪` with `2 ≤ 𝔪`, the cardinal `seq^{1-1}(𝔪)` of repetition-free finite sequences
over a set of size `𝔪` differs from `2 ^ 𝔪`. The statement is about arbitrary cardinals `Cardinal.{u}`,
with `injSeqCard` and cardinal exponentiation as in the glossary and Mathlib. The hypothesis `2 ≤ 𝔪` is
the book's own; no degenerate-case hypothesis is added.

The proof splits on whether `𝔪` is finite. For a finite `𝔪 = n` (with `n ≥ 2`), `seq^{1-1}(n)` is the
natural number `n*`, and `n* ≠ 2^n` because the repetition-free lists over an `n`-element set already
number more than `2^n` (the sorted lists of subsets, together with one unsorted list). For an infinite
`𝔪`, the repetition-free lists form a set of size at most that of all finite lists, which has size `𝔪`,
and Cantor's theorem gives `𝔪 < 2 ^ 𝔪`.

This route uses the cardinal arithmetic that Mathlib provides under the Axiom of Choice; it does not
follow the book's ZF-only argument through its Lemmas 5.22 and 5.24, which is not formalised here. The
statement uses no Cited or Unproved proposition as a hypothesis.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.25 (finite part, helper). For `n ≥ 2`, the count `n*` is at least `2^n + 1`: the
sorted lists of the subsets of `Fin n` give `2^n` distinct repetition-free lists, and the list `[1, 0]`
is repetition-free but not sorted. -/
private theorem two_pow_add_one_le_nStar {n : ℕ} (hn : 2 ≤ n) : 2 ^ n + 1 ≤ nStar n := by
  have h0 : 0 < n := by omega
  have h1 : 1 < n := by omega
  let a : Fin n := ⟨0, h0⟩
  let b : Fin n := ⟨1, h1⟩
  have hbn : [b, a].Nodup := by
    simp [a, b, Fin.ext_iff]
  let f : Option (Finset (Fin n)) → {l : List (Fin n) // l.Nodup} := fun o =>
    match o with
    | none => ⟨[b, a], hbn⟩
    | some s => ⟨s.sort (· ≤ ·), Finset.sort_nodup _ _⟩
  have hf : Function.Injective f := by
    intro o p hop
    have hval := congrArg Subtype.val hop
    cases o with
    | none =>
      cases p with
      | none => rfl
      | some t =>
        exfalso
        have hs := Finset.pairwise_sort t (· ≤ ·)
        change [b, a] = t.sort (· ≤ ·) at hval
        rw [← hval] at hs
        have hba : b ≤ a := (List.pairwise_cons.1 hs).1 a (by simp)
        have h10 : (1 : ℕ) ≤ 0 := hba
        omega
    | some s =>
      cases p with
      | none =>
        exfalso
        have hs := Finset.pairwise_sort s (· ≤ ·)
        change s.sort (· ≤ ·) = [b, a] at hval
        rw [hval] at hs
        have hba : b ≤ a := (List.pairwise_cons.1 hs).1 a (by simp)
        have h10 : (1 : ℕ) ≤ 0 := hba
        omega
      | some t =>
        congr 1
        change s.sort (· ≤ ·) = t.sort (· ≤ ·) at hval
        have := congrArg List.toFinset hval
        simpa using this
  have hcard := Nat.card_le_card_of_injective f hf
  have hcard' : Nat.card (Option (Finset (Fin n))) = 2 ^ n + 1 := by
    simp [Nat.card_eq_fintype_card, Fintype.card_option, Fintype.card_finset]
  rw [hcard'] at hcard
  exact hcard

/-- Halbeisen 5.25 (finite part, helper). For `n ≥ 2`, `n* ≠ 2^n`. -/
private theorem nStar_ne_two_pow {n : ℕ} (hn : 2 ≤ n) : nStar n ≠ 2 ^ n := by
  have := two_pow_add_one_le_nStar hn
  omega

/-- Halbeisen 5.25 (finite part, helper). For `n ∈ ω`, the cardinal `seq^{1-1}(n)` is the natural
number `n*`, viewed in `Cardinal.{u}`. The cardinal is computed on the representative `ULift (Fin n)`,
which carries the same repetition-free lists as `Fin n`. -/
private theorem injSeqCard_natCast (n : ℕ) :
    injSeqCard.{u} (n : Cardinal.{u}) = (nStar n : Cardinal.{u}) := by
  have hn : (n : Cardinal.{u}) = Cardinal.mk (ULift.{u} (Fin n)) := by
    rw [Cardinal.mk_uLift, Cardinal.mk_fin, Cardinal.lift_natCast]
  let e : {l : List (ULift.{u} (Fin n)) // l.Nodup} ≃ {l : List (Fin n) // l.Nodup} :=
    Equiv.subtypeEquiv (Equiv.listEquivOfEquiv Equiv.ulift)
      (fun l => (List.nodup_map_iff Equiv.ulift.injective).symm)
  have hmk : Cardinal.mk {l : List (ULift.{u} (Fin n)) // l.Nodup} =
      Cardinal.mk (ULift.{u} {l : List (Fin n) // l.Nodup}) :=
    Cardinal.mk_congr (e.trans Equiv.ulift.symm)
  rw [hn, injSeqCard_mk, hmk, Cardinal.mk_uLift, ← natCast_nStar, Cardinal.lift_natCast]

/-- Halbeisen 5.25. For every cardinal `𝔪` at least `2`, the cardinal `seq^{1-1}(𝔪)` is not equal
to `2 ^ 𝔪`. -/
theorem injSeqCard_ne_two_pow {m : Cardinal.{u}} (hm : 2 ≤ m) : injSeqCard m ≠ 2 ^ m := by
  by_cases hfin : m < Cardinal.aleph0
  · obtain ⟨n, rfl⟩ := Cardinal.lt_aleph0.1 hfin
    have hn : 2 ≤ n := by exact_mod_cast hm
    have key : (2 : Cardinal.{u}) ^ (n : Cardinal.{u}) = ((2 ^ n : ℕ) : Cardinal.{u}) := by
      norm_cast
    rw [injSeqCard_natCast, key]
    intro h
    exact nStar_ne_two_pow hn (by exact_mod_cast h)
  · rw [not_lt] at hfin
    have hle : injSeqCard m ≤ m := by
      unfold injSeqCard
      calc Cardinal.mk {l : List m.out // l.Nodup}
          ≤ Cardinal.mk (List m.out) := Cardinal.mk_subtype_le _
        _ ≤ max Cardinal.aleph0 (Cardinal.mk m.out) := Cardinal.mk_list_le_max _
        _ = m := by rw [Cardinal.mk_out, max_eq_right hfin]
    exact ne_of_lt (lt_of_le_of_lt hle (Cardinal.cantor m))

end Halbeisen

end I5_25

section S_dedekind_finite_note

/-!
## Halbeisen 5.S.dedekind_finite_note: D-finite and transfinite sets

This note relates Dedekind's notion of an infinite set to the chapter's notions of a D-finite set and
a transfinite set. Dedekind calls a set infinite when it is similar (in bijection) to a proper subset of
itself, and finite otherwise. The note states that these match the chapter's transfinite and D-finite
sets. Both correspondences are stated: a set is Dedekind-infinite exactly when it is transfinite, and
it is not Dedekind-infinite exactly when it is D-finite.

The local notion `IsDedekindInfiniteSet` is Dedekind's definition, written with the glossary's
`IsTransfiniteSet` and `IsDFiniteSet` on the other side. Under the ambient choice of Lean the D-finite
side reduces to finiteness (see the glossary's `isDFiniteSet_iff`); the statement is still the book's
claim, and it is not a claim that a D-finite set can be infinite.

Not formalized, as deferred parts of the item: Dedekind's footnote on the history of his definition
(class NO_FORMAL_CONTENT), and the pointer to Fraenkel for historical background (class
NO_FORMAL_CONTENT).

Degenerate-case hypotheses: none are needed; both statements hold for every set as written.
-/

namespace Halbeisen

universe u

-- LOCAL DEF

/-- Halbeisen 5.S.dedekind_finite_note (local). Dedekind's notion: a set `A` is infinite in the sense
of Dedekind when some proper subset `B ⊂ A` is similar to `A`, that is, there is a bijection between
them. -/
def IsDedekindInfiniteSet {α : Type u} (A : Set α) : Prop :=
  ∃ B : Set α, B ⊂ A ∧ Nonempty (↥A ≃ ↥B)

/-- Halbeisen 5.S.dedekind_finite_note. A set is similar to a proper subset of itself exactly when it
is transfinite, that is, Dedekind-infinite sets are the transfinite sets. variant: `IsDedekindInfiniteSet`
is local to this file; `IsTransfiniteSet` is the glossary's notion. -/
theorem dedekind_infinite_iff_transfinite {α : Type u} (A : Set α) :
    IsDedekindInfiniteSet A ↔ IsTransfiniteSet A := by
  classical
  rw [isTransfiniteSet_iff_not_finite]
  constructor
  · -- A proper subset of a finite set has strictly fewer elements, so it cannot be similar to it.
    rintro ⟨B, hBA, ⟨e⟩⟩ hfin
    have hcard := Set.ncard_lt_ncard hBA hfin
    rw [← Nat.card_coe_set_eq, ← Nat.card_coe_set_eq, Nat.card_congr e] at hcard
    exact lt_irrefl _ hcard
  · -- An infinite set loses one point to become a proper subset of the same cardinality.
    intro hinf
    have hinf' : A.Infinite := hinf
    obtain ⟨a, ha⟩ : A.Nonempty := hinf'.nonempty
    have hBinf : (A \ {a}).Infinite := hinf'.sdiff (Set.finite_singleton a)
    refine ⟨A \ {a}, ⟨Set.sdiff_subset, fun h => (h ha).2 rfl⟩, ?_⟩
    have hIns : insert a (A \ {a}) = A := by
      rw [Set.insert_sdiff_singleton, Set.insert_eq_of_mem ha]
    have hna : a ∉ A \ {a} := fun h => h.2 rfl
    have hinfB : Infinite (↥(A \ {a} : Set α)) := Set.infinite_coe_iff.2 hBinf
    have hmk : Cardinal.mk A = Cardinal.mk (↥(A \ {a} : Set α)) := by
      have h1 : Cardinal.mk A = Cardinal.mk (↥(insert a (A \ {a}) : Set α)) := by rw [hIns]
      rw [h1]
      have h2 : Cardinal.mk (↥(insert a (A \ {a}) : Set α)) =
          Cardinal.mk (Option (↥(A \ {a} : Set α))) :=
        Cardinal.mk_congr ((Equiv.Set.insert hna).trans (Equiv.optionEquivSumPUnit _).symm)
      rw [h2, Cardinal.mk_option]
      exact Cardinal.add_one_eq (Cardinal.aleph0_le_mk _)
    exact Cardinal.eq.1 hmk

/-- Halbeisen 5.S.dedekind_finite_note. A set is not similar to a proper subset of itself exactly when
it is D-finite, so Dedekind's finite sets are the D-finite sets. variant: `IsDedekindInfiniteSet` is
local to this file; `IsDFiniteSet` is the glossary's notion. -/
theorem dedekind_finite_iff_isDFiniteSet {α : Type u} (A : Set α) :
    ¬ IsDedekindInfiniteSet A ↔ IsDFiniteSet A := by
  rw [dedekind_infinite_iff_transfinite]
  exact Iff.rfl

end Halbeisen

end S_dedekind_finite_note

section RR012

/-!
## Halbeisen, Related Result 12: finiteness in the sense of von Neumann

The related result recalls a definition of finiteness that does not mention the natural numbers, due to von
Neumann: a set is finite when no nonempty family of its subsets has the property that each member is matched
with a member of strictly larger cardinality. The Lean rendering is `Halbeisen.vonNeumannFinite`, a local notion
of this item, which quantifies over `Set (Set E)` and compares cardinalities with `Cardinal.mk`. The item makes
three claims: a set is infinite in this sense exactly when it has an `n`-element subset for every natural number
`n`; a set is finite in this sense exactly when it is in bijection with some natural number; and the power set of
a finite set is finite. The remaining remarks of the item (pointers to the literature and a historical comment on
von Neumann's method) have no formal content and are not stated.

The claims are about arbitrary types, so they are universe-polymorphic. The bijection with a natural number is
taken with `ULift.{u} (Fin n)`, which lives in the universe of the set. "Infinite" is read as the negation of the
finiteness notion, the only reading the item supports.
-/

namespace Halbeisen

universe u

-- LOCAL DEF
/-- Halbeisen, Related Result 12 (local notion, von Neumann finiteness). A type `E` is von Neumann finite when
there is no nonempty family `K` of subsets of `E` such that each member of `K` has a member of `K` of strictly
larger cardinality. -/
def vonNeumannFinite (E : Type u) : Prop :=
  ¬ ∃ K : Set (Set E), K.Nonempty ∧ ∀ x ∈ K, ∃ y ∈ K, Cardinal.mk x < Cardinal.mk y

/-- Halbeisen, Related Result 12. A set is infinite in von Neumann's sense (not finite in that sense) exactly
when, for every natural number `n`, it has a subset with exactly `n` elements. -/
def RelatedResult.infinite_iff_subsets_of_every_size : Prop :=
  ∀ I : Type u, ¬ vonNeumannFinite I ↔ ∀ n : ℕ, ∃ s : Set I, Cardinal.mk s = (n : Cardinal.{u})

/-- Halbeisen, Related Result 12. A set is finite in von Neumann's sense exactly when there is a bijection between
it and some natural number `n`, the natural number being viewed in the universe of the set via `ULift`. -/
def RelatedResult.finite_iff_bijection_with_natural : Prop :=
  ∀ E : Type u, vonNeumannFinite E ↔ ∃ n : ℕ, Nonempty (E ≃ ULift.{u} (Fin n))

/-- Halbeisen, Related Result 12. The power set of a von Neumann finite set is von Neumann finite. -/
def RelatedResult.powerset_of_finite_is_finite : Prop :=
  ∀ E : Type u, vonNeumannFinite E → vonNeumannFinite (Set E)

end Halbeisen

end RR012

section RR014

/-!
## Halbeisen, Related Result 14: Goodstein sequences

The Related Result introduces hereditary base `n` representations and Goodstein sequences, and records Goodstein's
theorem: every Goodstein sequence reaches zero. Natural numbers are Lean's `ℕ`. The hereditary base `b` representation
of `m` is rendered by the recursive function `hereditaryBump b c m`, which rewrites each base-`b` digit of `m`, and
recursively each exponent, using base `c` instead; with `c = b + 1` this is the book's replacement of `n` by `n + 1`.
The Goodstein step `goodsteinStep n m` subtracts one from that value, and `goodsteinSeq m k` is the sequence
`m₀, m₁, …` with `m₀ = m` and `m_{k+1} = G_{k+2}(m_k)`. The book's convention `G_n(0) = 0` holds automatically,
since the bump of `0` is `0`. The theorem is stated for every `m : ℕ`; the book's positive integers are a subset of
this, and `m = 0` is trivial.

The worked examples about `m = 265` are stated about the named objects: the hereditary base `2` representation,
the first Goodstein steps `265₁, …, 265₆`, and the ordinal `α₃(265)`, which replaces each base-`5` digit by `ω`
(`omegaBump`). The book's route to the theorem, left to the reader, is that the ordinals `α_k(m)` obtained in
this way from `m_k` in base `k + 2` strictly decrease while the sequence is non-zero; this claim is stated as a
Prop at the end of the file. The remark that Goodstein's theorem is not provable in Peano
Arithmetic is a metamathematical claim about provability and is not formalised here.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 14 (auxiliary). The value obtained from the hereditary base `b` representation of `m`
by replacing the base `b` with `c`, both in the digits of `m` and recursively in the exponents. The sum runs over the
digit positions `i < m`; for `b ≥ 2` positions `i ≥ m` carry no digit, and the recursive call is on `i < m`. -/
-- LOCAL DEF
def hereditaryBump (b c : ℕ) (m : ℕ) : ℕ :=
  ∑ i : Fin m, ((m / b ^ (i : ℕ)) % b) * c ^ hereditaryBump b c (i : ℕ)
termination_by m
decreasing_by simp_wf

/-- Halbeisen, Related Result 14 (auxiliary). The Goodstein step `G_n` applied to `m`: replace `n` by `n + 1` in the
hereditary base `n` representation of `m` and subtract one. For `m = 0` this gives `0`. -/
-- LOCAL DEF
def goodsteinStep (n m : ℕ) : ℕ :=
  hereditaryBump n (n + 1) m - 1

/-- Halbeisen, Related Result 14 (auxiliary). The Goodstein sequence `m₀, m₁, …` for `m`: `m₀ = m` and
`m_{k+1} = G_{k+2}(m_k)`, so the first step uses base `2`. -/
-- LOCAL DEF
def goodsteinSeq (m : ℕ) : ℕ → ℕ
  | 0 => m
  | k + 1 => goodsteinStep (k + 2) (goodsteinSeq m k)

/-- Halbeisen, Related Result 14. Goodstein's theorem: for every natural number `m`, some term of the Goodstein
sequence for `m` is zero. -/
def RelatedResult.goodstein_sequence_eventually_zero : Prop :=
  ∀ m : ℕ, ∃ k : ℕ, goodsteinSeq m k = 0

/-- Halbeisen, Related Result 14 (auxiliary). The ordinal obtained from the hereditary base `b` representation of `m`
by replacing each base `b` with `ω`, both in the digits of `m` and recursively in the exponents. The terms are
summed with the highest exponent first, as in Cantor normal form. -/
-- LOCAL DEF
noncomputable def omegaBump (b m : ℕ) : Ordinal.{0} :=
  ((List.ofFn fun i : Fin m =>
    Ordinal.omega0.{0} ^ omegaBump b (i : ℕ) * (((m / b ^ (i : ℕ)) % b : ℕ) : Ordinal.{0})).reverse).sum
termination_by m
decreasing_by simp_wf

/-! ### Computing the hereditary base representations -/

private lemma lt_pow_succ_of_digit {b d e r : ℕ} (hd : d < b) (hr : r < b ^ e) :
    b ^ e * d + r < b ^ (e + 1) := by
  rw [pow_succ]
  calc b ^ e * d + r < b ^ e * d + b ^ e := by omega
    _ = b ^ e * (d + 1) := by ring
    _ ≤ b ^ e * b := Nat.mul_le_mul_left _ hd

private lemma digit_top {b d e r : ℕ} (hd : d < b) (hr : r < b ^ e) :
    (b ^ e * d + r) / b ^ e % b = d := by
  have hpos : 0 < b ^ e := by
    rcases Nat.eq_zero_or_pos (b ^ e) with h | h
    · omega
    · exact h
  rw [Nat.mul_add_div hpos, Nat.div_eq_of_lt hr, add_zero, Nat.mod_eq_of_lt hd]

private lemma digit_low {b d e r i : ℕ} (hb : 1 < b) (hi : i < e) :
    (b ^ e * d + r) / b ^ i % b = r / b ^ i % b := by
  have hpos : 0 < b ^ i := pow_pos (by omega) i
  have he : b ^ e * d = b ^ i * (b * (b ^ (e - i - 1) * d)) := by
    rw [← mul_assoc, ← mul_assoc, ← pow_succ, ← pow_add]
    congr 2
    omega
  rw [he, Nat.mul_add_div hpos, Nat.mul_add_mod]

private lemma digit_high {b x i : ℕ} (hx : x < b ^ i) : x / b ^ i % b = 0 := by
  simp [Nat.div_eq_of_lt hx]

private lemma hereditaryBump_eq_sum_range {b : ℕ} (hb : 1 < b) (c : ℕ) {x N : ℕ}
    (hx : x < b ^ N) :
    hereditaryBump b c x = ∑ i ∈ Finset.range N, (x / b ^ i % b) * c ^ hereditaryBump b c i := by
  have key : ∀ M K, M ≤ K → x < b ^ M →
      ∑ i ∈ Finset.range M, (x / b ^ i % b) * c ^ hereditaryBump b c i =
        ∑ i ∈ Finset.range K, (x / b ^ i % b) * c ^ hereditaryBump b c i := by
    intro M K hMK hM
    refine Finset.sum_subset (Finset.range_mono hMK) fun i _ hi => ?_
    have : x < b ^ i :=
      hM.trans_le (Nat.pow_le_pow_right (by omega) (by simpa using hi))
    rw [digit_high this, zero_mul]
  rw [hereditaryBump, Fin.sum_univ_eq_sum_range (fun i => (x / b ^ i % b) * c ^ hereditaryBump b c i),
    key x (x + N) (by omega) (Nat.lt_pow_self hb), ← key N (x + N) (by omega) hx]

private lemma hereditaryBump_zero (b c : ℕ) : hereditaryBump b c 0 = 0 := by
  rw [hereditaryBump]
  simp

/-- One step of the hereditary representation: peel off the leading digit. -/
private lemma hereditaryBump_pow_mul_add {b : ℕ} (hb : 1 < b) (c : ℕ) {d e r : ℕ} (hd : d < b)
    (hr : r < b ^ e) :
    hereditaryBump b c (b ^ e * d + r) = c ^ hereditaryBump b c e * d + hereditaryBump b c r := by
  rw [hereditaryBump_eq_sum_range hb c (lt_pow_succ_of_digit hd hr),
    hereditaryBump_eq_sum_range hb c hr, Finset.sum_range_succ, digit_top hd hr, add_comm, mul_comm d]
  congr 1
  refine Finset.sum_congr rfl fun i hi => ?_
  rw [digit_low hb (Finset.mem_range.1 hi)]

private lemma hereditaryBump_digit {b : ℕ} (hb : 1 < b) (c : ℕ) {d : ℕ} (hd : d < b) :
    hereditaryBump b c d = d := by
  have := hereditaryBump_pow_mul_add hb c hd (e := 0) (r := 0) (by simp)
  simpa [hereditaryBump_zero] using this

private lemma hereditaryBump_pow_add {b : ℕ} (hb : 1 < b) (c : ℕ) {e r : ℕ} (hr : r < b ^ e) :
    hereditaryBump b c (b ^ e + r) = c ^ hereditaryBump b c e + hereditaryBump b c r := by
  simpa using hereditaryBump_pow_mul_add hb c (d := 1) hb hr

private lemma hereditaryBump_pow {b : ℕ} (hb : 1 < b) (c e : ℕ) :
    hereditaryBump b c (b ^ e) = c ^ hereditaryBump b c e := by
  simpa [hereditaryBump_zero] using hereditaryBump_pow_add hb c (e := e) (r := 0) (by positivity)

private lemma hereditaryBump_pow_mul {b : ℕ} (hb : 1 < b) (c : ℕ) {d e : ℕ} (hd : d < b) :
    hereditaryBump b c (b ^ e * d) = c ^ hereditaryBump b c e * d := by
  simpa [hereditaryBump_zero] using
    hereditaryBump_pow_mul_add hb c (e := e) (r := 0) hd (by positivity)

private lemma hereditaryBump_mul_add {b : ℕ} (hb : 1 < b) (c : ℕ) {d r : ℕ} (hd : d < b)
    (hr : r < b) :
    hereditaryBump b c (b * d + r) = c * d + hereditaryBump b c r := by
  have := hereditaryBump_pow_mul_add hb c (e := 1) hd (by simpa using hr)
  simpa [hereditaryBump_digit hb c hb] using this

private lemma hereditaryBump_mul_digit {b : ℕ} (hb : 1 < b) (c : ℕ) {d : ℕ} (hd : d < b) :
    hereditaryBump b c (b * d) = c * d := by
  simpa [hereditaryBump_zero] using hereditaryBump_mul_add hb c (r := 0) hd (by omega)

private lemma hereditaryBump_self {b : ℕ} (hb : 1 < b) (c : ℕ) : hereditaryBump b c b = c := by
  simpa [hereditaryBump_digit hb c hb] using hereditaryBump_pow hb c 1

private lemma hereditaryBump_succ_self {b : ℕ} (hb : 1 < b) (c : ℕ) :
    hereditaryBump b c (b + 1) = c + 1 := by
  simpa [hereditaryBump_digit hb c hb] using hereditaryBump_mul_add hb c (d := 1) (r := 1) hb hb

private lemma hereditaryBump_tower {b : ℕ} (hb : 1 < b) (c : ℕ) :
    hereditaryBump b c (b ^ b ^ (b + 1)) = c ^ c ^ (c + 1) := by
  rw [hereditaryBump_pow hb, hereditaryBump_pow hb, hereditaryBump_succ_self hb]

private lemma goodsteinSeq_succ (m k n b c : ℕ) (hn : k + 1 = n) (hb : k + 2 = b) (hc : b + 1 = c) :
    goodsteinSeq m n = hereditaryBump b c (goodsteinSeq m k) - 1 := by
  subst hn hb hc
  rw [goodsteinSeq, goodsteinStep]

private lemma lt_pow_of_lt_pow {b e e' r : ℕ} (hb : 0 < b) (h : r < b ^ e') (he : e' ≤ e) :
    r < b ^ e :=
  h.trans_le (Nat.pow_le_pow_right hb he)

/-- The reversed sum `f (N - 1) + ⋯ + f 0` of ordinals. -/
private def revSum (f : ℕ → Ordinal.{0}) : ℕ → Ordinal.{0}
  | 0 => 0
  | n + 1 => f n + revSum f n

private lemma ofFn_reverse_sum (f : ℕ → Ordinal.{0}) (m : ℕ) :
    ((List.ofFn fun i : Fin m => f i).reverse).sum = revSum f m := by
  induction m with
  | zero => simp [revSum]
  | succ m ih =>
    rw [List.ofFn_succ', List.concat_eq_append, List.reverse_append, List.sum_append]
    simp [revSum, ih]

private lemma revSum_stable (f : ℕ → Ordinal.{0}) {M : ℕ} (hf : ∀ i, M ≤ i → f i = 0) :
    ∀ K, M ≤ K → revSum f K = revSum f M := by
  intro K hK
  induction K, hK using Nat.le_induction with
  | base => rfl
  | succ K hMK ih => rw [revSum, hf K hMK, zero_add, ih]

private lemma revSum_congr {f g : ℕ → Ordinal.{0}} {N : ℕ} (h : ∀ i < N, f i = g i) :
    revSum f N = revSum g N := by
  induction N with
  | zero => rfl
  | succ N ih => rw [revSum, revSum, h N (by omega), ih fun i hi => h i (by omega)]

private lemma omegaBump_eq_revSum {b : ℕ} (hb : 1 < b) {x N : ℕ} (hx : x < b ^ N) :
    omegaBump b x =
      revSum (fun i => Ordinal.omega0 ^ omegaBump b i * ((x / b ^ i % b : ℕ) : Ordinal.{0})) N := by
  have hz : ∀ M, x < b ^ M → ∀ i, M ≤ i →
      Ordinal.omega0 ^ omegaBump b i * ((x / b ^ i % b : ℕ) : Ordinal.{0}) = 0 := by
    intro M hM i hi
    rw [digit_high (hM.trans_le (Nat.pow_le_pow_right (by omega) hi))]
    simp
  rw [omegaBump, ofFn_reverse_sum (fun i => Ordinal.omega0 ^ omegaBump b i *
      ((x / b ^ i % b : ℕ) : Ordinal.{0})) x,
    ← revSum_stable _ (hz x (Nat.lt_pow_self hb)) (x + N) (by omega),
    revSum_stable _ (hz N hx) (x + N) (by omega)]

private lemma omegaBump_zero (b : ℕ) : omegaBump b 0 = 0 := by
  rw [omegaBump]
  simp

private lemma omegaBump_pow_mul_add {b : ℕ} (hb : 1 < b) {d e r : ℕ} (hd : d < b)
    (hr : r < b ^ e) :
    omegaBump b (b ^ e * d + r) =
      Ordinal.omega0 ^ omegaBump b e * (d : Ordinal.{0}) + omegaBump b r := by
  rw [omegaBump_eq_revSum hb (lt_pow_succ_of_digit hd hr), omegaBump_eq_revSum hb hr, revSum,
    digit_top hd hr]
  congr 1
  refine revSum_congr fun i hi => ?_
  rw [digit_low hb hi]

private lemma omegaBump_digit {b : ℕ} (hb : 1 < b) {d : ℕ} (hd : d < b) :
    omegaBump b d = (d : Ordinal.{0}) := by
  simpa [omegaBump_zero] using omegaBump_pow_mul_add hb hd (e := 0) (r := 0) (by simp)

private lemma omegaBump_pow_add {b : ℕ} (hb : 1 < b) {e r : ℕ} (hr : r < b ^ e) :
    omegaBump b (b ^ e + r) = Ordinal.omega0 ^ omegaBump b e + omegaBump b r := by
  simpa using omegaBump_pow_mul_add hb (d := 1) hb hr

private lemma omegaBump_pow {b : ℕ} (hb : 1 < b) (e : ℕ) :
    omegaBump b (b ^ e) = Ordinal.omega0 ^ omegaBump b e := by
  simpa [omegaBump_zero] using omegaBump_pow_add hb (e := e) (r := 0) (by positivity)

private lemma omegaBump_mul_add {b : ℕ} (hb : 1 < b) {d r : ℕ} (hd : d < b) (hr : r < b) :
    omegaBump b (b * d + r) = Ordinal.omega0 * (d : Ordinal.{0}) + omegaBump b r := by
  have := omegaBump_pow_mul_add hb (e := 1) hd (by simpa using hr)
  simpa [omegaBump_digit hb hb] using this

private lemma omegaBump_self {b : ℕ} (hb : 1 < b) : omegaBump b b = Ordinal.omega0 := by
  simpa [omegaBump_digit hb hb] using omegaBump_pow hb 1

private lemma omegaBump_succ_self {b : ℕ} (hb : 1 < b) :
    omegaBump b (b + 1) = Ordinal.omega0 + 1 := by
  simpa [omegaBump_digit hb hb] using omegaBump_mul_add hb (d := 1) (r := 1) hb hb

private lemma omegaBump_tower {b : ℕ} (hb : 1 < b) :
    omegaBump b (b ^ b ^ (b + 1)) =
      Ordinal.omega0 ^ (Ordinal.omega0 ^ (Ordinal.omega0 + 1)) := by
  rw [omegaBump_pow hb, omegaBump_pow hb, omegaBump_succ_self hb]

/-- Halbeisen, Related Result 14 (example). The hereditary base `2` representation of `265` is
`2^(2^(2+1)) + 2^(2+1) + 1`: replacing the base `2` throughout it by any `c` gives `c^(c^(c+1)) + c^(c+1) + 1`. -/
theorem goodstein_265_hereditary_base_two (c : ℕ) :
    hereditaryBump 2 c 265 = c ^ c ^ (c + 1) + c ^ (c + 1) + 1 := by
  have hb : 1 < 2 := by norm_num
  rw [show (265 : ℕ) = 2 ^ 2 ^ (2 + 1) + (2 ^ (2 + 1) + 1) from rfl,
    hereditaryBump_pow_add hb c, hereditaryBump_pow_add hb c, hereditaryBump_pow hb, hereditaryBump_succ_self hb,
    hereditaryBump_digit hb c hb, add_assoc]
  all_goals norm_num

/-- Halbeisen, Related Result 14 (example). The book's `G_2(265)`: the step from `265₀` to `265₁` is
`3^(3^(3+1)) + 3^(3+1)`. -/
theorem goodstein_265_step_two :
    goodsteinStep 2 265 = 3 ^ (3 ^ (3 + 1)) + 3 ^ (3 + 1) := by
  rw [goodsteinStep, goodstein_265_hereditary_base_two, Nat.add_sub_cancel]

/-- Halbeisen, Related Result 14 (example). The displayed terms `265₁, …, 265₆` of the Goodstein sequence for `265`. -/
theorem goodstein_265_term_one : goodsteinSeq 265 1 = 3 ^ (3 ^ (3 + 1)) + 3 ^ (3 + 1) := by
  rw [goodsteinSeq_succ 265 0 1 2 3 rfl rfl rfl, goodsteinSeq, goodstein_265_hereditary_base_two,
    Nat.add_sub_cancel]

theorem goodstein_265_term_two :
    goodsteinSeq 265 2 = 4 ^ (4 ^ (4 + 1)) + 4 ^ (4 + 1) - 1 ∧
      goodsteinSeq 265 2 = 4 ^ (4 ^ (4 + 1)) + 4 ^ 4 * 3 + 4 ^ 3 * 3 + 4 ^ 2 * 3 + 4 * 3 + 3 := by
  have hb : 1 < 3 := by norm_num
  have hr : 3 ^ (3 + 1) < 3 ^ 3 ^ (3 + 1) := Nat.pow_lt_pow_right hb (by norm_num)
  have h : goodsteinSeq 265 2 = 4 ^ (4 ^ (4 + 1)) + 4 ^ (4 + 1) - 1 := by
    rw [goodsteinSeq_succ 265 1 2 3 4 rfl rfl rfl, goodstein_265_term_one, hereditaryBump_pow_add hb 4 hr,
      hereditaryBump_pow hb, hereditaryBump_succ_self hb]
  have key : ∀ T : ℕ, T + 4 ^ (4 + 1) - 1 = T + 4 ^ 4 * 3 + 4 ^ 3 * 3 + 4 ^ 2 * 3 + 4 * 3 + 3 := by
    intro T
    simp only [Nat.reducePow, Nat.reduceMul, Nat.reduceAdd]
    omega
  exact ⟨h, h.trans (key _)⟩

theorem goodstein_265_term_three :
    goodsteinSeq 265 3 =
      5 ^ (5 ^ (5 + 1)) + 5 ^ 5 * 3 + 5 ^ 3 * 3 + 5 ^ 2 * 3 + 5 * 3 + 2 := by
  have hb : 1 < 4 := by norm_num
  have hr : 4 ^ 4 * 3 + (4 ^ 3 * 3 + (4 ^ 2 * 3 + (4 * 3 + 3))) < 4 ^ 4 ^ (4 + 1) :=
    lt_pow_of_lt_pow (e' := 4 + 1) (by norm_num) (by norm_num) (by norm_num)
  rw [goodsteinSeq_succ 265 2 3 4 5 rfl rfl rfl, goodstein_265_term_two.2]
  simp only [Nat.add_assoc]
  rw [hereditaryBump_pow_add hb 5 hr, hereditaryBump_pow hb, hereditaryBump_succ_self hb,
    hereditaryBump_pow_mul_add hb 5, hereditaryBump_pow_mul_add hb 5, hereditaryBump_pow_mul_add hb 5,
    hereditaryBump_mul_add hb 5, hereditaryBump_self hb, hereditaryBump_digit hb 5 (by norm_num : 3 < 4),
    hereditaryBump_digit hb 5 (by norm_num : 2 < 4)]
  · have key : ∀ T : ℕ, T + (5 ^ 5 * 3 + (5 ^ 3 * 3 + (5 ^ 2 * 3 + (5 * 3 + 3)))) - 1 =
        T + (5 ^ 5 * 3 + (5 ^ 3 * 3 + (5 ^ 2 * 3 + (5 * 3 + 2)))) := by
      intro T
      simp only [Nat.reducePow, Nat.reduceMul]
      omega
    exact key _
  all_goals norm_num

theorem goodstein_265_term_four :
    goodsteinSeq 265 4 =
      6 ^ (6 ^ (6 + 1)) + 6 ^ 6 * 3 + 6 ^ 3 * 3 + 6 ^ 2 * 3 + 6 * 3 + 1 := by
  have hb : 1 < 5 := by norm_num
  have hr : 5 ^ 5 * 3 + (5 ^ 3 * 3 + (5 ^ 2 * 3 + (5 * 3 + 2))) < 5 ^ 5 ^ (5 + 1) :=
    lt_pow_of_lt_pow (e' := 5 + 1) (by norm_num) (by norm_num) (by norm_num)
  rw [goodsteinSeq_succ 265 3 4 5 6 rfl rfl rfl, goodstein_265_term_three]
  simp only [Nat.add_assoc]
  rewrite [hereditaryBump_pow_add hb 6 hr, hereditaryBump_pow hb, hereditaryBump_succ_self hb,
    hereditaryBump_pow_mul_add hb 6, hereditaryBump_pow_mul_add hb 6, hereditaryBump_pow_mul_add hb 6,
    hereditaryBump_mul_add hb 6, hereditaryBump_self hb, hereditaryBump_digit hb 6 (by norm_num : 3 < 5),
    hereditaryBump_digit hb 6 (by norm_num : 2 < 5)]
  · have key : ∀ T : ℕ, T + (6 ^ 6 * 3 + (6 ^ 3 * 3 + (6 ^ 2 * 3 + (6 * 3 + 2)))) - 1 =
        T + (6 ^ 6 * 3 + (6 ^ 3 * 3 + (6 ^ 2 * 3 + (6 * 3 + 1)))) := by
      intro T
      simp only [Nat.reducePow, Nat.reduceMul]
      omega
    exact key _
  all_goals norm_num

theorem goodstein_265_term_five :
    goodsteinSeq 265 5 =
      7 ^ (7 ^ (7 + 1)) + 7 ^ 7 * 3 + 7 ^ 3 * 3 + 7 ^ 2 * 3 + 7 * 3 := by
  have hb : 1 < 6 := by norm_num
  have hr : 6 ^ 6 * 3 + (6 ^ 3 * 3 + (6 ^ 2 * 3 + (6 * 3 + 1))) < 6 ^ 6 ^ (6 + 1) :=
    lt_pow_of_lt_pow (e' := 6 + 1) (by norm_num) (by norm_num) (by norm_num)
  rw [goodsteinSeq_succ 265 4 5 6 7 rfl rfl rfl, goodstein_265_term_four]
  simp only [Nat.add_assoc]
  rewrite [hereditaryBump_pow_add hb 7 hr, hereditaryBump_pow hb, hereditaryBump_succ_self hb,
    hereditaryBump_pow_mul_add hb 7, hereditaryBump_pow_mul_add hb 7, hereditaryBump_pow_mul_add hb 7,
    hereditaryBump_mul_add hb 7, hereditaryBump_self hb, hereditaryBump_digit hb 7 (by norm_num : 3 < 6),
    hereditaryBump_digit hb 7 (by norm_num : 2 < 6), hereditaryBump_digit hb 7 (by norm_num : 1 < 6)]
  · have key : ∀ T : ℕ, T + (7 ^ 7 * 3 + (7 ^ 3 * 3 + (7 ^ 2 * 3 + (7 * 3 + 1)))) - 1 =
        T + (7 ^ 7 * 3 + (7 ^ 3 * 3 + (7 ^ 2 * 3 + 7 * 3))) := by
      intro T
      simp only [Nat.reducePow, Nat.reduceMul]
      omega
    exact key _
  all_goals norm_num

theorem goodstein_265_term_six :
    goodsteinSeq 265 6 = 8 ^ (8 ^ (8 + 1)) + 8 ^ 8 * 3 + 8 ^ 3 * 3 + 8 ^ 2 * 3 + 8 * 3 - 1 ∧
      goodsteinSeq 265 6 = 8 ^ (8 ^ (8 + 1)) + 8 ^ 8 * 3 + 8 ^ 3 * 3 + 8 ^ 2 * 3 + 8 * 2 + 7 := by
  have hb : 1 < 7 := by norm_num
  have hr : 7 ^ 7 * 3 + (7 ^ 3 * 3 + (7 ^ 2 * 3 + 7 * 3)) < 7 ^ 7 ^ (7 + 1) :=
    lt_pow_of_lt_pow (e' := 7 + 1) (by norm_num) (by norm_num) (by norm_num)
  have h : goodsteinSeq 265 6 = 8 ^ (8 ^ (8 + 1)) + 8 ^ 8 * 3 + 8 ^ 3 * 3 + 8 ^ 2 * 3 + 8 * 3 - 1 := by
    rw [goodsteinSeq_succ 265 5 6 7 8 rfl rfl rfl, goodstein_265_term_five]
    simp only [Nat.add_assoc]
    rw [hereditaryBump_pow_add hb 8 hr, hereditaryBump_pow hb, hereditaryBump_succ_self hb,
      hereditaryBump_pow_mul_add hb 8, hereditaryBump_pow_mul_add hb 8, hereditaryBump_pow_mul_add hb 8,
      hereditaryBump_self hb, hereditaryBump_digit hb 8 (by norm_num : 3 < 7),
      hereditaryBump_digit hb 8 (by norm_num : 2 < 7), hereditaryBump_mul_digit hb 8]
    all_goals norm_num
  have key : ∀ T : ℕ, T + 8 ^ 8 * 3 + 8 ^ 3 * 3 + 8 ^ 2 * 3 + 8 * 3 - 1 =
      T + 8 ^ 8 * 3 + 8 ^ 3 * 3 + 8 ^ 2 * 3 + 8 * 2 + 7 := by
    intro T
    simp only [Nat.reducePow, Nat.reduceMul]
    omega
  exact ⟨h, h.trans (key _)⟩

/-- Halbeisen, Related Result 14 (example). The ordinal `α₃(265)`: the hereditary base `5` representation of
`265₃` with each `5` replaced by `ω`, which is `ω^(ω^(ω+1)) + ω^ω·3 + ω^3·3 + ω^2·3 + ω·3 + 2`. -/
theorem goodstein_265_alpha_three :
    omegaBump 5 (goodsteinSeq 265 3) =
      Ordinal.omega0.{0} ^ (Ordinal.omega0.{0} ^ (Ordinal.omega0.{0} + 1)) + Ordinal.omega0.{0} ^ Ordinal.omega0.{0} * 3
        + Ordinal.omega0.{0} ^ 3 * 3 + Ordinal.omega0.{0} ^ 2 * 3 + Ordinal.omega0.{0} * 3 + 2 := by
  have hb : 1 < 5 := by norm_num
  have hr : 5 ^ 5 * 3 + (5 ^ 3 * 3 + (5 ^ 2 * 3 + (5 * 3 + 2))) < 5 ^ 5 ^ (5 + 1) :=
    lt_pow_of_lt_pow (e' := 5 + 1) (by norm_num) (by norm_num) (by norm_num)
  rw [goodstein_265_term_three]
  simp only [Nat.add_assoc]
  rw [omegaBump_pow_add hb hr, omegaBump_pow hb, omegaBump_succ_self hb, omegaBump_pow_mul_add hb,
    omegaBump_pow_mul_add hb, omegaBump_pow_mul_add hb, omegaBump_mul_add hb,
    omegaBump_self hb, omegaBump_digit hb (by norm_num : 3 < 5),
    omegaBump_digit hb (by norm_num : 2 < 5)]
  · rw [Ordinal.opow_natCast, Ordinal.opow_natCast]
    simp only [Nat.cast_ofNat, add_assoc]
  all_goals norm_num

/-- Halbeisen, Related Result 14 (exercise). Write `α_k(m)` for the ordinal obtained from the hereditary base
`k + 2` representation of the term `m_k` by replacing each `k + 2` with `ω`. As long as the Goodstein sequence has
not reached zero, each such ordinal is strictly smaller than the one before it. Since there is no infinite
strictly decreasing sequence of ordinals, this yields Goodstein's theorem. Stated, not proved. -/
def RelatedResult.goodstein_ordinals_strictly_decreasing : Prop :=
  ∀ m k : ℕ, goodsteinSeq m k ≠ 0 →
    omegaBump (k + 3) (goodsteinSeq m (k + 1)) < omegaBump (k + 2) (goodsteinSeq m k)

end Halbeisen

end RR014

section RR015

/-!
## Halbeisen, Related Result 15: division with remainder for ordinals

This file states the claim of Related Result 15 that ordinals admit a division with remainder: for ordinals
`α` and `δ` with `δ ≠ 0` there is exactly one pair of ordinals `β`, `ρ` with `α = δ * β + ρ` and `ρ < δ`.
The sum and product are Mathlib's ordinal operations, and the statement uses them directly, so no division
operation is defined here. The sentences of the item that point to the literature on ordinal arithmetic are
not stated. Nothing here is proved: the item is a Related Result.
-/

namespace Halbeisen

universe u

/-- Halbeisen, Related Result 15 (ordinal division with remainder). For all ordinals `α` and `δ` with
`δ ≠ 0`, there is exactly one pair `(β, ρ)` of ordinals with `α = δ * β + ρ` and `ρ < δ`. Not proved
here. -/
def RelatedResult.ordinal_division_with_remainder : Prop :=
  ∀ α δ : Ordinal.{u}, δ ≠ 0 →
    ∃! p : Ordinal.{u} × Ordinal.{u}, α = δ * p.1 + p.2 ∧ p.2 < δ

end Halbeisen

end RR015

section RR018

/-!
## Halbeisen, Related Result 18: the hierarchy of alephs

This related result records two constructions. The first is the hierarchy of alephs, given on the ordinals
by three clauses: the aleph of index zero is the cardinality of the natural numbers, the aleph of a successor
index is the Hartogs aleph of its predecessor (`hartogsAleph`, glossary Chapter 5), and the aleph of a
non-zero limit index is the supremum of the earlier alephs. The book's infinite limit ordinals are the
non-zero limit ordinals (`Order.IsSuccLimit`), since every non-zero limit ordinal is infinite. A union of
an increasing family of cardinals is read as its supremum. The claim stated is that exactly one function on
the ordinals satisfies the three clauses, which is what the book's "by induction we define" asserts.

The second construction takes, for an ordinal index `α`, a set `A` of cardinality `ℵ_α` with a well-ordering
of order type `γ₀`, and sets `ω_α` to be the intersection of the ordinals `γ` with `γ ∈ γ₀ + 1` and
`|γ| = ℵ_α`. Such ordinals exist, since `γ₀` is one of them. The intersection of a non-empty set of ordinals
is its least element, so `ω_α` is rendered as Mathlib's `sInf` of that set. The two claims stated are that
this value is well defined (it is the same for every choice of `A` and of the well-ordering) and that it is an
ordinal of cardinality `ℵ_α`. The book's `ℵ_α` is the value of the hierarchy, so the claims are made for an
arbitrary function satisfying the three clauses.

The definitions of the book are not proved here; the two claims are stated as propositions. The auxiliary
notions `IsAlephHierarchy` and `alephCandidates` are local to this file. Both are on Mathlib's ordinals and
cardinals at universe zero, as the glossary's `hartogsAleph` is at a general universe that is specialised here.
-/

namespace Halbeisen

-- LOCAL DEF
/-- Halbeisen, Related Result 18 (local). `IsAlephHierarchy f` says that the function `f` from the ordinals to
the cardinals satisfies the three clauses of the hierarchy of alephs: `f 0` is the cardinality of `ℕ`, each
successor clause is the Hartogs aleph of the previous value, and each non-zero limit gives the supremum of the
earlier values. new. -/
def IsAlephHierarchy (f : Ordinal.{0} → Cardinal.{0}) : Prop :=
  f 0 = Cardinal.mk ℕ ∧
    (∀ α : Ordinal.{0}, f (α + 1) = hartogsAleph (f α)) ∧
    ∀ lim : Ordinal.{0}, Order.IsSuccLimit lim → f lim = ⨆ α : Set.Iio lim, f α.1

-- LOCAL DEF
/-- Halbeisen, Related Result 18 (local). For a cardinal `κ` and a well-ordering `r` of a type `A`,
`alephCandidates κ r` is the set of ordinals `γ` with `γ ∈ γ₀ + 1`, where `γ₀` is the order type of `r`, and
with cardinality `κ`. These are the ordinals whose intersection is the book's `ω_α` when `κ = ℵ_α`. new. -/
def alephCandidates {A : Type} (κ : Cardinal.{0}) (r : A → A → Prop) [IsWellOrder A r] :
    Set Ordinal.{0} :=
  {γ | γ < Ordinal.type r + 1 ∧ Ordinal.card γ = κ}

/-- Halbeisen, Related Result 18. There is exactly one function on the ordinals that satisfies the three
clauses of the hierarchy of alephs. Stated with the local notion `IsAlephHierarchy` and Chapter 5's
`hartogsAleph`, at universe zero. -/
def RelatedResult.aleph_hierarchy_exists_unique : Prop :=
  ∃! f : Ordinal.{0} → Cardinal.{0}, IsAlephHierarchy f

/-- Halbeisen, Related Result 18. Let `f` satisfy the hierarchy clauses, let `α` be an ordinal, and let `A`
be a set with cardinality `f α` with a well-ordering `r` of order type `γ₀`. Then `γ₀` has cardinality `f α`,
the set of ordinals in `γ₀ + 1` of cardinality `f α` is non-empty, and its intersection, rendered as its
least element `sInf`, is an ordinal of cardinality `f α`. This is the book's `ω_α`. -/
def RelatedResult.omega_alpha_defined : Prop :=
  ∀ f : Ordinal.{0} → Cardinal.{0}, IsAlephHierarchy f → ∀ (α : Ordinal.{0}) (A : Type) (r : A → A → Prop)
    [IsWellOrder A r], Cardinal.mk A = f α →
      Ordinal.card (Ordinal.type r) = f α ∧ (alephCandidates (f α) r).Nonempty ∧
        Ordinal.card (sInf (alephCandidates (f α) r)) = f α

/-- Halbeisen, Related Result 18. In the setting of the previous claim, the value `ω_α` does not depend on
the choice of the set `A` or of its well-ordering: any other set `B` of cardinality `f α` with any
well-ordering `s` gives the same least element. -/
def RelatedResult.omega_alpha_independent_of_choice : Prop :=
  ∀ f : Ordinal.{0} → Cardinal.{0}, IsAlephHierarchy f → ∀ (α : Ordinal.{0}) (A : Type) (r : A → A → Prop)
    [IsWellOrder A r], Cardinal.mk A = f α →
      ∀ (B : Type) (s : B → B → Prop) [IsWellOrder B s], Cardinal.mk B = f α →
        sInf (alephCandidates (f α) s) = sInf (alephCandidates (f α) r)

end Halbeisen

end RR018

section RR022

/-!
## Halbeisen, Related Result 22: the cardinality of the set of permutations

The related result records a ZFC computation of the number of permutations of an infinite set: for an infinite
cardinal `m`, the set of permutations of a set of size `m` has cardinality `2 ^ m`. Only this claim is stated here.
The book's further remarks (comparisons of the permutation count with `2 ^ m`, transfinite-case inequalities
involving `seq(m)` and `[m]²`, and the ZF consistency statements) are deferred, and the book's finite-support
variant `𝒮_fin` is defined there but used by no claim of this item. The permutation count is written
`permutationCard`, the cardinality of the type of permutations of a representative of the cardinal, following the
chapter's convention for cardinal-valued operators (compare `finCard`). Like the rest of the chapter, the statement
is read with the Axiom of Choice available, as Lean provides it.
-/

namespace Halbeisen

universe u

-- LOCAL DEF
/-- Halbeisen, Related Result 22 (local). For a cardinal `κ`, `permutationCard κ` is the cardinality of the
set of all permutations of a set of cardinality `κ`, computed on a representative `κ.out`. -/
noncomputable def permutationCard (κ : Cardinal.{u}) : Cardinal.{u} :=
  Cardinal.mk (Equiv.Perm κ.out)

/-- Halbeisen, Related Result 22. In ZFC, for every infinite cardinal `m`, the set of permutations of a set of
cardinality `m` has cardinality `2 ^ m`. Stated on Chapter 5's glossary: `IsInfiniteCardinal` is the book's
infinite cardinal and `permutationCard` the book's `𝒮(𝔪)`; Chapter 5 identifies the transfinite cardinals with
the infinite ones. -/
def RelatedResult.permutationCard_eq_two_pow : Prop :=
  ∀ κ : Cardinal.{u}, IsInfiniteCardinal κ → permutationCard κ = (2 : Cardinal.{u}) ^ κ

end Halbeisen

end RR022
