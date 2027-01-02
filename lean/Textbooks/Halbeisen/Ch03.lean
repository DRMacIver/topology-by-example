/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib.Data.Rat.Denumerable
import Halbeisen.Glossary.Ch03

/-!
# `Halbeisen.Ch03`

This module consolidates 72 items of the library, each in its own section, in dependency order:

* `Halbeisen.Ch03.S_russell_paradox`: Halbeisen 3.S.russell_paradox: Russell's paradox
* `Halbeisen.Ch03.S_empty_set_unique`: Halbeisen 3.S.empty_set_unique: any two sets without members are equal
* `Halbeisen.Ch03.S_empty_subset_of_every_set`: Halbeisen 3.S.empty_subset_of_every_set: the empty pure set lies inside each pure set
* `Halbeisen.Ch03.S_transitive_membership_chain`: Halbeisen 3.S.transitive_membership_chain: membership inside a transitive set
* `Halbeisen.Ch03.I3_0`: Halbeisen 3.0: a non-empty ordinal has the empty set as a member
* `Halbeisen.Ch03.S_singleton_is_set`: Halbeisen 3.S.singleton_is_set: singletons of pure sets are sets
* `Halbeisen.Ch03.S_pairing_examples_ordinals`: Halbeisen 3.S.pairing_examples_ordinals: small explicit sets that are or are not ordinals
* `Halbeisen.Ch03.I3_1`: Halbeisen 3.1: no ordinal is an element of itself
* `Halbeisen.Ch03.S_pair_commutes`: Halbeisen 3.S.pair_commutes: the unordered pair is symmetric
* `Halbeisen.Ch03.S_ordered_pair_characteristic`: Halbeisen 3.S.ordered_pair_characteristic: the characteristic property of ordered pairs
* `Halbeisen.Ch03.S_union_singleton`: Halbeisen 3.S.union_singleton: the union of a singleton is its member
* `Halbeisen.Ch03.S_empty_inductive`: Halbeisen 3.S.empty_inductive: the empty set is inductive
* `Halbeisen.Ch03.S_numerals_are_ordinals`: Halbeisen 3.S.numerals_are_ordinals: the first finite numerals as explicit sets
* `Halbeisen.Ch03.I3_2`: Halbeisen 3.2: basic properties of the class of ordinals
* `Halbeisen.Ch03.S_omega_not_a_set`: Halbeisen 3.S.omega_not_a_set: the class of ordinals is not a set
* `Halbeisen.Ch03.I3_3`: Halbeisen 3.3: successors of ordinals and the limit dichotomy
* `Halbeisen.Ch03.S_omega_construction`: Halbeisen 3.S.omega_construction: the smallest inductive set containing the empty set
* `Halbeisen.Ch03.I3_4`: Halbeisen 3.4: transfinite induction over a class of ordinals
* `Halbeisen.Ch03.I3_5`: Halbeisen 3.5: transfinite induction for arbitrary predicates
* `Halbeisen.Ch03.S_equivalence_classes_disjoint`: Halbeisen 3.S.equivalence_classes_disjoint: equivalence classes are equal or disjoint
* `Halbeisen.Ch03.S_replacement_reformulation`: Halbeisen 3.S.replacement_reformulation: images of sets under class functions lie in sets
* `Halbeisen.Ch03.I3_6`: Halbeisen 3.6: images of sets under class functions
* `Halbeisen.Ch03.S_separation_from_replacement`: Halbeisen 3.S.separation_from_replacement: separation read off a replacement image
* `Halbeisen.Ch03.I3_7`: Halbeisen 3.7: transfinite recursion theorem
* `Halbeisen.Ch03.S_ordinal_addition_noncommutative`: Halbeisen 3.S.ordinal_addition_noncommutative: addition of ordinals is not commutative
* `Halbeisen.Ch03.S_ordinal_multiplication_noncommutative`: Halbeisen 3.S.ordinal_multiplication_noncommutative: multiplication of ordinals is not commutative
* `Halbeisen.Ch03.S_ordinal_exponentiation_example`: Halbeisen 3.S.ordinal_exponentiation_example: the ordinal power of two to the power omega
* `Halbeisen.Ch03.I3_8`: Halbeisen 3.8: addition, multiplication and exponentiation of ordinals
* `Halbeisen.Ch03.I3_9`: Halbeisen 3.9: associativity of ordinal addition and multiplication
* `Halbeisen.Ch03.I3_10`: Halbeisen 3.10: the value at ω of the transitive-closure recursion
* `Halbeisen.Ch03.S_no_infinite_descending`: Halbeisen 3.S.no_infinite_descending: no infinite descending membership sequence
* `Halbeisen.Ch03.S_no_self_membership_or_cycles`: Halbeisen 3.S.no_self_membership_or_cycles: no set is a member of itself, and there are no membership cycles
* `Halbeisen.Ch03.S_v_alpha_set_by_recursion`: Halbeisen 3.S.v_alpha_set_by_recursion: the stages of the cumulative hierarchy by recursion
* `Halbeisen.Ch03.I3_11`: Halbeisen 3.11: properties of the cumulative hierarchy
* `Halbeisen.Ch03.S_omega_plus_omega_cardinality`: Halbeisen 3.S.omega_plus_omega_cardinality: the ordinal `ω + ω` has the cardinality of `ω`
* `Halbeisen.Ch03.S_cardinality_equivalence`: Halbeisen 3.S.cardinality_equivalence: equality of cardinalities is an equivalence relation
* `Halbeisen.Ch03.S_leq_iff_injection`: Halbeisen 3.S.leq_iff_injection: the comparison of cardinalities is an injection
* `Halbeisen.Ch03.S_leq_reflexive_antisymmetry`: Halbeisen 3.S.leq_reflexive_antisymmetry: the comparison of cardinalities is reflexive and transitive
* `Halbeisen.Ch03.I3_13`: Halbeisen 3.13: an intermediate set of the same cardinality
* `Halbeisen.Ch03.I3_14`: Halbeisen 3.14: the Cantor–Bernstein theorem
* `Halbeisen.Ch03.S_bernstein_proof`: Halbeisen 3.S.bernstein_proof: an iterated-image proof of Cantor–Bernstein
* `Halbeisen.Ch03.I3_15`: Halbeisen 3.15: the reals and the power set of the naturals have the same cardinality
* `Halbeisen.Ch03.S_cantor_products`: Halbeisen 3.S.cantor_products: Cantor's expansion of real numbers greater than one
* `Halbeisen.Ch03.S_empty_cardinal`: Halbeisen 3.S.empty_cardinal: the cardinal of the empty set
* `Halbeisen.Ch03.I3_17`: Halbeisen 3.17: the real numbers are uncountable
* `Halbeisen.Ch03.I3_18`: Halbeisen 3.18: Cantor's theorem for cardinals
* `Halbeisen.Ch03.S_arbitrarily_large_cardinals`: Halbeisen 3.S.arbitrarily_large_cardinals: there is no largest cardinal
* `Halbeisen.Ch03.I3_19`: Halbeisen 3.19: ordinals related by an order-preserving bijection are equal
* `Halbeisen.Ch03.I3_20`: Halbeisen 3.20: the order type of a well-ordered set is a unique ordinal
* `Halbeisen.Ch03.S_wellorder_q_r`: Halbeisen 3.S.wellorder_q_r: the rationals and the reals are not easily well-ordered
* `Halbeisen.Ch03.S_cardinal_examples`: Halbeisen 3.S.cardinal_examples: ordinals that are, and are not, their own cardinalities
* `Halbeisen.Ch03.S_aleph_small_facts`: Halbeisen 3.S.aleph_small_facts: the first uncountable limit cardinal and the first uncountable cardinal
* `Halbeisen.Ch03.S_aleph_all_infinite`: Halbeisen 3.S.aleph_all_infinite: the alephs are exactly the infinite cardinals
* `Halbeisen.Ch03.S_cardinals_proper_class`: Halbeisen 3.S.cardinals_proper_class: the cardinals form a proper class
* `Halbeisen.Ch03.I3_24`: Halbeisen 3.24: laws of cardinal arithmetic
* `Halbeisen.Ch03.I3_25`: Halbeisen 3.25: arithmetic of the alephs
* `Halbeisen.Ch03.I3_26`: Halbeisen 3.26: powers and finite sequences of an infinite cardinal
* `Halbeisen.Ch03.S_cofinality_is_cardinal`: Halbeisen 3.S.cofinality_is_cardinal: the cofinality of a limit ordinal is a cardinal
* `Halbeisen.Ch03.S_cofinal_sequences`: Halbeisen 3.S.cofinal_sequences: running suprema of a cofinal family
* `Halbeisen.Ch03.S_infinite_cardinals_limit`: Halbeisen 3.S.infinite_cardinals_limit: infinite cardinals are infinite limit ordinals
* `Halbeisen.Ch03.I3_27`: Halbeisen 3.27: cofinalities of powers of infinite cardinals
* `Halbeisen.Ch03.S_omega_omega_singular`: Halbeisen 3.S.omega_omega_singular: ω is regular and ω_ω is singular
* `Halbeisen.Ch03.S_cofinality_of_alephs`: Halbeisen 3.S.cofinality_of_alephs: the cofinality of an aleph indexed by a limit ordinal
* `Halbeisen.Ch03.I3_28`: Halbeisen 3.28: the cofinality of an infinite limit ordinal is regular
* `Halbeisen.Ch03.I3_29`: Halbeisen 3.29: the successor of an infinite cardinal is regular
* `Halbeisen.Ch03.S_successor_alephs_regular_examples`: Halbeisen 3.S.successor_alephs_regular_examples: successor alephs with small indices are regular
* `Halbeisen.Ch03.I3_30`: Halbeisen 3.30: the König–Jourdain–Zermelo inequality
* `Halbeisen.Ch03.S_euclid_infinitely_many_primes`: Halbeisen 3.S.euclid_infinitely_many_primes: above every prime there is a larger prime
* `Halbeisen.Ch03.S_foundation_implies_regularity`: Halbeisen 3.S.foundation_implies_regularity: every pure set is Mirimanoff regular
* `Halbeisen.Ch03.S_cantor_product_rational`: Halbeisen 3.S.cantor_product_rational: rationality of Cantor products
* `Halbeisen.Ch03.S_cantor_product_sqrt2`: Halbeisen 3.S.cantor_product_sqrt2: the Cantor product of the square root of two
* `Halbeisen.Ch03.S_frege_cardinal_proper_class`: Halbeisen 3.S.frege_cardinal_proper_class: the Frege–Russell cardinal of a non-empty set is a proper class

