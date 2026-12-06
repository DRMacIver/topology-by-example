/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib
import Halbeisen.Glossary.Basic
import Halbeisen.Glossary.Ch03
import Halbeisen.Glossary.Ch06
import Halbeisen.Glossary.Ch04
import Halbeisen.Glossary.Ch09
import Halbeisen.Glossary.Ch10
import Halbeisen.Glossary.Ch11
import Halbeisen.Glossary.Ch14
import Halbeisen.Glossary.Ch15

/-!
# Halbeisen glossary, Chapter 18: Combining forcing notions

This file gives the glossary of Chapter 18. It defines forcing notions in the chapter's sense (a
preordered set with a smallest condition), the product of two forcing notions, the product of an
arbitrary family, the support of a product condition and the finite support product, the several
Cohen forcing notions with their products, the forcing notion `Q_𝒰` built from a family `𝒰` and
the forcing notion `Q_I` built from an ideal `I`, together with the notions of non-triviality and
of boolean combinations of an independent family. The mad family, almost homogeneous and
independent family notions are those of Chapters 4 and 9, reused without change.

Conventions fixed by the chapter's opening paragraphs and section openings:

* A forcing notion is a preorder with a smallest condition. The definition `ForcingNotion` bundles
  the preorder with a chosen smallest condition `zero`, as the book's triple `(P, ≤, 𝟎)` does. The
  chapter drops the requirement that every condition has two incompatible extensions, so this is not
  Chapter 15's `IsForcingNotion`.
* The order is the forcing order: `p ≤ q` says that `q` is stronger than `p`, that is, `q` extends
  `p`. Products carry the pointwise order.
* `ω` is `ℕ`. A finite subset of `S` is a `Finset`, and `fin(S)` is `Halbeisen.finSets S`. Members of
  `P(ω)` and of `[ω]^ω` are `Set ℕ`.
* An empty intersection of sets of naturals is `ω` (Mathlib's `⋂₀ ∅ = univ`), and an empty union is
  `∅`.
* A family indexed by a cardinal `κ` is indexed by a type `ι` of that cardinality. The canonical
  choice is `κ.out`, as in Chapter 15. The book's standing assumption `κ ≠ 0` is not built into
  `ForcingNotion.pi`; see the dropped-conditions file.
* Cohen forcing `C = (Fn(ω, 2), ⊆)` as this chapter writes it is `CohenFn = FnPoset ℕ (Fin 2)`,
  with forcing notion `cohenFnForcing`; the power `C^o` is built from it. Chapter 15's
  `CohenForcing`, indexed by `1.out × ℕ`, is order isomorphic to it (`cohenForcingOrderIso`). The
  book identifies four posets with the name `C` (`C`, `C̄`, `C(ω)`, `C̄(ω)`) up to equivalence. Each
  is given its own name here. The equivalence `≈` of forcing notions is defined through generic
  extensions and is not formalized; where the book proves an equivalence by a dense embedding,
  statements use Chapter 15's `IsDenseEmbedding` or an order isomorphism.
* The ordinal index of the Cohen products `C_o` and `C^o` is `o : Ordinal.{u}`, indexed by
  `o.ToType`. Universes are general: a forcing notion `P : Type u` is allowed, and the Cohen posets
  live in `Type` or `Type u` as stated on each declaration.
* `𝒰` and `I` are families of subsets of `ω`, given as `Set (Set ℕ)`. The book's `𝒰` (a generic
  ultrafilter) and its ideal `I` are not assumed by the definitions; see the dropped-conditions file.
* The mad family notion `IsMADFamily` and the mad number `almostDisjointNumber` (Chapter 9),
  `IsAlmostHomogeneous` (Chapter 4), and `IsIndependentFamily` (Chapter 9) are reused; no new
  declaration is made for them. Other notions the chapter uses come from earlier glossaries as well:
  `CCC` (Chapter 14), `IsDenseEmbedding` (Chapter 15), `IsIdealOverOmega` (Chapter 6),
  `IsRamseyUltrafilter` (Chapter 11), `AlmostSubset` (Chapter 9) and forcing antichains (Chapter 6).
* The support `supportOf` is the literal set of indices where a condition differs from the smallest
  condition. Since forcing notions are only preorders, a condition below `𝟎` need not equal `𝟎`, so
  monotonicity of the support needs the extra hypothesis that `𝟎` is the only condition below `𝟎`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

