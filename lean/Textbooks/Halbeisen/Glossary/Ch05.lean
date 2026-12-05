/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib
import Halbeisen.Glossary.Basic
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen glossary, Chapter 5: cardinal relations in ZF only

This file gives the vocabulary of Chapter 5, which compares cardinals, ordinals and sequences with
the book's own notions. Conventions fixed by the chapter's opening paragraphs and section openings:

* Cardinal numbers are Mathlib's `Cardinal.{u}`; `|A|` is `Cardinal.mk A`. The book's `2^𝔪` is
  `2 ^ 𝔪` on cardinals, and `𝔠 = 2^ℵ₀` is `Cardinal.continuum`.
* A finite cardinal is one that contains a finite set; in Lean this is Chapter 3's notion
  `IsFiniteCardinal` (`∃ n, κ = n`, Basic), and an infinite cardinal is `IsInfiniteCardinal`
  (Chapter 3). The book's finite cardinal `n ∈ ω` is the natural number `n`.
* A cardinal is transfinite (Dedekind-infinite) when `ℵ₀ ≤ 𝔪`; a set is transfinite when its
  cardinality is. A cardinal or set that is not transfinite is D-finite. Every cardinal in Lean is
  well-orderable, so the transfinite and the infinite cardinals coincide here; the book's ZF
  distinction between them is carried by the deferred statements, not by these definitions.
* `ℵ(𝔪)` is the least aleph `ν` with `ν ≰ 𝔪` (Hartogs); it is `Order.succ 𝔪` for infinite `𝔪`
  and `ℵ₀` for finite `𝔪`. `ℵ₁ = ℵ(ℵ₀)` is `aleph_one`, equal to `Cardinal.aleph 1`; statements
  write `ℵ₁` as `Cardinal.aleph 1`, as Basic's `CH` does.
* `ω₁` is the least uncountable ordinal; `ω₁ = Ordinal.omega 1` after `Cardinal.ord_aleph`.
* Ordinals are `Ordinal.{u}`; for ordinals `β < α` is the order of Mathlib, and `β ≤ α` is
  `β < α ∨ β = α`. Ordinal subtraction is Mathlib's `α - β`, which is `0` when `α < β`; every use
  carries the book's hypothesis `β ≤ α`. An ordinal `α` used as a set is `Set.Iio α`.
* `[𝔪]² = |[A]²|` and `fin(𝔪) = |fin(A)|` are defined through an arbitrary representative `A`
  of the cardinal; `fin(A)` is the family of finite subsets, i.e. Lean's `Finset`s.
* `seq(𝔪)` and `seq^{1-1}(𝔪)` count finite lists (resp. lists without repetitions) over a set of
  that cardinality. `s ⌢ t` is list append `s ++ t`.
* `𝔪 ≤* 𝔫` (`CardStarLE`): there are sets `A` of cardinality `𝔪` and `B` of cardinality `𝔫` with
  `A = ∅` or a surjection from `B` onto `A`. With choice this is equivalent to `𝔪 ≤ 𝔫`
  (`cardStarLE_iff_le`); statements still use `CardStarLE` where the book writes `≤*`.
* `n*` is a natural number (`nStar n : ℕ`), the count of repetition-free lists over `Fin n`.
* `𝔸` is the set of algebraic real numbers, the reals that are roots of a nonzero integer
  polynomial; its complement in `ℝ` consists of the transcendental numbers.
* A partition of `ℝ` is a family of subsets of `ℝ` with union `ℝ` whose distinct members are
  disjoint. Its members may include `∅`, as in the book.
* Cantor normal form `cnf(α)` is Mathlib's `Ordinal.CNF ω α`: a list of pairs (exponent,
  coefficient), with exponents strictly decreasing and coefficients positive; `cnf₀(α)` is the first
  term, and is `0` for `α = 0` (the book takes `α > 0`).