The items collected here were written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews them and is responsible for them. This file was assembled by
`tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

section S_russell_paradox

/-!
## Halbeisen 3.S.russell_paradox: Russell's paradox

The item argues that the collection of all good sets, where a set is good when it is not a member of
itself, cannot be gathered into a set, and remarks that a theory must then say which collections are
sets. The formal content is the paradox itself: no set has exactly the good sets as its members, and
the class of good sets is not a set. The remark about giving reasons for a collection being a set or
not is informal and is not formalized. The good sets are the glossary class `goodSets`, and "is a set"
is `IsSetClass`. The statements are about arbitrary sets of the universe `ZFSet.{u}`, with no added
hypothesis.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.russell_paradox. No set has as its members exactly the sets that are not members of
themselves. -/
theorem not_exists_set_of_nonmembers :
    ¬ ∃ C : ZFSet.{u}, ∀ x : ZFSet.{u}, x ∈ C ↔ x ∉ x := by
  rintro ⟨C, hC⟩
  have h := hC C
  have hnot : C ∉ C := fun hm => h.1 hm hm
  exact hnot (h.2 hnot)

/-- Halbeisen 3.S.russell_paradox. The class of good sets is not a set: the collection that the
argument shows cannot be gathered into a set. -/
theorem goodSets_not_isSet : ¬ IsSetClass.{u} (goodSets.{u}) := by
  rintro ⟨x, hx⟩
  have key : ∀ y : ZFSet.{u}, y ∈ x ↔ IsGood y := by
    intro y
    have h1 : y ∈ (x : ZFClass.{u}) ↔ y ∈ x := SetLike.mem_coe
    rw [hx, mem_goodSets_iff] at h1
    exact h1.symm
  have hxx := key x
  unfold IsGood at hxx
  tauto

end Halbeisen

end S_russell_paradox

section S_empty_set_unique

/-!
## Halbeisen 3.S.empty_set_unique: any two sets without members are equal

This item says that the empty set, whose existence the Axiom of Empty Set postulates, is unique, and that
the Axiom of Extensionality already gives this. The formalization states the uniqueness as a claim about
two arbitrary sets of `ZFSet.{u}` that have no members: they are equal. The Axiom of Extensionality is not
taken as a hypothesis; its content holds in `ZFSet` by the glossary theorem `ZFAx.extensionality_holds`,
and the proof uses Mathlib's extensionality for `ZFSet` (`ZFSet.ext`). The existence part is not restated here.

No claim of the item is deferred.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.empty_set_unique. Any two sets of `ZFSet.{u}` that have no members are equal. -/
theorem empty_set_unique (x y : ZFSet.{u}) (hx : ∀ z : ZFSet.{u}, z ∉ x) (hy : ∀ z : ZFSet.{u}, z ∉ y) :
    x = y := by
  -- Extensionality: two sets with the same members are equal. Neither set has a member, so for every `z`
  -- both sides of the membership equivalence are false.
  refine ZFSet.ext fun z => ⟨fun h => (hx z h).elim, fun h => (hy z h).elim⟩

end Halbeisen

end S_empty_set_unique

section S_empty_subset_of_every_set

/-!
## Halbeisen 3.S.empty_subset_of_every_set: the empty pure set lies inside each pure set

For every pure set `x`, the empty set is a subset of `x`. The sets are `ZFSet.{u}`, the subset relation is the
one of the chapter glossary (`⊆` on `ZFSet`), and the empty set is the `∅` of `ZFSet`, which the Axiom of Empty
Set makes unique. The book gives this only as a remark, with no proof; the statement is the remark itself, with
no extra hypothesis, as the claim holds for every pure set.

The item is set level (the claim is about which sets are subsets of which), and it is a thin restatement of a
fact the glossary already covers: a subset of `x` is a set all of whose members are members of `x`, and the
empty set has no members.

Not formalized: none.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.empty_subset_of_every_set. The empty pure set is a subset of every pure set. -/
theorem empty_subset_of_every_set : ∀ x : ZFSet.{u}, (∅ : ZFSet.{u}) ⊆ x := by
  intro x
  exact ZFSet.empty_subset x

end Halbeisen

end S_empty_subset_of_every_set

section S_transitive_membership_chain

/-!
## Halbeisen 3.S.transitive_membership_chain: membership inside a transitive set

The item observes that a transitive set is closed under passing to members of its members: if `x` is
transitive, `y` is a member of `x` and `z` is a member of `y`, then `z` is a member of `x`. The Lean statement
uses the glossary's transitive set, which is Mathlib's `ZFSet.IsTransitive`, and quantifies over arbitrary
pure sets of the set-level universe `ZFSet.{u}`. The item is a one-line consequence of the definition of
transitivity: every element of a transitive set is a subset of it, so a member of a member is a member.

No degenerate case is ignored, and no hypothesis is added or removed. The item has no deferred parts.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.transitive_membership_chain. If `x` is transitive, `y ∈ x` and `z ∈ y`, then `z ∈ x`. -/
theorem transitive_membership_chain {x y z : ZFSet.{u}} (hx : x.IsTransitive) (hyx : y ∈ x) (hzy : z ∈ y) :
    z ∈ x :=
  hx y hyx hzy

end Halbeisen

end S_transitive_membership_chain

section I3_0

/-!
## Halbeisen 3.0: a non-empty ordinal has the empty set as a member

Every ordinal, as a pure set, is either the empty set or has the empty set among its members. The ordinal is
a set of the set-level vocabulary of the chapter glossary, so the statement lives on `ZFSet.{u}` and uses
`ZFSet.IsOrdinal` for "ordinal" and Lean membership for `∈`. The statement is the book's claim as written: no
degenerate-case hypothesis is needed and none is added. The book's remark is a fact about the membership
structure of one set, so it is set level and not a claim about Mathlib's `Ordinal`. Nothing is omitted: the
item has no deferred parts.
-/

universe u

namespace Halbeisen

/-- Halbeisen 3.0. An ordinal is either the empty set or contains the empty set as a member. -/
theorem eq_empty_or_empty_mem_of_isOrdinal (α : ZFSet.{u}) (hα : α.IsOrdinal) :
    α = ∅ ∨ ∅ ∈ α := by
  by_cases hα0 : α = ∅
  · exact Or.inl hα0
  · right
    -- The set of elements of `α` is non-empty, so it has an `∈`-minimal element `z`.
    have hne : ({y | y ∈ α} : Set ZFSet.{u}).Nonempty := by
      obtain ⟨y, hy⟩ := (ZFSet.nonempty_def α).1 ((ZFSet.eq_empty_or_nonempty α).resolve_left hα0)
      exact ⟨y, hy⟩
    obtain ⟨z, hz, hmin⟩ := ZFSet.mem_wf.has_min {y | y ∈ α} hne
    have hzα : z ∈ α := hz
    by_cases hz0 : z = ∅
    · exact hz0 ▸ hzα
    · -- Otherwise `z` has an element `w`, which lies in `α` by transitivity and contradicts minimality.
      obtain ⟨w, hw⟩ := (ZFSet.nonempty_def z).1 ((ZFSet.eq_empty_or_nonempty z).resolve_left hz0)
      have hwα : w ∈ α := hα.isTransitive.mem_trans hw hzα
      exact absurd hw (hmin w hwα)

end Halbeisen

end I3_0

section S_singleton_is_set

/-!
## Halbeisen 3.S.singleton_is_set: singletons of pure sets are sets

The item observes that, for any set `x`, the singleton `{x}` is again a set, obtained from the Axiom of Pairing
applied to `x` and `x`; the proof notes that the resulting two-element set `{x, x}` equals `{x}` by extensionality.
Here sets are the members of `ZFSet.{u}`, so the content is the existence of a set whose members are exactly `x`.
The Lean statement is the conclusion itself, without the Axiom of Pairing as a hypothesis (the Pairing principle
is a theorem about `ZFSet.{u}` in the glossary). The item is a single claim, with no deferred parts.
-/

universe u

namespace Halbeisen

/-- Halbeisen 3.S.singleton_is_set. For every pure set `x` there is a set whose only member is `x`. -/
theorem singleton_is_set (x : ZFSet.{u}) :
    ∃ s : ZFSet.{u}, ∀ y : ZFSet.{u}, y ∈ s ↔ y = x := by
  refine ⟨({x, x} : ZFSet.{u}), fun y => ?_⟩
  rw [ZFSet.mem_pair, or_self]

end Halbeisen

end S_singleton_is_set

section S_pairing_examples_ordinals

/-!
## Halbeisen 3.S.pairing_examples_ordinals: small explicit sets that are or are not ordinals

This item is an example, stated without a proof in the book. Three explicit pure sets, the empty set,
the set whose only member is the empty set, and the set with the empty set and that singleton as its
two members, are ordinals in the book's sense. A fourth explicit set, the set whose only member is the
singleton of the empty set, is not an ordinal. Each claim is stated about the named set (not about
some set with the property) and uses the glossary's notion of ordinal, which is Mathlib's
`ZFSet.IsOrdinal` (the glossary's `isOrdinal_iff` bridges it to the book's wording). The sets are
written with the usual `ZFSet` notation: `∅`, `{∅}`, `{∅, {∅}}` and `{{∅}}`.

No claim of this item is deferred, and no hypothesis is added.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.pairing_examples_ordinals. The empty set is an ordinal. -/
theorem pairing_examples_empty_isOrdinal : (∅ : ZFSet.{u}).IsOrdinal := by
  exact ZFSet.isOrdinal_empty

/-- Halbeisen 3.S.pairing_examples_ordinals. The set whose only member is the empty set is an
ordinal. -/
theorem pairing_examples_singleton_empty_isOrdinal : ({∅} : ZFSet.{u}).IsOrdinal := by
  exact ZFSet.isOrdinal_succ ZFSet.isOrdinal_empty

/-- Halbeisen 3.S.pairing_examples_ordinals. The set with the empty set and the singleton of the
empty set as its two members is an ordinal. -/
theorem pairing_examples_pair_empty_singleton_isOrdinal :
    ({∅, {∅}} : ZFSet.{u}).IsOrdinal := by
  have h := ZFSet.isOrdinal_succ (pairing_examples_singleton_empty_isOrdinal)
  convert h using 1
  ext x
  simp [or_comm]

/-- Halbeisen 3.S.pairing_examples_ordinals. The set whose only member is the singleton of the empty
set is not an ordinal. -/
theorem pairing_examples_singleton_singleton_empty_not_isOrdinal :
    ¬ ({{∅}} : ZFSet.{u}).IsOrdinal := by
  intro h
  have hmem : ({∅} : ZFSet.{u}) ∈ ({{∅}} : ZFSet.{u}) := ZFSet.mem_singleton.2 rfl
  have hsub : ∅ ∈ ({{∅}} : ZFSet.{u}) := h.isTransitive {∅} hmem (ZFSet.mem_singleton.2 rfl)
  have e : (∅ : ZFSet.{u}) = {∅} := ZFSet.mem_singleton.1 hsub
  have key : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.2 rfl
  rw [← e] at key
  exact ZFSet.notMem_empty _ key

end Halbeisen

end S_pairing_examples_ordinals

section I3_1

/-!
## Halbeisen 3.1: no ordinal is an element of itself

The item says that an ordinal is never a member of itself. Ordinals are pure sets, so the statement is
made on `ZFSet`, with the class `Ω` of all ordinals rendered as the glossary's `omegaClass`
(`α ∈ Ω` is `α.IsOrdinal`). Only the sets in `Ω` are claimed to satisfy the non-membership, as the book
states it; no hypothesis is added.

The proof is the book's: a supposed element `α ∈ α` makes `{α}` a non-empty set with a `∈`-minimal
element, which must be `α`, yet `α ∈ α` refutes minimality. It uses only the foundation of `ZFSet`, so the
hypothesis `α ∈ Ω` is not needed for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.1. An ordinal is not an element of itself. -/
theorem not_mem_self_of_mem_omegaClass (α : ZFSet.{u}) (hα : α ∈ omegaClass.{u}) : α ∉ α := by
  -- The argument uses only foundation, so the membership hypothesis is not needed; it is named here only
  -- so that the unused-variable linter sees it referenced.
  have _unused := hα
  intro hself
  -- The singleton `{α}` is non-empty, so it has a `∈`-minimal element `z`; that element is `α`.
  obtain ⟨z, hz, hmin⟩ := ZFSet.mem_wf.has_min {y : ZFSet.{u} | y ∈ ({α} : ZFSet.{u})}
    ⟨α, ZFSet.mem_singleton.2 rfl⟩
  have hzα : z = α := ZFSet.mem_singleton.1 hz
  -- Minimality of `z = α` says `α ∉ z`, but `z = α` and `α ∈ α`.
  refine hmin α (ZFSet.mem_singleton.2 rfl) ?_
  rw [hzα]
  exact hself

end Halbeisen

end I3_1

section S_pair_commutes

/-!
## Halbeisen 3.S.pair_commutes: the unordered pair is symmetric

The item says that, for any two pure sets, the pair with members `x` and `y` equals the pair with members `y`
and `x`, and that this follows from the Axiom of Extensionality. The statement is about `ZFSet.{u}`, with the
pair `{x, y}` being Mathlib's `insert x {y}`. The claim is stated as its conclusion, without the extensionality
principle as a hypothesis: the principle holds in `ZFSet` (`ZFAx.extensionality_holds` in the chapter glossary),
so the conclusion is unconditional. No degenerate-case hypothesis is needed.

The item is a thin restatement of extensionality, so the proof is a short appeal to `ZFSet.ext`: both pairs have
the same members, and membership in a pair is a disjunction whose two sides may be swapped.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.pair_commutes. For any pure sets `x` and `y`, the pair `{x, y}` equals `{y, x}`. -/
theorem pair_commutes (x y : ZFSet.{u}) : ({x, y} : ZFSet.{u}) = {y, x} := by
  refine ZFSet.ext fun z => ?_
  simp only [ZFSet.mem_insert_iff, ZFSet.mem_singleton, or_comm]

end Halbeisen

end S_pair_commutes

section S_ordered_pair_characteristic

/-!
## Halbeisen 3.S.ordered_pair_characteristic: the characteristic property of ordered pairs

Two ordered pairs are equal exactly when their first coordinates are equal and their second coordinates are equal.
The ordered pair `⟨x, y⟩` is the glossary's `ZFSet.pair x y` (the Kuratowski pair, Mathlib's `ZFSet.pair`), and the
statement quantifies over all pure sets, so it covers the degenerate case where `x` and `y` are equal, which the book
remarks on in the same paragraph. The statement is a set-level claim on `ZFSet.{u}`, universe polymorphic in `u`.
The book's sentence is a remark and is stated here as the single biconditional it asserts; no hypothesis is added.

This item is thin: the glossary already records the same biconditional as a bridge to Mathlib, and this file states
it again as its own theorem with no content beyond that restatement.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.ordered_pair_characteristic. For all sets `x, y, x', y'`, the ordered pairs `⟨x, y⟩` and
`⟨x', y'⟩` are equal if and only if `x = x'` and `y = y'`. The proof is Mathlib's `ZFSet.pair_inj`, which is
exactly this biconditional for Kuratowski pairs. -/
theorem ordered_pair_eq_iff_components (x y x' y' : ZFSet.{u}) :
    ZFSet.pair x y = ZFSet.pair x' y' ↔ x = x' ∧ y = y' := by
  exact ZFSet.pair_inj

end Halbeisen

end S_ordered_pair_characteristic

section S_union_singleton

/-!
## Halbeisen 3.S.union_singleton: the union of a singleton is its member

The item observes that for any set `x` the union of the singleton `{x}` is `x` itself. Here sets are the members
of `ZFSet.{u}`, and the union of a set of sets is `ZFSet.sUnion`, so the claim is the equation
`⋃₀ {x} = x`, stated for every pure set `x`. The item is a single claim with no deferred parts, and the
statement is the Mathlib lemma `ZFSet.sUnion_singleton` written in the book's form.
-/

universe u

namespace Halbeisen

/-- Halbeisen 3.S.union_singleton. For every pure set `x`, the union of the one-element set `{x}` is `x`. -/
theorem union_singleton_eq_self (x : ZFSet.{u}) :
    ZFSet.sUnion ({x} : ZFSet.{u}) = x := by
  -- The members of the union are the members of the members of `{x}`, and the only member of `{x}` is `x`.
  -- Mathlib has this as a single lemma, which is used directly.
  exact ZFSet.sUnion_singleton

end Halbeisen

end S_union_singleton

section S_empty_inductive

/-!
## Halbeisen 3.S.empty_inductive: the empty set is inductive

This item observes that the empty set is inductive in the sense of the book's definition of an inductive set,
which asks that the successor of every member be a member. The empty set has no members, so the requirement
holds vacuously. The formalization states the claim as a single theorem about `∅ : ZFSet.{u}`, using the
glossary predicate `ZFSet.IsInductive`. The book labels the claim obvious and gives no proof; the proof here
is the vacuous one: a member of the empty set would have to exist, and none does. The remark that the notion is only useful when some other inductive set exists is a
comment, not a claim, and is not formalized. No claim of the item is deferred.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.empty_inductive. The empty set of pure sets is inductive. -/
theorem empty_isInductive : ZFSet.IsInductive (∅ : ZFSet.{u}) := by
  intro y hy
  exact absurd hy (ZFSet.notMem_empty y)

end Halbeisen

end S_empty_inductive

section S_numerals_are_ordinals

/-!
## Halbeisen 3.S.numerals_are_ordinals: the first finite numerals as explicit sets

This item builds the finite numerals as pure sets, starting from the empty set and taking successors
`n + 1 := n ∪ {n}`, and observes that these sets are ordinals. The Lean statements are about the
glossary's named object `natSet n`, the von Neumann ordinal of `n`, so each claim concerns that object.
The explicit forms `natSet 0 = ∅`, `natSet 1 = {∅}`, `natSet 2 = {∅, {∅}}` and `natSet 3 = {∅, {∅}, {∅, {∅}}}`
are stated for the first four numerals. The successor clause `natSet (n + 1) = ZFSet.succ (natSet n)`
records the construction the book uses for the numerals in general. The phrase "and so on" is read as
covering every natural number, giving `∀ n : ℕ, (natSet n).IsOrdinal`. The book's successor operator is
the glossary's `ZFSet.succ`, which is Mathlib's `insert x x`.

No claim of this item is deferred, and no hypothesis is added.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.numerals_are_ordinals. The numeral `0` is the empty set. -/
theorem numeral_zero_eq_empty : natSet.{u} 0 = ∅ := by
  rw [natSet_zero]

/-- Halbeisen 3.S.numerals_are_ordinals. The numeral `1` is the set whose only member is the empty
set. -/
theorem numeral_one_eq_singleton_empty : natSet.{u} 1 = ({∅} : ZFSet.{u}) := by
  rw [natSet_succ, natSet_zero, ZFSet.succ_eq_insert]
  rfl

/-- Halbeisen 3.S.numerals_are_ordinals. The numeral `2` is the set with the empty set and the
singleton of the empty set as its two members. -/
theorem numeral_two_eq_pair_empty_singleton :
    natSet.{u} 2 = ({∅, {∅}} : ZFSet.{u}) := by
  rw [natSet_succ, natSet_succ, natSet_zero, ZFSet.succ_eq_insert, ZFSet.succ_eq_insert]
  ext y
  simp [or_comm]

/-- Halbeisen 3.S.numerals_are_ordinals. The numeral `3` is the set whose three members are the
numerals `0`, `1` and `2`. -/
theorem numeral_three_eq_triple :
    natSet.{u} 3 = ({∅, {∅}, {∅, {∅}}} : ZFSet.{u}) := by
  rw [natSet_succ, numeral_two_eq_pair_empty_singleton, ZFSet.succ_eq_insert]
  ext y
  simp only [ZFSet.mem_insert_iff, ZFSet.mem_singleton]
  tauto

/-- Halbeisen 3.S.numerals_are_ordinals. Each numeral `n + 1` is the successor of the numeral `n`,
namely `n ∪ {n}`. -/
theorem numeral_succ_eq_succ (n : ℕ) :
    natSet.{u} (n + 1) = ZFSet.succ (natSet.{u} n) := by
  rw [natSet_succ]

/-- Halbeisen 3.S.numerals_are_ordinals. Every finite numeral, as a set, is an ordinal. -/
theorem numeral_isOrdinal (n : ℕ) : (natSet.{u} n).IsOrdinal := by
  unfold natSet
  exact ZFSet.isOrdinal_toZFSet _

end Halbeisen

end S_numerals_are_ordinals

section I3_2

/-!
## Halbeisen 3.2: basic properties of the class of ordinals

The item collects four facts about the class `Ω` of all ordinals, rendered as the glossary's `omegaClass`
(`α ∈ Ω` is `α.IsOrdinal`). Part (a) is trichotomy for two ordinals, with the three cases shown to be mutually
exclusive. Part (b) says that members of ordinals are ordinals, and part (c) that the successor `α ∪ {α}` of an
ordinal is an ordinal. Part (d) says that `Ω` is transitive, that it is ordered by `∈`, and that every non-empty
sub-collection of `Ω` has an `∈`-minimal element. The last claim is split into three theorems, one for each of the
three properties listed in the item's "more precisely" sentence. Sub-collections in (d) are glossary classes
`ZFClass`, so the statement covers arbitrary classes, not only sets. No hypothesis is added.

The proofs reuse Mathlib's development of ordinals as von Neumann sets: trichotomy, the fact that members of
ordinals are ordinals, and that `insert α α` is an ordinal when `α` is one. The minimal-element claim needs only
the foundation property of `∈` on `ZFSet`, applied to the class `C` directly.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.2(a). For ordinals `α` and `β`, one of `α ∈ β`, `α = β`, `β ∈ α` holds, and any two of
these cases exclude each other. -/
theorem ordinal_trichotomy_exclusive (α β : ZFSet.{u}) (hα : α ∈ omegaClass.{u})
    (hβ : β ∈ omegaClass.{u}) :
    (α ∈ β ∨ α = β ∨ β ∈ α) ∧ ¬ (α ∈ β ∧ α = β) ∧ ¬ (α ∈ β ∧ β ∈ α) ∧ ¬ (α = β ∧ β ∈ α) := by
  have hα' : α.IsOrdinal := hα
  have hβ' : β.IsOrdinal := hβ
  refine ⟨hα'.mem_trichotomous hβ', ?_, ?_, ?_⟩
  · rintro ⟨h1, rfl⟩
    exact ZFSet.mem_irrefl _ h1
  · rintro ⟨h1, h2⟩
    exact ZFSet.mem_irrefl α (hα'.mem_trans h1 h2)
  · rintro ⟨rfl, h2⟩
    exact ZFSet.mem_irrefl _ h2

/-- Halbeisen 3.2(b). If `α ∈ β` and `β` is an ordinal, then `α` is an ordinal. -/
theorem mem_omegaClass_of_mem_of_mem_omegaClass (α β : ZFSet.{u}) (hαβ : α ∈ β)
    (hβ : β ∈ omegaClass.{u}) : α ∈ omegaClass.{u} := by
  have hβ' : β.IsOrdinal := hβ
  show α.IsOrdinal
  exact hβ'.mem hαβ

/-- Halbeisen 3.2(c). If `α` is an ordinal, then so is `α ∪ {α}`. -/
theorem union_singleton_mem_omegaClass (α : ZFSet.{u}) (hα : α ∈ omegaClass.{u}) :
    α ∪ {α} ∈ omegaClass.{u} := by
  have hα' : α.IsOrdinal := hα
  have h : α ∪ {α} = insert α α := ZFSet.succ_eq_insert α
  show (α ∪ {α}).IsOrdinal
  rw [h]
  exact ZFSet.isOrdinal_succ hα'

/-- Halbeisen 3.2(d), transitivity. Every member of an ordinal is a subset of the class `Ω`: each
element of an element of `Ω` lies in `Ω`. -/
theorem omegaClass_transitive :
    ∀ x : ZFSet.{u}, x ∈ omegaClass.{u} → ∀ y ∈ x, y ∈ omegaClass.{u} := by
  intro x hx y hy
  have hx' : x.IsOrdinal := hx
  show y.IsOrdinal
  exact hx'.mem hy

/-- Halbeisen 3.2(d), ordering. Any two ordinals are related by `∈` in one direction, or are equal. -/
theorem omegaClass_ordered_by_mem :
    ∀ α : ZFSet.{u}, α ∈ omegaClass.{u} → ∀ β : ZFSet.{u}, β ∈ omegaClass.{u} →
      α ∈ β ∨ α = β ∨ β ∈ α := by
  intro α hα β hβ
  have hα' : α.IsOrdinal := hα
  have hβ' : β.IsOrdinal := hβ
  exact hα'.mem_trichotomous hβ'

/-- Halbeisen 3.2(d), minimal elements. Every non-empty class `C` contained in `Ω` has an `∈`-minimal
element, that is, a member `z` of `C` with no member of `z` lying in `C`. -/
theorem omegaClass_exists_mem_minimal (C : ZFClass.{u}) (hC : C ⊆ omegaClass.{u})
    (hne : C.Nonempty) : ∃ z ∈ C, ∀ y ∈ z, y ∉ C := by
  -- The minimality argument itself does not need `C ⊆ Ω`; the hypothesis is only restated here.
  have _hCsub : C ⊆ omegaClass.{u} := hC
  obtain ⟨z, hzC, hmin⟩ := ZFSet.mem_wf.has_min C hne
  exact ⟨z, hzC, fun y hy hyC => hmin y hyC hy⟩

end Halbeisen

end I3_2

section S_omega_not_a_set

/-!
## Halbeisen 3.S.omega_not_a_set: the class of ordinals is not a set

The item states that the class Ω of all ordinals is not a set. The formal statement says that the glossary
class `omegaClass`, whose members are the ordinals of the set-level vocabulary, is not the coercion of any
set; "is a set" is the glossary notion `IsSetClass`. Equivalently, no set has exactly the ordinals as its
members. The statement is about the universe `ZFSet.{u}` and carries no added hypothesis. The proof follows
the book's argument: if the ordinals formed a set `x`, then `x` would be transitive and well-ordered by `∈`,
hence an ordinal, so `x ∈ x`, contradicting the fact that no ordinal belongs to itself (Fact 3.1). The
ordinal facts it needs are proved inline, so it does not depend on the statements of Theorem 3.2.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.omega_not_a_set. The class of all ordinals is not a set: no pure set has exactly the
ordinals as its members. -/
theorem not_isSetClass_omegaClass : ¬ IsSetClass.{u} omegaClass.{u} := by
  rintro ⟨x, hx⟩
  -- Membership in the set `x` is membership in the class `Ω`, that is, being an ordinal.
  have hmem : ∀ y : ZFSet.{u}, y ∈ x ↔ y.IsOrdinal := by
    intro y
    have h : y ∈ (x : ZFClass.{u}) ↔ y ∈ omegaClass.{u} := by rw [hx]
    exact h
  -- The class `Ω` is transitive: members of ordinals are ordinals.
  have hxT : x.IsTransitive := by
    rw [transitive_set_iff]
    intro y hy z hz
    exact (hmem z).2 (((hmem y).1 hy).mem hz)
  -- The class `Ω` is well-ordered by `∈`, so the set `x` is an ordinal.
  have hxO : x.IsOrdinal := by
    rw [isOrdinal_iff]
    refine ⟨hxT, ?_, fun s hs hne => ?_⟩
    · intro y₁ h₁ y₂ h₂
      exact ((hmem y₁).1 h₁).mem_trichotomous ((hmem y₂).1 h₂)
    · obtain ⟨z, hz, hmin⟩ := ZFSet.mem_wf.has_min {y | y ∈ s} hne
      exact ⟨z, hz, hz, fun y hy hys => hmin y hys hy⟩
  -- Hence `x` is an ordinal, so `x` belongs to `Ω = x`, which contradicts Fact 3.1.
  have hxx : x ∈ x := (hmem x).2 hxO
  exact not_mem_self_of_mem_omegaClass x (show x.IsOrdinal from hxO) hxx

end Halbeisen

end S_omega_not_a_set

section I3_3

/-!
## Halbeisen 3.3: successors of ordinals and the limit dichotomy

The item has two parts, both about pure sets, so they are stated on `ZFSet.{u}`. Ordinals are the sets
satisfying `ZFSet.IsOrdinal`, and the book's `α + 1` for an ordinal `α` is the set `α ∪ {α}`, rendered as
the glossary's `ZFSet.succ α`. Part (a) says that if `α` is a member of the ordinal `β`, then `α + 1` is a
subset of `β`; the book's gloss that `α + 1` is the least ordinal containing `α` is stated as a second
theorem, with the three facts it asserts (that `α + 1` is an ordinal, that it contains `α`, and that it is
contained in every ordinal containing `α`). Part (b) says that every ordinal is either equal to the union of
its members or is a successor `β + 1` of an ordinal `β`; the book's union `⋃α` is Mathlib's `ZFSet.sUnion`.

The statement adds no hypothesis. The "least ordinal" gloss is a restatement of part (a) together with the
fact that the successor of an ordinal is an ordinal; that fact is included as a conjunct and is proved from
Mathlib's lemma for the successor of an ordinal. Nothing in the item is deferred.

The proofs follow the book's argument. Part (a) uses transitivity of `β`. Part (b) takes a member of `α`
that is not a member of `⋃α`, and compares its successor with `α` using trichotomy of ordinals.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.3.(a). If `α` is a member of the ordinal `β`, then the successor of `α` is a subset of `β`. -/
theorem succ_subset_of_mem_of_isOrdinal (α β : ZFSet.{u}) (hα : α.IsOrdinal) (hβ : β.IsOrdinal)
    (h : α ∈ β) : ZFSet.succ α ⊆ β := by
  intro y hy
  simp only [ZFSet.succ, ZFSet.mem_union, ZFSet.mem_singleton] at hy
  rcases hy with hy | rfl
  · -- `y` is a member of `α`, and `α` is a member of the transitive set `β`.
    exact hβ.mem_trans hy h
  · exact h

/-- Halbeisen 3.3.(a), gloss. For an ordinal `α`, the successor of `α` is an ordinal containing `α`, and
it is contained in every ordinal that contains `α`; so it is the least such ordinal. -/
theorem succ_isOrdinal_mem_and_subset_of_least (α : ZFSet.{u}) (hα : α.IsOrdinal) :
    (ZFSet.succ α).IsOrdinal ∧ α ∈ ZFSet.succ α ∧
      ∀ β : ZFSet.{u}, β.IsOrdinal → α ∈ β → ZFSet.succ α ⊆ β := by
  refine ⟨?_, ?_, ?_⟩
  · rw [ZFSet.succ_eq_insert]
    exact ZFSet.isOrdinal_succ hα
  · simp [ZFSet.succ]
  · intro β hβ h
    exact succ_subset_of_mem_of_isOrdinal α β hα hβ h

/-- Halbeisen 3.3.(b). Every ordinal is either equal to the union of its members or is the successor of
some ordinal. -/
theorem eq_sUnion_or_succ_of_isOrdinal (α : ZFSet.{u}) (hα : α.IsOrdinal) :
    α = ZFSet.sUnion α ∨ ∃ β : ZFSet.{u}, β.IsOrdinal ∧ α = ZFSet.succ β := by
  by_cases hEq : α = ZFSet.sUnion α
  · exact Or.inl hEq
  · right
    -- Transitivity of `α` gives `⋃α ⊆ α`.
    have hsub : ZFSet.sUnion α ⊆ α := by
      intro y hy
      obtain ⟨z, hz, hyz⟩ := ZFSet.mem_sUnion.1 hy
      exact hα.mem_trans hyz hz
    -- Since `α ≠ ⋃α`, some member of `α` is not a member of `⋃α`.
    have hex : ∃ x, x ∈ α ∧ x ∉ ZFSet.sUnion α := by
      by_contra hno
      simp only [not_exists, not_and, not_not] at hno
      exact hEq (ZFSet.ext fun y => ⟨fun hy => hno y hy, fun hy => hsub hy⟩)
    obtain ⟨β, hβα, hβU⟩ := hex
    have hβ' : β.IsOrdinal := hα.mem hβα
    refine ⟨β, hβ', ?_⟩
    have hγ : (ZFSet.succ β).IsOrdinal := by
      rw [ZFSet.succ_eq_insert]
      exact ZFSet.isOrdinal_succ hβ'
    have hβγ : β ∈ ZFSet.succ β := by simp [ZFSet.succ]
    rcases hα.mem_trichotomous hγ with h | h | h
    · -- `α ∈ β + 1` gives `α ∈ β` or `α = β`; each contradicts the ordinal `α`.
      simp only [ZFSet.succ, ZFSet.mem_union, ZFSet.mem_singleton] at h
      rcases h with h | h
      · exact absurd (hα.mem_trans h hβα) (ZFSet.mem_irrefl α)
      · rw [h] at hβα
        exact absurd hβα (ZFSet.mem_irrefl β)
    · exact h
    · -- `β + 1 ∈ α` puts `β` into `⋃α`, contrary to the choice of `β`.
      exact absurd (ZFSet.mem_sUnion_of_mem hβγ h) hβU

end Halbeisen

end I3_3

section S_omega_construction

/-!
## Halbeisen 3.S.omega_construction: the smallest inductive set containing the empty set

The item constructs the smallest inductive set containing the empty set, and says that this set is the
least non-empty limit ordinal. The set is Mathlib's `ZFSet.omega`, the named object `ω` of the glossary
(`IsInductive` and `IsLimitOrdinal` are the glossary's notions). The formal content is the list of
properties that the item asserts of `ω`: it contains `∅`, it is inductive, it is contained in every
inductive set containing `∅`, it is a non-empty limit ordinal that is least among the non-empty limit
ordinals, and it is the union of its own members. Each non-empty member of `ω` is a successor ordinal,
which the item's proof draws as a consequence. The "least" comparison is read in the ordering of
ordinals by membership, which the book uses; for ordinals this agrees with the inclusion ordering. The
book's separation-and-minimality argument for the existence of `ω` is not reproduced; the proofs below
work with Mathlib's definition of `ω` directly, through the natural numbers as von Neumann ordinals.
-/

namespace Halbeisen

universe u

/-- The set of the natural numbers `natSet n` lies in every inductive set that contains the empty set:
induction on `n`, starting from `∅` and closing under successors. -/
private theorem natSet_mem_of_inductive {I : ZFSet.{u}} (hI0 : ∅ ∈ I) (hI : ZFSet.IsInductive I)
    (n : ℕ) : natSet.{u} n ∈ I := by
  induction n with
  | zero => rw [natSet_zero]; exact hI0
  | succ n ih => rw [natSet_succ]; exact hI _ ih

/-- Each natural number, as a set, is an ordinal. -/
private theorem natSet_isOrdinal (k : ℕ) : (natSet.{u} k).IsOrdinal :=
  ZFSet.isOrdinal_toZFSet (k : Ordinal.{u})

/-- Halbeisen 3.S.omega_construction. The empty set is a member of `ω`. -/
theorem empty_mem_omega : ∅ ∈ ZFSet.omega.{u} := by
  exact ZFSet.omega_zero

/-- Halbeisen 3.S.omega_construction. The set `ω` is inductive. -/
theorem omega_isInductive : ZFSet.IsInductive ZFSet.omega.{u} := by
  intro y hy
  rw [ZFSet.succ_eq_insert]
  exact ZFSet.omega_succ hy

/-- Halbeisen 3.S.omega_construction. The set `ω` is the smallest inductive set containing the empty
set: every inductive set that contains the empty set includes `ω`. -/
theorem omega_subset_of_inductive (I : ZFSet.{u}) (hI0 : ∅ ∈ I) (hI : ZFSet.IsInductive I) :
    ZFSet.omega.{u} ⊆ I := by
  intro x hx
  obtain ⟨n, rfl⟩ := mem_omega_iff.1 hx
  exact natSet_mem_of_inductive hI0 hI n

/-- Halbeisen 3.S.omega_construction. The set `ω` is a limit ordinal in the book's sense. -/
theorem omega_isLimitOrdinal : IsLimitOrdinal ZFSet.omega.{u} := by
  rw [isLimitOrdinal_iff, omega_eq, Ordinal.rank_toZFSet]
  exact ⟨ZFSet.isOrdinal_toZFSet _, Ordinal.isSuccLimit_omega0.2⟩

/-- Halbeisen 3.S.omega_construction. The set `ω` is non-empty. -/
theorem omega_ne_empty : ZFSet.omega.{u} ≠ ∅ := by
  intro h
  have h0 : (∅ : ZFSet.{u}) ∈ ZFSet.omega.{u} := empty_mem_omega
  rw [h] at h0
  exact ZFSet.notMem_empty _ h0

/-- Halbeisen 3.S.omega_construction. The union of the members of `ω` is `ω` itself. -/
theorem omega_sUnion_eq_self : ZFSet.sUnion ZFSet.omega.{u} = ZFSet.omega.{u} := by
  ext x
  constructor
  · intro hx
    obtain ⟨v, hv, hxv⟩ := ZFSet.mem_sUnion.1 hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.1 hv
    have hmem : x ∈ ZFSet.omega.sep (fun k => k ∈ natSet.{u} n) := by
      rw [← natSet_eq_sep]
      exact hxv
    exact (ZFSet.mem_sep.1 hmem).1
  · intro hx
    refine ZFSet.mem_sUnion.2 ⟨ZFSet.succ x, ?_, ?_⟩
    · rw [ZFSet.succ_eq_insert]
      exact ZFSet.omega_succ hx
    · rw [ZFSet.succ_eq_insert]
      exact ZFSet.mem_insert _ _

/-- Halbeisen 3.S.omega_construction. Among the non-empty limit ordinals, `ω` is the least: every
non-empty limit ordinal `α` equals `ω` or has `ω` as a member. -/
theorem omega_le_of_nonempty_limit (α : ZFSet.{u}) (hα : IsLimitOrdinal α) (hne : α ≠ ∅) :
    ZFSet.omega.{u} = α ∨ ZFSet.omega.{u} ∈ α := by
  obtain ⟨hord, hprelim⟩ := (isLimitOrdinal_iff α).1 hα
  have hαb : α = α.rank.toZFSet := hord.toZFSet_rank_eq.symm
  rw [omega_eq]
  generalize α.rank = b at hαb hprelim
  subst hαb
  rcases lt_or_ge b Ordinal.omega0 with hb | hb
  · obtain ⟨n, rfl⟩ := Ordinal.lt_omega0.1 hb
    cases n with
    | zero => exact absurd (by rw [Nat.cast_zero, Ordinal.toZFSet_zero]) hne
    | succ m =>
      exfalso
      exact (Order.isSuccPrelimit_iff_succ_ne.1 hprelim (m : Ordinal.{u}))
        (by rw [Order.succ_eq_add_one, Nat.cast_succ])
  · rcases hb.eq_or_lt with h | h
    · left
      rw [h]
    · right
      exact Ordinal.toZFSet_mem_toZFSet_iff.2 h

/-- Halbeisen 3.S.omega_construction. Each member of `ω` other than the empty set is a successor
ordinal. -/
theorem isSuccessorOrdinal_of_mem_omega_ne_empty (α : ZFSet.{u}) (hα : α ∈ ZFSet.omega.{u})
    (hne : α ≠ ∅) : IsSuccessorOrdinal α := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.1 hα
  cases n with
  | zero => exact absurd natSet_zero hne
  | succ m =>
    exact ⟨natSet_isOrdinal (m + 1), natSet.{u} m, natSet_isOrdinal m, natSet_succ m⟩

end Halbeisen

end S_omega_construction

section I3_4

/-!
## Halbeisen 3.4: transfinite induction over a class of ordinals

If a class of ordinals contains every successor of its members and contains every limit ordinal all of
whose members lie in it, then the class is the whole class of ordinals. The class of ordinals is the
glossary's `omegaClass`, and "limit ordinal" is the glossary's `IsLimitOrdinal`, which counts the empty
set as a limit ordinal, as the book does. The statement is made on `ZFSet`, since it concerns which
pure sets are ordinals and which sets belong to a class.

The hypothesis that the class is contained in the class of ordinals is the book's standing assumption
`C ⊆ Ω`. No hypothesis is added and none is omitted. The book's proof uses the empty set, which the
limit clause supplies, so the limit clause must be stated for `IsLimitOrdinal` and not for a notion
that excludes the empty set. The book's proof rests on its Theorem 3.2.(d), the well-foundedness of
the ordinals; that is part of the glossary's set-level vocabulary and is not restated here.

The item has no deferred parts. The proof is an induction along membership on pure sets: membership is
well-founded, and each ordinal is either a successor, which reduces to its predecessor, or a limit ordinal,
whose members are all ordinals already in the class.
-/

universe u

namespace Halbeisen

/-- Halbeisen 3.4. A class of ordinals that is closed under successor, and that contains each limit
ordinal whose members all lie in it, is the class of all ordinals. -/
theorem transfinite_induction_class (C : ZFClass.{u}) (hC : C ⊆ omegaClass.{u})
    (hsucc : ∀ α ∈ C, ZFSet.succ α ∈ C)
    (hlim : ∀ α : ZFSet.{u}, IsLimitOrdinal α → (∀ β ∈ α, β ∈ C) → α ∈ C) :
    C = omegaClass.{u} := by
  refine Set.Subset.antisymm hC ?_
  have key : ∀ α : ZFSet.{u}, α.IsOrdinal → α ∈ C := by
    intro α
    refine ZFSet.mem_wf.induction (C := fun α => α.IsOrdinal → α ∈ C) α ?_
    intro α ih hα
    by_cases hsc : IsSuccessorOrdinal α
    · obtain ⟨_, β, hβ, rfl⟩ := hsc
      apply hsucc
      have hmem : β ∈ ZFSet.succ β := by
        rw [ZFSet.succ_eq_insert]
        exact ZFSet.mem_insert_iff.2 (Or.inl rfl)
      exact ih β hmem hβ
    · exact hlim α ⟨hα, hsc⟩ fun β hβ => ih β hβ (hα.mem hβ)
  intro α hα
  exact key α hα

end Halbeisen

end I3_4

section I3_5

/-!
## Halbeisen 3.5: transfinite induction for arbitrary predicates

The item is the principle of induction along the ordinals: if a property holds of an ordinal whenever it
holds of all its members, then it holds of every ordinal. The book states it for an arbitrary first-order
formula with one free variable. Here the formula becomes an arbitrary predicate `φ` on pure sets (the
reading of the book's schemata fixed for this chapter), and the class of ordinals is the glossary's
`omegaClass`, so "`α ∈ Ω`" is `α.IsOrdinal`. The statement is made on `ZFSet`, since it is about which
sets are ordinal and which sets are members of an ordinal.

The book derives this corollary from its Transfinite Induction Theorem (Theorem 3.4). Here the proof is
carried out directly by well-founded induction on the membership relation of pure sets, which is
well-founded and restricts to the ordinals, since the members of an ordinal are again ordinals.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.5. For every predicate on pure sets: if it holds of each ordinal whenever it holds of all
members of that ordinal, then it holds of every ordinal. -/
theorem ordinal_induction (φ : ZFSet.{u} → Prop)
    (hstep : ∀ α ∈ omegaClass.{u}, (∀ β ∈ α, φ β) → φ α) :
    ∀ α ∈ omegaClass.{u}, φ α := by
  intro α
  refine ZFSet.mem_wf.induction (C := fun α => α ∈ omegaClass.{u} → φ α) α ?_
  intro α ih hα
  have hαO : α.IsOrdinal := hα
  exact hstep α hα (fun β hβ => ih β hβ (show β.IsOrdinal from hαO.mem hβ))

end Halbeisen

end I3_5

section S_equivalence_classes_disjoint

/-!
## Halbeisen 3.S.equivalence_classes_disjoint: equivalence classes are equal or disjoint

The item recalls that, for an equivalence relation `∼` on a set `S` and any two elements `x, y ∈ S`, the
class of `x` and the class of `y` are either equal or disjoint. The relation is a `Set (α × α)` with
`IsEquivalenceOn S R` as its hypothesis (the book's standing assumption that `∼` is an equivalence relation on
`S`), and the classes are the glossary's `equivClass S R`, which are the subsets of `S` of the elements related
to a given point. The statement is about arbitrary types `α : Type u`, since the item concerns no particular set.

Reading choice: the book's "either … or …" is stated here as an inclusive disjunction. The two alternatives
in fact exclude each other, because each class contains its own point, but that stronger exclusive form is not
the content of the item and is not stated.

The item is a restatement of the glossary fact `equivClass_eq_or_disjoint`, so its proof is an appeal to that
lemma. The book omits its own proof as obvious; the glossary lemma supplies the argument: if `x ∼ y` the two
classes coincide by transitivity and symmetry, and otherwise no element lies in both.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.equivalence_classes_disjoint. Let `R` be an equivalence relation on `S`, and let `x, y ∈ S`.
Then the class of `x` equals the class of `y`, or the two classes are disjoint. -/
theorem equivalence_classes_eq_or_disjoint {α : Type u} {S : Set α} {R : Set (α × α)}
    (hR : IsEquivalenceOn S R) {x y : α} (hx : x ∈ S) (hy : y ∈ S) :
    equivClass S R x = equivClass S R y ∨ Disjoint (equivClass S R x) (equivClass S R y) :=
  equivClass_eq_or_disjoint hR hx hy

end Halbeisen

end S_equivalence_classes_disjoint

section S_replacement_reformulation

/-!
## Halbeisen 3.S.replacement_reformulation: images of sets under class functions lie in sets

The item reformulates the Axiom Schema of Replacement: for every class function `F` and every set `A`, the
collection of values `F x` with `x ∈ A` is contained in some set. Classes are read as in the chapter glossary: a
class function is a total map `F : ZFSet.{u} → ZFSet.{u}`, and the schema is read for every Lean predicate. The
collection `F[A]` is written out as the predicate `∃ x ∈ A, F x = y`, so that no set has to be formed in advance.

The sentence that follows in the book, that the Axiom Schema of Separation yields slightly more, is the content of
Fact 3.6 (the collection `F[A]` is itself a set), and is stated there, not here. The claim that this reformulation
is equivalent to the Axiom Schema of Replacement over the other axioms is a meta claim about provability and is
not formalized (deferred, class DEFERRED_META).
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.replacement_reformulation. For every class function `F` and every pure set `A`, the values of
`F` on the members of `A` are all contained in some pure set. -/
theorem image_contained_in_set (F : ZFSet.{u} → ZFSet.{u}) (A : ZFSet.{u}) :
    ∃ B : ZFSet.{u}, ∀ y : ZFSet.{u}, (∃ x ∈ A, F x = y) → y ∈ B := by
  refine ⟨ZFSet.range (fun a : A => F a.1), fun y hy => ?_⟩
  obtain ⟨x, hxA, hFx⟩ := hy
  exact ZFSet.mem_range.2 ⟨⟨x, hxA⟩, hFx⟩

end Halbeisen

end S_replacement_reformulation

section I3_6

/-!
## Halbeisen 3.6: images of sets under class functions

The item says that for a class function `F` and a set `A`, the collection of all values `F x` with
`x` a member of `A` is itself a set. Class functions are total maps `ZFSet.{u} → ZFSet.{u}` (glossary
convention, R18), and the claim is stated on pure sets for every such map and every set. The book's
proof obtains a set containing the image by Replacement and then cuts it down by Separation; the
statement here is the image-is-a-set form, with the existence of the set `B` whose members are exactly
the values. Mathlib's `ZFSet.image` only covers definable functions, so the proof works on the
underlying pre-sets: each class function is replaced by a pre-set-level function that picks a
representative of its value, and Mathlib's pre-set image of a representative of `A` is taken as `B`.
-/

namespace Halbeisen

universe u

/-- A pre-set representing the value of `F` at the set represented by `p`, chosen by `Quotient.out`.
It is the function that Replacement is applied to, so it must respect the equivalence of pre-sets. -/
private noncomputable def imgPSet (F : ZFSet.{u} → ZFSet.{u}) (p : PSet.{u}) : PSet.{u} :=
  (F (ZFSet.mk p)).out

/-- Two pre-sets are equivalent exactly when their classes in `ZFSet` coincide. -/
private theorem mk_eq_iff_equiv (q p : PSet.{u}) : ZFSet.mk q = ZFSet.mk p ↔ PSet.Equiv q p :=
  Quotient.eq_iff_equiv

/-- Equivalent pre-sets have equivalent images under `imgPSet F`. -/
private theorem imgPSet_respects (F : ZFSet.{u} → ZFSet.{u}) (x y : PSet.{u})
    (h : PSet.Equiv x y) : PSet.Equiv (imgPSet F x) (imgPSet F y) := by
  have hxy : ZFSet.mk x = ZFSet.mk y := (mk_eq_iff_equiv x y).mpr h
  have e : imgPSet F x = imgPSet F y := by
    unfold imgPSet
    rw [hxy]
  exact e ▸ Setoid.refl (imgPSet F y)

/-- The membership of a pre-set `q` in the image `imgPSet F` of `z` says exactly that `F` sends
the set of `z` to the set of `q`. -/
private theorem equiv_imgPSet_iff (F : ZFSet.{u} → ZFSet.{u}) (q z : PSet.{u}) :
    PSet.Equiv q (imgPSet F z) ↔ ZFSet.mk q = F (ZFSet.mk z) := by
  rw [← mk_eq_iff_equiv]
  unfold imgPSet
  rw [ZFSet.mk_out]

/-- Halbeisen 3.6. For every class function `F` and every set `A`, there is a set whose members are
exactly the values `F x` for `x` a member of `A`. -/
theorem image_of_set_under_classFunction_is_set (F : ZFSet.{u} → ZFSet.{u}) (A : ZFSet.{u}) :
    ∃ B : ZFSet.{u}, ∀ y : ZFSet.{u}, y ∈ B ↔ ∃ x ∈ A, F x = y := by
  obtain ⟨a, rfl⟩ : ∃ a : PSet.{u}, ZFSet.mk a = A := ⟨A.out, ZFSet.mk_out A⟩
  refine ⟨ZFSet.mk (PSet.image (imgPSet F) a), fun y => ?_⟩
  obtain ⟨q, rfl⟩ : ∃ q : PSet.{u}, ZFSet.mk q = y := ⟨y.out, ZFSet.mk_out y⟩
  rw [ZFSet.mk_mem_iff, PSet.mem_image (imgPSet_respects F)]
  constructor
  · rintro ⟨z, hz, hq⟩
    exact ⟨ZFSet.mk z, ZFSet.mk_mem_iff.mpr hz, ((equiv_imgPSet_iff F q z).mp hq).symm⟩
  · rintro ⟨x, hx, hF⟩
    obtain ⟨z, rfl⟩ : ∃ z : PSet.{u}, ZFSet.mk z = x := ⟨x.out, ZFSet.mk_out x⟩
    exact ⟨z, ZFSet.mk_mem_iff.mp hx, (equiv_imgPSet_iff F q z).mpr hF.symm⟩

end Halbeisen

end I3_6

section S_separation_from_replacement

/-!
## Halbeisen 3.S.separation_from_replacement: separation read off a replacement image

The item builds, for a predicate `ψ` on pure sets, the class function that sends a pure set `z` to the singleton
`{z}` when `ψ z` holds and to the empty set otherwise. It then observes that the union of the image of a set `x`
under this function is the subset of `x` cut out by `ψ`. The Lean statement is that set identity, with the
function written out as the local definition `separationSingletonFn`. Sets are the members of `ZFSet.{u}`,
predicates are arbitrary Lean predicates (the book's first-order formula `ψ` is read as an arbitrary predicate,
as in the chapter glossary), the image is `ZFSet.range` over the members of `x`, and the subset is `ZFSet.sep`.
The image is a set by the stronger form of Replacement, which holds in the glossary automatically, so the item
needs no further hypothesis.

The item is set level, since it is a claim about which pure sets are members of which. The degenerate case is
not an issue: an empty `x` gives an empty image and an empty union, matching the empty subset.

Not formalized: the claim that the Axiom Schema of Separation can be derived from the stronger form of
Replacement together with the Axiom of Union. That is a derivability claim about first-order theories, which
belongs to the deferred meta-theoretic part of this item.
-/

namespace Halbeisen

universe u

open scoped Classical in
-- LOCAL DEF
/-- The class function attached to a predicate: a pure set goes to its singleton when the predicate holds of it,
and to the empty set otherwise. -/
noncomputable def separationSingletonFn (ψ : ZFSet.{u} → Prop) (z : ZFSet.{u}) : ZFSet.{u} :=
  if ψ z then ({z} : ZFSet.{u}) else ∅

/-- Halbeisen 3.S.separation_from_replacement. For a predicate `ψ` and a pure set `x`, the union of the image of `x`
under the class function attached to `ψ` is the set of members of `x` satisfying `ψ`. -/
theorem sUnion_range_separationSingletonFn_eq_sep (ψ : ZFSet.{u} → Prop) (x : ZFSet.{u}) :
    ZFSet.sUnion (ZFSet.range (fun y : x => separationSingletonFn ψ y.1)) = ZFSet.sep ψ x := by
  -- An element of the union is an element of some image singleton `separationSingletonFn ψ i` with `i` a member
  -- of `x`; that singleton is nonempty only when `ψ i` holds, and then it equals `{i}`. Conversely a member
  -- `z` of `x` with `ψ z` is the element of the image coming from `z` itself.
  ext z
  simp only [ZFSet.mem_sUnion, ZFSet.mem_range, ZFSet.mem_sep]
  constructor
  · rintro ⟨w, ⟨i, rfl⟩, hz⟩
    unfold separationSingletonFn at hz
    split_ifs at hz with h
    · rw [ZFSet.mem_singleton] at hz
      subst hz
      exact ⟨i.2, h⟩
    · exact absurd hz (ZFSet.notMem_empty z)
  · rintro ⟨hx, hψ⟩
    refine ⟨separationSingletonFn ψ z, ⟨⟨z, hx⟩, rfl⟩, ?_⟩
    simp [separationSingletonFn, hψ]

end Halbeisen

end S_separation_from_replacement

section I3_7

/-!
## Halbeisen 3.7: transfinite recursion theorem

The item says that for every class function `F` on sets there is a class function `G`, unique on the
class `Ω` of ordinals, such that `G α = F (G|α)` for every ordinal `α`, where `G|α` is the set of pairs
`⟨β, G β⟩` with `β ∈ α`. Here a class function is a total map `ZFSet.{u} → ZFSet.{u}` (the convention of
this chapter), `G|α` is the glossary's `ZFSet.graph α G`, and `Ω` is the glossary's `omegaClass`. The
uniqueness clause is stated as agreement on `Ω`: any second function with the same recursion property
agrees with `G` at every ordinal. The statement is made on `ZFSet`, since it is about the members of
ordinals and about sets of pairs.

Not formalized here: the closing "more formal" clause of the item, that the class function `F` and the
class function `G` are given by formulas of the language of set theory (a DEFERRED_META claim about the
formal language, not a statement about sets).

The proof takes the class function `G` to be the glossary's recursion operator `transfiniteRec F`, whose
value at each set satisfies the recursion equation. Uniqueness on the ordinals is proved by `∈`-induction:
if two class functions satisfy the recursion equation, they agree on every member of an ordinal, hence
their graphs over that ordinal coincide, and the recursion equation gives agreement at the ordinal itself.
-/

namespace Halbeisen

universe u

/-- Uniqueness on the ordinals: two class functions with the recursion property agree at every
ordinal, by `∈`-induction on the set. -/
private theorem transfiniteRec_unique_at_ordinal (F : ZFSet.{u} → ZFSet.{u})
    (G' : ZFSet.{u} → ZFSet.{u}) (hG' : ∀ α ∈ omegaClass.{u}, G' α = F (ZFSet.graph α G')) :
    ∀ x : ZFSet.{u}, x.IsOrdinal → G' x = transfiniteRec F x := by
  intro x
  refine ZFSet.mem_wf.induction (C := fun x : ZFSet.{u} => x.IsOrdinal → G' x = transfiniteRec F x) x ?_
  intro x ih hx
  have hmem : ∀ a ∈ x, G' a = transfiniteRec F a := fun a ha => ih a ha (hx.mem ha)
  have hgraph : ZFSet.graph x G' = ZFSet.graph x (transfiniteRec F) := by
    ext p
    rw [ZFSet.mem_graph, ZFSet.mem_graph]
    constructor
    · rintro ⟨a, ha, rfl⟩
      exact ⟨a, ha, by rw [hmem a ha]⟩
    · rintro ⟨a, ha, rfl⟩
      exact ⟨a, ha, by rw [hmem a ha]⟩
  rw [hG' x hx, hgraph, transfiniteRec_eq]

/-- Halbeisen 3.7. Transfinite Recursion: for every class function `F` on pure sets there is a class
function `G` such that `G α = F (G|α)` for every ordinal `α`, and every class function with this property
agrees with `G` on the ordinals. -/
theorem transfinite_recursion (F : ZFSet.{u} → ZFSet.{u}) :
    ∃ G : ZFSet.{u} → ZFSet.{u},
      (∀ α ∈ omegaClass.{u}, G α = F (ZFSet.graph α G)) ∧
        ∀ G' : ZFSet.{u} → ZFSet.{u}, (∀ α ∈ omegaClass.{u}, G' α = F (ZFSet.graph α G')) →
          ∀ α ∈ omegaClass.{u}, G' α = G α := by
  refine ⟨transfiniteRec F, fun α _ => transfiniteRec_eq F α, fun G' hG' α hα => ?_⟩
  exact transfiniteRec_unique_at_ordinal F G' hG' α hα

end Halbeisen

end I3_7

section S_ordinal_addition_noncommutative

/-!
## Halbeisen 3.S.ordinal_addition_noncommutative: addition of ordinals is not commutative

The item points out that ordinal addition fails to be commutative, and gives a pair of ordinals as the example:
adding one to `ω` on the left gives `ω`, while adding it on the right gives a different ordinal. Both claims are
about Mathlib's `Ordinal.{0}`, with `ω` as `Ordinal.omega0`, and the sum is Mathlib's `+`. This is the type level
of the chapter (no sets are inspected), so the statements are not universe-polymorphic. The example is stated
about the named ordinal `ω` and the ordinal `1`; the general claim that addition is not commutative is stated as
its consequence, that not every pair of ordinals commutes.

No degenerate-case hypothesis is needed. The proofs are short: the first conjunct is Mathlib's computation of
`1 + ω`, the second is an order comparison showing `ω < ω + 1`, and the general claim reduces to the example.
-/

namespace Halbeisen

/-- Halbeisen 3.S.ordinal_addition_noncommutative. Adding `1` to `ω` on the left gives `ω`, while adding
`1` on the right gives an ordinal different from `ω`. -/
theorem ordinal_add_noncommutative_example :
    (1 : Ordinal.{0}) + Ordinal.omega0 = Ordinal.omega0 ∧ Ordinal.omega0 + 1 ≠ Ordinal.omega0 := by
  refine ⟨Ordinal.one_add_omega0, fun h => ?_⟩
  have hlt : Ordinal.omega0 < Ordinal.omega0 + 1 := lt_add_one _
  exact hlt.ne h.symm

/-- Halbeisen 3.S.ordinal_addition_noncommutative. Ordinal addition is not commutative: it is not the case
that `a + b = b + a` for all ordinals `a` and `b`, as witnessed by the pair in the example above. -/
theorem not_forall_ordinal_add_comm : ¬ ∀ a b : Ordinal.{0}, a + b = b + a := by
  intro h
  have h1 := h 1 Ordinal.omega0
  rw [Ordinal.one_add_omega0] at h1
  exact (ordinal_add_noncommutative_example.2) h1.symm

end Halbeisen

end S_ordinal_addition_noncommutative

section S_ordinal_multiplication_noncommutative

/-!
## Halbeisen 3.S.ordinal_multiplication_noncommutative: multiplication of ordinals is not commutative

The item points out that ordinal multiplication does not always commute, and gives a pair of ordinals as the
example: multiplying `ω` by `2` on the left gives `ω`, while multiplying on the right gives `ω + ω`, which
differs from `ω`. The example is stated about the named ordinal `ω` (as `Ordinal.omega0`) and the ordinal `2`,
with the product and sum being Mathlib's `*` and `+` on `Ordinal.{0}`. The general claim that multiplication is
not commutative is stated together with the named pair that witnesses it: the pair `ω` and `2` has
`ω * 2 ≠ 2 * ω`, and it is not the case that `a * b = b * a` for all ordinals `a` and `b`.
This is the type level of the chapter (no sets are inspected), so the statements are not universe-polymorphic.

The example is a specific claim about the named pair, so it is stated for that pair. No degenerate-case
hypothesis is needed. The book omits the proof as obvious; here each part is proved from Mathlib's facts: that
`a * ω = ω` for `0 < a < ω`, that `a * 2 = a + a`, and that `ω < ω + ω`, which rules out `ω + ω = ω`.
-/

namespace Halbeisen

universe u

/-- `ω * 2 = ω + ω` and `ω + ω ≠ ω`, so `ω * 2 ≠ 2 * ω`. Stated in every universe, since the second theorem
below uses it in the universe of the statement. -/
private theorem omega0_mul_two_ne_two_mul_omega0 :
    (Ordinal.omega0 * 2 : Ordinal.{u}) ≠ 2 * Ordinal.omega0 := by
  rw [Ordinal.mul_two, Ordinal.mul_omega0 (by norm_num) (Ordinal.ofNat_lt_omega0 2)]
  intro h
  have hlt : (Ordinal.omega0 : Ordinal.{u}) < Ordinal.omega0 + Ordinal.omega0 :=
    lt_add_of_pos_right _ Ordinal.omega0_pos
  exact hlt.ne h.symm

/-- Halbeisen 3.S.ordinal_multiplication_noncommutative. Multiplying `ω` by `2` on the left gives `ω`, while
multiplying on the right gives `ω + ω`, and `ω + ω` is different from `ω`. -/
theorem ordinal_mul_noncommutative_example :
    (2 : Ordinal.{0}) * Ordinal.omega0 = Ordinal.omega0 ∧
      Ordinal.omega0 * 2 = Ordinal.omega0 + Ordinal.omega0 ∧
      Ordinal.omega0 + Ordinal.omega0 ≠ Ordinal.omega0 := by
  refine ⟨Ordinal.mul_omega0 (by norm_num) (Ordinal.ofNat_lt_omega0 2), Ordinal.mul_two _, ?_⟩
  intro h
  have hlt : Ordinal.omega0 < Ordinal.omega0 + Ordinal.omega0 :=
    lt_add_of_pos_right _ Ordinal.omega0_pos
  exact hlt.ne h.symm

/-- Halbeisen 3.S.ordinal_multiplication_noncommutative. Ordinal multiplication is not commutative: the named
pair `ω` and `2` has `ω * 2 ≠ 2 * ω`, so it is not the case that `a * b = b * a` for all ordinals `a` and `b`. -/
theorem not_forall_ordinal_mul_comm :
    Ordinal.omega0 * 2 ≠ 2 * Ordinal.omega0 ∧ ¬ ∀ a b : Ordinal.{0}, a * b = b * a := by
  exact ⟨omega0_mul_two_ne_two_mul_omega0, fun h => omega0_mul_two_ne_two_mul_omega0 (h _ _)⟩

end Halbeisen

end S_ordinal_multiplication_noncommutative

section S_ordinal_exponentiation_example

/-!
## Halbeisen 3.S.ordinal_exponentiation_example: the ordinal power of two to the power omega

This item is an example, stated without a proof in the book. It records that raising the ordinal two to the
ordinal omega, using ordinal exponentiation, gives omega again. The statement is about Mathlib's
`Ordinal.{u}`, with `ω` as `Ordinal.omega0` and the power as Mathlib's `^`. This is the type level of the
chapter (no sets are inspected). The example is stated about the named ordinals `2` and `ω`.

The book's second sentence is a remark that this power must not be confused with cardinal exponentiation,
which the book defines later; it asserts nothing that can be stated here, so it is not formalized as a
claim. No claim of this item is deferred.

Convention: the book's exponentiation is defined by recursion, and Mathlib's `^` agrees with it for a
non-zero base. The base here is `2`, which is non-zero, so the statement is the book's claim.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.ordinal_exponentiation_example. Raising the ordinal two to the power omega, in the sense
of ordinal exponentiation, gives omega. -/
theorem ordinal_two_pow_omega : (2 : Ordinal.{u}) ^ Ordinal.omega0.{u} = Ordinal.omega0.{u} :=
  Ordinal.opow_omega0 one_lt_two (Ordinal.ofNat_lt_omega0 2)

end Halbeisen

end S_ordinal_exponentiation_example

section I3_8

/-!
## Halbeisen 3.8: addition, multiplication and exponentiation of ordinals

The item says that the three ordinal operations are well-defined binary operations on the ordinals. Each
operation is defined by recursion on its second argument, through the book's clauses (the glossary
predicates `IsOrdinalAddClauses`, `IsOrdinalMulClauses` and `IsOrdinalPowClauses`). We read "well-defined"
as existence and uniqueness of an operation satisfying those clauses. For addition and multiplication the
statements say that this unique operation is Mathlib's `+` and `*`. For exponentiation the book's clauses
give `0 ^ ω = 1` (the limit clause takes the supremum of the values `0 ^ n`, which include `0 ^ 0 = 1`),
whereas Mathlib's `^` gives `0` at base `0` and a limit. So the statements say that the book's operation is
unique and agrees with Mathlib's `^` whenever the base is non-zero, and do not claim that Mathlib's `^`
satisfies the clauses at base `0`. The class of all ordinals is the type `Ordinal.{u}` here, as in the
glossary. Existence and uniqueness are proved here by transfinite induction on the second argument, which
is the content of the book's appeal to the Transfinite Recursion Theorem: two operations satisfying the
clauses agree at every second argument. Existence for addition and multiplication is witnessed by Mathlib's
operations, and existence for exponentiation by an explicit operation that agrees with Mathlib's `^` at
non-zero base. No part of the item is deferred.
-/

namespace Halbeisen

universe u

/-- Two binary operations on the ordinals are equal as soon as they agree at a second argument whenever they
agree at all smaller second arguments (transfinite induction on the second argument). -/
private theorem eq_of_step {f g : Ordinal.{u} → Ordinal.{u} → Ordinal.{u}}
    (hstep : ∀ a b, (∀ d, d < b → f a d = g a d) → f a b = g a b) : f = g := by
  funext a b
  induction b using WellFoundedLT.induction with
  | ind j ih => exact hstep a j ih

/-- Two operations satisfying the addition clauses are equal. -/
private theorem add_clauses_unique {f g : Ordinal.{u} → Ordinal.{u} → Ordinal.{u}}
    (hf : IsOrdinalAddClauses f) (hg : IsOrdinalAddClauses g) : f = g := by
  refine eq_of_step fun a j ih => ?_
  obtain ⟨hf0, hfs, hfl⟩ := hf
  obtain ⟨hg0, hgs, hgl⟩ := hg
  rcases Ordinal.zero_or_succ_or_isSuccLimit j with rfl | ⟨c, rfl⟩ | hj
  · rw [hf0, hg0]
  · rw [hfs, hgs, ih c (Order.lt_succ c)]
  · rw [hfl a j hj, hgl a j hj]
    exact iSup_congr fun d => ih _ d.2

/-- Two operations satisfying the multiplication clauses are equal. -/
private theorem mul_clauses_unique {f g : Ordinal.{u} → Ordinal.{u} → Ordinal.{u}}
    (hf : IsOrdinalMulClauses f) (hg : IsOrdinalMulClauses g) : f = g := by
  refine eq_of_step fun a j ih => ?_
  obtain ⟨hf0, hfs, hfl⟩ := hf
  obtain ⟨hg0, hgs, hgl⟩ := hg
  rcases Ordinal.zero_or_succ_or_isSuccLimit j with rfl | ⟨c, rfl⟩ | hj
  · rw [hf0, hg0]
  · rw [hfs, hgs, ih c (Order.lt_succ c)]
  · rw [hfl a j hj.isSuccPrelimit, hgl a j hj.isSuccPrelimit]
    exact iSup_congr fun d => ih _ d.2

/-- Two operations satisfying the exponentiation clauses are equal. -/
private theorem pow_clauses_unique {f g : Ordinal.{u} → Ordinal.{u} → Ordinal.{u}}
    (hf : IsOrdinalPowClauses f) (hg : IsOrdinalPowClauses g) : f = g := by
  refine eq_of_step fun a j ih => ?_
  obtain ⟨hf0, hfs, hfl⟩ := hf
  obtain ⟨hg0, hgs, hgl⟩ := hg
  rcases Ordinal.zero_or_succ_or_isSuccLimit j with rfl | ⟨c, rfl⟩ | hj
  · rw [hf0, hg0]
  · rw [hfs, hgs, ih c (Order.lt_succ c)]
  · rw [hfl a j hj, hgl a j hj]
    exact iSup_congr fun d => ih _ d.2

open scoped Classical in
/-- The operation used as the witness for exponentiation: it is Mathlib's `^` at non-zero base, and at
base `0` it takes the value `0` at successors and `1` at zero and at limits, as the book's clauses require. -/
private noncomputable def powWitness (a b : Ordinal.{u}) : Ordinal.{u} :=
  if a = 0 then (if ∃ c : Ordinal.{u}, Order.succ c = b then 0 else 1) else a ^ b

/-- The witness satisfies the book's clauses for exponentiation. -/
private theorem powWitness_of_ne_zero (a b : Ordinal.{u}) (ha : a ≠ 0) : powWitness a b = a ^ b := by
  simp [powWitness, ha]

/-- No successor is the zero ordinal. -/
private theorem succ_ne_zero_ordinal (c : Ordinal.{u}) : Order.succ c ≠ 0 :=
  fun hc => Order.succ_ne_bot c (hc.trans Ordinal.bot_eq_zero.symm)

/-- No ordinal `c` has successor `0`, so the zero ordinal is not a successor. -/
private theorem not_exists_succ_eq_zero : ¬ ∃ c : Ordinal.{u}, Order.succ c = 0 :=
  fun ⟨c, hc⟩ => succ_ne_zero_ordinal c hc

/-- The witness takes only the values `0` and `1` at base `0`. -/
private theorem powWitness_zero_base_le_one (x : Ordinal.{u}) : powWitness 0 x ≤ 1 := by
  unfold powWitness
  split_ifs <;> simp_all

private theorem powWitness_clauses : IsOrdinalPowClauses (powWitness.{u}) := by
  have hp : ∀ a b : Ordinal.{u}, a ≠ 0 → powWitness a b = a ^ b := powWitness_of_ne_zero
  refine ⟨fun a => ?_, fun a b => ?_, fun a b hb => ?_⟩
  · by_cases ha : a = 0
    · subst ha
      simp only [powWitness, ↓reduceIte, not_exists_succ_eq_zero]
    · rw [hp a 0 ha]
      exact (ordinal_pow_clauses_of_ne_zero ha).1
  · by_cases ha : a = 0
    · subst ha
      have hex : ∃ c : Ordinal.{u}, Order.succ c = Order.succ b := ⟨b, rfl⟩
      have h1 : powWitness 0 (Order.succ b) = 0 := by
        simp only [powWitness, ↓reduceIte, hex]
      rw [h1, mul_zero]
    · rw [hp a _ ha, hp a b ha]
      exact (ordinal_pow_clauses_of_ne_zero ha).2.1 b
  · by_cases ha : a = 0
    · subst ha
      have hnot : ¬ ∃ c : Ordinal.{u}, Order.succ c = b := by
        rintro ⟨c, rfl⟩
        exact Order.not_isSuccLimit_succ c hb
      have hval : powWitness 0 b = 1 := by
        simp only [powWitness, ↓reduceIte, hnot]
      have h00 : powWitness 0 0 = 1 := by
        simp only [powWitness, ↓reduceIte, not_exists_succ_eq_zero]
      have hbdd : BddAbove (Set.range fun d : Set.Iio b => powWitness 0 (d : Ordinal.{u})) :=
        ⟨1, by rintro _ ⟨d, rfl⟩; exact powWitness_zero_base_le_one _⟩
      rw [hval]
      refine le_antisymm ?_ ?_
      · exact le_ciSup_of_le hbdd (⟨0, hb.pos⟩ : Set.Iio b) h00.symm.le
      · exact ciSup_le' fun d => powWitness_zero_base_le_one _
    · simp only [hp _ _ ha]
      exact (ordinal_pow_clauses_of_ne_zero ha).2.2 b hb

/-- Two operations satisfying the exponentiation clauses are equal to the witness. -/
private theorem pow_clauses_eq_witness {f : Ordinal.{u} → Ordinal.{u} → Ordinal.{u}}
    (hf : IsOrdinalPowClauses f) : f = powWitness.{u} :=
  pow_clauses_unique hf powWitness_clauses

/-- Halbeisen 3.8 (addition). There is exactly one binary operation on the ordinals that satisfies the
book's clauses for addition. -/
theorem ordinal_addition_exists_unique_operation :
    ∃! f : Ordinal.{u} → Ordinal.{u} → Ordinal.{u}, IsOrdinalAddClauses f :=
  ⟨(· + ·), ordinal_add_clauses, fun _ hf => add_clauses_unique hf ordinal_add_clauses⟩

/-- Halbeisen 3.8 (addition). The operation with the book's clauses for addition is Mathlib's addition,
and no other operation satisfies those clauses. -/
theorem ordinal_addition_is_mathlib_addition :
    IsOrdinalAddClauses (· + ·) ∧
      ∀ f : Ordinal.{u} → Ordinal.{u} → Ordinal.{u}, IsOrdinalAddClauses f → f = (· + ·) :=
  ⟨ordinal_add_clauses, fun _ hf => add_clauses_unique hf ordinal_add_clauses⟩

/-- Halbeisen 3.8 (multiplication). There is exactly one binary operation on the ordinals that satisfies
the book's clauses for multiplication. -/
theorem ordinal_multiplication_exists_unique_operation :
    ∃! f : Ordinal.{u} → Ordinal.{u} → Ordinal.{u}, IsOrdinalMulClauses f :=
  ⟨(· * ·), ordinal_mul_clauses, fun _ hf => mul_clauses_unique hf ordinal_mul_clauses⟩

/-- Halbeisen 3.8 (multiplication). The operation with the book's clauses for multiplication is Mathlib's
multiplication, and no other operation satisfies those clauses. -/
theorem ordinal_multiplication_is_mathlib_multiplication :
    IsOrdinalMulClauses (· * ·) ∧
      ∀ f : Ordinal.{u} → Ordinal.{u} → Ordinal.{u}, IsOrdinalMulClauses f → f = (· * ·) :=
  ⟨ordinal_mul_clauses, fun _ hf => mul_clauses_unique hf ordinal_mul_clauses⟩

/-- Halbeisen 3.8 (exponentiation). There is exactly one binary operation on the ordinals that satisfies
the book's clauses for exponentiation. -/
theorem ordinal_exponentiation_exists_unique_operation :
    ∃! f : Ordinal.{u} → Ordinal.{u} → Ordinal.{u}, IsOrdinalPowClauses f :=
  ⟨powWitness, powWitness_clauses, fun _ hf => pow_clauses_eq_witness hf⟩

/-- Halbeisen 3.8 (exponentiation). Every operation satisfying the book's clauses for exponentiation agrees
with Mathlib's exponentiation whenever the base is non-zero. -/
theorem ordinal_exponentiation_agrees_with_mathlib_of_ne_zero :
    ∀ f : Ordinal.{u} → Ordinal.{u} → Ordinal.{u}, IsOrdinalPowClauses f →
      ∀ a b : Ordinal.{u}, a ≠ 0 → f a b = a ^ b := by
  intro f hf a b ha
  rw [pow_clauses_eq_witness hf]
  exact powWitness_of_ne_zero a b ha

end Halbeisen

end I3_8

section I3_9

/-!
## Halbeisen 3.9: associativity of ordinal addition and multiplication

The item says that the two ordinal operations of addition and multiplication, as defined by the
book's recursive clauses, are associative. The operations are rendered by Mathlib's `+` and `*` on
`Ordinal.{u}`; the glossary's clause bridges (`ordinal_add_clauses`, `ordinal_mul_clauses`) identify
them with the book's operations. The identification relies on the uniqueness part of the book's
operation definitions (item 3.8), which this file does not restate. Both claims are stated, although
the book proves only the addition case and leaves multiplication to the reader. Both are proved by
citing Mathlib's associativity lemmas for its ordinal operations, rather than by reproducing the
book's induction on the third argument; the glossary bridges make these the book's operations.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.9. Ordinal addition is associative: for all ordinals `α`, `β`, `γ`, the sums
`(α + β) + γ` and `α + (β + γ)` agree. -/
theorem ordinal_add_assoc (α β γ : Ordinal.{u}) : (α + β) + γ = α + (β + γ) :=
  add_assoc α β γ

/-- Halbeisen 3.9. Ordinal multiplication is associative: for all ordinals `α`, `β`, `γ`, the products
`(α * β) * γ` and `α * (β * γ)` agree. -/
theorem ordinal_mul_assoc (α β γ : Ordinal.{u}) : (α * β) * γ = α * (β * γ) :=
  mul_assoc α β γ

end Halbeisen

end I3_9

section I3_10

/-!
## Halbeisen 3.10: the value at ω of the transitive-closure recursion

For a set `S`, the value at the set `ω` of the class function `G_S` defined by transfinite recursion
from the glossary's `F_S` (`transClosureG S`) is the smallest transitive set containing `S`: it is
transitive, contains `S`, and lies inside every transitive set that contains `S`. The statement
identifies it with the transitive closure `TC(S)` (the glossary's `transitiveClosure S`). Both parts
are stated on `ZFSet`, since they concern the membership structure of particular pure sets; `ω` is the
glossary's set `ZFSet.omega`.

The item is stated in two theorems: the identification `G_S(ω) = TC(S)`, and the smallest-transitive-set
description of `G_S(ω)` that the item's opening clause gives. Both are stated for every set `S`, with no
hypothesis added or omitted. The proof computes `G_S(ω)` as the union of the iterated unions of `S`, using the recursion
equations at the natural numbers and at `ω`, and shows that this union is the smallest transitive set
containing `S`.

The item has no deferred parts.
-/

namespace Halbeisen

universe u

/-! ### Proof helpers

Write `G` for `transClosureG S`. At each natural number `n`, the recursion gives `G(n) = ⋃^n S`, the `n`-fold
union of `S`, and at `ω` the value is the union of the values `G(n)` over the members `n` of `ω`. Every
transitive set that contains `S` contains each `⋃^n S`, so the union of all of them is the smallest
transitive set containing `S`. -/

/-- The graph of `G` over `α` is a function from `α` to the set of values of `G` on `α`. -/
private theorem i3_10_isFunc_graph (α : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u}) :
    ZFSet.IsFunc α (ZFSet.range fun a : α => G a.1) (ZFSet.graph α G) := by
  rw [ZFSet.isFunc_iff_exists]
  exact ⟨fun a => ⟨G a.1, ZFSet.mem_range.2 ⟨a, rfl⟩⟩, rfl⟩

/-- The graph of `G` over `α` is a function in the book's sense. -/
private theorem i3_10_isFunction_graph (α : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u}) :
    ZFSet.IsFunction (ZFSet.graph α G) :=
  ⟨_, _, i3_10_isFunc_graph α G⟩

/-- The domain of the graph of `G` over `α` is `α`. -/
private theorem i3_10_dom_graph (α : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u}) :
    ZFSet.dom (ZFSet.graph α G) = α :=
  ZFSet.dom_eq_of_isFunc (i3_10_isFunc_graph α G)

/-- The value of the graph of `G` over `α` at a member `a` of `α` is `G a`. -/
private theorem i3_10_app_graph {α : ZFSet.{u}} {G : ZFSet.{u} → ZFSet.{u}} {a : ZFSet.{u}}
    (ha : a ∈ α) : ZFSet.app (ZFSet.graph α G) a = G a :=
  ZFSet.app_eq_of_pair_mem (i3_10_isFunc_graph α G) (ZFSet.mem_graph.2 ⟨a, ha, rfl⟩)

/-- The union of the successor of a transitive set is the set itself. -/
private theorem i3_10_sUnion_succ {x : ZFSet.{u}} (hx : x.IsTransitive) :
    ZFSet.sUnion (ZFSet.succ x) = x := by
  rw [ZFSet.succ_eq_insert]
  ext z
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨w, hw, hz⟩
    rcases ZFSet.mem_insert_iff.1 hw with rfl | hw
    · exact hz
    · exact (transitive_set_iff x).1 hx w hw hz
  · intro hz
    exact ⟨x, by simp, hz⟩

/-- The von Neumann set of a natural number is an ordinal. -/
private theorem i3_10_natSet_isOrdinal (n : ℕ) : (natSet.{u} n).IsOrdinal := by
  unfold natSet
  exact ZFSet.isOrdinal_toZFSet _

/-- The union of the natural number `n + 1` is `n`. -/
private theorem i3_10_sUnion_natSet_succ (n : ℕ) :
    ZFSet.sUnion (natSet.{u} (n + 1)) = natSet.{u} n := by
  rw [natSet_succ, i3_10_sUnion_succ (i3_10_natSet_isOrdinal n).isTransitive]

/-- The value of `G_S` at the natural number `0` is `S`. -/
private theorem i3_10_G_natSet_zero (S : ZFSet.{u}) :
    transClosureG S (natSet.{u} 0) = S := by
  rw [transClosureG_eq]
  have hg : ZFSet.graph (natSet.{u} 0) (transClosureG S) = ∅ := by
    ext p
    rw [ZFSet.mem_graph]
    constructor
    · rintro ⟨a, ha, -⟩
      rw [natSet_zero] at ha
      exact absurd ha (ZFSet.notMem_empty a)
    · intro hp
      exact absurd hp (ZFSet.notMem_empty p)
  unfold transClosureF stepFun
  rw [ite_eq_right (not_not.2 (i3_10_isFunction_graph _ _)), ite_eq_left hg]

/-- The value of `G_S` at the successor `n + 1` of a natural number is the union of its value at `n`. -/
private theorem i3_10_G_natSet_succ (S : ZFSet.{u}) (n : ℕ) :
    transClosureG S (natSet.{u} (n + 1)) = ZFSet.sUnion (transClosureG S (natSet.{u} n)) := by
  rw [transClosureG_eq]
  have hmem : natSet.{u} n ∈ natSet.{u} (n + 1) :=
    (natSet_mem_natSet_iff n (n + 1)).2 (Nat.lt_succ_self n)
  have hne : ZFSet.graph (natSet.{u} (n + 1)) (transClosureG S) ≠ ∅ := by
    intro h
    have hp : ZFSet.pair (natSet.{u} n) (transClosureG S (natSet.{u} n)) ∈
        ZFSet.graph (natSet.{u} (n + 1)) (transClosureG S) :=
      ZFSet.mem_graph.2 ⟨natSet.{u} n, hmem, rfl⟩
    rw [h] at hp
    exact ZFSet.notMem_empty _ hp
  have hcond : ZFSet.dom (ZFSet.graph (natSet.{u} (n + 1)) (transClosureG S)) =
        ZFSet.succ (ZFSet.sUnion (ZFSet.dom (ZFSet.graph (natSet.{u} (n + 1)) (transClosureG S)))) ∧
      (ZFSet.sUnion (ZFSet.dom (ZFSet.graph (natSet.{u} (n + 1)) (transClosureG S)))).IsOrdinal := by
    rw [i3_10_dom_graph, i3_10_sUnion_natSet_succ, natSet_succ]
    exact ⟨rfl, i3_10_natSet_isOrdinal n⟩
  unfold transClosureF stepFun
  rw [ite_eq_right (not_not.2 (i3_10_isFunction_graph _ _)), ite_eq_right hne,
    ite_eq_left hcond, i3_10_dom_graph, i3_10_sUnion_natSet_succ, i3_10_app_graph hmem]

/-- The value of `G_S` at the natural number `n` is the `n`-fold union of `S`. -/
private theorem i3_10_G_natSet (S : ZFSet.{u}) (n : ℕ) :
    transClosureG S (natSet.{u} n) = (ZFSet.sUnion)^[n] S := by
  induction n with
  | zero => exact i3_10_G_natSet_zero S
  | succ k ih => rw [i3_10_G_natSet_succ, ih, Function.iterate_succ_apply']

/-- The set `ω` is a limit ordinal: it is an ordinal and it is not a successor ordinal. -/
private theorem i3_10_isLimitOrdinal_omega : IsLimitOrdinal.{u} ZFSet.omega := by
  have hord : ZFSet.omega.{u}.IsOrdinal := by
    rw [omega_eq]
    exact ZFSet.isOrdinal_toZFSet _
  refine ⟨hord, fun h => ?_⟩
  rw [isSuccessorOrdinal_iff] at h
  obtain ⟨-, b, hb⟩ := h
  rw [omega_eq, Ordinal.rank_toZFSet] at hb
  exact Ordinal.isSuccLimit_omega0.succ_ne b (by rw [Order.succ_eq_add_one]; exact hb.symm)

/-- The value of `G_S` at `ω` is the union of the values `G_S(n)` over the members `n` of `ω`. -/
private theorem i3_10_G_omega (S : ZFSet.{u}) :
    transClosureG S ZFSet.omega = ZFSet.sUnion
      (ZFSet.funImage (ZFSet.graph ZFSet.omega (transClosureG S)) ZFSet.omega) := by
  rw [transClosureG_eq]
  have hlim := i3_10_isLimitOrdinal_omega
  have hne : ZFSet.omega.{u} ≠ ∅ := by
    intro h
    have h0 : (∅ : ZFSet.{u}) ∈ ZFSet.omega := ZFSet.omega_zero
    rw [h] at h0
    exact ZFSet.notMem_empty _ h0
  have hxne : ZFSet.graph ZFSet.omega (transClosureG S) ≠ ∅ := by
    intro h
    have hp : ZFSet.pair (∅ : ZFSet.{u}) (transClosureG S ∅) ∈
        ZFSet.graph ZFSet.omega (transClosureG S) :=
      ZFSet.mem_graph.2 ⟨∅, ZFSet.omega_zero, rfl⟩
    rw [h] at hp
    exact ZFSet.notMem_empty _ hp
  have c1 : ¬ (ZFSet.dom (ZFSet.graph ZFSet.omega (transClosureG S)) =
        ZFSet.succ (ZFSet.sUnion (ZFSet.dom (ZFSet.graph ZFSet.omega (transClosureG S)))) ∧
      (ZFSet.sUnion (ZFSet.dom (ZFSet.graph ZFSet.omega (transClosureG S)))).IsOrdinal) := by
    rw [i3_10_dom_graph]
    rintro ⟨h1, h2⟩
    exact hlim.2 ⟨hlim.1, _, h2, h1⟩
  have c2 : IsLimitOrdinal (ZFSet.dom (ZFSet.graph ZFSet.omega (transClosureG S))) ∧
      ZFSet.dom (ZFSet.graph ZFSet.omega (transClosureG S)) ≠ ∅ := by
    rw [i3_10_dom_graph]
    exact ⟨hlim, hne⟩
  unfold transClosureF stepFun
  rw [ite_eq_right (not_not.2 (i3_10_isFunction_graph _ _)), ite_eq_right hxne,
    ite_eq_right c1, ite_eq_left c2,
    i3_10_dom_graph]

/-- A set `x` lies in `G_S(ω)` exactly when it lies in some `n`-fold union `⋃^n S`. -/
private theorem i3_10_mem_G_omega_iff (S x : ZFSet.{u}) :
    x ∈ transClosureG S ZFSet.omega ↔ ∃ k : ℕ, x ∈ (ZFSet.sUnion)^[k] S := by
  have hf := i3_10_isFunc_graph ZFSet.omega (transClosureG S)
  have hsub : ZFSet.omega.{u} ⊆ ZFSet.omega := fun _ h => h
  rw [i3_10_G_omega, ZFSet.mem_sUnion]
  constructor
  · rintro ⟨y, hy, hxy⟩
    obtain ⟨n, hn, rfl⟩ := (ZFSet.mem_funImage_iff_app hf hsub).1 hy
    rw [i3_10_app_graph hn] at hxy
    obtain ⟨k, rfl⟩ := mem_omega_iff.1 hn
    rw [i3_10_G_natSet] at hxy
    exact ⟨k, hxy⟩
  · rintro ⟨k, hk⟩
    have hkω : natSet.{u} k ∈ ZFSet.omega := natSet_isNaturalSet k
    refine ⟨transClosureG S (natSet.{u} k),
      (ZFSet.mem_funImage_iff_app hf hsub).2 ⟨natSet.{u} k, hkω, i3_10_app_graph hkω⟩, ?_⟩
    rw [i3_10_G_natSet]
    exact hk

/-- Every transitive set containing `S` contains each `n`-fold union `⋃^n S`. -/
private theorem i3_10_iterate_subset {S T : ZFSet.{u}} (hST : S ⊆ T) (hT : T.IsTransitive)
    (k : ℕ) : (ZFSet.sUnion)^[k] S ⊆ T := by
  induction k with
  | zero => exact hST
  | succ k ih =>
    rw [Function.iterate_succ_apply']
    intro x hx
    obtain ⟨z, hz, hxz⟩ := ZFSet.mem_sUnion.1 hx
    exact (transitive_set_iff T).1 hT z (ih hz) hxz

/-- The value `G_S(ω)` is the smallest transitive set containing `S`. -/
private theorem i3_10_smallest (S : ZFSet.{u}) :
    S ⊆ transClosureG S ZFSet.omega ∧ (transClosureG S ZFSet.omega).IsTransitive ∧
      ∀ T : ZFSet.{u}, S ⊆ T → T.IsTransitive → transClosureG S ZFSet.omega ⊆ T := by
  refine ⟨?_, ?_, ?_⟩
  · intro x hx
    exact (i3_10_mem_G_omega_iff S x).2 ⟨0, hx⟩
  · rw [transitive_set_iff]
    intro y hy x hx
    obtain ⟨k, hk⟩ := (i3_10_mem_G_omega_iff S y).1 hy
    refine (i3_10_mem_G_omega_iff S x).2 ⟨k + 1, ?_⟩
    rw [Function.iterate_succ_apply']
    exact ZFSet.mem_sUnion.2 ⟨y, hk, hx⟩
  · intro T hST hT x hx
    obtain ⟨k, hk⟩ := (i3_10_mem_G_omega_iff S x).1 hx
    exact i3_10_iterate_subset hST hT k hk

/-- Halbeisen 3.10. For every set `S`, the value at `ω` of the recursion `G_S` is the transitive
closure of `S`. -/
theorem transClosureG_omega_eq_transitiveClosure (S : ZFSet.{u}) :
    transClosureG S ZFSet.omega = transitiveClosure S := by
  ext x
  constructor
  · intro hx
    exact (i3_10_smallest S).2.2 _ (subset_transitiveClosure S)
      (isTransitive_transitiveClosure S) hx
  · intro hx
    exact transitiveClosure_subset (i3_10_smallest S).1 (i3_10_smallest S).2.1 hx

/-- Halbeisen 3.10. For every set `S`, the value at `ω` of the recursion `G_S` contains `S`, is
transitive, and is contained in every transitive set that contains `S`; that is, it is the smallest
transitive set containing `S`. -/
theorem transClosureG_omega_isSmallestTransitive (S : ZFSet.{u}) :
    S ⊆ transClosureG S ZFSet.omega ∧ (transClosureG S ZFSet.omega).IsTransitive ∧
      ∀ T : ZFSet.{u}, S ⊆ T → T.IsTransitive → transClosureG S ZFSet.omega ⊆ T :=
  i3_10_smallest S

end Halbeisen

end I3_10

section S_no_infinite_descending

/-!
## Halbeisen 3.S.no_infinite_descending: no infinite descending membership sequence

This item records a consequence of the Axiom of Foundation: there is no sequence of pure sets in which each term
is a member of the previous one, indefinitely. The formalization states the conclusion alone, as a claim about
all sequences `f : ℕ → ZFSet` of pure sets, with the descent written as `f (n + 1) ∈ f n` for every `n`. The
Axiom of Foundation is not a hypothesis of the statement: it is available in the glossary as `ZFAx.Foundation`,
and the proof uses it. The argument passes to the set of the terms of the sequence and applies Foundation to
that set; this is carried out directly. No claim of the item
is deferred.

Reading note: the book's sentence is read as a claim about every sequence of sets, not about a sequence given
in advance. The statement is true in `ZFSet`, since Foundation holds there (`ZFAx.foundation_holds`).
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.no_infinite_descending. There is no sequence of pure sets whose consecutive terms descend
by membership at every step. -/
theorem no_infinite_descending_sequence :
    ¬ ∃ f : ℕ → ZFSet.{u}, ∀ n : ℕ, f (n + 1) ∈ f n := by
  rintro ⟨f, hf⟩
  -- The set of terms of the sequence is nonempty, so Foundation gives a term `f n` that is disjoint from it.
  obtain ⟨y, hy, hdisj⟩ := ZFAx.foundation_holds (ZFSet.range f) ⟨f 0, ZFSet.mem_range_self 0⟩
  obtain ⟨n, rfl⟩ := ZFSet.mem_range.1 hy
  -- The next term lies in `f n` and in the set of terms, contradicting disjointness.
  have hmem : f (n + 1) ∈ f n ∩ ZFSet.range f :=
    ZFSet.mem_inter.2 ⟨hf n, ZFSet.mem_range_self (f := f) (n + 1)⟩
  rw [hdisj] at hmem
  exact ZFSet.notMem_empty _ hmem

end Halbeisen

end S_no_infinite_descending

section S_no_self_membership_or_cycles

/-!
## Halbeisen 3.S.no_self_membership_or_cycles: no set is a member of itself, and there are no membership cycles

This item states two consequences of the Axiom of Foundation for sets. The first says that no set is a member of
itself. The second says that no finite cycle of memberships exists: there is no list of sets in which each member
belongs to the next and the last belongs to the first. The formalization states the two claims as separate
theorems about pure sets `ZFSet.{u}`. The cycle claim is stated for every length `n`; the case `n = 0` is the
self-membership claim, so the two theorems overlap there, and that is intended. The Axiom of Foundation is not
taken as a hypothesis, because it holds in `ZFSet` and both claims are unconditional. The book's remark that the
second claim is proved by considering a suitable finite set, and the remark that an infinite descending
sequence can be excluded under the Axiom of Choice, are comments and not claims, so they are not formalized.
Nothing from the item is deferred.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.no_self_membership_or_cycles. No pure set is a member of itself. -/
theorem no_self_membership (x : ZFSet.{u}) : x ∉ x := by
  intro h
  -- A minimal element of the singleton `{x}` for membership must be `x` itself, and it has
  -- no member in `{x}`, yet `x ∈ x` says it does.
  obtain ⟨m, hm, hmin⟩ := ZFSet.mem_wf.has_min {x} (Set.singleton_nonempty x)
  rw [Set.mem_singleton_iff] at hm
  exact hmin x (Set.mem_singleton x) (by rw [hm]; exact h)

/-- Halbeisen 3.S.no_self_membership_or_cycles. For every natural number `n` and every list
`x₀, …, xₙ` of pure sets, it is not the case that each `xᵢ` is a member of `xᵢ₊₁` for `i < n`
while `xₙ` is a member of `x₀`. -/
theorem no_membership_cycle (n : ℕ) (f : Fin (n + 1) → ZFSet.{u}) :
    ¬ ((∀ i : Fin n, f i.castSucc ∈ f i.succ) ∧ f (Fin.last n) ∈ f 0) := by
  rintro ⟨h, hlast⟩
  -- Take a membership-minimal element `f j` among the values of `f`. Its predecessor in the
  -- cycle is a value of `f` that is a member of `f j`, which is impossible.
  obtain ⟨m, ⟨j, rfl⟩, hmin⟩ := ZFSet.mem_wf.has_min (Set.range f) ⟨f 0, 0, rfl⟩
  rcases Fin.eq_zero_or_eq_succ j with rfl | ⟨k, rfl⟩
  · exact hmin (f (Fin.last n)) ⟨_, rfl⟩ hlast
  · exact hmin (f k.castSucc) ⟨_, rfl⟩ (h k)

end Halbeisen

end S_no_self_membership_or_cycles

section S_v_alpha_set_by_recursion

/-!
## Halbeisen 3.S.v_alpha_set_by_recursion: the stages of the cumulative hierarchy by recursion

The item applies the transfinite recursion theorem to the class function `F` of the cumulative hierarchy,
which is the glossary's `cumulativeStep`. It makes three claims. First, there is a class function `G` on
the ordinals that satisfies the recursion `G α = F (G|α)` at every ordinal `α`, and it is unique on the
ordinals. Second, every class function with this recursion sends each ordinal `α` to the stage `V_α`,
which is the glossary's `vLevel α`. Third, each stage `V_α` is a set. The first claim is the transfinite
recursion theorem (item 3.7) for `cumulativeStep`; here it is obtained from the glossary's operator of
`∈`-recursion, `transfiniteRec`. The restriction
`G|α` is the glossary's `ZFSet.graph α G`. The stage `V_α` is indexed by an ordinal, so each claim about it
carries the hypothesis that `α` is an ordinal. The class of ordinals is quantified through the predicate
`IsOrdinal`. Each claim is a claim about pure sets, so it is stated on `ZFSet.{u}`. The third claim is a
set-level statement: the class of members of `V_α` is a set. The book derives it from the Axiom Schema of
Replacement, but in the glossary's `ZFSet` it holds by construction, so no separate hypothesis is needed.

The identification of the recursion's solution with the stages is stated for every class function
satisfying the recursion on the ordinals. By the uniqueness claim this covers the book's `G`.

Nothing in this item is left unformalized: the item has no deferred part.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.v_alpha_set_by_recursion. helper: the graph of a class function over a set is a
set-level function on that set, with values in the range of the graph. -/
private theorem isFunc_graph (α : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u}) :
    ZFSet.IsFunc α (ZFSet.ran (ZFSet.graph α G)) (ZFSet.graph α G) := by
  refine ⟨fun p hp => ?_, fun z hz => ⟨G z, ZFSet.mem_graph.2 ⟨z, hz, rfl⟩, fun w hw => ?_⟩⟩
  · obtain ⟨a, ha, rfl⟩ := ZFSet.mem_graph.1 hp
    exact ZFSet.pair_mem_prod.2 ⟨ha, ZFSet.mem_ran_iff.2 ⟨a, ZFSet.mem_graph.2 ⟨a, ha, rfl⟩⟩⟩
  · obtain ⟨a, ha, hpa⟩ := ZFSet.mem_graph.1 hw
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.1 hpa
    subst h1
    exact h2

/-- Halbeisen 3.S.v_alpha_set_by_recursion. helper: the domain of the graph of `G` over `α` is `α`. -/
private theorem dom_graph (α : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u}) :
    ZFSet.dom (ZFSet.graph α G) = α :=
  ZFSet.dom_eq_of_isFunc (isFunc_graph α G)

/-- Halbeisen 3.S.v_alpha_set_by_recursion. helper: the graph of a class function over a set is a
set-level function. -/
private theorem isFunction_graph (α : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u}) :
    ZFSet.IsFunction (ZFSet.graph α G) :=
  ⟨α, _, isFunc_graph α G⟩

/-- Halbeisen 3.S.v_alpha_set_by_recursion. helper: the value of the graph of `G` over `α` at a member
`a` of `α` is `G a`. -/
private theorem app_graph {α : ZFSet.{u}} (G : ZFSet.{u} → ZFSet.{u}) {a : ZFSet.{u}} (ha : a ∈ α) :
    ZFSet.app (ZFSet.graph α G) a = G a :=
  ZFSet.app_eq_of_pair_mem (isFunc_graph α G) (ZFSet.mem_graph.2 ⟨a, ha, rfl⟩)

/-- Halbeisen 3.S.v_alpha_set_by_recursion. helper: the graph of any class function over the empty set is
empty. -/
private theorem graph_empty (G : ZFSet.{u} → ZFSet.{u}) : ZFSet.graph ∅ G = ∅ := by
  ext p
  simp [ZFSet.mem_graph]

/-- Halbeisen 3.S.v_alpha_set_by_recursion. helper: the image of `α` under the graph of `G` over `α` is
the set of values `G a` with `a ∈ α`. -/
private theorem mem_funImage_graph (α : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u}) {y : ZFSet.{u}} :
    y ∈ ZFSet.funImage (ZFSet.graph α G) α ↔ ∃ a ∈ α, G a = y := by
  rw [ZFSet.mem_funImage]
  constructor
  · rintro ⟨a, -, hp⟩
    obtain ⟨b, hb, hpb⟩ := ZFSet.mem_graph.1 hp
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.1 hpb
    subst h1
    exact ⟨a, hb, h2.symm⟩
  · rintro ⟨a, ha, rfl⟩
    exact ⟨a, ha, ZFSet.mem_graph.2 ⟨a, ha, rfl⟩⟩

/-- Halbeisen 3.S.v_alpha_set_by_recursion. helper: the union of the image of `α` under the stage
function is the stage `V_α`, when `α` is a limit ordinal. -/
private theorem sUnion_funImage_graph {α : ZFSet.{u}} (hlim : IsLimitOrdinal α) :
    ZFSet.sUnion (ZFSet.funImage (ZFSet.graph α vLevel) α) = vLevel α := by
  rw [vLevel_of_isLimitOrdinal hlim]
  ext z
  rw [ZFSet.mem_sUnion, ZFSet.mem_iUnion]
  constructor
  · rintro ⟨w, hw, hz⟩
    obtain ⟨a, ha, rfl⟩ := (mem_funImage_graph α vLevel).1 hw
    exact ⟨⟨a, ha⟩, hz⟩
  · rintro ⟨β, hz⟩
    exact ⟨vLevel β.1, (mem_funImage_graph α vLevel).2 ⟨β.1, β.2, rfl⟩, hz⟩

/-- Halbeisen 3.S.v_alpha_set_by_recursion. helper: a set is a member of its successor. -/
private theorem self_mem_succ (β : ZFSet.{u}) : β ∈ ZFSet.succ β := by
  rw [ZFSet.succ_eq_insert]
  exact ZFSet.mem_insert_iff.2 (Or.inl rfl)

/-- Halbeisen 3.S.v_alpha_set_by_recursion. helper: the union of the successor of an ordinal `β` is `β`. -/
private theorem sUnion_succ_of_isOrdinal {β : ZFSet.{u}} (hβ : β.IsOrdinal) :
    ZFSet.sUnion (ZFSet.succ β) = β := by
  ext z
  rw [ZFSet.mem_sUnion, ZFSet.succ_eq_insert]
  constructor
  · rintro ⟨w, hw, hz⟩
    rcases ZFSet.mem_insert_iff.1 hw with rfl | hw'
    · exact hz
    · exact hβ.isTransitive.mem_trans hz hw'
  · intro hz
    exact ⟨β, ZFSet.mem_insert_iff.2 (Or.inl rfl), hz⟩

/-- Halbeisen 3.S.v_alpha_set_by_recursion. helper: the stage function satisfies the recursion of the
cumulative hierarchy at every ordinal: `V_α = F(V|α)`. -/
private theorem vLevel_recursion (α : ZFSet.{u}) (hα : α.IsOrdinal) :
    vLevel α = cumulativeStep (ZFSet.graph α vLevel) := by
  have hdom : ZFSet.dom (ZFSet.graph α vLevel) = α := dom_graph α vLevel
  unfold cumulativeStep stepFun
  rw [ite_eq_right (not_not.2 (isFunction_graph α vLevel)), hdom]
  by_cases hα0 : α = ∅
  · subst hα0
    rw [graph_empty, ite_eq_left rfl, vLevel_zero]
  · have hne : ZFSet.graph α vLevel ≠ ∅ := by
      intro h
      apply hα0
      calc α = ZFSet.dom (ZFSet.graph α vLevel) := hdom.symm
        _ = ZFSet.dom ∅ := by rw [h]
        _ = ∅ := by
          ext z
          simp [ZFSet.mem_dom_iff]
    rw [ite_eq_right hne]
    by_cases hsuc : IsSuccessorOrdinal α
    · obtain ⟨_, β, hβ, rfl⟩ := hsuc
      rw [sUnion_succ_of_isOrdinal hβ, ite_eq_left ⟨rfl, hβ⟩, app_graph vLevel (self_mem_succ β),
        vLevel_succ]
    · have hlim : IsLimitOrdinal α := ⟨hα, hsuc⟩
      have hnot : ¬ (α = ZFSet.succ (ZFSet.sUnion α) ∧ (ZFSet.sUnion α).IsOrdinal) :=
        fun h => hsuc ⟨hα, ZFSet.sUnion α, h.2, h.1⟩
      rw [ite_eq_right hnot, ite_eq_left ⟨hlim, hα0⟩, sUnion_funImage_graph hlim]

/-- Halbeisen 3.S.v_alpha_set_by_recursion. helper: two class functions satisfying the recursion at the
ordinals agree at every ordinal. This is uniqueness by `∈`-induction on ordinals. -/
private theorem recursion_unique {G G' : ZFSet.{u} → ZFSet.{u}}
    (hG : ∀ α : ZFSet.{u}, α.IsOrdinal → G α = cumulativeStep (ZFSet.graph α G))
    (hG' : ∀ α : ZFSet.{u}, α.IsOrdinal → G' α = cumulativeStep (ZFSet.graph α G')) :
    ∀ α : ZFSet.{u}, α.IsOrdinal → G' α = G α := by
  intro α
  refine ZFSet.mem_wf.induction (C := fun α : ZFSet.{u} => α.IsOrdinal → G' α = G α) α ?_
  intro α ih hα
  rw [hG' α hα, hG α hα]
  congr 1
  ext p
  rw [ZFSet.mem_graph, ZFSet.mem_graph]
  constructor
  · rintro ⟨a, ha, rfl⟩
    exact ⟨a, ha, by rw [ih a ha (hα.mem ha)]⟩
  · rintro ⟨a, ha, rfl⟩
    exact ⟨a, ha, by rw [ih a ha (hα.mem ha)]⟩

/-- Halbeisen 3.S.v_alpha_set_by_recursion. There is a class function `G` on the ordinals satisfying
the recursion `G α = F (G|α)` with `F` the cumulative hierarchy step, and any class function with the same
recursion agrees with `G` on the ordinals. -/
theorem cumulative_recursion_exists_unique :
    ∃ G : ZFSet.{u} → ZFSet.{u},
      (∀ α : ZFSet.{u}, α.IsOrdinal → G α = cumulativeStep (ZFSet.graph α G)) ∧
        ∀ G' : ZFSet.{u} → ZFSet.{u},
          (∀ α : ZFSet.{u}, α.IsOrdinal → G' α = cumulativeStep (ZFSet.graph α G')) →
            ∀ α : ZFSet.{u}, α.IsOrdinal → G' α = G α := by
  refine ⟨transfiniteRec cumulativeStep, fun α _ => transfiniteRec_eq cumulativeStep α, ?_⟩
  intro G' hG'
  exact recursion_unique (G := transfiniteRec cumulativeStep)
    (fun α _ => transfiniteRec_eq cumulativeStep α) hG'

/-- Halbeisen 3.S.v_alpha_set_by_recursion. Every class function `G` satisfying the recursion
`G α = F (G|α)` at the ordinals sends each ordinal `α` to the stage `V_α`. -/
theorem recursion_value_eq_vLevel (G : ZFSet.{u} → ZFSet.{u})
    (hG : ∀ α : ZFSet.{u}, α.IsOrdinal → G α = cumulativeStep (ZFSet.graph α G))
    (α : ZFSet.{u}) (hα : α.IsOrdinal) : G α = vLevel α :=
  (recursion_unique (G' := vLevel) hG (fun β hβ => vLevel_recursion β hβ) α hα).symm

/-- Halbeisen 3.S.v_alpha_set_by_recursion. For each ordinal `α`, the stage `V_α` is a set: the class of
its members is the coercion of a set. -/
theorem vLevel_isSetClass (α : ZFSet.{u}) (hα : α.IsOrdinal) :
    IsSetClass.{u} {x : ZFSet.{u} | x ∈ vLevel α} := by
  have _ := hα
  exact ⟨vLevel α, by ext x; simp⟩

end Halbeisen

end S_v_alpha_set_by_recursion

section I3_11

/-!
## Halbeisen 3.11: properties of the cumulative hierarchy

The item lists four properties of the stages `V_α` of the cumulative hierarchy, for ordinals `α`
and `β`. The stages are the glossary's `vLevel α`, which is the Mathlib stage `ZFSet.vonNeumann` of
the rank of `α`; the book's ordinals are the set-level ordinals, so every claim carries the
hypothesis that its ordinals lie in `omegaClass` (equivalently, are ordinals). The class `V` is the
glossary's `vClass`. The book's notion of a transitive class is rendered inline: a class is
transitive when every member of a member of it is again a member of it, which is the book's
"every member is a subset of the class". The successor `α + 1` is `ZFSet.succ α`. Each part of the
item is stated as its own declaration. The ordinal hypotheses are not needed by the proofs, which
go through the rank of the stage's index and Mathlib's lemmas about `ZFSet.vonNeumann`; the
hypotheses are kept only so that the statements match the book's.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.11(a). For every ordinal `α`, the stage `V_α` is a transitive set. -/
theorem vLevel_isTransitive (α : ZFSet.{u}) (hα : α ∈ omegaClass.{u}) :
    (vLevel α).IsTransitive := by
  have _ := hα
  unfold vLevel
  exact ZFSet.isTransitive_vonNeumann α.rank

/-- Halbeisen 3.11(b). The class `V` is transitive: whenever a set `x` lies in `V`, every member
of `x` lies in `V` as well. -/
theorem vClass_transitive : ∀ x ∈ vClass.{u}, ∀ y ∈ x, y ∈ vClass.{u} := by
  intro x hx y hy
  obtain ⟨α, hα, hxα⟩ := hx
  exact ⟨α, hα, (ZFSet.isTransitive_vonNeumann α.rank) x hxα hy⟩

/-- Halbeisen 3.11(c). For ordinals `α` and `β` with `α ∈ β`, the stage `V_α` is a proper subset
of the stage `V_β`. -/
theorem vLevel_ssubset_of_mem (α β : ZFSet.{u}) (hα : α ∈ omegaClass.{u})
    (hβ : β ∈ omegaClass.{u}) (hαβ : α ∈ β) : vLevel α ⊂ vLevel β := by
  have _ := hα
  have _ := hβ
  have hlt : α.rank < β.rank := ZFSet.rank_lt_of_mem hαβ
  have hsub : vLevel α ⊆ vLevel β := ZFSet.vonNeumann_subset_of_le hlt.le
  have hmem : vLevel α ∈ vLevel β := ZFSet.vonNeumann_mem_of_lt hlt
  rw [ssubset_iff_subset_not_subset]
  refine ⟨hsub, fun h => ?_⟩
  exact ZFSet.mem_irrefl _ (h hmem)

/-- Halbeisen 3.11(d), first part. For every ordinal `α`, `α` is a subset of the stage `V_α`. -/
theorem subset_vLevel_self (α : ZFSet.{u}) (hα : α ∈ omegaClass.{u}) : α ⊆ vLevel α := by
  have _ := hα
  unfold vLevel
  exact ZFSet.subset_vonNeumann_self α

/-- Halbeisen 3.11(d), second part. For every ordinal `α`, `α` is a member of the stage
`V_(α+1)`. -/
theorem mem_vLevel_succ (α : ZFSet.{u}) (hα : α ∈ omegaClass.{u}) :
    α ∈ vLevel (ZFSet.succ α) := by
  have _ := hα
  unfold vLevel
  rw [ZFSet.mem_vonNeumann]
  apply ZFSet.rank_lt_of_mem
  rw [ZFSet.succ_eq_insert]
  exact ZFSet.mem_insert α α

end Halbeisen

end I3_11

section S_omega_plus_omega_cardinality

/-!
## Halbeisen 3.S.omega_plus_omega_cardinality: the ordinal `ω + ω` has the cardinality of `ω`

The item is a worked example: the set of ordinals below `ω + ω` is equinumerous with `ω`. The claim is stated at
the type level of the chapter (table A, cardinal and ordinal arithmetic) on Mathlib's `Ordinal.{0}`, with `ω` as
`Ordinal.omega0` and the sum as Mathlib's ordinal addition. The cardinality `|ω + ω|` is Mathlib's `Ordinal.card`,
the cardinality of the ordinal read as a type, which is the cardinality of the set of ordinals below it. The
ordinals live on `ω`, so the statement is in universe `0`.

The book's proof exhibits an explicit bijection from `ω + ω` onto `ω`. The formal proof instead uses the additivity
of Mathlib's cardinal of an ordinal, the cardinality of `ω` being `ℵ₀`, and the identity `ℵ₀ + ℵ₀ = ℵ₀`; this
establishes the same equality of cardinalities that the item asserts. Nothing in the item is deferred.

No degenerate-case hypothesis is needed.
-/

namespace Halbeisen

/-- Halbeisen 3.S.omega_plus_omega_cardinality. The ordinal `ω + ω` has the same cardinality as `ω`. -/
theorem omega_plus_omega_card_eq_omega_card :
    (Ordinal.omega0 + Ordinal.omega0 : Ordinal.{0}).card = (Ordinal.omega0 : Ordinal.{0}).card := by
  rw [Ordinal.card_add, Ordinal.card_omega0]
  exact Cardinal.aleph0_add_aleph0

end Halbeisen

end S_omega_plus_omega_cardinality

section S_cardinality_equivalence

/-!
## Halbeisen 3.S.cardinality_equivalence: equality of cardinalities is an equivalence relation

The item remarks that, since a composite of bijections is a bijection, the relation of having the same
cardinality is an equivalence relation. The book defines this relation as the existence of a bijection,
so the statements here use `Nonempty (↥A ≃ ↥B)` directly (the glossary bridge `cardinality_equal_iff`
identifies it with `Cardinal.mk A = Cardinal.mk B`; stated through `Cardinal.mk` the claim would be
the reflexivity, symmetry and transitivity of equality and would lose the content of the remark).
The relation is stated on the subsets of a fixed type and on all types in the universe `u`, so that it
covers sets living in different types. The item is a single claim, with no deferred parts and no added
hypothesis.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.cardinality_equivalence. Being joined by a bijection (having the same cardinality) is
an equivalence relation on the subsets of a type. -/
theorem cardinality_equal_equivalence_sets {α : Type u} :
    Equivalence (fun A B : Set α => Nonempty (A ≃ B)) where
  refl A := ⟨Equiv.refl A⟩
  symm := fun ⟨e⟩ => ⟨e.symm⟩
  trans := fun ⟨e⟩ ⟨f⟩ => ⟨e.trans f⟩

/-- Halbeisen 3.S.cardinality_equivalence. Being joined by a bijection (having the same cardinality) is
an equivalence relation on types, so in particular on sets lying in different types. -/
theorem cardinality_equal_equivalence_types :
    Equivalence (fun α β : Type u => Nonempty (α ≃ β)) where
  refl α := ⟨Equiv.refl α⟩
  symm := fun ⟨e⟩ => ⟨e.symm⟩
  trans := fun ⟨e⟩ ⟨f⟩ => ⟨e.trans f⟩

end Halbeisen

end S_cardinality_equivalence

section S_leq_iff_injection

/-!
## Halbeisen 3.S.leq_iff_injection: the comparison of cardinalities is an injection

This item observes that the book's comparison `|A| ≤ |B|` holds exactly when there is an injective map from `A`
into `B`. The comparison is the glossary notion `CardLE` (the cardinality of `A` equals that of some subset of
`B`), and the formalization states the equivalence with an injection `A → B` between the subtypes of the two sets,
which is a total function on `↥A` whose values lie in `↥B`. The glossary bridge `cardLE_iff` relates `CardLE` to
Mathlib's order on cardinals; this item uses only the definition. The sets are subsets of arbitrary types of one
universe, as the glossary notion requires. No claim of the item is deferred.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.leq_iff_injection. For sets `A` and `B`, `|A| ≤ |B|` holds if and only if there is an
injective function from `A` into `B`. -/
theorem cardLE_iff_exists_injective {α β : Type u} (A : Set α) (B : Set β) :
    CardLE A B ↔ ∃ f : A → B, Function.Injective f := by
  constructor
  · rintro ⟨B', hB', hAB⟩
    -- A is equinumerous with a subset B' of B, so it is in bijection with B' and B' sits inside B.
    obtain ⟨e⟩ := Cardinal.eq.1 hAB
    refine ⟨fun a => ⟨(e a : β), hB' (e a).2⟩, ?_⟩
    intro a b hab
    apply e.injective
    apply Subtype.ext
    have hval := congrArg Subtype.val hab
    exact hval
  · rintro ⟨f, hf⟩
    -- The values of f form a subset of B, and f is a bijection from A onto that subset.
    have hf' : Function.Injective (fun a : A => ((f a : B) : β)) :=
      fun a b hab => hf (Subtype.ext hab)
    refine ⟨Set.range (fun a : A => ((f a : B) : β)), ?_, ?_⟩
    · rintro _ ⟨a, rfl⟩
      exact (f a).2
    · exact Cardinal.mk_congr (Equiv.ofInjective _ hf')

end Halbeisen

end S_leq_iff_injection

section S_leq_reflexive_antisymmetry

/-!
## Halbeisen 3.S.leq_reflexive_antisymmetry: the comparison of cardinalities is reflexive and transitive

The item records that the comparison of sizes is reflexive and transitive, and remarks that antisymmetry
(two sets, each no larger than the other, have the same size) also holds, as a consequence of the result
that follows it in the book. The formal statements are the two order properties, for the glossary notion
`CardLE` (Basic's `|A| ≤ |B|`, the sets living in types of one universe). Both are thin: they restate
Mathlib's `le_refl` and `le_trans` under `cardLE_iff`. The antisymmetry remark is not stated here; it is
the content of the following result of the book (Schröder–Bernstein, item 3.14), to be formalized there.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.leq_reflexive_antisymmetry. Every set is no larger than itself: the comparison of
sizes is reflexive. -/
theorem cardLE_refl {α : Type u} (A : Set α) : CardLE A A := by
  rw [cardLE_iff]

/-- Halbeisen 3.S.leq_reflexive_antisymmetry. If the first set is no larger than the second and the
second is no larger than the third, then the first is no larger than the third: the comparison of sizes
is transitive. -/
theorem cardLE_trans {α β γ : Type u} (A : Set α) (B : Set β) (C : Set γ) :
    CardLE A B → CardLE B C → CardLE A C := by
  intro hAB hBC
  rw [cardLE_iff] at hAB hBC ⊢
  exact le_trans hAB hBC

end Halbeisen

end S_leq_reflexive_antisymmetry

section I3_13

/-!
## Halbeisen 3.13: an intermediate set of the same cardinality

Halbeisen 3.13. Given three sets with `A₀ ⊆ A₁ ⊆ A`, if `A` and `A₀` have the same cardinality, then `A`
and `A₁` have the same cardinality. The sets are subsets of one type `α`, and the cardinality of a set is
Mathlib's `Cardinal.mk` on its coercion to a type, so equality of cardinalities is `Cardinal.mk A = Cardinal.mk A₀`
and its conclusion is the analogous equality with `A₁`. The statement is the book's, with no hypothesis added:
the sets are arbitrary, so the result is stated at universe `u`. The proof follows the book's construction: a bijection from `A` onto `A₀`
is iterated from the complement `A \ A₁`, the union of the iterates is removed and the bijection applied there,
and the resulting map is an injection of `A` onto `A₁`.

The item has no deferred parts.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.13. If `A₀ ⊆ A₁ ⊆ A` and `A` has the same cardinality as `A₀`, then `A` has the same
cardinality as `A₁`. -/
theorem mk_eq_of_mk_eq_of_subset_subset {α : Type u} (A₀ A₁ A : Set α)
    (h₀₁ : A₀ ⊆ A₁) (h₁A : A₁ ⊆ A) (h : Cardinal.mk A = Cardinal.mk A₀) :
    Cardinal.mk A = Cardinal.mk A₁ := by
  classical
  obtain ⟨e⟩ := Cardinal.eq.1 h
  -- A bijection `g` from `A` onto `A₀`, given by the hypothesis (only its values on `A` matter).
  obtain ⟨g, hgA, hgInj⟩ : ∃ g : α → α, (∀ x ∈ A, g x ∈ A₀) ∧ Set.InjOn g A := by
    refine ⟨fun x => if hx : x ∈ A then (e ⟨x, hx⟩ : α) else x, ?_, ?_⟩
    · intro x hx
      simp only [hx]
      exact (e ⟨x, hx⟩).2
    · intro x hx y hy hxy
      simp only [hx, hy] at hxy
      exact congrArg Subtype.val (e.injective (Subtype.ext hxy))
  -- The sets `S n` are the iterates of `D ↦ g[D]` starting from `C = A \ A₁`.
  obtain ⟨S, hS0, hSsucc⟩ : ∃ S : ℕ → Set α, S 0 = A \ A₁ ∧ ∀ n, S (n + 1) = g '' S n :=
    ⟨fun n => (Set.image g)^[n] (A \ A₁), rfl, fun n => Function.iterate_succ_apply' _ _ _⟩
  -- `Cb` is the union of the `S n`.
  obtain ⟨Cb, hCb⟩ : ∃ Cb : Set α, ∀ x, x ∈ Cb ↔ ∃ n, x ∈ S n :=
    ⟨⋃ n, S n, fun x => by simp⟩
  have hSA : ∀ n, S n ⊆ A := by
    intro n
    induction n with
    | zero => rw [hS0]; exact Set.sdiff_subset
    | succ n ih =>
      rw [hSsucc]
      rintro _ ⟨y, hy, rfl⟩
      exact h₁A (h₀₁ (hgA y (ih hy)))
  have hCbA : ∀ x ∈ Cb, x ∈ A := by
    intro x hx
    obtain ⟨n, hn⟩ := (hCb x).1 hx
    exact hSA n hn
  -- `g` maps `Cb` into `Cb`, and into `A₀ ⊆ A₁`.
  have hgCb : ∀ y ∈ Cb, g y ∈ Cb ∧ g y ∈ A₁ := by
    intro y hy
    obtain ⟨n, hn⟩ := (hCb y).1 hy
    refine ⟨(hCb (g y)).2 ⟨n + 1, ?_⟩, h₀₁ (hgA y (hCbA y hy))⟩
    rw [hSsucc]
    exact ⟨y, hn, rfl⟩
  -- Every point of `Cb` outside `C` is the image of a point of `Cb`.
  have hCbC : ∀ x ∈ Cb, x ∈ A₁ → ∃ y ∈ Cb, g y = x := by
    intro x hx hx1
    obtain ⟨n, hn⟩ := (hCb x).1 hx
    cases n with
    | zero =>
      rw [hS0] at hn
      exact absurd hx1 hn.2
    | succ m =>
      rw [hSsucc] at hn
      obtain ⟨y, hy, rfl⟩ := hn
      exact ⟨y, (hCb y).2 ⟨m, hy⟩, rfl⟩
  -- The map `F`: `g` on `Cb`, the identity elsewhere.
  obtain ⟨F, hFCb, hFout⟩ : ∃ F : α → α, (∀ x ∈ Cb, F x = g x) ∧ (∀ x, x ∉ Cb → F x = x) :=
    ⟨fun x => if x ∈ Cb then g x else x, fun x hx => by simp [hx], fun x hx => by simp [hx]⟩
  have hFA : F '' A = A₁ := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      by_cases hyC : y ∈ Cb
      · rw [hFCb y hyC]
        exact (hgCb y hyC).2
      · rw [hFout y hyC]
        by_contra hnot
        -- `y ∈ A \ A₁` would force `y ∈ Cb`
        have hyS : y ∈ S 0 := by
          rw [hS0]
          exact ⟨hy, hnot⟩
        exact hyC ((hCb y).2 ⟨0, hyS⟩)
    · intro hx
      by_cases hxC : x ∈ Cb
      · obtain ⟨y, hy, hyx⟩ := hCbC x hxC hx
        exact ⟨y, hCbA y hy, by rw [hFCb y hy, hyx]⟩
      · exact ⟨x, h₁A hx, hFout x hxC⟩
  have hFinj : Set.InjOn F A := by
    intro x hx y hy hxy
    by_cases hxC : x ∈ Cb <;> by_cases hyC : y ∈ Cb
    · rw [hFCb x hxC, hFCb y hyC] at hxy
      exact hgInj hx hy hxy
    · have h1 : F x ∈ Cb := by
        rw [hFCb x hxC]
        exact (hgCb x hxC).1
      have h2 : F y ∉ Cb := by
        rw [hFout y hyC]
        exact hyC
      rw [hxy] at h1
      exact absurd h1 h2
    · have h1 : F y ∈ Cb := by
        rw [hFCb y hyC]
        exact (hgCb y hyC).1
      have h2 : F x ∉ Cb := by
        rw [hFout x hxC]
        exact hxC
      rw [← hxy] at h1
      exact absurd h1 h2
    · rw [hFout x hxC, hFout y hyC] at hxy
      exact hxy
  rw [← hFA]
  exact (Cardinal.mk_image_eq_of_injOn F A hFinj).symm

end Halbeisen

end I3_13

section I3_14

/-!
## Halbeisen 3.14: the Cantor–Bernstein theorem

The item says that if each of two arbitrary sets has cardinality at most that of the other, then the
two sets have the same cardinality. The sets are subsets of two types `α` and `β` in one universe, and
the cardinalities are Mathlib's `Cardinal.mk`, compared in `Cardinal.{u}` by `≤` and `=`. The book's
order on cardinalities is the glossary's `CardLE`, which is equivalent to Mathlib's `≤` on the
cardinals of the sets (`Halbeisen.cardLE_iff`); the statement uses Mathlib's order directly. The item
is type level, so no set-level vocabulary is involved. The proof does not go through the book's Lemma
3.13: the cardinals of the sets live in a linear order, which is antisymmetric, so the two inequalities
give the equality directly.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.14. For any two sets `A` and `B`, if the cardinality of `A` is at most that of `B`
and the cardinality of `B` is at most that of `A`, then `A` and `B` have the same cardinality. -/
theorem cantor_bernstein {α β : Type u} (A : Set α) (B : Set β)
    (h₁ : Cardinal.mk A ≤ Cardinal.mk B) (h₂ : Cardinal.mk B ≤ Cardinal.mk A) :
    Cardinal.mk A = Cardinal.mk B :=
  le_antisymm h₁ h₂

end Halbeisen

end I3_14

section S_bernstein_proof

/-!
## Halbeisen 3.S.bernstein_proof: an iterated-image proof of Cantor–Bernstein

Halbeisen 3.S.bernstein_proof. Given two injections `f : A → B` and `g : B → A`, the item builds two
decreasing chains of sets `A_n` and `B_n` by applying the composite `g ∘ f` repeatedly, starting from
`A_0 = A` and `B_0 = g[B]`, and sets `D` to be the intersection of the chain `A_n`. It states three
properties of these sets (a), (b) and (c), which the book leaves to the reader, and then concludes that
`|A_0| = |B_0|`.

The sets live in the types `α` and `β` of `A` and `B`: the chain is a chain of subsets of `α`, the
functions are total Lean functions, and the injection hypotheses are the book's, rendered as
`Set.MapsTo` together with `Set.InjOn`. The iterates `A_n` and `B_n` are `Nat.iterate` of the
image under `g ∘ f`, the set `D` is the intersection over all `n`, and the infinite unions written
with the ellipses in (a) and (b) are unions over all `n` of the listed pieces. Each of (a), (b) and (c)
is its own theorem, and the conclusion `|A_0| = |B_0|` is a theorem whose proof uses them. Only the
injectivity and mapping hypotheses are used; no further hypothesis is added.

The chain satisfies `A_(n+1) ⊆ B_n ⊆ A_n`, so the pieces `A_n \ B_n` and `B_n \ A_(n+1)` are the layers
between consecutive sets. The map `g ∘ f` carries each layer `A_n \ B_n` bijectively onto the next layer
`A_(n+1) \ B_(n+1)`. The conclusion is reached by a bijection `A_0 → B_0` that moves every point of the
layers `A_n \ B_n` one step along this map and fixes all other points of `A_0`; the fixed points are
exactly the pieces listed in (a) that lie outside the layers, which lie in `B_0`.

The item has no deferred parts. Mathlib's Schröder–Bernstein theorem is a different route to the
equality of cardinalities and is not used here.
-/

namespace Halbeisen

universe u

-- LOCAL DEF
/-- Halbeisen 3.S.bernstein_proof (construction). One step of the construction: the image of a set
under the composite `g ∘ f`. -/
def bernsteinStep {α β : Type u} (f : α → β) (g : β → α) (S : Set α) : Set α :=
  (fun x => g (f x)) '' S

-- LOCAL DEF
/-- Halbeisen 3.S.bernstein_proof (construction). The set `A_n`: the `n`-th iterate of the step
applied to `A`, so `A_0 = A` and `A_(n+1) = (g ∘ f)[A_n]`. -/
def bernsteinA {α β : Type u} (f : α → β) (g : β → α) (A : Set α) (n : ℕ) : Set α :=
  (bernsteinStep f g)^[n] A

-- LOCAL DEF
/-- Halbeisen 3.S.bernstein_proof (construction). The set `B_n`: the `n`-th iterate of the step
applied to `g[B]`, so `B_0 = g[B]` and `B_(n+1) = (g ∘ f)[B_n]`. -/
def bernsteinB {α β : Type u} (f : α → β) (g : β → α) (B : Set β) (n : ℕ) : Set α :=
  (bernsteinStep f g)^[n] (g '' B)

-- LOCAL DEF
/-- Halbeisen 3.S.bernstein_proof (construction). The set `D`, the intersection of all the sets
`A_n`. -/
def bernsteinD {α β : Type u} (f : α → β) (g : β → α) (A : Set α) : Set α :=
  ⋂ n : ℕ, bernsteinA f g A n

section Helpers

variable {α β : Type u}

private lemma bernsteinA_succ (f : α → β) (g : β → α) (A : Set α) (n : ℕ) :
    bernsteinA f g A (n + 1) = bernsteinStep f g (bernsteinA f g A n) :=
  Function.iterate_succ_apply' _ _ _

private lemma bernsteinB_succ (f : α → β) (g : β → α) (B : Set β) (n : ℕ) :
    bernsteinB f g B (n + 1) = bernsteinStep f g (bernsteinB f g B n) :=
  Function.iterate_succ_apply' _ _ _

private lemma bernsteinStep_mono (f : α → β) (g : β → α) {S T : Set α} (h : S ⊆ T) :
    bernsteinStep f g S ⊆ bernsteinStep f g T :=
  Set.image_mono h

/-- The chain decreases: `A_(n+1) ⊆ A_n`. -/
private lemma bernsteinA_succ_subset {A : Set α} {B : Set β} {f : α → β} {g : β → α}
    (hf : Set.MapsTo f A B) (hg : Set.MapsTo g B A) (n : ℕ) :
    bernsteinA f g A (n + 1) ⊆ bernsteinA f g A n := by
  induction n with
  | zero =>
    intro x hx
    have hx' : x ∈ bernsteinStep f g A := hx
    obtain ⟨a, ha, rfl⟩ := hx'
    exact hg (hf ha)
  | succ k ih =>
    rw [bernsteinA_succ f g A (k + 1)]
    calc bernsteinStep f g (bernsteinA f g A (k + 1))
        ⊆ bernsteinStep f g (bernsteinA f g A k) := bernsteinStep_mono f g ih
      _ = bernsteinA f g A (k + 1) := (bernsteinA_succ f g A k).symm

/-- Every `B_n` lies in the matching `A_n`. -/
private lemma bernsteinB_le_bernsteinA {A : Set α} {B : Set β} {f : α → β} {g : β → α}
    (hg : Set.MapsTo g B A) (n : ℕ) : bernsteinB f g B n ⊆ bernsteinA f g A n := by
  induction n with
  | zero =>
    intro x hx
    have hx' : x ∈ g '' B := hx
    obtain ⟨b, hb, rfl⟩ := hx'
    exact hg hb
  | succ k ih =>
    rw [bernsteinB_succ f g B k, bernsteinA_succ f g A k]
    exact bernsteinStep_mono f g ih

/-- Every `A_(n+1)` lies in the set `B_n` between `A_(n+1)` and `A_n`. -/
private lemma bernsteinA_succ_subset_bernsteinB {A : Set α} {B : Set β} {f : α → β} {g : β → α}
    (hf : Set.MapsTo f A B) (n : ℕ) : bernsteinA f g A (n + 1) ⊆ bernsteinB f g B n := by
  induction n with
  | zero =>
    intro x hx
    have hx' : x ∈ bernsteinStep f g A := hx
    obtain ⟨a, ha, rfl⟩ := hx'
    have hmem : g (f a) ∈ g '' B := ⟨f a, hf ha, rfl⟩
    exact hmem
  | succ k ih =>
    rw [bernsteinA_succ f g A (k + 1), bernsteinB_succ f g B k]
    exact bernsteinStep_mono f g ih

/-- The chain decreases through the `B`'s: `B_(n+1) ⊆ B_n`. -/
private lemma bernsteinB_succ_subset {A : Set α} {B : Set β} {f : α → β} {g : β → α}
    (hf : Set.MapsTo f A B) (hg : Set.MapsTo g B A) (n : ℕ) :
    bernsteinB f g B (n + 1) ⊆ bernsteinB f g B n :=
  (bernsteinB_le_bernsteinA hg (n + 1)).trans (bernsteinA_succ_subset_bernsteinB hf n)

private lemma bernsteinA_anti {A : Set α} {B : Set β} {f : α → β} {g : β → α}
    (hf : Set.MapsTo f A B) (hg : Set.MapsTo g B A) {n m : ℕ} (h : n ≤ m) :
    bernsteinA f g A m ⊆ bernsteinA f g A n :=
  (antitone_nat_of_succ_le (f := bernsteinA f g A) (bernsteinA_succ_subset hf hg)) h

private lemma bernsteinB_anti {A : Set α} {B : Set β} {f : α → β} {g : β → α}
    (hf : Set.MapsTo f A B) (hg : Set.MapsTo g B A) {n m : ℕ} (h : n ≤ m) :
    bernsteinB f g B m ⊆ bernsteinB f g B n :=
  (antitone_nat_of_succ_le (f := bernsteinB f g B) (bernsteinB_succ_subset hf hg)) h

private lemma bernsteinA_subset {A : Set α} {B : Set β} {f : α → β} {g : β → α}
    (hf : Set.MapsTo f A B) (hg : Set.MapsTo g B A) (n : ℕ) : bernsteinA f g A n ⊆ A :=
  bernsteinA_anti hf hg (Nat.zero_le n)

private lemma bernsteinD_subset_A (f : α → β) (g : β → α) (A : Set α) (n : ℕ) :
    bernsteinD f g A ⊆ bernsteinA f g A n :=
  fun _ hx => Set.mem_iInter.mp hx n

/-- The composite `g ∘ f` is injective on `A`. -/
private lemma injOn_comp {A : Set α} {B : Set β} {f : α → β} {g : β → α}
    (hf : Set.MapsTo f A B) (hf' : Set.InjOn f A) (hg' : Set.InjOn g B) :
    Set.InjOn (fun x => g (f x)) A := by
  intro x hx y hy hxy
  exact hf' hx hy (hg' (hf hx) (hf hy) hxy)

/-- A point of `A_n` is carried by `g ∘ f` into `A_(n+1)`. -/
private lemma step_mem_succ {A : Set α} {f : α → β} {g : β → α} {n : ℕ} {x : α}
    (hx : x ∈ bernsteinA f g A n) : g (f x) ∈ bernsteinA f g A (n + 1) := by
  rw [bernsteinA_succ f g A n]
  exact Set.mem_image_of_mem (fun y => g (f y)) hx

/-- The map `g ∘ f` carries each layer `A_n \ B_n` bijectively onto the next layer. -/
private lemma image_diff_eq {A : Set α} {B : Set β} {f : α → β} {g : β → α}
    (hf : Set.MapsTo f A B) (hf' : Set.InjOn f A) (hg : Set.MapsTo g B A)
    (hg' : Set.InjOn g B) (n : ℕ) :
    (fun x => g (f x)) '' (bernsteinA f g A n \ bernsteinB f g B n) =
      bernsteinA f g A (n + 1) \ bernsteinB f g B (n + 1) := by
  have hI : Set.InjOn (fun x => g (f x)) (bernsteinA f g A n) :=
    (injOn_comp hf hf' hg').mono (bernsteinA_subset hf hg n)
  have e1 : (fun x => g (f x)) '' bernsteinA f g A n = bernsteinA f g A (n + 1) :=
    (bernsteinA_succ f g A n).symm
  have e2 : (fun x => g (f x)) '' (bernsteinA f g A n ∩ bernsteinB f g B n) =
      bernsteinB f g B (n + 1) := by
    rw [Set.inter_eq_right.mpr (bernsteinB_le_bernsteinA hg n)]
    exact (bernsteinB_succ f g B n).symm
  rw [hI.image_sdiff, e1, e2]

/-- A point of a layer is carried into the next layer. -/
private lemma step_mem_diff {A : Set α} {B : Set β} {f : α → β} {g : β → α}
    (hf : Set.MapsTo f A B) (hf' : Set.InjOn f A) (hg : Set.MapsTo g B A)
    (hg' : Set.InjOn g B) {n : ℕ} {x : α}
    (hx : x ∈ bernsteinA f g A n \ bernsteinB f g B n) :
    g (f x) ∈ bernsteinA f g A (n + 1) \ bernsteinB f g B (n + 1) := by
  have h : g (f x) ∈ (fun y => g (f y)) '' (bernsteinA f g A n \ bernsteinB f g B n) :=
    Set.mem_image_of_mem (fun y => g (f y)) hx
  rw [image_diff_eq hf hf' hg hg' n] at h
  exact h

/-- If a point of `A_0` lies in no `A_n` ... (first exit from the decreasing chain). -/
private lemma exists_first_exit {γ : Type*} (S : ℕ → Set γ) (x : γ) (h0 : x ∈ S 0)
    (hall : ¬ ∀ n, x ∈ S n) : ∃ m, x ∉ S (m + 1) ∧ x ∈ S m := by
  classical
  have hex : ∃ n, x ∉ S n := not_forall.mp hall
  have hk := Nat.find_spec hex
  have hpos : Nat.find hex ≠ 0 := by
    intro h0'
    rw [h0'] at hk
    exact hk h0
  obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero hpos
  refine ⟨m, ?_, ?_⟩
  · have hm' : m + 1 = Nat.find hex := hm.symm
    rw [hm']
    exact hk
  · by_contra hcon
    exact Nat.find_min hex (show m < Nat.find hex by omega) hcon

end Helpers

/-- Halbeisen 3.S.bernstein_proof (a). The set `A_0` is the union of `D`, of the pieces `A_n \ B_n`
and of the pieces `B_n \ A_(n+1)`, over all `n`. -/
theorem bernsteinA_zero_eq_bernsteinD_union {α β : Type u} (A : Set α) (B : Set β) (f : α → β)
    (g : β → α) (hf : Set.MapsTo f A B) (hf' : Set.InjOn f A) (hg : Set.MapsTo g B A)
    (hg' : Set.InjOn g B) :
    bernsteinA f g A 0 =
      bernsteinD f g A ∪ (⋃ n : ℕ, (bernsteinA f g A n \ bernsteinB f g B n)) ∪
        (⋃ n : ℕ, (bernsteinB f g B n \ bernsteinA f g A (n + 1))) := by
  have _ := hf'
  have _ := hg'
  ext x
  constructor
  · intro hx
    by_cases hall : ∀ n, x ∈ bernsteinA f g A n
    · exact Or.inl (Or.inl (Set.mem_iInter.mpr hall))
    · obtain ⟨m, hm1, hm2⟩ := exists_first_exit (bernsteinA f g A) x hx hall
      by_cases hB : x ∈ bernsteinB f g B m
      · exact Or.inr (Set.mem_iUnion.mpr ⟨m, Set.mem_sdiff_of_mem hB hm1⟩)
      · exact Or.inl (Or.inr (Set.mem_iUnion.mpr ⟨m, Set.mem_sdiff_of_mem hm2 hB⟩))
  · rintro ((hD | hX) | hY)
    · exact bernsteinD_subset_A f g A 0 hD
    · obtain ⟨n, hn⟩ := Set.mem_iUnion.mp hX
      exact bernsteinA_anti hf hg (Nat.zero_le n) hn.1
    · obtain ⟨n, hn⟩ := Set.mem_iUnion.mp hY
      exact bernsteinA_anti hf hg (Nat.zero_le n) (bernsteinB_le_bernsteinA hg n hn.1)

/-- Halbeisen 3.S.bernstein_proof (b). The set `B_0` is the union of `D`, of the pieces
`B_n \ A_(n+1)` and of the pieces `A_(n+1) \ B_(n+1)`, over all `n`. -/
theorem bernsteinB_zero_eq_bernsteinD_union {α β : Type u} (A : Set α) (B : Set β) (f : α → β)
    (g : β → α) (hf : Set.MapsTo f A B) (hf' : Set.InjOn f A) (hg : Set.MapsTo g B A)
    (hg' : Set.InjOn g B) :
    bernsteinB f g B 0 =
      bernsteinD f g A ∪ (⋃ n : ℕ, (bernsteinB f g B n \ bernsteinA f g A (n + 1))) ∪
        (⋃ n : ℕ, (bernsteinA f g A (n + 1) \ bernsteinB f g B (n + 1))) := by
  have _ := hf'
  have _ := hg'
  ext x
  constructor
  · intro hx
    have hA0 : x ∈ bernsteinA f g A 0 := bernsteinB_le_bernsteinA hg 0 hx
    by_cases hall : ∀ n, x ∈ bernsteinA f g A n
    · exact Or.inl (Or.inl (Set.mem_iInter.mpr hall))
    · obtain ⟨m, hm1, hm2⟩ := exists_first_exit (bernsteinA f g A) x hA0 hall
      by_cases hB : x ∈ bernsteinB f g B m
      · exact Or.inl (Or.inr (Set.mem_iUnion.mpr ⟨m, Set.mem_sdiff_of_mem hB hm1⟩))
      · cases m with
        | zero => exact absurd hx hB
        | succ j => exact Or.inr (Set.mem_iUnion.mpr ⟨j, Set.mem_sdiff_of_mem hm2 hB⟩)
  · rintro ((hD | hY) | hZ)
    · exact bernsteinA_succ_subset_bernsteinB hf 0 (bernsteinD_subset_A f g A 1 hD)
    · obtain ⟨n, hn⟩ := Set.mem_iUnion.mp hY
      exact bernsteinB_anti hf hg (Nat.zero_le n) hn.1
    · obtain ⟨n, hn⟩ := Set.mem_iUnion.mp hZ
      exact bernsteinB_anti hf hg (Nat.zero_le n) (bernsteinA_succ_subset_bernsteinB hf n hn.1)

/-- Halbeisen 3.S.bernstein_proof (c). For every `n`, the set `A_n \ B_n` has the same cardinality as
`A_(n+1) \ B_(n+1)`. -/
theorem card_bernsteinA_diff_eq_succ {α β : Type u} (A : Set α) (B : Set β) (f : α → β)
    (g : β → α) (hf : Set.MapsTo f A B) (hf' : Set.InjOn f A) (hg : Set.MapsTo g B A)
    (hg' : Set.InjOn g B) (n : ℕ) :
    Cardinal.mk (bernsteinA f g A n \ bernsteinB f g B n : Set α) =
      Cardinal.mk (bernsteinA f g A (n + 1) \ bernsteinB f g B (n + 1) : Set α) := by
  have hI : Set.InjOn (fun x => g (f x)) (bernsteinA f g A n \ bernsteinB f g B n) :=
    (injOn_comp hf hf' hg').mono (fun x hx => bernsteinA_subset hf hg n hx.1)
  rw [← Cardinal.mk_image_eq_of_injOn _ _ hI, image_diff_eq hf hf' hg hg' n]

/-- Halbeisen 3.S.bernstein_proof (proof step). The pieces used in the regrouping of the proof are
pairwise disjoint: the layers `A_n \ B_n` and `B_n \ A_(n+1)` are disjoint from one another for
distinct indices and across the two families, and the set `D` is disjoint from every layer. -/
theorem bernstein_pieces_pairwise_disjoint {α β : Type u} (A : Set α) (B : Set β) (f : α → β)
    (g : β → α) (hf : Set.MapsTo f A B) (hf' : Set.InjOn f A) (hg : Set.MapsTo g B A)
    (hg' : Set.InjOn g B) :
    (∀ m n : ℕ, m ≠ n →
      Disjoint (bernsteinA f g A m \ bernsteinB f g B m) (bernsteinA f g A n \ bernsteinB f g B n)) ∧
    (∀ m n : ℕ, m ≠ n →
      Disjoint (bernsteinB f g B m \ bernsteinA f g A (m + 1))
        (bernsteinB f g B n \ bernsteinA f g A (n + 1))) ∧
    (∀ m n : ℕ,
      Disjoint (bernsteinA f g A m \ bernsteinB f g B m)
        (bernsteinB f g B n \ bernsteinA f g A (n + 1))) ∧
    (∀ n : ℕ, Disjoint (bernsteinD f g A) (bernsteinA f g A n \ bernsteinB f g B n)) ∧
    (∀ n : ℕ, Disjoint (bernsteinD f g A) (bernsteinB f g B n \ bernsteinA f g A (n + 1))) := by
  have _ := hf'
  have _ := hg'
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro m n hmn
    rcases Nat.lt_or_gt_of_ne hmn with h | h
    · exact Set.disjoint_left.mpr fun x hxm hxn =>
        hxm.2 (bernsteinA_succ_subset_bernsteinB hf m
          (bernsteinA_anti hf hg (Nat.succ_le_of_lt h) hxn.1))
    · refine Disjoint.symm ?_
      exact Set.disjoint_left.mpr fun x hxn hxm =>
        hxn.2 (bernsteinA_succ_subset_bernsteinB hf n
          (bernsteinA_anti hf hg (Nat.succ_le_of_lt h) hxm.1))
  · intro m n hmn
    rcases Nat.lt_or_gt_of_ne hmn with h | h
    · exact Set.disjoint_left.mpr fun x hxm hxn =>
        hxm.2 (bernsteinA_anti hf hg (Nat.succ_le_of_lt h)
          (bernsteinB_le_bernsteinA hg n hxn.1))
    · refine Disjoint.symm ?_
      exact Set.disjoint_left.mpr fun x hxn hxm =>
        hxn.2 (bernsteinA_anti hf hg (Nat.succ_le_of_lt h)
          (bernsteinB_le_bernsteinA hg m hxm.1))
  · intro m n
    rcases le_or_gt m n with h | h
    · exact Set.disjoint_left.mpr fun x hxm hyn => hxm.2 (bernsteinB_anti hf hg h hyn.1)
    · exact Set.disjoint_left.mpr fun x hxm hyn =>
        hyn.2 (bernsteinA_anti hf hg (Nat.succ_le_of_lt h) hxm.1)
  · intro n
    exact Set.disjoint_left.mpr fun x hD hX =>
      hX.2 (bernsteinA_succ_subset_bernsteinB hf n (bernsteinD_subset_A f g A (n + 1) hD))
  · intro n
    exact Set.disjoint_left.mpr fun x hD hY =>
      hY.2 (bernsteinD_subset_A f g A (n + 1) hD)

/-- Halbeisen 3.S.bernstein_proof (conclusion). The cardinality of `A_0` equals that of `B_0`, that
is, `|A| = |g[B]|`. The proof builds a bijection `A_0 → B_0`: it moves each point of a layer
`A_n \ B_n` to its image under `g ∘ f`, which is a point of the next layer by (c) and the layer
identity, and fixes every other point of `A_0`; by (a) those fixed points lie in `B_0`. -/
theorem card_bernsteinA_zero_eq_card_bernsteinB_zero {α β : Type u} (A : Set α) (B : Set β)
    (f : α → β) (g : β → α) (hf : Set.MapsTo f A B) (hf' : Set.InjOn f A)
    (hg : Set.MapsTo g B A) (hg' : Set.InjOn g B) :
    Cardinal.mk (bernsteinA f g A 0 : Set α) = Cardinal.mk (bernsteinB f g B 0 : Set α) := by
  classical
  obtain ⟨P, hP⟩ : ∃ P : Set α, P = ⋃ n : ℕ, (bernsteinA f g A n \ bernsteinB f g B n) :=
    ⟨_, rfl⟩
  have memP : ∀ x, x ∈ P ↔ ∃ n, x ∈ bernsteinA f g A n \ bernsteinB f g B n := by
    intro x
    rw [hP]
    exact Set.mem_iUnion
  obtain ⟨φ, hφ⟩ : ∃ φ : α → α, ∀ x, φ x = if x ∈ P then g (f x) else x :=
    ⟨fun x => if x ∈ P then g (f x) else x, fun x => rfl⟩
  have hφP : ∀ x, x ∈ P → φ x = g (f x) := fun x hx => by rw [hφ x]; simp [hx]
  have hφN : ∀ x, x ∉ P → φ x = x := fun x hx => by rw [hφ x]; simp [hx]
  have hbij : Set.BijOn φ (bernsteinA f g A 0) (bernsteinB f g B 0) := by
    refine ⟨?_, ?_, ?_⟩
    · intro x hx
      by_cases hxP : x ∈ P
      · obtain ⟨n, hn⟩ := (memP x).mp hxP
        rw [hφP x hxP]
        exact bernsteinB_anti hf hg (Nat.zero_le n)
          (bernsteinA_succ_subset_bernsteinB hf n (step_mem_succ hn.1))
      · rw [hφN x hxP]
        rw [bernsteinA_zero_eq_bernsteinD_union A B f g hf hf' hg hg'] at hx
        rcases hx with (hD | hX) | hY
        · exact bernsteinA_succ_subset_bernsteinB hf 0 (bernsteinD_subset_A f g A 1 hD)
        · exact absurd ((memP x).mpr (Set.mem_iUnion.mp hX)) hxP
        · obtain ⟨n, hn⟩ := Set.mem_iUnion.mp hY
          exact bernsteinB_anti hf hg (Nat.zero_le n) hn.1
    · intro x hx y hy hxy
      have hxA : x ∈ A := hx
      have hyA : y ∈ A := hy
      by_cases hxP : x ∈ P
      · by_cases hyP : y ∈ P
        · rw [hφP x hxP, hφP y hyP] at hxy
          exact injOn_comp hf hf' hg' hxA hyA hxy
        · rw [hφP x hxP, hφN y hyP] at hxy
          obtain ⟨n, hn⟩ := (memP x).mp hxP
          have h2 := step_mem_diff hf hf' hg hg' hn
          rw [hxy] at h2
          exact absurd ((memP y).mpr ⟨n + 1, h2⟩) hyP
      · by_cases hyP : y ∈ P
        · rw [hφN x hxP, hφP y hyP] at hxy
          obtain ⟨n, hn⟩ := (memP y).mp hyP
          have h2 := step_mem_diff hf hf' hg hg' hn
          rw [← hxy] at h2
          exact absurd ((memP x).mpr ⟨n + 1, h2⟩) hxP
        · rw [hφN x hxP, hφN y hyP] at hxy
          exact hxy
    · intro z hz
      by_cases hzP : z ∈ P
      · obtain ⟨k, hk⟩ := (memP z).mp hzP
        cases k with
        | zero => exact absurd hz hk.2
        | succ j =>
          have hImg : z ∈ (fun y => g (f y)) '' (bernsteinA f g A j \ bernsteinB f g B j) := by
            rw [image_diff_eq hf hf' hg hg' j]
            exact hk
          obtain ⟨x, hx, hxz⟩ := hImg
          have hxP : x ∈ P := (memP x).mpr ⟨j, hx⟩
          exact ⟨x, bernsteinA_anti hf hg (Nat.zero_le j) hx.1, by rw [hφP x hxP]; exact hxz⟩
      · exact ⟨z, bernsteinB_le_bernsteinA hg 0 hz, hφN z hzP⟩
  exact Cardinal.mk_congr (Set.BijOn.equiv φ hbij)

end Halbeisen

end S_bernstein_proof

section I3_15

/-!
## Halbeisen 3.15: the reals and the power set of the naturals have the same cardinality

Halbeisen 3.15. The set of real numbers and the power set of the natural numbers have the same
cardinality. The real line is Lean's `ℝ` and the power set of `ω` is `Set ℕ`, with the cardinality of
each taken as Mathlib's `Cardinal.mk`. The claim is a fact about types of cardinals, so it is stated at
type level, with no hypothesis added.

The proof does not follow the book's route through Cantor products and the Cantor–Bernstein theorem
(3.14). It uses two Mathlib identities instead: the reals have cardinality the continuum, and the subsets
of the naturals have cardinality the continuum as well, since the continuum is by definition the cardinality
of the power set of the naturals. Both are stated in Mathlib's cardinal arithmetic, and the two are
joined by transitivity of equality.

The item has no deferred parts.
-/

namespace Halbeisen

/-- Halbeisen 3.15. The reals and the subsets of the naturals have the same cardinality. -/
theorem mk_real_eq_mk_set_nat : Cardinal.mk ℝ = Cardinal.mk (Set ℕ) :=
  Cardinal.mk_real.trans Cardinal.mk_set_nat.symm

end Halbeisen

end I3_15

section S_cantor_products

/-!
## Halbeisen 3.S.cantor_products: Cantor's expansion of real numbers greater than one

The item states, without proof and attributing the result to Cantor, that every real number `r > 1` has
exactly one expansion as an infinite product `∏ (1 + 1/q_n)` over the natural numbers, where every `q_n` is a
positive integer and `q_{n+1} ≥ q_n²`. The two sentences of the item (the product, and the uniqueness of the
sequence) are one claim, stated once as a single unproved proposition. The product is read as the limit of
its partial products over `range N`, which is the book's ordered product. A sequence with these properties
is called a Cantor product of `r`; the local definition `IsCantorProduct` names this. The book's proof is not
given, so nothing here is proved.

The item has no deferred parts. The statement is about real numbers and natural numbers only, so it uses
Mathlib's `ℝ`, `ℕ` and filters directly and no glossary notion.
-/

namespace Halbeisen

-- LOCAL DEF
/-- A sequence `q` of natural numbers is a Cantor product of the real number `r` when every term is
positive, each term is at least the square of its predecessor, and the partial products of
`∏ (1 + 1/q_n)` converge to `r`. -/
def IsCantorProduct (q : ℕ → ℕ) (r : ℝ) : Prop :=
  (∀ n, 0 < q n) ∧
    (∀ n, (q n) ^ 2 ≤ q (n + 1)) ∧
    Filter.Tendsto (fun N : ℕ => ∏ n ∈ Finset.range N, (1 + 1 / (q n : ℝ))) Filter.atTop
      (nhds r)

/-- Halbeisen 3.S.cantor_products (cited, not proved in the book). Every real number `r > 1` admits
exactly one Cantor product: a sequence of positive integers `q` with `q_{n+1} ≥ q_n²` whose infinite
product `∏ (1 + 1/q_n)` equals `r`. -/
def Cited.cantor_product_expansion : Prop :=
  ∀ r : ℝ, 1 < r → ∃! q : ℕ → ℕ, IsCantorProduct q r

end Halbeisen

end S_cantor_products

section S_empty_cardinal

/-!
## Halbeisen 3.S.empty_cardinal: the cardinal of the empty set

This item is an example: it computes the set-level cardinal of the empty set. The cardinal of a set is the
set of pure sets in the first stage `V_β₀` of the cumulative hierarchy that are equinumerous with it, where
`β₀` is the least ordinal for which such a set exists. For the empty set the book says that the cardinal is
`{∅}`, that `{∅}` is a subset of `V_1`, and that `β₀ = 1`. The formalization states these three claims about
the named glossary objects `ZFSet.scottCard` and `ZFSet.scottRank` (the Scott cardinal and its rank), and
writes the stage `V_1` as `ZFSet.vonNeumann 1`, indexed by the ordinal `1`. The book's general definition of
the cardinal is the glossary item 3.D.cardinal_number and is not restated here.

No claim of the item is deferred.
-/

namespace Halbeisen

universe u

/-- The first stage `V_1` is the set whose only member is the empty set. -/
private theorem vonNeumann_one_eq_singleton_empty :
    ZFSet.vonNeumann (1 : Ordinal.{u}) = ({∅} : ZFSet.{u}) := by
  have h := ZFSet.vonNeumann_add_one (0 : Ordinal.{u})
  rw [zero_add, ZFSet.vonNeumann_zero] at h
  rw [h]
  ext y
  rw [ZFSet.mem_powerset, ZFSet.mem_singleton]
  constructor
  · intro hy
    rw [ZFSet.eq_empty]
    intro z hz
    exact ZFSet.notMem_empty _ (hy hz)
  · rintro rfl
    intro z hz
    exact absurd hz (ZFSet.notMem_empty _)

/-- The rank of the empty set is `1`: the first stage `V_1` already contains a copy of `∅`, and the
stage `V_0` is empty, so no smaller stage works. -/
private theorem scottRank_empty_aux : ZFSet.scottRank (∅ : ZFSet.{u}) = 1 := by
  apply le_antisymm
  · apply csInf_le'
    refine ⟨∅, ?_, ⟨Equiv.refl _⟩⟩
    rw [vonNeumann_one_eq_singleton_empty]
    exact ZFSet.mem_singleton.2 rfl
  · obtain ⟨B, hB, -⟩ := ZFSet.scottRank_spec (∅ : ZFSet.{u})
    apply Order.one_le_iff_ne_zero.2
    intro h0
    rw [h0, ZFSet.vonNeumann_zero] at hB
    exact ZFSet.notMem_empty _ hB

/-- Halbeisen 3.S.empty_cardinal. The set-level cardinal of the empty set is the set `{∅}`. -/
theorem scottCard_empty_eq_singleton_empty :
    ZFSet.scottCard (∅ : ZFSet.{u}) = {∅} := by
  ext B
  rw [ZFSet.mem_scottCard_iff, scottRank_empty_aux, vonNeumann_one_eq_singleton_empty,
    ZFSet.mem_singleton]
  constructor
  · rintro ⟨hB, -⟩
    exact hB
  · rintro rfl
    exact ⟨rfl, ⟨Equiv.refl _⟩⟩

/-- Halbeisen 3.S.empty_cardinal. The singleton `{∅}` is a subset of the first stage `V_1`. -/
theorem singleton_empty_subset_vonNeumann_one :
    ({∅} : ZFSet.{u}) ⊆ ZFSet.vonNeumann (1 : Ordinal.{u}) := by
  rw [vonNeumann_one_eq_singleton_empty]

/-- Halbeisen 3.S.empty_cardinal. The rank `β₀` of the cardinal of the empty set is `1`. -/
theorem scottRank_empty_eq_one :
    ZFSet.scottRank (∅ : ZFSet.{u}) = 1 :=
  scottRank_empty_aux

end Halbeisen

end S_empty_cardinal

section I3_17

/-!
## Halbeisen 3.17: the real numbers are uncountable

Halbeisen 3.17. The set of real numbers is not countable. The real line is Lean's `ℝ`, and the claim is
about the whole carrier, `Set.univ : Set ℝ`, with "countable" read as in the glossary (finite or countably
infinite, Mathlib's `Set.Countable`), so "uncountable" is its negation. The statement is at type level and
adds no hypothesis.

The proof follows the book. If the reals were countable, then by the cardinality identity of 3.15 the
subsets of the naturals would be countable too. A countable nonempty set is the image of the naturals under a
surjection, and a diagonal argument shows that no map from the naturals onto the subsets of the naturals
exists: the set of naturals `n` that are missing from the `n`-th set in the list is not in the list. The
subsets of the naturals are identified with the functions from the naturals to two-element sets, as in the
book, so the diagonal set is the function that flips each value on the diagonal; this is Mathlib's Cantor
diagonal theorem for `Set ℕ`.

The item has no deferred parts.
-/

namespace Halbeisen

/-- Halbeisen 3.17. The set of all real numbers is not countable. -/
theorem univ_real_not_countable : ¬ (Set.univ : Set ℝ).Countable := by
  intro h
  have hR : Countable ℝ := Set.countable_univ_iff.mp h
  have hle : Cardinal.mk (Set ℕ) ≤ Cardinal.aleph0 := by
    rw [← mk_real_eq_mk_set_nat]
    exact Cardinal.mk_le_aleph0_iff.mpr hR
  have hS : Countable (Set ℕ) := Cardinal.mk_le_aleph0_iff.mp hle
  obtain ⟨g, hg⟩ := exists_surjective_nat (Set ℕ)
  exact Function.cantor_surjective g hg

end Halbeisen

end I3_17

section I3_18

/-!
## Halbeisen 3.18: Cantor's theorem for cardinals

For every cardinal `m`, the cardinal `2 ^ m` is strictly larger than `m`. The statement is about cardinal
numbers, so it lives on Mathlib's `Cardinal.{u}` and uses Mathlib's cardinal exponentiation, as the glossary
does for cardinal arithmetic. The book's cardinal `m` is quantified over all cardinals, with no restriction
and no added hypothesis. The proof is Mathlib's `Cardinal.cantor`, which is the diagonal argument for power sets:
an injection of `m` into `2 ^ m` exists, and no map from `m` onto `2 ^ m` can be surjective, because the set of
elements that are not in their own image escapes every image.

Nothing is omitted: the item has no deferred parts.
-/

universe u

namespace Halbeisen

/-- Halbeisen 3.18. For every cardinal `m`, the cardinal `2 ^ m` is strictly greater than `m`. -/
theorem lt_two_pow_cardinal (m : Cardinal.{u}) : m < 2 ^ m :=
  Cardinal.cantor m

end Halbeisen

end I3_18

section S_arbitrarily_large_cardinals

/-!
## Halbeisen 3.S.arbitrarily_large_cardinals: there is no largest cardinal

The item observes that Cantor's theorem yields cardinals of unbounded size: for every cardinal there is a
strictly larger one. The Lean statement takes cardinals at Mathlib's `Cardinal.{u}` (the type level of the
glossary), so the claim is universe-polymorphic. It is a single claim with no deferred parts
and no added hypothesis. The formal proof goes through Mathlib's form of Cantor's theorem, `κ < 2 ^ κ`,
which is the book's Theorem 3.18, taken from Mathlib rather than reproved here. The witness is the power
set cardinal `2 ^ κ`.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.arbitrarily_large_cardinals. For every cardinal there is a strictly larger cardinal. -/
theorem exists_gt_cardinal : ∀ κ : Cardinal.{u}, ∃ μ : Cardinal.{u}, κ < μ := fun κ =>
  ⟨2 ^ κ, Cardinal.cantor κ⟩

end Halbeisen

end S_arbitrarily_large_cardinals

section I3_19

/-!
## Halbeisen 3.19: ordinals related by an order-preserving bijection are equal

The item concerns two ordinals `α` and `β`, both members of the class `Ω` of all ordinals, and a bijection
`f : α → β` that preserves the membership order: whenever `γ₁ ∈ γ₂` for members `γ₁, γ₂` of `α`, the image
`f γ₁` is a member of the image `f γ₂`. The conclusion is that `α = β`.

Ordinals are pure sets, so the statement is made on `ZFSet`. Each ordinal is a set satisfying
`ZFSet.IsOrdinal`, and the bijection is a Lean equivalence between the member types `↥α` and `↥β`, as the
glossary convention for bijections between sets prescribes. The order-preservation hypothesis is the one
the book states, in its forward direction only; no hypothesis is added.

The proof follows the book's minimal-counterexample argument, by well-founded induction on the ordinal `α`
(the membership relation on pure sets is well-founded). If an order-preserving bijection maps `α` onto `β`
with `β ∈ α`, then the bijection sends `β` into `β` itself, and its restriction to `β` is an order-preserving
bijection of `β` onto a member of `β`, which the induction hypothesis excludes. Trichotomy of ordinals and the
inverse-direction argument then reduce the theorem to that case.
-/

namespace Halbeisen

universe u

/-- Auxiliary form of the minimal-counterexample argument: no ordinal `β` that is a member of an ordinal `A`
is order-isomorphic to `A` by an order-preserving bijection. Proved by well-founded induction on `A`. -/
private theorem no_orderPreserving_equiv_of_mem (A : ZFSet.{u}) :
    A.IsOrdinal → ∀ (β : ZFSet.{u}), β.IsOrdinal → ∀ (f : ↥A ≃ ↥β),
      (∀ γ₁ γ₂ : ↥A, γ₁.1 ∈ γ₂.1 → (f γ₁).1 ∈ (f γ₂).1) → β ∈ A → False := by
  refine ZFSet.mem_wf.induction (C := fun A : ZFSet.{u} => A.IsOrdinal → ∀ (β : ZFSet.{u}), β.IsOrdinal →
    ∀ (f : ↥A ≃ ↥β), (∀ γ₁ γ₂ : ↥A, γ₁.1 ∈ γ₂.1 → (f γ₁).1 ∈ (f γ₂).1) → β ∈ A → False) A ?_
  intro A IH hA β hβ f hf hβA
  -- the image `s` of the element `β` of `A` under the bijection
  have hfb : (f ⟨β, hβA⟩).1 ∈ β := (f ⟨β, hβA⟩).2
  have hs : (f ⟨β, hβA⟩).1.IsOrdinal := hβ.mem hfb
  -- elements of `β` are elements of `A`
  have hsub : ∀ x : ↥β, x.1 ∈ A := fun x => hA.mem_trans x.2 hβA
  -- the preimage of a member of the image of `β` lies in `β`
  have key : ∀ y : ↥(f ⟨β, hβA⟩).1, (f.symm ⟨y.1, hβ.mem_trans y.2 hfb⟩).1 ∈ β := by
    intro y
    have hfz := f.apply_symm_apply ⟨y.1, hβ.mem_trans y.2 hfb⟩
    have hzA : (f.symm ⟨y.1, hβ.mem_trans y.2 hfb⟩).1.IsOrdinal :=
      hA.mem (f.symm ⟨y.1, hβ.mem_trans y.2 hfb⟩).2
    rcases hzA.mem_trichotomous hβ with h1 | h1 | h1
    · exact h1
    · exfalso
      have hzb : f.symm ⟨y.1, hβ.mem_trans y.2 hfb⟩ = ⟨β, hβA⟩ := Subtype.ext h1
      rw [hzb] at hfz
      have hy : (f ⟨β, hβA⟩).1 = y.1 := congrArg Subtype.val hfz
      have hy' : (f ⟨β, hβA⟩).1 ∈ (f ⟨β, hβA⟩).1 := by
        have h2 := y.2
        rw [← hy] at h2
        exact h2
      exact ZFSet.mem_irrefl _ hy'
    · exfalso
      have h4 := hf ⟨β, hβA⟩ (f.symm ⟨y.1, hβ.mem_trans y.2 hfb⟩) h1
      rw [hfz] at h4
      exact ZFSet.mem_asymm h4 y.2
  -- the restriction of `f` to `β`, as a bijection onto the image `s`
  let e : ↥β ≃ ↥(f ⟨β, hβA⟩).1 :=
    { toFun := fun x => ⟨(f ⟨x.1, hsub x⟩).1, hf ⟨x.1, hsub x⟩ ⟨β, hβA⟩ x.2⟩
      invFun := fun y => ⟨(f.symm ⟨y.1, hβ.mem_trans y.2 hfb⟩).1, key y⟩
      left_inv := fun x => by
        have h := congrArg Subtype.val (f.symm_apply_apply ⟨x.1, hsub x⟩)
        exact Subtype.ext h
      right_inv := fun y => by
        have h := congrArg Subtype.val (f.apply_symm_apply ⟨y.1, hβ.mem_trans y.2 hfb⟩)
        exact Subtype.ext h }
  have hge : ∀ γ₁ γ₂ : ↥β, γ₁.1 ∈ γ₂.1 → (e γ₁).1 ∈ (e γ₂).1 :=
    fun γ₁ γ₂ h => hf ⟨γ₁.1, hsub γ₁⟩ ⟨γ₂.1, hsub γ₂⟩ h
  exact IH β hβA hβ (f ⟨β, hβA⟩).1 hs e hge hfb

/-- Halbeisen 3.19. Let `α` and `β` be ordinals and `f : α → β` a bijection that preserves the membership
order (if `γ₁ ∈ γ₂` for members of `α`, then `f γ₁ ∈ f γ₂`). Then `α = β`. -/
theorem eq_of_order_preserving_equiv (α β : ZFSet.{u}) (hα : α.IsOrdinal) (hβ : β.IsOrdinal)
    (f : ↥α ≃ ↥β) (hf : ∀ γ₁ γ₂ : ↥α, γ₁.1 ∈ γ₂.1 → (f γ₁).1 ∈ (f γ₂).1) :
    α = β := by
  rcases hα.mem_trichotomous hβ with h | h | h
  · -- `α ∈ β`: the inverse bijection is order-preserving too, so the auxiliary result applies to `β`
    exfalso
    have hinv : ∀ δ₁ δ₂ : ↥β, δ₁.1 ∈ δ₂.1 → (f.symm δ₁).1 ∈ (f.symm δ₂).1 := by
      intro δ₁ δ₂ h12
      rcases (hα.mem (f.symm δ₁).2).mem_trichotomous (hα.mem (f.symm δ₂).2) with h' | h' | h'
      · exact h'
      · exfalso
        have hxy : f.symm δ₁ = f.symm δ₂ := Subtype.ext h'
        have hδ : δ₁ = δ₂ := by
          have := congrArg f hxy
          rwa [f.apply_symm_apply, f.apply_symm_apply] at this
        subst hδ
        exact ZFSet.mem_irrefl _ h12
      · exfalso
        have h3 := hf (f.symm δ₂) (f.symm δ₁) h'
        rw [f.apply_symm_apply, f.apply_symm_apply] at h3
        exact ZFSet.mem_asymm h12 h3
    exact no_orderPreserving_equiv_of_mem β hβ α hα f.symm hinv h
  · exact h
  · -- `β ∈ α`: the auxiliary result applies to `α` directly
    exfalso
    exact no_orderPreserving_equiv_of_mem α hα β hβ f hf h

end Halbeisen

end I3_19

section I3_20

/-!
## Halbeisen 3.20: the order type of a well-ordered set is a unique ordinal

Let `A` be a set and `R` a well-ordering of its members. The item introduces the order type `o.t.(R)`
as an ordinal set, together with a bijection onto `A` that carries membership between members of the
ordinal to the relation `R` between their images, and says that this ordinal is unique with that
property. The named object is the glossary's `ZFSet.orderType`, so the first statement is about it,
and the second says that the ordinal set with the property is unique. The statements are made on
`ZFSet`, since they concern which set an ordinal is. A well-ordering is Mathlib's `IsWellOrder` on the
members of `A`, as in the glossary.

No hypothesis is added. The empty case is covered by the empty ordinal and the empty bijection.

The existence part is proved by transporting the ordinal `Ordinal.type` of the induced well-order along
the enumeration of its initial segments, and the uniqueness part by a membership-preserving bijection
between two ordinal sets, which forces the two sets to coincide.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.20 helper. Two ordinal sets joined by a map `g` that sends members of `x` into `y`,
is onto `y`, and preserves membership in both directions, are equal. The map fixes every member of
`x`: by induction on the member, its image is the set of earlier members, which are fixed. -/
private theorem eq_of_mem_preserving (x y : ZFSet.{u}) (hx : x.IsOrdinal) (hy : y.IsOrdinal)
    (g : ZFSet.{u} → ZFSet.{u}) (hmaps : ∀ a ∈ x, g a ∈ y) (hsurj : ∀ c ∈ y, ∃ b ∈ x, g b = c)
    (hmem : ∀ a ∈ x, ∀ b ∈ x, a ∈ b ↔ g a ∈ g b) : x = y := by
  have key : ∀ a : ZFSet.{u}, a ∈ x → g a = a := by
    refine fun a => ZFSet.inductionOn (p := fun a => a ∈ x → g a = a) a ?_
    intro a ih ha
    have hxa : a ⊆ x := hx.subset_of_mem ha
    ext c
    constructor
    · intro hc
      have hcy : c ∈ y := hy.subset_of_mem (hmaps a ha) hc
      obtain ⟨b, hb, hbc⟩ := hsurj c hcy
      subst hbc
      have hba : b ∈ a := (hmem b hb a ha).2 hc
      rw [ih b hba (hxa hba)]
      exact hba
    · intro hc
      have hgc : g c = c := ih c hc (hxa hc)
      have h := (hmem c (hxa hc) a ha).1 hc
      rw [hgc] at h
      exact h
  ext c
  constructor
  · intro hc
    have h := hmaps c hc
    rwa [key c hc] at h
  · intro hc
    obtain ⟨b, hb, hbc⟩ := hsurj c hc
    rw [← hbc, key b hb]
    exact hb

/-- Halbeisen 3.20 helper. The order type of a well-ordering `r` on a type `β` that is in bijection
with `A` by `e`, with `r` matching `R` through `e`, is a set in bijection with `A`, with membership
corresponding to `R`. The bijection sends a member `b` of the ordinal to the element of `β` enumerated
at the initial segment below `b`. -/
private theorem exists_iso_type_toZFSet (A : ZFSet.{u}) (R : ↥A → ↥A → Prop) {β : Type u}
    (r : β → β → Prop) [IsWellOrder β r] (e : β ≃ ↥A) (he : ∀ a b : β, r a b ↔ R (e a) (e b)) :
    ∃ w : ↥(Ordinal.type r).toZFSet ≃ ↥A,
      ∀ a b : ↥(Ordinal.type r).toZFSet, a.1 ∈ b.1 ↔ R (w a) (w b) := by
  let F : Set.Iio (Ordinal.type r) → ↥(Ordinal.type r).toZFSet := fun a =>
    ⟨a.1.toZFSet, Ordinal.mem_toZFSet_iff.2 ⟨a.1, a.2, rfl⟩⟩
  have hF : Function.Bijective F := by
    constructor
    · intro a b hab
      apply Subtype.ext
      apply Ordinal.toZFSet_injective
      exact congrArg Subtype.val hab
    · intro x
      obtain ⟨a, ha, hax⟩ := Ordinal.mem_toZFSet_iff.1 x.2
      exact ⟨⟨a, ha⟩, Subtype.ext hax⟩
  refine ⟨(Equiv.ofBijective F hF).symm.trans ((Ordinal.enum r).toEquiv.trans e), ?_⟩
  have hw : ∀ c : Set.Iio (Ordinal.type r),
      ((Equiv.ofBijective F hF).symm.trans ((Ordinal.enum r).toEquiv.trans e)) (F c)
        = e ((Ordinal.enum r) c) := fun c => by
    rw [Equiv.trans_apply, Equiv.ofBijective_symm_apply_apply]
    rfl
  intro p q
  obtain ⟨a, rfl⟩ := hF.2 p
  obtain ⟨b, rfl⟩ := hF.2 q
  rw [hw a, hw b]
  show a.1.toZFSet ∈ b.1.toZFSet ↔ _
  rw [Ordinal.toZFSet_mem_toZFSet_iff, ← he]
  exact ((Ordinal.enum r).map_rel_iff).symm

/-- Halbeisen 3.20. The order type of a well-ordering of a set is an ordinal, and it is in bijection
with the set so that membership corresponds to the well-ordering. -/
theorem orderType_isOrdinal_and_iso (A : ZFSet.{u}) (R : ↥A → ↥A → Prop) [IsWellOrder ↥A R] :
    (ZFSet.orderType A R).IsOrdinal ∧
      ∃ w : ↥(ZFSet.orderType A R) ≃ ↥A,
        ∀ a b : ↥(ZFSet.orderType A R), a.1 ∈ b.1 ↔ R (w a) (w b) := by
  refine ⟨ZFSet.isOrdinal_orderType A R, ?_⟩
  exact exists_iso_type_toZFSet A R ((equivShrink.{u} ↥A).symm ⁻¹'o R) (equivShrink.{u} ↥A).symm
    (fun _ _ => Iff.rfl)

/-- Halbeisen 3.20 (uniqueness). For a well-ordering of a set, there is exactly one ordinal set that is
in bijection with the set so that membership corresponds to the well-ordering. -/
theorem exists_unique_ordinal_iso (A : ZFSet.{u}) (R : ↥A → ↥A → Prop) [IsWellOrder ↥A R] :
    ∃! o : ZFSet.{u}, o.IsOrdinal ∧
      ∃ w : ↥o ≃ ↥A, ∀ a b : ↥o, a.1 ∈ b.1 ↔ R (w a) (w b) := by
  classical
  obtain ⟨hO, w, hw⟩ := orderType_isOrdinal_and_iso A R
  refine ⟨ZFSet.orderType A R, ⟨hO, w, hw⟩, ?_⟩
  rintro o' ⟨ho', w', hw'⟩
  refine (eq_of_mem_preserving o' (ZFSet.orderType A R) ho' hO
    (fun a => if h : a ∈ o' then (w.symm (w' ⟨a, h⟩)).1 else a) ?_ ?_ ?_)
  · intro a ha
    simp only [ha, ↓reduceDIte]
    exact (w.symm (w' ⟨a, ha⟩)).2
  · intro c hc
    have hmem : (w'.symm (w ⟨c, hc⟩)).1 ∈ o' := (w'.symm (w ⟨c, hc⟩)).2
    refine ⟨(w'.symm (w ⟨c, hc⟩)).1, hmem, ?_⟩
    simp only [hmem, ↓reduceDIte]
    have h2 : w' ⟨(w'.symm (w ⟨c, hc⟩)).1, hmem⟩ = w ⟨c, hc⟩ := Equiv.apply_symm_apply _ _
    rw [h2, Equiv.symm_apply_apply]
  · intro a ha b hb
    simp only [ha, hb, ↓reduceDIte]
    have h1 := hw (w.symm (w' ⟨a, ha⟩)) (w.symm (w' ⟨b, hb⟩))
    rw [Equiv.apply_symm_apply, Equiv.apply_symm_apply] at h1
    rw [h1]
    exact hw' ⟨a, ha⟩ ⟨b, hb⟩

end Halbeisen

end I3_20

section S_wellorder_q_r

/-!
## Halbeisen 3.S.wellorder_q_r: the rationals and the reals are not easily well-ordered

The item is an illustration before the Well-Ordering Principle. The rationals and the reals are both
linearly ordered by their usual order, but that order is dense, so it is far from a well-ordering. The
rationals are countable, and a bijection with the natural numbers yields a well-ordering of the rationals.
The formal content is: the usual order on `ℚ` and on `ℝ` is a linear ordering of the whole set and is
dense; a bijection `ℚ → ℕ` exists and induces a well-ordering of `ℚ`; and neither the usual order on `ℚ`
nor the usual order on `ℝ` is a well-ordering. The orders are the glossary relations `IsLinearOrderingOn`
and `IsWellOrderingOn` on the whole set, with the relation given as the set of pairs `(q, p)` with
`q < p`, or with `f q < f p` in the bijection case. The item's remark that the book's other attempts to
well-order the reals fail is a heuristic about explicit constructions and is not formalized. The rationals
being countable is stated here directly, although the book proves it later as Fact 5.0; the statement is
the one the item makes, namely the existence of a bijection between `ℚ` and `ℕ`.
-/

namespace Halbeisen

open Set

/-- Pulling a strict linear order back along an injective map gives a linear ordering of the whole
type. -/
private theorem isLinearOrderingOn_univ_comap {α β : Type} [LinearOrder β] (f : α → β)
    (hf : Function.Injective f) :
    IsLinearOrderingOn (Set.univ : Set α) {p : α × α | f p.1 < f p.2} := by
  refine ⟨fun x _ y _ => ?_, fun x _ => ?_, fun x _ y _ h1 h2 => ?_, fun x _ y _ z _ h1 h2 => ?_⟩
  · rcases lt_trichotomy (f x) (f y) with h | h | h
    · exact Or.inl h
    · exact Or.inr (Or.inl (hf h))
    · exact Or.inr (Or.inr h)
  · exact lt_irrefl _
  · exact lt_asymm h1 h2
  · exact lt_trans h1 h2

/-- An injection of a type into `ℕ` pulls the order of `ℕ` back to a well-ordering of the whole type. -/
private theorem isWellOrderingOn_univ_comap_nat {α : Type} (f : α → ℕ) (hf : Function.Injective f) :
    IsWellOrderingOn (Set.univ : Set α) {p : α × α | f p.1 < f p.2} := by
  refine ⟨isLinearOrderingOn_univ_comap f hf, fun S _ hS => ?_⟩
  obtain ⟨x, hx⟩ := hS
  obtain ⟨_, ⟨y, hy, rfl⟩, hmin⟩ :=
    WellFounded.has_min wellFounded_lt (f '' S) ⟨f x, x, hx, rfl⟩
  refine ⟨y, hy, fun z hz hne => ?_⟩
  have h1 : f y ≤ f z := not_lt.1 (fun h => hmin (f z) ⟨z, hz, rfl⟩ h)
  exact lt_of_le_of_ne h1 (fun h => hne (hf h).symm)

/-- Halbeisen 3.S.wellorder_q_r. The usual order of the rationals is a linear ordering of `ℚ`. -/
theorem rat_lt_isLinearOrderingOn :
    IsLinearOrderingOn (Set.univ : Set ℚ) {p : ℚ × ℚ | p.1 < p.2} :=
  isLinearOrderingOn_univ_comap id Function.injective_id

/-- Halbeisen 3.S.wellorder_q_r. The usual order of the reals is a linear ordering of `ℝ`. -/
theorem real_lt_isLinearOrderingOn :
    IsLinearOrderingOn (Set.univ : Set ℝ) {p : ℝ × ℝ | p.1 < p.2} :=
  isLinearOrderingOn_univ_comap id Function.injective_id

/-- Halbeisen 3.S.wellorder_q_r. Between any two rationals with the first smaller than the second there
is a rational strictly between them. -/
theorem rat_lt_dense : ∀ x y : ℚ, x < y → ∃ z : ℚ, x < z ∧ z < y :=
  fun _ _ h => exists_between h

/-- Halbeisen 3.S.wellorder_q_r. Between any two reals with the first smaller than the second there is a
real strictly between them. -/
theorem real_lt_dense : ∀ x y : ℝ, x < y → ∃ z : ℝ, x < z ∧ z < y :=
  fun _ _ h => exists_between h

/-- Halbeisen 3.S.wellorder_q_r. The rationals are countable: there is a bijection between `ℚ` and `ℕ`,
the natural numbers standing for `ω`. -/
theorem rat_exists_bijection_nat : ∃ f : ℚ → ℕ, Function.Bijective f :=
  ⟨Denumerable.eqv ℚ, (Denumerable.eqv ℚ).bijective⟩

/-- Halbeisen 3.S.wellorder_q_r. Given any bijection `f` from `ℚ` to `ℕ`, the relation `q ≺ p` given by
`f q < f p` is a well-ordering of `ℚ`. -/
theorem rat_wellOrdering_of_bijection (f : ℚ → ℕ) (hf : Function.Bijective f) :
    IsWellOrderingOn (Set.univ : Set ℚ) {p : ℚ × ℚ | f p.1 < f p.2} :=
  isWellOrderingOn_univ_comap_nat f hf.1

/-- Halbeisen 3.S.wellorder_q_r. The usual order of the rationals is not a well-ordering of `ℚ`. -/
theorem rat_lt_not_wellOrdering :
    ¬ IsWellOrderingOn (Set.univ : Set ℚ) {p : ℚ × ℚ | p.1 < p.2} := by
  rintro ⟨-, hmin⟩
  obtain ⟨x₀, -, h⟩ := hmin Set.univ (Set.subset_univ _) ⟨0, Set.mem_univ _⟩
  have hlt : x₀ - 1 < x₀ := by linarith
  have := h (x₀ - 1) (Set.mem_univ _) hlt.ne
  have hc : x₀ < x₀ - 1 := this
  linarith

/-- Halbeisen 3.S.wellorder_q_r. The usual order of the reals is not a well-ordering of `ℝ`. -/
theorem real_lt_not_wellOrdering :
    ¬ IsWellOrderingOn (Set.univ : Set ℝ) {p : ℝ × ℝ | p.1 < p.2} := by
  rintro ⟨-, hmin⟩
  obtain ⟨x₀, -, h⟩ := hmin Set.univ (Set.subset_univ _) ⟨0, Set.mem_univ _⟩
  have hlt : x₀ - 1 < x₀ := by linarith
  have := h (x₀ - 1) (Set.mem_univ _) hlt.ne
  have hc : x₀ < x₀ - 1 := this
  linarith

end Halbeisen

end S_wellorder_q_r

section S_cardinal_examples

/-!
## Halbeisen 3.S.cardinal_examples: ordinals that are, and are not, their own cardinalities

The item gives examples of the ordinal-valued cardinality `|A|` (the glossary's `(Cardinal.mk A).ord`, here
applied to an ordinal `α` read as a type through Mathlib's `Ordinal.card`). A natural number `n` has cardinality
`n`, and `ω` has cardinality `ω`. In general an ordinal `α` need not satisfy `|α| = α`: the ordinal `ω + 1` has
cardinality `ω`, which differs from `ω + 1`. Some other ordinals beyond `ω` do satisfy `|α| = α`; the item
records this and then leads to a definition, which is not a claim of the item and is not stated here.

The statements are at the type level of the chapter (table A, cardinal and ordinal arithmetic), on Mathlib's
`Ordinal.{u}` with `ω` as `Ordinal.omega0` and the sum as Mathlib's ordinal addition. The universe is `u`.

Nothing in the item is deferred, and no degenerate-case hypothesis is needed.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.cardinal_examples. For every natural number `n`, the cardinality of the ordinal `n` is `n`. -/
theorem card_ord_natCast_eq (n : ℕ) :
    (Ordinal.card (n : Ordinal.{u})).ord = (n : Ordinal.{u}) := by
  rw [Ordinal.card_nat, Cardinal.ord_natCast]

/-- Halbeisen 3.S.cardinal_examples. The cardinality of the ordinal `ω` is `ω`. -/
theorem card_ord_omega0_eq :
    (Ordinal.card (Ordinal.omega0.{u})).ord = Ordinal.omega0.{u} := by
  rw [Ordinal.card_omega0, Cardinal.ord_aleph0]

/-- Halbeisen 3.S.cardinal_examples. The ordinal `ω + 1` has cardinality `ω`. -/
theorem card_ord_omega0_add_one_eq_omega0 :
    (Ordinal.card (Ordinal.omega0.{u} + 1)).ord = Ordinal.omega0.{u} := by
  rw [Ordinal.card_add, Ordinal.card_omega0, Ordinal.card_one, Cardinal.add_one_of_aleph0_le le_rfl,
    Cardinal.ord_aleph0]

/-- Halbeisen 3.S.cardinal_examples. The cardinality of the ordinal `ω + 1` is not `ω + 1` itself. -/
theorem card_ord_omega0_add_one_ne_self :
    (Ordinal.card (Ordinal.omega0.{u} + 1)).ord ≠ Ordinal.omega0.{u} + 1 := by
  rw [card_ord_omega0_add_one_eq_omega0]
  exact (lt_add_one Ordinal.omega0.{u}).ne

/-- Halbeisen 3.S.cardinal_examples. It is not the case that every ordinal is equal to its own cardinality. -/
theorem not_forall_card_ord_eq_self :
    ¬ ∀ α : Ordinal.{u}, (Ordinal.card α).ord = α := by
  intro h
  exact card_ord_omega0_add_one_ne_self (h _)

/-- Halbeisen 3.S.cardinal_examples. Some ordinal other than `ω` and other than every natural number is equal
to its own cardinality. -/
theorem exists_card_ord_eq_self_ne_omega0_ne_natCast :
    ∃ α : Ordinal.{u}, α ≠ Ordinal.omega0.{u} ∧ (∀ n : ℕ, α ≠ (n : Ordinal.{u})) ∧
      (Ordinal.card α).ord = α := by
  refine ⟨Ordinal.omega 1, Ordinal.omega0_lt_omega_one.ne', fun n hn => ?_, ?_⟩
  · exact ((Ordinal.natCast_lt_omega0 n).trans Ordinal.omega0_lt_omega_one).ne' hn
  · rw [Ordinal.card_omega, Cardinal.ord_aleph]

end Halbeisen

end S_cardinal_examples

section S_aleph_small_facts

/-!
## Halbeisen 3.S.aleph_small_facts: the first uncountable limit cardinal and the first uncountable cardinal

The item states two consequences of the definition of the alephs: the aleph with index `ω` is the least
uncountable limit cardinal, and the aleph with index `1` is the successor of `ℵ₀` and the least
uncountable cardinal. Both are stated at the level of Mathlib's cardinals, with the glossary's
`Halbeisen.IsLimitCardinal` for the book's limit cardinals (which include `0`). Since the book gives no
separate notion of an uncountable cardinal, a cardinal `μ` is taken to be uncountable when `ℵ₀ < μ`,
which is the same as `μ` not being the cardinality of a countable set. Each claim is stated as the
least element of the class of cardinals with the stated property, so that both membership and
minimality are part of the statement. No hypothesis is added, and nothing is left unformalized.

The proofs follow the reasoning of the item. An aleph with a finite index is a successor, so an
uncountable limit cardinal must have an infinite index, and the alephs are increasing in their index.
The aleph with index `1` is the successor of `ℵ₀`, and an uncountable cardinal is at least that successor.
-/

namespace Halbeisen

universe u

/-- The aleph with index `ω` is not a successor cardinal. If `ℵ_ω = κ⁺`, then `κ` is either finite,
so that `κ⁺ ≤ ℵ₀ < ℵ_ω`, or `κ = ℵ_o` for some ordinal `o`, and then `ℵ_(o+1) = ℵ_ω` forces `o + 1 = ω`,
which is impossible because `ω` is a successor limit. -/
private theorem aleph_omega0_not_successor :
    ¬ IsSuccessorCardinal (Cardinal.aleph.{u} Ordinal.omega0) := by
  rintro ⟨κ, hκ⟩
  by_cases hfin : κ < Cardinal.aleph0
  · have h1 : Order.succ κ ≤ Cardinal.aleph0 := Order.succ_le_of_lt hfin
    have h2 : Cardinal.aleph0 < Cardinal.aleph.{u} Ordinal.omega0 := by
      rw [← Cardinal.aleph_zero]
      exact Cardinal.aleph_lt_aleph.2 Ordinal.omega0_pos
    rw [← hκ] at h1
    exact absurd h1 (not_le.2 h2)
  · obtain ⟨o, rfl⟩ := Cardinal.mem_range_aleph_iff.2 (not_lt.1 hfin)
    rw [Cardinal.succ_aleph] at hκ
    have hle1 : Ordinal.omega0 ≤ o + 1 := Cardinal.aleph_le_aleph.1 hκ.le
    have hle2 : o + 1 ≤ Ordinal.omega0 := Cardinal.aleph_le_aleph.1 hκ.ge
    have heq : Ordinal.omega0 = o + 1 := le_antisymm hle1 hle2
    have hlt : o < Ordinal.omega0 := by
      rw [heq]
      exact lt_add_one o
    have hsucc := Ordinal.isSuccLimit_omega0.succ_lt hlt
    rw [Order.succ_eq_add_one, ← heq] at hsucc
    exact lt_irrefl _ hsucc

/-- Halbeisen 3.S.aleph_small_facts. The aleph with index `ω` is the least uncountable limit cardinal:
it is a limit cardinal, it is uncountable, and every uncountable limit cardinal is at least it. -/
theorem aleph_omega_isLeast_uncountable_limit :
    IsLeast {μ : Cardinal.{u} | IsLimitCardinal μ ∧ Cardinal.aleph0 < μ}
      (Cardinal.aleph Ordinal.omega0) := by
  refine ⟨⟨aleph_omega0_not_successor, ?_⟩, ?_⟩
  · rw [← Cardinal.aleph_zero]
    exact Cardinal.aleph_lt_aleph.2 Ordinal.omega0_pos
  · rintro μ ⟨hlim, hgt⟩
    obtain ⟨o, rfl⟩ := Cardinal.mem_range_aleph_iff.2 hgt.le
    by_cases ho : o < Ordinal.omega0
    · obtain ⟨n, rfl⟩ := Ordinal.lt_omega0.1 ho
      cases n with
      | zero => simp at hgt
      | succ k =>
        exfalso
        exact hlim ⟨Cardinal.aleph (k : Ordinal), by rw [Cardinal.succ_aleph, Nat.cast_succ]⟩
    · exact Cardinal.aleph_le_aleph.2 (not_lt.1 ho)

/-- Halbeisen 3.S.aleph_small_facts. The aleph with index `1` is the least uncountable cardinal: it is
uncountable, and every uncountable cardinal is at least it. -/
theorem aleph_one_isLeast_uncountable :
    IsLeast {μ : Cardinal.{u} | Cardinal.aleph0 < μ} (Cardinal.aleph 1) :=
  ⟨Cardinal.aleph0_lt_aleph_one, fun _ hμ => Cardinal.aleph_one_le_iff.2 hμ⟩

/-- Halbeisen 3.S.aleph_small_facts. The aleph with index `1` is the successor of `ℵ₀`, that is, `ω₁`
is `ω₀⁺`. -/
theorem aleph_one_eq_succ_aleph_zero :
    Cardinal.aleph 1 = Order.succ (Cardinal.aleph 0) := by
  rw [Cardinal.aleph_zero]
  exact Cardinal.succ_aleph0.symm

end Halbeisen

end S_aleph_small_facts

section S_aleph_all_infinite

/-!
## Halbeisen 3.S.aleph_all_infinite: the alephs are exactly the infinite cardinals

The item says that the alephs `ω_α`, for ordinals `α`, are the class of all infinite cardinals: every
infinite cardinal is some `ω_α`. Here the aleph `ω_α` is `Cardinal.aleph α` (Mathlib's `ℵ_`), and "infinite
cardinal" is the glossary notion `IsInfiniteCardinal`, which is "not finite" and is bridged to `ℵ₀ ≤ κ`.
The statement "is the class of all infinite cardinals" has two inclusions. The book spells out the one
that every infinite cardinal is an aleph, and we state it as the main theorem; the converse inclusion,
that every aleph is an infinite cardinal, is stated as a separate theorem. Both are type-level statements
about `Cardinal.{u}` and `Ordinal.{u}`, so they are universe-polymorphic.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.aleph_all_infinite. Every infinite cardinal `κ` equals `ω_α` (that is `Cardinal.aleph α`)
for some ordinal `α`. -/
theorem exists_aleph_eq_of_isInfiniteCardinal (κ : Cardinal.{u}) (hκ : IsInfiniteCardinal κ) :
    ∃ α : Ordinal.{u}, κ = Cardinal.aleph α :=
  (isAleph_iff κ).2 hκ

/-- Halbeisen 3.S.aleph_all_infinite (converse inclusion of "is the class of all infinite cardinals").
Every aleph `ω_α` is an infinite cardinal. -/
theorem isInfiniteCardinal_aleph (α : Ordinal.{u}) :
    IsInfiniteCardinal (Cardinal.aleph α) :=
  (isAleph_iff _).1 ⟨α, rfl⟩

end Halbeisen

end S_aleph_all_infinite

section S_cardinals_proper_class

/-!
## Halbeisen 3.S.cardinals_proper_class: the cardinals form a proper class

The item states that the cardinals, like the ordinals, form a proper class and not a set. The formal statement
says that the glossary class `cardinalClass`, whose members are the pure sets that are cardinals in the set-level
sense (von Neumann ordinals with initial rank), is not the coercion of any set; "is a set" is the glossary notion
`IsSetClass`. Equivalently, no pure set has exactly the cardinals as its members. The statement is about the
universe `ZFSet.{u}` and carries no added hypothesis. The proof is a Burali-Forti style argument: if the cardinals
formed a set `x`, the ranks of its members would be bounded by an ordinal `b`, yet the initial ordinal above `b`
is a cardinal, so it is a member of `x` whose rank exceeds `b`.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.cardinals_proper_class. The class of all cardinals is not a set: no pure set has exactly the
cardinals as its members. -/
theorem not_isSetClass_cardinalClass : ¬ IsSetClass.{u} ZFSet.cardinalClass.{u} := by
  rintro ⟨x, hx⟩
  -- The members of the set `x` have ranks bounded by some ordinal `b`: the family of their ranks is indexed by
  -- a small type, so it has an upper bound.
  obtain ⟨b, hb⟩ := Ordinal.bddAbove_of_small (s := Set.range fun z : ↥x => z.1.rank)
  have hbound : ∀ z : ZFSet.{u}, z ∈ x → z.rank ≤ b := fun z hz =>
    hb (Set.mem_range_self (⟨z, hz⟩ : ↥x))
  -- Above `b` there is an initial ordinal `κ`, the initial ordinal of the successor of the cardinality of `b`.
  have hlt : b < (Order.succ b.card).ord := Cardinal.lt_ord_succ_card b
  have hκ : Ordinal.IsInitial (Order.succ b.card).ord := Ordinal.isInitial_ord _
  -- Its von Neumann set is a cardinal, so it lies in the class of cardinals, hence in the set `x`.
  have hcard : ZFSet.IsCardinal (Order.succ b.card).ord.toZFSet :=
    (ZFSet.isCardinal_toZFSet_iff _).2 hκ
  have hz : (Order.succ b.card).ord.toZFSet ∈ x := by
    have h : (Order.succ b.card).ord.toZFSet ∈ (x : ZFClass.{u}) ↔
        (Order.succ b.card).ord.toZFSet ∈ ZFSet.cardinalClass.{u} := by
      rw [hx]
    exact h.2 hcard
  -- Its rank is `κ` itself, which must then be at most `b`: a contradiction.
  have hle := hbound _ hz
  rw [Ordinal.rank_toZFSet] at hle
  exact absurd hle (not_le.2 hlt)

end Halbeisen

end S_cardinals_proper_class

section I3_24

/-!
## Halbeisen 3.24: laws of cardinal arithmetic

Addition and multiplication of cardinal numbers are associative and commutative, multiplication distributes over
addition, and for all cardinals `κ`, `ν`, `μ` the three exponent laws `κ ^ (ν + μ) = κ ^ ν * κ ^ μ`,
`κ ^ (μ * ν) = (κ ^ ν) ^ μ` and `(κ * ν) ^ μ = κ ^ μ * ν ^ μ` hold. The statements are about cardinal numbers, so
they live on Mathlib's `Cardinal.{u}`, with Mathlib's cardinal addition, multiplication and exponentiation, which
are the book's operations (defined there by disjoint union, Cartesian product and set of functions). Each claim is
one theorem. Each claim is proved by the corresponding Mathlib result for the commutative semiring `Cardinal.{u}`
(`add_assoc`, `add_comm`, `mul_assoc`, `mul_comm`, `mul_add`, `power_add`, `power_mul` and `mul_power`), rather than by
building the book's bijections between function spaces by hand.

No item is omitted: the item has no deferred parts.
-/

universe u

namespace Halbeisen

/-- Halbeisen 3.24. Addition of cardinals is associative. -/
theorem cardinal_add_assoc (κ ν μ : Cardinal.{u}) : κ + ν + μ = κ + (ν + μ) := by
  exact add_assoc κ ν μ

/-- Halbeisen 3.24. Addition of cardinals is commutative. -/
theorem cardinal_add_comm (κ ν : Cardinal.{u}) : κ + ν = ν + κ := by
  exact add_comm κ ν

/-- Halbeisen 3.24. Multiplication of cardinals is associative. -/
theorem cardinal_mul_assoc (κ ν μ : Cardinal.{u}) : κ * ν * μ = κ * (ν * μ) := by
  exact mul_assoc κ ν μ

/-- Halbeisen 3.24. Multiplication of cardinals is commutative. -/
theorem cardinal_mul_comm (κ ν : Cardinal.{u}) : κ * ν = ν * κ := by
  exact mul_comm κ ν

/-- Halbeisen 3.24. Multiplication of cardinals distributes over addition: `κ · (ν + μ) = κ · ν + κ · μ`. -/
theorem cardinal_mul_add_distrib (κ ν μ : Cardinal.{u}) : κ * (ν + μ) = κ * ν + κ * μ := by
  exact mul_add κ ν μ

/-- Halbeisen 3.24. For cardinals `κ`, `ν`, `μ`, the power `κ ^ (ν + μ)` equals `κ ^ ν · κ ^ μ`. -/
theorem cardinal_power_add (κ ν μ : Cardinal.{u}) : κ ^ (ν + μ) = κ ^ ν * κ ^ μ := by
  exact Cardinal.power_add κ ν μ

/-- Halbeisen 3.24. For cardinals `κ`, `ν`, `μ`, the power `κ ^ (μ · ν)` equals `(κ ^ ν) ^ μ`. -/
theorem cardinal_power_mul (κ ν μ : Cardinal.{u}) : κ ^ (μ * ν) = (κ ^ ν) ^ μ := by
  rw [mul_comm μ ν, Cardinal.power_mul]

/-- Halbeisen 3.24. For cardinals `κ`, `ν`, `μ`, the power `(κ · ν) ^ μ` equals `κ ^ μ · ν ^ μ`. -/
theorem cardinal_mul_power (κ ν μ : Cardinal.{u}) : (κ * ν) ^ μ = κ ^ μ * ν ^ μ := by
  exact Cardinal.mul_power

end Halbeisen

end I3_24

section I3_25

/-!
## Halbeisen 3.25: arithmetic of the alephs

For all ordinals `α` and `β`, the cardinal sum and the cardinal product of `ℵ_α` and `ℵ_β` agree, and both equal
the aleph whose index is the larger of `α` and `β`, which is also the larger of the two cardinals. As a
consequence, every infinite cardinal `κ` satisfies `κ * κ = κ`.

The book's `ω_α` is the aleph `Cardinal.aleph α`, and the sum and product in the statement are cardinal
operations. Read as ordinal operations the claim would be false: the ordinal sum of `ω_1` with itself is not `ω_1`.
The union `α ∪ β` of two ordinals is their maximum, so the index `α ∪ β` is written `max α β`. The book's
infinite cardinals are the infinite cardinals of the glossary (`IsInfiniteCardinal`). The statement uses Mathlib's
cardinal arithmetic. The proofs are short reductions to Mathlib's theorems `Cardinal.aleph_add_aleph`,
`Cardinal.aleph_mul_aleph`, `Cardinal.aleph_max` and `Cardinal.mul_eq_self`, which carry the book's minimal
counterexample argument for `κ * κ = κ`. The book's "easily verified" chain of equalities is the composition of
the first two of these. Nothing is omitted: the item has no deferred parts.
-/

universe u

namespace Halbeisen

/-- Halbeisen 3.25. For ordinals `α` and `β`, the cardinal sum `ℵ_α + ℵ_β` equals the cardinal product
`ℵ_α * ℵ_β`. -/
theorem aleph_add_aleph_eq_aleph_mul (α β : Ordinal.{u}) :
    Cardinal.aleph α + Cardinal.aleph β = Cardinal.aleph α * Cardinal.aleph β := by
  rw [Cardinal.aleph_add_aleph, Cardinal.aleph_mul_aleph]

/-- Halbeisen 3.25. For ordinals `α` and `β`, the cardinal product `ℵ_α * ℵ_β` equals the aleph whose index
is the maximum of `α` and `β`. -/
theorem aleph_mul_aleph_eq_aleph_max (α β : Ordinal.{u}) :
    Cardinal.aleph α * Cardinal.aleph β = Cardinal.aleph (max α β) :=
  Cardinal.aleph_mul_aleph α β

/-- Halbeisen 3.25. For ordinals `α` and `β`, the aleph indexed by the maximum of `α` and `β` is the
maximum of `ℵ_α` and `ℵ_β`. -/
theorem aleph_max_eq_max_aleph (α β : Ordinal.{u}) :
    Cardinal.aleph (max α β) = max (Cardinal.aleph α) (Cardinal.aleph β) :=
  Cardinal.aleph_max α β

/-- Halbeisen 3.25, in particular clause. For every infinite cardinal `κ`, the cardinal product `κ * κ` equals
`κ`. -/
theorem mul_self_eq_self_of_isInfiniteCardinal (κ : Cardinal.{u}) (hκ : IsInfiniteCardinal κ) :
    κ * κ = κ :=
  Cardinal.mul_eq_self ((isInfiniteCardinal_iff κ).1 hκ)

end Halbeisen

end I3_25

section I3_26

/-!
## Halbeisen 3.26: powers and finite sequences of an infinite cardinal

The item lists three facts about an infinite cardinal `κ`: the power of `κ` to any successor
exponent `n + 1` with `n` a natural number is `κ`; the set of finite sequences with terms in a set
of size `κ` again has size `κ`; and `κ ^ κ = 2 ^ κ`. The book's `κ` is an initial ordinal read as a
set, and its `seq(κ)` is the set of finite sequences over that set. Here `κ` is a Mathlib cardinal
and the sequences are taken over an arbitrary set `A` with `#A = κ`; this is the same claim up to
bijection, so the statement is at the type level of the chapter. Infinity is the glossary's
`IsInfiniteCardinal`, cardinal powers are Mathlib's on `Cardinal`, and `seq(A)` is the glossary's
`finiteSeqs A`.