universe u v w

/-- Halbeisen 18.D.forcing_notion. New: a forcing notion is a preorder `P` together with a smallest
condition `zero`, every condition being an extension of it. The book's triple `(P, ≤, 𝟎)` is `P`
with a value of `ForcingNotion P`. The definition does not ask for incompatible extensions above
each condition, which is the difference from Chapter 15's `IsForcingNotion`. -/
structure ForcingNotion (P : Type u) [Preorder P] : Type u where
  /-- The smallest condition `𝟎`. -/
  zero : P
  /-- Every condition is an extension of the smallest one. -/
  zero_le : ∀ p : P, zero ≤ p

/-- Halbeisen 18.D.product_two. Variant: the product `P₀ × P₁` carries Mathlib's product preorder,
whose order is the book's `p₀ ≤ q₀ ∧ p₁ ≤ q₁`, and its smallest condition is `⟨𝟎₀, 𝟎₁⟩`. The bridge
is `ForcingNotion.prod_le_iff`. -/
def ForcingNotion.prod {P : Type u} {Q : Type v} [Preorder P] [Preorder Q]
    (hP : ForcingNotion P) (hQ : ForcingNotion Q) : ForcingNotion (P × Q) where
  zero := (hP.zero, hQ.zero)
  zero_le p := ⟨hP.zero_le p.1, hQ.zero_le p.2⟩

/-- Halbeisen 18.D.product_two. Variant: bridge to Mathlib's product order. The two conditions
are compared coordinatewise. -/
theorem ForcingNotion.prod_le_iff {P : Type u} {Q : Type v} [Preorder P] [Preorder Q] (p q : P × Q) :
    p ≤ q ↔ p.1 ≤ q.1 ∧ p.2 ≤ q.2 :=
  Iff.rfl

/-- Halbeisen 18.D.product_general. Variant: the product `∏_{i ∈ ι} P i` is the dependent function
type `∀ i, P i`, with Mathlib's pointwise preorder and the smallest condition `i ↦ 𝟎_i`. The index
type `ι` plays the role of the book's `κ`. The book assumes `κ ≠ 0`, which this definition does not
need; see the dropped-conditions file. -/
def ForcingNotion.pi {ι : Type u} {P : ι → Type v} [∀ i, Preorder (P i)]
    (hP : ∀ i, ForcingNotion (P i)) : ForcingNotion (∀ i, P i) where
  zero := fun i => (hP i).zero
  zero_le p := fun i => (hP i).zero_le (p i)

/-- Halbeisen 18.D.product_general. Variant: bridge to Mathlib's pointwise order, the book's
`p ≤ q` iff `p α ≤ q α` for every index `α`. -/
theorem ForcingNotion.pi_le_iff {ι : Type u} {P : ι → Type v} [∀ i, Preorder (P i)]
    (p q : ∀ i, P i) : p ≤ q ↔ ∀ i, p i ≤ q i :=
  Iff.rfl

/-- Halbeisen 18.D.support. New: the support of a condition `p` of a product `∏ P i` is the set of
indices at which `p i` differs from the smallest condition of the factor `P i`. Mathlib's
`Function.support` is relative to a fixed zero, not to the forcing zero, so there is no bridge to it.
-/
def supportOf {ι : Type u} {P : ι → Type v} [∀ i, Preorder (P i)]
    (hP : ∀ i, ForcingNotion (P i)) (p : ∀ i, P i) : Set ι :=
  {i | p i ≠ (hP i).zero}

/-- Halbeisen 18.D.support (basic API). An index lies in the support exactly when the condition is
not the smallest one there. New. -/
theorem mem_supportOf_iff {ι : Type u} {P : ι → Type v} [∀ i, Preorder (P i)]
    (hP : ∀ i, ForcingNotion (P i)) (p : ∀ i, P i) (i : ι) :
    i ∈ supportOf hP p ↔ p i ≠ (hP i).zero :=
  Iff.rfl

