/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib
import Halbeisen.Glossary.Basic

/-!
# `Halbeisen.Glossary.Ch03`

This module consolidates 3 items of the library, each in its own section, in dependency order:

* `Halbeisen.Glossary.Ch03.Part1`: Halbeisen glossary, Chapter 3, part 1: sets, the axioms, ordinals and omega (set level, ZFSet)
* `Halbeisen.Glossary.Ch03.Part2`: Halbeisen glossary, Chapter 3, part 2: functions, replacement, recursion, ordinals, TC, V
* `Halbeisen.Glossary.Ch03.Part3`: Halbeisen glossary, Chapter 3, part 3: cardinality, cardinals, alephs, cardinal arithmetic, cofinality

The items collected here were written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews them and is responsible for them. This file was assembled by
`tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

section Part1

/-!
## Halbeisen glossary, Chapter 3, part 1: sets, the axioms, ordinals and omega (set level, ZFSet)

This part gives the set-level vocabulary of the opening of Chapter 3: sets as members of `ZFSet.{u}`,
classes as `ZFClass.{u}` (`Set ZFSet.{u}`), the axioms and the set-theoretic constructions built from
them, ordinals as von Neumann sets, and `ω` as a set. Statements about cardinalities and ordinal
arithmetic stay at the type level (Mathlib's `Cardinal` and `Ordinal`, and Basic's notions).

Conventions fixed by this chapter (its opening paragraphs and section openings):

* The universe of pure sets is `ZFSet.{u}`; classes are `ZFClass.{u}`. Every set-level definition
  and theorem below is universe polymorphic in `u`.
* Membership `x ∈ y`, inclusion `⊆`, the empty set `∅`, pairs `{x, y}`, `⋃x`, `⋂x`, `x ∪ y`,
  `x ∩ y`, `x \ y` are Mathlib's operations on `ZFSet`. `⋂x` is only meaningful for non-empty `x`.
* `ω` is `ZFSet.omega`, the set of finite von Neumann ordinals. `Ω` is the class `omegaClass` of
  all ordinals; "`α ∈ Ω`" means `α.IsOrdinal`.
* An ordinal is a transitive set well-ordered by `∈`. The book's wording is `WellOrderedByMem`;
  `isOrdinal_iff` shows that it agrees with Mathlib's `ZFSet.IsOrdinal`, which statements use.
* A limit ordinal is an ordinal that is not a successor ordinal, and `∅` is a limit ordinal. This
  differs from Mathlib's `Order.IsSuccLimit`, which excludes `0`; `isLimitOrdinal_iff` matches it
  with `Order.IsSuccPrelimit` of the rank.
* The successor of `x` is `x ∪ {x}`; it is Mathlib's `insert x x`.
* The axioms are stated as propositions about `ZFSet.{u}`. The Axiom Schema of Separation is stated
  for every Lean predicate `ZFSet.{u} → Prop`, not only first-order formulas.
* A class is a set when it is the coercion of a `ZFSet`, i.e. a member of the universal class.
* The natural number `n` as a set is `natSet n`, the von Neumann ordinal of `n`; the members of
  `ω` are exactly these sets (`mem_omega_iff`), and `ω` is the von Neumann set of the ordinal `ω`
  (`omega_eq`).
* `⋂₀ x` is used only for non-empty `x`; at `∅` Mathlib's value is a junk value.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.D.good_set. new: a set is good when it is not a member of itself. -/
def IsGood (x : ZFSet.{u}) : Prop :=
  x ∉ x

/-- Halbeisen 3.D.good_set. new: the class of all good sets, the collection `C` of the book. -/
def goodSets : ZFClass.{u} :=
  {x : ZFSet.{u} | IsGood x}

/-- Halbeisen 3.D.good_set. new: a set belongs to the class of good sets exactly when it is good. -/
theorem mem_goodSets_iff (x : ZFSet.{u}) : x ∈ goodSets ↔ IsGood x :=
  Iff.rfl

/-- Halbeisen 3.D.axiom_empty_set. new: the Axiom of Empty Set, as a proposition about `ZFSet.{u}`. -/
def ZFAx.EmptySet : Prop :=
  ∃ x : ZFSet.{u}, ∀ z : ZFSet.{u}, z ∉ x

/-- Halbeisen 3.D.axiom_empty_set. new: the Axiom of Empty Set holds, witnessed by `∅`. -/
theorem ZFAx.emptySet_holds : ZFAx.EmptySet.{u} :=
  ⟨∅, fun z => ZFSet.notMem_empty z⟩

/-- Halbeisen 3.D.axiom_extensionality. new: the Axiom of Extensionality, as a proposition about
`ZFSet.{u}`. -/
def ZFAx.Extensionality : Prop :=
  ∀ x y : ZFSet.{u}, (∀ z : ZFSet.{u}, z ∈ x ↔ z ∈ y) → x = y

/-- Halbeisen 3.D.axiom_extensionality. new: the Axiom of Extensionality holds in `ZFSet`
(Mathlib's `ZFSet.ext`). -/
theorem ZFAx.extensionality_holds : ZFAx.Extensionality.{u} :=
  fun _ _ h => ZFSet.ext h

/-- Halbeisen 3.D.empty_set_symbol. variant: the unique empty set, read as the unique existence
statement of the book; the symbol `∅` is Mathlib's `∅` on `ZFSet`. -/
theorem emptySet_existsUnique : ∃! x : ZFSet.{u}, ∀ z : ZFSet.{u}, z ∉ x :=
  ⟨∅, fun z => ZFSet.notMem_empty z, fun y hy => (ZFSet.eq_empty y).2 hy⟩

/-- Halbeisen 3.D.axiom_pairing. new: the Axiom of Pairing, as a proposition about `ZFSet.{u}`. -/
def ZFAx.Pairing : Prop :=
  ∀ x y : ZFSet.{u}, ∃ w : ZFSet.{u}, ∀ z : ZFSet.{u}, z ∈ w ↔ z = x ∨ z = y

/-- Halbeisen 3.D.axiom_pairing. new: the Axiom of Pairing holds, witnessed by Mathlib's `{x, y}`. -/
theorem ZFAx.pairing_holds : ZFAx.Pairing.{u} :=
  fun x y => ⟨{x, y}, fun _ => ZFSet.mem_pair⟩

/-- Halbeisen 3.D.axiom_union. new: the Axiom of Union, as a proposition about `ZFSet.{u}`. -/
def ZFAx.Union : Prop :=
  ∀ x : ZFSet.{u}, ∃ w : ZFSet.{u}, ∀ z : ZFSet.{u}, z ∈ w ↔ ∃ v ∈ x, z ∈ v

/-- Halbeisen 3.D.axiom_union. new: the Axiom of Union holds, witnessed by Mathlib's `⋃₀`. -/
theorem ZFAx.union_holds : ZFAx.Union.{u} :=
  fun x => ⟨ZFSet.sUnion x, fun _ => ZFSet.mem_sUnion⟩

/-- Halbeisen 3.D.disjoint_and_indexed_union. new: two sets are disjoint when they have no member
in common. Mathlib's `Disjoint` is not available on `ZFSet`, which has no least element instance;
the bridge to the intersection is `disjointSets_iff_inter_eq_empty`. -/
def DisjointSets (x y : ZFSet.{u}) : Prop :=
  ∀ z ∈ x, z ∉ y

/-- Halbeisen 3.D.disjoint_and_indexed_union. new: two sets are disjoint exactly when their
intersection is empty. -/
theorem disjointSets_iff_inter_eq_empty (x y : ZFSet.{u}) : DisjointSets x y ↔ x ∩ y = ∅ := by
  rw [ZFSet.eq_empty]
  simp only [ZFSet.mem_inter, not_and, DisjointSets]

/-- Halbeisen 3.D.successor. variant: the successor `x ∪ {x}` of a set.Mathlib writes the same
set as `insert x x`; the bridge is `succ_eq_insert`. -/
def ZFSet.succ (x : ZFSet.{u}) : ZFSet.{u} :=
  x ∪ {x}

/-- Halbeisen 3.D.successor. variant: the successor `x ∪ {x}` is Mathlib's `insert x x`. -/
theorem ZFSet.succ_eq_insert (x : ZFSet.{u}) : ZFSet.succ x = insert x x := by
  ext z
  simp [ZFSet.succ, or_comm]

/-- Halbeisen 3.D.inductive. new: a set is inductive when the successor of each of its members
is again a member. -/
def ZFSet.IsInductive (x : ZFSet.{u}) : Prop :=
  ∀ y ∈ x, ZFSet.succ y ∈ x

/-- Halbeisen 3.D.axiom_infinity. new: the Axiom of Infinity, as a proposition about `ZFSet.{u}`:
there is an inductive set containing the empty set. -/
def ZFAx.Infinity : Prop :=
  ∃ I : ZFSet.{u}, ∅ ∈ I ∧ ZFSet.IsInductive I

/-- Halbeisen 3.D.axiom_infinity. new: the Axiom of Infinity holds, witnessed by `ω`. -/
theorem ZFAx.infinity_holds : ZFAx.Infinity.{u} :=
  ⟨ZFSet.omega, ZFSet.omega_zero, fun y hy => by
    show ZFSet.succ y ∈ ZFSet.omega
    rw [ZFSet.succ_eq_insert]
    exact ZFSet.omega_succ hy⟩

/-- Halbeisen 3.D.axiom_schema_separation. new: the Axiom Schema of Separation, read for every Lean
predicate `ZFSet.{u} → Prop`. -/
def ZFAx.Separation : Prop :=
  ∀ (φ : ZFSet.{u} → Prop) (x : ZFSet.{u}), ∃ y : ZFSet.{u}, ∀ z : ZFSet.{u}, z ∈ y ↔ z ∈ x ∧ φ z

/-- Halbeisen 3.D.axiom_schema_separation. new: every instance of the Axiom Schema of Separation
holds, witnessed by Mathlib's `ZFSet.sep`. -/
theorem ZFAx.separation_holds : ZFAx.Separation.{u} :=
  fun φ x => ⟨ZFSet.sep φ x, fun _ => ZFSet.mem_sep⟩

/-- Halbeisen 3.D.class. variant: a class is a set when it is the coercion of some `ZFSet`; this is
the book's "is a set", whose Mathlib form is the membership `C ᶜ∈ univ` (`isSetClass_iff_cmem`). -/
def IsSetClass (C : ZFClass.{u}) : Prop :=
  ∃ x : ZFSet.{u}, (x : ZFClass.{u}) = C

/-- Halbeisen 3.D.class. variant: "`C` is a set" is Mathlib's `C ᶜ∈ Set.univ`. -/
theorem isSetClass_iff_cmem (C : ZFClass.{u}) :
    IsSetClass C ↔ ZFClass.CMem C Set.univ :=
  ZFClass.cmem_univ.symm

/-- Halbeisen 3.D.class_omega. new: the class `Ω` of all ordinals, `{x : x.IsOrdinal}`. -/
def omegaClass : ZFClass.{u} :=
  {x : ZFSet.{u} | x.IsOrdinal}

/-- Halbeisen 3.D.class_omega. variant: `Ω` is not a set (the Burali-Forti paradox), as Mathlib's
`ZFSet.isOrdinal_notCMem_univ` states. -/
theorem omegaClass_not_isSetClass : ¬ IsSetClass.{u} omegaClass := by
  rintro ⟨x, hx⟩
  exact ZFSet.isOrdinal_notCMem_univ (ZFClass.cmem_univ.2 ⟨x, hx⟩)

/-- Halbeisen 3.D.in_minimal. new: `z` is an `∈`-minimal element of `x` when `z ∈ x` and no member
of `z` lies in `x`. -/
def IsMemMinimal (z x : ZFSet.{u}) : Prop :=
  z ∈ x ∧ ∀ y ∈ z, y ∉ x

/-- Halbeisen 3.D.ordered_by_membership. new: a set is ordered by `∈` when any two of its members
are related by membership in one direction or by equality. -/
def OrderedByMem (x : ZFSet.{u}) : Prop :=
  ∀ y₁ ∈ x, ∀ y₂ ∈ x, y₁ ∈ y₂ ∨ y₁ = y₂ ∨ y₂ ∈ y₁

/-- Halbeisen 3.D.well_ordered_by_membership. new: the set is ordered by `∈`, and each of its
non-empty subsets contains a member that is minimal for `∈` within that subset. -/
def WellOrderedByMem (x : ZFSet.{u}) : Prop :=
  OrderedByMem x ∧ ∀ s : ZFSet.{u}, s ⊆ x → s.Nonempty → ∃ z : ZFSet.{u}, z ∈ s ∧ IsMemMinimal z s

/-- Halbeisen 3.D.ordered_pair. mathlib: the ordered pair `⟨x, y⟩ = {{x}, {x, y}}` is Mathlib's
`ZFSet.pair`; its characteristic property is `ZFSet.pair_inj`. -/
theorem ordered_pair_characteristic (x y x' y' : ZFSet.{u}) :
    ZFSet.pair x y = ZFSet.pair x' y' ↔ x = x' ∧ y = y' :=
  ZFSet.pair_inj

/-- Halbeisen 3.D.ordered_triple. new: the ordered triple `⟨x, y, z⟩ := ⟨x, ⟨y, z⟩⟩`. -/
def orderedTriple (x y z : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair x (ZFSet.pair y z)

/-- Halbeisen 3.D.ordered_triple. new: two ordered triples are equal exactly when their entries
are. -/
theorem orderedTriple_inj (x y z x' y' z' : ZFSet.{u}) :
    orderedTriple x y z = orderedTriple x' y' z' ↔ x = x' ∧ y = y' ∧ z = z' := by
  simp only [orderedTriple, ZFSet.pair_inj]

/-- Halbeisen 3.D.transitive_set. mathlib: a transitive set is Mathlib's `ZFSet.IsTransitive`, where
`x` is transitive when every member of `x` is a subset of `x`. -/
theorem transitive_set_iff (x : ZFSet.{u}) : x.IsTransitive ↔ ∀ y ∈ x, y ⊆ x :=
  Iff.rfl

/-- Halbeisen 3.D.successor_notation. variant: for an ordinal `α`, the book's `α + 1` is `α ∪ {α}`,
which is Mathlib's `Ordinal` successor; the bridge is `succ_toZFSet`. -/
theorem succ_toZFSet (o : Ordinal.{u}) : ZFSet.succ o.toZFSet = (o + 1).toZFSet := by
  rw [Ordinal.toZFSet_add_one, ZFSet.succ_eq_insert]

/-- Halbeisen 3.D.successor_limit. new: a successor ordinal is an ordinal that is `β + 1` for some
ordinal `β`. -/
def IsSuccessorOrdinal (x : ZFSet.{u}) : Prop :=
  x.IsOrdinal ∧ ∃ β : ZFSet.{u}, β.IsOrdinal ∧ x = ZFSet.succ β

/-- Halbeisen 3.D.successor_limit. new: a limit ordinal is an ordinal that is not a successor
ordinal; the empty set is a limit ordinal, as the book says. -/
def IsLimitOrdinal (x : ZFSet.{u}) : Prop :=
  x.IsOrdinal ∧ ¬ IsSuccessorOrdinal x

/-- Halbeisen 3.D.successor_limit. new: the empty set is a limit ordinal. -/
theorem isLimitOrdinal_empty : IsLimitOrdinal.{u} ∅ := by
  refine ⟨ZFSet.isOrdinal_empty, ?_⟩
  rintro ⟨_, β, _, h⟩
  have hβ : β ∈ ZFSet.succ β := ZFSet.mem_union.2 (Or.inr (ZFSet.mem_singleton.2 rfl))
  rw [← h] at hβ
  exact ZFSet.notMem_empty β hβ

/-- Halbeisen 3.D.natural_numbers. new: a natural number, as a set, is a member of `ω`. -/
def IsNaturalSet (x : ZFSet.{u}) : Prop :=
  x ∈ ZFSet.omega

/-- Halbeisen 3.D.natural_numbers. new: the von Neumann ordinal of the natural number `n`, as a
set. -/
noncomputable def natSet (n : ℕ) : ZFSet.{u} :=
  (n : Ordinal.{u}).toZFSet

/-- Halbeisen 3.D.natural_numbers. new: every natural number, as a set, belongs to `ω`. -/
theorem natSet_isNaturalSet (n : ℕ) : IsNaturalSet (natSet.{u} n) := by
  induction n with
  | zero =>
    unfold IsNaturalSet natSet
    rw [Nat.cast_zero, Ordinal.toZFSet_zero]
    exact ZFSet.omega_zero
  | succ n ih =>
    unfold IsNaturalSet natSet at *
    rw [Nat.cast_succ, Ordinal.toZFSet_add_one]
    exact ZFSet.omega_succ ih

/-- Halbeisen 3.D.less_than_omega. new: for natural numbers, `k < n` in the book's sense (`k ∈ n`)
holds exactly when `k < n` in `ℕ`. -/
theorem natSet_mem_natSet_iff (m n : ℕ) : natSet.{u} m ∈ natSet.{u} n ↔ m < n := by
  unfold natSet
  rw [Ordinal.toZFSet_mem_toZFSet_iff]
  exact Nat.cast_lt

/-- Halbeisen 3.D.natural_numbers. new: the set `0` is the empty set. -/
theorem natSet_zero : natSet.{u} 0 = ∅ := by
  rw [natSet, Nat.cast_zero, Ordinal.toZFSet_zero]

/-- Halbeisen 3.D.natural_numbers. new: the set `n + 1` is the successor `n ∪ {n}` of the set `n`. -/
theorem natSet_succ (n : ℕ) : natSet.{u} (n + 1) = ZFSet.succ (natSet.{u} n) := by
  rw [natSet, natSet, Nat.cast_succ, succ_toZFSet]

private theorem mk_ofNat_eq_natSet (n : ℕ) : ZFSet.mk (PSet.ofNat.{u} n) = natSet.{u} n := by
  induction n with
  | zero => rw [natSet_zero]; rfl
  | succ n ih =>
    rw [natSet_succ, ZFSet.succ_eq_insert, ← ih]
    rfl

/-- Halbeisen 3.D.natural_numbers. new: the members of `ω` are exactly the sets `natSet n` for
`n : ℕ`. -/
theorem mem_omega_iff {x : ZFSet.{u}} : x ∈ ZFSet.omega ↔ ∃ n : ℕ, x = natSet n := by
  refine ⟨fun hx => ?_, fun ⟨n, hn⟩ => hn ▸ natSet_isNaturalSet n⟩
  induction x using Quotient.inductionOn with
  | h p =>
    obtain ⟨⟨n⟩, hn⟩ := (ZFSet.mk_mem_iff (x := p) (y := PSet.omega)).1 hx
    exact ⟨n, (ZFSet.sound hn).trans (mk_ofNat_eq_natSet n)⟩

/-- Halbeisen 3.D.natural_numbers. new: Mathlib's set `ω` is the von Neumann set of the ordinal
`ω`. -/
theorem omega_eq : ZFSet.omega.{u} = (Ordinal.omega0 : Ordinal.{u}).toZFSet := by
  ext x
  rw [mem_omega_iff, Ordinal.mem_toZFSet_iff]
  constructor
  · rintro ⟨n, rfl⟩
    exact ⟨n, Ordinal.natCast_lt_omega0 n, rfl⟩
  · rintro ⟨a, ha, rfl⟩
    obtain ⟨n, rfl⟩ := Ordinal.lt_omega0.1 ha
    exact ⟨n, rfl⟩

/-- Halbeisen 3.D.less_than_omega. new: each natural number `n` is the set of the natural numbers
below it, `n = {k ∈ ω : k ∈ n}`. -/
theorem natSet_eq_sep (n : ℕ) :
    natSet.{u} n = ZFSet.omega.sep (fun k => k ∈ natSet.{u} n) := by
  ext k
  rw [ZFSet.mem_sep]
  refine ⟨fun hk => ⟨?_, hk⟩, fun hk => hk.2⟩
  rw [omega_eq]
  exact (ZFSet.isOrdinal_toZFSet _).mem_trans hk
    (Ordinal.toZFSet_mem_toZFSet_iff.2 (Ordinal.natCast_lt_omega0 n))

/-- Halbeisen 3.D.ordinal. variant: a set is an ordinal in the book's sense (transitive and
well-ordered by `∈`) exactly when it is one in Mathlib's sense. -/
theorem isOrdinal_iff (x : ZFSet.{u}) : x.IsOrdinal ↔ x.IsTransitive ∧ WellOrderedByMem x := by
  constructor
  · intro hx
    refine ⟨hx.isTransitive, fun y₁ h₁ y₂ h₂ => (hx.mem h₁).mem_trichotomous (hx.mem h₂),
      fun s _ hs => ?_⟩
    obtain ⟨z, hz, hmin⟩ := ZFSet.mem_wf.has_min {y | y ∈ s} hs
    exact ⟨z, hz, hz, fun y hy hys => hmin y hys hy⟩
  · rintro ⟨ht, hord, -⟩
    refine ⟨ht, fun {y z w} hyz hzw hwx => ?_⟩
    have hzx : z ∈ x := ht.mem_trans hzw hwx
    have hyx : y ∈ x := ht.mem_trans hyz hzx
    rcases hord y hyx w hwx with h | rfl | h
    · exact h
    · exact absurd (ZFSet.rank_lt_of_mem hyz) (ZFSet.rank_lt_of_mem hzw).asymm
    · exact absurd ((ZFSet.rank_lt_of_mem hyz).trans ((ZFSet.rank_lt_of_mem hzw).trans
        (ZFSet.rank_lt_of_mem h))) (lt_irrefl _)

/-- Halbeisen 3.D.successor_limit. variant: an ordinal set is a successor ordinal exactly when its
rank (the Mathlib ordinal it represents) is a successor `b + 1`. -/
theorem isSuccessorOrdinal_iff (x : ZFSet.{u}) :
    IsSuccessorOrdinal x ↔ x.IsOrdinal ∧ ∃ b : Ordinal.{u}, x.rank = b + 1 := by
  constructor
  · rintro ⟨hx, β, hβ, rfl⟩
    refine ⟨hx, β.rank, ?_⟩
    rw [← hβ.toZFSet_rank_eq, succ_toZFSet, Ordinal.rank_toZFSet, Ordinal.rank_toZFSet]
  · rintro ⟨hx, b, hb⟩
    refine ⟨hx, b.toZFSet, ZFSet.isOrdinal_toZFSet b, ?_⟩
    rw [succ_toZFSet, ← hb, hx.toZFSet_rank_eq]

/-- Halbeisen 3.D.successor_limit. variant: an ordinal set is a limit ordinal in the book's sense
(`∅` included) exactly when its rank satisfies Mathlib's `Order.IsSuccPrelimit`. -/
theorem isLimitOrdinal_iff (x : ZFSet.{u}) :
    IsLimitOrdinal x ↔ x.IsOrdinal ∧ Order.IsSuccPrelimit x.rank := by
  rw [IsLimitOrdinal, isSuccessorOrdinal_iff, Order.isSuccPrelimit_iff_succ_ne]
  simp only [Order.succ_eq_add_one]
  constructor
  · rintro ⟨hx, h⟩
    exact ⟨hx, fun b hb => h ⟨hx, b, hb.symm⟩⟩
  · rintro ⟨hx, h⟩
    exact ⟨hx, fun ⟨_, b, hb⟩ => h b hb.symm⟩

end Halbeisen

end Part1

section Part2

/-!
## Halbeisen glossary, Chapter 3, part 2: functions, replacement, recursion, ordinals, TC, V

This part gives the Chapter 3 vocabulary that comes after the axioms of Part 1: functions and relations
as sets of ordered pairs (set level, `ZFSet`), the Axioms of Power Set, Replacement and Foundation, the
operator of transfinite recursion with the book's transitive closure and cumulative hierarchy, and the
ordinal operations (type level, Mathlib's `Ordinal` operations) with the book's defining clauses.
Type-level notions of functions, orderings, finiteness and countability are Basic's and are not repeated.

Conventions fixed by this chapter (its opening paragraphs and section openings):

* A set-level function is a set of ordered pairs `ZFSet.pair x y`. `ZFSet.IsFunction f` says that `f` is a
  function from some set to some set; the book's `^A B` is Mathlib's `ZFSet.funs A B`. The domain, range
  and value of a set-level function are `ZFSet.dom`, `ZFSet.ran` and `ZFSet.app` (the value is junk `∅`
  off the domain). `ZFSet.funImage f S` is the image `f[S]` (the second coordinates of the pairs of `f`
  with first coordinate in `S`) and `ZFSet.restrictFun f S` the restriction `f|S`. A set function
  corresponds to a Lean function between member types (`ZFSet.isFunc_iff_exists`).
* A class function is a total map `ZFSet.{u} → ZFSet.{u}`. Its restriction `G|α` to a set `α` is the
  set `ZFSet.graph α G`, never a Lean restriction. Uniqueness of a class function is uniqueness on the
  domain only.
* A sequence of length `α` (an ordinal) with terms in `A` is a function on `Set.Iio α`; `Sequence A α`.
* Ordinal operations are Mathlib's `+`, `*`, `^` on `Ordinal.{u}`. The book's clauses are the predicates
  `IsOrdinalAddClauses`, `IsOrdinalMulClauses`, `IsOrdinalPowClauses`, with limit clauses for non-empty
  limit ordinals (`Order.IsSuccLimit`) for addition and exponentiation, and for every limit ordinal
  (`Order.IsSuccPrelimit`, `0` included) for multiplication, as the book states them. Mathlib's `^`
  satisfies the book's clauses only when the base is non-zero (see `IsOrdinalPowClauses`).
* The book's limit ordinals include `∅` (Part 1's `IsLimitOrdinal`). Where the book says "non-empty
  limit", the Lean statement says `Order.IsSuccLimit` on the rank, or `≠ ∅` on sets.
* Set-level Replacement and Foundation are stated for every Lean predicate, as in Part 1 (R18).
* Set-level `V_α` is `vLevel α := ZFSet.vonNeumann (rank α)`, meaningful for set-ordinals `α` only;
  `V` is the class `vClass`. `TC(S)` is `transitiveClosure S`, the smallest transitive set containing `S`.
-/

namespace Halbeisen

universe u v

/-! ### The Axioms of Power Set, Replacement and Foundation -/

/-- Halbeisen 3.D.axiom_power_set. new: the Axiom of Power Set, as a proposition about `ZFSet.{u}`:
every set has a set whose members are exactly its subsets. -/
def ZFAx.PowerSet : Prop :=
  ∀ x : ZFSet.{u}, ∃ y : ZFSet.{u}, ∀ z : ZFSet.{u}, z ∈ y ↔ z ⊆ x

/-- Halbeisen 3.D.axiom_power_set. new: the Axiom of Power Set holds, witnessed by Mathlib's
`ZFSet.powerset`. -/
theorem ZFAx.powerSet_holds : ZFAx.PowerSet.{u} :=
  fun x => ⟨ZFSet.powerset x, fun _ => ZFSet.mem_powerset⟩

/-- Halbeisen 3.D.axiom_schema_replacement. new: the Axiom Schema of Replacement, read for every Lean
predicate `φ : ZFSet.{u} → ZFSet.{u} → Prop`: if every member `x` of `A` has a unique `y` with
`φ x y`, then some set contains such a `y` for every `x ∈ A`. -/
def ZFAx.Replacement : Prop :=
  ∀ (φ : ZFSet.{u} → ZFSet.{u} → Prop) (A : ZFSet.{u}),
    (∀ x ∈ A, ∃! y, φ x y) → ∃ B : ZFSet.{u}, ∀ x ∈ A, ∃ y ∈ B, φ x y

/-- Halbeisen 3.D.replacement_images_are_sets. new: the stronger form of Replacement, in which the
set `B` is exactly the set of the `y` with `φ x y` for some `x ∈ A`. -/
def ZFAx.ReplacementStrong : Prop :=
  ∀ (φ : ZFSet.{u} → ZFSet.{u} → Prop) (A : ZFSet.{u}),
    (∀ x ∈ A, ∃! y, φ x y) → ∃ B : ZFSet.{u}, ∀ y : ZFSet.{u}, y ∈ B ↔ ∃ x ∈ A, φ x y

/-- Halbeisen 3.D.replacement_images_are_sets. new: the stronger form of Replacement holds in `ZFSet`,
with `B` the range of the chosen images. -/
theorem ZFAx.replacementStrong_holds : ZFAx.ReplacementStrong.{u} := by
  intro φ A h
  have hex : ∀ x : A, ∃ y, φ x.1 y := fun x => (h x.1 x.2).exists
  choose F hF using hex
  refine ⟨ZFSet.range F, fun y => ?_⟩
  rw [ZFSet.mem_range]
  constructor
  · rintro ⟨i, rfl⟩
    exact ⟨i.1, i.2, hF i⟩
  · rintro ⟨x, hx, hφ⟩
    exact ⟨⟨x, hx⟩, (h x hx).unique (hF ⟨x, hx⟩) hφ⟩

/-- Halbeisen 3.D.axiom_schema_replacement. new: the Axiom Schema of Replacement holds in `ZFSet`, as a
consequence of the stronger form. -/
theorem ZFAx.replacement_holds : ZFAx.Replacement.{u} := by
  intro φ A h
  obtain ⟨B, hB⟩ := ZFAx.replacementStrong_holds φ A h
  refine ⟨B, fun x hx => ?_⟩
  obtain ⟨y, hy⟩ := (h x hx).exists
  exact ⟨y, (hB y).2 ⟨x, hx, hy⟩, hy⟩

/-- Halbeisen 3.D.axiom_foundation. new: the Axiom of Foundation, as a proposition about `ZFSet.{u}`:
every set with a member has a member disjoint from it. -/
def ZFAx.Foundation : Prop :=
  ∀ x : ZFSet.{u}, (∃ z, z ∈ x) → ∃ y ∈ x, y ∩ x = ∅

/-- Halbeisen 3.D.axiom_foundation. new: the Axiom of Foundation holds in `ZFSet` (Mathlib's
`ZFSet.regularity`). -/
theorem ZFAx.foundation_holds : ZFAx.Foundation.{u} := by
  rintro x ⟨z, hz⟩
  have hne : x ≠ ∅ := by
    intro h
    rw [h] at hz
    exact ZFSet.notMem_empty z hz
  obtain ⟨y, hy, h⟩ := ZFSet.regularity x hne
  refine ⟨y, hy, ?_⟩
  rw [ZFSet.eq_empty] at h ⊢
  intro z hz
  exact h z (ZFSet.mem_inter.2 (ZFSet.mem_inter.1 hz).symm)

/-! ### Class functions -/

open scoped Classical in
/-- Halbeisen 3.D.class_function. variant: a class function is a total map `ZFSet.{u} → ZFSet.{u}`
(R18). `classFunctionOf φ` is the map that sends `x` to a chosen `y` with `φ x y`, and to `∅` when there
is none; it is the book's `F(x) = y ↔ φ(x, y)` whenever `∀ x, ∃! y, φ x y` holds. -/
noncomputable def classFunctionOf (φ : ZFSet.{u} → ZFSet.{u} → Prop) : ZFSet.{u} → ZFSet.{u} :=
  fun x => if h : ∃ y, φ x y then Classical.choose h else ∅

/-- Halbeisen 3.D.class_function. variant: when every `x` has a unique `y` with `φ x y`, the class
function `classFunctionOf φ` satisfies `φ x (F x)` at every `x` (`classFunctionOf_spec`). -/
theorem classFunctionOf_spec (φ : ZFSet.{u} → ZFSet.{u} → Prop) (h : ∀ x, ∃! y, φ x y)
    (x : ZFSet.{u}) : φ x (classFunctionOf φ x) := by
  have he : ∃ y, φ x y := (h x).exists
  simp only [classFunctionOf, he, ↓reduceDIte]
  exact Classical.choose_spec he

/-! ### Functions and relations as sets of ordered pairs -/

/-- Halbeisen 3.D.function. new: a set is a function when it is a function from some set into some set,
in the sense of Mathlib's `ZFSet.IsFunc`. The book's set of functions `^A B` is Mathlib's `ZFSet.funs A B`
(`ZFSet.mem_funs`). -/
def ZFSet.IsFunction (f : ZFSet.{u}) : Prop :=
  ∃ A B : ZFSet.{u}, ZFSet.IsFunc A B f

/-- Halbeisen 3.D.function. new: the domain `dom(f)` of a set `f` of ordered pairs, the set of their
first coordinates. For `f ∈ ^A B` it is `A`. -/
def ZFSet.dom (f : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x => ∃ y, ZFSet.pair x y ∈ f) (ZFSet.sUnion (ZFSet.sUnion f))

/-- Halbeisen 3.D.range. new: the range `ran(f)` of a set `f` of ordered pairs, the set of their second
coordinates. For a function `f : A → B` it is `f[A]`. -/
def ZFSet.ran (f : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun y => ∃ x, ZFSet.pair x y ∈ f) (ZFSet.sUnion (ZFSet.sUnion f))

/-- Halbeisen 3.D.function. helper: both coordinates of a pair in `f` lie in `⋃⋃f`, which is the set
on which the domain and range are cut out. -/
private theorem pair_mem_sUnion_sUnion {x y f : ZFSet.{u}} (h : ZFSet.pair x y ∈ f) :
    x ∈ ZFSet.sUnion (ZFSet.sUnion f) ∧ y ∈ ZFSet.sUnion (ZFSet.sUnion f) := by
  have hx : ({x} : ZFSet.{u}) ∈ ZFSet.sUnion f :=
    ZFSet.mem_sUnion.2 ⟨ZFSet.pair x y, h, by simp [ZFSet.pair]⟩
  have hy : ({x, y} : ZFSet.{u}) ∈ ZFSet.sUnion f :=
    ZFSet.mem_sUnion.2 ⟨ZFSet.pair x y, h, by simp [ZFSet.pair]⟩
  exact ⟨ZFSet.mem_sUnion.2 ⟨{x}, hx, ZFSet.mem_singleton.2 rfl⟩,
    ZFSet.mem_sUnion.2 ⟨{x, y}, hy, ZFSet.mem_pair.2 (Or.inr rfl)⟩⟩

/-- Halbeisen 3.D.function. new: `x` lies in the domain of `f` exactly when `⟨x, y⟩ ∈ f` for some `y`. -/
theorem ZFSet.mem_dom_iff {f x : ZFSet.{u}} : x ∈ ZFSet.dom f ↔ ∃ y, ZFSet.pair x y ∈ f := by
  unfold ZFSet.dom
  rw [ZFSet.mem_sep]
  exact ⟨fun h => h.2, fun ⟨y, hy⟩ => ⟨(pair_mem_sUnion_sUnion hy).1, ⟨y, hy⟩⟩⟩

/-- Halbeisen 3.D.range. new: `y` lies in the range of `f` exactly when `⟨x, y⟩ ∈ f` for some `x`. -/
theorem ZFSet.mem_ran_iff {f y : ZFSet.{u}} : y ∈ ZFSet.ran f ↔ ∃ x, ZFSet.pair x y ∈ f := by
  unfold ZFSet.ran
  rw [ZFSet.mem_sep]
  exact ⟨fun h => h.2, fun ⟨x, hx⟩ => ⟨(pair_mem_sUnion_sUnion hx).2, ⟨x, hx⟩⟩⟩

/-- Halbeisen 3.D.function_value. new: the value `f(x)` of a set `f` at `x`: the union of the set of all
`y` with `⟨x, y⟩ ∈ f`. It is that unique `y` when there is one, and `∅` otherwise (a junk value, which
the book's notation `f(x) = y` never reaches). -/
def ZFSet.app (f x : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sUnion (ZFSet.sep (fun y => ZFSet.pair x y ∈ f) (ZFSet.sUnion (ZFSet.sUnion f)))

/-- Halbeisen 3.D.function. variant: for a set `f` that is a function from `A` to `B`, the book's domain
`dom(f)` is the given set `A` (the bridge from `ZFSet.dom` to the typing `f ∈ ^A B`). -/
theorem ZFSet.dom_eq_of_isFunc {A B f : ZFSet.{u}} (hf : ZFSet.IsFunc A B f) :
    ZFSet.dom f = A := by
  ext x
  rw [ZFSet.mem_dom_iff]
  constructor
  · rintro ⟨y, hy⟩
    exact (ZFSet.pair_mem_prod.1 (ZFSet.subset_def.1 hf.1 hy)).1
  · intro hx
    obtain ⟨w, hw, -⟩ := hf.2 x hx
    exact ⟨w, hw⟩

/-- Halbeisen 3.D.function_value. new: for a function `f` from `A` to `B` and `x ∈ A`, the value
`f(x)` is the `y` with `⟨x, y⟩ ∈ f`: if `⟨x, y⟩ ∈ f`, then `f(x) = y`. -/
theorem ZFSet.app_eq_of_pair_mem {A B f x y : ZFSet.{u}} (hf : ZFSet.IsFunc A B f)
    (h : ZFSet.pair x y ∈ f) : ZFSet.app f x = y := by
  have hxA : x ∈ A := (ZFSet.pair_mem_prod.1 (ZFSet.subset_def.1 hf.1 h)).1
  have hset : ZFSet.sep (fun z => ZFSet.pair x z ∈ f) (ZFSet.sUnion (ZFSet.sUnion f)) = {y} := by
    ext z
    rw [ZFSet.mem_sep, ZFSet.mem_singleton]
    constructor
    · rintro ⟨_, hz⟩
      exact (hf.2 x hxA).unique hz h
    · rintro rfl
      exact ⟨(pair_mem_sUnion_sUnion h).2, h⟩
  unfold ZFSet.app
  rw [hset, ZFSet.sUnion_singleton]

/-- Halbeisen 3.D.function_value. new: for a function `f` from `A` to `B` and `x ∈ A`, the pair
`⟨x, f(x)⟩` lies in `f` (the converse of `ZFSet.app_eq_of_pair_mem`). -/
theorem ZFSet.pair_app_mem {A B f x : ZFSet.{u}} (hf : ZFSet.IsFunc A B f) (hx : x ∈ A) :
    ZFSet.pair x (ZFSet.app f x) ∈ f := by
  obtain ⟨w, hw, -⟩ := hf.2 x hx
  rwa [ZFSet.app_eq_of_pair_mem hf hw]

/-- Halbeisen 3.D.function_value. new: for a function `f` from `A` to `B` and `x ∈ A`, the book's
`f(x) = y` (that is, `⟨x, y⟩ ∈ f`) holds exactly when `ZFSet.app f x = y`. -/
theorem ZFSet.app_eq_iff {A B f x y : ZFSet.{u}} (hf : ZFSet.IsFunc A B f) (hx : x ∈ A) :
    ZFSet.app f x = y ↔ ZFSet.pair x y ∈ f := by
  constructor
  · rintro rfl
    exact ZFSet.pair_app_mem hf hx
  · exact ZFSet.app_eq_of_pair_mem hf

/-- Halbeisen 3.D.function_value. new: the value of a function from `A` to `B` at a member of `A`
lies in `B`. -/
theorem ZFSet.app_mem {A B f x : ZFSet.{u}} (hf : ZFSet.IsFunc A B f) (hx : x ∈ A) :
    ZFSet.app f x ∈ B :=
  (ZFSet.pair_mem_prod.1 (ZFSet.subset_def.1 hf.1 (ZFSet.pair_app_mem hf hx))).2

/-- Halbeisen 3.D.function. variant: a set `f` is a function from `A` to `B` exactly when it is the
set of pairs `⟨a, g a⟩` (`a ∈ A`) of a Lean function `g` from the members of `A` to the members of
`B` (functions as sets correspond to Lean functions between member types). -/
theorem ZFSet.isFunc_iff_exists {A B f : ZFSet.{u}} :
    ZFSet.IsFunc A B f ↔
      ∃ g : A → B, f = ZFSet.range (fun a : A => ZFSet.pair a.1 (g a).1) := by
  constructor
  · intro hf
    refine ⟨fun a => ⟨ZFSet.app f a.1, ZFSet.app_mem hf a.2⟩, ?_⟩
    ext p
    rw [ZFSet.mem_range]
    constructor
    · intro hp
      obtain ⟨a, ha, b, -, rfl⟩ := ZFSet.mem_prod.1 (ZFSet.subset_def.1 hf.1 hp)
      refine ⟨⟨a, ha⟩, ?_⟩
      change ZFSet.pair a (ZFSet.app f a) = ZFSet.pair a b
      rw [ZFSet.app_eq_of_pair_mem hf hp]
    · rintro ⟨a, rfl⟩
      exact ZFSet.pair_app_mem hf a.2
  · rintro ⟨g, rfl⟩
    refine ⟨fun p hp => ?_, fun z hz => ⟨(g ⟨z, hz⟩).1, ?_, ?_⟩⟩
    · obtain ⟨a, rfl⟩ := ZFSet.mem_range.1 hp
      exact ZFSet.pair_mem_prod.2 ⟨a.2, (g a).2⟩
    · exact ZFSet.mem_range.2 ⟨⟨z, hz⟩, rfl⟩
    · intro w hw
      obtain ⟨a, ha⟩ := ZFSet.mem_range.1 hw
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.1 ha
      subst h2
      have : a = ⟨z, hz⟩ := Subtype.ext h1
      rw [this]

/-- Halbeisen 3.D.image_restriction. new: the image `f[S]` of a set `S` under a set `f` of ordered
pairs: the set of all `y` with `⟨x, y⟩ ∈ f` for some `x ∈ S`. For a function `f` and `S` inside its
domain this is the set of values `f(x)` with `x ∈ S` (`ZFSet.mem_funImage_iff_app`); members of `S`
outside the domain contribute nothing. -/
def ZFSet.funImage (f S : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun y => ∃ x ∈ S, ZFSet.pair x y ∈ f) (ZFSet.sUnion (ZFSet.sUnion f))

/-- Halbeisen 3.D.image_restriction. new: `y ∈ f[S]` exactly when `⟨x, y⟩ ∈ f` for some `x ∈ S`. -/
theorem ZFSet.mem_funImage {f S y : ZFSet.{u}} :
    y ∈ ZFSet.funImage f S ↔ ∃ x ∈ S, ZFSet.pair x y ∈ f := by
  unfold ZFSet.funImage
  rw [ZFSet.mem_sep]
  exact ⟨fun h => h.2, fun ⟨x, hx, h⟩ => ⟨(pair_mem_sUnion_sUnion h).2, x, hx, h⟩⟩

/-- Halbeisen 3.D.image_restriction. new: for a function `f` from `A` to `B` and `S ⊆ A`, the image
`f[S]` is the book's `{f(x) : x ∈ S}`. -/
theorem ZFSet.mem_funImage_iff_app {A B f S y : ZFSet.{u}} (hf : ZFSet.IsFunc A B f) (hS : S ⊆ A) :
    y ∈ ZFSet.funImage f S ↔ ∃ x ∈ S, ZFSet.app f x = y := by
  rw [ZFSet.mem_funImage]
  constructor
  · rintro ⟨x, hx, h⟩
    exact ⟨x, hx, ZFSet.app_eq_of_pair_mem hf h⟩
  · rintro ⟨x, hx, rfl⟩
    exact ⟨x, hx, ZFSet.pair_app_mem hf (hS hx)⟩

/-- Halbeisen 3.D.range. new: the range of `f` is the image of its domain, `ran(f) = f[dom(f)]`. -/
theorem ZFSet.ran_eq_funImage_dom (f : ZFSet.{u}) : ZFSet.ran f = ZFSet.funImage f (ZFSet.dom f) := by
  ext y
  rw [ZFSet.mem_ran_iff, ZFSet.mem_funImage]
  constructor
  · rintro ⟨x, h⟩
    exact ⟨x, ZFSet.mem_dom_iff.2 ⟨y, h⟩, h⟩
  · rintro ⟨x, -, h⟩
    exact ⟨x, h⟩

/-- Halbeisen 3.D.image_restriction. new: the restriction `f|S` of a set `f` of ordered pairs to `S`:
the pairs `⟨x, y⟩ ∈ f` with `x ∈ S`. -/
def ZFSet.restrictFun (f S : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p => ∃ x ∈ S, ∃ y, p = ZFSet.pair x y) f

/-- Halbeisen 3.D.image_restriction. new: a pair lies in `f|S` exactly when it lies in `f` and its first
coordinate lies in `S`. -/
theorem ZFSet.mem_restrictFun {f S p : ZFSet.{u}} :
    p ∈ ZFSet.restrictFun f S ↔ p ∈ f ∧ ∃ x ∈ S, ∃ y, p = ZFSet.pair x y := by
  unfold ZFSet.restrictFun
  exact ZFSet.mem_sep

/-- Halbeisen 3.D.image_restriction. new: the graph `G|α` of a class function `G` over a set `α`, the set
of pairs `⟨a, G a⟩` with `a ∈ α`. This is the book's restriction of a class function to a set. -/
noncomputable def ZFSet.graph (α : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range (fun a : α => ZFSet.pair a.1 (G a.1))

/-- Halbeisen 3.D.image_restriction. new: a pair lies in the graph of `G` over `α` exactly when it is
`⟨a, G a⟩` for some `a ∈ α`. -/
theorem ZFSet.mem_graph {α : ZFSet.{u}} {G : ZFSet.{u} → ZFSet.{u}} {p : ZFSet.{u}} :
    p ∈ ZFSet.graph α G ↔ ∃ a ∈ α, p = ZFSet.pair a (G a) := by
  unfold ZFSet.graph
  rw [ZFSet.mem_range]
  exact ⟨fun ⟨i, hi⟩ => ⟨i.1, i.2, hi.symm⟩, fun ⟨a, ha, hp⟩ => ⟨⟨a, ha⟩, hp.symm⟩⟩

/-- Halbeisen 3.D.n_ary_relation. new: an `n`-ary relation on `A` is a subset of `A^n`, where the
`n`-tuples of members of `A` are the functions `Fin n → α` with all values in `A`. -/
def IsNAryRelation {α : Type u} (A : Set α) (n : ℕ) (R : Set (Fin n → α)) : Prop :=
  R ⊆ Set.pi Set.univ fun _ : Fin n => A

/-- Halbeisen 3.D.binary_relation. new: a binary relation on `A` is a subset of `A × A`; the book writes
`x R y` for `⟨x, y⟩ ∈ R`. -/
def IsBinaryRelationOn {α : Type u} (A : Set α) (R : Set (α × α)) : Prop :=
  R ⊆ A ×ˢ A

/-- Halbeisen 3.D.binary_relation. variant: a binary relation on `A` is the same thing as a 2-ary relation
on `A`, once the pair `(a, b)` is read as the function `![a, b] : Fin 2 → α`
(`isBinaryRelationOn_iff_isNAryRelation`). -/
theorem isBinaryRelationOn_iff_isNAryRelation {α : Type u} (A : Set α) (R : Set (α × α)) :
    IsBinaryRelationOn A R ↔ IsNAryRelation A 2 {f : Fin 2 → α | (f 0, f 1) ∈ R} := by
  constructor
  · intro h f hf
    have hR : (f 0, f 1) ∈ R := hf
    have hA : (f 0, f 1) ∈ A ×ˢ A := h hR
    simp only [Set.mem_prod] at hA
    rw [Set.mem_univ_pi]
    intro i
    fin_cases i
    · exact hA.1
    · exact hA.2
  · intro h p hp
    have hmem : (![p.1, p.2] : Fin 2 → α) ∈ {f : Fin 2 → α | (f 0, f 1) ∈ R} := by
      show (![p.1, p.2] 0, ![p.1, p.2] 1) ∈ R
      simpa using hp
    have hf : (![p.1, p.2] : Fin 2 → α) ∈ Set.pi Set.univ fun _ : Fin 2 => A := h hmem
    rw [Set.mem_univ_pi] at hf
    have h0 := hf 0
    have h1 := hf 1
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one] at h0 h1
    exact Set.mk_mem_prod h0 h1

/-! ### Iterated power sets and sequences -/

/-- Halbeisen 3.D.iterated_power_set. new: the iterated power set `𝒫^n(ω)`, with `𝒫^0(ω) = ω` and
`𝒫^(n+1)(ω) = 𝒫(𝒫^n(ω))`. -/
noncomputable def iteratedPowerSet (n : ℕ) : ZFSet.{u} :=
  (ZFSet.powerset)^[n] ZFSet.omega

/-- Halbeisen 3.D.iterated_power_set. new: `𝒫^0(ω) = ω`. -/
theorem iteratedPowerSet_zero : iteratedPowerSet.{u} 0 = ZFSet.omega := rfl

/-- Halbeisen 3.D.iterated_power_set. new: `𝒫^(n+1)(ω) = 𝒫(𝒫^n(ω))`. -/
theorem iteratedPowerSet_succ (n : ℕ) :
    iteratedPowerSet.{u} (n + 1) = ZFSet.powerset (iteratedPowerSet.{u} n) :=
  Function.iterate_succ_apply' _ _ _

/-- Halbeisen 3.D.iterated_power_set. new: the set `{𝒫^n(ω) : n ∈ ω}`, the range of `n ↦ 𝒫^n(ω)`. -/
noncomputable def iteratedPowerSets : ZFSet.{u} :=
  ZFSet.range (fun n : ℕ => iteratedPowerSet.{u} n)

/-- Halbeisen 3.D.iterated_power_set. new: a set lies in `{𝒫^n(ω) : n ∈ ω}` exactly when it is some
`𝒫^n(ω)`. -/
theorem mem_iteratedPowerSets {x : ZFSet.{u}} :
    x ∈ iteratedPowerSets.{u} ↔ ∃ n : ℕ, x = iteratedPowerSet.{u} n := by
  unfold iteratedPowerSets
  rw [ZFSet.mem_range]
  exact ⟨fun ⟨n, hn⟩ => ⟨n, hn.symm⟩, fun ⟨n, hn⟩ => ⟨n, hn.symm⟩⟩

/-- Halbeisen 3.D.sequence. new: a sequence of length `α` with terms in `A` is a function on the
ordinals below `α`; a sequence of length `ω` is a function on `Set.Iio ω`. -/
abbrev Sequence (A : Type v) (α : Ordinal.{u}) := Set.Iio α → A

/-! ### Ordinal operations and the book's clauses -/

/-- Halbeisen 3.D.ordinal_addition. variant: `IsOrdinalAddClauses f` says that a binary operation on
ordinals satisfies the book's clauses for addition: `α + 0 = α`, `α + (β + 1) = (α + β) + 1`, and
`α + β = ⋃_{δ < β} (α + δ)` for every non-empty limit `β`. Mathlib's `+` is the operation with these
clauses (`ordinal_add_clauses`). -/
def IsOrdinalAddClauses (f : Ordinal.{u} → Ordinal.{u} → Ordinal.{u}) : Prop :=
  (∀ a, f a 0 = a) ∧ (∀ a b, f a (Order.succ b) = Order.succ (f a b)) ∧
    ∀ a b, Order.IsSuccLimit b → f a b = ⨆ d : Set.Iio b, f a d

/-- Halbeisen 3.D.ordinal_multiplication. variant: `IsOrdinalMulClauses f` says that a binary operation
on ordinals satisfies the book's clauses for multiplication: `α · 0 = 0`, `α · (β + 1) = (α · β) + α`,
and `α · β = ⋃_{δ < β} (α · δ)` for every limit `β`. Unlike the other two operations, the book's limit
clause here does not exclude `β = 0` (where it agrees with the first clause), so it is stated with
`Order.IsSuccPrelimit`. Mathlib's `*` satisfies them (`ordinal_mul_clauses`). -/
def IsOrdinalMulClauses (f : Ordinal.{u} → Ordinal.{u} → Ordinal.{u}) : Prop :=
  (∀ a, f a 0 = 0) ∧ (∀ a b, f a (Order.succ b) = f a b + a) ∧
    ∀ a b, Order.IsSuccPrelimit b → f a b = ⨆ d : Set.Iio b, f a d

/-- Halbeisen 3.D.ordinal_exponentiation. variant: `IsOrdinalPowClauses f` says that a binary operation
on ordinals satisfies the book's clauses for exponentiation: `α^0 = 1`, `α^(β+1) = α^β · α`, and
`α^β = ⋃_{δ < β} α^δ` for every non-empty limit `β`. Mathlib's `^` satisfies these clauses when the
base is non-zero (`ordinal_pow_clauses_of_ne_zero`); at base `0` the book's limit clause gives `1` at
`ω`, while Mathlib gives `0`, so the clauses are not claimed there. -/
def IsOrdinalPowClauses (f : Ordinal.{u} → Ordinal.{u} → Ordinal.{u}) : Prop :=
  (∀ a, f a 0 = 1) ∧ (∀ a b, f a (Order.succ b) = f a b * a) ∧
    ∀ a b, Order.IsSuccLimit b → f a b = ⨆ d : Set.Iio b, f a d

/-- Halbeisen 3.D.ordinal_addition. variant: Mathlib's ordinal addition satisfies the book's clauses. -/
theorem ordinal_add_clauses : IsOrdinalAddClauses (· + ·) := by
  refine ⟨fun a => add_zero a, fun a b => ?_, fun a b hb => ?_⟩
  · rw [Order.succ_eq_add_one, Order.succ_eq_add_one, add_assoc]
  · exact (Ordinal.isNormal_add_right a).apply_of_isSuccLimit hb

/-- Halbeisen 3.D.ordinal_multiplication. variant: Mathlib's ordinal multiplication satisfies the book's
clauses. -/
theorem ordinal_mul_clauses : IsOrdinalMulClauses (· * ·) := by
  refine ⟨fun a => mul_zero a, fun a b => ?_, fun a b hb => ?_⟩
  · exact Ordinal.mul_succ a b
  · rcases eq_or_ne b 0 with hb0 | hb0
    · have : IsEmpty (Set.Iio b) := ⟨fun d => by
        have h : d.1 < b := d.2
        exact absurd (h.trans_eq hb0) (not_lt_of_ge zero_le)⟩
      simp [hb0]
    replace hb : Order.IsSuccLimit b := ⟨not_isMin_iff_ne_bot.2 hb0, hb⟩
    rcases eq_or_ne a 0 with rfl | ha
    · have : Nonempty (Set.Iio b) := hb.nonempty_Iio.to_subtype
      simp
    · exact (Ordinal.isNormal_mul_right (pos_iff_ne_zero.2 ha)).apply_of_isSuccLimit hb

/-- Halbeisen 3.D.ordinal_exponentiation. variant: for a non-zero base, Mathlib's ordinal exponentiation
satisfies the book's three clauses. -/
theorem ordinal_pow_clauses_of_ne_zero {a : Ordinal.{u}} (ha : a ≠ 0) :
    a ^ (0 : Ordinal.{u}) = 1 ∧ (∀ b : Ordinal.{u}, a ^ Order.succ b = a ^ b * a) ∧
      ∀ b : Ordinal.{u}, Order.IsSuccLimit b → a ^ b = ⨆ d : Set.Iio b, a ^ (d : Ordinal.{u}) :=
  ⟨Ordinal.opow_zero a, fun b => by rw [Order.succ_eq_add_one, Ordinal.opow_add_one],
    fun b hb => Ordinal.opow_limit ha hb⟩

/-! ### Transfinite recursion, transitive closure and the cumulative hierarchy -/

/-- Halbeisen 3.D.transitive_closure. new: the operator of `∈`-recursion for a class function `F`,
`transfiniteRec F x = F (G|x)` where `G = transfiniteRec F` (the book's Transfinite Recursion Theorem 3.7,
realised by the well-foundedness of `∈`, Mathlib's `ZFSet.mem_wf`). -/
noncomputable def transfiniteRec (F : ZFSet.{u} → ZFSet.{u}) : ZFSet.{u} → ZFSet.{u} :=
  fun x => ZFSet.mem_wf.fix (C := fun _ => ZFSet.{u})
    (fun x ih => F (ZFSet.range fun a : x => ZFSet.pair a.1 (ih a.1 a.2))) x

/-- Halbeisen 3.D.transitive_closure. new: `transfiniteRec F x = F (G|x)` with `G = transfiniteRec F`, the
recursion equation of the Transfinite Recursion Theorem for `∈`. -/
theorem transfiniteRec_eq (F : ZFSet.{u} → ZFSet.{u}) (x : ZFSet.{u}) :
    transfiniteRec F x = F (ZFSet.graph x (transfiniteRec F)) := by
  unfold transfiniteRec
  rw [WellFounded.fix_eq]
  rfl

open scoped Classical in
/-- Halbeisen 3.D.transitive_closure. new: the common shape of the book's class functions `F_S` and `F`
of the cumulative hierarchy. The value at `x` is `z` when `x = ∅`; it is `s (x(β))` when the domain of
`x` is `β + 1` for an ordinal `β`; it is `⋃_{δ ∈ β} x(δ)` when the domain is a non-empty limit ordinal
`β`; and it is `∅` otherwise, including when `x` is not a function. -/
noncomputable def stepFun (z : ZFSet.{u}) (s : ZFSet.{u} → ZFSet.{u}) (x : ZFSet.{u}) : ZFSet.{u} :=
  if ¬ ZFSet.IsFunction x then ∅
  else if x = ∅ then z
  else if ZFSet.dom x = ZFSet.succ (ZFSet.sUnion (ZFSet.dom x)) ∧
      (ZFSet.sUnion (ZFSet.dom x)).IsOrdinal then
    s (ZFSet.app x (ZFSet.sUnion (ZFSet.dom x)))
  else if IsLimitOrdinal (ZFSet.dom x) ∧ ZFSet.dom x ≠ ∅ then
    ZFSet.sUnion (ZFSet.funImage x (ZFSet.dom x))
  else ∅

/-- Halbeisen 3.D.transitive_closure. new: the class function `F_S` of the book, with `F_S(∅) = S`,
`F_S(x) = ⋃ x(β)` at a successor domain `β + 1`, `F_S(x) = ⋃_{δ ∈ β} x(δ)` at a non-empty limit domain
`β`, and `F_S(x) = ∅` otherwise. -/
noncomputable def transClosureF (S : ZFSet.{u}) : ZFSet.{u} → ZFSet.{u} :=
  stepFun S ZFSet.sUnion

/-- Halbeisen 3.D.transitive_closure. new: the class function `G_S := transfiniteRec F_S`, which satisfies
`G_S(β) = F_S(G_S|β)` for every ordinal `β`. -/
noncomputable def transClosureG (S : ZFSet.{u}) : ZFSet.{u} → ZFSet.{u} :=
  transfiniteRec (transClosureF S)

/-- Halbeisen 3.D.transitive_closure. new: the recursion equation of `G_S` at every set `x`. -/
theorem transClosureG_eq (S x : ZFSet.{u}) :
    transClosureG S x = transClosureF S (ZFSet.graph x (transClosureG S)) :=
  transfiniteRec_eq _ x

/-- Halbeisen 3.D.transitive_closure. new: the transitive closure `TC(S)`, the smallest transitive set
containing `S`, realised as the members of the set `⋃_n ⋃^n S` that lie in every transitive set containing
`S`. -/
noncomputable def transitiveClosure (S : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x => ∀ T : ZFSet.{u}, S ⊆ T → T.IsTransitive → x ∈ T)
    (ZFSet.iUnion fun n : ℕ => (ZFSet.sUnion)^[n] S)

/-- Halbeisen 3.D.transitive_closure. new: `x ∈ TC(S)` exactly when `x` lies in the set `⋃_n ⋃^n S` and
in every transitive set containing `S`. -/
theorem mem_transitiveClosure {S x : ZFSet.{u}} :
    x ∈ transitiveClosure S ↔ x ∈ ZFSet.iUnion (fun n : ℕ => (ZFSet.sUnion)^[n] S) ∧
      ∀ T : ZFSet.{u}, S ⊆ T → T.IsTransitive → x ∈ T := by
  unfold transitiveClosure
  exact ZFSet.mem_sep

/-- Halbeisen 3.D.transitive_closure. helper: the set `⋃_n ⋃^n S` contains `S` and is transitive. -/
private theorem iUnion_iterate_sUnion_spec (S : ZFSet.{u}) :
    S ⊆ ZFSet.iUnion (fun n : ℕ => (ZFSet.sUnion)^[n] S) ∧
      (ZFSet.iUnion (fun n : ℕ => (ZFSet.sUnion)^[n] S)).IsTransitive := by
  refine ⟨fun x hx => ZFSet.mem_iUnion.2 ⟨0, hx⟩, fun y hy x hx => ?_⟩
  obtain ⟨n, hn⟩ := ZFSet.mem_iUnion.1 hy
  refine ZFSet.mem_iUnion.2 ⟨n + 1, ?_⟩
  rw [Function.iterate_succ_apply']
  exact ZFSet.mem_sUnion.2 ⟨y, hn, hx⟩

/-- Halbeisen 3.D.transitive_closure. variant: the book's informal definition of `TC(S)` as the
intersection of all transitive sets containing `S`: `x ∈ TC(S)` exactly when `x` lies in every
transitive set containing `S`. -/
theorem mem_transitiveClosure_iff {S x : ZFSet.{u}} :
    x ∈ transitiveClosure S ↔ ∀ T : ZFSet.{u}, S ⊆ T → T.IsTransitive → x ∈ T := by
  rw [mem_transitiveClosure]
  refine ⟨fun h => h.2, fun h => ⟨?_, h⟩⟩
  obtain ⟨h1, h2⟩ := iUnion_iterate_sUnion_spec S
  exact h _ h1 h2

/-- Halbeisen 3.D.transitive_closure. new: `S ⊆ TC(S)`. -/
theorem subset_transitiveClosure (S : ZFSet.{u}) : S ⊆ transitiveClosure S :=
  fun _ hx => mem_transitiveClosure_iff.2 fun _ hT _ => hT hx

/-- Halbeisen 3.D.transitive_closure. new: `TC(S)` is a transitive set. -/
theorem isTransitive_transitiveClosure (S : ZFSet.{u}) : (transitiveClosure S).IsTransitive :=
  fun _ hy _ hx => mem_transitiveClosure_iff.2 fun T hST hT =>
    hT.mem_trans hx (mem_transitiveClosure_iff.1 hy T hST hT)

/-- Halbeisen 3.D.transitive_closure. new: `TC(S)` is contained in every transitive set containing
`S`, so it is the smallest one. -/
theorem transitiveClosure_subset {S T : ZFSet.{u}} (hST : S ⊆ T) (hT : T.IsTransitive) :
    transitiveClosure S ⊆ T :=
  fun _ hx => mem_transitiveClosure_iff.1 hx T hST hT

/-- Halbeisen 3.D.cumulative_hierarchy. new: the class function `F` of the cumulative hierarchy, with
`F(∅) = ∅`, `F(x) = 𝒫(x(β))` at a successor domain `β + 1`, `F(x) = ⋃_{δ ∈ β} x(δ)` at a non-empty limit
domain `β`, and `F(x) = ∅` otherwise. -/
noncomputable def cumulativeStep : ZFSet.{u} → ZFSet.{u} :=
  stepFun ∅ ZFSet.powerset

/-- Halbeisen 3.D.cumulative_hierarchy. new: `V_α` for a set-ordinal `α`, the Mathlib stage
`ZFSet.vonNeumann (rank α)`. The book indexes the stages by ordinals only; for a set `α` that is not
an ordinal the value is the stage of its rank, which statements never use. -/
noncomputable def vLevel (α : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.vonNeumann α.rank

/-- Halbeisen 3.D.cumulative_hierarchy. new: `V_o` for an ordinal `o` read as a set equals the Mathlib
stage `ZFSet.vonNeumann o`. -/
theorem vLevel_toZFSet (o : Ordinal.{u}) : vLevel o.toZFSet = ZFSet.vonNeumann o := by
  unfold vLevel
  rw [Ordinal.rank_toZFSet]

/-- Halbeisen 3.D.cumulative_hierarchy. new: the first stage is empty, `V_0 = ∅`. -/
theorem vLevel_zero : vLevel ∅ = ∅ := by
  unfold vLevel
  rw [ZFSet.rank_empty, ZFSet.vonNeumann_zero]

/-- Halbeisen 3.D.cumulative_hierarchy. new: the successor stage is the power set of the previous one,
`V_(α+1) = 𝒫(V_α)`. -/
theorem vLevel_succ (α : ZFSet.{u}) : vLevel (ZFSet.succ α) = ZFSet.powerset (vLevel α) := by
  unfold vLevel
  rw [ZFSet.succ_eq_insert, ZFSet.rank_insert, max_eq_left (Order.le_succ _), Order.succ_eq_add_one,
    ZFSet.vonNeumann_add_one]

/-- Halbeisen 3.D.cumulative_hierarchy. new: at a limit ordinal `α` (in the book's sense, `∅`
included) the stage is the union of the earlier ones, `V_α = ⋃_{β ∈ α} V_β`. -/
theorem vLevel_of_isLimitOrdinal {α : ZFSet.{u}} (h : IsLimitOrdinal α) :
    vLevel α = ZFSet.iUnion (fun β : α => vLevel β.1) := by
  obtain ⟨hα, hlim⟩ := (isLimitOrdinal_iff α).1 h
  ext z
  rw [ZFSet.mem_iUnion]
  unfold vLevel
  constructor
  · intro hz
    rw [ZFSet.mem_vonNeumann] at hz
    have hs : Order.succ z.rank < α.rank := hlim.succ_lt hz
    refine ⟨⟨(Order.succ z.rank).toZFSet, ?_⟩, ?_⟩
    · rw [← hα.toZFSet_rank_eq]
      exact Ordinal.toZFSet_mem_toZFSet_iff.2 hs
    · rw [ZFSet.mem_vonNeumann, Ordinal.rank_toZFSet]
      exact Order.lt_succ z.rank
  · rintro ⟨β, hz⟩
    rw [ZFSet.mem_vonNeumann] at hz ⊢
    exact hz.trans (ZFSet.rank_lt_of_mem β.2)

/-- Halbeisen 3.D.cumulative_hierarchy. new: the cumulative hierarchy `V`, the class of all sets lying in
some `V_α` with `α` an ordinal. -/
def vClass : ZFClass.{u} :=
  {x : ZFSet.{u} | ∃ α : ZFSet.{u}, α.IsOrdinal ∧ x ∈ vLevel α}

/-- Halbeisen 3.D.cumulative_hierarchy. new: the cumulative hierarchy contains every set, so `V` is the
universal class. -/
theorem vClass_eq_univ : vClass.{u} = Set.univ := by
  ext x
  simp only [vClass, Set.mem_ofPred_eq, Set.mem_univ, iff_true]
  obtain ⟨o, ho⟩ := ZFSet.exists_mem_vonNeumann x
  exact ⟨o.toZFSet, ZFSet.isOrdinal_toZFSet o, by rw [vLevel_toZFSet]; exact ho⟩

end Halbeisen

end Part2

section Part3

/-!
## Halbeisen glossary, Chapter 3, part 3: cardinality, cardinals, alephs, cardinal arithmetic, cofinality

This part gives the last block of the Chapter 3 vocabulary: cardinality and comparison of sizes, the
cardinal numbers and the alephs, cardinal arithmetic, cofinality and regularity, together with the
set-level Scott cardinal, the Axiom of Choice, the Well-Ordering Principle and Mirimanoff's notion of
regularity. The cardinal and ordinal notions are type-level (Mathlib's `Cardinal` and `Ordinal`, with
Basic's notions); the set-level notions are stated on `ZFSet.{u}`.

Conventions fixed by this chapter (its opening paragraphs and section openings):

* A cardinal number is a Mathlib `Cardinal.{u}`; `|A|` is `Cardinal.mk A` for a set `A : Set α`. The
  initial ordinal of a cardinal `κ` is `κ.ord` (Mathlib `Cardinal.ord`), and an ordinal `o` is a cardinal
  exactly when it is initial (`Ordinal.IsInitial`). The ordinal `|A|` of the book is `(Cardinal.mk A).ord`.
* The book's `κ < λ` for cardinals is the strict order of `Cardinal.{u}`; it agrees with `κ.ord < λ.ord`.
* `κ⁺` is `Order.succ κ`, the least cardinal above `κ`; `ω_α` is `Cardinal.aleph α`, and `ℵ₀` is
  `Cardinal.aleph0`.
* A finite cardinal is one of the form `n` for a natural number `n` (Basic's `IsFiniteCardinal`). An
  infinite cardinal is one that is not finite.
* A set is countable when it is finite or countably infinite (`Set.Countable`); an uncountable set is a
  non-empty set with no surjection from `ω` onto it.
* The book's limit cardinals include `0`, which is not a successor cardinal (Basic's `IsLimitCardinal`).
  The infinite limit ordinals of the cofinality definitions and the limit clause of the aleph recursion
  are the non-zero limits, Mathlib's `Order.IsSuccLimit`.
* The cofinality `cf(λ)` is Mathlib's `Ordinal.cof λ`, and a cofinal set is Basic's `IsCofinalIn`. The book
  defines both only for infinite limit ordinals `λ`; Mathlib's `cof` is total (it is `0` at `0` and `1`
  at successors), so statements add `Order.IsSuccLimit λ` where the book has it. For an infinite cardinal
  `κ`, `cf(κ)` is `κ.ord.cof`.
* A cardinal as a pure set is `ZFSet.IsCardinal` (a von Neumann ordinal whose rank is initial); the union
  of two von Neumann ordinals is the set of their maximum (`toZFSet_max`). The order type of a
  well-ordering of the members of a pure set is `ZFSet.orderType`; at type level it is `orderType`.
* The Axiom of Choice and the Axiom of Regularity are propositions about `ZFSet.{u}`, read for every set;
  the Well-Ordering Principle is a proposition about every subset of every type. A choice function is a
  total map `Set α → α` whose values on the family are the only values that matter.
* A set-level "equinumerous" relation is a bijection between pure sets, and it coincides with equality of
  `ZFSet.card`.
* Pure sets are `ZFSet.{u}`, and the cardinality of a pure set is Mathlib's `ZFSet.card`.
* Dropped conditions: the alephs omit the clause "contains a well-orderable set" (automatic in Lean);
  the cardinal sum and product do not require the index type to be non-empty (statements add
  `Nonempty ι` where the book assumes it); cofinality and cofinal sets do not require the ordinal to be
  an infinite limit (statements add `Order.IsSuccLimit λ`).
-/

namespace Halbeisen

universe u

/-! ### Cardinality and comparison of sizes -/

/-- Halbeisen 3.D.cardinality_equal. mathlib: the equal-cardinality clause is Mathlib's equality of
cardinals `Cardinal.mk A = Cardinal.mk B`; this statement is Mathlib's `Cardinal.eq` for sets, so the
book's bijection between `A` and `B` is the `Nonempty` of an equivalence of their subtypes. -/
theorem cardinality_equal_iff {α β : Type u} (A : Set α) (B : Set β) :
    Cardinal.mk A = Cardinal.mk B ↔ Nonempty (↥A ≃ ↥B) :=
  Cardinal.eq

/-- Halbeisen 3.D.cardinal_lt. variant: `|A| < |B|` is `|A| ≤ |B|` (Basic's `CardLE`) together with
`|A| ≠ |B|`. The comparison is bridged to Mathlib's strict order on `Cardinal.{u}` by `cardLT_iff`. -/
def CardLT {α β : Type u} (A : Set α) (B : Set β) : Prop :=
  CardLE A B ∧ Cardinal.mk A ≠ Cardinal.mk B

/-- Halbeisen 3.D.cardinal_lt (bridge to Mathlib). variant: `CardLT A B` holds exactly when
`Cardinal.mk A < Cardinal.mk B`. -/
theorem cardLT_iff {α β : Type u} (A : Set α) (B : Set β) :
    CardLT A B ↔ Cardinal.mk A < Cardinal.mk B := by
  unfold CardLT
  rw [lt_iff_le_and_ne, cardLE_iff]

/-- Halbeisen 3.D.cardinality_equal. new (set level): two pure sets are equinumerous when some bijection
joins them. -/
def ZFSet.Equinumerous (x y : ZFSet.{u}) : Prop :=
  Nonempty (↥x ≃ ↥y)

/-- Halbeisen 3.D.cardinality_equal (bridge to Mathlib). mathlib: pure sets are equinumerous exactly when
their Mathlib cardinalities `ZFSet.card` agree. -/
theorem ZFSet.equinumerous_iff_card_eq (x y : ZFSet.{u}) :
    ZFSet.Equinumerous x y ↔ ZFSet.card x = ZFSet.card y := by
  have h := @Cardinal.eq.{u + 1} ↥x ↥y
  rw [ZFSet.cardinalMk_coe_sort, ZFSet.cardinalMk_coe_sort, Cardinal.lift_inj] at h
  exact h.symm

/-- Halbeisen 3.D.cardinality. mathlib: the ordinal `|A|` is `(Cardinal.mk A).ord`, the least ordinal
with cardinality `|A|`, and its cardinality is `|A|` (`Cardinal.card_ord`). -/
theorem cardinality_ord_card {α : Type u} (A : Set α) :
    (Cardinal.mk A).ord.card = Cardinal.mk A :=
  Cardinal.card_ord _

/-- Halbeisen 3.D.cardinality (bridge to Mathlib). mathlib: the book's ordinal `|A|`, the least ordinal
in bijection with `A`, is `(Cardinal.mk A).ord`: it is the least element of the ordinals whose
cardinality is that of `A` (Mathlib's `Cardinal.card_ord` and `Cardinal.ord_le`). -/
theorem cardinality_ord_isLeast {α : Type u} (A : Set α) :
    IsLeast {o : Ordinal.{u} | o.card = Cardinal.mk A} (Cardinal.mk A).ord :=
  ⟨Cardinal.card_ord _, fun _ ho => Cardinal.ord_le.2 (le_of_eq (Eq.symm ho))⟩

/-! ### Cardinal numbers, finite and infinite cardinals, alephs, uncountable sets -/

/-- Halbeisen 3.D.cardinal. mathlib: a cardinal number, read as an ordinal, is an initial ordinal in
Mathlib's sense `Ordinal.IsInitial`, that is an ordinal `κ` with `|κ| = κ`. -/
theorem cardinal_iff_isInitial (o : Ordinal.{u}) : o.card.ord = o ↔ Ordinal.IsInitial o :=
  Iff.rfl

/-- Halbeisen 3.D.cardinal. new (set level): a pure set is a cardinal when it is a von Neumann ordinal
whose ordinal (its rank) is initial, the book's `|κ| = κ` for an ordinal `κ ∈ Ω`. This is the predicate
of the class of all cardinals. -/
def ZFSet.IsCardinal (x : ZFSet.{u}) : Prop :=
  x.IsOrdinal ∧ Ordinal.IsInitial x.rank

/-- Halbeisen 3.D.cardinal (bridge to Mathlib). new: the von Neumann set of an ordinal `o` is a cardinal
exactly when `o` is an initial ordinal (Mathlib's `Ordinal.IsInitial`). -/
theorem ZFSet.isCardinal_toZFSet_iff (o : Ordinal.{u}) :
    ZFSet.IsCardinal o.toZFSet ↔ Ordinal.IsInitial o := by
  unfold ZFSet.IsCardinal
  rw [Ordinal.rank_toZFSet]
  exact ⟨fun h => h.2, fun h => ⟨ZFSet.isOrdinal_toZFSet o, h⟩⟩

/-- Halbeisen 3.D.cardinal. new: the class of cardinals, as pure sets. -/
def ZFSet.cardinalClass : ZFClass.{u} :=
  {x | ZFSet.IsCardinal x}

/-- Halbeisen 3.D.cardinal_order (bridge between the levels). new: the union of two von Neumann ordinals
is the larger one, so the book's `α ∪ β` of ordinals is `max α β` (Mathlib's `Ordinal.toZFSet_monotone`). -/
theorem toZFSet_max (a b : Ordinal.{u}) : (max a b).toZFSet = a.toZFSet ∪ b.toZFSet := by
  rcases le_total a b with h | h
  · rw [max_eq_right h]
    ext z
    rw [ZFSet.mem_union]
    exact ⟨Or.inr, fun hz => hz.elim (fun hz => Ordinal.toZFSet_monotone h hz) id⟩
  · rw [max_eq_left h]
    ext z
    rw [ZFSet.mem_union]
    exact ⟨Or.inl, fun hz => hz.elim id (fun hz => Ordinal.toZFSet_monotone h hz)⟩

/-- Halbeisen 3.D.cardinal_order. mathlib: for cardinals `κ` and `μ`, `κ < μ` is the same as the
ordinal comparison `κ.ord < μ.ord` (Mathlib's `Cardinal.ord_lt_ord`). -/
theorem cardinal_lt_iff_ord (κ μ : Cardinal.{u}) : κ.ord < μ.ord ↔ κ < μ :=
  Cardinal.ord_lt_ord

/-- Halbeisen 3.D.finite_infinite_cardinal. variant: a cardinal is infinite when it is not finite (Basic's
`IsFiniteCardinal`); bridged to `ℵ₀ ≤ κ` by `isInfiniteCardinal_iff`. -/
def IsInfiniteCardinal (κ : Cardinal.{u}) : Prop :=
  ¬ IsFiniteCardinal κ

/-- Halbeisen 3.D.finite_infinite_cardinal (bridge to Mathlib). variant: `IsInfiniteCardinal κ` holds
exactly when `Cardinal.aleph0 ≤ κ`. -/
theorem isInfiniteCardinal_iff (κ : Cardinal.{u}) :
    IsInfiniteCardinal κ ↔ Cardinal.aleph0 ≤ κ := by
  unfold IsInfiniteCardinal
  rw [isFiniteCardinal_iff_lt_aleph0, not_lt]

/-- Halbeisen 3.D.aleph. variant: an aleph is a cardinal of the form `ℵ_α = Cardinal.aleph α` for an
ordinal `α`. The book's clause that the cardinal contains a well-orderable set holds automatically in
Lean, where every cardinal is well-orderable; `isAleph_iff` identifies the alephs with the infinite
cardinals. -/
def IsAleph (κ : Cardinal.{u}) : Prop :=
  ∃ α : Ordinal.{u}, κ = Cardinal.aleph α

/-- Halbeisen 3.D.aleph (bridge to Mathlib). variant: the alephs are exactly the infinite cardinals,
via Mathlib's `Cardinal.mem_range_aleph_iff`. -/
theorem isAleph_iff (κ : Cardinal.{u}) : IsAleph κ ↔ IsInfiniteCardinal κ := by
  rw [isInfiniteCardinal_iff, ← Cardinal.mem_range_aleph_iff]
  exact ⟨fun ⟨α, h⟩ => ⟨α, h.symm⟩, fun ⟨α, h⟩ => ⟨α, h.symm⟩⟩

/-- Halbeisen 3.D.uncountable. variant: a set is uncountable when it is non-empty and there is no map
from `ω` onto it (Basic's `IsCountableBook`, which says that some `f : ℕ → α` has range the set);
bridged to Mathlib's `Set.Countable` by `isUncountable_iff`. -/
def IsUncountable {α : Type u} (A : Set α) : Prop :=
  A.Nonempty ∧ ¬ IsCountableBook A

/-- Halbeisen 3.D.uncountable (bridge to Mathlib). variant: `IsUncountable A` holds exactly when `A` is
non-empty and not `Set.Countable`. -/
theorem isUncountable_iff {α : Type u} (A : Set α) :
    IsUncountable A ↔ A.Nonempty ∧ ¬ A.Countable := by
  constructor
  · rintro ⟨hA, h⟩
    exact ⟨hA, fun hc => h ((isCountableBook_iff hA).2 hc)⟩
  · rintro ⟨hA, h⟩
    exact ⟨hA, fun hc => h ((isCountableBook_iff hA).1 hc)⟩

/-- Halbeisen 3.D.two_power_cardinal. mathlib: the power set of `A` has cardinality `2 ^ |A|`, which is
Mathlib's `Cardinal.mk_set`; the same identity serves `2^κ` for a cardinal `κ` (two_power_kappa). -/
theorem two_power_cardinal_eq {α : Type u} (A : Set α) :
    Cardinal.mk (Set ↥A) = (2 : Cardinal.{u}) ^ Cardinal.mk A :=
  Cardinal.mk_set

/-- Halbeisen 3.D.continuum. mathlib: the continuum `𝔠` is the cardinality of the real line, Mathlib's
`Cardinal.continuum`, with `Cardinal.mk_real`. -/
theorem continuum_eq_mk_real : Cardinal.continuum.{0} = Cardinal.mk ℝ :=
  Cardinal.mk_real.symm

/-! ### Cardinal arithmetic -/

/-- Halbeisen 3.D.cardinal_addition. mathlib: the sum of the cardinalities of `A` and `B` is the
cardinality of their disjoint union, Mathlib's `Cardinal.add_def`. -/
theorem cardinal_add_eq {α β : Type u} :
    Cardinal.mk α + Cardinal.mk β = Cardinal.mk (α ⊕ β) :=
  Cardinal.add_def α β

/-- Halbeisen 3.D.cardinal_multiplication. mathlib: the product of the cardinalities of `A` and `B` is
the cardinality of the Cartesian product, Mathlib's `Cardinal.mul_def`. -/
theorem cardinal_mul_eq {α β : Type u} :
    Cardinal.mk α * Cardinal.mk β = Cardinal.mk (α × β) :=
  Cardinal.mul_def α β

/-- Halbeisen 3.D.cardinal_power. mathlib: `κ^μ` is the cardinality of the set of functions from `μ` to
`κ`, Mathlib's `Cardinal.power_def`. -/
theorem cardinal_power_eq (α β : Type u) :
    Cardinal.mk α ^ Cardinal.mk β = Cardinal.mk (β → α) :=
  Cardinal.power_def α β

/-- Halbeisen 3.D.cardinal_sum. mathlib: the sum of a family of cardinals is the cardinality of a
disjoint union of sets of those sizes (Mathlib's `Cardinal.sum`, with `Cardinal.mk_sigma`). The empty
family gives `0`, the cardinality of the empty union, so no non-emptiness hypothesis is needed. -/
theorem cardinal_sum_eq {ι : Type u} (A : ι → Type u) :
    Cardinal.sum (fun i => Cardinal.mk (A i)) = Cardinal.mk (Σ i, A i) :=
  (Cardinal.mk_sigma A).symm

/-- Halbeisen 3.D.cardinal_sum (bridge to Mathlib). mathlib: for a pairwise disjoint family of sets, the
cardinality of its union is the sum of their cardinalities (Mathlib's `Cardinal.mk_iUnion_eq_sum_mk`),
the book's form of the definition. -/
theorem cardinal_sum_eq_mk_iUnion {α ι : Type u} (A : ι → Set α)
    (hA : Pairwise (Function.onFun Disjoint A)) :
    Cardinal.sum (fun i => Cardinal.mk (A i)) = Cardinal.mk (⋃ i, A i) :=
  (Cardinal.mk_iUnion_eq_sum_mk hA).symm

/-- Halbeisen 3.D.cardinal_product. mathlib: the product of a family of cardinals is the cardinality of
the product of sets of those sizes (Mathlib's `Cardinal.prod`, with `Cardinal.mk_pi`). The empty family
gives `1`, the cardinality of the one-point set of empty functions, so no non-emptiness hypothesis is
needed. -/
theorem cardinal_prod_eq {ι : Type u} (A : ι → Type u) :
    Cardinal.prod (fun i => Cardinal.mk (A i)) = Cardinal.mk (∀ i, A i) :=
  (Cardinal.mk_pi A).symm

/-- Halbeisen 3.D.successor_operator. mathlib: `κ⁺` is Mathlib's `Order.succ κ`, the least cardinal
strictly above `κ`; this lemma states the minimality part. -/
theorem succ_card_le {κ μ : Cardinal.{u}} (h : κ < μ) : Order.succ κ ≤ μ :=
  Order.succ_le_of_lt h

/-- Halbeisen 3.D.successor_operator (bridge to Mathlib). mathlib: `Order.succ κ` is the least element
of the cardinals strictly above `κ`, which is the book's definition of `κ⁺`. -/
theorem isLeast_succ_card (κ : Cardinal.{u}) :
    IsLeast {μ : Cardinal.{u} | κ < μ} (Order.succ κ) :=
  ⟨Order.lt_succ κ, fun _ h => Order.succ_le_of_lt h⟩

/-- Halbeisen 3.D.aleph_indexing. mathlib: the book's alephs satisfy `ω_0 = ω`, `ω_{α+1} = ω_α⁺` and
`ω_λ = ⋃_{δ<λ} ω_δ` for non-zero limit `λ`; these are Mathlib's `Cardinal.aleph` clauses for `Cardinal.aleph`
(`ℵ_`), with `λ` a non-zero limit given by `Order.IsSuccLimit`. -/
theorem aleph_indexing_clauses :
    Cardinal.aleph (0 : Ordinal.{u}) = Cardinal.aleph0 ∧
      (∀ α : Ordinal.{u}, Cardinal.aleph (α + 1) = Order.succ (Cardinal.aleph α)) ∧
      ∀ o : Ordinal.{u}, Order.IsSuccLimit o →
        Cardinal.aleph o = ⨆ δ : Set.Iio o, Cardinal.aleph δ.1 :=
  ⟨Cardinal.aleph_zero, fun α => (Cardinal.succ_aleph α).symm, fun _ ho => Cardinal.aleph_limit ho⟩

/-! ### Choice, well-ordering and regularity -/

/-- Halbeisen 3.D.choice_function. new: `f` is a choice function for the family `F` when every member of
`F` is non-empty and `f x ∈ x` for each `x ∈ F`. The book's map `f : F → ⋃F` is the total map
`Set α → α`; its values on `F` lie in `⋃F` automatically. -/
def IsChoiceFunction {α : Type u} (F : Set (Set α)) (f : Set α → α) : Prop :=
  (∀ x ∈ F, x.Nonempty) ∧ ∀ x ∈ F, f x ∈ x

/-- Halbeisen 3.D.choice_function. new: a family whose members are all inhabited admits a choice function
(a total map, selecting an element of each member). The hypothesis `Nonempty α` is needed only because a
total map `Set α → α` cannot exist into an empty type; it is automatic as soon as `F` has a member. -/
theorem exists_isChoiceFunction {α : Type u} [Nonempty α] (F : Set (Set α))
    (hF : ∀ x ∈ F, x.Nonempty) :
    ∃ f : Set α → α, IsChoiceFunction F f := by
  classical
  exact ⟨fun s => Classical.epsilon (fun a => a ∈ s), hF, fun x hx => Classical.epsilon_spec (hF x hx)⟩

/-- Halbeisen 3.D.axiom_of_choice. new: the Axiom of Choice, as a proposition about `ZFSet.{u}`: for
every set `F` that does not have the empty set as a member, some set `f` lies in the set of functions
from `F` to `⋃F` and satisfies `f(x) ∈ x` for every `x ∈ F`. -/
def ZFAx.Choice : Prop :=
  ∀ F : ZFSet.{u}, ∅ ∉ F → ∃ f : ZFSet.{u}, f ∈ ZFSet.funs F (ZFSet.sUnion F) ∧
    ∀ x ∈ F, ZFSet.app f x ∈ x

/-- Halbeisen 3.D.axiom_of_choice. new: the Axiom of Choice holds in `ZFSet`, witnessed by Mathlib's
`ZFSet.choice`: the selected element of each member is the value of the function. -/
theorem ZFAx.choice_holds : ZFAx.Choice.{u} := by
  intro F hF
  have hf : ZFSet.IsFunc F (ZFSet.sUnion F) (ZFSet.choice F) := ZFSet.choice_isFunc F hF
  refine ⟨ZFSet.choice F, ZFSet.mem_funs.2 hf, fun x hx => ?_⟩
  have hpair : ZFSet.pair x (Classical.epsilon fun z : ZFSet.{u} => z ∈ x) ∈ ZFSet.choice F := by
    unfold ZFSet.choice
    exact (@ZFSet.mem_map _ (Classical.allZFSetDefinable _) _ _).2 ⟨x, hx, rfl⟩
  rw [ZFSet.app_eq_of_pair_mem hf hpair]
  exact ZFSet.choice_mem_aux F hF x hx

/-- Halbeisen 3.D.well_ordering_principle. new: the Well-Ordering Principle, read at type level: every
subset of every type is well-orderable (Basic's `IsWellOrderableSet`). -/
def WellOrderingPrinciple : Prop :=
  ∀ (α : Type u) (A : Set α), IsWellOrderableSet A

/-- Halbeisen 3.D.well_ordering_principle. new: the Well-Ordering Principle holds in Lean, witnessed by
Mathlib's `WellOrderingRel` restricted to the set. -/
theorem wellOrderingPrinciple_holds : WellOrderingPrinciple.{u} := by
  intro α A
  refine ⟨{p | WellOrderingRel p.1 p.2}, ?_⟩
  rw [isWellOrderingOn_iff]
  exact (inferInstance : IsWellOrder _ (Subrel (WellOrderingRel (α := α)) (· ∈ A)))

/-- Halbeisen 3.D.order_type. variant: the order type of a well-ordering `R` of `A` is Mathlib's
`Ordinal.type` of the induced well-order on `↥A`; the hypothesis is Basic's `IsWellOrderingOn A R`.
Bridged to the cardinality of `A` by `orderType_card`. -/
noncomputable def orderType {α : Type u} (A : Set α) (R : Set (α × α)) (hR : IsWellOrderingOn A R) :
    Ordinal.{u} :=
  @Ordinal.type ↥A (fun x y : A => ((x : α), (y : α)) ∈ R) ((isWellOrderingOn_iff A R).1 hR)

/-- Halbeisen 3.D.order_type (bridge to Mathlib). variant: the order type of a well-ordering of `A` has
cardinality `|A|`, Mathlib's `Ordinal.card_type`. -/
theorem orderType_card {α : Type u} (A : Set α) (R : Set (α × α)) (hR : IsWellOrderingOn A R) :
    (orderType A R hR).card = Cardinal.mk A :=
  @Ordinal.card_type ↥A (fun x y : A => ((x : α), (y : α)) ∈ R) ((isWellOrderingOn_iff A R).1 hR)

/-- Halbeisen 3.D.order_type. new (set level): the order type of a well-ordering `R` of the members of
a pure set `A`, as a von Neumann ordinal. It is the set of the ordinal `Ordinal.type R`, computed on a
copy of `↥A` in universe `u` (`Shrink`), so that it lies in `ZFSet.{u}`; the uniqueness of the ordinal
order-isomorphic to `(A, R)` is Proposition 3.20, a separate item. -/
noncomputable def ZFSet.orderType (A : ZFSet.{u}) (R : ↥A → ↥A → Prop) [IsWellOrder ↥A R] :
    ZFSet.{u} :=
  (Ordinal.type ((equivShrink.{u} ↥A).symm ⁻¹'o R)).toZFSet

/-- Halbeisen 3.D.order_type. new: the set-level order type is a von Neumann ordinal. -/
theorem ZFSet.isOrdinal_orderType (A : ZFSet.{u}) (R : ↥A → ↥A → Prop) [IsWellOrder ↥A R] :
    (ZFSet.orderType A R).IsOrdinal :=
  ZFSet.isOrdinal_toZFSet _

/-- Halbeisen 3.D.order_type (bridge to Mathlib). new: the ordinal of the set-level order type, lifted
to the universe of `↥A`, is Mathlib's `Ordinal.type R`. -/
theorem ZFSet.lift_rank_orderType (A : ZFSet.{u}) (R : ↥A → ↥A → Prop) [IsWellOrder ↥A R] :
    Ordinal.lift.{u + 1} (ZFSet.orderType A R).rank = Ordinal.type R := by
  rw [ZFSet.orderType, Ordinal.rank_toZFSet, Ordinal.type_lift_preimage]
  exact Ordinal.lift_id'.{u, u + 1} _

/-- Halbeisen 3.D.cardinal_number. new (set level): the rank `β₀` of the Scott cardinal of a pure set `A`,
the least ordinal `β` such that some pure set in `V_β` is equinumerous with `A`. It is well defined because
`A` itself lies in some `V_β` (Mathlib's `ZFSet.exists_mem_vonNeumann`). -/
noncomputable def ZFSet.scottRank (A : ZFSet.{u}) : Ordinal.{u} :=
  sInf {β : Ordinal.{u} | ∃ B : ZFSet.{u}, B ∈ ZFSet.vonNeumann β ∧ ZFSet.Equinumerous B A}

/-- Halbeisen 3.D.cardinal_number. new: the rank `ZFSet.scottRank A` is attained by a pure set equinumerous
with `A`. -/
theorem ZFSet.scottRank_spec (A : ZFSet.{u}) :
    ∃ B : ZFSet.{u}, B ∈ ZFSet.vonNeumann (ZFSet.scottRank A) ∧ ZFSet.Equinumerous B A := by
  obtain ⟨o, ho⟩ := ZFSet.exists_mem_vonNeumann A
  have hne : {β : Ordinal.{u} | ∃ B : ZFSet.{u}, B ∈ ZFSet.vonNeumann β ∧ ZFSet.Equinumerous B A}.Nonempty :=
    ⟨o, A, ho, ⟨Equiv.refl _⟩⟩
  exact csInf_mem hne

/-- Halbeisen 3.D.cardinal_number. new (set level): the Scott cardinal of a pure set `A` is the set of pure
sets `B` in `V_β₀`, where `β₀` is `ZFSet.scottRank A`, that have a bijection with `A`. It is a set by
construction, which is the point of the definition. -/
noncomputable def ZFSet.scottCard (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun B => ZFSet.Equinumerous B A) (ZFSet.vonNeumann (ZFSet.scottRank A))

/-- Halbeisen 3.D.cardinal_number. new: membership in the Scott cardinal of `A`. -/
theorem ZFSet.mem_scottCard_iff {A B : ZFSet.{u}} :
    B ∈ ZFSet.scottCard A ↔ B ∈ ZFSet.vonNeumann (ZFSet.scottRank A) ∧ ZFSet.Equinumerous B A :=
  ZFSet.mem_sep

/-- Halbeisen 3.D.cardinal_number. new: the Scott cardinal of every pure set has a member, so its value is
never the junk empty set for want of a witness. -/
theorem ZFSet.scottCard_nonempty (A : ZFSet.{u}) : ∃ B : ZFSet.{u}, B ∈ ZFSet.scottCard A := by
  obtain ⟨B, hB, hE⟩ := ZFSet.scottRank_spec A
  exact ⟨B, ZFSet.mem_scottCard_iff.2 ⟨hB, hE⟩⟩

/-- Halbeisen 3.D.cardinal_number. new: two pure sets have the same Scott cardinal exactly when some
bijection joins them. -/
theorem ZFSet.scottCard_eq_iff (A B : ZFSet.{u}) :
    ZFSet.scottCard A = ZFSet.scottCard B ↔ ZFSet.Equinumerous A B := by
  constructor
  · intro h
    obtain ⟨C, hC⟩ := ZFSet.scottCard_nonempty A
    have hCB := hC
    rw [h] at hCB
    obtain ⟨-, ⟨eA⟩⟩ := ZFSet.mem_scottCard_iff.1 hC
    obtain ⟨-, ⟨eB⟩⟩ := ZFSet.mem_scottCard_iff.1 hCB
    exact ⟨eA.symm.trans eB⟩
  · rintro ⟨e⟩
    have key : ∀ C : ZFSet.{u}, ZFSet.Equinumerous C A ↔ ZFSet.Equinumerous C B :=
      fun C => ⟨fun ⟨f⟩ => ⟨f.trans e⟩, fun ⟨f⟩ => ⟨f.trans e.symm⟩⟩
    have hrank : ZFSet.scottRank A = ZFSet.scottRank B := by
      unfold ZFSet.scottRank
      simp_rw [key]
    unfold ZFSet.scottCard
    rw [hrank]
    simp_rw [key]

/-- Halbeisen 3.D.mirimanoff_regular. new: a pure set `x` is regular in Mirimanoff's sense when no infinite
descending sequence `x = x₀ ∋ x₁ ∋ x₂ ∋ …` starts at it; the book's "every descending sequence is finite"
says exactly that. -/
def ZFSet.MirimanoffRegular (x : ZFSet.{u}) : Prop :=
  ¬ ∃ f : ℕ → ZFSet.{u}, f 0 = x ∧ ∀ n, f (n + 1) ∈ f n

/-- Halbeisen 3.D.axiom_regularity. new: the Axiom of Regularity, as a proposition: every pure set is
Mirimanoff regular. It is not proved here; its content is the book's derivation from Foundation. -/
def ZFAx.Regularity : Prop :=
  ∀ x : ZFSet.{u}, ZFSet.MirimanoffRegular x

end Halbeisen

end Part3