The first part is proved by induction on the exponent, using the product theorem of item 3.25
(imported from `I3_25`) for the step `κ * κ = κ`. The second part identifies the finite sequences
over `A` with the lists over `A`, whose cardinality is that of `A`. The third part is Mathlib's
`κ ^ κ = 2 ^ κ` for infinite `κ`, which the book proves by counting graphs of functions.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.26(a). For an infinite cardinal `κ` and every natural number `n`, the cardinal
power of `κ` to the exponent `n + 1` is `κ`. -/
theorem cardinal_pow_succ_nat_eq {κ : Cardinal.{u}} (hκ : IsInfiniteCardinal κ) (n : ℕ) :
    κ ^ ((n + 1 : ℕ) : Cardinal.{u}) = κ := by
  induction n with
  | zero => simp [Cardinal.power_one]
  | succ k ih =>
    rw [show ((k + 1 + 1 : ℕ) : Cardinal.{u}) = ((k + 1 : ℕ) : Cardinal.{u}) + 1 from
      Nat.cast_succ (k + 1), Cardinal.power_add, ih, Cardinal.power_one]
    exact mul_self_eq_self_of_isInfiniteCardinal κ hκ

/-- Restricting a list of members of `A` to its values and then re-attaching the membership proofs
recovers the list. -/
private theorem private_map_val_pmap_mk {α : Type u} {A : Set α} :
    ∀ (l : List α) (h : ∀ a ∈ l, a ∈ A),
      (l.pmap (fun a ha => (⟨a, ha⟩ : A)) h).map Subtype.val = l
  | [], _ => rfl
  | a :: l, h => by
    simp only [List.pmap, List.map_cons, List.cons.injEq, true_and]
    exact private_map_val_pmap_mk l _

