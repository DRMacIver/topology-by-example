/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib
import Halbeisen.Glossary.Basic
import Halbeisen.Glossary.Ch04
import Halbeisen.Glossary.Ch09
import Halbeisen.Glossary.Ch10
import Halbeisen.Glossary.Ch11

/-!
# `Halbeisen.Glossary.Ch12`

This module consolidates 2 items of the library, each in its own section, in dependency order:

* `Halbeisen.Glossary.Ch12.Part1`: Halbeisen glossary, Chapter 12, part 1: partitions, the dual Ellentuck space and the partition game
* `Halbeisen.Glossary.Ch12.Part2`: Halbeisen glossary, Chapter 12, part 2: segmented partitions, trees, matrices and shattering

The items collected here were written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews them and is responsible for them. This file was assembled by
`tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

section Part1

/-!
## Halbeisen glossary, Chapter 12, part 1: partitions, the dual Ellentuck space and the partition game

This file gives the first part of the glossary of Chapter 12. It defines arithmetic progressions, the
Hales–Jewett function and the special arithmetic progressions used to motivate it, the finite Ramsey
numbers, the partitions of a set with their domains, blocks, coarsening order `⊑`, meets and joins, the relation `≼`, the families
`(ω)^ω` and `((ω))` of partitions, the dual Ellentuck neighbourhoods and topology, the operation `S^*`,
the partition game with its Ramsey partition families, the partition-filters and partition-ultrafilters,
and the blocks `(ω)^n`, `(X)^n`, `(ω)^(n)` and `(X)^(n)`. The second part of the glossary defines the
rest of the chapter's notions.

Conventions fixed by the chapter's opening paragraphs and section openings:

* `ω` is `ℕ`. A number `n` used as a set is `Finset.range n` or `Set.Iio n`; the colours of an
  `r`-colouring are `Fin r`. `^l n` is the type `Fin l → Fin n` (`funsLToN`).
* Members of `[S]^n` and `fin(S)` are `Finset`s; members of `P(ω)` and of `[ω]^ω` are `Set ℕ`. Colourings
  are total functions, and only their values on the book's domain matter (Chapter 4).
* A partition is a family `P : Set (Set α)` of blocks: `∅ ∉ P` and distinct blocks are disjoint
  (`IsPartition`). It is a partition of `S` when its blocks cover `S` (`IsPartitionOf S P`). The domain
  `Dom(P)` is `⋃ P` (`partitionDom P`). The book's "partition" in the sense of a family of blocks with
  nothing else assumed is `IsPartition`.
* `(ω)^ω` is the set of infinite partitions of `ω` (`omegaInfPartitions`); `((ω))` is the set of finite
  partitions `S` with `Dom(S) ∈ ω` (`omegaFinPartitions`). A family `𝒞 ⊆ (ω)^ω` is a `Set (Set (Set ℕ))`.
* `P ⊑ Q` says that `P` is coarser than `Q` relative to the domains (`IsCoarserThan`); for partitions with
  the same domain, `P` is coarser than `Q` when every block of `P` is a union of blocks of `Q`
  (`IsCoarser`). "Finer" is "coarser" with the arguments exchanged.
* `P ⊓ Q` and `P ⊔ Q` are the book's named objects; they are given by their characterising properties
  (`IsPartitionMeet`, `IsPartitionJoin`), so a statement about `P ⊓ Q` quantifies over the partitions with
  that property. The book's `≼` is `PrecEqPartition`.
* `S^*` is `partitionStar S`: the partition `S` together with the block `{Dom(S)}`, where `Dom(S)` is
  read as the number `n` with `Dom(S) = n`.
* `x ⊆* y`, `f <* g` and the other notions of Chapters 4 and 9 are the glossary's own. `Filter ℕ`
  and `Ultrafilter ℕ` are Mathlib's, but the partition-filters of this chapter are families of partitions.
* A game is played in rounds. A run `⟨(S_0, X_0), Y_0, (S_1, X_1), Y_1, …⟩` is a `Run` of type
  `Run PartitionGameMove (Set (Set ℕ))` (Chapter 11). A strategy for the Maiden is `MaidenStrategy`, and
  `IsWinningStrategy` is Chapter 11's notion. Death must keep to his rule in a round only while the Maiden
  has kept to hers, so a Maiden strategy cannot win by making a move that leaves Death no legal answer.
* "Countable" means `Set.Countable`; cardinalities of partitions are `Set.encard`, so that `|S| = n` is
  `S.encard = n`.

Notions that drop a book condition are listed in the dropped file (`ch12.part1.dropped.json`) and in the
entries.
-/

namespace Halbeisen

open Set

universe u

/-! ### The Hales–Jewett function and special arithmetic progressions -/

/-- Halbeisen 12.D.functions_l_to_n. The set of `l`-tuples over `n`, identified with the functions from `l` to
`n`: the book's `^l n`. mathlib: this is the Lean type `Fin l → Fin n` under a name. -/
abbrev funsLToN (l n : ℕ) : Type := Fin l → Fin n

/-- Halbeisen 12.D.hales_jewett_function (the defining property). The integer `l` has the Hales–Jewett
property for `n` and `r` when every `r`-colouring of `^l n` has a non-empty set `s` of coordinates and a
choice of values `g` off `s` such that the functions that agree with `g` off `s` and are constant on `s`
all receive one colour. new. -/
def IsHalesJewettBound (n r l : ℕ) : Prop :=
  ∀ π : funsLToN l n → Fin r, ∃ s : Finset (Fin l), s.Nonempty ∧ ∃ g : Fin l → Fin n, ∃ c : Fin r,
    ∀ f : funsLToN l n, (∀ i, i ∉ s → f i = g i) → (∀ i ∈ s, ∀ j ∈ s, f i = f j) → π f = c

/-- Halbeisen 12.D.hales_jewett_function. The Hales–Jewett function `HJ(n, r)`: the least `l` with the
Hales–Jewett property. The book takes this for positive `n` and `r`, where the least such `l` exists by
Theorem 12.1; for other arguments the value is the junk value `0` of `sInf`. new. -/
noncomputable def halesJewettFunction (n r : ℕ) : ℕ :=
  sInf {l : ℕ | IsHalesJewettBound n r l}

/-- Halbeisen 12.D.hales_jewett_function (basic API). If some `l` has the Hales–Jewett property, then
`HJ(n, r)` has it. new. -/
theorem isHalesJewettBound_halesJewettFunction {n r : ℕ} (h : ∃ l, IsHalesJewettBound n r l) :
    IsHalesJewettBound n r (halesJewettFunction n r) :=
  Nat.sInf_mem (s := {l : ℕ | IsHalesJewettBound n r l}) h

/-- Halbeisen 12.D.hales_jewett_function (basic API). Any `l` with the Hales–Jewett property is at least
`HJ(n, r)`. new. -/
theorem halesJewettFunction_le {n r l : ℕ} (h : IsHalesJewettBound n r l) :
    halesJewettFunction n r ≤ l :=
  Nat.sInf_le h

/-- Halbeisen 12.0 (glossary). A set `A` of natural numbers is a non-constant arithmetic progression of length
`n` when it consists of the numbers `a, a + d, …, a + (n - 1) d` for some start `a` and some positive common
difference `d`. new. -/
def IsArithmeticProgression (n : ℕ) (A : Set ℕ) : Prop :=
  ∃ a d : ℕ, 0 < d ∧ A = Set.range (fun t : Fin n => a + (t : ℕ) * d)

/-- Halbeisen 12.D.special_arithmetic_progression. A set of integers `A` is a special arithmetic progression
of length `n` when, for some base-`n` digit pattern on `l` positions with two positions `i ≠ j` varying
together, the set `A` consists of the `n` numbers obtained by setting the digits at `i` and `j` to a common
value `t < n` and keeping the other digits fixed. new. -/
def IsSpecialArithmeticProgression (n : ℕ) (A : Set ℕ) : Prop :=
  ∃ (l i j : ℕ) (a : ℕ → ℕ), i < l ∧ j < l ∧ i ≠ j ∧ (∀ k < l, k ≠ i → k ≠ j → a k < n) ∧
    A = Set.range (fun t : Fin n =>
      ∑ k ∈ Finset.range l, (if k = i ∨ k = j then (t : ℕ) else a k) * n ^ k)

/-! ### Finite Ramsey numbers -/

/-- Halbeisen 12.D.ramsey_number (the defining property). The integer `m` is a Ramsey bound for the
parameters `q`, `r`, `p`: every `r`-colouring of the `q`-element subsets of `[m]` has a `p`-element set
`t ⊆ [m]` all of whose `q`-element subsets have one colour. new. -/
def IsRamseyBound (q r p m : ℕ) : Prop :=
  ∀ π : Finset ℕ → Fin r, ∃ t : Finset ℕ, t ⊆ Finset.range m ∧ t.card = p ∧
    IsHomogeneous π q (t : Set ℕ)

/-- Halbeisen 12.D.ramsey_number. The Ramsey number `R^q_r(p)`: the least Ramsey bound for `q`, `r`, `p`. The
book takes `q, r, p` positive with `q ≤ p`, where the least bound exists by the Finite Ramsey Theorem;
otherwise the value can be the junk value `0` (of `sInf ∅`, or because `0` is a bound when `p = 0` or
`r = 0`). new. -/
noncomputable def ramseyNumber (q r p : ℕ) : ℕ :=
  sInf {m : ℕ | IsRamseyBound q r p m}

/-- Halbeisen 12.D.ramsey_number (basic API). If a Ramsey bound exists, then `R^q_r(p)` is one. new. -/
theorem isRamseyBound_ramseyNumber {q r p : ℕ} (h : ∃ m, IsRamseyBound q r p m) :
    IsRamseyBound q r p (ramseyNumber q r p) :=
  Nat.sInf_mem (s := {m : ℕ | IsRamseyBound q r p m}) h

/-- Halbeisen 12.D.ramsey_number (basic API). Every Ramsey bound is at least `R^q_r(p)`. new. -/
theorem ramseyNumber_le {q r p m : ℕ} (h : IsRamseyBound q r p m) :
    ramseyNumber q r p ≤ m :=
  Nat.sInf_le h

/-! ### Partitions -/

/-- Halbeisen 12.D.partition. A family `P` of sets is a partition when it contains no empty block and distinct
blocks are disjoint. The union of the blocks is not required here (see `IsPartitionOf`). new; dropped: the
covering condition `⋃ P = S` of the book's partition of `S`. -/
def IsPartition {α : Type u} (P : Set (Set α)) : Prop :=
  ∅ ∉ P ∧ ∀ p ∈ P, ∀ q ∈ P, p ≠ q → Disjoint p q

/-- Halbeisen 12.D.partition. A family `P` is a partition of the set `S` when it is a partition whose blocks
cover `S`. variant: for `S = Set.univ` this is Mathlib's `Setoid.IsPartition`, see
`isPartitionOf_univ_iff_setoid`. -/
def IsPartitionOf {α : Type u} (S : Set α) (P : Set (Set α)) : Prop :=
  IsPartition P ∧ ⋃₀ P = S

/-- Halbeisen 12.D.partition (the domain). The domain `Dom(P) = ⋃ P` of a family of blocks. new. -/
def partitionDom {α : Type u} (P : Set (Set α)) : Set α :=
  ⋃₀ P

/-- Halbeisen 12.D.partition (bridge to Mathlib). A family of sets is a partition of the whole type exactly when
Mathlib's `Setoid.IsPartition` holds of it. variant. -/
theorem isPartitionOf_univ_iff_setoid {α : Type u} (P : Set (Set α)) :
    IsPartitionOf Set.univ P ↔ Setoid.IsPartition P := by
  constructor
  · rintro ⟨⟨hne, hdisj⟩, hU⟩
    refine ⟨hne, fun a => ?_⟩
    have ha : a ∈ ⋃₀ P := hU ▸ Set.mem_univ a
    obtain ⟨b, hb, hab⟩ := Set.mem_sUnion.mp ha
    refine ⟨b, ⟨hb, hab⟩, fun c hc => ?_⟩
    by_contra hne'
    exact Set.disjoint_left.mp (hdisj c hc.1 b hb hne') hc.2 hab
  · rintro ⟨hne, huniq⟩
    refine ⟨⟨hne, fun p hp q hq hpq => ?_⟩, ?_⟩
    · rw [Set.disjoint_left]
      intro x hxp hxq
      obtain ⟨b, ⟨-, -⟩, hu⟩ := huniq x
      exact hpq ((hu p ⟨hp, hxp⟩).trans (hu q ⟨hq, hxq⟩).symm)
    · ext a
      obtain ⟨b, ⟨hb, hab⟩, -⟩ := huniq a
      simp only [Set.mem_sUnion, Set.mem_univ, iff_true]
      exact ⟨b, hb, hab⟩

/-- Halbeisen 12.D.infinite_partition. A partition is infinite when it has infinitely many blocks. new. -/
def IsInfinitePartition {α : Type u} (P : Set (Set α)) : Prop :=
  IsPartition P ∧ P.Infinite

/-- Halbeisen 12.D.infinite_partition. A partition is finite when it has finitely many blocks; for a set of
blocks this is the negation of `IsInfinitePartition` (`Set.not_infinite`). new. -/
def IsFinitePartition {α : Type u} (P : Set (Set α)) : Prop :=
  IsPartition P ∧ P.Finite

/-- Halbeisen 12.D.coarser. For partitions `P` and `Q` with the same domain, `P` is coarser than `Q` when
`P` and `Q` are partitions with that domain and each block of `P` is a union of blocks of `Q`. variant: for
partitions of the whole type this is Mathlib's `Setoid` order reversed (`isCoarser_iff_mkClasses_le`); the
bridge to `⊑` is `isCoarser_iff_isCoarserThan`. The book's "`Q` is finer than `P`" is `IsCoarser Q P`. -/
def IsCoarser {α : Type u} (P Q : Set (Set α)) : Prop :=
  IsPartition P ∧ IsPartition Q ∧ partitionDom P = partitionDom Q ∧
    ∀ p ∈ P, ∃ R ⊆ Q, p = ⋃₀ R

/-- Halbeisen 12.D.coarser_than. For partitions `P` and `Q`, `P ⊑ Q` (`P` is coarser than `Q` relative to
the domains) when, for each block `p ∈ P`, the trace `p ∩ Dom(Q)` is a union of traces `q ∩ Dom(P)`, where
`q` runs over some blocks of `Q`. new; dropped: the book defines `⊑` for partitions only, and the
predicate does not require `P` and `Q` to be partitions. -/
def IsCoarserThan {α : Type u} (P Q : Set (Set α)) : Prop :=
  ∀ p ∈ P, ∃ R ⊆ Q, p ∩ partitionDom Q = ⋃₀ ((fun q => q ∩ partitionDom P) '' R)

/-- Halbeisen 12.D.coarser_than (auxiliary). Intersecting the blocks of a subfamily with a set `D` that contains
the domain of the family does not change their union. new. -/
theorem sUnion_inter_image_eq {α : Type u} {Q R : Set (Set α)} {D : Set α}
    (hQD : partitionDom Q ⊆ D) (hR : R ⊆ Q) :
    ⋃₀ ((fun q => q ∩ D) '' R) = ⋃₀ R := by
  ext x
  constructor
  · rintro ⟨s, ⟨q, hq, rfl⟩, hx⟩
    exact ⟨q, hq, hx.1⟩
  · rintro ⟨q, hq, hx⟩
    exact ⟨q ∩ D, ⟨q, hq, rfl⟩, hx, hQD (Set.mem_sUnion_of_mem hx (hR hq))⟩

/-- Halbeisen 12.D.coarser (bridge). When `P` and `Q` are partitions with the same domain, `P` is coarser than
`Q` in the sense of `IsCoarser` exactly when `P ⊑ Q`. new (the bridge is proved here). -/
theorem isCoarser_iff_isCoarserThan {α : Type u} {P Q : Set (Set α)} :
    IsCoarser P Q ↔ IsPartition P ∧ IsPartition Q ∧ partitionDom P = partitionDom Q ∧
      IsCoarserThan P Q := by
  constructor
  · rintro ⟨hP, hQ, hdom, h⟩
    refine ⟨hP, hQ, hdom, fun p hp => ?_⟩
    obtain ⟨R, hRQ, hpR⟩ := h p hp
    refine ⟨R, hRQ, ?_⟩
    have hpD : p ⊆ partitionDom Q := by
      intro x hx
      rw [← hdom]
      exact Set.mem_sUnion_of_mem hx hp
    rw [Set.inter_eq_left.mpr hpD, sUnion_inter_image_eq (le_of_eq hdom.symm) hRQ]
    exact hpR
  · rintro ⟨hP, hQ, hdom, h⟩
    refine ⟨hP, hQ, hdom, fun p hp => ?_⟩
    obtain ⟨R, hRQ, h'⟩ := h p hp
    refine ⟨R, hRQ, ?_⟩
    have hpD : p ⊆ partitionDom Q := by
      intro x hx
      rw [← hdom]
      exact Set.mem_sUnion_of_mem hx hp
    rw [Set.inter_eq_left.mpr hpD, sUnion_inter_image_eq (le_of_eq hdom.symm) hRQ] at h'
    exact h'

/-- Halbeisen 12.D.coarser (bridge to Mathlib). For partitions `P` and `Q` of the whole type, `P` is coarser
than `Q` exactly when the equivalence relation of `Q` is below that of `P` in Mathlib's order on `Setoid`s
(where `≤` means finer). variant. -/
theorem isCoarser_iff_mkClasses_le {α : Type u} {P Q : Set (Set α)} (hP : Setoid.IsPartition P)
    (hQ : Setoid.IsPartition Q) :
    IsCoarser P Q ↔ Setoid.mkClasses Q hQ.2 ≤ Setoid.mkClasses P hP.2 := by
  have hP' := (isPartitionOf_univ_iff_setoid P).mpr hP
  have hQ' := (isPartitionOf_univ_iff_setoid Q).mpr hQ
  constructor
  · rintro ⟨-, -, -, h⟩ x y hxy p hp hxp
    obtain ⟨R, hRQ, rfl⟩ := h p hp
    obtain ⟨q, hqR, hxq⟩ := Set.mem_sUnion.mp hxp
    exact Set.mem_sUnion_of_mem (hxy q (hRQ hqR) hxq) hqR
  · intro h
    refine ⟨hP'.1, hQ'.1, by rw [partitionDom, partitionDom, hP'.2, hQ'.2], fun p hp => ?_⟩
    refine ⟨{q | q ∈ Q ∧ q ⊆ p}, fun q hq => hq.1, ?_⟩
    ext x
    constructor
    · intro hxp
      obtain ⟨q, ⟨hq, hxq⟩, huniq⟩ := hQ.2 x
      refine Set.mem_sUnion_of_mem hxq ⟨hq, fun y hyq => ?_⟩
      have hxy : Setoid.mkClasses Q hQ.2 x y := fun s hs hxs => by
        rw [huniq s ⟨hs, hxs⟩]
        exact hyq
      exact h hxy p hp hxp
    · rintro ⟨q, ⟨-, hqp⟩, hxq⟩
      exact hqp hxq

/-- Halbeisen 12.D.meet_join. `R` is the book's `P ⊓ Q`: the finest partition with domain
`Dom(P) ∪ Dom(Q)` that is coarser than both `P` and `Q`. Given that the book names this partition, the
predicate says that `R` has these properties, and that every other partition with the same domain that is
coarser than both is coarser than `R`. new; dropped: the existence and the uniqueness of `P ⊓ Q` are not
asserted by the predicate. -/
def IsPartitionMeet {α : Type u} (P Q R : Set (Set α)) : Prop :=
  IsPartition R ∧ partitionDom R = partitionDom P ∪ partitionDom Q ∧
    IsCoarserThan R P ∧ IsCoarserThan R Q ∧
    ∀ R', IsPartition R' → partitionDom R' = partitionDom P ∪ partitionDom Q →
      IsCoarserThan R' P → IsCoarserThan R' Q → IsCoarserThan R' R

/-- Halbeisen 12.D.meet_join. `R` is the book's `P ⊔ Q`: the coarsest partition with domain
`Dom(P) ∪ Dom(Q)` that is finer than both `P` and `Q`. As for `IsPartitionMeet`, the predicate states the
characterising properties; the existence and uniqueness of the object are not asserted. new; dropped: the
existence and the uniqueness of `P ⊔ Q`. -/
def IsPartitionJoin {α : Type u} (P Q R : Set (Set α)) : Prop :=
  IsPartition R ∧ partitionDom R = partitionDom P ∪ partitionDom Q ∧
    IsCoarserThan P R ∧ IsCoarserThan Q R ∧
    ∀ R', IsPartition R' → partitionDom R' = partitionDom P ∪ partitionDom Q →
      IsCoarserThan P R' → IsCoarserThan Q R' → IsCoarserThan R R'

/-- Halbeisen 12.D.preceq. For families of partitions `S` and `X`, `S ≼ X` when every block `s ∈ S` is the
trace on `Dom(S)` of some block `x ∈ X`. The book's relation `S ≼ T` is the same formula; its
hypothesis `Dom(S) ⊆ Dom(T)` is not built in. new; dropped: `Dom(S) ⊆ Dom(T)` for `S ≼ T`. -/
def PrecEqPartition {α : Type u} (S X : Set (Set α)) : Prop :=
  ∀ s ∈ S, ∃ x ∈ X, x ∩ partitionDom S = s

/-- Halbeisen 12.D.partition_spaces. The set `(ω)^ω` of infinite partitions of `ω`. new. -/
def omegaInfPartitions : Set (Set (Set ℕ)) :=
  {X | IsPartitionOf Set.univ X ∧ X.Infinite}

/-- Halbeisen 12.D.partition_spaces. The set `((ω))` of finite partitions `S` whose domain is a natural number
`n`, that is `Dom(S) = {0, …, n-1}`. new. -/
def omegaFinPartitions : Set (Set (Set ℕ)) :=
  {S | IsPartition S ∧ ∃ n : ℕ, partitionDom S = Set.Iio n}

/-- Halbeisen 12.D.dual_ellentuck_neighbourhood (the standing assumptions). The pair `(S, X)` with `S ∈ ((ω))`,
`X ∈ (ω)^ω` and `S ⊑ X`, the standing assumptions of the dual Ellentuck neighbourhood. new. -/
def IsDualEllentuckPair (S X : Set (Set ℕ)) : Prop :=
  S ∈ omegaFinPartitions ∧ X ∈ omegaInfPartitions ∧ IsCoarserThan S X

/-- Halbeisen 12.D.dual_ellentuck_neighbourhood. The dual Ellentuck neighbourhood `(S, X)^ω`: the infinite
partitions `Y` of `ω` with `S ≼ Y ⊑ X`. The book takes `S ∈ ((ω))`, `X ∈ (ω)^ω` and `S ⊑ X`, which
`IsDualEllentuckPair` records. new; dropped: those standing assumptions. -/
def dualEllentuckNbhd (S X : Set (Set ℕ)) : Set (Set (Set ℕ)) :=
  {Y | Y ∈ omegaInfPartitions ∧ PrecEqPartition S Y ∧ IsCoarserThan Y X}

/-- Halbeisen 12.D.dual_ellentuck_topology (carrier). The space `(ω)^ω` as a type synonym, so that its
topology is an instance on this type only. new. -/
def DualEllentuckSpace : Type :=
  {X : Set (Set ℕ) // X ∈ omegaInfPartitions}

/-- Halbeisen 12.D.dual_ellentuck_topology (typed map). The infinite partition `X` as a point of
`DualEllentuckSpace`. new. -/
def toDualEllentuck (X : Set (Set ℕ)) (hX : X ∈ omegaInfPartitions) : DualEllentuckSpace :=
  ⟨X, hX⟩

/-- Halbeisen 12.D.dual_ellentuck_topology (the subset given by a dual Ellentuck neighbourhood). The points
`Y` of `DualEllentuckSpace` lying in `(S, X)^ω`. new. -/
def dualEllentuckSet (S X : Set (Set ℕ)) : Set DualEllentuckSpace :=
  {Y | Y.1 ∈ dualEllentuckNbhd S X}

/-- Halbeisen 12.D.dual_ellentuck_topology. The dual Ellentuck topology on `(ω)^ω` is the topology generated by
the dual Ellentuck neighbourhoods `(S, X)^ω` for standing pairs `S ⊑ X`. new. -/
instance : TopologicalSpace DualEllentuckSpace :=
  TopologicalSpace.generateFrom {U | ∃ S X, IsDualEllentuckPair S X ∧ U = dualEllentuckSet S X}

/-- Halbeisen 12.D.dual_ellentuck_topology (basic API). Every dual Ellentuck neighbourhood is open in the dual
Ellentuck topology. new. -/
theorem isOpen_dualEllentuckSet {S X : Set (Set ℕ)} (h : IsDualEllentuckPair S X) :
    IsOpen (dualEllentuckSet S X) :=
  TopologicalSpace.isOpen_generateFrom_of_mem ⟨S, X, h, rfl⟩

/-- Halbeisen 12.D.min_partition. The set `Min(P)` is the collection of the smallest numbers of the blocks of
`P`, where `P` may partition any subset of `ω`. new; dropped: `P` need not be a partition (an empty member
would contribute the junk value `0 = sInf ∅`). -/
noncomputable def partitionMin (P : Set (Set ℕ)) : Set ℕ :=
  (fun p : Set ℕ => sInf p) '' P

/-! ### Free and complete families of partitions -/

/-- Halbeisen 12.D.free_family. A non-empty family `𝒞 ⊆ (ω)^ω` is free when every `X ∈ 𝒞` has a coarser
`Y ∈ 𝒞` such that for no `S ∈ ((ω))` is `S ⊓ X ⊑ Y`. new. -/
def IsFreePartitionFamily (C : Set (Set (Set ℕ))) : Prop :=
  C.Nonempty ∧ C ⊆ omegaInfPartitions ∧ ∀ X ∈ C, ∃ Y ∈ C, IsCoarserThan Y X ∧
    ∀ S ∈ omegaFinPartitions, ∀ Z, IsPartitionMeet S X Z → ¬ IsCoarserThan Z Y

/-- Halbeisen 12.D.closed_under_refinement_and_coarsening. Closure under refinement for a family
`𝒞 ⊆ (ω)^ω`: if `X ⊑ Y` and `X ∈ 𝒞`, with `Y` in `(ω)^ω`, then `Y ∈ 𝒞`. new. -/
def IsClosedUnderRefinement (C : Set (Set (Set ℕ))) : Prop :=
  C ⊆ omegaInfPartitions ∧ ∀ X ∈ C, ∀ Y ∈ omegaInfPartitions, IsCoarserThan X Y → Y ∈ C

/-- Halbeisen 12.D.closed_under_refinement_and_coarsening. A family `𝒞 ⊆ (ω)^ω` is closed under finite
coarsening when `S ∈ ((ω))` and `X ∈ 𝒞` imply `S ⊓ X ∈ 𝒞`, where `S ⊓ X` is any partition with the
property `IsPartitionMeet`. new. -/
def IsClosedUnderFiniteCoarsening (C : Set (Set (Set ℕ))) : Prop :=
  C ⊆ omegaInfPartitions ∧ ∀ S ∈ omegaFinPartitions, ∀ X ∈ C, ∀ Z, IsPartitionMeet S X Z → Z ∈ C

/-- Halbeisen 12.D.complete_family. A family `𝒞 ⊆ (ω)^ω` is complete when it is free and closed under
refinement and under finite coarsening. new. -/
def IsCompletePartitionFamily (C : Set (Set (Set ℕ))) : Prop :=
  IsFreePartitionFamily C ∧ IsClosedUnderRefinement C ∧ IsClosedUnderFiniteCoarsening C

/-! ### The star operation -/

/-- Halbeisen 12.D.s_star. For `S ∈ ((ω))`, `S^*` is the partition `S` together with the new block `{n}`, where
`n = Dom(S)` is the number with `Dom(S) = n`. The number is written as the cardinality of the domain,
`(partitionDom S).ncard`; the value is the book's `n` exactly when `S ∈ ((ω))`. new; dropped: the
restriction `S ∈ ((ω))` (for an infinite domain the cardinality is the junk value `0`). -/
noncomputable def partitionStar (S : Set (Set ℕ)) : Set (Set ℕ) :=
  insert {(partitionDom S).ncard} S

/-- Halbeisen 12.D.s_star (basic API). For `S ∈ ((ω))`, `|S^*| = |S| + 1`, because the new block `{n}` is not a
block of `S`: it contains `n`, which lies outside `Dom(S) = n`. new. -/
theorem encard_partitionStar {S : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions) :
    (partitionStar S).encard = S.encard + 1 := by
  obtain ⟨-, n, hdom⟩ := hS
  have hn : (partitionDom S).ncard = n := by
    rw [hdom]
    simp
  have hnot : ({n} : Set ℕ) ∉ S := by
    intro h
    have hmem : n ∈ partitionDom S := Set.mem_sUnion_of_mem (Set.mem_singleton n) h
    rw [hdom] at hmem
    exact lt_irrefl n hmem
  unfold partitionStar
  rw [hn, Set.encard_insert_of_notMem hnot]

/-! ### The partition game -/

/-- Halbeisen 12.D.partition_game (the moves). A move of the Maiden is a pair `(S, X)`: a finite partition `S`
of a natural number and an infinite partition `X` of `ω`, both of type `Set (Set ℕ)`. Death's moves are
partitions `Y : Set (Set ℕ)`. new. -/
abbrev PartitionGameMove : Type := Set (Set ℕ) × Set (Set ℕ)

/-- Halbeisen 12.D.partition_game (the Maiden's rule for round `n`). In round `0` her partition `S_0` lies in
`((ω))`, her `X_0` belongs to `𝒞`, and the pair `(S_0^*, X_0)` is a standing pair, so that it names a dual
Ellentuck neighbourhood. In round `n + 1` her finite partition again lies in `((ω))`, it extends `S_n^*` in
the sense of `≼`, it has one block more than `S_n`, its star is coarser (`⊑`) than Death's last move `Y_n`,
and her new infinite partition lies in `𝒞` and in the neighbourhood of that star and `Y_n`. The book leaves
`S_n ∈ ((ω))` implicit; the rule states it. new. -/
def partitionGameMaidenMoveLegal (C : Set (Set (Set ℕ))) (r : Run PartitionGameMove (Set (Set ℕ))) :
    ℕ → Prop
  | 0 => (r 0).1.1 ∈ omegaFinPartitions ∧ (r 0).1.2 ∈ C ∧
      IsDualEllentuckPair (partitionStar (r 0).1.1) (r 0).1.2
  | n + 1 => (r (n + 1)).1.1 ∈ omegaFinPartitions ∧
      PrecEqPartition (partitionStar (r n).1.1) (r (n + 1)).1.1 ∧
      (r (n + 1)).1.1.encard = (r n).1.1.encard + 1 ∧
      IsCoarserThan (partitionStar (r (n + 1)).1.1) (r n).2 ∧
      (r (n + 1)).1.2 ∈ dualEllentuckNbhd (partitionStar (r (n + 1)).1.1) (r n).2 ∧
      (r (n + 1)).1.2 ∈ C

/-- Halbeisen 12.D.partition_game (Death's rule for round `n`). Death's `n`-th move `Y_n` lies in the dual
Ellentuck neighbourhood `(S_n^*, X_n)^ω` and in `𝒞`. new. -/
def partitionGameDeathMoveLegal (C : Set (Set (Set ℕ))) (r : Run PartitionGameMove (Set (Set ℕ)))
    (n : ℕ) : Prop :=
  (r n).2 ∈ dualEllentuckNbhd (partitionStar (r n).1.1) (r n).1.2 ∧ (r n).2 ∈ C

/-- Halbeisen 12.D.partition_game (Death's rules). Death keeps to his rule in round `n` whenever the Maiden has
kept to hers in rounds `0, …, n`. Once the Maiden breaks a rule, Death's later moves are unconstrained, so a
Maiden strategy cannot win by leaving Death without a legal answer (it fails `partitionGameLegal` instead).
new. -/
def partitionGameDeathLegal (C : Set (Set (Set ℕ))) (r : Run PartitionGameMove (Set (Set ℕ))) : Prop :=
  ∀ n, (∀ m ≤ n, partitionGameMaidenMoveLegal C r m) → partitionGameDeathMoveLegal C r n

/-- Halbeisen 12.D.partition_game (all rules). A run keeps to all the rules of `𝒢_𝒞` when every move of the
Maiden and every move of Death is legal. new. -/
def partitionGameLegal (C : Set (Set (Set ℕ))) (r : Run PartitionGameMove (Set (Set ℕ))) : Prop :=
  ∀ n, partitionGameMaidenMoveLegal C r n ∧ partitionGameDeathMoveLegal C r n

/-- Halbeisen 12.D.partition_game (basic API). A run that keeps to all the rules keeps to Death's. new. -/
theorem partitionGameDeathLegal_of_legal {C : Set (Set (Set ℕ))}
    {r : Run PartitionGameMove (Set (Set ℕ))} (h : partitionGameLegal C r) :
    partitionGameDeathLegal C r :=
  fun n _ => (h n).2

/-- Halbeisen 12.D.partition_game (the winner). Death wins a run when the intersection of the dual Ellentuck
neighbourhoods `(S_n, X_n)^ω` over all `n`, intersected with `𝒞`, is non-empty; so the Maiden wins exactly
when it is empty, as in the book. new. -/
def partitionGameDeathWins (C : Set (Set (Set ℕ))) (r : Run PartitionGameMove (Set (Set ℕ))) : Prop :=
  ((⋂ n, dualEllentuckNbhd (r n).1.1 (r n).1.2) ∩ C).Nonempty

/-! ### Ramsey partition families, filters and ultrafilters -/

/-- Halbeisen 12.D.ramsey_partition_family. A complete family `𝒞 ⊆ (ω)^ω` is Ramsey (a Ramsey
partition-family) exactly when no Maiden strategy wins in the game `𝒢_𝒞`. new. -/
def IsRamseyPartitionFamily (C : Set (Set (Set ℕ))) : Prop :=
  IsCompletePartitionFamily C ∧
    ¬ ∃ σ : MaidenStrategy PartitionGameMove (Set (Set ℕ)),
      IsWinningStrategy (partitionGameDeathLegal C) (partitionGameLegal C) (partitionGameDeathWins C) σ

/-- Halbeisen 12.D.partition_filter. A family `𝓕 ⊆ (ω)^ω` qualifies as a partition-filter when it is stable
under refinement and under finite coarsening, and contains `X ⊓ Y` for all `X, Y ∈ 𝓕`. new. -/
def IsPartitionFilter (F : Set (Set (Set ℕ))) : Prop :=
  IsClosedUnderRefinement F ∧ IsClosedUnderFiniteCoarsening F ∧
    ∀ X ∈ F, ∀ Y ∈ F, ∀ Z, IsPartitionMeet X Y Z → Z ∈ F

/-- Halbeisen 12.D.partition_ultrafilter. A partition-filter is a partition-ultrafilter when it is not properly
contained in any partition-filter. new. -/
def IsPartitionUltrafilter (U : Set (Set (Set ℕ))) : Prop :=
  IsPartitionFilter U ∧ ∀ F, IsPartitionFilter F → ¬ (U ⊂ F)

/-- Halbeisen 12.D.ramsey_partition_ultrafilter. A partition-ultrafilter `𝓤^*` is Ramsey exactly when no
Maiden strategy wins in the game `𝒢_{𝓤^*}`. new. -/
def IsRamseyPartitionUltrafilter (U : Set (Set (Set ℕ))) : Prop :=
  IsPartitionUltrafilter U ∧
    ¬ ∃ σ : MaidenStrategy PartitionGameMove (Set (Set ℕ)),
      IsWinningStrategy (partitionGameDeathLegal U) (partitionGameLegal U) (partitionGameDeathWins U) σ

/-! ### The blocks `(ω)^n`, `(X)^n`, `(ω)^(n)` and `(X)^(n)` -/

/-- Halbeisen 12.D.omega_n_blocks. The set `(ω)^n` of partitions of `ω` with exactly `n` blocks. The book writes
this as `{X ∈ (ω)^ω : |X| = n}`; the reading here takes all partitions of `ω`, since an `n`-block partition
for a natural number `n` need not be infinite and the book's own remark about `(ω)^n` concerns such
partitions. new; flagged in the concerns. -/
def omegaNBlocks (n : ℕ) : Set (Set (Set ℕ)) :=
  {X | IsPartitionOf Set.univ X ∧ X.encard = (n : ℕ∞)}

/-- Halbeisen 12.D.x_n_blocks. For a partition `X`, the set `(X)^n` of the `n`-block partitions `Y` of `ω`
with `Y ⊑ X`. new; dropped: the book's standing assumption `X ∈ (ω)^ω`. -/
def xNBlocks (X : Set (Set ℕ)) (n : ℕ) : Set (Set (Set ℕ)) :=
  {Y | Y ∈ omegaNBlocks n ∧ IsCoarserThan Y X}

/-- Halbeisen 12.D.omega_n_finite_blocks. The set `(ω)^(n)` of finite partitions `S ∈ ((ω))` with
`|S| = n`. new. -/
def omegaFiniteNBlocks (n : ℕ) : Set (Set (Set ℕ)) :=
  {S | S ∈ omegaFinPartitions ∧ S.encard = (n : ℕ∞)}

/-- Halbeisen 12.D.omega_n_finite_blocks. For `X ∈ (ω)^ω`, the set `(X)^(n)` of `S ∈ (ω)^(n)` with
`S ⊑ X`. new; dropped: the standing assumption `X ∈ (ω)^ω`. -/
def xFiniteNBlocks (X : Set (Set ℕ)) (n : ℕ) : Set (Set (Set ℕ)) :=
  {S | S ∈ omegaFiniteNBlocks n ∧ IsCoarserThan S X}

end Halbeisen

end Part1

section Part2

/-!
## Halbeisen glossary, Chapter 12, part 2: segmented partitions, trees, matrices and shattering

This file gives the second part of the glossary of Chapter 12. It defines the segmented partitions of
`ω` and the partitions `P_x` and `Q_s` built from sets and finite sets of positive numbers, the
families `⟨ω⟩^ω` and `⟨ω⟩^(n)`, the star-neighbourhoods `⟨P⟩^(n)*`, `(S, X)^(n)*`, `(X)^(n)*`,
`(S, T)^m` and `(U, Z)^(<ω)*`, the `𝒞`-density of a set of finite partitions, the trees of finite
sequences with their levels, leaves, perfect and finitely branching trees, the supporting and
dominating relations, the `(h, k)`-dense sets and matrices of Halpern and Läuchli, partition
regular matrices, Ramseyan ultrafilters, almost orthogonal and compatible partitions, maximal almost
orthogonal families, shattering, and the dual shattering number. The first part of the glossary
defines the partitions themselves, the dual Ellentuck space and the partition game.

Conventions fixed by the chapter's opening paragraphs and section openings:

* `ω̇` is `omegaDot`, the set of positive natural numbers. A number used as a set is `Finset.range n`
  or `Set.Iio n`, as in part 1.
* A finite sequence is a `List`. For sequences, `s ⊆ t` is the initial-segment relation
  `List.IsPrefix s t` (`s <+: t`), `dom(s)` is `s.length`, and the restriction `s|k` is `s.take k`.
  `seq(2)` is `seqTwo`, the lists over `Fin 2`; `^{<ω}ω` is the lists over `ℕ`.
* A tree is a set of lists closed under restriction (`IsTree`). A product of sets of lists is a set of
  tuples indexed by `Fin d` (`productOfTrees`).
* Partitions of `ω` are sets of sets of naturals, as in part 1: `⟨ω⟩^ω` is `segmentedPartitions`
  (segmented partitions of `ω`), `⟨ω⟩^(n)` is `segmentedFiniteBlocks n`, and `P_x`, `Q_s` are
  `segmentPartition x` and `segmentFinitePartition s`. Every `⟨ω⟩^(n)` member has the form `Q_s`.
* The arrow `⊑` and `≼` are part 1's `IsCoarserThan` and `PrecEqPartition`; `S^*` is `partitionStar`.
* The book's "`A` supports (dominates) `B`" is split into `SupportsSeqs A B` and `DominatesSeqs A B`.
  "`B` is dominated by `D`" is `DominatesSeqs D B`.
* Almost orthogonality and compatibility of two partitions of `ω` are defined through the meet
  `IsPartitionMeet` of part 1. The book's dichotomy presupposes that the meet exists; the predicates
  below assert its existence, see the dropped-conditions file.
* Partition regularity is stated for solution vectors with positive entries. Without this the zero
  vector would be a monochromatic solution for every matrix, so this is a degenerate-case convention.
* `(N)^n`, the `n`-block partitions of a number `N` used by the Graham–Rothschild result, is
  `finNBlocks N n`, and the `n`-block coarsenings of a partition `H` form `nBlockCoarsenings H n`.
* The notions that drop a book condition are listed in the dropped file (`ch12.part2.dropped.json`)
  and in the entries.
-/

namespace Halbeisen

open Set
open scoped Cardinal

universe u

/-! ### Segmented partitions -/

/-- Halbeisen 12.D.segmented_partition. A family of sets of naturals is segmented when, for any two
distinct blocks, one of them has a largest element that lies strictly below a least element of the
other block. new; dropped: the book applies the word to partitions of subsets of `ω` only, and the predicate does
not require `P` to be a partition (`segmentedPartitions` adds it). -/
def IsSegmentedPartition (P : Set (Set ℕ)) : Prop :=
  ∀ p ∈ P, ∀ q ∈ P, p ≠ q →
    (∃ a, IsGreatest p a ∧ ∃ b, IsLeast q b ∧ a < b) ∨ (∃ a, IsGreatest q a ∧ ∃ b, IsLeast p b ∧ a < b)

/-- Halbeisen 12.D.segmented_partition. The set `⟨ω⟩^ω` of segmented partitions of `ω`. new. -/
def segmentedPartitions : Set (Set (Set ℕ)) :=
  {P | IsPartitionOf Set.univ P ∧ IsSegmentedPartition P}

/-- Halbeisen 12.D.omega_dot. The set `ω̇` of positive natural numbers, that is `ω` without `0`. new. -/
def omegaDot : Set ℕ :=
  {n : ℕ | n ≠ 0}

/-- Halbeisen 12.D.p_x (helper). The sequence `k_0 = 0` and `k_{i+1}`, the `i`-th element of `x` in
increasing order counting from zero, for a set `x` of naturals. new. -/
noncomputable def segmentK (x : Set ℕ) (i : ℕ) : ℕ :=
  if i = 0 then 0 else Nat.nth (fun n => n ∈ x) (i - 1)

/-- Halbeisen 12.D.p_x (helper). The family of intervals `[k_i, k_{i+1})` for the indices `i` in a set
`N` of naturals, where `k` is `segmentK x`. new. -/
noncomputable def segmentBlocks (x N : Set ℕ) : Set (Set ℕ) :=
  (fun i => Set.Ico (segmentK x i) (segmentK x (i + 1))) '' N

/-- Halbeisen 12.D.p_x. For a set `x` of positive numbers, the family `P_x = {[k_i, k_{i+1}) : i ∈ ω}`
with `k_0 = 0`. new; dropped: the standing assumption `x ∈ [ω̇]^ω` (for other sets the value is a
family that need not be a partition). -/
noncomputable def segmentPartition (x : Set ℕ) : Set (Set ℕ) :=
  segmentBlocks x Set.univ

/-- Halbeisen 12.D.q_s. For a finite set `s` of naturals, the family `Q_s = {[k_i, k_{i+1}) : i ∈ n}`
where `n = |s|` and `k_0 = 0`, so that `k_1 < … < k_n` enumerate `s`. new; dropped: the standing
assumptions `s ⊆ ω̇` (and that `s` is nonempty when its domain is used). -/
noncomputable def segmentFinitePartition (s : Finset ℕ) : Set (Set ℕ) :=
  segmentBlocks (s : Set ℕ) (Set.Iio s.card)

/-- Halbeisen 12.D.angle_notation. The family `⟨ω⟩^(n) = {Q_s : s ∈ [ω̇]^n}`. new. -/
def segmentedFiniteBlocks (n : ℕ) : Set (Set (Set ℕ)) :=
  {Q | ∃ s : Finset ℕ, (s : Set ℕ) ⊆ omegaDot ∧ s.card = n ∧ Q = segmentFinitePartition s}

/-- Halbeisen 12.D.angle_notation. For `P ∈ ⟨ω⟩^ω`, the family `⟨P⟩^(n)* = {Q ∈ ⟨ω⟩^(n) : Q^* ⊑ P}`. new; dropped:
the standing assumption `P ∈ ⟨ω⟩^ω`. -/
def segmentedStar (P : Set (Set ℕ)) (n : ℕ) : Set (Set (Set ℕ)) :=
  {Q | Q ∈ segmentedFiniteBlocks n ∧ IsCoarserThan (partitionStar Q) P}

/-! ### Star-neighbourhoods -/

/-- Halbeisen 12.D.s_x_n_star. Given a dual Ellentuck neighbourhood `(S, X)^ω` and a number `n`, put
`(S, X)^(n)* = {U ∈ (ω)^(n) : S ≼ U ∧ U^* ⊑ X}`. new; dropped: the requirement that `(S, X)` is a
standing pair, and the bound `|S| ≤ n` that the book imposes where it uses the family.
-/

def dualEllentuckStarNbhd (S X : Set (Set ℕ)) (n : ℕ) : Set (Set (Set ℕ)) :=
  {U | U ∈ omegaFiniteNBlocks n ∧ PrecEqPartition S U ∧ IsCoarserThan (partitionStar U) X}

/-- Halbeisen 12.D.x_n_star. For `n` and a partition `X ∈ (ω)^ω`, the set
`(X)^(n)* = {S ∈ (ω)^(n) : S^* ⊑ X}`. new; dropped: the assumption `X ∈ (ω)^ω`. -/
def xNStar (X : Set (Set ℕ)) (n : ℕ) : Set (Set (Set ℕ)) :=
  {S | S ∈ omegaFiniteNBlocks n ∧ IsCoarserThan (partitionStar S) X}

/-- Halbeisen 12.D.c_dense. A family `D` of partitions with `m` blocks is dense for a family `𝒞` inside
the neighbourhood `(S, X)^(m)*` when every `Y` of `(S, X)^ω` lying in `𝒞` has some member of `(S, Y)^(m)*`
belonging to `D`. new; dropped: the positivity of `m`, the inclusion `D ⊆ (ω)^(m)` and the
standing pair `(S, X)`.
-/

def IsCDense (C : Set (Set (Set ℕ))) (S X : Set (Set ℕ)) (m : ℕ) (D : Set (Set (Set ℕ))) : Prop :=
  ∀ Y ∈ dualEllentuckNbhd S X ∩ C, (dualEllentuckStarNbhd S Y m ∩ D).Nonempty

/-- Halbeisen 12.D.s_t_m. For `S, T ∈ ((ω))` and a number `m`, the set `(S, T)^m` of finite partitions
`U ∈ ((ω))` with `Dom(U) = Dom(T)`, `S ≼ U ⊑ T` and `|U| = m`. new; dropped: the standing assumptions
`S ≼ T`, `|S| ≤ m` and `S, T ∈ ((ω))`. -/
def finiteBlockSet (S T : Set (Set ℕ)) (m : ℕ) : Set (Set (Set ℕ)) :=
  {U | U ∈ omegaFinPartitions ∧ partitionDom U = partitionDom T ∧ PrecEqPartition S U ∧
    IsCoarserThan U T ∧ U.encard = (m : ℕ∞)}

/-- Halbeisen 12.D.u_z_lt_omega_star. For a dual Ellentuck neighbourhood `(U, Z)^ω`, the set
`(U, Z)^(<ω)* = ⋃_{k ∈ ω} (U, Z)^(k)*`. new; dropped: the standing pair `(U, Z)`. -/
def dualEllentuckStarNbhdLt (U Z : Set (Set ℕ)) : Set (Set (Set ℕ)) :=
  ⋃ k : ℕ, dualEllentuckStarNbhd U Z k

/-! ### Trees -/

/-- Halbeisen 12.D.tree. A set `T` of finite sequences is a tree when, for each `s ∈ T` and each
`k` in the domain of `s`, the restriction `s|k` lies in `T`. The book states this for `T ⊆ seq(2)`;
the same notion is used for `^{<ω}ω` and for any type of entries. variant: Mathlib's
`Descriptive.tree` is the same property, with the bridge `isTree_iff_append`. -/
def IsTree {α : Type u} (T : Set (List α)) : Prop :=
  ∀ s ∈ T, ∀ k < s.length, s.take k ∈ T

/-- Halbeisen 12.D.tree. The set `seq(2)` of all finite sequences of zeros and ones. new. -/
def seqTwo : Set (List (Fin 2)) :=
  Set.univ

/-- Halbeisen 12.D.tree (basic API). The set `seq(2)` is a tree. new. -/
theorem isTree_seqTwo : IsTree seqTwo := by
  intro s _ k _
  simp [seqTwo]

/-- Halbeisen 12.D.tree (bridge to Mathlib). A set of finite sequences is a tree exactly when every
sequence `x ++ [a]` in it has its initial part `x` in it; this is the defining property of Mathlib's
`Descriptive.tree`. variant. -/
theorem isTree_iff_append {α : Type u} (T : Set (List α)) :
    IsTree T ↔ ∀ x a, x ++ [a] ∈ T → x ∈ T := by
  constructor
  · intro hT x a h
    have h' := hT (x ++ [a]) h x.length (by simp)
    simpa using h'
  · intro h
    have key : ∀ s : List α, s ∈ T → ∀ k, s.take k ∈ T := by
      intro s
      induction s using List.reverseRecOn with
      | nil =>
        intro hs k
        simpa using hs
      | append_singleton x a ih =>
        intro hs k
        have hx : x ∈ T := h x a hs
        by_cases hk : k ≤ x.length
        · rw [List.take_append_of_le_length hk]
          exact ih hx k
        · rw [List.take_of_length_le (by simp; omega)]
          exact hs
    intro s hs k _
    exact key s hs k

/-- Halbeisen 12.D.tree (bridge to Mathlib). A set of finite sequences is a tree exactly when it is a member of
Mathlib's complete sublattice `Descriptive.tree α` of trees. variant. -/
theorem isTree_iff_mem_tree {α : Type u} (T : Set (List α)) :
    IsTree T ↔ T ∈ Descriptive.tree α := by
  rw [isTree_iff_append]
  exact ⟨fun h x a hx => h x a hx, fun h x a hx => h hx⟩

/-- Halbeisen 12.D.tree_level. For a tree `T` and a number `l`, the level `T(l) = {s ∈ T : dom(s) = l}`.
new; dropped: the standing assumption that `T` is a tree. -/
def treeLevel {α : Type u} (T : Set (List α)) (l : ℕ) : Set (List α) :=
  {s | s ∈ T ∧ s.length = l}

/-- Halbeisen 12.D.product_tree_level (the product). For sets `T_0, …, T_{d-1}` of finite sequences, the
set of `d`-tuples whose `i`-th entry lies in `T_i`, that is the product `T_0 × … × T_{d-1}`. new.
-/

def productOfTrees {α : Type u} {d : ℕ} (T : Fin d → Set (List α)) : Set (Fin d → List α) :=
  Set.pi Set.univ T

/-- Halbeisen 12.D.product_tree_level. For a finite product `𝒯` of sets of sequences and a number `l`,
let `𝒯(l)` consist of the tuples of `𝒯` all of whose entries have length `l`; in symbols
`𝒯 ∩ (T_0(l) × … × T_{d-1}(l))`. new; dropped: the standing assumption that each `T_i` is a tree.
-/

def productTreeLevel {α : Type u} {d : ℕ} (T : Fin d → Set (List α)) (l : ℕ) :
    Set (Fin d → List α) :=
  productOfTrees T ∩ Set.pi Set.univ (fun i => treeLevel (T i) l)

/-- Halbeisen 12.D.perfect_tree. A tree `T ⊆ seq(2)` is perfect when, for each `s ∈ T`, there is a length
`n > dom(s)` and two distinct sequences `t_0, t_1 ∈ T` of length `n` whose restrictions to `dom(s)`
both equal `s`. The empty tree satisfies this vacuously; the book's perfect trees are non-empty where it
matters. new; dropped: the standing assumption that `T` is a tree. -/
def IsPerfectTree (T : Set (List (Fin 2))) : Prop :=
  ∀ s ∈ T, ∃ n : ℕ, s.length < n ∧ ∃ t₀ ∈ T, ∃ t₁ ∈ T, t₀.length = n ∧ t₁.length = n ∧ t₀ ≠ t₁ ∧
    t₀.take s.length = s ∧ t₁.take s.length = s

/-- Halbeisen 12.D.finitely_branching_tree. A set `T ⊆ ^{<ω}ω` is a finitely branching tree when it is a
tree and, for each `s ∈ T`, only finitely many members of `T` extend `s` by one further entry. new. -/
def IsFinitelyBranchingTree (T : Set (List ℕ)) : Prop :=
  IsTree T ∧ ∀ s ∈ T, {t | t ∈ T ∧ List.IsPrefix s t ∧ t.length = s.length + 1}.Finite

/-- Halbeisen 12.D.leaf. An element `s` of a tree `T` is a leaf when no member of `T` properly extends
`s`. new; dropped: the standing assumption that `T` is a tree. -/
def IsLeaf {α : Type u} (T : Set (List α)) (s : List α) : Prop :=
  s ∈ T ∧ ∀ t ∈ T, ¬ (List.IsPrefix s t ∧ s ≠ t)

/-- Halbeisen 12.D.supports. For sets `A` and `B` of finite sequences, `A` supports `B` when every `t ∈ B`
has an initial segment in `A`. new. -/
def SupportsSeqs {α : Type u} (A B : Set (List α)) : Prop :=
  ∀ t ∈ B, ∃ s ∈ A, List.IsPrefix s t

/-- Halbeisen 12.D.supports. For sets `A` and `B` of finite sequences, `A` dominates `B` when every
`t ∈ B` is an initial segment of some member of `A`. new. -/
def DominatesSeqs {α : Type u} (A B : Set (List α)) : Prop :=
  ∀ t ∈ B, ∃ s ∈ A, List.IsPrefix t s

/-- Halbeisen 12.D.hk_dense. A set `D` of finite sequences is `(h, k)`-dense in `T` when there is
`s ∈ T` of length `h` such that the members of `T` of length `h + k` that extend `s` are dominated by
`D`. new; dropped: the standing assumption that `D` is a subset of the tree `T`. -/
def IsHKDense {α : Type u} (T : Set (List α)) (h k : ℕ) (D : Set (List α)) : Prop :=
  ∃ s ∈ T, s.length = h ∧ DominatesSeqs D {t | t ∈ T ∧ List.IsPrefix s t ∧ t.length = h + k}

/-- Halbeisen 12.D.hk_matrix. For a product of trees `T_i` and sets `A_i`, the product `⨉ A_i` is an
`(h, k)`-matrix when each `A_i` is contained in `T_i` and is `(h, k)`-dense in `T_i`. new; dropped: the
standing assumption that each `T_i` is a tree. -/
def IsHKMatrix {α : Type u} {d : ℕ} (T A : Fin d → Set (List α)) (h k : ℕ) : Prop :=
  (∀ i, A i ⊆ T i) ∧ ∀ i, IsHKDense (T i) h k (A i)

/-! ### Partition regular matrices and Ramseyan ultrafilters -/

/-- Halbeisen 12.D.partition_regular_matrix. A matrix `A` with rational entries, in which each row has
finitely many non-zero entries, is partition regular when every finite colouring of the natural
numbers admits a monochromatic vector `x` with `A x = 0`. Here the entries of `x` are positive
natural numbers, and the matrix may be finite or infinite (`ι` indexes the rows, `κ` the columns).
new; dropped: none; the positivity of the entries is a degenerate-case convention. -/
def IsPartitionRegularMatrix {ι κ : Type*} (A : ι → κ → ℚ) : Prop :=
  (∀ i, {j | A i j ≠ 0}.Finite) ∧
    ∀ (r : ℕ) (π : ℕ → Fin r), ∃ x : κ → ℕ, (∀ j, 0 < x j) ∧ (∀ j j', π (x j) = π (x j')) ∧
      ∀ i, ∑ᶠ j, A i j * (x j : ℚ) = 0

/-- Halbeisen 12.D.ramseyan_ultrafilter. A partition-ultrafilter `𝒰^*` inside `(ω)^ω` is Ramseyan when, for
each number `n` and each colouring of the family `(ω)^(n)` with finitely many colours, some member `X` of
`𝒰^*` makes the family `(X)^(n)*` receive a single colour. new.
-/

def IsRamseyanUltrafilter (U : Set (Set (Set ℕ))) : Prop :=
  IsPartitionUltrafilter U ∧
    ∀ (n r : ℕ) (π : Set (Set ℕ) → Fin r), ∃ X ∈ U, ∃ c : Fin r, ∀ S ∈ xNStar X n, π S = c

/-! ### Almost orthogonal and compatible partitions, shattering -/

/-- Halbeisen 12.D.almost_orthogonal. Two partitions `X, Y ∈ (ω)^ω` are almost orthogonal, written
`X ⊥* Y`, when their meet exists and is not an infinite partition of `ω`. The book presupposes that the
meet `X ⊓ Y` exists (it does for partitions of `ω`, which is not proved here); the predicate asserts it. new;
dropped: the standing assumption `X, Y ∈ (ω)^ω`. -/
def IsAlmostOrthogonal (X Y : Set (Set ℕ)) : Prop :=
  ∃ Z, IsPartitionMeet X Y Z ∧ Z ∉ omegaInfPartitions

/-- Halbeisen 12.D.almost_orthogonal. Two partitions `X, Y ∈ (ω)^ω` are compatible when their meet exists
and is an infinite partition of `ω`. As for `IsAlmostOrthogonal`, the existence of the meet is asserted, so
that the book's "not almost orthogonal" is `IsCompatible` only once the meet is known to exist. new; dropped:
the standing assumption `X, Y ∈ (ω)^ω`. -/
def IsCompatible (X Y : Set (Set ℕ)) : Prop :=
  ∃ Z, IsPartitionMeet X Y Z ∧ Z ∈ omegaInfPartitions

/-- Halbeisen 12.D.maximal_almost_orthogonal. A family of partitions in `(ω)^ω` is pairwise almost
orthogonal when any two distinct members are almost orthogonal. new. -/
def IsPairwiseAlmostOrthogonal (A : Set (Set (Set ℕ))) : Prop :=
  ∀ X ∈ A, ∀ Y ∈ A, X ≠ Y → IsAlmostOrthogonal X Y

/-- Halbeisen 12.D.maximal_almost_orthogonal. A family `𝒜^*` of partitions is a maximal almost orthogonal
family (mao) when it is infinite, lies in `(ω)^ω`, is pairwise almost orthogonal, and no strictly larger
subfamily of `(ω)^ω` is pairwise almost orthogonal. The book presents mao families as the dual form of mad
families (Related Result 103), and mad families are infinite (`IsMADFamily`); the infiniteness condition
carries that convention over. Without it, a single partition compatible with every partition in `(ω)^ω`
(for instance the partition into singletons, which is finer than all of them) would form a mao family of
one member. new. -/
def IsMaximalAlmostOrthogonal (A : Set (Set (Set ℕ))) : Prop :=
  A.Infinite ∧ A ⊆ omegaInfPartitions ∧ IsPairwiseAlmostOrthogonal A ∧
    ∀ B : Set (Set (Set ℕ)), B ⊆ omegaInfPartitions → IsPairwiseAlmostOrthogonal B → A ⊆ B → B = A

/-- Halbeisen 12.D.shatters. A family `H` of mao families shatters a partition `X` when some member `𝒜`
of `H` contains two distinct partitions, each compatible with `X`. new; dropped: the standing
assumptions that `X ∈ (ω)^ω` and that the members of `H` are mao families. -/
def ShattersPartition (H : Set (Set (Set (Set ℕ)))) (X : Set (Set ℕ)) : Prop :=
  ∃ A ∈ H, ∃ Y ∈ A, ∃ Y' ∈ A, Y ≠ Y' ∧ IsCompatible X Y ∧ IsCompatible X Y'

/-- Halbeisen 12.D.shattering. A family of mao families is shattering when it shatters every partition in
`(ω)^ω`. new. -/
def IsDualShatteringFamily (H : Set (Set (Set (Set ℕ)))) : Prop :=
  (∀ A ∈ H, IsMaximalAlmostOrthogonal A) ∧ ∀ X ∈ omegaInfPartitions, ShattersPartition H X

/-- Halbeisen 12.D.dual_shattering_number. The dual shattering number `𝔥` is the least cardinality of a
shattering family. Mathlib's `sInf` gives the value `0` when no shattering family exists; the book's
minimum presupposes one, so statements about `𝔥` must supply that. new; dropped: the existence of a
shattering family. -/
noncomputable def dualShatteringNumber : Cardinal.{0} :=
  sInf {κ | ∃ H : Set (Set (Set (Set ℕ))), IsDualShatteringFamily H ∧ #H = κ}

/-- Halbeisen 12.D.dual_shattering_number (basic API). Every shattering family has at least `𝔥` members.
new. -/
theorem dualShatteringNumber_le_mk {H : Set (Set (Set (Set ℕ)))} (hH : IsDualShatteringFamily H) :
    dualShatteringNumber ≤ #H := by
  unfold dualShatteringNumber
  exact csInf_le' ⟨H, hH, rfl⟩

/-! ### Partitions of a natural number with `n` blocks -/

/-- Halbeisen, Related Result 95 (glossary). The set `(N)^n` of partitions of the number `N`, that is of
`{0, …, N-1}`, into exactly `n` blocks. new. -/
def finNBlocks (N n : ℕ) : Set (Set (Set ℕ)) :=
  {X | IsPartitionOf (Set.Iio N) X ∧ X.encard = (n : ℕ∞)}

/-- Halbeisen, Related Result 95 (glossary). The `n`-block coarsenings of a partition `H`: the partitions with
the same domain as `H`, exactly `n` blocks, each block a union of blocks of `H`. new. -/
def nBlockCoarsenings (H : Set (Set ℕ)) (n : ℕ) : Set (Set (Set ℕ)) :=
  {Y | IsCoarser Y H ∧ Y.encard = (n : ℕ∞)}

/-! ### Basic facts about the partitions `P_x` -/

/-- Halbeisen 12.D.p_x (helper lemma). The index sequence starts with `0`. new. -/
private lemma segmentK_zero (x : Set ℕ) : segmentK x 0 = 0 := by
  simp [segmentK]

/-- Halbeisen 12.D.p_x (helper lemma). Each later index picks the next element of `x`. new. -/
private lemma segmentK_succ (x : Set ℕ) (i : ℕ) :
    segmentK x (i + 1) = Nat.nth (fun n => n ∈ x) i := by
  simp [segmentK]

/-- Halbeisen 12.D.p_x (helper lemma). For an infinite set of positive numbers, the index sequence is
strictly increasing. new. -/
private lemma segmentK_strictMono {x : Set ℕ} (hx : x ⊆ omegaDot) (hinf : x.Infinite) :
    StrictMono (segmentK x) := by
  have hn : (Set.ofPred (fun n => n ∈ x)).Infinite := hinf
  apply strictMono_nat_of_lt_succ
  intro i
  cases i with
  | zero =>
    simp only [segmentK_zero, segmentK_succ]
    have hmem : Nat.nth (fun n => n ∈ x) 0 ∈ x := Nat.nth_mem_of_infinite hn 0
    have hpos : Nat.nth (fun n => n ∈ x) 0 ≠ 0 := hx hmem
    exact Nat.pos_of_ne_zero hpos
  | succ i =>
    simp only [segmentK_succ]
    exact Nat.nth_strictMono hn (Nat.lt_succ_self i)

/-- Halbeisen 12.D.p_x (helper lemma). For an infinite set `x`, the index sequence is unbounded. new. -/
private lemma segmentK_unbounded {x : Set ℕ} (hinf : x.Infinite) (m : ℕ) :
    ∃ i, m < segmentK x i := by
  have hn : (Set.ofPred (fun n => n ∈ x)).Infinite := hinf
  refine ⟨m + 2, ?_⟩
  have h2 : segmentK x (m + 2) = Nat.nth (fun n => n ∈ x) (m + 1) := segmentK_succ x (m + 1)
  have h3 : m + 1 ≤ Nat.nth (fun n => n ∈ x) (m + 1) :=
    (Nat.nth_strictMono hn).id_le (m + 1)
  rw [h2]
  omega

/-- Halbeisen 12.D.p_x (helper lemma). The blocks of `P_x` are the intervals `[k_i, k_{i+1})`. new. -/
private lemma segmentPartition_eq (x : Set ℕ) :
    segmentPartition x = Set.range (fun i => Set.Ico (segmentK x i) (segmentK x (i + 1))) := by
  simp [segmentPartition, segmentBlocks, Set.image_univ]

/-- Halbeisen 12.D.p_x (basic API). For an infinite set `x` of positive numbers, `P_x` is a segmented
partition of `ω`, that is `P_x ∈ ⟨ω⟩^ω`. new. -/
theorem segmentPartition_mem_segmentedPartitions {x : Set ℕ} (hx : x ⊆ omegaDot)
    (hinf : x.Infinite) : segmentPartition x ∈ segmentedPartitions := by
  have hmono : StrictMono (segmentK x) := segmentK_strictMono hx hinf
  have hlt : ∀ i, segmentK x i < segmentK x (i + 1) := fun i => hmono (Nat.lt_succ_self i)
  -- the blocks are pairwise disjoint when their indices differ
  have hdisj : ∀ i j, i < j → Disjoint (Set.Ico (segmentK x i) (segmentK x (i + 1)))
      (Set.Ico (segmentK x j) (segmentK x (j + 1))) := by
    intro i j hij
    rw [Set.Ico_disjoint_Ico]
    have hm : segmentK x (i + 1) ≤ segmentK x j := hmono.monotone (Nat.succ_le_of_lt hij)
    exact le_trans (min_le_left _ _) (le_trans hm (le_max_right _ _))
  -- the blocks are segmented
  have hseg : ∀ i j, i < j →
      (∃ a, IsGreatest (Set.Ico (segmentK x i) (segmentK x (i + 1))) a ∧
        ∃ b, IsLeast (Set.Ico (segmentK x j) (segmentK x (j + 1))) b ∧ a < b) := by
    intro i j hij
    have hm : segmentK x (i + 1) ≤ segmentK x j := hmono.monotone (Nat.succ_le_of_lt hij)
    have hi := hlt i
    have hj := hlt j
    refine ⟨segmentK x (i + 1) - 1, ⟨?_, ?_⟩, segmentK x j, ⟨?_, ?_⟩, ?_⟩
    · simp only [Set.mem_Ico]
      omega
    · intro y hy
      simp only [Set.mem_Ico] at hy
      omega
    · simp only [Set.mem_Ico]
      omega
    · intro y hy
      simp only [Set.mem_Ico] at hy
      omega
    · have : segmentK x i ≤ segmentK x (i + 1) := le_of_lt hi
      omega
  have hpart : IsPartition (segmentPartition x) := by
    refine ⟨?_, ?_⟩
    · rw [segmentPartition_eq]
      rintro ⟨i, hi⟩
      have hmem : segmentK x i ∈ Set.Ico (segmentK x i) (segmentK x (i + 1)) :=
        ⟨le_refl _, hlt i⟩
      rw [show Set.Ico (segmentK x i) (segmentK x (i + 1)) = ∅ from hi] at hmem
      exact hmem
    · intro p hp q hq hpq
      rw [segmentPartition_eq] at hp hq
      obtain ⟨i, rfl⟩ := hp
      obtain ⟨j, rfl⟩ := hq
      have hij : i ≠ j := fun h => hpq (by rw [h])
      rcases Nat.lt_or_gt_of_ne hij with h | h
      · exact hdisj i j h
      · exact (hdisj j i h).symm
  have hcover : ⋃₀ segmentPartition x = Set.univ := by
    apply Set.eq_univ_of_forall
    intro n
    classical
    have hex : ∃ j, n < segmentK x j := segmentK_unbounded hinf n
    have hj : n < segmentK x (Nat.find hex) := Nat.find_spec hex
    have hj0 : Nat.find hex ≠ 0 := by
      intro h0
      rw [h0, segmentK_zero] at hj
      omega
    obtain ⟨i, hi⟩ : ∃ i, Nat.find hex = i + 1 := ⟨Nat.find hex - 1, by omega⟩
    have hnot : ¬ n < segmentK x i := Nat.find_min hex (by omega)
    rw [hi] at hj
    refine Set.mem_sUnion.mpr ⟨Set.Ico (segmentK x i) (segmentK x (i + 1)), ?_, ?_⟩
    · rw [segmentPartition_eq]
      exact ⟨i, rfl⟩
    · simp only [Set.mem_Ico]
      exact ⟨by omega, hj⟩
  have hsegPart : IsSegmentedPartition (segmentPartition x) := by
    intro p hp q hq hpq
    rw [segmentPartition_eq] at hp hq
    obtain ⟨i, rfl⟩ := hp
    obtain ⟨j, rfl⟩ := hq
    have hij : i ≠ j := fun h => hpq (by rw [h])
    rcases Nat.lt_or_gt_of_ne hij with h | h
    · exact Or.inl (hseg i j h)
    · exact Or.inr (hseg j i h)
  exact ⟨⟨hpart, hcover⟩, hsegPart⟩

end Halbeisen

end Part2
