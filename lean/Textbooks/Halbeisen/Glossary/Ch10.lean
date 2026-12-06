/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib
import Halbeisen.Glossary.Basic
import Halbeisen.Glossary.Ch04
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen glossary, Chapter 10: Completely Ramsey sets and the Ellentuck topology

This file gives the glossary of Chapter 10. It defines the basic open sets `[s, x]^ω` of `[ω]^ω`, the
completely Ramsey sets and the completely Ramsey-null sets with their ideal `𝓡₀` and the numbers
`add(𝓡₀)` and `cov(𝓡₀)`, the generalised Suslin operation, and the Ellentuck topology on `[ω]^ω` with
the notions of a dense, nowhere dense, meagre and Baire set in an arbitrary topological space. The
topological notions of the chapter (open, closed, interior, closure, the topology of `ℝ`) are Mathlib's,
or a variant of them with a bridge lemma.

Conventions fixed by the chapter's opening paragraphs and section openings:

* `ω` is `ℕ`. The set `[ω]^ω` is `infSubsets (Set.univ : Set ℕ)` (Basic): its members are the infinite
  subsets of `ℕ`, as `Set ℕ`. A finite set `s ∈ fin(ω)` is a `Finset ℕ`. The condition `max(s) < min(x)`
  for a finite `s` and an infinite `x` is `IsBasicPair s x` (every element of `s` is below every element of
  `x`, which is the book's `⋃s < ⋂x`).
* A colouring of `[ω]^ω` with two colours is a total function `Set ℕ → Fin 2`; only its values on `[ω]^ω`
  matter. The identification of colourings with subsets is `colouringSet`.
* The Ramsey property is Chapter 4's `HasRamseyProperty` (it is not redefined here).
* "Countable" means `Set.Countable`: finite or countably infinite. Families of sets are `Set (Set X)`.
* The topology of a topological space is the `TopologicalSpace` instance on the type. The book's pair
  `(X, 𝒪)` is the type `X` with that instance; open, closed, interior and closure are Mathlib's `IsOpen`,
  `IsClosed`, `interior` and `closure`.
* The Ellentuck topology lives on the type synonym `EllentuckSpace` (the infinite subsets of `ω`), never on
  `Set ℕ`. A set `A ⊆ [ω]^ω` is viewed as a subset of `EllentuckSpace` by `ellentuckSet A`. Every notion
  of the chapter about openness, density, nowhere density, meagreness or the Baire property is stated for a
  general topological space and is used with `EllentuckSpace`.
* A set is dense when it meets every nonempty open set. The book says "every open set"; the empty set can
  never be met, so the nonempty open sets are meant (`IsDenseSet`).
* The cardinal characteristics `add(𝓡₀)` and `cov(𝓡₀)` have type `Cardinal.{0}` and are defined as `sInf`
  of the cardinalities of the witnessing families; the family of singletons is a witness for both, so the
  minimum is attained (`ramseyNullAdditivity_exists_witness`, `ramseyNullCovering_exists_witness`). The
  chapter's `𝔥` is Chapter 9's `Halbeisen.shatteringNumber`.
* The predicates on families (`IsCompletelyRamsey`, `IsCompletelyRamseyNull`, `IsMeagreIn`, `meagreUnion`)
  take any `C : Set (Set ℕ)`; the book's standing `C ⊆ [ω]^ω` is a separate hypothesis where it matters.
* The generalised Suslin operation is indexed by the finite sequences from a type `α` (the set `seq(κ)`
  with `κ` the cardinality of `α`), which are Lean lists `List α`, the empty list included. The operation
  `𝒜_ω` is the case `α = ℕ`. A statement comparing `κ` with `𝔥` takes `α : Type`, so that `#α` and `𝔥`
  are both in `Cardinal.{0}`.
* An analytic family `A ⊆ [ω]^ω` (named in the chapter's notes, not defined) is one whose characteristic
  functions form an analytic subset of Cantor space `ℕ → Fin 2` (`IsAnalyticSet`).
* Notions dropping a book condition are listed in the dropped file: the basic open set `[s, x]^ω` and the
  relation "meagre in `[s, x]^ω`" do not require the side conditions of the notation (see `basicOpen`), and
  the predicates on families do not require `C ⊆ [ω]^ω`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

universe u

/-! ### Topological spaces, open sets and the interval topology of `ℝ` -/

/-- Halbeisen 10.D.topological_space (mathlib). The three axioms of a topology (the empty set and the whole
space are open, finite intersections of open sets are open, unions of open sets are open) are the fields of
Mathlib's `TopologicalSpace`; this lemma restates them in the book's form. -/
theorem topology_axioms (X : Type u) [TopologicalSpace X] :
    IsOpen (∅ : Set X) ∧ IsOpen (univ : Set X) ∧
      (∀ O₁ O₂ : Set X, IsOpen O₁ → IsOpen O₂ → IsOpen (O₁ ∩ O₂)) ∧
      ∀ F : Set (Set X), (∀ O ∈ F, IsOpen O) → IsOpen (⋃₀ F) :=
  ⟨isOpen_empty, isOpen_univ, fun _ _ h₁ h₂ => h₁.inter h₂, fun _ hF => isOpen_sUnion hF⟩

/-- Halbeisen 10.D.open_interval (mathlib). The open interval `(r₁, r₂)` of reals is Mathlib's `Set.Ioo`;
this lemma gives its defining description in the book's form. -/
theorem Ioo_eq_book (r₁ r₂ : ℝ) : Set.Ioo r₁ r₂ = {r : ℝ | r₁ < r ∧ r < r₂} := rfl

/-- Halbeisen 10.D.open_reals. A set of reals is open when every point of it lies in an open interval of
positive radius that is contained in the set. variant: bridge `isOpenReal_iff` to Mathlib's `IsOpen` on `ℝ`. -/
def IsOpenReal (O : Set ℝ) : Prop :=
  ∀ r ∈ O, ∃ ε : ℝ, 0 < ε ∧ Set.Ioo (r - ε) (r + ε) ⊆ O

/-- Halbeisen 10.D.open_reals (bridge to Mathlib). A set of reals is open in the book's sense exactly when
it is open for Mathlib's topology on `ℝ`. variant. -/
theorem isOpenReal_iff (O : Set ℝ) : IsOpenReal O ↔ IsOpen O := by
  rw [Metric.isOpen_iff]
  simp only [IsOpenReal, Real.ball_eq_Ioo]

/-- Halbeisen 10.D.interior_closure (mathlib). The interior of `A` is the union of the open subsets of `A`;
this lemma is Mathlib's `interior` in the book's form. -/
theorem interior_eq_sUnion_open {X : Type u} [TopologicalSpace X] (A : Set X) :
    interior A = ⋃₀ {O | IsOpen O ∧ O ⊆ A} := rfl

/-- Halbeisen 10.D.interior_closure (mathlib). The closure of `A` is the intersection of the closed supersets
of `A`; this lemma is Mathlib's `closure` in the book's form. -/
theorem closure_eq_sInter_closed {X : Type u} [TopologicalSpace X] (A : Set X) :
    closure A = ⋂₀ {C | IsClosed C ∧ A ⊆ C} := rfl

/-- Halbeisen 10.D.base. A family `B` of open sets is a base when every nonempty open set is the union of a
subfamily of `B`. variant: bridge `isBase_iff_isTopologicalBasis` to Mathlib's `IsTopologicalBasis`. -/
def IsBase {X : Type u} [TopologicalSpace X] (B : Set (Set X)) : Prop :=
  (∀ O ∈ B, IsOpen O) ∧ ∀ O : Set X, IsOpen O → O.Nonempty → ∃ F ⊆ B, O = ⋃₀ F

/-- Halbeisen 10.D.base (bridge to Mathlib). A family is a base in the book's sense exactly when it is a
topological basis in Mathlib's sense. variant. -/
theorem isBase_iff_isTopologicalBasis {X : Type u} [TopologicalSpace X] (B : Set (Set X)) :
    IsBase B ↔ TopologicalSpace.IsTopologicalBasis B := by
  constructor
  · rintro ⟨hB, hF⟩
    refine ⟨?_, ?_, ?_⟩
    · rintro t₁ ht₁ t₂ ht₂ x ⟨hx₁, hx₂⟩
      obtain ⟨F, hFB, hEq⟩ := hF (t₁ ∩ t₂) ((hB t₁ ht₁).inter (hB t₂ ht₂)) ⟨x, hx₁, hx₂⟩
      have hxF : x ∈ ⋃₀ F := hEq ▸ ⟨hx₁, hx₂⟩
      obtain ⟨t₃, ht₃F, hxt₃⟩ := Set.mem_sUnion.1 hxF
      exact ⟨t₃, hFB ht₃F, hxt₃, hEq ▸ subset_sUnion_of_mem ht₃F⟩
    · refine Set.eq_univ_of_forall fun x => ?_
      obtain ⟨F, hFB, hEq⟩ := hF univ isOpen_univ ⟨x, mem_univ x⟩
      have hxF : x ∈ ⋃₀ F := hEq ▸ mem_univ x
      obtain ⟨O, hO, hxO⟩ := Set.mem_sUnion.1 hxF
      exact Set.mem_sUnion.2 ⟨O, hFB hO, hxO⟩
    · refine le_antisymm (le_generateFrom fun t ht => hB t ht) ?_
      intro U hU
      by_cases hne : U.Nonempty
      · obtain ⟨F, hFB, hEq⟩ := hF U hU hne
        rw [hEq]
        exact @isOpen_sUnion X (TopologicalSpace.generateFrom B) F fun t ht =>
          TopologicalSpace.isOpen_generateFrom_of_mem (hFB ht)
      · rw [Set.not_nonempty_iff_eq_empty.1 hne]
        exact @isOpen_empty X (TopologicalSpace.generateFrom B)
  · intro hT
    refine ⟨fun O hO => hT.isOpen hO, fun O hO hne => ?_⟩
    exact ⟨{s ∈ B | s ⊆ O}, fun _ h => h.1, hT.open_eq_sUnion' hO⟩

/-- Halbeisen 10.D.generated_topology (mathlib). When `B` is a base of a topology, that topology is the one
generated by `B`, Mathlib's `TopologicalSpace.generateFrom B`. -/
theorem eq_generateFrom_of_isBase {X : Type u} [t : TopologicalSpace X] {B : Set (Set X)}
    (h : IsBase B) : t = TopologicalSpace.generateFrom B :=
  ((isBase_iff_isTopologicalBasis B).1 h).eq_generateFrom

/-! ### Dense, nowhere dense, meagre and Baire sets -/

/-- Halbeisen 10.D.dense. A set `A` is dense when it meets every nonempty open set. The book's wording
"every open set" is read as "every nonempty open set", since the empty set cannot be met. variant: bridge
`isDenseSet_iff` to Mathlib's `Dense`. -/
def IsDenseSet {X : Type u} [TopologicalSpace X] (A : Set X) : Prop :=
  ∀ O : Set X, IsOpen O → O.Nonempty → (A ∩ O).Nonempty

/-- Halbeisen 10.D.dense (bridge to Mathlib). A set is dense in the book's sense exactly when it is
Mathlib-dense. variant. -/
theorem isDenseSet_iff {X : Type u} [TopologicalSpace X] (A : Set X) : IsDenseSet A ↔ Dense A := by
  rw [dense_iff_inter_open]
  constructor
  · intro h U hU hne
    obtain ⟨x, hx⟩ := h U hU hne
    exact ⟨x, hx.2, hx.1⟩
  · intro h O hO hne
    obtain ⟨x, hx⟩ := h O hO hne
    exact ⟨x, hx.2, hx.1⟩

/-- Halbeisen 10.D.nowhere_dense. A set `A` is nowhere dense when its complement contains an open dense set.
variant: bridge `isNowhereDenseSet_iff` to Mathlib's `IsNowhereDense` (the interior of the closure is empty). -/
def IsNowhereDenseSet {X : Type u} [TopologicalSpace X] (A : Set X) : Prop :=
  ∃ O : Set X, IsOpen O ∧ IsDenseSet O ∧ O ⊆ Aᶜ

/-- Halbeisen 10.D.nowhere_dense (bridge to Mathlib). A set is nowhere dense in the book's sense exactly when
Mathlib's `IsNowhereDense` holds of it. variant. -/
theorem isNowhereDenseSet_iff {X : Type u} [TopologicalSpace X] (A : Set X) :
    IsNowhereDenseSet A ↔ IsNowhereDense A := by
  unfold IsNowhereDense
  rw [interior_eq_empty_iff_dense_compl]
  constructor
  · rintro ⟨O, hO, hd, hsub⟩
    rw [isDenseSet_iff] at hd
    have hsubO : O ⊆ (closure A)ᶜ := by
      intro x hx hxc
      have hdisj : Disjoint A O := Set.disjoint_left.2 fun a ha haO => hsub haO ha
      exact (Set.disjoint_left.1 (hdisj.closure_left hO)) hxc hx
    exact Dense.mono hsubO hd
  · intro hd
    refine ⟨(closure A)ᶜ, isClosed_closure.isOpen_compl, (isDenseSet_iff _).2 hd, ?_⟩
    exact compl_subset_compl.2 subset_closure

/-- Halbeisen 10.D.meagre. A set `A` is meagre when it is the union of a family of nowhere dense sets whose
index set is `Set.Countable` (finite or countably infinite). variant: bridge `isMeagreSet_iff` to Mathlib's
`IsMeagre`. -/
def IsMeagreSet {X : Type u} [TopologicalSpace X] (A : Set X) : Prop :=
  ∃ S : Set (Set X), (∀ N ∈ S, IsNowhereDenseSet N) ∧ S.Countable ∧ A = ⋃₀ S

/-- Halbeisen 10.D.meagre (bridge to Mathlib). A set is meagre in the book's sense exactly when Mathlib's
`IsMeagre` holds of it. variant. -/
theorem isMeagreSet_iff {X : Type u} [TopologicalSpace X] (A : Set X) :
    IsMeagreSet A ↔ IsMeagre A := by
  unfold IsMeagreSet
  rw [isMeagre_iff_eq_countable_union_isNowhereDense]
  simp only [isNowhereDenseSet_iff]

/-- Halbeisen 10.D.baire_property. A set `A` has the Baire property when some open set `O` makes the
symmetric difference `O △ A` meagre. new. -/
def HasBaireProperty {X : Type u} [TopologicalSpace X] (A : Set X) : Prop :=
  ∃ O : Set X, IsOpen O ∧ IsMeagreSet (symmDiff O A)

/-- Halbeisen 10.D.baire_property (basic API). Every open set has the Baire property (the symmetric
difference with itself is empty, which is meagre). new. -/
theorem hasBaireProperty_of_isOpen {X : Type u} [TopologicalSpace X] {A : Set X} (hA : IsOpen A) :
    HasBaireProperty A :=
  ⟨A, hA, by
    rw [symmDiff_self]
    exact ⟨∅, by simp, by simp, by simp⟩⟩

/-- Halbeisen 10.D.baire_property (basic API). Every meagre set has the Baire property (take the empty
open set, whose symmetric difference with `A` is `A`). new. -/
theorem hasBaireProperty_of_isMeagreSet {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : IsMeagreSet A) : HasBaireProperty A :=
  ⟨∅, isOpen_empty, by
    have h : symmDiff (∅ : Set X) A = A := bot_symmDiff A
    rw [h]
    exact hA⟩

/-! ### The Ellentuck topology on `[ω]^ω` -/

/-- Halbeisen 10.D.ellentuck_topology (carrier). The space `[ω]^ω` of infinite subsets of `ω`, as a type
synonym of the subtype, so that its topology is an instance on this type and not on `Set ℕ`. new. -/
def EllentuckSpace : Type := {x : Set ℕ // x.Infinite}

/-- Halbeisen 10.D.ellentuck_topology (typed map). The infinite set `x` as a point of `EllentuckSpace`. new. -/
def toEllentuck (x : Set ℕ) (hx : x.Infinite) : EllentuckSpace :=
  (⟨x, hx⟩ : {x : Set ℕ // x.Infinite})

/-- Halbeisen 10.D.ellentuck_topology (the subset of the space given by a family of sets). For a family
`A ⊆ [ω]^ω`, the set of points of `EllentuckSpace` lying in `A`. new. -/
def ellentuckSet (A : Set (Set ℕ)) : Set EllentuckSpace :=
  {x | Subtype.val x ∈ A}

/-- Halbeisen 10.D.basic_set_notation. For a finite `s` and a set `x`, `[s, x]^ω` is the set of infinite `z`
with `s ⊆ z ⊆ s ∪ x`. The book uses it only when `x` is infinite and `s` lies below `x` (see `IsBasicPair`);
this definition does not require those side conditions. new. -/
def basicOpen (s : Finset ℕ) (x : Set ℕ) : Set (Set ℕ) :=
  {z | z ∈ infSubsets (univ : Set ℕ) ∧ (s : Set ℕ) ⊆ z ∧ z ⊆ (s : Set ℕ) ∪ x}

/-- Halbeisen 10.D.basic_set_notation (side conditions). The pair `(s, x)` is admissible when `x` is an
infinite subset of `ω` and every element of `s` is below every element of `x` (the book's `max(s) < min(x)`,
or `⋃s < ⋂x`). new. -/
def IsBasicPair (s : Finset ℕ) (x : Set ℕ) : Prop :=
  x ∈ infSubsets (univ : Set ℕ) ∧ ∀ a ∈ s, ∀ b ∈ x, a < b

/-- Halbeisen 10.D.basic_family. The basic family `ℬ`: the sets `[s, x]^ω` for admissible pairs `(s, x)`.
new. -/
def basicFamily : Set (Set (Set ℕ)) :=
  {B | ∃ s : Finset ℕ, ∃ x : Set ℕ, IsBasicPair s x ∧ B = basicOpen s x}

/-- Halbeisen 10.D.ellentuck_topology. The Ellentuck topology on `[ω]^ω` is the topology generated by the
basic family `ℬ` (the sets `[s, x]^ω` viewed as subsets of `EllentuckSpace`). new. Basic API: the basic sets
are open (`isOpen_ellentuckSet_of_mem_basicFamily`). The book's description of the open sets as unions of
subfamilies of `ℬ` needs that `ℬ` is closed under nonempty finite intersections, which is the book's
exercise and is not proved here. -/
instance : TopologicalSpace EllentuckSpace :=
  TopologicalSpace.generateFrom {U | ∃ B ∈ basicFamily, U = ellentuckSet B}

/-- Halbeisen 10.D.ellentuck_topology (basic API). Every member of `ℬ`, viewed in the Ellentuck space, is
open. new. -/
theorem isOpen_ellentuckSet_of_mem_basicFamily {B : Set (Set ℕ)} (hB : B ∈ basicFamily) :
    IsOpen (ellentuckSet B) :=
  TopologicalSpace.isOpen_generateFrom_of_mem ⟨B, hB, rfl⟩

/-- Halbeisen 10.D.ellentuck_topology (basic API). For an admissible pair `(s, x)`, the set of points of the
Ellentuck space in `[s, x]^ω` is open. new. -/
theorem isOpen_ellentuckSet_basicOpen {s : Finset ℕ} {x : Set ℕ} (h : IsBasicPair s x) :
    IsOpen (ellentuckSet (basicOpen s x)) :=
  isOpen_ellentuckSet_of_mem_basicFamily ⟨s, x, h, rfl⟩

/-- Halbeisen 10.D.meagre_in_basic_open. `A` counts as meagre inside `[s, x]^ω` when the part of `A` lying in
that set is meagre in the Ellentuck topology. The book uses it for `A ⊆ [ω]^ω` and an admissible `(s, x)`;
the definition does not require either (see `IsBasicPair`). new. -/
def IsMeagreIn (A : Set (Set ℕ)) (s : Finset ℕ) (x : Set ℕ) : Prop :=
  IsMeagreSet (ellentuckSet (A ∩ basicOpen s x))

/-- Halbeisen 10.D.meagre_union. For a set `A ⊆ [ω]^ω`, `M` is the union of all basic open sets `[s, x]^ω`
(with `(s, x)` admissible) in which `A` is meagre. new. -/
def meagreUnion (A : Set (Set ℕ)) : Set (Set ℕ) :=
  ⋃₀ {B | ∃ s : Finset ℕ, ∃ x : Set ℕ, IsBasicPair s x ∧ IsMeagreIn A s x ∧ B = basicOpen s x}

/-! ### Completely Ramsey sets and the ideal `𝓡₀` -/

/-- Halbeisen 10.D.colouring_set. For a two-colouring `π` of `[ω]^ω` (a total function `Set ℕ → Fin 2`),
`C_π` is the set of infinite `x ⊆ ω` with `π x = 1`. new. -/
def colouringSet (π : Set ℕ → Fin 2) : Set (Set ℕ) :=
  {x | x ∈ infSubsets (univ : Set ℕ) ∧ π x = 1}

/-- Halbeisen 10.D.colouring_set (membership). `x ∈ C_π` exactly when `x` is infinite and `π x = 1`. new. -/
theorem mem_colouringSet_iff (π : Set ℕ → Fin 2) (x : Set ℕ) :
    x ∈ colouringSet π ↔ x ∈ infSubsets (univ : Set ℕ) ∧ π x = 1 :=
  Iff.rfl

/-- Halbeisen 10.D.completely_ramsey. A set `C ⊆ [ω]^ω` is completely Ramsey when for every admissible
`[s, x]^ω` some infinite `y ⊆ x` has `[s, y]^ω ⊆ C` or `[s, y]^ω ∩ C = ∅`. new. -/
def IsCompletelyRamsey (C : Set (Set ℕ)) : Prop :=
  ∀ (s : Finset ℕ) (x : Set ℕ), IsBasicPair s x →
    ∃ y ∈ infSubsets x, basicOpen s y ⊆ C ∨ basicOpen s y ∩ C = ∅

/-- Halbeisen 10.D.completely_ramsey. A set `C ⊆ [ω]^ω` is completely Ramsey-null when for every admissible
`[s, x]^ω` some infinite `y ⊆ x` has `[s, y]^ω ∩ C = ∅`. new. -/
def IsCompletelyRamseyNull (C : Set (Set ℕ)) : Prop :=
  ∀ (s : Finset ℕ) (x : Set ℕ), IsBasicPair s x → ∃ y ∈ infSubsets x, basicOpen s y ∩ C = ∅

/-- Halbeisen 10.D.completely_ramsey (basic API). A completely Ramsey-null set is completely Ramsey: the
second alternative holds at every stage. new. -/
theorem IsCompletelyRamseyNull.isCompletelyRamsey {C : Set (Set ℕ)} (h : IsCompletelyRamseyNull C) :
    IsCompletelyRamsey C := by
  intro s x hx
  obtain ⟨y, hy, hdisj⟩ := h s x hx
  exact ⟨y, hy, Or.inr hdisj⟩

/-- Halbeisen 10.D.ramsey_null_sets. `𝓡₀` is the collection of all subsets of `[ω]^ω` that are completely
Ramsey-null. new. -/
def ramseyNullIdeal : Set (Set (Set ℕ)) :=
  {C | C ⊆ infSubsets (univ : Set ℕ) ∧ IsCompletelyRamseyNull C}

/-- Halbeisen 10.D.ramsey_null_sets (membership). A set of subsets of `[ω]^ω` lies in `𝓡₀` exactly when it is
completely Ramsey-null. new. -/
theorem mem_ramseyNullIdeal {C : Set (Set ℕ)} :
    C ∈ ramseyNullIdeal ↔ C ⊆ infSubsets (univ : Set ℕ) ∧ IsCompletelyRamseyNull C :=
  Iff.rfl

/-- Halbeisen 10.D.ramsey_null_sets (basic API). For an infinite `x ⊆ ω` the singleton `{x}` lies in `𝓡₀`:
remove from `x'` a point of `x` outside `s`. -/
private theorem singleton_mem_ramseyNullIdeal_aux {x : Set ℕ} (hx : x ∈ infSubsets (univ : Set ℕ)) :
    ({x} : Set (Set ℕ)) ∈ ramseyNullIdeal := by
  refine ⟨singleton_subset_iff.2 hx, ?_⟩
  rw [mem_infSubsets_nat] at hx
  rintro s x' ⟨hx', -⟩
  rw [mem_infSubsets_nat] at hx'
  obtain ⟨b, hbx, hbs⟩ := (hx.2.sdiff s.finite_toSet).nonempty
  refine ⟨x' \ {b}, (mem_infSubsets_nat _ _).2 ⟨sdiff_subset, hx'.2.sdiff (finite_singleton b)⟩, ?_⟩
  rw [eq_empty_iff_forall_notMem]
  rintro z ⟨⟨-, -, hzsub⟩, hz⟩
  rw [mem_singleton_iff] at hz
  subst hz
  rcases hzsub hbx with h | h
  · exact hbs h
  · exact h.2 rfl

/-- Halbeisen 10.D.ramsey_null_sets (basic API). The whole of `[ω]^ω` is not in `𝓡₀`. -/
private theorem infSubsets_univ_notMem_ramseyNullIdeal_aux :
    infSubsets (univ : Set ℕ) ∉ ramseyNullIdeal := by
  rintro ⟨-, h⟩
  obtain ⟨y, hy, hempty⟩ :=
    h ∅ univ ⟨(mem_infSubsets_nat _ _).2 ⟨subset_rfl, infinite_univ⟩, by simp⟩
  have hy' : y ∈ infSubsets (univ : Set ℕ) :=
    (mem_infSubsets_nat _ _).2 ⟨subset_univ y, ((mem_infSubsets_nat _ _).1 hy).2⟩
  have hmem : y ∈ basicOpen ∅ y ∩ infSubsets (univ : Set ℕ) := ⟨⟨hy', by simp, by simp⟩, hy'⟩
  rw [hempty] at hmem
  exact hmem

/-- Halbeisen 10.D.covering_number (basic API). The family of singletons `{x}`, `x ∈ [ω]^ω`: it lies in `𝓡₀` and its union is `[ω]^ω`. -/
private def singletonFamily : Set (Set (Set ℕ)) :=
  (fun x => ({x} : Set (Set ℕ))) '' infSubsets (univ : Set ℕ)

/-- Halbeisen 10.D.ramsey_null_sets (basic API). The singletons of `[ω]^ω` lie in `𝓡₀`. -/
private theorem singletonFamily_subset : singletonFamily ⊆ ramseyNullIdeal := by
  rintro _ ⟨x, hx, rfl⟩
  exact singleton_mem_ramseyNullIdeal_aux hx

/-- Halbeisen 10.D.covering_number (basic API). The singletons of `[ω]^ω` cover `[ω]^ω`. -/
private theorem sUnion_singletonFamily : ⋃₀ singletonFamily = infSubsets (univ : Set ℕ) := by
  rw [singletonFamily, sUnion_image]
  exact biUnion_of_singleton _

/-- Halbeisen 10.D.additivity. `add(𝓡₀)` is the least cardinality of a family of sets from `𝓡₀` whose union is
not in `𝓡₀`. new (a `sInf`; the minimum is attained, `ramseyNullAdditivity_exists_witness`). -/
noncomputable def ramseyNullAdditivity : Cardinal.{0} :=
  sInf {κ | ∃ 𝒞 : Set (Set (Set ℕ)), 𝒞 ⊆ ramseyNullIdeal ∧ ⋃₀ 𝒞 ∉ ramseyNullIdeal ∧ #𝒞 = κ}

/-- Halbeisen 10.D.additivity (basic API). Every family of sets from `𝓡₀` whose union is outside `𝓡₀` has at
least `add(𝓡₀)` members. new. -/
theorem ramseyNullAdditivity_le_of_witness {𝒞 : Set (Set (Set ℕ))} (h𝒞 : 𝒞 ⊆ ramseyNullIdeal)
    (hU : ⋃₀ 𝒞 ∉ ramseyNullIdeal) : ramseyNullAdditivity ≤ #𝒞 :=
  csInf_le' ⟨𝒞, h𝒞, hU, rfl⟩

/-- Halbeisen 10.D.additivity (basic API). The value `add(𝓡₀)` is attained: some family of members of `𝓡₀`
with union outside `𝓡₀` has exactly `add(𝓡₀)` members (the family of singletons shows the defining set is
nonempty). new. -/
theorem ramseyNullAdditivity_exists_witness :
    ∃ 𝒞 : Set (Set (Set ℕ)), 𝒞 ⊆ ramseyNullIdeal ∧ ⋃₀ 𝒞 ∉ ramseyNullIdeal ∧
      #𝒞 = ramseyNullAdditivity := by
  unfold ramseyNullAdditivity
  have hne : Set.Nonempty {κ : Cardinal.{0} | ∃ 𝒞 : Set (Set (Set ℕ)), 𝒞 ⊆ ramseyNullIdeal ∧
      ⋃₀ 𝒞 ∉ ramseyNullIdeal ∧ #𝒞 = κ} :=
    ⟨_, singletonFamily, singletonFamily_subset,
      by rw [sUnion_singletonFamily]; exact infSubsets_univ_notMem_ramseyNullIdeal_aux, rfl⟩
  exact csInf_mem hne

/-- Halbeisen 10.D.covering_number. `cov(𝓡₀)` is the least cardinality of a family of sets from `𝓡₀` whose
union is all of `[ω]^ω`. new (a `sInf`; the minimum is attained, `ramseyNullCovering_exists_witness`). -/
noncomputable def ramseyNullCovering : Cardinal.{0} :=
  sInf {κ | ∃ 𝒞 : Set (Set (Set ℕ)), 𝒞 ⊆ ramseyNullIdeal ∧ ⋃₀ 𝒞 = infSubsets (univ : Set ℕ) ∧ #𝒞 = κ}

/-- Halbeisen 10.D.covering_number (basic API). Every family of sets from `𝓡₀` covering `[ω]^ω` has at least
`cov(𝓡₀)` members. new. -/
theorem ramseyNullCovering_le_of_witness {𝒞 : Set (Set (Set ℕ))} (h𝒞 : 𝒞 ⊆ ramseyNullIdeal)
    (hU : ⋃₀ 𝒞 = infSubsets (univ : Set ℕ)) : ramseyNullCovering ≤ #𝒞 :=
  csInf_le' ⟨𝒞, h𝒞, hU, rfl⟩

/-- Halbeisen 10.D.covering_number (basic API). The value `cov(𝓡₀)` is attained: some family of members of
`𝓡₀` covering `[ω]^ω` has exactly `cov(𝓡₀)` members (the family of singletons shows the defining set is
nonempty). new. -/
theorem ramseyNullCovering_exists_witness :
    ∃ 𝒞 : Set (Set (Set ℕ)), 𝒞 ⊆ ramseyNullIdeal ∧ ⋃₀ 𝒞 = infSubsets (univ : Set ℕ) ∧
      #𝒞 = ramseyNullCovering := by
  unfold ramseyNullCovering
  have hne : Set.Nonempty {κ : Cardinal.{0} | ∃ 𝒞 : Set (Set (Set ℕ)), 𝒞 ⊆ ramseyNullIdeal ∧
      ⋃₀ 𝒞 = infSubsets (univ : Set ℕ) ∧ #𝒞 = κ} :=
    ⟨_, singletonFamily, singletonFamily_subset, sUnion_singletonFamily, rfl⟩
  exact csInf_mem hne

/-! ### Analytic subsets of `[ω]^ω` -/

/-- Halbeisen 10 (analytic sets, used in the chapter's notes without a definition). The point of Cantor
space `ℕ → Fin 2` coding `x ⊆ ω`: its characteristic function (the book's `^ω 2`). new. -/
noncomputable def cantorPointOfSet (x : Set ℕ) : ℕ → Fin 2 :=
  open scoped Classical in fun n => if n ∈ x then 1 else 0

/-- Halbeisen 10 (analytic sets). A family `A ⊆ [ω]^ω` is analytic when the set of characteristic functions
of its members is an analytic subset of Cantor space `ℕ → Fin 2` (the usual topology on `[ω]^ω`, not the
Ellentuck topology). The book uses the notion without defining it; this is the standard one. mathlib:
Mathlib's `MeasureTheory.AnalyticSet` (empty, or a continuous image of Baire space). -/
def IsAnalyticSet (A : Set (Set ℕ)) : Prop :=
  MeasureTheory.AnalyticSet (cantorPointOfSet '' A)

/-! ### The generalised Suslin operation -/

/-- Halbeisen 10.D.generalised_suslin_operation (`f | n`). The first `n` terms of a sequence `f : ℕ → α`, as a
finite sequence (a Lean list of length `n`). new. -/
def seqPrefix {α : Type u} (f : ℕ → α) (n : ℕ) : List α :=
  List.ofFn fun i : Fin n => f i

/-- Halbeisen 10.D.generalised_suslin_operation. For a family `Q` of sets indexed by the finite sequences from
`α` (the set `seq(κ)`, with `κ` the cardinality of `α`, as `List α`), the operation gives the union over all
infinite sequences `f : ℕ → α` of the intersections `⋂ₙ Q (f | n)`. new. -/
def generalisedSuslin {α : Type u} (Q : List α → Set (Set ℕ)) : Set (Set ℕ) :=
  ⋃ f : ℕ → α, ⋂ n : ℕ, Q (seqPrefix f n)

/-- Halbeisen 10.D.suslin_operation. The Suslin operation `𝒜_ω` is the generalised operation for `α = ℕ`
(`ω` is `ℕ`). new. -/
def suslinOperation (Q : List ℕ → Set (Set ℕ)) : Set (Set ℕ) :=
  generalisedSuslin Q

end Halbeisen
