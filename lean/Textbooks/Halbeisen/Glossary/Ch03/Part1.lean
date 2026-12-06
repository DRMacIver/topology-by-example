/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib
import Halbeisen.Glossary.Basic

/-!
# Halbeisen glossary, Chapter 3, part 1: sets, the axioms, ordinals and omega (set level, ZFSet)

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

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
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