/-- Halbeisen 18.D.finite_support_product. New: the finite support product of the forcing notions
`P i` is the type of conditions of `∏ P i` whose support is finite. Its order is the product order
restricted to these conditions. Mathlib's `DFinsupp` measures support against an additive zero, not
the forcing zero, so there is no bridge to it. -/
def FiniteSupportProd {ι : Type u} {P : ι → Type v} [∀ i, Preorder (P i)]
    (hP : ∀ i, ForcingNotion (P i)) : Type (max u v) :=
  {p : ∀ i, P i // (supportOf hP p).Finite}

/-- Halbeisen 18.D.finite_support_product. New: the order on a finite support product is the
product order of its underlying condition. -/
instance FiniteSupportProd.instPreorder {ι : Type u} {P : ι → Type v} [∀ i, Preorder (P i)]
    (hP : ∀ i, ForcingNotion (P i)) : Preorder (FiniteSupportProd hP) :=
  inferInstanceAs (Preorder {p : ∀ i, P i // (supportOf hP p).Finite})

/-- Halbeisen 18.D.finite_support_product. Variant: the finite support product is a forcing notion,
with the smallest condition of the product, whose support is empty. -/
def finiteSupportForcing {ι : Type u} {P : ι → Type v} [∀ i, Preorder (P i)]
    (hP : ∀ i, ForcingNotion (P i)) : ForcingNotion (FiniteSupportProd hP) where
  zero := ⟨(ForcingNotion.pi hP).zero, by
    show (supportOf hP fun i => (hP i).zero).Finite
    simp [supportOf]⟩
  zero_le p := (ForcingNotion.pi hP).zero_le p.1

/-- Halbeisen 18.D.cohen_variants. New: `PrefixPoset α` is the set of finite sequences with terms in
`α` (Lean lists), ordered by being an initial segment. For a finite sequence, being an initial segment
of another is exactly being a subfunction, so this order is the book's `⊆` on `⋃ₙ ⁿα`. -/
def PrefixPoset (α : Type u) : Type u := List α

/-- Halbeisen 18.D.cohen_variants. New: `s ≤ t` in `PrefixPoset α` says that `s` is an initial
segment of `t`. The bridge is `PrefixPoset.le_iff`. -/
instance PrefixPoset.instPreorder (α : Type u) : Preorder (PrefixPoset α) where
  le s t := List.IsPrefix (s : List α) (t : List α)
  le_refl s := List.prefix_refl (s : List α)
  le_trans s t r h1 h2 := List.IsPrefix.trans h1 h2

/-- Halbeisen 18.D.cohen_variants (basic API). `s ≤ t` in `PrefixPoset α` is the statement that the
list `s` is an initial segment of the list `t`. New. -/
theorem PrefixPoset.le_iff {α : Type u} (s t : PrefixPoset α) :
    s ≤ t ↔ List.IsPrefix (s : List α) (t : List α) :=
  Iff.rfl

/-- Halbeisen 18.D.cohen_variants. New: the forcing notion on `PrefixPoset α` whose smallest
condition is the empty sequence. -/
def prefixForcing (α : Type u) : ForcingNotion (PrefixPoset α) where
  zero := (([] : List α) : PrefixPoset α)
  zero_le _s := List.nil_prefix

/-- Halbeisen 18.D.cohen_variants. Variant of the book's `C̄ = (⋃ₙ ⁿ2, ⊆)`: the finite sequences of
zeros and ones, ordered by initial segment. The type is `PrefixPoset (Fin 2)`. -/
abbrev CohenBar : Type := PrefixPoset (Fin 2)

/-- Halbeisen 18.D.cohen_variants. Variant of the book's `C̄(ω) = (⋃ₙ ⁿω, ⊆)`: the finite sequences
of naturals, ordered by initial segment. The type is `PrefixPoset ℕ`. -/
abbrev CohenBarOmega : Type := PrefixPoset ℕ

/-- Halbeisen 18.D.cohen_variants. Variant of the book's `C(ω) = (Fn(ω, ω), ⊆)`: the finite partial
functions from `ω` to `ω`, which is Chapter 14's `FnPoset ℕ ℕ` with its order. -/
abbrev CohenOmega : Type := FnPoset ℕ ℕ

/-- Halbeisen 18.D.cohen_variants. New: the forcing notion on the finite partial functions `Fn(I, J)`,
with the empty function as smallest condition. -/
def fnForcing (I : Type u) (J : Type v) : ForcingNotion (FnPoset I J) where
  zero := default
  zero_le _p := fun _ hi => absurd rfl hi

/-- Halbeisen 18.D.cohen_variants. Variant: the forcing notion `C(ω)` is `fnForcing ℕ ℕ`. -/
abbrev cohenOmegaForcing : ForcingNotion CohenOmega := fnForcing ℕ ℕ

/-- Halbeisen 18.D.cohen_forcing (basic API). Reindexing finite partial functions along a bijection
of their domains is an isomorphism of the orders of `Fn(I, J)` and `Fn(I', J)`. New. -/
def FnPoset.reindex {I : Type u} {I' : Type w} {J : Type v} (e : I ≃ I') :
    FnPoset I J ≃o FnPoset I' J where
  toFun p := ⟨fun i' => p.1 (e.symm i'), p.2.preimage e.symm.injective.injOn⟩
  invFun q := ⟨fun i => q.1 (e i), q.2.preimage e.injective.injOn⟩
  left_inv p := Subtype.ext (funext fun i => congrArg p.1 (e.symm_apply_apply i))
  right_inv q := Subtype.ext (funext fun i => congrArg q.1 (e.apply_symm_apply i))
  map_rel_iff' {p q} := by
    constructor
    · intro h i
      obtain ⟨j, rfl⟩ := e.symm.surjective i
      exact h j
    · intro h i' hi'
      exact h (e.symm i') hi'

/-- Halbeisen 18.D.cohen_forcing. Variant: the book's literal Cohen forcing `C = (Fn(ω, 2), ⊆)` of
this chapter, the finite partial functions from `ℕ` to `Fin 2` with the order of Chapter 14's
`FnPoset`. It is order isomorphic to Chapter 15's `CohenForcing` by `cohenForcingOrderIso`. -/
abbrev CohenFn : Type := FnPoset ℕ (Fin 2)

/-- Halbeisen 18.D.cohen_forcing. Variant: the forcing notion `C = Fn(ω, 2)` with the empty
function as its smallest condition. -/
abbrev cohenFnForcing : ForcingNotion CohenFn := fnForcing ℕ (Fin 2)

/-- Halbeisen 18.D.cohen_forcing. Variant of Chapter 15's `CohenForcing` (the poset `Fn(1 × ω, 2)`,
with the index set `1.out × ℕ` in place of `ω`): Cohen forcing `C` with the empty function as its
smallest condition. The book's name `C` covers all four Cohen posets, see the conventions of this
file. -/
def cohenForcingNotion : ForcingNotion CohenForcing where
  zero := default
  zero_le _p := fun _ hi => absurd rfl hi

/-- Halbeisen 18.D.cohen_forcing. Bridge: the order of Cohen forcing is the order of the finite
partial functions `Fn(1 × ω, 2)` of Chapter 14, as in Chapter 15. -/
theorem cohenForcingNotion_le_iff (p q : CohenForcing) :
    p ≤ q ↔ CohenPoset.toFn p ≤ CohenPoset.toFn q :=
  Iff.rfl

/-- Halbeisen 18.D.cohen_forcing. Bridge: Chapter 15's `CohenForcing`, indexed by `1.out × ℕ`, is
order isomorphic to `CohenFn = Fn(ω, 2)`, by reindexing along a bijection `1.out × ℕ ≃ ℕ`. -/
noncomputable def cohenForcingOrderIso : CohenForcing ≃o CohenFn :=
  let e : (1 : Cardinal.{0}).out ≃ PUnit.{1} :=
    Classical.choice (Cardinal.eq.1 ((Cardinal.mk_out _).trans Cardinal.mk_punit.symm))
  FnPoset.reindex ((Equiv.prodCongr e (Equiv.refl ℕ)).trans (Equiv.punitProd ℕ))

/-- Halbeisen 18.D.cohen_products_notation. Variant of Chapter 15's `CohenPoset`: for an ordinal
`o`, `C_o = Fn(ω × o, 2)` is the poset of finite partial functions on `ℕ × o.ToType` with values in
`2`, with the order of `FnPoset`. -/
def CohenOrdPoset (o : Ordinal.{u}) : Type u := FnPoset (ℕ × o.ToType) (Fin 2)

/-- Halbeisen 18.D.cohen_products_notation. Variant: the order on `C_o` is the order of `Fn(ω × o, 2)`. -/
instance CohenOrdPoset.instPreorder (o : Ordinal.{u}) : Preorder (CohenOrdPoset o) :=
  inferInstanceAs (Preorder (FnPoset (ℕ × o.ToType) (Fin 2)))

/-- Halbeisen 18.D.cohen_products_notation. Variant: `C_o` has the empty finite partial function as
its smallest condition. -/
instance CohenOrdPoset.instInhabited (o : Ordinal.{u}) : Inhabited (CohenOrdPoset o) :=
  inferInstanceAs (Inhabited (FnPoset (ℕ × o.ToType) (Fin 2)))

/-- Halbeisen 18.D.cohen_products_notation. Variant: the forcing notion `C_o`. -/
def cohenOrdForcing (o : Ordinal.{u}) : ForcingNotion (CohenOrdPoset o) where
  zero := default
  zero_le _p := fun _ hi => absurd rfl hi

/-- Halbeisen 18.D.cohen_products_notation. Bridge: the order of `C_o` is that of the finite partial
functions `Fn(ω × o, 2)` in `FnPoset`. -/
theorem CohenOrdPoset.le_iff_fn (o : Ordinal.{u}) (p q : CohenOrdPoset o) :
    p ≤ q ↔ (p : FnPoset (ℕ × o.ToType) (Fin 2)) ≤ (q : FnPoset (ℕ × o.ToType) (Fin 2)) :=
  Iff.rfl

/-- Halbeisen 18.D.cohen_products_notation. Variant: `C^o` is the finite support product of `o`
copies of Cohen forcing `C = Fn(ω, 2)` (`CohenFn`), indexed by `o.ToType`. A condition is a
function from `o.ToType` to `CohenFn` that is the empty function at all but finitely many indices. -/
abbrev CohenPowerPoset (o : Ordinal.{u}) : Type u :=
  FiniteSupportProd (P := fun _ : o.ToType => CohenFn) (fun _ => cohenFnForcing)

/-- Halbeisen 18.D.cohen_products_notation. Variant: the forcing notion `C^o`, the finite support
product of `o` copies of `cohenFnForcing`. -/
def cohenPowerForcing (o : Ordinal.{u}) : ForcingNotion (CohenPowerPoset o) :=
  finiteSupportForcing (fun _ : o.ToType => cohenFnForcing)

-- Halbeisen 18.D.mad_family: reuse, unchanged, of Chapter 9's `IsAlmostDisjointFamily`, `IsMADFamily`
-- (an infinite almost disjoint family that no almost disjoint family properly extends) and
-- `almostDisjointNumber` (the mad number `𝔞`). Classified new in Chapter 9; no declaration here.

-- Halbeisen 18.D.almost_homogeneous: reuse, unchanged, of Chapter 4's `IsAlmostHomogeneous π n H`,
-- which says that `H` is infinite and that some finite `K` makes `H \ K` homogeneous for `π`.
-- Colourings with `r` colours are functions into `Fin r`. No declaration here.

/-- Halbeisen 18.D.q_u_forcing. New: the underlying type of the forcing notion `Q_𝒰`, the pairs
`⟨s, E⟩` with `s` a finite set of naturals and `E ∈ fin(𝒰)` a finite subfamily of `𝒰`. Dropped:
the book's `𝒰` is an ultrafilter, see the dropped-conditions file. -/
def QUPoset (𝒰 : Set (Set ℕ)) : Type := {x : Finset ℕ × Finset (Set ℕ) // x.2 ∈ finSets 𝒰}

/-- Halbeisen 18.D.q_u_forcing. New: the order `⟨s, E⟩ ≤ ⟨t, F⟩` says that `s ⊆ t`, `E ⊆ F`, and
every natural in `t ∖ s` lies in every member of `E`. -/
abbrev QUPoset.Rel {𝒰 : Set (Set ℕ)} (p q : QUPoset 𝒰) : Prop :=
  p.1.1 ⊆ q.1.1 ∧ p.1.2 ⊆ q.1.2 ∧ ∀ n ∈ q.1.1, n ∉ p.1.1 → ∀ u ∈ p.1.2, n ∈ u

/-- Halbeisen 18.D.q_u_forcing. New: the forcing order of `Q_𝒰`, given by `QUPoset.Rel`. The
bridge is `QUPoset.le_iff`. -/
instance QUPoset.instPreorder (𝒰 : Set (Set ℕ)) : Preorder (QUPoset 𝒰) where
  le := QUPoset.Rel
  le_refl p := ⟨Finset.Subset.refl _, Finset.Subset.refl _, fun n hn hn' => absurd hn hn'⟩
  le_trans p q r hpq hqr := by
    refine ⟨Finset.Subset.trans hpq.1 hqr.1, Finset.Subset.trans hpq.2.1 hqr.2.1, ?_⟩
    intro n hn hnp u hu
    by_cases hq : n ∈ q.1.1
    · exact hpq.2.2 n hq hnp u hu
    · exact hqr.2.2 n hn hq u (hpq.2.1 hu)

/-- Halbeisen 18.D.q_u_forcing (basic API). The order of `Q_𝒰` is the relation `QUPoset.Rel`. New. -/
theorem QUPoset.le_iff {𝒰 : Set (Set ℕ)} (p q : QUPoset 𝒰) : p ≤ q ↔ QUPoset.Rel p q :=
  Iff.rfl

/-- Halbeisen 18.D.q_u_forcing. New: the smallest condition `⟨∅, ∅⟩` of `Q_𝒰`. -/
def QUPoset.zero (𝒰 : Set (Set ℕ)) : QUPoset 𝒰 :=
  ⟨(∅, ∅), by simp [finSets]⟩

/-- Halbeisen 18.D.q_u_forcing. New: `Q_𝒰` is a forcing notion with smallest condition `⟨∅, ∅⟩`. -/
def qUForcing (𝒰 : Set (Set ℕ)) : ForcingNotion (QUPoset 𝒰) where
  zero := QUPoset.zero 𝒰
  zero_le p := by
    refine (QUPoset.le_iff _ _).2 ⟨Finset.empty_subset _, Finset.empty_subset _, ?_⟩
    intro n _ _ u hu
    change u ∈ (∅ : Finset (Set ℕ)) at hu
    simp at hu

/-- Halbeisen 18.D.non_trivial. New: a forcing notion `Q` is non-trivial when some forcing antichain
(Chapter 6's `IsForcingAntichain` for its order) has two distinct members. -/
def IsNonTrivial (Q : Type u) [Preorder Q] : Prop :=
  ∃ A : Set Q, Halbeisen.IsForcingAntichain (· ≤ ·) A ∧ ∃ p ∈ A, ∃ q ∈ A, p ≠ q

/-- Halbeisen 18.D.non_trivial. Bridge: `Q` is non-trivial exactly when it has two distinct
incompatible conditions. -/
theorem isNonTrivial_iff_exists_incompatible (Q : Type u) [Preorder Q] :
    IsNonTrivial Q ↔ ∃ p q : Q, p ≠ q ∧ Halbeisen.Incompatible (· ≤ ·) p q := by
  constructor
  · rintro ⟨A, hA, p, hp, q, hq, hpq⟩
    exact ⟨p, q, hpq, hA p hp q hq hpq⟩
  · rintro ⟨p, q, hpq, hinc⟩
    refine ⟨{p, q}, ?_, p, by simp, q, by simp, hpq⟩
    intro x hx y hy hxy
    rcases hx with rfl | rfl <;> rcases hy with rfl | rfl
    · exact absurd rfl hxy
    · exact hinc
    · exact fun ⟨r, h1, h2⟩ => hinc ⟨r, h2, h1⟩
    · exact absurd rfl hxy

/-- Halbeisen 18.D.non_trivial (sanity check). The notion is not vacuous: the poset `C̄` of finite
zero-one sequences is non-trivial, since the one-term sequences `⟨0⟩` and `⟨1⟩` have no common
extension. New. -/
theorem isNonTrivial_cohenBar : IsNonTrivial CohenBar := by
  refine (isNonTrivial_iff_exists_incompatible _).2
    ⟨([0] : List (Fin 2)), ([1] : List (Fin 2)), fun h => ?_, ?_⟩
  · injection h with h
    exact absurd h (by decide)
  rintro ⟨r, ⟨t₁, rfl⟩, ⟨t₂, h⟩⟩
  simp at h

/-- Halbeisen 18.D.bc_boolean_combinations. New: `booleanCombinations I` is the family of all sets
`(⋂ A) \ (⋃ B)` for finite `A, B ⊆ I` with `A ∩ B = ∅`, where `⋂ ∅ = ω` and `⋃ ∅ = ∅`. Dropped:
the book defines it for an independent family `I`, see the dropped-conditions file. -/
def booleanCombinations (I : Set (Set ℕ)) : Set (Set ℕ) :=
  {x | ∃ A B : Finset (Set ℕ), (A : Set (Set ℕ)) ⊆ I ∧ (B : Set (Set ℕ)) ⊆ I ∧ Disjoint A B ∧
    x = (⋂₀ (A : Set (Set ℕ))) \ ⋃₀ (B : Set (Set ℕ))}

/-- Halbeisen 18.D.bc_boolean_combinations (basic API). Membership in `bc(I)` is the displayed
description, with `A` and `B` finite and disjoint subfamilies of `I`. New. -/
theorem mem_booleanCombinations_iff (I : Set (Set ℕ)) (x : Set ℕ) :
    x ∈ booleanCombinations I ↔ ∃ A B : Finset (Set ℕ), (A : Set (Set ℕ)) ⊆ I ∧
      (B : Set (Set ℕ)) ⊆ I ∧ Disjoint A B ∧ x = (⋂₀ (A : Set (Set ℕ))) \ ⋃₀ (B : Set (Set ℕ)) :=
  Iff.rfl

-- Halbeisen 18.D.independent_family: reuse, unchanged, of Chapter 9's `IsIndependentFamily I`, which
-- says that `I ⊆ [ω]^ω` and that for disjoint finite `I₀, J₀ ⊆ I` the intersection of `I₀` with the
-- complements of `J₀` is infinite. No declaration here.

/-- Halbeisen 18.D.q_i_poset. New: the underlying type of the forcing notion `Q_I`, the pairs
`⟨s, E⟩` with `s` a finite set of naturals and `E ∈ fin(I)` a finite subfamily of `I`. Dropped:
the book takes `I` to be an ideal, see the dropped-conditions file. -/
def QIPoset (I : Set (Set ℕ)) : Type := {x : Finset ℕ × Finset (Set ℕ) // x.2 ∈ finSets I}

/-- Halbeisen 18.D.q_i_poset. New: the order `⟨s, E⟩ ≤ ⟨t, F⟩` says that `s ⊆ t`, `E ⊆ F`, and no
natural in `t ∖ s` lies in a member of `E`. -/
abbrev QIPoset.Rel {I : Set (Set ℕ)} (p q : QIPoset I) : Prop :=
  p.1.1 ⊆ q.1.1 ∧ p.1.2 ⊆ q.1.2 ∧ ∀ n ∈ q.1.1, n ∉ p.1.1 → ∀ u ∈ p.1.2, n ∉ u

/-- Halbeisen 18.D.q_i_poset. New: the forcing order of `Q_I`, given by `QIPoset.Rel`. The bridge is
`QIPoset.le_iff`. -/
instance QIPoset.instPreorder (I : Set (Set ℕ)) : Preorder (QIPoset I) where
  le := QIPoset.Rel
  le_refl p := ⟨Finset.Subset.refl _, Finset.Subset.refl _, fun n hn hn' => absurd hn hn'⟩
  le_trans p q r hpq hqr := by
    refine ⟨Finset.Subset.trans hpq.1 hqr.1, Finset.Subset.trans hpq.2.1 hqr.2.1, ?_⟩
    intro n hn hnp u hu hnu
    by_cases hq : n ∈ q.1.1
    · exact hpq.2.2 n hq hnp u hu hnu
    · exact hqr.2.2 n hn hq u (hpq.2.1 hu) hnu

/-- Halbeisen 18.D.q_i_poset (basic API). The order of `Q_I` is the relation `QIPoset.Rel`. New. -/
theorem QIPoset.le_iff {I : Set (Set ℕ)} (p q : QIPoset I) : p ≤ q ↔ QIPoset.Rel p q :=
  Iff.rfl

/-- Halbeisen 18.D.q_i_poset. New: the smallest condition `⟨∅, ∅⟩` of `Q_I`. -/
def QIPoset.zero (I : Set (Set ℕ)) : QIPoset I :=
  ⟨(∅, ∅), by simp [finSets]⟩

/-- Halbeisen 18.D.q_i_poset. New: `Q_I` is a forcing notion with smallest condition `⟨∅, ∅⟩`. -/
def qIForcing (I : Set (Set ℕ)) : ForcingNotion (QIPoset I) where
  zero := QIPoset.zero I
  zero_le p := by
    refine (QIPoset.le_iff _ _).2 ⟨Finset.empty_subset _, Finset.empty_subset _, ?_⟩
    intro n _ _ u hu
    change u ∈ (∅ : Finset (Set ℕ)) at hu
    simp at hu

end Halbeisen
