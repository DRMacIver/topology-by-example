/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
-- The glossary and chapters share these imports. Specialized results stay with their chapters.
import Mathlib.Algebra.AlgebraicCard
import Mathlib.Analysis.Convex.Independent
import Mathlib.Combinatorics.Colex
import Mathlib.Combinatorics.HalesJewett
import Mathlib.Combinatorics.Hindman
import Mathlib.Combinatorics.Pigeonhole
import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Data.LawfulXor.Basic
import Mathlib.Data.Nat.Nth
import Mathlib.Data.Set.Card.Arithmetic
import Mathlib.Data.Set.Finite.List
import Mathlib.Data.Set.PowersetCard
import Mathlib.GroupTheory.FreeGroup.Center
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.LinearAlgebra.AffineSpace.FiniteDimensional
import Mathlib.LinearAlgebra.CrossProduct
import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls
import Mathlib.ModelTheory.Semantics
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Comparable
import Mathlib.Order.Completion
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Filter.Ultrafilter.Cardinality
import Mathlib.Order.Interval.Set.Nat
import Mathlib.Order.PFilter
import Mathlib.SetTheory.Cardinal.Cofinality.Club
import Mathlib.SetTheory.Descriptive.Tree
import Mathlib.SetTheory.Ordinal.CantorNormalForm
import Mathlib.SetTheory.Ordinal.Topology
import Mathlib.SetTheory.ZFC.VonNeumann

/-!
# Halbeisen glossary, standing notation

This file gives the standing notation of the set-theoretic background chapter (Chapter 3) and the
conventions of every later chapter. Notions that Mathlib already has are used directly and are not
redefined here, so this file only defines the notions Mathlib lacks or states differently.

Conventions fixed for the whole book:

* The natural numbers are `ℕ`. A natural number `n` used as a set is `Finset.range n` (for finite
  sets) or `Set.Iio n` (for sets of numbers); a number used as an index or as a colour is `Fin n`.
* Members of `[S]^n` and of `fin(S)` are `Finset`s; members of `𝒫(ω)` and of `[ω]^ω` are `Set ℕ`.
* A book function `f : A → B` is a Lean function defined on the whole ambient type whose values
  on `A` lie in `B`; the book's conditions on `A` and `B` are stated with `Set.MapsTo`,
  `Set.SurjOn`, `Set.InjOn` and `Set.BijOn`. The restriction `f|_S` is the same function, read on `S`.
* A binary relation `R` on a set `A` is a set of pairs `R ⊆ A × A`, and `x R y` means `(x, y) ∈ R`.
* "Countable" means finite or countably infinite, i.e. `Set.Countable`.
* A binary relation `R` on `A` is a set of pairs `R : Set (α × α)`; only the pairs with both entries
  in `A` matter. A linear ordering is strict (irreflexive) and includes transitivity.
* Cardinal numbers are Mathlib's `Cardinal.{u}`; `|A|` is `Cardinal.mk A`. Ordinal numbers are
  `Ordinal.{u}`. A Lean cardinal is not an ordinal: the initial ordinal of `κ` is `κ.ord`.
* The book's `ω_α` as a cardinal is `Cardinal.aleph α` (so `ω_0 = ℵ₀`, `ω₁ = Cardinal.aleph 1`); as
  an ordinal it is `Ordinal.omega α`, equal to `(Cardinal.aleph α).ord` by `Cardinal.ord_aleph`.
  `κ⁺` is `Order.succ κ`, and `𝔠 = 2^ω` is `Cardinal.continuum`.
* `cf(λ)` for an ordinal is `Ordinal.cof λ`; for an infinite cardinal `κ` it is `κ.ord.cof`.
* General statements about arbitrary sets, cardinals or ordinals are universe-polymorphic; `CH` and
  `GCH` are stated at universe `0`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

universe u

/-! ### Relations and orders on a set -/