/-- Halbeisen 3.26(b). For an infinite cardinal `κ` and any set `A` of cardinality `κ`, the set of
finite sequences with terms in `A` has cardinality `κ`. The book's `seq(κ)` is the case of a set
`κ` of that size. -/
theorem card_finiteSeqs_eq {α : Type u} {κ : Cardinal.{u}} (hκ : IsInfiniteCardinal κ)
    (A : Set α) (hA : Cardinal.mk A = κ) :
    Cardinal.mk (finiteSeqs A) = κ := by
  have hinf : Cardinal.aleph0 ≤ Cardinal.mk A := by
    rw [hA]
    exact (isInfiniteCardinal_iff κ).1 hκ
  have : Infinite A :=Cardinal.aleph0_le_mk_iff.1 hinf
  have hlist : Cardinal.mk (List A) = κ := by
    rw [Cardinal.mk_list_eq_mk A, hA]
  rw [← hlist]
  -- Sequences over `A` correspond to lists over `A`: a list of elements of `A` is a finite
  -- sequence with terms in `A` after forgetting the membership proofs, and conversely.
  let f : List A → finiteSeqs A := fun l =>
    ⟨l.map Subtype.val, fun a ha => by
      obtain ⟨b, -, rfl⟩ := List.mem_map.1 ha
      exact b.2⟩
  have finj : Function.Injective f := by
    intro l₁ l₂ h
    exact List.map_injective_iff.2 Subtype.val_injective (congrArg Subtype.val h)
  let g : finiteSeqs A → List A := fun l =>
    l.1.pmap (fun a ha => (⟨a, ha⟩ : A)) (fun a ha => l.2 a ha)
  have ginj : Function.Injective g := by
    intro l₁ l₂ h
    apply Subtype.ext
    have h' := congrArg (List.map Subtype.val) h
    rwa [private_map_val_pmap_mk, private_map_val_pmap_mk] at h'
  exact le_antisymm (Cardinal.mk_le_of_injective ginj) (Cardinal.mk_le_of_injective finj)

