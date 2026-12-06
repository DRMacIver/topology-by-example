/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib
import Halbeisen.Glossary.Basic
import Halbeisen.Glossary.Ch03.Part1

/-!
# Halbeisen glossary, Chapter 3, part 2: functions, replacement, recursion, ordinals, TC, V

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

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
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