/-- Halbeisen 3.D.linear_ordering. A binary relation `R` is a (strict) linear ordering on `A` when,
for any `x, y ∈ A`, exactly one of `x R y`, `x = y`, `y R x` holds, and `R` is transitive on `A`.
The book's definition spells out only the trichotomy and the mutual exclusion of the three cases;
transitivity, which every use of the notion needs and which the book plainly intends, is added
here. Only the pairs with both entries in `A` matter. variant: bridged to Mathlib's
`IsStrictTotalOrder` on the subtype `↥A` by `isLinearOrderingOn_iff`. -/
def IsLinearOrderingOn {α : Type u} (A : Set α) (R : Set (α × α)) : Prop :=
  (∀ x ∈ A, ∀ y ∈ A, (x, y) ∈ R ∨ x = y ∨ (y, x) ∈ R) ∧
  (∀ x ∈ A, (x, x) ∉ R) ∧
  (∀ x ∈ A, ∀ y ∈ A, (x, y) ∈ R → (y, x) ∉ R) ∧
  (∀ x ∈ A, ∀ y ∈ A, ∀ z ∈ A, (x, y) ∈ R → (y, z) ∈ R → (x, z) ∈ R)

/-- Halbeisen 3.D.linear_ordering (bridge to Mathlib). A linear ordering on `A` in the book's sense
is a Mathlib strict total order on the subtype `↥A`. variant: bridge to `IsStrictTotalOrder`. -/
theorem isLinearOrderingOn_iff {α : Type u} (A : Set α) (R : Set (α × α)) :
    IsLinearOrderingOn A R ↔
      IsStrictTotalOrder A (fun x y : A => ((x : α), (y : α)) ∈ R) := by
  constructor
  · rintro ⟨htri, hirr, -, htrans⟩
    exact
      { trichotomous := fun a b hab hba => by
          rcases htri a.1 a.2 b.1 b.2 with h | h | h
          · exact absurd h hab
          · exact Subtype.ext h
          · exact absurd h hba
        irrefl := fun a => hirr a.1 a.2
        trans := fun a b c => htrans a.1 a.2 b.1 b.2 c.1 c.2 }
  · intro h
    refine ⟨fun x hx y hy => ?_, fun x hx => h.irrefl ⟨x, hx⟩, fun x hx y hy hxy hyx => ?_,
      fun x hx y hy z hz => h.trans ⟨x, hx⟩ ⟨y, hy⟩ ⟨z, hz⟩⟩
    · by_contra hne
      simp only [not_or] at hne
      exact hne.2.1 (congrArg Subtype.val (h.trichotomous ⟨x, hx⟩ ⟨y, hy⟩ hne.1 hne.2.2))
    · exact h.irrefl ⟨x, hx⟩ (h.trans ⟨x, hx⟩ ⟨y, hy⟩ ⟨x, hx⟩ hxy hyx)

/-- Halbeisen 3.D.well_ordering. A well-ordering of `A` is a linear ordering `R` of `A` such that every
nonempty subset `S ⊆ A` has an `R`-minimal element `x₀`, meaning `x₀ R y` for every `y ∈ S` other
than `x₀`. The book writes "for each `y ∈ S`"; the clause is read with `y ≠ x₀`, since `x₀ R x₀` is
excluded by the linear ordering clause. variant: bridged to Mathlib's `IsWellOrder` on the subtype
`↥A` by `isWellOrderingOn_iff`. -/
def IsWellOrderingOn {α : Type u} (A : Set α) (R : Set (α × α)) : Prop :=
  IsLinearOrderingOn A R ∧
    ∀ S ⊆ A, S.Nonempty → ∃ x₀ ∈ S, ∀ y ∈ S, y ≠ x₀ → (x₀, y) ∈ R