/-- Halbeisen 3.26(c). For an infinite cardinal `κ`, the cardinal power `κ ^ κ` equals `2 ^ κ`. -/
theorem cardinal_pow_self_eq_two_pow {κ : Cardinal.{u}} (hκ : IsInfiniteCardinal κ) :
    κ ^ κ = (2 : Cardinal.{u}) ^ κ :=
  Cardinal.power_self_eq ((isInfiniteCardinal_iff κ).1 hκ)

end Halbeisen

end I3_26

section S_cofinality_is_cardinal

/-!
## Halbeisen 3.S.cofinality_is_cardinal: the cofinality of a limit ordinal is a cardinal

This item is a remark: the cofinality of a limit ordinal is a cardinal number, as the definition of cofinality
makes evident. The book defines the cofinality only for infinite limit ordinals, as the least cardinality of a
cofinal set, so the formalization adds the hypothesis that the ordinal is a non-zero limit (Mathlib's
`Order.IsSuccLimit`), which is the restoration required for the dropped condition recorded for the cofinality
notion. The cofinality is Mathlib's `Ordinal.cof`, which is `Cardinal`-valued by its type, so the content of the
remark is carried by the statement that the cardinal's underlying ordinal is initial, using the book's
convention that cardinals are the initial ordinals. The claim is thin: it restates the typing of the notion.