Dropped conditions (recorded in the chapter's `dropped` file): D-finite and `≤*` are the book's
notions read with choice, where they coincide with finiteness and with `≤`; `cnf` and `cnfZero` are
total (the book takes `α > 0`), with `cnfZero 0 = 0`; ordinal subtraction is truncated.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

universe u v

/-! ### Transfinite and D-finite cardinals and sets -/

/-- Halbeisen 5.D.transfinite_cardinal. A cardinal `𝔪` is transfinite (Dedekind-infinite) when
`ℵ₀ ≤ 𝔪`. variant: the book's inequality is stated directly; bridged to Chapter 3's
`IsInfiniteCardinal` by `isTransfiniteCardinal_iff_isInfiniteCardinal`. -/
def IsTransfiniteCardinal (κ : Cardinal.{u}) : Prop :=
  Cardinal.aleph0 ≤ κ

/-- Halbeisen 5.D.transfinite_cardinal (bridge to Chapter 3). A cardinal is transfinite exactly
when it is infinite in the sense of Chapter 3. variant: bridged to `IsInfiniteCardinal`. -/
theorem isTransfiniteCardinal_iff_isInfiniteCardinal (κ : Cardinal.{u}) :
    IsTransfiniteCardinal κ ↔ IsInfiniteCardinal κ := by
  rw [isInfiniteCardinal_iff]
  rfl

/-- Halbeisen 5.D.transfinite_set. A set `A` is transfinite when its cardinality is transfinite.
variant: `IsTransfiniteCardinal (Cardinal.mk A)`. -/
def IsTransfiniteSet {α : Type u} (A : Set α) : Prop :=
  IsTransfiniteCardinal (Cardinal.mk A)

/-- Halbeisen 5.D.transfinite_set (bridge to Mathlib). A set is transfinite exactly when it is not
`Set.Finite`. variant: bridged via `Cardinal.lt_aleph0_iff_set_finite`. -/
theorem isTransfiniteSet_iff_not_finite {α : Type u} (A : Set α) :
    IsTransfiniteSet A ↔ ¬ A.Finite := by
  unfold IsTransfiniteSet IsTransfiniteCardinal
  rw [← Cardinal.lt_aleph0_iff_set_finite, not_lt]

/-- Halbeisen 5.D.d_finite. A cardinal is D-finite (Dedekind-finite) when it is not transfinite.
variant: the book's notion, with choice in force. Every set is well-orderable in Lean, so a
D-finite cardinal is below `ℵ₀`; the book's ZF notion, where D-finite sets need not be finite, is
not expressed here. Bridged by `isDFiniteCardinal_iff`. -/
def IsDFiniteCardinal (κ : Cardinal.{u}) : Prop :=
  ¬ IsTransfiniteCardinal κ

/-- Halbeisen 5.D.d_finite (bridge to Mathlib). A cardinal is D-finite exactly when it is below
`ℵ₀`. variant: bridged to `Cardinal.aleph0`. -/
theorem isDFiniteCardinal_iff (κ : Cardinal.{u}) :
    IsDFiniteCardinal κ ↔ κ < Cardinal.aleph0 := by
  unfold IsDFiniteCardinal IsTransfiniteCardinal
  rw [not_le]

/-- Halbeisen 5.D.d_finite. A set is D-finite when its cardinality is D-finite. variant:
`IsDFiniteCardinal (Cardinal.mk A)`; bridged to `Set.Finite` by `isDFiniteSet_iff`. -/
def IsDFiniteSet {α : Type u} (A : Set α) : Prop :=
  IsDFiniteCardinal (Cardinal.mk A)

/-- Halbeisen 5.D.d_finite (bridge to Mathlib). A set is D-finite exactly when it is finite in
Mathlib's sense. variant: bridged to `Set.Finite`; this is where the choice-based reading
identifies the two notions. -/
theorem isDFiniteSet_iff {α : Type u} (A : Set α) : IsDFiniteSet A ↔ A.Finite := by
  unfold IsDFiniteSet
  rw [isDFiniteCardinal_iff]
  exact Cardinal.lt_aleph0_iff_set_finite

/-! ### Hartogs alephs and ℵ₁ -/

/-- Halbeisen 5.D.hartogs_aleph. For a cardinal `𝔪`, `hartogsAleph 𝔪` is the least aleph `ν` with
`ν ≰ 𝔪`; the book obtains it from Hartogs' Theorem 3.21. new: Mathlib has no named Hartogs aleph
for cardinals. The value is the infimum of the alephs not below `𝔪`, which is attained by
`hartogsAleph_isAleph` and `hartogsAleph_not_le`. -/
noncomputable def hartogsAleph (κ : Cardinal.{u}) : Cardinal.{u} :=
  sInf {ν : Cardinal.{u} | IsAleph ν ∧ ¬ ν ≤ κ}

/-- Halbeisen 5.D.hartogs_aleph (non-emptiness). For every cardinal there is an aleph not below it:
`ℵ_{κ.ord + 1}` lies above `κ`, since `κ ≤ ℵ_{κ.ord}`. new. -/
theorem exists_isAleph_not_le (κ : Cardinal.{u}) :
    ∃ ν : Cardinal.{u}, IsAleph ν ∧ ¬ ν ≤ κ := by
  refine ⟨Cardinal.aleph (κ.ord + 1), ⟨κ.ord + 1, rfl⟩, not_le.2 ?_⟩
  exact lt_of_le_of_lt (Cardinal.le_aleph_ord κ) (Cardinal.aleph_lt_aleph.2 (lt_add_one _))

/-- Halbeisen 5.D.hartogs_aleph (non-emptiness). The set whose infimum defines `hartogsAleph 𝔪` is
non-empty, so the infimum is attained. new. -/
theorem nonempty_isAleph_not_le (κ : Cardinal.{u}) :
    Set.Nonempty {ν : Cardinal.{u} | IsAleph ν ∧ ¬ ν ≤ κ} :=
  exists_isAleph_not_le κ

/-- Halbeisen 5.D.hartogs_aleph (basic API). `hartogsAleph 𝔪` is an aleph. new. -/
theorem hartogsAleph_isAleph (κ : Cardinal.{u}) : IsAleph (hartogsAleph κ) :=
  (csInf_mem (nonempty_isAleph_not_le κ)).1

/-- Halbeisen 5.D.hartogs_aleph (basic API). `hartogsAleph 𝔪` is not below `𝔪`. new. -/
theorem hartogsAleph_not_le (κ : Cardinal.{u}) : ¬ hartogsAleph κ ≤ κ :=
  (csInf_mem (nonempty_isAleph_not_le κ)).2

/-- Halbeisen 5.D.hartogs_aleph (minimality). Every aleph not below `𝔪` is at least
`hartogsAleph 𝔪`. new. -/
theorem hartogsAleph_le_of_not_le (κ ν : Cardinal.{u}) (hν : IsAleph ν) (hνκ : ¬ ν ≤ κ) :
    hartogsAleph κ ≤ ν :=
  csInf_le' ⟨hν, hνκ⟩

/-- Halbeisen 5.D.hartogs_aleph (bridge to Mathlib). For an infinite cardinal `𝔪`, the Hartogs
aleph `ℵ(𝔪)` is the successor cardinal `Order.succ 𝔪`. new. -/
theorem hartogsAleph_eq_succ {κ : Cardinal.{u}} (hκ : Cardinal.aleph0 ≤ κ) :
    hartogsAleph κ = Order.succ κ := by
  apply le_antisymm
  · apply hartogsAleph_le_of_not_le
    · rw [isAleph_iff, isInfiniteCardinal_iff]
      exact hκ.trans (Order.le_succ κ)
    · exact not_le.2 (Order.lt_succ κ)
  · exact Order.succ_le_of_lt (lt_of_not_ge (hartogsAleph_not_le κ))

/-- Halbeisen 5.D.hartogs_aleph (bridge to Mathlib). For a finite cardinal `𝔪`, the Hartogs aleph
`ℵ(𝔪)` is `ℵ₀`. new. -/
theorem hartogsAleph_eq_aleph0 {κ : Cardinal.{u}} (hκ : κ < Cardinal.aleph0) :
    hartogsAleph κ = Cardinal.aleph0 := by
  apply le_antisymm
  · apply hartogsAleph_le_of_not_le
    · exact ⟨0, Cardinal.aleph_zero.symm⟩
    · exact not_le.2 hκ
  · have h := hartogsAleph_isAleph κ
    rw [isAleph_iff, isInfiniteCardinal_iff] at h
    exact h

/-- Halbeisen 5.D.aleph_one. The cardinal `ℵ₁ := ℵ(ℵ₀)` is the Hartogs aleph of `ℵ₀`, a
`Cardinal.{0}` (universe `0`, since it is built on `ω`). variant: its Mathlib counterpart is
`Cardinal.aleph 1`, see `aleph_one_eq`; statements write `ℵ₁` as `Cardinal.aleph 1`. -/
noncomputable def aleph_one : Cardinal.{0} :=
  hartogsAleph Cardinal.aleph0

/-- Halbeisen 5.D.aleph_one (bridge to Mathlib). The book's `ℵ₁` is Mathlib's `Cardinal.aleph 1`.
variant: bridged to `Cardinal.aleph 1`. -/
theorem aleph_one_eq : aleph_one = Cardinal.aleph 1 := by
  apply le_antisymm
  · apply hartogsAleph_le_of_not_le
    · exact ⟨1, rfl⟩
    · exact not_le.2 Cardinal.aleph0_lt_aleph_one
  · obtain ⟨o, ho⟩ := hartogsAleph_isAleph Cardinal.aleph0.{0}
    have hlt : Cardinal.aleph0.{0} < hartogsAleph Cardinal.aleph0.{0} :=
      lt_of_not_ge (hartogsAleph_not_le Cardinal.aleph0.{0})
    exact Cardinal.aleph_one_le_iff.2 hlt

/-! ### The Continuum Hypothesis -/

/-- Halbeisen 5.D.ch (bridge). The Continuum Hypothesis, Basic's `CH` (`ℵ₁ = 𝔠`), is the book's
`2^ℵ₀ = ℵ₁` with the book's `ℵ₁`. variant: bridged by `ch_iff_two_pow_aleph0`. -/
theorem ch_iff_two_pow_aleph0 : CH ↔ (2 : Cardinal.{0}) ^ Cardinal.aleph0 = aleph_one := by
  unfold CH
  rw [aleph_one_eq, Cardinal.two_power_aleph0]
  exact eq_comm

/-! ### The first uncountable ordinal -/

/-- Halbeisen 5.D.omega_one. An ordinal `α` is the least uncountable ordinal when `α` is not
countable while every `β < α` is countable. new: the book's characterisation, stated for
ordinals in universe `0`. -/
def IsLeastUncountableOrdinal (α : Ordinal.{0}) : Prop :=
  ¬ (Set.Iio α).Countable ∧ ∀ β < α, (Set.Iio β).Countable

/-- Halbeisen 5.D.omega_one. The ordinal `ω₁`, the least uncountable ordinal. variant: Mathlib's
initial ordinal `(Cardinal.aleph 1).ord`, which is `ω_ 1` by `Cardinal.ord_aleph`; bridged to the
least-uncountable predicate by `isLeastUncountableOrdinal_iff`. -/
noncomputable def omegaOne : Ordinal.{0} :=
  (Cardinal.aleph 1).ord

/-- Halbeisen 5.D.omega_one (basic API). The cardinality of `ω₁` is `ℵ₁`. variant: via
`Cardinal.card_ord`. -/
theorem card_omegaOne : omegaOne.card = Cardinal.aleph 1 :=
  Cardinal.card_ord _

/-- Halbeisen 5.D.omega_one (bridge). `ω₁` is not countable as a set of ordinals below itself,
since its cardinality is `ℵ₁`. variant: via `Cardinal.card_ord`. -/
theorem not_countable_Iio_omegaOne : ¬ (Set.Iio omegaOne).Countable := by
  intro h
  have h1 : Cardinal.mk (Set.Iio omegaOne) ≤ Cardinal.aleph0.{1} :=
    Cardinal.le_aleph0_iff_set_countable.2 h
  have h2 : omegaOne.card = Cardinal.aleph.{0} 1 := Cardinal.card_ord _
  rw [Ordinal.cardinalMk_Iio, h2] at h1
  have h3 : Cardinal.lift.{1} (Cardinal.aleph.{0} 1) ≤ Cardinal.lift.{1} Cardinal.aleph0.{0} := by
    rw [Cardinal.lift_aleph0]
    exact h1
  have h4 : Cardinal.aleph.{0} 1 ≤ Cardinal.aleph0.{0} := Cardinal.lift_le.1 h3
  exact absurd h4 (not_le.2 Cardinal.aleph0_lt_aleph_one.{0})

/-- Halbeisen 5.D.omega_one (bridge). The least uncountable ordinal is exactly `ω₁`. variant:
bridged to `omegaOne`. -/
theorem isLeastUncountableOrdinal_iff (α : Ordinal.{0}) :
    IsLeastUncountableOrdinal α ↔ α = omegaOne := by
  constructor
  · rintro ⟨hunc, hbelow⟩
    rcases lt_trichotomy α omegaOne with hlt | heq | hgt
    · have hlt' : α < Ordinal.omega 1 := by
        unfold omegaOne at hlt
        rwa [Cardinal.ord_aleph] at hlt
      exact absurd (Cardinal.countable_Iio_of_lt_omega_one hlt') hunc
    · exact heq
    · exact absurd (hbelow omegaOne hgt) not_countable_Iio_omegaOne
  · rintro rfl
    refine ⟨not_countable_Iio_omegaOne, fun β hβ => ?_⟩
    have hβ' : β < Ordinal.omega 1 := by
      unfold omegaOne at hβ
      rwa [Cardinal.ord_aleph] at hβ
    exact Cardinal.countable_Iio_of_lt_omega_one hβ'

/-! ### Partitions of the reals -/

/-- Halbeisen 5.D.partition. A partition of `ℝ` is a family `R` of subsets of `ℝ` whose union is
`ℝ` and whose distinct members are disjoint. new: the book's notion, which lets `∅` be a member
(Mathlib's `Setoid.IsPartition` does not). -/
def IsRealPartition (R : Set (Set ℝ)) : Prop :=
  ⋃₀ R = univ ∧ ∀ x ∈ R, ∀ y ∈ R, x ≠ y → Disjoint x y

/-- Halbeisen 5.D.partition (bridge to Mathlib). A family is a partition of `ℝ` in the book's sense
exactly when its non-empty members form a partition in Mathlib's sense (`Setoid.IsPartition`, which
forbids the empty block). variant: bridge to `Setoid.IsPartition`. -/
theorem isRealPartition_iff_isPartition_diff (R : Set (Set ℝ)) :
    IsRealPartition R ↔ Setoid.IsPartition (R \ {∅}) := by
  constructor
  · rintro ⟨hU, hD⟩
    refine ⟨fun h => h.2 rfl, fun a => ?_⟩
    have ha : a ∈ ⋃₀ R := hU ▸ mem_univ a
    obtain ⟨b, hbR, hab⟩ := mem_sUnion.1 ha
    refine ⟨b, ⟨⟨hbR, fun h => by simp [mem_singleton_iff.1 h] at hab⟩, hab⟩, ?_⟩
    rintro c ⟨⟨hcR, -⟩, hac⟩
    by_contra hcb
    exact Set.disjoint_left.1 (hD c hcR b hbR hcb) hac hab
  · rintro ⟨hE, hU⟩
    refine ⟨eq_univ_of_forall fun a => ?_, fun x hx y hy hxy => ?_⟩
    · obtain ⟨b, ⟨⟨hbR, -⟩, hab⟩, -⟩ := hU a
      exact mem_sUnion.2 ⟨b, hbR, hab⟩
    · refine Set.disjoint_left.2 fun a hax hay => hxy ?_
      have hx' : x ∈ R \ {∅} := ⟨hx, fun h => by simp [mem_singleton_iff.1 h] at hax⟩
      have hy' : y ∈ R \ {∅} := ⟨hy, fun h => by simp [mem_singleton_iff.1 h] at hay⟩
      obtain ⟨b, -, hb⟩ := hU a
      exact (hb x ⟨hx', hax⟩).trans (hb y ⟨hy', hay⟩).symm

/-! ### Algebraic and transcendental numbers -/

/-- Halbeisen 5.D.transcendental. The set `𝔸` of algebraic real numbers: the reals that are roots
of a nonzero polynomial with integer coefficients. new name; the Mathlib notion is `IsAlgebraic ℤ`. -/
def algebraicNumbers : Set ℝ :=
  {x | IsAlgebraic ℤ x}

/-- Halbeisen 5.D.transcendental (basic API). A real lies in `𝔸` exactly when it is algebraic over
`ℤ`. new. -/
theorem mem_algebraicNumbers_iff (x : ℝ) : x ∈ algebraicNumbers ↔ IsAlgebraic ℤ x :=
  Iff.rfl

/-- Halbeisen 5.D.transcendental. The transcendental numbers are the reals outside `𝔸`. mathlib:
Mathlib's `Transcendental ℤ x` is `¬ IsAlgebraic ℤ x`; bridged to `x ∉ algebraicNumbers` by
`transcendental_iff_not_mem_algebraicNumbers`. -/
theorem transcendental_iff_not_mem_algebraicNumbers (x : ℝ) :
    Transcendental ℤ x ↔ x ∉ algebraicNumbers :=
  Iff.rfl

/-! ### Cardinal relations `≤*` -/

/-- Halbeisen 5.D.star_leq. For sets `A` and `B`, `|A| ≤* |B|` holds when `A` has no members, or
some function sends `B` into `A` so that every member of `A` is hit. new: the set-level relation on
which the cardinal form rests. -/
def SetStarLE {α : Type u} {β : Type v} (A : Set α) (B : Set β) : Prop :=
  A = ∅ ∨ ∃ f : β → α, MapsTo f B A ∧ SurjOn f B A

/-- Halbeisen 5.D.star_leq. For cardinals `𝔪` and `𝔫`, `𝔪 ≤* 𝔫` says that there are sets `A` of
cardinality `𝔪` and `B` of cardinality `𝔫` with `|A| ≤* |B|`. new. -/
def CardStarLE (m n : Cardinal.{u}) : Prop :=
  ∃ (α β : Type u) (A : Set α) (B : Set β), Cardinal.mk A = m ∧ Cardinal.mk B = n ∧ SetStarLE A B

/-- Halbeisen 5.D.star_leq (bridge to Mathlib's order). Every cardinal inequality `𝔪 ≤ 𝔫` gives
`𝔪 ≤* 𝔫`: take the whole representatives and invert an injection. variant: from `Cardinal.le_def`. -/
theorem cardStarLE_of_le {m n : Cardinal.{u}} (h : m ≤ n) : CardStarLE m n := by
  refine ⟨m.out, n.out, univ, univ, ?_, ?_, ?_⟩
  · rw [Cardinal.mk_univ, Cardinal.mk_out]
  · rw [Cardinal.mk_univ, Cardinal.mk_out]
  · rcases isEmpty_or_nonempty m.out with hE | hN
    · left
      exact univ_eq_empty_iff.2 hE
    · right
      obtain ⟨g⟩ := (Cardinal.le_def m.out n.out).1 (by rw [Cardinal.mk_out, Cardinal.mk_out]; exact h)
      refine ⟨Function.invFun g, fun b _ => mem_univ _, ?_⟩
      intro a _
      exact ⟨g a, mem_univ _, Function.leftInverse_invFun g.injective a⟩

/-- Halbeisen 5.D.star_leq (bridge to Mathlib's order). With choice, `𝔪 ≤* 𝔫` is the same as
`𝔪 ≤ 𝔫`: a surjection from a set of size `𝔫` onto a set of size `𝔪` gives `𝔪 ≤ 𝔫`. The ZF
distinction between the two relations is therefore not expressed by `CardStarLE`. variant. -/
theorem cardStarLE_iff_le {m n : Cardinal.{u}} : CardStarLE m n ↔ m ≤ n := by
  refine ⟨?_, cardStarLE_of_le⟩
  rintro ⟨α, β, A, B, rfl, rfl, h | ⟨f, -, hf⟩⟩
  · subst h
    simp
  · exact (Cardinal.mk_le_mk_of_subset hf).trans Cardinal.mk_image_le

/-! ### Finite and pair cardinals -/

/-- Halbeisen 5.D.fin_cardinal_notation. For a cardinal `𝔪` (represented by any set `A`),
`fin(𝔪) := |fin(A)|`, the cardinality of the family of finite subsets of `A`, here `Finset`s.
new: a cardinal-valued operator, defined through a representative `κ.out`. -/
noncomputable def finCard (κ : Cardinal.{u}) : Cardinal.{u} :=
  Cardinal.mk (Finset κ.out)

/-- Halbeisen 5.D.fin_cardinal_notation (independence of the representative). For any set `A`,
`fin(|A|) = |Finset A|`. new. -/
theorem finCard_mk {α : Type u} : finCard (Cardinal.mk α) = Cardinal.mk (Finset α) := by
  obtain ⟨e⟩ := Cardinal.eq.1 (Cardinal.mk_out (Cardinal.mk α))
  exact Cardinal.mk_congr (Equiv.finsetCongr e)

/-- Halbeisen 5.D.fin_cardinal_notation (bridge to Basic). For a set `A ⊆ α`, `fin(|A|)` is the
cardinality of Basic's family `finSets A` of finite subsets of `A`. new. -/
theorem finCard_mk_set {α : Type u} (A : Set α) :
    finCard (Cardinal.mk A) = Cardinal.mk (finSets A) := by
  rw [finCard_mk]
  refine Cardinal.mk_congr ((Equiv.finsetSubtypeComm (· ∈ A)).trans (Equiv.subtypeEquivRight ?_))
  intro s
  simp [finSets, Set.subset_def]

/-- Halbeisen 5.D.fin_cardinal_notation. For a cardinal `𝔪`, `[𝔪]² := |[A]²|`, the cardinality of
the two-element subsets of `A`, here `Finset`s of size `2`. new. -/
noncomputable def pairCard (κ : Cardinal.{u}) : Cardinal.{u} :=
  Cardinal.mk (finSubsets (univ : Set κ.out) 2)

/-- Halbeisen 5.D.fin_cardinal_notation (independence of the representative). For any set `A`,
`[|A|]² = |[A]²|`. new. -/
theorem pairCard_mk {α : Type u} :
    pairCard (Cardinal.mk α) = Cardinal.mk (finSubsets (univ : Set α) 2) := by
  obtain ⟨e⟩ := Cardinal.eq.1 (Cardinal.mk_out (Cardinal.mk α))
  unfold pairCard
  refine Cardinal.mk_congr (Equiv.subtypeEquiv (Equiv.finsetCongr e) ?_)
  intro x
  simp [finSubsets, Finset.card_map]

/-! ### Sequences -/

/-- Halbeisen 5.D.seq_cardinal_functions. For a cardinal `𝔪` (represented by `κ.out`),
`seq(𝔪) := |seq(A)|`, the cardinality of the finite sequences (Lean lists) over `A`. new. -/
noncomputable def seqCard (κ : Cardinal.{u}) : Cardinal.{u} :=
  Cardinal.mk (List κ.out)

/-- Halbeisen 5.D.seq_cardinal_functions. For a cardinal `𝔪`, `seq^{1-1}(𝔪) := |seq^{1-1}(A)|`,
the cardinality of the finite sequences over `A` in which no term repeats (`List.Nodup`). new. -/
noncomputable def injSeqCard (κ : Cardinal.{u}) : Cardinal.{u} :=
  Cardinal.mk {l : List κ.out // l.Nodup}

/-- Halbeisen 5.D.seq_cardinal_functions (independence of the representative). For any set `A`,
`seq(|A|) = |seq(A)|`. new. -/
theorem seqCard_mk {α : Type u} : seqCard (Cardinal.mk α) = Cardinal.mk (List α) := by
  obtain ⟨e⟩ := Cardinal.eq.1 (Cardinal.mk_out (Cardinal.mk α))
  exact Cardinal.mk_congr (Equiv.listEquivOfEquiv e)

/-- Halbeisen 5.D.seq_cardinal_functions (independence of the representative). For any set `A`,
`seq^{1-1}(|A|) = |seq^{1-1}(A)|`. new. -/
theorem injSeqCard_mk {α : Type u} :
    injSeqCard (Cardinal.mk α) = Cardinal.mk {l : List α // l.Nodup} := by
  obtain ⟨e⟩ := Cardinal.eq.1 (Cardinal.mk_out (Cardinal.mk α))
  unfold injSeqCard
  refine Cardinal.mk_congr (Equiv.subtypeEquiv (Equiv.listEquivOfEquiv e) ?_)
  intro l
  exact (List.nodup_map_iff e.injective).symm

/-- Halbeisen 5.D.seq_cardinal_functions (helper). Packing the terms of a list into the subtype
`A` and unpacking them again gives back the list. -/
private theorem map_val_pmap_mk {α : Type u} {A : Set α} :
    ∀ (l : List α) (h : ∀ a ∈ l, a ∈ A),
      (l.pmap (fun a ha => (⟨a, ha⟩ : A)) h).map Subtype.val = l
  | [], _ => rfl
  | a :: l, h => by
    simp only [List.pmap, List.map_cons, List.cons.injEq, true_and]
    exact map_val_pmap_mk l _

/-- Halbeisen 5.D.seq_cardinal_functions (bridge to Basic). For a set `A ⊆ α`, `seq(|A|)` is the
cardinality of Basic's family `finiteSeqs A` of lists with terms in `A`. new. -/
theorem seqCard_mk_set {α : Type u} (A : Set α) :
    seqCard (Cardinal.mk A) = Cardinal.mk (finiteSeqs A) := by
  rw [seqCard_mk]
  refine le_antisymm ?_ ?_
  · let f : List A → finiteSeqs A := fun l =>
      ⟨l.map Subtype.val, fun a ha => by
        obtain ⟨b, -, rfl⟩ := List.mem_map.1 ha
        exact b.2⟩
    refine Cardinal.mk_le_of_injective (f := f) ?_
    intro l₁ l₂ h
    exact List.map_injective_iff.2 Subtype.val_injective (congrArg Subtype.val h)
  · let g : finiteSeqs A → List A := fun l =>
      l.1.pmap (fun a ha => (⟨a, ha⟩ : A)) (fun a ha => l.2 a ha)
    refine Cardinal.mk_le_of_injective (f := g) ?_
    intro l₁ l₂ h
    apply Subtype.ext
    have h' := congrArg (List.map Subtype.val) h
    rwa [map_val_pmap_mk, map_val_pmap_mk] at h'

/-- Halbeisen 5.D.seq_cardinal_functions (bridge to Basic). For a set `A ⊆ α`, `seq^{1-1}(|A|)` is
the cardinality of Basic's family `injFiniteSeqs A` of repetition-free lists with terms in `A`.
new. -/
theorem injSeqCard_mk_set {α : Type u} (A : Set α) :
    injSeqCard (Cardinal.mk A) = Cardinal.mk (injFiniteSeqs A) := by
  rw [injSeqCard_mk]
  refine le_antisymm ?_ ?_
  · let f : {l : List A // l.Nodup} → injFiniteSeqs A := fun l =>
      ⟨l.1.map Subtype.val, fun a ha => by
        obtain ⟨b, -, rfl⟩ := List.mem_map.1 ha
        exact b.2, (List.nodup_map_iff Subtype.val_injective).2 l.2⟩
    refine Cardinal.mk_le_of_injective (f := f) ?_
    intro l₁ l₂ h
    exact Subtype.ext
      (List.map_injective_iff.2 Subtype.val_injective (congrArg Subtype.val h))
  · let g : injFiniteSeqs A → {l : List A // l.Nodup} := fun l =>
      ⟨l.1.pmap (fun a ha => (⟨a, ha⟩ : A)) (fun a ha => l.2.1 a ha), by
        rw [← List.nodup_map_iff Subtype.val_injective, map_val_pmap_mk]
        exact l.2.2⟩
    refine Cardinal.mk_le_of_injective (f := g) ?_
    intro l₁ l₂ h
    apply Subtype.ext
    have h' := congrArg (fun l : {l : List A // l.Nodup} => l.1.map Subtype.val) h
    simp only [g] at h'
    rwa [map_val_pmap_mk, map_val_pmap_mk] at h'

/-- Halbeisen 5.D.n_star. For `n ∈ ω`, `n* := |seq^{1-1}(n)|`, the number of sequences without
repetitions built from `n` distinct objects, here lists of `Fin n` without repetitions. new: a
natural number (a finite cardinal, read as an element of `ω` as the book does), since the book
computes with it by divisibility, congruences and integer parts; `natCast_nStar` gives the cardinal
form. -/
noncomputable def nStar (n : ℕ) : ℕ :=
  Nat.card {l : List (Fin n) // l.Nodup}

/-- Halbeisen 5.D.n_star (bridge). As a cardinal, `n*` is the cardinality of the repetition-free
lists over `Fin n`. new. -/
theorem natCast_nStar (n : ℕ) :
    (nStar n : Cardinal.{0}) = Cardinal.mk {l : List (Fin n) // l.Nodup} := by
  rw [Cardinal.mk_fintype, nStar, Nat.card_eq_fintype_card]

/-- Halbeisen 5.D.n_star (bridge). `n*` is `seq^{1-1}` of the cardinal `n`. new. -/
theorem natCast_nStar_eq_injSeqCard (n : ℕ) :
    (nStar n : Cardinal.{0}) = injSeqCard (Cardinal.mk (Fin n)) := by
  rw [injSeqCard_mk, natCast_nStar]

/-! ### Ordinal subtraction and Cantor normal form -/

/-- Halbeisen 5.D.ordinal_subtraction (basic API). If `β ≤ α`, there is a unique ordinal `γ` with
`β + γ = α`; the book's `α - β` is this `γ`. mathlib: Mathlib's `Ordinal` subtraction `α - β`
satisfies `Ordinal.add_sub_cancel_of_le`; uniqueness is proved here. -/
theorem exists_unique_add_eq_of_le {β α : Ordinal.{u}} (h : β ≤ α) :
    ∃! γ : Ordinal.{u}, β + γ = α := by
  refine ⟨α - β, Ordinal.add_sub_cancel_of_le h, fun γ hγ => ?_⟩
  exact add_left_cancel (hγ.trans (Ordinal.add_sub_cancel_of_le h).symm)

/-- Halbeisen 5.D.cnf. The Cantor normal form `cnf(α)` of an ordinal, as a list of pairs
(exponent, coefficient) with the exponents of `ω` in decreasing order. variant: Mathlib's
`Ordinal.CNF ω α`, whose coefficients are ordinals (positive natural numbers in base `ω`);
bridged by `cnf_foldr` and `cnf_exponents_sortedGT`. -/
noncomputable def cnf (α : Ordinal.{u}) : List (Ordinal.{u} × Ordinal.{u}) :=
  Ordinal.CNF Ordinal.omega0 α

/-- Halbeisen 5.D.cnf (bridge). The pairs of `cnf α` recover `α`: `α = ∑ ω^{α_i} · k_i`. variant:
`Ordinal.CNF.foldr`. -/
theorem cnf_foldr (α : Ordinal.{u}) :
    (cnf α).foldr (fun p r => Ordinal.omega0 ^ p.1 * p.2 + r) 0 = α :=
  Ordinal.CNF.foldr Ordinal.omega0 α

/-- Halbeisen 5.D.cnf (bridge). The exponents of `cnf α` strictly decrease. variant:
`Ordinal.CNF.sortedGT`. -/
theorem cnf_exponents_sortedGT (α : Ordinal.{u}) : ((cnf α).map Prod.fst).SortedGT :=
  Ordinal.CNF.sortedGT Ordinal.omega0 α

/-- Halbeisen 5.D.cnf (bridge). Every coefficient of `cnf α` is a positive natural number, i.e. an
ordinal `k` with `0 < k < ω`. variant: `Ordinal.CNF.snd_pos` and `Ordinal.CNF.snd_lt`. -/
theorem cnf_snd_pos_lt_omega0 {α : Ordinal.{u}} {p : Ordinal.{u} × Ordinal.{u}} (hp : p ∈ cnf α) :
    0 < p.2 ∧ p.2 < Ordinal.omega0 :=
  ⟨Ordinal.CNF.snd_pos hp, Ordinal.CNF.snd_lt Ordinal.one_lt_omega0 hp⟩

/-- Halbeisen 5.D.cnf (basic API). `cnf 0` is the empty list; the book's normal form is for
`α > 0`. variant: `Ordinal.CNF.zero_right`. -/
theorem cnf_zero : cnf (0 : Ordinal.{u}) = [] :=
  Ordinal.CNF.zero_right _

/-- Halbeisen 5.D.cnf_zero. For `α` with `cnf α = (e, k) :: _`, the first term of the Cantor normal
form is `ω^e · k`. new: the book's `cnf₀(α)`, read off the head of `cnf α`, with junk value `0`
at `α = 0`. -/
noncomputable def cnfZero (α : Ordinal.{u}) : Ordinal.{u} :=
  ((cnf α).head?.map fun p => Ordinal.omega0 ^ p.1 * p.2).getD 0

/-- Halbeisen 5.D.cnf_zero (basic API). The first term of `cnf α` is `ω^e · k` for its head
`(e, k)`. new. -/
theorem cnfZero_eq_of_cons {α e k : Ordinal.{u}} {l : List (Ordinal.{u} × Ordinal.{u})}
    (h : cnf α = (e, k) :: l) : cnfZero α = Ordinal.omega0 ^ e * k := by
  simp [cnfZero, h]

/-- Halbeisen 5.D.cnf_zero (junk value). The book takes `α > 0`; for `α = 0` the Lean `cnfZero`
is `0`. new. -/
theorem cnfZero_zero : cnfZero (0 : Ordinal.{u}) = 0 := by
  simp [cnfZero, cnf]

/-- Halbeisen 5.D.cnf_zero (bridge to Mathlib). For `α ≠ 0`, `cnf₀(α) = ω^e · (α / ω^e)` where
`e = log_ω α` is the leading exponent. new: via `Ordinal.CNF.ne_zero`. -/
theorem cnfZero_eq_of_ne_zero {α : Ordinal.{u}} (hα : α ≠ 0) :
    cnfZero α = Ordinal.omega0 ^ Ordinal.log Ordinal.omega0 α *
      (α / Ordinal.omega0 ^ Ordinal.log Ordinal.omega0 α) :=
  cnfZero_eq_of_cons (Ordinal.CNF.ne_zero hα)

end Halbeisen