/-- Halbeisen 3.D.well_ordering (bridge to Mathlib). A well-ordering of `A` in the book's sense is a
Mathlib well-order on the subtype `↥A`. variant: bridge to `IsWellOrder`. -/
theorem isWellOrderingOn_iff {α : Type u} (A : Set α) (R : Set (α × α)) :
    IsWellOrderingOn A R ↔ IsWellOrder A (fun x y : A => ((x : α), (y : α)) ∈ R) := by
  constructor
  · rintro ⟨hlin, hmin⟩
    have hsto := (isLinearOrderingOn_iff A R).1 hlin
    obtain ⟨-, hirr, hasymm, -⟩ := hlin
    refine { toTrichotomous := hsto.toTrichotomous, wf := ?_ }
    refine WellFounded.wellFounded_iff_has_min.2 fun s ⟨a, ha⟩ => ?_
    obtain ⟨x₀, ⟨b, hb, rfl⟩, hb'⟩ := hmin (Subtype.val '' s) (by rintro _ ⟨c, -, rfl⟩; exact c.2)
      ⟨a.1, a, ha, rfl⟩
    refine ⟨b, hb, fun c hc hcb => ?_⟩
    have hne : c.1 ≠ b.1 := by
      intro h
      rw [Subtype.ext h] at hcb
      exact hirr _ b.2 hcb
    exact hasymm _ b.2 _ c.2 (hb' c.1 ⟨c, hc, rfl⟩ hne) hcb
  · intro h
    have hwf : WellFounded (fun x y : A => ((x : α), (y : α)) ∈ R) := h.wf
    have hsto : IsStrictTotalOrder A (fun x y : A => ((x : α), (y : α)) ∈ R) :=
      { trichotomous := h.trichotomous
        irrefl := fun a haa => @WellFounded.asymmetric _ _ hwf a a haa haa
        trans := fun a b c hab hbc => by
          rcases trichotomous_of (fun x y : A => ((x : α), (y : α)) ∈ R) a c with hac | rfl | hca
          · exact hac
          · exact absurd hbc (@WellFounded.asymmetric _ _ hwf _ _ hab)
          · exact absurd hca (@WellFounded.asymmetric₃ _ _ hwf _ _ _ hab hbc) }
    refine ⟨(isLinearOrderingOn_iff A R).2 hsto, fun S hS ⟨x, hx⟩ => ?_⟩
    obtain ⟨m, hm, hmin⟩ := hwf.has_min (Subtype.val ⁻¹' S) ⟨⟨x, hS hx⟩, hx⟩
    refine ⟨m.1, hm, fun y hy hne => ?_⟩
    rcases trichotomous_of (fun x y : A => ((x : α), (y : α)) ∈ R) m ⟨y, hS hy⟩ with h1 | h1 | h1
    · exact h1
    · exact absurd (congrArg Subtype.val h1).symm hne
    · exact absurd h1 (hmin ⟨y, hS hy⟩ hy)

/-- Halbeisen 3.D.well_orderable. The set `A` is well-orderable when some well-ordering of `A` exists.
The existence of such orderings for arbitrary sets is a choice principle, not provable in ZF.
new. -/
def IsWellOrderableSet {α : Type u} (A : Set α) : Prop :=
  ∃ R : Set (α × α), IsWellOrderingOn A R

/-- Halbeisen 3.D.equivalence_relation. The relation `R ⊆ S × S` is an equivalence relation on `S`:
reflexive, symmetric and transitive on the elements of `S`. variant: bridged to Mathlib's
`Equivalence` on the subtype `↥S` by `isEquivalenceOn_iff`. -/
def IsEquivalenceOn {α : Type u} (S : Set α) (R : Set (α × α)) : Prop :=
  (∀ x ∈ S, (x, x) ∈ R) ∧
  (∀ x ∈ S, ∀ y ∈ S, (x, y) ∈ R ↔ (y, x) ∈ R) ∧
  (∀ x ∈ S, ∀ y ∈ S, ∀ z ∈ S, (x, y) ∈ R → (y, z) ∈ R → (x, z) ∈ R)

/-- Halbeisen 3.D.equivalence_relation (bridge to Mathlib). An equivalence relation on `S` in the
book's sense is the same as a Mathlib `Equivalence` on the subtype `↥S`. variant: bridge to
`Equivalence`. -/
theorem isEquivalenceOn_iff {α : Type u} (S : Set α) (R : Set (α × α)) :
    IsEquivalenceOn S R ↔ Equivalence (fun x y : S => ((x : α), (y : α)) ∈ R) := by
  constructor
  · rintro ⟨h1, h2, h3⟩
    refine ⟨fun x => h1 x.1 x.2, fun {x y} hxy => ?_, fun {x y z} hxy hyz => ?_⟩
    · exact (h2 x.1 x.2 y.1 y.2).1 hxy
    · exact h3 x.1 x.2 y.1 y.2 z.1 z.2 hxy hyz
  · intro h
    refine ⟨fun x hx => h.refl ⟨x, hx⟩, fun x hx y hy => ⟨fun hxy => ?_, fun hyx => ?_⟩,
      fun x hx y hy z hz hxy hyz => ?_⟩
    · exact h.symm (x := ⟨x, hx⟩) (y := ⟨y, hy⟩) hxy
    · exact h.symm (x := ⟨y, hy⟩) (y := ⟨x, hx⟩) hyx
    · exact h.trans (x := ⟨x, hx⟩) (y := ⟨y, hy⟩) (z := ⟨z, hz⟩) hxy hyz

/-- Halbeisen 3.D.equivalence_class. The equivalence class of `x` with respect to `R` on `S` is the
set of elements `y ∈ S` with `x R y`. new (Mathlib's `Setoid` classes live on whole types, so the book's
restriction to `S` is written out). -/
def equivClass {α : Type u} (S : Set α) (R : Set (α × α)) (x : α) : Set α :=
  {y | y ∈ S ∧ (x, y) ∈ R}

/-- Halbeisen 3.D.equivalence_class (fact recalled in the text). For an equivalence relation on `S` and
`x, y ∈ S`, the classes of `x` and `y` are equal or disjoint. new (the proof is written here; no
Mathlib lemma is cited). -/
theorem equivClass_eq_or_disjoint {α : Type u} {S : Set α} {R : Set (α × α)}
    (hR : IsEquivalenceOn S R) {x y : α} (hx : x ∈ S) (hy : y ∈ S) :
    equivClass S R x = equivClass S R y ∨ Disjoint (equivClass S R x) (equivClass S R y) := by
  obtain ⟨_, hsymm, htrans⟩ := hR
  by_cases hxy : (x, y) ∈ R
  · left
    ext z
    simp only [equivClass, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨hz, hxz⟩
      exact ⟨hz, htrans y hy x hx z hz ((hsymm x hx y hy).1 hxy) hxz⟩
    · rintro ⟨hz, hyz⟩
      exact ⟨hz, htrans x hx y hy z hz hxy hyz⟩
  · right
    rw [Set.disjoint_left]
    rintro z ⟨hz, hxz⟩ ⟨_, hyz⟩
    apply hxy
    exact htrans x hx z hz y hy hxz ((hsymm y hy z hz).1 hyz)

/-- Halbeisen 3.D.representatives. `A` is a transversal (set of representatives) of the relation `R` on
`S`: `A ⊆ S`, and each `x ∈ S` is `R`-related to exactly one member of `A` (that is, the class of `x`
contains exactly one point of `A`). new. -/
def IsRepresentatives {α : Type u} (S : Set α) (R : Set (α × α)) (A : Set α) : Prop :=
  A ⊆ S ∧ ∀ x ∈ S, ∃! y, y ∈ A ∧ y ∈ equivClass S R x

/-! ### Finite and countable subsets -/

/-- Halbeisen 3.D.finite_subsets. `[S]^n` is the family of `n`-element subsets of `S`, represented by
finite sets (`Finset`s). variant: for a finite ambient set it is Mathlib's `Finset.powersetCard`, see
`mem_finSubsets_coe`. -/
def finSubsets {α : Type u} (S : Set α) (n : ℕ) : Set (Finset α) :=
  {x | (x : Set α) ⊆ S ∧ x.card = n}

/-- Halbeisen 3.D.finite_subsets (bridge to Mathlib). For a finite ambient set `T`, the subsets of size
`n` of `↑T` are the members of `Finset.powersetCard n T`. variant: bridge to `Finset.powersetCard`. -/
theorem mem_finSubsets_coe {α : Type u} (T : Finset α) (n : ℕ) (x : Finset α) :
    x ∈ finSubsets (T : Set α) n ↔ x ∈ T.powersetCard n := by
  simp only [finSubsets, Set.mem_ofPred_eq, Finset.mem_powersetCard, Finset.coe_subset]

/-- Halbeisen 3.D.finite_subsets (bridge to Mathlib). Over the whole type, `[α]^n` is Mathlib's
`Set.powersetCard α n`. variant: bridge to `Set.powersetCard`. -/
theorem finSubsets_univ {α : Type u} (n : ℕ) :
    finSubsets (Set.univ : Set α) n = Set.powersetCard α n := by
  ext x
  simp [finSubsets]

/-- Halbeisen 3.D.fin_subsets. `fin(S) = [S]^{<ω}` is the family of all finite subsets of `S`, as
`Finset`s. new. -/
def finSets {α : Type u} (S : Set α) : Set (Finset α) :=
  {x | (x : Set α) ⊆ S}

/-- Halbeisen 3.D.fin_subsets (basic API). `fin(S)` is the union of the families `[S]^n`, `n ∈ ω`.
new. -/
theorem finSets_eq_iUnion {α : Type u} (S : Set α) :
    finSets S = ⋃ n : ℕ, finSubsets S n := by
  ext x
  simp only [finSets, finSubsets, Set.mem_ofPred_eq, Set.mem_iUnion]
  exact ⟨fun h => ⟨x.card, h, rfl⟩, fun ⟨_, h, _⟩ => h⟩

/-- Halbeisen 3.D.infinite_countable_subsets. `[S]^ω` is the family of countably infinite subsets of
`S`. new (no Mathlib family is named). -/
def infSubsets {α : Type u} (S : Set α) : Set (Set α) :=
  {x | x ⊆ S ∧ x.Infinite ∧ x.Countable}

/-- Halbeisen 3.D.infinite_countable_subsets (basic API over `ω`). Every subset of `ℕ` is countable, so
`[S]^ω` for `S ⊆ ℕ` is just the infinite subsets of `S`. new. -/
theorem mem_infSubsets_nat (S : Set ℕ) (x : Set ℕ) :
    x ∈ infSubsets S ↔ x ⊆ S ∧ x.Infinite := by
  simp only [infSubsets, Set.mem_ofPred_eq]
  exact ⟨fun h => ⟨h.1, h.2.1⟩, fun h => ⟨h.1, h.2, Set.to_countable x⟩⟩

/-- Halbeisen 3.D.finite_sequences. `seq(A)` is the set of finite sequences with terms in `A`, here as
Lean lists. new (Mathlib's `List` is the carrier; the restriction to `A` is written out). -/
def finiteSeqs {α : Type u} (A : Set α) : Set (List α) :=
  {l | ∀ a ∈ l, a ∈ A}

/-- Halbeisen 3.D.finite_sequences. `seq^{1-1}(A)` is the set of finite sequences with terms in `A`
in which no term occurs twice. new. -/
def injFiniteSeqs {α : Type u} (A : Set α) : Set (List α) :=
  {l | (∀ a ∈ l, a ∈ A) ∧ l.Nodup}

/-- Halbeisen 3.D.finite_set. A set is finite when it is the range of a function from some `n ∈ ω`
(a surjection from `n` onto the set). variant: Mathlib's `Set.Finite`, bridged by `isFiniteBook_iff`. -/
def IsFiniteBook {α : Type u} (A : Set α) : Prop :=
  ∃ n : ℕ, ∃ f : Fin n → α, Set.range f = A

/-- Halbeisen 3.D.finite_set (bridge to Mathlib). The book's finite sets are exactly Mathlib's
`Set.Finite`. variant: bridge to `Set.Finite`. -/
theorem isFiniteBook_iff {α : Type u} (A : Set α) : IsFiniteBook A ↔ A.Finite := by
  constructor
  · rintro ⟨n, f, rfl⟩
    exact Set.finite_range f
  · intro hA
    have : Finite A := hA.to_subtype
    obtain ⟨n, ⟨e⟩⟩ := Finite.exists_equiv_fin A
    refine ⟨n, fun i => (e.symm i : α), ?_⟩
    ext x
    constructor
    · rintro ⟨i, rfl⟩
      exact (e.symm i).2
    · intro hx
      exact ⟨e ⟨x, hx⟩, by simp⟩

/-- Halbeisen 3.D.countable_set. A set is countable when it is the range of a function from `ω` onto it
(a surjection from `ω` onto the set). variant: Mathlib's `Set.Countable`, bridged for nonempty sets
by `isCountableBook_iff`. The empty set has no surjection from `ω`, so the bridge needs nonemptiness,
a degenerate-case hypothesis. -/
def IsCountableBook {α : Type u} (C : Set α) : Prop :=
  ∃ f : ℕ → α, Set.range f = C

/-- Halbeisen 3.D.countable_set (bridge to Mathlib). For a nonempty set, the book's countable sets are
exactly Mathlib's `Set.Countable` sets. variant: bridge to `Set.Countable` (nonemptiness assumed). -/
theorem isCountableBook_iff {α : Type u} {C : Set α} (hC : C.Nonempty) :
    IsCountableBook C ↔ C.Countable := by
  constructor
  · rintro ⟨f, rfl⟩
    exact Set.countable_range f
  · intro h
    obtain ⟨f, hf⟩ := h.exists_eq_range hC
    exact ⟨f, hf.symm⟩

/-- Halbeisen 3.D.countable_set (bridge to Mathlib, no side condition). A set is countable in
Mathlib's sense exactly when it is empty or countable in the book's literal sense. The book itself
calls only nonempty sets uncountable, so `Set.Countable` is the intended reading. variant: bridge to
`Set.Countable`. -/
theorem countable_iff_eq_empty_or_isCountableBook {α : Type u} (C : Set α) :
    C.Countable ↔ C = ∅ ∨ IsCountableBook C := by
  constructor
  · intro h
    rcases C.eq_empty_or_nonempty with hC | hC
    · exact Or.inl hC
    · exact Or.inr ((isCountableBook_iff hC).2 h)
  · rintro (rfl | ⟨f, rfl⟩)
    · exact Set.countable_empty
    · exact Set.countable_range f

/-! ### Cardinal numbers -/

/-- Halbeisen 3.D.cardinal_le. `|A| ≤ |B|` holds when `|A| = |B'|` for some `B' ⊆ B`. The sets may live
in different types (of the same universe). variant: bridged to Mathlib's order on `Cardinal.{u}` by
`cardLE_iff`. -/
def CardLE {α β : Type u} (A : Set α) (B : Set β) : Prop :=
  ∃ B' ⊆ B, Cardinal.mk A = Cardinal.mk B'

/-- Halbeisen 3.D.cardinal_le (bridge to Mathlib). `|A| ≤ |B|` in the book's sense is `#A ≤ #B` for
the cardinals of the sets. variant: bridge to `Cardinal.mk` and `≤`. -/
theorem cardLE_iff {α β : Type u} (A : Set α) (B : Set β) :
    CardLE A B ↔ Cardinal.mk A ≤ Cardinal.mk B := by
  constructor
  · rintro ⟨B', hB', hAB⟩
    rw [hAB]
    exact Cardinal.mk_le_mk_of_subset hB'
  · intro h
    obtain ⟨f⟩ := (Cardinal.le_def _ _).1 h
    have hf : Function.Injective (fun a : A => ((f a : B) : β)) :=
      fun a b hab => f.injective (Subtype.ext hab)
    refine ⟨Set.range (fun a : A => ((f a : B) : β)), ?_, ?_⟩
    · rintro _ ⟨a, rfl⟩
      exact (f a).2
    · exact Cardinal.mk_congr (Equiv.ofInjective _ hf)

/-- Halbeisen 3.D.finite_cardinal. A cardinal `κ` is finite when `κ = n` for some natural number `n`.
variant: bridged to Mathlib's `κ < ℵ₀` by `isFiniteCardinal_iff_lt_aleph0`. -/
def IsFiniteCardinal (κ : Cardinal.{u}) : Prop :=
  ∃ n : ℕ, κ = n

/-- Halbeisen 3.D.finite_cardinal (bridge to Mathlib). A cardinal is finite exactly when it is below
`ℵ₀`. variant: bridge to `Cardinal.aleph0`. -/
theorem isFiniteCardinal_iff_lt_aleph0 (κ : Cardinal.{u}) :
    IsFiniteCardinal κ ↔ κ < Cardinal.aleph0 :=
  Cardinal.lt_aleph0.symm

/-- Halbeisen 3.D.successor_cardinal_notion. A cardinal `μ` is a successor cardinal when `μ = κ⁺` for
some cardinal `κ`, where `κ⁺ = Order.succ κ` is the least cardinal above `κ`. new. -/
def IsSuccessorCardinal (μ : Cardinal.{u}) : Prop :=
  ∃ κ : Cardinal.{u}, μ = Order.succ κ

/-- Halbeisen 3.D.successor_cardinal_notion. A cardinal is a limit cardinal when it is not a successor
cardinal; by this definition `0` is a limit cardinal, and every positive finite cardinal is a
successor. variant: bridged to Mathlib's `Order.IsSuccPrelimit` (which, unlike `Order.IsSuccLimit`,
includes `0`) by `isLimitCardinal_iff`. -/
def IsLimitCardinal (μ : Cardinal.{u}) : Prop :=
  ¬ IsSuccessorCardinal μ

/-- Halbeisen 3.D.successor_cardinal_notion (bridge to Mathlib). The book's limit cardinals are the
cardinals that are not the successor of any cardinal, Mathlib's `Order.IsSuccPrelimit`. variant:
bridge to `Order.IsSuccPrelimit`. -/
theorem isLimitCardinal_iff (μ : Cardinal.{u}) :
    IsLimitCardinal μ ↔ Order.IsSuccPrelimit μ := by
  rw [Order.isSuccPrelimit_iff_succ_ne]
  simp only [IsLimitCardinal, IsSuccessorCardinal, not_exists]
  exact forall_congr' fun _ => ne_comm

/-- Halbeisen 3.D.cofinality. A set `C` of ordinals is cofinal in the ordinal `o` when `C ⊆ o` and
`⋃ C = o`; the union of a set of ordinals is its supremum, so the second clause is `sSup C = o`
(`C` is bounded by `o`, so this is a genuine supremum). The book uses the notion for infinite limit
ordinals `o`. new (used in the bridge `lift_cof_eq_sInf_isCofinalIn` for `Ordinal.cof`). -/
def IsCofinalIn (C : Set Ordinal.{u}) (o : Ordinal.{u}) : Prop :=
  C ⊆ Set.Iio o ∧ sSup C = o

/-- Halbeisen 3.D.cofinality (bridge to Mathlib). For a limit ordinal `o`, Mathlib's cofinality
`Ordinal.cof o` is the least cardinality of a set cofinal in `o` in the book's sense (the sets of
ordinals live one universe up, hence the `Cardinal.lift`). variant: bridge to `Ordinal.cof`. -/
theorem lift_cof_eq_sInf_isCofinalIn {o : Ordinal.{u}} (ho : Order.IsSuccLimit o) :
    Cardinal.lift.{u + 1} o.cof =
      sInf {κ | ∃ C : Set Ordinal.{u}, IsCofinalIn C o ∧ Cardinal.mk C = κ} := by
  have key : ∀ C ⊆ Set.Iio o, (sSup C = o ↔ ∀ a < o, ∃ c ∈ C, a ≤ c) := by
    intro C hC
    have hbdd : BddAbove C := ⟨o, fun c hc => (hC hc).le⟩
    constructor
    · intro h a ha
      rw [← h] at ha
      obtain ⟨c, hc, hac⟩ := (lt_csSup_iff' hbdd).1 ha
      exact ⟨c, hc, hac.le⟩
    · intro h
      apply le_antisymm ((csSup_le_iff' hbdd).2 fun c hc => (hC hc).le)
      by_contra hlt
      rw [not_le] at hlt
      obtain ⟨c, hc, hle⟩ := h _ (ho.succ_lt hlt)
      exact absurd (hle.trans (le_csSup hbdd hc)) (not_le.2 (Order.lt_succ _))
  rw [Ordinal.lift_cof, ← Ordinal.cof_Iio]
  apply le_antisymm
  · apply le_csInf
    · exact ⟨_, Set.Iio o, ⟨subset_rfl, (key _ subset_rfl).2 fun a ha => ⟨a, ha, le_rfl⟩⟩, rfl⟩
    · rintro _ ⟨C, ⟨hC, hsup⟩, rfl⟩
      have hcof : IsCofinal (Subtype.val ⁻¹' C : Set (Set.Iio o)) := by
        intro a
        obtain ⟨c, hc, hac⟩ := (key C hC).1 hsup a.1 a.2
        exact ⟨⟨c, hC hc⟩, hc, hac⟩
      calc Order.cof (Set.Iio o) ≤ Cardinal.mk (Subtype.val ⁻¹' C : Set (Set.Iio o)) :=
            Order.cof_le hcof
        _ = Cardinal.mk C :=
            Cardinal.mk_preimage_of_injective_of_subset_range _ _ Subtype.val_injective
              (by rw [Subtype.range_coe]; exact hC)
  · obtain ⟨s, hs, hcard⟩ := Order.exists_cof_eq (α := Set.Iio o)
    rw [← hcard]
    have hsub : Subtype.val '' s ⊆ Set.Iio o := by
      rintro _ ⟨c, -, rfl⟩
      exact c.2
    refine csInf_le' ⟨Subtype.val '' s, ⟨hsub, (key _ hsub).2 fun a ha => ?_⟩,
      Cardinal.mk_image_eq Subtype.val_injective⟩
    obtain ⟨b, hb, hab⟩ := hs ⟨a, ha⟩
    exact ⟨b.1, ⟨b, hb, rfl⟩, hab⟩

/-- Halbeisen 3.D.regular. An infinite cardinal `κ` is regular when `cf(κ) = κ`, the cofinality of the
ordinal `κ` (for which the initial ordinal `κ.ord` is used). variant: bridged to Mathlib's
`Cardinal.IsRegular` by `isRegularCardinal_iff`. -/
def IsRegularCardinal (κ : Cardinal.{u}) : Prop :=
  Cardinal.aleph0 ≤ κ ∧ Ordinal.cof κ.ord = κ

/-- Halbeisen 3.D.regular (bridge to Mathlib). The book's regular cardinals are Mathlib's
`Cardinal.IsRegular`. variant: bridge to `Cardinal.IsRegular`. -/
theorem isRegularCardinal_iff (κ : Cardinal.{u}) :
    IsRegularCardinal κ ↔ κ.IsRegular := by
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨h1, h2.ge⟩
  · intro h
    exact ⟨h.aleph0_le, le_antisymm (Ordinal.cof_ord_le κ) h.le_cof_ord⟩

/-- Halbeisen 3.D.singular. An infinite cardinal is singular when it is not regular. new. -/
def IsSingularCardinal (κ : Cardinal.{u}) : Prop :=
  Cardinal.aleph0 ≤ κ ∧ ¬ IsRegularCardinal κ

/-- Halbeisen 3.D.continuum_hypothesis. The continuum hypothesis is the statement `ℵ₁ = 𝔠`, at
universe `0`. new (a `Prop`; it is never assumed globally). -/
def CH : Prop :=
  Cardinal.aleph.{0} 1 = Cardinal.continuum.{0}

/-- Halbeisen 3.D.generalised_continuum_hypothesis. The generalised continuum hypothesis: for every
ordinal `α`, `2^(ω_α) = ω_(α+1)`, at universe `0`. new (a `Prop`; never assumed globally); the form
"`2^κ = κ⁺` for every infinite cardinal `κ`" is `gch_iff_forall_aleph0_le`. -/
def GCH : Prop :=
  ∀ α : Ordinal.{0}, (2 : Cardinal.{0}) ^ Cardinal.aleph α = Cardinal.aleph (α + 1)

/-- Halbeisen 3.D.generalised_continuum_hypothesis (equivalent form). GCH holds exactly when every
infinite cardinal `κ` satisfies `2^κ = κ⁺`. new. -/
theorem gch_iff_forall_aleph0_le :
    GCH ↔ ∀ κ : Cardinal.{0}, Cardinal.aleph0 ≤ κ → (2 : Cardinal.{0}) ^ κ = Order.succ κ := by
  constructor
  · intro h κ hκ
    obtain ⟨α, rfl⟩ := Cardinal.mem_range_aleph_iff.2 hκ
    rw [Cardinal.succ_aleph]
    exact h α
  · intro h α
    rw [← Cardinal.succ_aleph]
    exact h _ (Cardinal.aleph0_le_aleph α)

end Halbeisen
