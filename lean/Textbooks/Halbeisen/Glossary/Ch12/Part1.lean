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
# Halbeisen glossary, Chapter 12, part 1: partitions, the dual Ellentuck space and the partition game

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

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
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