No claim of the item is deferred.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.cofinality_is_cardinal. For a limit ordinal `λ`, the cofinality `cf(λ)` is a cardinal, that
is, its underlying ordinal is an initial ordinal. -/
theorem cofinality_is_cardinal {o : Ordinal.{u}} (ho : Order.IsSuccLimit o) :
    Ordinal.IsInitial (Ordinal.cof o).ord := by
  -- The cofinality is a cardinal, and the ordinal of any cardinal is initial. The hypothesis that `o` is a
  -- limit is not needed for this: the typing of `Ordinal.cof` already gives a cardinal for every ordinal.
  exact (fun _ => Ordinal.isInitial_ord _) ho

end Halbeisen

end S_cofinality_is_cardinal

section S_cofinal_sequences

/-!
## Halbeisen 3.S.cofinal_sequences: running suprema of a cofinal family

Let `lim` be an infinite limit ordinal, and let `β` be a family of ordinals indexed by the ordinals below the
cofinality of `lim`, whose range is cofinal in `lim`. For each index `ν` below the cofinality, the running
supremum of the family up to `ν` is below `lim`; these suprema form a monotone sequence of length `cf(lim)`
whose supremum is `lim`. So cofinal sets of ordinals can be replaced by cofinal sequences.

Conventions. The cofinality `cf(lim)` is Mathlib's `Ordinal.cof lim`, a cardinal, and the index set
`ξ ∈ cf(lim)` is the initial ordinal `(Ordinal.cof lim).ord`. The union of a set of ordinals is its supremum,
written `sSup`, as in the glossary notion `IsCofinalIn`. The book's standing assumption that `lim` is an
infinite limit ordinal is the hypothesis `Order.IsSuccLimit lim`, which implies that `lim` is infinite. The
family `β` is total on the ordinals, and only its values below the cofinality matter. The running supremum
is the local definition `cofinalRunningSup`. Nothing here is formalized from the book's "notice that"
remarks beyond the claims listed in the theorems below.
-/

namespace Halbeisen

universe u

-- LOCAL DEF
/-- Halbeisen 3.S.cofinal_sequences (local). The running supremum of a family `β` up to `ν`, the union
of the values `β ξ` for `ξ < ν`. -/
noncomputable def cofinalRunningSup (β : Ordinal.{u} → Ordinal.{u}) (ν : Ordinal.{u}) : Ordinal.{u} :=
  sSup (β '' Set.Iio ν)

/-- The values of `β` below the cofinality are below the limit. -/
private theorem cofinal_val_lt {lim : Ordinal.{u}} {β : Ordinal.{u} → Ordinal.{u}}
    (hβ : IsCofinalIn (β '' Set.Iio (Ordinal.cof lim).ord) lim) {ξ : Ordinal.{u}}
    (hξ : ξ < (Ordinal.cof lim).ord) : β ξ < lim :=
  Set.mem_Iio.1 (hβ.1 (Set.mem_image_of_mem β (Set.mem_Iio.2 hξ)))

/-- The image of `β` below an index `ν` below the cofinality is bounded by the limit. -/
private theorem running_bddAbove {lim : Ordinal.{u}} {β : Ordinal.{u} → Ordinal.{u}}
    (hβ : IsCofinalIn (β '' Set.Iio (Ordinal.cof lim).ord) lim) {ν : Ordinal.{u}}
    (hν : ν < (Ordinal.cof lim).ord) : BddAbove (β '' Set.Iio ν) :=
  ⟨lim, fun _ hx => by
    obtain ⟨ξ, hξ, rfl⟩ := hx
    exact (cofinal_val_lt hβ (lt_trans (Set.mem_Iio.1 hξ) hν)).le⟩

/-- Halbeisen 3.S.cofinal_sequences. For an infinite limit ordinal, a family whose values below the
cofinality form a cofinal set in the limit has running suprema below the limit at every index below the
cofinality. -/
theorem cofinalRunningSup_lt_of_mem {lim : Ordinal.{u}} (hlim : Order.IsSuccLimit lim)
    {β : Ordinal.{u} → Ordinal.{u}} (hβ : IsCofinalIn (β '' Set.Iio (Ordinal.cof lim).ord) lim)
    {ν : Ordinal.{u}} (hν : ν ∈ Set.Iio (Ordinal.cof lim).ord) :
    cofinalRunningSup β ν < lim := by
  -- The bound only uses the cardinality of the index set; the hypothesis `hlim` is not needed here.
  have _ := hlim
  unfold cofinalRunningSup
  have hν' : ν < (Ordinal.cof lim).ord := Set.mem_Iio.1 hν
  have hcard : ν.card < Ordinal.cof lim := Cardinal.lt_ord.1 hν'
  have hcount : Cardinal.mk (β '' Set.Iio ν) < Cardinal.lift.{u + 1} (Ordinal.cof lim) := by
    calc Cardinal.mk (β '' Set.Iio ν) ≤ Cardinal.mk (Set.Iio ν) := Cardinal.mk_image_le
      _ = Cardinal.lift.{u + 1} ν.card := Ordinal.cardinalMk_Iio ν
      _ < Cardinal.lift.{u + 1} (Ordinal.cof lim) := Cardinal.lift_lt.2 hcard
  apply Ordinal.sSup_lt_of_lt_cof
  · rw [← Ordinal.lift_cof]
    exact hcount
  · rintro _ ⟨ξ, hξ, rfl⟩
    exact cofinal_val_lt hβ (lt_trans (Set.mem_Iio.1 hξ) hν')

/-- Halbeisen 3.S.cofinal_sequences. The running suprema form an increasing sequence, not necessarily
strictly, along the indices below the cofinality. -/
theorem cofinalRunningSup_monotone {lim : Ordinal.{u}} (hlim : Order.IsSuccLimit lim)
    {β : Ordinal.{u} → Ordinal.{u}} (hβ : IsCofinalIn (β '' Set.Iio (Ordinal.cof lim).ord) lim)
    {ν ν' : Ordinal.{u}} (hν : ν ∈ Set.Iio (Ordinal.cof lim).ord)
    (hν' : ν' ∈ Set.Iio (Ordinal.cof lim).ord) (hle : ν ≤ ν') :
    cofinalRunningSup β ν ≤ cofinalRunningSup β ν' := by
  -- Monotonicity only uses the inclusion of the index sets, so `hlim` and `hν` are not needed.
  have _ := hlim
  have _ := hν
  unfold cofinalRunningSup
  refine csSup_le' ?_
  rintro _ ⟨ξ, hξ, rfl⟩
  exact le_csSup (running_bddAbove hβ (Set.mem_Iio.1 hν')) ⟨ξ, Set.mem_Iio.2
    (lt_of_lt_of_le (Set.mem_Iio.1 hξ) hle), rfl⟩

/-- Halbeisen 3.S.cofinal_sequences. The union of the running suprema over the indices below the
cofinality is the infinite limit ordinal itself. -/
theorem cofinalRunningSup_sSup_eq {lim : Ordinal.{u}} (hlim : Order.IsSuccLimit lim)
    {β : Ordinal.{u} → Ordinal.{u}} (hβ : IsCofinalIn (β '' Set.Iio (Ordinal.cof lim).ord) lim) :
    sSup (cofinalRunningSup β '' Set.Iio (Ordinal.cof lim).ord) = lim := by
  have hκ : Order.IsSuccLimit (Ordinal.cof lim).ord :=
    Cardinal.isSuccLimit_ord (Ordinal.aleph0_le_cof_iff.2 (Ordinal.one_lt_cof_iff.2 hlim))
  apply le_antisymm
  · refine csSup_le' ?_
    rintro _ ⟨ν, hν, rfl⟩
    exact (cofinalRunningSup_lt_of_mem hlim hβ hν).le
  · refine (le_of_eq hβ.2.symm).trans ?_
    refine csSup_le' ?_
    rintro _ ⟨ξ, hξ, rfl⟩
    have hsucc : Order.succ ξ ∈ Set.Iio (Ordinal.cof lim).ord :=
      Set.mem_Iio.2 (hκ.succ_lt (Set.mem_Iio.1 hξ))
    refine le_trans ?_ (le_csSup ?_ ⟨Order.succ ξ, hsucc, rfl⟩)
    · unfold cofinalRunningSup
      exact le_csSup (running_bddAbove hβ (Set.mem_Iio.1 hsucc))
        ⟨ξ, Set.mem_Iio.2 (Order.lt_succ ξ), rfl⟩
    · refine ⟨lim, fun _ hx => ?_⟩
      obtain ⟨ν, hν, rfl⟩ := hx
      exact (cofinalRunningSup_lt_of_mem hlim hβ hν).le

end Halbeisen

end S_cofinal_sequences

section S_infinite_cardinals_limit

/-!
## Halbeisen 3.S.infinite_cardinals_limit: infinite cardinals are infinite limit ordinals

The item observes that every infinite cardinal, read as an ordinal through its initial ordinal, is an
infinite limit ordinal, so that the cofinality of an infinite cardinal is defined. The statement is at
the type level of the chapter: it concerns Mathlib's `Cardinal.{u}` and `Ordinal.{u}`, with the
glossary's `IsInfiniteCardinal` for the book's infinite cardinals and Mathlib's `Order.IsSuccLimit`
for the limit condition. Since the book's limit ordinals include `∅`, the infinite limit condition is
rendered as the conjunction of `ω ≤ κ.ord` (infinite) and `Order.IsSuccLimit κ.ord` (a non-zero limit).
The item is a remark whose proof the book omits as obvious; the statement is formalized in full and no
degenerate-case hypothesis is needed.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.infinite_cardinals_limit. Every infinite cardinal `κ`, taken as the ordinal `κ.ord`,
is an infinite limit ordinal: it is at least `ω` and is a non-zero limit. -/
theorem infinite_cardinal_ord_infinite_limit {κ : Cardinal.{u}} (hκ : IsInfiniteCardinal κ) :
    Ordinal.omega0 ≤ κ.ord ∧ Order.IsSuccLimit κ.ord := by
  have hle : Cardinal.aleph0 ≤ κ := (isInfiniteCardinal_iff κ).1 hκ
  exact ⟨Cardinal.omega0_le_ord.2 hle, Cardinal.isSuccLimit_ord hle⟩

end Halbeisen

end S_infinite_cardinals_limit

section I3_27

/-!
## Halbeisen 3.27: cofinalities of powers of infinite cardinals

The item makes three claims. For an infinite cardinal `κ`, the cardinal power `κ ^ cf(κ)` strictly
exceeds `κ`; for the same `κ`, the cofinality of `2 ^ κ` strictly exceeds `κ`; and in particular the
cofinality of the continuum `𝔠 = 2 ^ ω` strictly exceeds `ω`. Here `κ` is a Mathlib cardinal, the
cofinality `cf(κ)` of the infinite cardinal `κ` is `κ.ord.cof` (the cofinality of its initial
ordinal, a cardinal), and "infinite" is the glossary's `IsInfiniteCardinal`. The book's cofinality is
defined for infinite limit ordinals only; the infinitude hypothesis on `κ` supplies this, and the
ordinal `(2 ^ κ).ord` is an infinite limit ordinal because `2 ^ κ` is an infinite cardinal under the
same hypothesis, so the statements below are the book's claims with no extra hypothesis. The third
claim is stated as its own theorem about the named continuum `Cardinal.continuum`, which is at
universe `0`. This item is type level (Basic's cardinals and Mathlib's ordinal cofinality); no
hypothesis is added and no claim is left out.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.27 (first claim). For an infinite cardinal `κ`, the cardinal power `κ ^ cf(κ)` is
strictly larger than `κ`. -/
theorem lt_pow_cof {κ : Cardinal.{u}} (hκ : IsInfiniteCardinal κ) :
    κ < κ ^ κ.ord.cof := by
  exact Cardinal.lt_power_cof_ord ((isInfiniteCardinal_iff κ).1 hκ)

/-- Halbeisen 3.27 (second claim). For an infinite cardinal `κ`, the cofinality of `2 ^ κ` is
strictly larger than `κ`. -/
theorem lt_cof_two_pow {κ : Cardinal.{u}} (hκ : IsInfiniteCardinal κ) :
    κ < ((2 : Cardinal.{u}) ^ κ).ord.cof := by
  exact Cardinal.lt_cof_ord_power ((isInfiniteCardinal_iff κ).1 hκ) Cardinal.one_lt_two

/-- Halbeisen 3.27 (in particular). The cofinality of the continuum `𝔠` is strictly larger than
`ω = ℵ₀`. -/
theorem aleph0_lt_cof_continuum :
    Cardinal.aleph0 < Cardinal.continuum.ord.cof := by
  rw [← Cardinal.two_power_aleph0]
  exact Cardinal.lt_cof_ord_power le_rfl Cardinal.one_lt_two

end Halbeisen

end I3_27

section S_omega_omega_singular

/-!
## Halbeisen 3.S.omega_omega_singular: ω is regular and ω_ω is singular

This example says that the cardinal ω is regular, while ω_ω is singular because the cardinals ω_n, for n in ω,
form a family cofinal in ω_ω. The Lean statements use the glossary notions `IsRegularCardinal` and
`IsSingularCardinal`, which are phrased through the cofinality of the initial ordinal. The cardinal ω is
`Cardinal.aleph0`, and ω_ω is `Cardinal.aleph Ordinal.omega0`. The cofinal family is a set of ordinals (the
initial ordinals of the ω_n) and is checked against the glossary notion `IsCofinalIn` in the ordinal ω_ω. That
ordinal is a limit, so the cofinality notion needs no extra hypothesis here. The example is a plain cardinal
statement and is stated at universe 0, since all of its objects live on ω.
-/

namespace Halbeisen

open scoped Cardinal

/-- Halbeisen 3.S.omega_omega_singular. The cardinal ω is regular. -/
theorem aleph0_isRegularCardinal : IsRegularCardinal Cardinal.aleph0.{0} :=
  (isRegularCardinal_iff _).2 Cardinal.isRegular_aleph0

/-- Halbeisen 3.S.omega_omega_singular. The cardinal ω_ω is singular. -/
theorem aleph_omega_isSingularCardinal :
    IsSingularCardinal (Cardinal.aleph Ordinal.omega0.{0}) :=
  ⟨Cardinal.aleph0_le_aleph _, fun h =>
    Cardinal.isSingular_aleph_omega0.not_isRegular ((isRegularCardinal_iff _).1 h)⟩

/-- Halbeisen 3.S.omega_omega_singular. The initial ordinals of the cardinals ω_n, for n in ω, form a set
cofinal in the initial ordinal of ω_ω. -/
theorem aleph_range_isCofinalIn_aleph_omega :
    IsCofinalIn (Set.range fun n : ℕ => (Cardinal.aleph (n : Ordinal.{0})).ord)
      (Cardinal.aleph Ordinal.omega0.{0}).ord := by
  have hlim : Order.IsSuccLimit (Cardinal.aleph Ordinal.omega0.{0}).ord :=
    Cardinal.isSuccLimit_ord (Cardinal.aleph0_le_aleph _)
  have hsub : Set.range (fun n : ℕ => (Cardinal.aleph (n : Ordinal.{0})).ord) ⊆
      Set.Iio (Cardinal.aleph Ordinal.omega0.{0}).ord := by
    rintro _ ⟨n, rfl⟩
    rw [Set.mem_Iio, Cardinal.ord_lt_ord, Cardinal.aleph_lt_aleph]
    exact Ordinal.natCast_lt_omega0 n
  have hbdd : BddAbove (Set.range (fun n : ℕ => (Cardinal.aleph (n : Ordinal.{0})).ord)) :=
    ⟨_, fun x hx => (hsub hx).le⟩
  refine ⟨hsub, le_antisymm (csSup_le' fun x hx => (hsub hx).le) ?_⟩
  by_contra hlt
  rw [not_le] at hlt
  have hsucc := hlim.succ_lt hlt
  have hcard := Cardinal.lt_ord.1 hsucc
  rw [Cardinal.aleph_limit Ordinal.isSuccLimit_omega0, lt_ciSup_iff' Cardinal.bddAbove_of_small] at hcard
  obtain ⟨⟨i, hi⟩, hi'⟩ := hcard
  obtain ⟨n, rfl⟩ := Ordinal.lt_omega0.1 hi
  have ha : Order.succ (sSup (Set.range (fun n : ℕ => (Cardinal.aleph (n : Ordinal.{0})).ord))) <
      (Cardinal.aleph (n : Ordinal.{0})).ord := Cardinal.lt_ord.2 hi'
  have hle := le_csSup hbdd ⟨n, rfl⟩
  exact absurd (ha.le.trans hle) (not_le.2 (Order.lt_succ _))

end Halbeisen

end S_omega_omega_singular

section S_cofinality_of_alephs

/-!
## Halbeisen 3.S.cofinality_of_alephs: the cofinality of an aleph indexed by a limit ordinal

This item says that, for a non-zero limit ordinal `o`, the cofinality of the cardinal `ω_o` equals the cofinality
of `o`, and it gives three instances. The cardinal `ω_o` is `Cardinal.aleph o`, and its cofinality is that of its
underlying ordinal `(Cardinal.aleph o).ord`, following the convention of the glossary that cardinals are initial
ordinals. The book defines cofinality only for infinite limit ordinals, so the general statement carries the
hypothesis that `o` is a non-zero limit, Mathlib's `Order.IsSuccLimit`; this is the restoration recorded for the
cofinality notion. Each instance is stated about its named ordinal index (no existential is used), and the
ordinal `ω_{ω_{ω_ω}}` is written with the index `ω_{ω_ω}`. No claim of the item is deferred.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.cofinality_of_alephs. For a non-zero limit ordinal `o`, the cofinality of the cardinal `ω_o`
equals the cofinality of `o`. -/
theorem cofinality_aleph_eq_cofinality_index {o : Ordinal.{u}} (ho : Order.IsSuccLimit o) :
    (Cardinal.aleph o).ord.cof = o.cof := by
  rw [Cardinal.ord_aleph]
  exact Ordinal.cof_omega ho

/-- Halbeisen 3.S.cofinality_of_alephs (example). The cofinality of `ω_ω` is `ω`. -/
theorem cofinality_aleph_omega :
    (Cardinal.aleph (Ordinal.omega0 : Ordinal.{0})).ord.cof = Cardinal.aleph0 :=
  (cofinality_aleph_eq_cofinality_index Ordinal.isSuccLimit_omega0).trans Ordinal.cof_omega0

/-- Halbeisen 3.S.cofinality_of_alephs (example). The cofinality of `ω_{ω+ω}` is `ω`. -/
theorem cofinality_aleph_omega_add_omega :
    (Cardinal.aleph ((Ordinal.omega0 : Ordinal.{0}) + Ordinal.omega0)).ord.cof = Cardinal.aleph0 :=
  (cofinality_aleph_eq_cofinality_index
    (Ordinal.isSuccLimit_add _ Ordinal.isSuccLimit_omega0)).trans
    ((Ordinal.cof_add _ Ordinal.omega0_ne_zero).trans Ordinal.cof_omega0)

/-- Halbeisen 3.S.cofinality_of_alephs (example). The cofinality of `ω_{ω_{ω_ω}}` is `ω`. -/
theorem cofinality_aleph_omega_iterated :
    (Cardinal.aleph (Ordinal.omega (Ordinal.omega (Ordinal.omega0 : Ordinal.{0})))).ord.cof =
      Cardinal.aleph0 :=
  (cofinality_aleph_eq_cofinality_index (Cardinal.isSuccLimit_omega _)).trans
    ((Ordinal.cof_omega (Cardinal.isSuccLimit_omega _)).trans
      ((Ordinal.cof_omega Ordinal.isSuccLimit_omega0).trans Ordinal.cof_omega0))

end Halbeisen

end S_cofinality_of_alephs

section I3_28

/-!
## Halbeisen 3.28: the cofinality of an infinite limit ordinal is regular

The item states that for every infinite limit ordinal `o`, the cofinality of `o` is a regular
cardinal. Here `o` is a Mathlib ordinal, the cofinality is the glossary's `Ordinal.cof`, and
regularity is the glossary's `IsRegularCardinal`. The book's limit ordinals include `0`, but the
item concerns infinite limit ordinals only, and these are exactly the non-zero limit ordinals, so
the hypothesis is `Order.IsSuccLimit o`. The book's cofinality is defined only for such ordinals,
and the statement carries that restriction explicitly. The proof is a direct appeal to Mathlib's
`Cardinal.isRegular_cof`, transferred to the glossary's regularity notion by the bridge
`isRegularCardinal_iff`; the book's cofinality-comparison argument is not reproduced step by step.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.28. For every infinite limit ordinal `o`, the cofinality of `o` is a regular
cardinal. -/
theorem cof_isRegularCardinal {o : Ordinal.{u}} (ho : Order.IsSuccLimit o) :
    IsRegularCardinal o.cof :=
  (isRegularCardinal_iff _).2 (Cardinal.isRegular_cof ho)

end Halbeisen

end I3_28

section I3_29

/-!
## Halbeisen 3.29: the successor of an infinite cardinal is regular

The item says that the successor `κ⁺` of an infinite cardinal `κ` is a regular cardinal. The
book's `κ⁺` is Mathlib's `Order.succ κ` on cardinals, the least cardinal above `κ`, and regularity
is the glossary's `IsRegularCardinal`, which for an infinite cardinal asks that its cofinality equal
itself. The item is a single claim, stated at the type level on Mathlib's `Cardinal.{u}`, with
infinity given by the glossary's `IsInfiniteCardinal`. The book's proof, which is not restated here,
argues that a subset of `κ⁺` of size at most `κ` cannot be cofinal, because the union of such a
family has size at most `κ`.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.29. For every infinite cardinal `κ`, the successor cardinal `κ⁺` is regular. -/
theorem isRegularCardinal_succ_of_isInfiniteCardinal {κ : Cardinal.{u}}
    (hκ : IsInfiniteCardinal κ) : IsRegularCardinal (Order.succ κ) := by
  have hc : Cardinal.aleph0 ≤ κ := (isInfiniteCardinal_iff κ).1 hκ
  exact (isRegularCardinal_iff _).2 (Cardinal.isRegular_succ hc)

end Halbeisen

end I3_29

section S_successor_alephs_regular_examples

/-!
## Halbeisen 3.S.successor_alephs_regular_examples: successor alephs with small indices are regular

The item gives three examples of regular cardinals, the alephs `ω₁`, `ω₁₇` and `ω_{ω+5}`, and justifies
each by writing it as the successor of the preceding aleph. The Lean statements record the three
successor identities and the three regularity claims as separate theorems. Regularity is Basic's
`Halbeisen.IsRegularCardinal` (an infinite cardinal whose cofinality is itself), and the alephs are
Mathlib's `Cardinal.aleph`, indexed by the Mathlib ordinals `1`, `17` and `ω + 5`. The book's
justification that successor cardinals are regular is a separate item (Proposition 3.29) and is not
restated here; the regularity claims are stated as the book's conclusions, with no hypothesis added. The successor
identities come from Mathlib's `Cardinal.succ_aleph` and ordinal arithmetic; each regularity claim is
the successor-of-an-infinite-cardinal fact `Cardinal.isRegular_succ`, bridged through `isRegularCardinal_iff`.
Nothing in this item is left unformalized, and the item has no deferred parts.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.successor_alephs_regular_examples. The aleph with index `1` is the successor of
the aleph with index `0`. -/
theorem aleph_one_eq_succ_aleph_zero_example :
    Cardinal.aleph 1 = Order.succ (Cardinal.aleph 0 : Cardinal.{u}) := by
  rw [Cardinal.succ_aleph, zero_add]

/-- Halbeisen 3.S.successor_alephs_regular_examples. The aleph with index `17` is the successor of
the aleph with index `16`. -/
theorem aleph_seventeen_eq_succ_aleph_sixteen :
    Cardinal.aleph 17 = Order.succ (Cardinal.aleph 16 : Cardinal.{u}) := by
  rw [Cardinal.succ_aleph]
  norm_num

/-- Halbeisen 3.S.successor_alephs_regular_examples. The aleph with index `ω + 5` is the successor of
the aleph with index `ω + 4`. -/
theorem aleph_omega_add_five_eq_succ_aleph_omega_add_four :
    Cardinal.aleph (Ordinal.omega0 + 5) =
      Order.succ (Cardinal.aleph (Ordinal.omega0 + 4) : Cardinal.{u}) := by
  rw [Cardinal.succ_aleph, add_assoc]
  norm_num

/-- Halbeisen 3.S.successor_alephs_regular_examples. The aleph with index `1`, that is `ω₁`, is
regular. -/
theorem aleph_one_isRegular : IsRegularCardinal (Cardinal.aleph 1 : Cardinal.{u}) := by
  rw [isRegularCardinal_iff]
  exact Cardinal.isRegular_aleph_one

/-- Halbeisen 3.S.successor_alephs_regular_examples. The aleph with index `17`, that is `ω₁₇`, is
regular. -/
theorem aleph_seventeen_isRegular : IsRegularCardinal (Cardinal.aleph 17 : Cardinal.{u}) := by
  rw [isRegularCardinal_iff, aleph_seventeen_eq_succ_aleph_sixteen]
  exact Cardinal.isRegular_succ (Cardinal.aleph0_le_aleph _)

/-- Halbeisen 3.S.successor_alephs_regular_examples. The aleph with index `ω + 5`, that is
`ω_{ω+5}`, is regular. -/
theorem aleph_omega_add_five_isRegular :
    IsRegularCardinal (Cardinal.aleph (Ordinal.omega0 + 5) : Cardinal.{u}) := by
  rw [isRegularCardinal_iff, aleph_omega_add_five_eq_succ_aleph_omega_add_four]
  exact Cardinal.isRegular_succ (Cardinal.aleph0_le_aleph _)

end Halbeisen

end S_successor_alephs_regular_examples

section I3_30

/-!
## Halbeisen 3.30: the König–Jourdain–Zermelo inequality

The item compares two cardinal operations over a non-empty index set `I`: if `κ i < λ i` for every
index `i`, then the sum of the `κ i` is strictly below the product of the `λ i`. Cardinal sums and
products are Mathlib's `Cardinal.sum` and `Cardinal.prod`, and the families are functions
`I → Cardinal`. The book's assumption that `I` is non-empty is kept as an instance hypothesis
`[Nonempty ι]`, which the glossary's cardinal sum and product do not require (the empty family
would still satisfy the inequality, with sum `0` and product `1`). The statement is at the type level
of the chapter. The proof is Mathlib's König inequality for indexed cardinal sums and products,
which is the argument the book gives: an injection of the disjoint union into the product, and no
surjection because a diagonal choice avoids every image.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.30. For a non-empty index type, and families of cardinals `κ` and `lam` with
`κ i < lam i` for every index, the sum of the `κ i` is strictly less than the product of the
`lam i`. -/
theorem konig_jourdain_zermelo_sum_lt_prod {ι : Type u} [Nonempty ι]
    {κ lam : ι → Cardinal.{u}} (h : ∀ i, κ i < lam i) :
    Cardinal.sum κ < Cardinal.prod lam :=
  Cardinal.sum_lt_prod κ lam h

end Halbeisen

end I3_30

section S_euclid_infinitely_many_primes

/-!
## Halbeisen 3.S.euclid_infinitely_many_primes: above every prime there is a larger prime

This item is a remark in the notes, attributing to Euclid the fact that for every prime number there is a
larger prime number. The formalization states exactly that claim for natural numbers, with the hypothesis that
the given number is prime. The book gives no proof, and the attribution to Euclid's Book IX is historical, not a
deferred part of the claim. The claim is a classical theorem, and Mathlib proves it as `Nat.exists_infinite_primes`
(every natural number is at most some prime). The proof here will use that lemma.

This is a natural-number statement, at the level of the plain numbers of the book, so the statement uses `ℕ`
and Lean's `Nat.Prime` rather than any set-level notion. Nothing in the item is deferred, and no
degenerate-case hypothesis is needed.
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

end S_euclid_infinitely_many_primes

section S_foundation_implies_regularity

/-!
## Halbeisen 3.S.foundation_implies_regularity: every pure set is Mirimanoff regular

This item notes that the consequence of foundation, namely that no infinite membership-descending sequence
exists, says that every set is regular in Mirimanoff's sense, which is the content of the Axiom of Regularity.
The formalization states that conclusion for every pure set `x : ZFSet.{u}`, using the glossary predicate
`ZFSet.MirimanoffRegular`. Foundation is not a hypothesis: in the glossary it is a proposition that holds in
`ZFSet` (`ZFAx.foundation_holds`), so the implication is stated by its conclusion, as the glossary does for
`ZFAx.Regularity`. The proof takes a descending membership sequence from a pure set and derives a contradiction from
the well-foundedness of membership on `ZFSet`, which is the content of Foundation. The converse (the Axiom of Regularity implies the Axiom of
Foundation, which the book says needs a non-trivial form of choice) is an unprovability claim and is not
formalized (deferred meta class). No other claim of the item is deferred.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.foundation_implies_regularity. Every pure set `x` is Mirimanoff regular: no infinite
sequence of sets starts at `x` and descends by membership. -/
theorem every_set_mirimanoff_regular : ∀ x : ZFSet.{u}, ZFSet.MirimanoffRegular x := by
  intro x
  unfold ZFSet.MirimanoffRegular
  rintro ⟨f, -, hf⟩
  obtain ⟨n, hn⟩ := WellFounded.not_rel_apply_succ (r := fun a b : ZFSet.{u} => a ∈ b) f
  exact hn (hf n)

end Halbeisen

end S_foundation_implies_regularity

section S_cantor_product_rational

/-!
## Halbeisen 3.S.cantor_product_rational: rationality of Cantor products

The item states, without proof and attributing the result to Cantor, a criterion for rationality of the value of
a Cantor product: for a Cantor product `q` of a real number `r`, the number `r` is rational exactly when there is
an index `m` from which on every term satisfies `q (n + 1) = q n ^ 2`. The claim is stated once, as the unproved
proposition `Halbeisen.Cited.cantor_product_rational`, quantifying over all Cantor products. The notion of a
Cantor product is the local definition `IsCantorProduct` of the item 3.S.cantor_products, imported from that
file; it is not redefined here.

The reading chosen quantifies over Cantor products in the sense of that item (positive terms, `q (n+1) ≥ q n ^ 2`,
partial products converging to `r`), since the book's `q_n` are such sequences. This is flagged as a reading
choice in the statement report.

The item's last clause says that Cantor also gave representations of square roots of some small natural numbers.
That clause names no specific objects and no specific representations, so it is not formalized here. The concrete
example that the book gives after it, the representation of `√2`, is the separate item 3.S.cantor_product_sqrt2.

The book gives no proof, so nothing here is proved.
-/

namespace Halbeisen

/-- Halbeisen 3.S.cantor_product_rational (cited, not proved in the book). Given a Cantor product `q` of a
real number `r`, the number `r` is rational precisely when, beyond some index `m`, each term `q (n + 1)` is the
square of its predecessor `q n`. -/
def Cited.cantor_product_rational : Prop :=
  ∀ (q : ℕ → ℕ) (r : ℝ), IsCantorProduct q r →
    ((∃ a : ℚ, (a : ℝ) = r) ↔ ∃ m : ℕ, ∀ n : ℕ, m ≤ n → q (n + 1) = q n ^ 2)

end Halbeisen

end S_cantor_product_rational

section S_cantor_product_sqrt2

/-!
## Halbeisen 3.S.cantor_product_sqrt2: the Cantor product of the square root of two

The item gives, as an example and without proof, the terms of the sequence in the Cantor product of the square
root of two: the first term is `3`, and each later term is twice the square of its predecessor minus one. The
sequence is the local definition `cantorSqrt2Seq`. The claim is that it is a Cantor product of `√2` in the sense
of item 3.S.cantor_products, where `IsCantorProduct` (defined in that item's file and imported here) names the
notion. The claim is cited and not proved here.

Reading choice: the book speaks of "the" representation of `√2`. Read literally, that presupposes the uniqueness
of the representation, which is the cited claim of 3.S.cantor_products. This item states only that the sequence is
a Cantor product of `√2`, and does not restate uniqueness.

The notion of Cantor product is not in the chapter glossary; it is the local definition of 3.S.cantor_products.
No glossary notion is dropped by this item. The item has no deferred parts.
-/

namespace Halbeisen

-- LOCAL DEF
/-- The sequence `q` with `q 0 = 3` and `q (n + 1) = 2 * (q n)² - 1`, the terms of the book's example for the
square root of two. -/
def cantorSqrt2Seq : ℕ → ℕ
  | 0 => 3
  | n + 1 => 2 * cantorSqrt2Seq n ^ 2 - 1

/-- Halbeisen 3.S.cantor_product_sqrt2 (cited, not proved in the book). The sequence `cantorSqrt2Seq` is a
Cantor product of the real number `√2`. -/
def Cited.cantor_product_sqrt2 : Prop :=
  IsCantorProduct cantorSqrt2Seq (Real.sqrt 2)

end Halbeisen

end S_cantor_product_sqrt2

section S_frege_cardinal_proper_class

/-!
## Halbeisen 3.S.frege_cardinal_proper_class: the Frege–Russell cardinal of a non-empty set is a proper class

The item observes that the Frege–Russell object of a set `M`, the class of all sets equinumerous with `M`,
is a proper class whenever `M` is non-empty. The formal statement says that, for a non-empty pure set `M`,
the class `{B | B is equinumerous with M}` is not a set, in the glossary sense `IsSetClass`. The non-emptiness
hypothesis is the book's own; for the empty set the class is a set, as the book excludes. The statement is
about the universe `ZFSet.{u}` and adds no hypothesis. The remark is not a deferred part of the item, and its
justification is left to a later stage.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.frege_cardinal_proper_class. For every non-empty pure set `M`, the class of pure sets
equinumerous with `M` is not a set: no pure set has exactly those sets as its members. -/
theorem not_isSetClass_equinumerous_of_nonempty (M : ZFSet.{u}) (hM : M.Nonempty) :
    ¬ IsSetClass.{u} {B : ZFSet.{u} | ZFSet.Equinumerous B M} := by
  classical
  rintro ⟨x, hx⟩
  obtain ⟨m, hm⟩ := hM
  have hm' : m ∈ M := hm
  -- Membership in the set `x` is equinumerosity with `M`.
  have hmem : ∀ y : ZFSet.{u}, y ∈ x ↔ ZFSet.Equinumerous y M := by
    intro y
    have h : y ∈ (x : ZFClass.{u}) ↔ y ∈ {B : ZFSet.{u} | ZFSet.Equinumerous B M} := by rw [hx]
    exact h
  -- A fresh element `N = {x, M}` of rank above `x` and above `M`; it is not a member of `M`.
  obtain ⟨N, hN⟩ : ∃ N : ZFSet.{u}, N = ({x, M} : ZFSet.{u}) := ⟨_, rfl⟩
  have hNx : Order.succ (ZFSet.rank x) ≤ ZFSet.rank N := by
    rw [hN, ZFSet.rank_pair]
    exact le_max_left _ _
  have hNM' : Order.succ (ZFSet.rank M) ≤ ZFSet.rank N := by
    rw [hN, ZFSet.rank_pair]
    exact le_max_right _ _
  have hNM : N ∉ M := by
    intro h
    have h1 : ZFSet.rank N < ZFSet.rank M := ZFSet.rank_lt_of_mem h
    have h2 : ZFSet.rank M < ZFSet.rank N := lt_of_lt_of_le (Order.lt_succ _) hNM'
    exact lt_irrefl _ (h1.trans h2)
  have hmN : m ≠ N := fun h => hNM (h ▸ hm')
  -- `B` is `M` with `m` replaced by `N`: the sets `S` and `B = insert N S`.
  obtain ⟨S, hS⟩ : ∃ S : ZFSet.{u}, S = ZFSet.sep (fun y => y ≠ m) M := ⟨_, rfl⟩
  obtain ⟨B, hB⟩ : ∃ B : ZFSet.{u}, B = insert N S := ⟨_, rfl⟩
  have hBmem : ∀ a : ZFSet.{u}, a ∈ B ↔ Equiv.swap m N a ∈ M := by
    intro a
    rw [hB, hS, ZFSet.mem_insert_iff]
    simp only [ZFSet.mem_sep]
    by_cases h1 : a = m
    · rw [h1, Equiv.swap_apply_left]
      simp [hmN, hNM]
    · by_cases h2 : a = N
      · rw [h2, Equiv.swap_apply_right]
        simp [hm']
      · rw [Equiv.swap_apply_of_ne_of_ne h1 h2]
        simp [h1, h2]
  have hBeq : ZFSet.Equinumerous B M := by
    unfold ZFSet.Equinumerous
    exact ⟨Equiv.subtypeEquiv (Equiv.swap m N) hBmem⟩
  -- Every member of `x` has rank below `rank x`, but `B` has rank above it.
  have hBx : B ∉ x := by
    intro hBx
    have h1 : ZFSet.rank B < ZFSet.rank x := ZFSet.rank_lt_of_mem hBx
    rw [hB, ZFSet.rank_insert] at h1
    have h3 : ZFSet.rank x < Order.succ (ZFSet.rank x) := Order.lt_succ _
    have h4 : ZFSet.rank N < Order.succ (ZFSet.rank N) := Order.lt_succ _
    have h5 : ZFSet.rank x < max (Order.succ (ZFSet.rank N)) (ZFSet.rank S) :=
      lt_of_lt_of_le ((h3.trans_le hNx).trans h4) (le_max_left _ _)
    exact lt_asymm h5 h1
  exact hBx ((hmem B).2 hBeq)

end Halbeisen

end S_frege_cardinal_proper_class
