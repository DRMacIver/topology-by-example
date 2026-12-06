/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14
import Halbeisen.Glossary.Ch05
import Halbeisen.Ch09.Part1
import Halbeisen.Ch11.Part1

/-!
# `Halbeisen.Ch14`

This module consolidates 23 items of the library, each in its own section, in dependency order:

* `Halbeisen.Ch14.S_fn_order_is_inclusion`: Halbeisen 14.S.fn_order_is_inclusion: the order on finite partial functions is inclusion of graphs
* `Halbeisen.Ch14.S_fn_is_poset`: Halbeisen 14.S.fn_is_poset: the finite partial functions form a partial order
* `Halbeisen.Ch14.S_x_in_dom_open`: Halbeisen 14.S.x_in_dom_open: the sets of finite partial functions whose domain contains a point are open
* `Halbeisen.Ch14.S_x_in_dom_dense`: Halbeisen 14.S.x_in_dom_dense: the finite partial functions defined at a point are dense
* `Halbeisen.Ch14.S_filter_union_is_function`: Halbeisen 14.S.filter_union_is_function: the union of a poset filter of finite partial functions
* `Halbeisen.Ch14.I14_0`: Halbeisen 14.0: generic filters for countably many open dense sets
* `Halbeisen.Ch14.S_ch_implies_ma`: Halbeisen 14.S.ch_implies_ma: the continuum hypothesis implies Martin's Axiom
* `Halbeisen.Ch14.S_ma_omega_provable`: Halbeisen 14.S.ma_omega_provable: Martin's Axiom for countably many dense sets
* `Halbeisen.Ch14.I14_1`: Halbeisen 14.1: a non-ccc poset with no generic filter for an open dense family
* `Halbeisen.Ch14.I14_2`: Halbeisen 14.2: the Δ-system lemma
* `Halbeisen.Ch14.I14_3`: Halbeisen 14.3: the poset of finite partial functions satisfies the chain condition
* `Halbeisen.Ch14.I14_4`: Halbeisen 14.4: the continuum version of Martin's Axiom fails
* `Halbeisen.Ch14.S_ma_implications`: Halbeisen 14.S.ma_implications: the chain MA, MA(σ-centred), MA(countable)
* `Halbeisen.Ch14.I14_5`: Halbeisen 14.5: the pseudo-intersection number under MA(σ-centred)
* `Halbeisen.Ch14.I14_6`: Halbeisen 14.6: coding subfamilies of an almost disjoint family by subsets of ω
* `Halbeisen.Ch14.I14_7`: Halbeisen 14.7: consequences of MA(σ-centred) for powers of the continuum
* `Halbeisen.Ch14.I14_8`: Halbeisen 14.8: a P-point that is not a Q-point under MA(σ-centred)
* `Halbeisen.Ch14.I14_9`: Halbeisen 14.9: many non-isomorphic Ramsey ultrafilters from MA(countable)
* `Halbeisen.Ch14.RR107`: Halbeisen, Related Result 107: MA(σ-centred) and the pseudo-intersection number
* `Halbeisen.Ch14.RR108`: Halbeisen, Related Result 108: MA(countable) and the covering number of the meagre ideal
* `Halbeisen.Ch14.RR109`: Halbeisen, Related Result 109: MA(σ-linked)
* `Halbeisen.Ch14.RR110`: Halbeisen, Related Result 110: magic sets under MA(σ-centred)
* `Halbeisen.Ch14.RR111`: Halbeisen, Related Result 111: Whitehead's problem

The items collected here were written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews them and is responsible for them. This file was assembled by
`tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

section S_fn_order_is_inclusion

/-!
## Halbeisen 14.S.fn_order_is_inclusion: the order on finite partial functions is inclusion of graphs

The item remarks that, if finite partial functions are regarded as sets of ordered pairs, the
forcing order on `Fn(I, J)` is just inclusion. The Lean statement renders a finite partial function
as its graph, the set of pairs `(i, j)` with `p` defined at `i` with value `j`, and says that the
order `p ≤ q` of `FnPoset I J` holds exactly when these graphs are included in one another. No
degenerate-case hypothesis is needed: the empty function has the empty graph.

The graph construction is used only by this statement, so it is a local definition here and not a
glossary entry.
-/

namespace Halbeisen

open Set

universe u v

-- LOCAL DEF
/-- Halbeisen 14.S.fn_order_is_inclusion. The graph of a finite partial function `p : Fn(I, J)`, as
a set of ordered pairs: the pairs `(i, j)` such that `p` is defined at `i` with value `j`. -/
def fnGraph {I : Type u} {J : Type v} (p : FnPoset I J) : Set (I × J) :=
  {x | p.1 x.1 = some x.2}

/-- Halbeisen 14.S.fn_order_is_inclusion. For finite partial functions `p` and `q` regarded as sets
of ordered pairs, `p ≤ q` in the forcing order holds exactly when the graph of `p` is included in the
graph of `q`. -/
theorem fnPoset_le_iff_fnGraph_subset {I : Type u} {J : Type v} (p q : FnPoset I J) :
    p ≤ q ↔ fnGraph p ⊆ fnGraph q := by
  constructor
  · intro h x hx
    -- A pair in the graph of `p` is a point where `p` is defined, so `q` agrees with `p` there.
    have hne : p.1 x.1 ≠ none := by
      rw [show p.1 x.1 = some x.2 from hx]
      exact Option.some_ne_none _
    show q.1 x.1 = some x.2
    rw [← hx]
    exact h x.1 hne
  · intro h i hi
    -- Choose the value `p` takes at `i`; the corresponding pair lies in the graph of `p`.
    obtain ⟨j, hj⟩ := Option.ne_none_iff_exists'.mp hi
    have hmem : (i, j) ∈ fnGraph p := hj
    have hq : (i, j) ∈ fnGraph q := h hmem
    show q.1 i = p.1 i
    rw [hj]
    exact hq

end Halbeisen

end S_fn_order_is_inclusion

section S_fn_is_poset

/-!
## Halbeisen 14.S.fn_is_poset: the finite partial functions form a partial order

This file states the exercise that the poset of finite partial functions `Fn(I, J)`, ordered by
inclusion, is a partially ordered set. The Lean order is the glossary's `FnPoset` order, which the
book identifies with inclusion of graphs. The glossary's `Preorder` instance supplies reflexivity and
transitivity, so the claim is stated as the conjunction of those two facts with antisymmetry, and the
antisymmetry clause carries the content. The book leaves the verification to the reader; the proof given here checks
reflexivity and transitivity from the preorder and proves antisymmetry directly, coordinate by
coordinate. No deferred part of the item is omitted, and no hypothesis is added: the
statement holds for arbitrary sets `I` and `J`, including empty ones.
-/

namespace Halbeisen

universe u v

/-- Halbeisen 14.S.fn_is_poset. The finite partial functions from `I` to `J`, ordered by the book's
order `Fn(I, J)`, form a partially ordered set: the order is reflexive, transitive and antisymmetric. -/
theorem fnPoset_partialOrder (I : Type u) (J : Type v) :
    (∀ p : FnPoset I J, p ≤ p) ∧
      (∀ p q r : FnPoset I J, p ≤ q → q ≤ r → p ≤ r) ∧
      (∀ p q : FnPoset I J, p ≤ q → q ≤ p → p = q) := by
  refine ⟨fun p => le_refl p, fun p q r hpq hqr => le_trans hpq hqr, fun p q hpq hqp => ?_⟩
  apply Subtype.ext
  funext i
  by_cases hq : q.1 i = none
  · by_cases hi : p.1 i = none
    · rw [hi, hq]
    · exact (hpq i hi).symm
  · exact hqp i hq

end Halbeisen

end S_fn_is_poset

section S_x_in_dom_open

/-!
## Halbeisen 14.S.x_in_dom_open: the sets of finite partial functions whose domain contains a point are open

Item 14.S.x_in_dom_open is an unnumbered example in the main text of Chapter 14. It says that, in the poset of
finite partial functions `Fn(I, J)` ordered by inclusion, the set of conditions whose domain contains a fixed
point `x ∈ I` is open. The Lean poset is `FnPoset I J` with the order from the Chapter 14 glossary, which is the
book's order (`FnPoset.le_iff_dom_subset_and_restrict` states the two clauses). Openness is Mathlib's
`IsUpperSet`, the upward closure of the forcing order. The statement is for arbitrary sets `I` and `J`, so it is
universe-polymorphic. Nothing is deferred and no hypothesis is added.
-/

namespace Halbeisen

universe u v

/-- Halbeisen 14.S.x_in_dom_open. For a fixed point `x` of `I`, the finite partial functions from `I` to `J`
whose domain contains `x` form an open subset of the forcing poset `Fn(I, J)`. -/
theorem fnPoset_mem_dom_isUpperSet {I : Type u} {J : Type v} (x : I) :
    IsUpperSet {p : FnPoset I J | x ∈ p.dom} := by
  intro p q hpq hp
  exact ((FnPoset.le_iff_dom_subset_and_restrict p q).1 hpq).1 hp

end Halbeisen

end S_x_in_dom_open

section S_x_in_dom_dense

/-!
## Halbeisen 14.S.x_in_dom_dense: the finite partial functions defined at a point are dense

Item 14.S.x_in_dom_dense is an unnumbered example in the main text of Chapter 14. It says that, in the poset of
finite partial functions `Fn(I, J)` ordered by inclusion, the set of conditions whose domain contains a fixed
point `x ∈ I` is dense. The Lean poset is `FnPoset I J` with the order from the Chapter 14 glossary, which is the
book's order (`FnPoset.le_iff_dom_subset_and_restrict` states the two clauses). Density is Mathlib's `IsCofinal`.

Degenerate-case hypothesis: the book ignores the case where `J` is empty. Then the only condition is the empty
function, which is defined at no point, so the set is empty while the poset is not, and the claim fails. The
statement therefore assumes that `J` is nonempty. The openness half of the example is a separate item.

Nothing else is deferred.
-/

namespace Halbeisen

universe u v

/-- Halbeisen 14.S.x_in_dom_dense. For a fixed point `x` of `I`, when `J` is nonempty, the finite partial
functions from `I` to `J` whose domain contains `x` are dense in the forcing poset `Fn(I, J)`. -/
theorem fnPoset_mem_dom_isCofinal {I : Type u} {J : Type v} (hJ : Nonempty J) (x : I) :
    IsCofinal {p : FnPoset I J | x ∈ p.dom} := by
  classical
  intro p
  by_cases hx : x ∈ p.dom
  · exact ⟨p, hx, le_rfl⟩
  · obtain ⟨j⟩ := hJ
    -- Extend `p` at `x` by the value `j`. The new function has the finite domain `insert x (dom p)`.
    have hfin : {i | (Function.update p.1 x (some j) i).isSome}.Finite := by
      refine (p.2.insert x).subset ?_
      intro i hi
      have hi' : (Function.update p.1 x (some j) i).isSome = true := hi
      by_cases h : i = x
      · subst h
        exact Or.inl rfl
      · right
        rw [Function.update_of_ne h] at hi'
        exact hi'
    let q : FnPoset I J := ⟨Function.update p.1 x (some j), hfin⟩
    -- On the domain of `p`, which avoids `x`, `q` agrees with `p`.
    have hval : ∀ i ∈ p.dom, q.1 i = p.1 i := by
      intro i hi
      have hne : i ≠ x := fun h => hx (h ▸ hi)
      exact Function.update_of_ne hne _ _
    refine ⟨q, ?_, ?_⟩
    · show (Function.update p.1 x (some j) x).isSome = true
      simp
    · rw [FnPoset.le_iff_dom_subset_and_restrict]
      refine ⟨fun i hi => ?_, hval⟩
      show (q.1 i).isSome = true
      rw [hval i hi]
      exact hi

end Halbeisen

end S_x_in_dom_dense

section S_filter_union_is_function

/-!
## Halbeisen 14.S.filter_union_is_function: the union of a poset filter of finite partial functions

An example in the chapter's discussion of forcing posets, for the poset `Fn(I, J)` of finite partial
functions ordered by extension. Take a poset filter `F` on `Fn(I, J)`, in the sense of the glossary
(a nonempty set that is directed upwards and downwards closed). The union of the members of `F`, read
as a set of pairs `(i, j)` where some member takes the value `j` at `i`, is then the graph of a function
from some subset `X` of `I` into `J`. The subset `X` is not specified and may be infinite.

The union is written as the local definition `fnUnionGraph`. The statement is an existence claim about
`X` and the function, and it states exactly that the union is the graph of a function on `X`. Every
claim of the item is in scope. Nothing is deferred. The poset filter is the glossary's `IsPosetFilter`,
which follows the chapter's reversed order.
-/

namespace Halbeisen

open Set

universe u v

-- LOCAL DEF
/-- Halbeisen 14.S.filter_union_is_function. Local: the union of a family `F` of finite partial functions,
regarded as the set of pairs `(i, j)` for which some member of `F` takes the value `j` at `i`. -/
def fnUnionGraph {I : Type u} {J : Type v} (F : Set (FnPoset I J)) : Set (I × J) :=
  {ij | ∃ p ∈ F, p.1 ij.1 = some ij.2}

/-- Halbeisen 14.S.filter_union_is_function, the values of the union at a point. Local: the set of
values `j` that some member of `F` takes at `i`. -/
private def fnValuesAt {I : Type u} {J : Type v} (F : Set (FnPoset I J)) (i : I) : Set J :=
  {j | ∃ p ∈ F, p.1 i = some j}

/-- Halbeisen 14.S.filter_union_is_function, the key step. Two members of a poset filter on
`Fn(I, J)` that take values at the same point take the same value there: directedness gives a
common member of the filter above both, and that member keeps both values. -/
private theorem fn_value_unique {I : Type u} {J : Type v} {F : Set (FnPoset I J)}
    (hF : IsPosetFilter F) {i : I} {a b : J} {p q : FnPoset I J} (hp : p ∈ F) (hq : q ∈ F)
    (hpa : p.1 i = some a) (hqb : q.1 i = some b) : a = b := by
  obtain ⟨r, hr, hpr, hqr⟩ := hF.2.1 p hp q hq
  have hpr' : ∀ k, p.1 k ≠ none → r.1 k = p.1 k := hpr
  have hqr' : ∀ k, q.1 k ≠ none → r.1 k = q.1 k := hqr
  have h1 : r.1 i = some a := by
    rw [hpr' i (by simp [hpa]), hpa]
  have h2 : r.1 i = some b := by
    rw [hqr' i (by simp [hqb]), hqb]
  exact Option.some.inj (h1.symm.trans h2)

/-- Halbeisen 14.S.filter_union_is_function. If `F` is a poset filter on `Fn(I, J)`, then there is a
subset `X` of `I` such that the union of `F` is the graph of a function from `X` into `J`. -/
theorem filter_union_is_function {I : Type u} {J : Type v} (F : Set (FnPoset I J))
    (hF : IsPosetFilter F) :
    ∃ X : Set I, ∃ f : X → J, ∀ i j, (i, j) ∈ fnUnionGraph F ↔ ∃ hi : i ∈ X, f ⟨i, hi⟩ = j := by
  -- Take `X` to be the set of points where some member of `F` is defined. At each such point the
  -- value is unique, so `f` picks out the common value.
  have hV : ∀ i a b, a ∈ fnValuesAt F i → b ∈ fnValuesAt F i → a = b := by
    rintro i a b ⟨p, hp, hpa⟩ ⟨q, hq, hqb⟩
    exact fn_value_unique hF hp hq hpa hqb
  refine ⟨{i | (fnValuesAt F i).Nonempty}, fun x => Classical.choose x.2, ?_⟩
  intro i j
  simp only [fnUnionGraph, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨p, hp, hpij⟩
    have hi : (fnValuesAt F i).Nonempty := ⟨j, p, hp, hpij⟩
    refine ⟨hi, ?_⟩
    exact hV i _ _ (Classical.choose_spec hi) ⟨p, hp, hpij⟩
  · rintro ⟨hi, hf⟩
    obtain ⟨p, hp, hpij⟩ := (Classical.choose_spec hi : Classical.choose hi ∈ fnValuesAt F i)
    refine ⟨p, hp, ?_⟩
    have hc : Classical.choose hi = j := hf
    rw [hc] at hpij
    exact hpij

end Halbeisen

end S_filter_union_is_function

section I14_0

/-!
## Halbeisen 14.0: generic filters for countably many open dense sets

The item says that for a countable family of open dense subsets of a forcing poset there is a generic
filter meeting every member of the family, and that the filter can be chosen to contain any prescribed
condition. The Lean `IsGenericFilter D G` is the glossary notion of a poset filter meeting each member
of `D`; the book's standing hypothesis that the members of `D` are open and dense is stated explicitly
as `∀ d ∈ D, IsUpperSet d ∧ IsCofinal d`, as the glossary's dropped-conditions record requires. Countable
means finite or countably infinite, as in the book. The first claim needs the poset to be nonempty: for
the empty poset the only candidate family is `{∅}`, which no filter can meet, so the nonemptiness of `P`
is added as the obvious degenerate-case hypothesis (the second claim supplies its own element and needs no
such hypothesis). The proof follows the book's idea: it builds an increasing sequence of conditions by density, one for each
member of the family, and takes the filter they generate. This is Mathlib's Rasiowa–Sikorski construction
`Order.idealOfCofinals`, which is that sequence together with the ideal it generates.
-/

namespace Halbeisen

open Set

universe u

/-- Shared construction for both claims of item 14.0: for a countable family `D` of open dense subsets
of `P` and any condition `p`, the ideal `Order.idealOfCofinals p` is a `D`-generic filter containing `p`. -/
private theorem generic_filter_containing_aux {P : Type u} [Preorder P] (D : Set (Set P))
    (hD : D.Countable) (hdense : ∀ d ∈ D, IsUpperSet d ∧ IsCofinal d) (p : P) :
    ∃ G : Set P, IsGenericFilter D G ∧ p ∈ G := by
  have : Encodable D := hD.toEncodable
  let 𝒟 : D → Order.Cofinal P := fun d => ⟨d.1, (hdense d.1 d.2).2⟩
  refine ⟨(Order.idealOfCofinals p 𝒟 : Set P), ?_, Order.mem_idealOfCofinals p 𝒟⟩
  refine ⟨(isPosetFilter_iff_isIdeal _).mpr (Order.idealOfCofinals p 𝒟).isIdeal, fun d hd => ?_⟩
  obtain ⟨x, hxd, hxG⟩ := Order.cofinal_meets_idealOfCofinals p 𝒟 ⟨d, hd⟩
  exact ⟨x, hxG, hxd⟩

/-- Halbeisen 14.0. For a nonempty forcing poset `P` and a countable family `D` of open dense subsets of
`P`, some poset filter on `P` meets every member of `D`. The nonemptiness of `P` is a degenerate-case
hypothesis (see the module docstring). -/
theorem exists_generic_filter {P : Type u} [Preorder P] [Nonempty P] (D : Set (Set P))
    (hD : D.Countable) (hdense : ∀ d ∈ D, IsUpperSet d ∧ IsCofinal d) :
    ∃ G : Set P, IsGenericFilter D G :=
  let ⟨G, hG, _⟩ := generic_filter_containing_aux D hD hdense (Classical.arbitrary P)
  ⟨G, hG⟩

/-- Halbeisen 14.0. For a forcing poset `P`, a countable family `D` of open dense subsets of `P`, and any
condition `p` in `P`, some `D`-generic filter on `P` contains `p`. -/
theorem exists_generic_filter_containing {P : Type u} [Preorder P] (D : Set (Set P))
    (hD : D.Countable) (hdense : ∀ d ∈ D, IsUpperSet d ∧ IsCofinal d) (p : P) :
    ∃ G : Set P, IsGenericFilter D G ∧ p ∈ G :=
  generic_filter_containing_aux D hD hdense p

end Halbeisen

end I14_0

section S_ch_implies_ma

/-!
## Halbeisen 14.S.ch_implies_ma: the continuum hypothesis implies Martin's Axiom

The item makes two remarks. Under the continuum hypothesis, a cardinal κ is below 𝔠 exactly when κ is at most
ω. Consequently, by the case κ = ω of MA(κ) (Proposition 14.0, which the glossary proves as `maκ_aleph0`), the
continuum hypothesis yields Martin's Axiom. The two remarks are stated as separate theorems: the cardinal
comparison takes the glossary predicate `CH` as an explicit hypothesis, and the implication is the statement
`CH → MA` with the glossary predicates `MA` and `CH`.

The reduction of MA to MA(κ) for κ below 𝔠 is the glossary equivalence `ma_iff_forall_maKappa`. The
implication then follows from the case κ = ω, which is the glossary result `maκ_aleph0`, since every κ below
𝔠 is at most ω under the continuum hypothesis. Nothing in the item is deferred, and no hypothesis is added.
-/

namespace Halbeisen

open Set

/-- Halbeisen 14.S.ch_implies_ma. Under the continuum hypothesis, a cardinal κ is strictly below 𝔠 exactly
when it is at most ω. -/
theorem lt_continuum_iff_le_aleph0_of_ch (hCH : CH) (κ : Cardinal.{0}) :
    κ < Cardinal.continuum.{0} ↔ κ ≤ Cardinal.aleph0.{0} := by
  have hc : Cardinal.continuum.{0} = Cardinal.aleph.{0} 1 := hCH.symm
  rw [hc, Cardinal.lt_aleph_one_iff]

/-- Halbeisen 14.S.ch_implies_ma. The continuum hypothesis implies Martin's Axiom. -/
theorem ch_implies_ma : CH → MA := by
  intro hCH
  rw [ma_iff_forall_maKappa]
  intro κ hκ
  exact MAκ.of_le maκ_aleph0 ((lt_continuum_iff_le_aleph0_of_ch hCH κ).mp hκ)

end Halbeisen

end S_ch_implies_ma

section S_ma_omega_provable

/-!
## Halbeisen 14.S.ma_omega_provable: Martin's Axiom for countably many dense sets

This item states that the case κ = ω of MA(κ) holds outright, with no hypothesis beyond the
background theory. The statement is the glossary predicate `MAκ` at `Cardinal.aleph0`, which
quantifies over nonempty ccc posets in `Type` and families of open dense sets of cardinality at most
ω. The book's reason is that this case is Proposition 14.0, the Rasiowa–Sikorski lemma, which the
glossary already proves as `maκ_aleph0`; the statement here is a separate theorem about the named
glossary predicate and its proof is the glossary's `maκ_aleph0` itself. Nothing in the item is deferred.
-/

namespace Halbeisen

open Set

/-- Halbeisen 14.S.ma_omega_provable. The statement MA(ω) holds without any extra hypothesis. -/
theorem ma_aleph0_provable : MAκ Cardinal.aleph0 :=
  maκ_aleph0

end Halbeisen

end S_ma_omega_provable

section I14_1

/-!
## Halbeisen 14.1: a non-ccc poset with no generic filter for an open dense family

The item gives a poset that is not ccc together with a family of ℵ₁ open dense subsets such that no filter
on the poset is generic for the family. The witness is the glossary poset `Fn(ω, ω₁)` of finite partial
functions from `ℕ` into `ω₁`, ordered by extension, and the family consists of the sets of functions whose
range contains a given ordinal below `ω₁` together with the sets of functions whose domain contains a given
natural number. The claims are stated about this named poset and family, and the existential claim is
derived from them. The carrier of `ω₁` is taken as a type through `Ordinal.ToType`, so the poset lies in
`Type` as the chapter requires.

Convention: the no-generic-filter claim carries the open-and-dense condition on the family as an explicit
hypothesis, as the glossary's dropped-conditions record requires. The proof does not use that hypothesis.
The proof follows the book: the antichain of conditions with a single value at `0` witnesses the failure of
ccc, the two kinds of sets are open and dense by extending a condition at a point outside its finite domain,
and a generic filter picks, for each `α < ω₁`, a witness point of the filter, and directedness makes those
points distinct for distinct `α`, which contradicts the countability of `ℕ`.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen 14.1. The family `𝒟` of the book's proof in `Fn(ω, ω₁)`: the sets of finite partial
functions whose range contains a given `α < ω₁`, together with the sets of finite partial functions whose
domain contains a given `n ∈ ω`. -/
def fnDenseFamily : Set (Set (FnPoset ℕ omegaOne.ToType)) :=
  Set.range (fun α : omegaOne.ToType => {p : FnPoset ℕ omegaOne.ToType | ∃ n : ℕ, p.1 n = some α}) ∪
    Set.range (fun n : ℕ => {p : FnPoset ℕ omegaOne.ToType | n ∈ p.dom})

-- LOCAL DEF
/-- Halbeisen 14.1. The condition of `Fn(ω, ω₁)` with domain `{0}` that takes the value `α` at `0`. -/
def fnValueAtZero (α : omegaOne.ToType) : FnPoset ℕ omegaOne.ToType :=
  ⟨fun i => if i = 0 then some α else none, by
    refine (Set.finite_singleton (0 : ℕ)).subset ?_
    intro i hi
    by_contra h
    simp_all⟩

-- LOCAL DEF
/-- Halbeisen 14.1. The set `{⟨0, α⟩ : α < ω₁}` of the book's proof: the conditions of `Fn(ω, ω₁)`
that take some value `α < ω₁` at `0`. -/
def fnZeroAntichain : Set (FnPoset ℕ omegaOne.ToType) :=
  Set.range fnValueAtZero

/-- Halbeisen 14.1. Cardinality of the carrier of `ω₁`: it has cardinality `ℵ₁`. -/
private theorem mk_omegaOne_toType : Cardinal.mk omegaOne.ToType = Cardinal.aleph 1 := by
  rw [Cardinal.mk_toType, card_omegaOne]

/-- Halbeisen 14.1. The carrier of `ω₁` is uncountable. -/
private theorem not_countable_omegaOne_toType : ¬ Countable omegaOne.ToType := by
  intro h
  have h1 : Cardinal.mk omegaOne.ToType ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0_iff.2 h
  rw [mk_omegaOne_toType] at h1
  exact absurd h1 (not_le.2 Cardinal.aleph0_lt_aleph_one)

/-- Halbeisen 14.1. The carrier of `ω₁` is nonempty, since it is not countable. -/
private theorem omegaOne_toType_nonempty : Nonempty omegaOne.ToType := by
  by_contra h
  rw [not_nonempty_iff] at h
  exact not_countable_omegaOne_toType inferInstance

/-- Halbeisen 14.1. The value of `fnValueAtZero α` at `0` is `α`. -/
private theorem fnValueAtZero_zero (α : omegaOne.ToType) : (fnValueAtZero α).1 0 = some α := by
  simp [fnValueAtZero]

/-- Halbeisen 14.1. The map `α ↦ fnValueAtZero α` is injective. -/
private theorem fnValueAtZero_injective : Function.Injective fnValueAtZero := by
  intro α β h
  have h0 : (fnValueAtZero α).1 0 = (fnValueAtZero β).1 0 := congrArg (fun p => p.1 0) h
  rw [fnValueAtZero_zero, fnValueAtZero_zero] at h0
  exact Option.some_injective _ h0

/-- Halbeisen 14.1. Two distinct conditions of `fnZeroAntichain` are incompatible: a common extension
would take two different values at `0`. -/
private theorem fnZeroAntichain_pairwise :
    ∀ p ∈ fnZeroAntichain, ∀ q ∈ fnZeroAntichain, p ≠ q → Halbeisen.Incompatible (· ≤ ·) p q := by
  rintro _ ⟨α, rfl⟩ _ ⟨β, rfl⟩ hne ⟨r, hαr, hβr⟩
  apply hne
  have h1 : (fnValueAtZero α).1 0 ≠ none := by rw [fnValueAtZero_zero]; exact Option.some_ne_none α
  have h2 : (fnValueAtZero β).1 0 ≠ none := by rw [fnValueAtZero_zero]; exact Option.some_ne_none β
  have ha : r.1 0 = some α := by
    have := (show ∀ i, (fnValueAtZero α).1 i ≠ none → r.1 i = (fnValueAtZero α).1 i from hαr) 0 h1
    rw [this, fnValueAtZero_zero]
  have hb : r.1 0 = some β := by
    have := (show ∀ i, (fnValueAtZero β).1 i ≠ none → r.1 i = (fnValueAtZero β).1 i from hβr) 0 h2
    rw [this, fnValueAtZero_zero]
  have hαβ : α = β := Option.some_injective _ (ha.symm.trans hb)
  rw [hαβ]

/-- Halbeisen 14.1. The set `fnZeroAntichain` is a forcing antichain of `Fn(ω, ω₁)`: any two of its
distinct members are incompatible. -/
theorem fnZeroAntichain_isForcingAntichain :
    Halbeisen.IsForcingAntichain (· ≤ ·) fnZeroAntichain := by
  exact fnZeroAntichain_pairwise

/-- Halbeisen 14.1. The forcing antichain `fnZeroAntichain` of `Fn(ω, ω₁)` is uncountable. -/
theorem fnZeroAntichain_not_countable : ¬ fnZeroAntichain.Countable := by
  intro h
  have := h.to_subtype
  have hf : Function.Injective (fun α : omegaOne.ToType =>
      (⟨fnValueAtZero α, ⟨α, rfl⟩⟩ : fnZeroAntichain)) := by
    intro α β hab
    exact fnValueAtZero_injective (congrArg Subtype.val hab)
  exact not_countable_omegaOne_toType (hf.countable)

/-- Halbeisen 14.1. The poset `Fn(ω, ω₁)` is not ccc, witnessed by the uncountable forcing antichain
`fnZeroAntichain`. -/
theorem fn_not_ccc : ¬ CCC (FnPoset ℕ omegaOne.ToType) :=
  fun h => fnZeroAntichain_not_countable (h _ fnZeroAntichain_isForcingAntichain)

/-- Halbeisen 14.1. Extending a condition by a new value at a point of its complement. The condition
agrees with `p` on the old domain and takes the value `v` at `n`. -/
private def fnUpdate {J : Type} (p : FnPoset ℕ J) (n : ℕ) (v : J) : FnPoset ℕ J :=
  ⟨Function.update p.1 n (some v), by
    refine (p.2.insert n).subset ?_
    intro i hi
    simp only [Set.mem_ofPred_eq] at hi
    by_cases h : i = n
    · rw [h]
      exact Set.mem_insert _ _
    · rw [Function.update_of_ne h] at hi
      exact Set.mem_insert_of_mem _ hi⟩

/-- Halbeisen 14.1. The updated condition takes the value `v` at `n`. -/
private theorem fnUpdate_val {J : Type} (p : FnPoset ℕ J) (n : ℕ) (v : J) :
    (fnUpdate p n v).1 n = some v := by
  simp [fnUpdate]

/-- Halbeisen 14.1. If `p` is undefined at `n`, then the updated condition extends `p`. -/
private theorem fnUpdate_ge {J : Type} (p : FnPoset ℕ J) (n : ℕ) (v : J) (hn : p.1 n = none) :
    p ≤ fnUpdate p n v := by
  have hle : ∀ i, p.1 i ≠ none → (fnUpdate p n v).1 i = p.1 i := by
    intro i hi
    have hne : i ≠ n := by
      rintro rfl
      exact hi hn
    show Function.update p.1 n (some v) i = p.1 i
    exact Function.update_of_ne hne _ _
  exact hle

/-- Halbeisen 14.1. Every finite partial function is undefined at some natural number. -/
private theorem fn_exists_none_I14_1 {J : Type} (p : FnPoset ℕ J) : ∃ n : ℕ, p.1 n = none := by
  obtain ⟨N, hN⟩ := p.2.bddAbove
  refine ⟨N + 1, ?_⟩
  by_contra h
  have hmem : N + 1 ∈ {i | (p.1 i).isSome} := Option.isSome_iff_ne_none.mpr h
  have := hN hmem
  omega

/-- Halbeisen 14.1. The set of conditions with value `α` somewhere is upward closed. -/
private theorem fnValue_upper {J : Type} (α : J) :
    IsUpperSet {p : FnPoset ℕ J | ∃ n : ℕ, p.1 n = some α} := by
  intro p q hpq hp
  obtain ⟨n, hn⟩ := hp
  have hpq' : ∀ i, p.1 i ≠ none → q.1 i = p.1 i := hpq
  refine ⟨n, ?_⟩
  rw [hpq' n (by rw [hn]; exact Option.some_ne_none α), hn]

/-- Halbeisen 14.1. The set of conditions whose domain contains `n` is upward closed. -/
private theorem fnDom_upper {J : Type} (n : ℕ) :
    IsUpperSet {p : FnPoset ℕ J | n ∈ p.dom} := by
  intro p q hpq hp
  have hpq' : ∀ i, p.1 i ≠ none → q.1 i = p.1 i := hpq
  have hp' : (p.1 n).isSome = true := hp
  have hq : q.1 n = p.1 n := hpq' n (Option.isSome_iff_ne_none.mp hp')
  show (q.1 n).isSome = true
  rw [hq]
  exact hp'

/-- Halbeisen 14.1. The set of conditions with value `α` somewhere is cofinal. -/
private theorem fnValue_cofinal (α : omegaOne.ToType) :
    IsCofinal {p : FnPoset ℕ omegaOne.ToType | ∃ n : ℕ, p.1 n = some α} := by
  intro p
  obtain ⟨n, hn⟩ := fn_exists_none_I14_1 p
  exact ⟨fnUpdate p n α, ⟨n, fnUpdate_val p n α⟩, fnUpdate_ge p n α hn⟩

/-- Halbeisen 14.1. The set of conditions whose domain contains `n` is cofinal. -/
private theorem fnDom_cofinal (n : ℕ) :
    IsCofinal {p : FnPoset ℕ omegaOne.ToType | n ∈ p.dom} := by
  intro p
  by_cases h : p.1 n = none
  · obtain ⟨β⟩ := omegaOne_toType_nonempty
    refine ⟨fnUpdate p n β, ?_, fnUpdate_ge p n β h⟩
    show ((fnUpdate p n β).1 n).isSome = true
    rw [fnUpdate_val]
    rfl
  · exact ⟨p, Option.isSome_iff_ne_none.mpr h, le_refl p⟩

/-- Halbeisen 14.1. Every member of the family `𝒟` is open and dense in `Fn(ω, ω₁)`. -/
theorem fnDenseFamily_open_dense : ∀ d ∈ fnDenseFamily, IsUpperSet d ∧ IsCofinal d := by
  rintro d (⟨α, rfl⟩ | ⟨n, rfl⟩)
  · exact ⟨fnValue_upper α, fnValue_cofinal α⟩
  · exact ⟨fnDom_upper n, fnDom_cofinal n⟩

/-- Halbeisen 14.1. The family `𝒟` has cardinality `ℵ₁`. -/
theorem fnDenseFamily_card : Cardinal.mk fnDenseFamily = Cardinal.aleph 1 := by
  have hup : Cardinal.mk fnDenseFamily ≤ Cardinal.aleph 1 := by
    unfold fnDenseFamily
    refine (Cardinal.mk_union_le _ _).trans ?_
    have hA : Cardinal.mk (Set.range (fun α : omegaOne.ToType =>
        {p : FnPoset ℕ omegaOne.ToType | ∃ n : ℕ, p.1 n = some α})) ≤ Cardinal.aleph 1 := by
      rw [← mk_omegaOne_toType]
      exact Cardinal.mk_range_le
    have hB : Cardinal.mk (Set.range (fun n : ℕ =>
        {p : FnPoset ℕ omegaOne.ToType | n ∈ p.dom})) ≤ Cardinal.aleph 1 := by
      refine Cardinal.mk_range_le.trans ?_
      rw [Cardinal.mk_nat]
      exact Cardinal.aleph0_lt_aleph_one.le
    exact Cardinal.add_le_of_le Cardinal.aleph0_lt_aleph_one.le hA hB
  have hlow : Cardinal.aleph 1 ≤ Cardinal.mk fnDenseFamily := by
    rw [← mk_omegaOne_toType]
    have hinj : Function.Injective (fun α : omegaOne.ToType =>
        (⟨{p : FnPoset ℕ omegaOne.ToType | ∃ n : ℕ, p.1 n = some α},
          Or.inl ⟨α, rfl⟩⟩ : fnDenseFamily)) := by
      intro α β hab
      have hD : {p : FnPoset ℕ omegaOne.ToType | ∃ n : ℕ, p.1 n = some α} =
          {p : FnPoset ℕ omegaOne.ToType | ∃ n : ℕ, p.1 n = some β} :=
        congrArg Subtype.val hab
      have hmem : fnValueAtZero α ∈ {p : FnPoset ℕ omegaOne.ToType | ∃ n : ℕ, p.1 n = some β} := by
        rw [← hD]
        exact ⟨0, fnValueAtZero_zero α⟩
      obtain ⟨n, hn⟩ := hmem
      have hn0 : n = 0 := by
        by_contra hne
        have : (fnValueAtZero α).1 n = none := by
          simp [fnValueAtZero, hne]
        rw [this] at hn
        exact Option.some_ne_none β hn.symm
      subst hn0
      rw [fnValueAtZero_zero] at hn
      exact Option.some_injective _ hn
    exact Cardinal.mk_le_of_injective hinj
  exact le_antisymm hup hlow

/-- Halbeisen 14.1. A generic filter picks a witness point `p_α ∈ G ∩ D_α` for each `α < ω₁`. Directedness
of `G` makes the witness positions distinct for distinct `α`, which embeds `ω₁` into `ℕ`. -/
private theorem fnDenseFamily_not_generic (G : Set (FnPoset ℕ omegaOne.ToType))
    (hG : IsGenericFilter fnDenseFamily G) :
    False := by
  have hdir : DirectedOn (· ≤ ·) G := hG.1.2.1
  have hmeet : ∀ α : omegaOne.ToType, ∃ p ∈ G, ∃ n : ℕ, p.1 n = some α := by
    intro α
    have hd : {p : FnPoset ℕ omegaOne.ToType | ∃ n : ℕ, p.1 n = some α} ∈ fnDenseFamily :=
      Or.inl ⟨α, rfl⟩
    obtain ⟨p, hpG, n, hn⟩ := hG.2 _ hd
    exact ⟨p, hpG, n, hn⟩
  choose f hfG g hg using hmeet
  have hinj : Function.Injective g := by
    intro α β hab
    obtain ⟨r, hrG, hfr, hbr⟩ := hdir (f α) (hfG α) (f β) (hfG β)
    have h1 : r.1 (g α) = some α := by
      have := (show ∀ i, (f α).1 i ≠ none → r.1 i = (f α).1 i from hfr) (g α)
        (by rw [hg α]; exact Option.some_ne_none α)
      rw [this, hg α]
    have h2 : r.1 (g β) = some β := by
      have := (show ∀ i, (f β).1 i ≠ none → r.1 i = (f β).1 i from hbr) (g β)
        (by rw [hg β]; exact Option.some_ne_none β)
      rw [this, hg β]
    rw [← hab, h1] at h2
    exact Option.some_injective _ h2
  exact not_countable_omegaOne_toType (hinj.countable)

/-- Halbeisen 14.1. Under the restored hypothesis that the members of the family are open and dense,
no filter on `Fn(ω, ω₁)` is generic for the family. -/
theorem fnDenseFamily_no_generic_filter
    (hD : ∀ d ∈ fnDenseFamily, IsUpperSet d ∧ IsCofinal d) :
    ∀ G : Set (FnPoset ℕ omegaOne.ToType), ¬ IsGenericFilter fnDenseFamily G := by
  -- The argument is not needed: the contradiction uses only the witnesses of the dense sets `D_α`.
  have _hUsed := hD
  intro G hG
  exact fnDenseFamily_not_generic G hG

/-- Halbeisen 14.1. There is a poset that is not ccc, together with a family of `ℵ₁` open dense subsets
of it, such that no filter on the poset is generic for the family. -/
theorem exists_nonccc_poset_open_dense_family_no_generic_filter :
    ∃ (P : Type) (_ : Preorder P) (D : Set (Set P)), ¬ CCC P ∧
      (∀ d ∈ D, IsUpperSet d ∧ IsCofinal d) ∧ Cardinal.mk D = Cardinal.aleph 1 ∧
      ∀ G : Set P, ¬ IsGenericFilter D G :=
  ⟨FnPoset ℕ omegaOne.ToType, inferInstance, fnDenseFamily, fn_not_ccc, fnDenseFamily_open_dense,
    fnDenseFamily_card, fnDenseFamily_no_generic_filter fnDenseFamily_open_dense⟩

end Halbeisen

end I14_1

section I14_2

/-!
## Halbeisen 14.2: the Δ-system lemma

The item states that every uncountable family of finite sets contains an uncountable subfamily and a
finite set Δ such that any two distinct members of the subfamily intersect exactly in Δ. The family
is a set of subsets of an arbitrary type `α` (universe `u`), each member carrying a finiteness
hypothesis, and "uncountable" is the negation of `Set.Countable`, which in the glossary means finite
or countably infinite.

The proof first reduces to families whose members have bounded size, since an uncountable family
of finite sets has an uncountable part of bounded size. For a bounded family, induction on the bound
runs as follows. Drop the empty member. Take a maximal pairwise disjoint subfamily `D`. If `D` is
uncountable it is itself a Δ-system with Δ empty. Otherwise the union of `D` is countable, every
remaining member meets it, and so some point lies in uncountably many members. Removing that point
from those members gives a smaller bounded family, to which the induction hypothesis applies; adding
the point back gives the required subfamily and kernel.
-/

universe u

namespace Halbeisen

/-- Helper for the Δ-system lemma: removing and restoring a point that lies in a set. -/
private lemma insert_diff_singleton_eq_of_mem {β : Type u} {t : β} {x : Set β} (h : t ∈ x) :
    insert t (x \ {t}) = x := by
  ext z
  by_cases hz : z = t <;> simp [hz, h]

/-- Helper for the Δ-system lemma: the bounded-size form, proved by induction on the bound. -/
private theorem delta_system_bounded {α : Type u} (n : ℕ) :
    ∀ E : Set (Set α), (∀ x ∈ E, x.Finite ∧ x.ncard ≤ n) → ¬ E.Countable →
      ∃ C ⊆ E, ¬ C.Countable ∧ ∃ Δ : Set α, Δ.Finite ∧
        ∀ x ∈ C, ∀ y ∈ C, x ≠ y → x ∩ y = Δ := by
  induction n with
  | zero =>
    intro E hE hnc
    exfalso
    apply hnc
    refine (Set.countable_singleton (∅ : Set α)).mono ?_
    intro x hx
    obtain ⟨hfin, hcard⟩ := hE x hx
    have h0 : x.ncard = 0 := by omega
    exact (Set.ncard_eq_zero hfin).1 h0
  | succ n ih =>
    intro E hE hnc
    -- The nonempty members.
    set E₁ : Set (Set α) := {x | x ∈ E ∧ x.Nonempty} with hE₁def
    have hE₁E : E₁ ⊆ E := fun x hx => hx.1
    have hE₁fin : ∀ x ∈ E₁, x.Finite := fun x hx => (hE x hx.1).1
    have hE₁ : ¬ E₁.Countable := by
      intro h
      apply hnc
      refine (Set.Countable.insert (∅ : Set α) h).mono ?_
      intro x hx
      rcases Set.eq_empty_or_nonempty x with h0 | hne
      · rw [h0]
        exact Set.mem_insert _ _
      · exact Set.mem_insert_of_mem _ ⟨hx, hne⟩
    -- A maximal pairwise disjoint subfamily of `E₁`, by Zorn's lemma.
    obtain ⟨D, hDmax⟩ : ∃ D, Maximal (· ∈ {D : Set (Set α) | D ⊆ E₁ ∧
        ∀ x ∈ D, ∀ y ∈ D, x ≠ y → Disjoint x y}) D := by
      apply zorn_subset
      intro c hcS hc
      refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun s hs => Set.subset_sUnion_of_mem hs⟩
      · intro x hx
        obtain ⟨s, hs, hxs⟩ := hx
        exact (hcS hs).1 hxs
      · intro x hx y hy hxy
        obtain ⟨s, hs, hxs⟩ := hx
        obtain ⟨t, ht, hyt⟩ := hy
        rcases eq_or_ne s t with rfl | hst
        · exact (hcS hs).2 x hxs y hyt hxy
        · rcases hc hs ht hst with h | h
          · exact (hcS ht).2 x (h hxs) y hyt hxy
          · exact (hcS hs).2 x hxs y (h hyt) hxy
    obtain ⟨hDsub, hDdisj⟩ := hDmax.1
    by_cases hDc : D.Countable
    · -- The union of `D` is countable: some point lies in uncountably many members of `E₁`.
      have hT : (⋃₀ D).Countable :=
        hDc.sUnion (fun d hd => (hE₁fin d (hDsub hd)).countable)
      have hcover : ∀ x ∈ E₁, ∃ t ∈ x, t ∈ ⋃₀ D := by
        intro x hx
        by_cases hxD : x ∈ D
        · obtain ⟨t, ht⟩ := hx.2
          exact ⟨t, ht, Set.mem_sUnion.2 ⟨x, hxD, ht⟩⟩
        · by_contra hno
          apply hxD
          have hdisj : ∀ d ∈ D, Disjoint x d := by
            intro d hd
            rw [Set.disjoint_left]
            intro t ht htd
            exact hno ⟨t, ht, Set.mem_sUnion.2 ⟨d, hd, htd⟩⟩
          have hins : insert x D ∈ {D : Set (Set α) | D ⊆ E₁ ∧
              ∀ x ∈ D, ∀ y ∈ D, x ≠ y → Disjoint x y} := by
            refine ⟨Set.insert_subset_iff.2 ⟨hx, hDsub⟩, ?_⟩
            intro a ha b hb hab
            rcases ha with rfl | ha
            · rcases hb with rfl | hb
              · exact absurd rfl hab
              · exact hdisj b hb
            · rcases hb with rfl | hb
              · exact (hdisj a ha).symm
              · exact hDdisj a ha b hb hab
          exact hDmax.2 hins (Set.subset_insert x D) (Set.mem_insert x D)
      have hfind : ∃ t ∈ ⋃₀ D, ¬ {x | x ∈ E₁ ∧ t ∈ x}.Countable := by
        by_contra hcon
        push Not at hcon
        apply hE₁
        have key : (⋃ t ∈ ⋃₀ D, {x | x ∈ E₁ ∧ t ∈ x}).Countable :=
          hT.biUnion (fun t ht => hcon t ht)
        refine key.mono ?_
        intro x hx
        obtain ⟨t, htx, ht⟩ := hcover x hx
        exact Set.mem_iUnion₂.2 ⟨t, ht, ⟨hx, htx⟩⟩
      obtain ⟨t, -, htc⟩ := hfind
      -- The members of `E₁` through `t`, with `t` removed.
      set Et : Set (Set α) := {x | x ∈ E₁ ∧ t ∈ x} with hEt
      set F : Set (Set α) := (fun x => x \ {t}) '' Et with hF
      have hF_prop : ∀ y ∈ F, y.Finite ∧ y.ncard ≤ n := by
        rintro y ⟨x, hxEt, rfl⟩
        obtain ⟨hxE₁, htx⟩ := hxEt
        have hxfin : x.Finite := (hE x (hE₁E hxE₁)).1
        have hxcard : x.ncard ≤ n + 1 := (hE x (hE₁E hxE₁)).2
        refine ⟨hxfin.sdiff, ?_⟩
        rw [Set.ncard_sdiff_singleton_of_mem htx]
        omega
      have hFnc : ¬ F.Countable := by
        intro hFc
        apply htc
        refine (hFc.image (fun y => insert t y)).mono ?_
        intro x hx
        obtain ⟨hxE₁, htx⟩ := hx
        refine ⟨x \ {t}, ⟨x, ⟨hxE₁, htx⟩, rfl⟩, ?_⟩
        exact insert_diff_singleton_eq_of_mem htx
      obtain ⟨C', hC'F, hC'nc, Δ', hΔ'fin, hΔ'⟩ := ih F hF_prop hFnc
      refine ⟨{x | x ∈ Et ∧ x \ {t} ∈ C'}, ?_, ?_, insert t Δ', hΔ'fin.insert t, ?_⟩
      · intro x hx
        exact hE₁E hx.1.1
      · intro hCc
        apply hC'nc
        refine (hCc.image (fun x => x \ {t})).mono ?_
        intro y hy
        obtain ⟨x, hxEt, rfl⟩ := hC'F hy
        exact ⟨x, ⟨hxEt, hy⟩, rfl⟩
      · intro x hx y hy hxy
        obtain ⟨hxE, hxC⟩ := hx
        obtain ⟨hyE, hyC⟩ := hy
        have htx : t ∈ x := hxE.2
        have hty : t ∈ y := hyE.2
        have hx_eq : insert t (x \ {t}) = x := insert_diff_singleton_eq_of_mem htx
        have hy_eq : insert t (y \ {t}) = y := insert_diff_singleton_eq_of_mem hty
        have hne : x \ {t} ≠ y \ {t} := by
          intro h
          apply hxy
          calc x = insert t (x \ {t}) := hx_eq.symm
            _ = insert t (y \ {t}) := by rw [h]
            _ = y := hy_eq
        have hI := hΔ' (x \ {t}) hxC (y \ {t}) hyC hne
        have key : x ∩ y = insert t ((x \ {t}) ∩ (y \ {t})) := by
          ext z
          by_cases hz : z = t <;> simp [hz, htx, hty]
        rw [key, hI]
    · exact ⟨D, fun x hx => hE₁E (hDsub hx), hDc, ∅, Set.finite_empty, fun x hx y hy hxy =>
        Set.disjoint_iff_inter_eq_empty.1 (hDdisj x hx y hy hxy)⟩

/-- Halbeisen 14.2. For an uncountable collection `E` of finite sets, we find an uncountable
sub-collection `C ⊆ E` and a finite set `Δ` so that any two different members of `C` meet exactly
in `Δ`. -/
theorem exists_uncountable_delta_system {α : Type u} (E : Set (Set α))
    (hfin : ∀ x ∈ E, x.Finite) (hE : ¬ E.Countable) :
    ∃ C ⊆ E, ¬ C.Countable ∧ ∃ Δ : Set α, Δ.Finite ∧
      ∀ x ∈ C, ∀ y ∈ C, x ≠ y → x ∩ y = Δ := by
  -- Some part of bounded size is uncountable, since `E` is the union of these parts.
  have hbig : ∃ n : ℕ, ¬ {x | x ∈ E ∧ x.ncard ≤ n}.Countable := by
    by_contra h
    push Not at h
    apply hE
    have hU : E = ⋃ n : ℕ, {x | x ∈ E ∧ x.ncard ≤ n} := by
      ext x
      simp only [Set.mem_iUnion, Set.mem_ofPred_eq]
      constructor
      · intro hx
        exact ⟨x.ncard, hx, le_rfl⟩
      · rintro ⟨n, hx, -⟩
        exact hx
    rw [hU]
    exact Set.countable_iUnion h
  obtain ⟨n, hn⟩ := hbig
  obtain ⟨C, hCsub, hC, Δ, hΔ, hpair⟩ :=
    delta_system_bounded n {x | x ∈ E ∧ x.ncard ≤ n} (fun x hx => ⟨hfin x hx.1, hx.2⟩) hn
  exact ⟨C, fun x hx => (hCsub hx).1, hC, Δ, hΔ, hpair⟩

end Halbeisen

end I14_2

section I14_3

/-!
## Halbeisen 14.3: the poset of finite partial functions satisfies the chain condition

The item says that whenever the codomain `J` is countable, the poset `Fn(I, J)` of finite partial
functions from an arbitrary set `I` to `J`, ordered by the forcing order, satisfies the countable
chain condition. The Lean statement takes `Fn(I, J)` to be `FnPoset I J` and the chain condition to be
the glossary notion `CCC`, in which every forcing antichain is countable. The codomain is given the
instance `[Countable J]`, which admits finite as well as countably infinite sets, as the book's
convention does. The index set `I` is arbitrary.

The proof follows the book. Take an uncountable antichain, pass to the family of domains, apply the
Δ-system argument to that family, and then find uncountably many conditions that agree on the common
root. The Δ-system step is the statement of Halbeisen 14.2. That item is stated in its own file, and this
file proves the same statement privately (`deltaSystem_aux`), in the form it is needed here: with a
bound on the sizes of the members.
-/

namespace Halbeisen

universe u v

open Set

/-- A private form of the Δ-system argument (Halbeisen 14.2) with a bound on the sizes of the members.
The induction is on the bound. In the step, either some point lies in uncountably many members, and
we remove that point and apply the hypothesis to the smaller sets, or every point lies in only
countably many members, and a maximal pairwise disjoint subfamily is uncountable, with root empty. -/
private theorem deltaSystem_aux {α : Type u} (n : ℕ) : ∀ E : Set (Set α),
    (∀ x ∈ E, x.Finite ∧ x.ncard ≤ n) → ¬ E.Countable →
      ∃ C ⊆ E, ¬ C.Countable ∧ ∃ Δ : Set α, Δ.Finite ∧
        ∀ x ∈ C, ∀ y ∈ C, x ≠ y → x ∩ y = Δ := by
  induction n with
  | zero =>
    intro E hE hnc
    exfalso
    apply hnc
    refine (countable_singleton (∅ : Set α)).mono fun x hx => ?_
    obtain ⟨hfin, hcard⟩ := hE x hx
    rw [mem_singleton_iff]
    exact (Set.ncard_eq_zero hfin).1 (Nat.le_zero.1 hcard)
  | succ n ih =>
    intro E hE hnc
    by_cases hx : ∃ x : α, ¬ {A ∈ E | x ∈ A}.Countable
    · obtain ⟨x, hx⟩ := hx
      have key : ∀ A : Set α, x ∈ A → A = insert x (A \ {x}) := fun A hA => by
        rw [Set.insert_sdiff_singleton, Set.insert_eq_of_mem hA]
      have hE' : ∀ B ∈ (fun A => A \ {x}) '' {A ∈ E | x ∈ A}, B.Finite ∧ B.ncard ≤ n := by
        rintro B ⟨A, ⟨hAE, hxA⟩, rfl⟩
        obtain ⟨hfin, hcard⟩ := hE A hAE
        refine ⟨hfin.subset sdiff_subset, ?_⟩
        rw [Set.ncard_sdiff_singleton_of_mem hxA]
        omega
      have hnc' : ¬ ((fun A => A \ {x}) '' {A ∈ E | x ∈ A}).Countable := by
        intro hc
        apply hx
        refine Set.countable_of_injective_of_countable_image ?_ hc
        rintro A ⟨hAE, hxA⟩ B ⟨hBE, hxB⟩ hAB
        have hAB' : A \ {x} = B \ {x} := hAB
        calc A = insert x (A \ {x}) := key A hxA
          _ = insert x (B \ {x}) := by rw [hAB']
          _ = B := (key B hxB).symm
      obtain ⟨C', hC'E, hC'nc, Δ', hΔ', hpair'⟩ := ih _ hE' hnc'
      refine ⟨{A ∈ E | x ∈ A ∧ A \ {x} ∈ C'}, fun A hA => hA.1, ?_, insert x Δ', hΔ'.insert x, ?_⟩
      · intro hc
        apply hC'nc
        refine (hc.image (fun A => A \ {x})).mono fun B hB => ?_
        obtain ⟨A, ⟨hAE, hxA⟩, hAB⟩ := hC'E hB
        have hAB' : A \ {x} = B := hAB
        refine ⟨A, ⟨hAE, hxA, ?_⟩, hAB⟩
        rw [hAB']
        exact hB
      · rintro A ⟨hAE, hxA, hA'⟩ B ⟨hBE, hxB, hB'⟩ hAB
        have hne : A \ {x} ≠ B \ {x} := by
          intro h
          apply hAB
          calc A = insert x (A \ {x}) := key A hxA
            _ = insert x (B \ {x}) := by rw [h]
            _ = B := (key B hxB).symm
        have hinter := hpair' _ hA' _ hB' hne
        ext z
        constructor
        · rintro ⟨hzA, hzB⟩
          by_cases hzx : z = x
          · subst hzx
            exact Set.mem_insert _ _
          · refine Set.mem_insert_of_mem _ ?_
            have hz : z ∈ (A \ {x}) ∩ (B \ {x}) := ⟨⟨hzA, hzx⟩, ⟨hzB, hzx⟩⟩
            rw [hinter] at hz
            exact hz
        · rintro (hzx | hz)
          · rw [hzx]
            exact ⟨hxA, hxB⟩
          · have hz' : z ∈ (A \ {x}) ∩ (B \ {x}) := by
              rw [hinter]
              exact hz
            exact ⟨hz'.1.1, hz'.2.1⟩
    · push Not at hx
      obtain ⟨m, hm⟩ := zorn_subset {D : Set (Set α) | D ⊆ E ∧ D.PairwiseDisjoint id} (by
        intro c hc hchain
        refine ⟨⋃₀ c, ⟨sUnion_subset fun s hs => (hc hs).1, ?_⟩, fun s hs => subset_sUnion_of_mem hs⟩
        intro a ha b hb hab
        obtain ⟨s, hs, has⟩ := ha
        obtain ⟨t, ht, hbt⟩ := hb
        show Disjoint a b
        rcases eq_or_ne s t with rfl | hst
        · exact (hc hs).2 has hbt hab
        rcases hchain hs ht hst with hsub | hsub
        · exact (hc ht).2 (hsub has) hbt hab
        · exact (hc hs).2 has (hsub hbt) hab)
      obtain ⟨hmE, hmD⟩ := hm.1
      have hcover : ∀ A ∈ E, A.Nonempty → ∃ d ∈ m, (A ∩ d).Nonempty := by
        intro A hAE hAne
        by_cases hAm : A ∈ m
        · exact ⟨A, hAm, by rw [inter_self]; exact hAne⟩
        by_contra hno
        have hmem : insert A m ∈ {D : Set (Set α) | D ⊆ E ∧ D.PairwiseDisjoint id} :=
          ⟨insert_subset_iff.2 ⟨hAE, hmE⟩, hmD.insert fun j hj _ =>
            Set.disjoint_iff_inter_eq_empty.2
              (Set.not_nonempty_iff_eq_empty.1 fun h => hno ⟨j, hj, h⟩)⟩
        have hmax : insert A m ≤ m := hm.2 hmem (subset_insert A m)
        exact hAm (hmax (mem_insert A m))
      have hsub : E ⊆ {∅} ∪ ⋃ d ∈ m, ⋃ y ∈ d, {A ∈ E | y ∈ A} := by
        intro A hAE
        by_cases hA : A.Nonempty
        · obtain ⟨d, hdm, z, hzA, hzd⟩ := hcover A hAE hA
          exact Set.mem_union_right _ (mem_biUnion hdm (mem_biUnion hzd ⟨hAE, hzA⟩))
        · exact Set.mem_union_left _ (mem_singleton_iff.2 (Set.not_nonempty_iff_eq_empty.1 hA))
      have hmnc : ¬ m.Countable := by
        intro hmc
        refine hnc (((countable_singleton (∅ : Set α)).union
          (hmc.biUnion fun d hd => ((hE d (hmE hd)).1.countable).biUnion fun y _ => hx y)).mono hsub)
      exact ⟨m, hmE, hmnc, ∅, finite_empty, fun a ha b hb hab =>
        Set.disjoint_iff_inter_eq_empty.1 (hmD ha hb hab)⟩

/-- Halbeisen 14.3. If `I` is an arbitrary set and `J` is countable, then the poset of finite partial
functions from `I` to `J` satisfies the countable chain condition. -/
theorem fnPoset_ccc {I : Type u} {J : Type v} [Countable J] : CCC (FnPoset I J) := by
  intro A hA
  by_contra hAnc
  have hEfin : ∀ K ∈ FnPoset.dom '' A, K.Finite := by
    rintro K ⟨p, _, rfl⟩
    exact p.2
  -- For a finite set `K`, the conditions of `A` with domain `K` form a countable family: such a
  -- condition is determined by its values on `K`, and there are countably many such values.
  have hfib : ∀ K : Set I, K.Finite → {p | p ∈ A ∧ p.dom = K}.Countable := by
    intro K hK
    have : Finite K := hK.to_subtype
    have hval : ∀ p : FnPoset I J, ∀ i, i ∉ p.dom → p.1 i = none := fun p i hi => by
      simpa [FnPoset.dom] using hi
    refine Set.countable_of_injective_of_countable_image
      (f := fun p : FnPoset I J => fun i : K => p.1 i.1) ?_ (Set.to_countable _)
    rintro p ⟨hpA, hpK⟩ q ⟨hqA, hqK⟩ hpq
    apply Subtype.ext
    funext i
    by_cases hi : i ∈ K
    · exact congrFun hpq ⟨i, hi⟩
    · have hpi : i ∉ p.dom := by
        rw [hpK]
        exact hi
      have hqi : i ∉ q.dom := by
        rw [hqK]
        exact hi
      rw [hval p i hpi, hval q i hqi]
  -- The domains of the conditions of `A` do not form a countable family.
  have hEnc : ¬ (FnPoset.dom '' A).Countable := by
    intro hEc
    apply hAnc
    refine (hEc.biUnion fun K hK => hfib K (hEfin K hK)).mono fun p hp => ?_
    exact mem_biUnion ⟨p, hp, rfl⟩ ⟨hp, rfl⟩
  -- Some bound on the sizes of the domains gives an uncountable family.
  obtain ⟨n, hn⟩ : ∃ n : ℕ, ¬ {K ∈ FnPoset.dom '' A | K.ncard ≤ n}.Countable := by
    by_contra hcon
    push Not at hcon
    apply hEnc
    have hsub : FnPoset.dom '' A ⊆ ⋃ n : ℕ, {K ∈ FnPoset.dom '' A | K.ncard ≤ n} :=
      fun K hK => Set.mem_iUnion.2 ⟨K.ncard, hK, le_rfl⟩
    exact (Set.countable_iUnion hcon).mono hsub
  obtain ⟨C, hCE, hCnc, Δ, hΔ, hpair⟩ := deltaSystem_aux n {K ∈ FnPoset.dom '' A | K.ncard ≤ n}
    (fun K hK => ⟨hEfin K hK.1, hK.2⟩) hn
  -- The conditions of `A` whose domains lie in `C` form an uncountable family.
  have hPnc : ¬ {p | p ∈ A ∧ p.dom ∈ C}.Countable := by
    intro hPc
    apply hCnc
    refine (hPc.image FnPoset.dom).mono ?_
    intro K hK
    obtain ⟨p, hpA, hpK⟩ := (hCE hK).1
    exact ⟨p, ⟨hpA, by rw [hpK]; exact hK⟩, hpK⟩
  -- Restricted to the common root `Δ`, the values take countably many forms, so uncountably many
  -- of them agree on `Δ`.
  obtain ⟨v, hv⟩ : ∃ v : (↥Δ → Option J),
      ¬ {p | p ∈ A ∧ p.dom ∈ C ∧ (fun i : ↥Δ => p.1 i.1) = v}.Countable := by
    have : Finite Δ := hΔ.to_subtype
    by_contra hcon
    push Not at hcon
    apply hPnc
    have hsub : {p | p ∈ A ∧ p.dom ∈ C} ⊆ ⋃ w : (↥Δ → Option J),
        {p | p ∈ A ∧ p.dom ∈ C ∧ (fun i : ↥Δ => p.1 i.1) = w} :=
      fun p hp => Set.mem_iUnion.2 ⟨fun i : ↥Δ => p.1 i.1, hp.1, hp.2, rfl⟩
    exact (Set.countable_iUnion hcon).mono hsub
  -- Among these, the domains form an uncountable set, so two of them differ.
  have hdomnc : ¬ (FnPoset.dom '' {p | p ∈ A ∧ p.dom ∈ C ∧ (fun i : ↥Δ => p.1 i.1) = v}).Countable := by
    intro hc
    apply hv
    have hfinK : ∀ K ∈ FnPoset.dom '' {p | p ∈ A ∧ p.dom ∈ C ∧ (fun i : ↥Δ => p.1 i.1) = v},
        K.Finite := by
      rintro K ⟨p, _, rfl⟩
      exact p.2
    refine (hc.biUnion fun K hK => hfib K (hfinK K hK)).mono fun p hp => ?_
    exact mem_biUnion ⟨p, hp, rfl⟩ ⟨hp.1, rfl⟩
  have hdiff : ∃ K1 ∈ FnPoset.dom '' {p | p ∈ A ∧ p.dom ∈ C ∧ (fun i : ↥Δ => p.1 i.1) = v},
      ∃ K2 ∈ FnPoset.dom '' {p | p ∈ A ∧ p.dom ∈ C ∧ (fun i : ↥Δ => p.1 i.1) = v}, K1 ≠ K2 := by
    by_contra hcon
    push Not at hcon
    exact hdomnc (Set.Subsingleton.finite fun K1 hK1 K2 hK2 => hcon K1 hK1 K2 hK2).countable
  obtain ⟨K1, ⟨p1, hp1, hd1⟩, K2, ⟨p2, hp2, hd2⟩, hK12⟩ := hdiff
  have hK1C : K1 ∈ C := by
    rw [← hd1]
    exact hp1.2.1
  have hK2C : K2 ∈ C := by
    rw [← hd2]
    exact hp2.2.1
  have hinter := hpair K1 hK1C K2 hK2C hK12
  have hne : p1 ≠ p2 := by
    rintro rfl
    exact hK12 (hd1.symm.trans hd2)
  -- Two distinct domains in `C` meet in `Δ`, and the two conditions agree on `Δ`.
  have hagree : ∀ i, p1.1 i ≠ none → p2.1 i ≠ none → p1.1 i = p2.1 i := by
    intro i h1 h2
    have hi1 : i ∈ K1 := by
      rw [← hd1]
      exact Option.isSome_iff_ne_none.2 h1
    have hi2 : i ∈ K2 := by
      rw [← hd2]
      exact Option.isSome_iff_ne_none.2 h2
    have hiΔ : i ∈ Δ := by
      rw [← hinter]
      exact ⟨hi1, hi2⟩
    have e1 := congrFun hp1.2.2 ⟨i, hiΔ⟩
    have e2 := congrFun hp2.2.2 ⟨i, hiΔ⟩
    exact e1.trans e2.symm
  -- The union of the two conditions is a finite partial function.
  have hsupp : ∀ i, ((p1.1 i).or (p2.1 i)).isSome → i ∈ FnPoset.dom p1 ∪ FnPoset.dom p2 := by
    intro i hi
    by_cases h : p1.1 i = none
    · right
      rw [h, Option.none_or] at hi
      exact hi
    · left
      exact Option.isSome_iff_ne_none.2 h
  have hfinr : {i | ((p1.1 i).or (p2.1 i)).isSome}.Finite :=
    (p1.2.union p2.2).subset hsupp
  have hcomp : Halbeisen.Compatible (· ≤ ·) p1 p2 := by
    unfold Halbeisen.Compatible
    refine ⟨⟨fun i => (p1.1 i).or (p2.1 i), hfinr⟩, ?_, ?_⟩
    · intro i hi
      show (p1.1 i).or (p2.1 i) = p1.1 i
      cases hx : p1.1 i with
      | none => exact absurd hx hi
      | some a => rfl
    · intro i hi
      show (p1.1 i).or (p2.1 i) = p2.1 i
      cases hx : p1.1 i with
      | none => rfl
      | some a =>
        have hag := hagree i (by rw [hx]; exact Option.some_ne_none a) hi
        rw [hx] at hag
        rw [← hag]
        rfl
  exact hA p1 hp1.1 p2 hp2.1 hne hcomp

end Halbeisen

end I14_3

section I14_4

/-!
## Halbeisen 14.4: the continuum version of Martin's Axiom fails

The item states that the statement MA(𝔠), Martin's Axiom for families of exactly the size of the
continuum, is false. In the glossary this is the negation of `Halbeisen.MAκ` at `Cardinal.continuum`,
where `MAκ κ` asks for generic filters on every nonempty ccc poset in `Type` and every family of at
most `κ` open dense sets. The statement is a single negated claim with no extra hypotheses.

The poset is the space of finite partial functions from `ℕ` to `Bool` (the book's `Fn(ω, 2)`). Its
family of dense sets has one member for each function `g : ℕ → Bool`, the sets of conditions that
disagree with `g` at some point of their domain, together with one member for each `n : ℕ`, the
conditions defined at `n`. There are `𝔠` such members. A generic filter would give a function
`f : ℕ → Bool` (the union of the filter), and the member belonging to `f` then forces `f` to differ
from itself at some point, which is impossible.

The chain condition is not taken from Corollary 14.3 (the book's route through the Δ-system lemma):
the poset is countable, so every antichain in it is countable. Countability is proved directly below.
-/

namespace Halbeisen

open Set

/-- Helper: membership in the domain of a finite partial function. -/
private theorem fn_mem_dom_iff (p : FnPoset ℕ Bool) (n : ℕ) : n ∈ p.dom ↔ p.1 n ≠ none := by
  simp [FnPoset.dom, Option.isSome_iff_ne_none]

/-- Helper: the graph of a finite partial function from `ℕ` to `Bool`, as a set of pairs, is
finite. -/
private theorem fn_graph_finite (p : FnPoset ℕ Bool) :
    {x : ℕ × Bool | p.1 x.1 = some x.2}.Finite := by
  refine (p.2.prod (Set.finite_univ (α := Bool))).subset ?_
  rintro ⟨i, b⟩ hx
  have hi : p.1 i ≠ none := by
    intro h
    have h1 : p.1 i = some b := hx
    rw [h] at h1
    simp at h1
  exact ⟨(fn_mem_dom_iff p i).2 hi, Set.mem_univ _⟩

/-- Helper: the poset of finite partial functions from `ℕ` to `Bool` is countable,
since a partial function is determined by its (finite) graph. -/
private theorem fn_countable_I14_4 : Countable (FnPoset ℕ Bool) := by
  let f : FnPoset ℕ Bool → Finset (ℕ × Bool) := fun p => (fn_graph_finite p).toFinset
  refine Function.Injective.countable (f := f) ?_
  intro p q h
  have hg : {x : ℕ × Bool | p.1 x.1 = some x.2} = {x : ℕ × Bool | q.1 x.1 = some x.2} := by
    have := congrArg (fun s : Finset (ℕ × Bool) => (s : Set (ℕ × Bool))) h
    simpa [f] using this
  have key : ∀ i b, p.1 i = some b ↔ q.1 i = some b := fun i b => by
    have := Set.ext_iff.1 hg (i, b)
    simpa using this
  apply Subtype.ext
  funext i
  cases hp : p.1 i with
  | none =>
    cases hq : q.1 i with
    | none => rfl
    | some c =>
      have h2 : p.1 i = some c := (key i c).2 hq
      rw [hp] at h2
      exact absurd h2 (by simp)
  | some b => exact ((key i b).1 hp).symm

/-- Helper: the poset of finite partial functions from `ℕ` to `Bool` satisfies the
countable chain condition, since it is countable. -/
private theorem fn_ccc_I14_4 : CCC (FnPoset ℕ Bool) := by
  have := fn_countable_I14_4
  intro A _
  exact Set.to_countable A

/-- Helper: a finite partial function has some undefined point, since its domain is
finite and `ℕ` is infinite. -/
private theorem fn_exists_none_I14_4 (p : FnPoset ℕ Bool) : ∃ n, p.1 n = none := by
  obtain ⟨n, hn⟩ := p.2.infinite_compl.nonempty
  refine ⟨n, ?_⟩
  simpa [FnPoset.dom] using hn

/-- Helper: a finite partial function can be extended to take any prescribed value
at any undefined point. -/
private theorem fn_extend (p : FnPoset ℕ Bool) (n : ℕ) (hn : p.1 n = none) (b : Bool) :
    ∃ q : FnPoset ℕ Bool, p ≤ q ∧ q.1 n = some b := by
  refine ⟨⟨Function.update p.1 n (some b), ?_⟩, ?_, by simp⟩
  · refine (p.2.insert n).subset ?_
    intro i hi
    by_cases h : i = n
    · subst h
      exact Set.mem_insert _ _
    · right
      have hi' : (p.1 i).isSome = true := by
        simpa [Function.update_of_ne h] using hi
      exact hi'
  · intro i hi
    have hin : i ≠ n := by
      rintro rfl
      exact hi hn
    simp [Function.update_of_ne hin]

/-- Helper: the dense set of conditions disagreeing with `g` at some point of their
domain. -/
private def fnDg (g : ℕ → Bool) : Set (FnPoset ℕ Bool) :=
  {p | ∃ n ∈ p.dom, p.1 n = some (!g n)}

/-- Helper: the dense set of conditions defined at `n`. -/
private def fnDn (n : ℕ) : Set (FnPoset ℕ Bool) :=
  {p | n ∈ p.dom}

/-- Helper: the family of dense sets, indexed by functions `g : ℕ → Bool` and by
natural numbers `n`. -/
private def fnFamily : ((ℕ → Bool) ⊕ ℕ) → Set (FnPoset ℕ Bool) :=
  Sum.elim fnDg fnDn

/-- Helper: each member of `fnDg g` is an upper set. -/
private theorem fnDg_isUpperSet (g : ℕ → Bool) : IsUpperSet (fnDg g) := by
  rintro p q hpq ⟨n, hn, hpn⟩
  have hne : p.1 n ≠ none := by
    rw [hpn]
    exact Option.some_ne_none _
  have hq : q.1 n = p.1 n := hpq n hne
  exact ⟨n, (fn_mem_dom_iff q n).2 (by rw [hq]; exact hne), by rw [hq, hpn]⟩

/-- Helper: each member of `fnDn n` is an upper set. -/
private theorem fnDn_isUpperSet (n : ℕ) : IsUpperSet (fnDn n) := by
  intro p q hpq hp
  have hne : p.1 n ≠ none := (fn_mem_dom_iff p n).1 hp
  have hq : q.1 n = p.1 n := hpq n hne
  exact (fn_mem_dom_iff q n).2 (by rw [hq]; exact hne)

/-- Helper: each `fnDg g` is dense. -/
private theorem fnDg_isCofinal (g : ℕ → Bool) : IsCofinal (fnDg g) := by
  intro p
  obtain ⟨n, hn⟩ := fn_exists_none_I14_4 p
  obtain ⟨q, hpq, hq⟩ := fn_extend p n hn (!g n)
  exact ⟨q, ⟨n, (fn_mem_dom_iff q n).2 (by rw [hq]; exact Option.some_ne_none _), hq⟩, hpq⟩

/-- Helper: each `fnDn n` is dense. -/
private theorem fnDn_isCofinal (n : ℕ) : IsCofinal (fnDn n) := by
  intro p
  by_cases hp : p.1 n = none
  · obtain ⟨q, hpq, hq⟩ := fn_extend p n hp false
    exact ⟨q, (fn_mem_dom_iff q n).2 (by rw [hq]; exact Option.some_ne_none _), hpq⟩
  · exact ⟨p, (fn_mem_dom_iff p n).2 hp, le_rfl⟩

/-- Helper: every member of the family is open and dense. -/
private theorem fnFamily_open_dense :
    ∀ d ∈ Set.range fnFamily, IsUpperSet d ∧ IsCofinal d := by
  rintro _ ⟨s, rfl⟩
  cases s with
  | inl g => exact ⟨fnDg_isUpperSet g, fnDg_isCofinal g⟩
  | inr n => exact ⟨fnDn_isUpperSet n, fnDn_isCofinal n⟩

/-- Helper: the family has at most `𝔠` members. -/
private theorem fnFamily_card_le : Cardinal.mk (Set.range fnFamily) ≤ Cardinal.continuum.{0} := by
  refine Cardinal.mk_range_le.trans ?_
  simp [Cardinal.mk_sum, Cardinal.two_power_aleph0, Cardinal.continuum_add_aleph0]

/-- Helper: a nonempty value of an option is the value `some` of its `getD` default. -/
private theorem option_eq_some_getD {x : Option Bool} (hx : x ≠ none) :
    x = some (x.getD false) := by
  cases x with
  | none => exact absurd rfl hx
  | some b => rfl

/-- Helper: there is no generic filter for the family. Given a filter `G` meeting
every member of the family, the union of `G` is a function `f : ℕ → Bool`, and `G` meets `fnDg f`,
which would force `f` to differ from itself. -/
private theorem fn_no_generic (G : Set (FnPoset ℕ Bool))
    (hG : IsGenericFilter (Set.range fnFamily) G) : False := by
  obtain ⟨⟨_, hdir, _⟩, hmeet⟩ := hG
  have hcons : ∀ p ∈ G, ∀ q ∈ G, ∀ n, p.1 n ≠ none → q.1 n ≠ none → p.1 n = q.1 n := by
    intro p hp q hq n hpn hqn
    obtain ⟨r, _, hpr, hqr⟩ := hdir p hp q hq
    exact (hpr n hpn).symm.trans (hqr n hqn)
  have hex : ∀ n, ∃ p, p ∈ G ∧ p.1 n ≠ none := by
    intro n
    obtain ⟨p, hpG, hpn⟩ := hmeet (fnDn n) ⟨Sum.inr n, rfl⟩
    exact ⟨p, hpG, (fn_mem_dom_iff p n).1 hpn⟩
  choose W hWG hWn using hex
  obtain ⟨f, hval⟩ : ∃ f : ℕ → Bool, ∀ p ∈ G, ∀ n, p.1 n ≠ none → p.1 n = some (f n) :=
    ⟨fun n => ((W n).1 n).getD false, fun p hp n hpn => by
      rw [hcons p hp (W n) (hWG n) n hpn (hWn n)]
      exact option_eq_some_getD (hWn n)⟩
  obtain ⟨p, hpG, hpf⟩ := hmeet (fnDg f) ⟨Sum.inl f, rfl⟩
  obtain ⟨n, _, hpn⟩ := hpf
  have hne : p.1 n ≠ none := by
    rw [hpn]
    exact Option.some_ne_none _
  have h2 := hval p hpG n hne
  rw [hpn] at h2
  have h3 := Option.some.inj h2
  generalize f n = b at h3
  cases b <;> simp at h3

/-- Halbeisen 14.4. The statement MA(𝔠) fails: there is a ccc poset and a family of at most 𝔠
open dense subsets of it with no generic filter. -/
theorem not_maKappa_continuum : ¬ MAκ Cardinal.continuum.{0} := by
  intro h
  obtain ⟨G, hG⟩ := h (FnPoset ℕ Bool) fn_ccc_I14_4 (Set.range fnFamily) fnFamily_open_dense
    fnFamily_card_le
  exact fn_no_generic G hG

end Halbeisen

end I14_4

section S_ma_implications

/-!
## Halbeisen 14.S.ma_implications: the chain MA, MA(σ-centred), MA(countable)

The item records two elementary facts about partial orders and then reads off a chain of implications between
Martin's Axiom and its variants for σ-centred and for countable posets. The Lean statements are four theorems. The
first two are facts about an arbitrary poset in an arbitrary universe: a countable poset is σ-centred, and a
σ-centred poset satisfies the countable chain condition (the glossary predicate `CCC`). The last two are the two
implications of the chain, stated with the glossary variant `MAProp` applied to the properties `IsSigmaCentred` and
`Countable`; the first takes the glossary predicate `MA` as its hypothesis-free antecedent. The composite implication
MA to MA(countable) is the composition of the two and is not stated separately. No hypothesis is added. The first
two facts are proved directly from the definitions: a countable poset is covered by the countably many singletons,
each of which is centred, and a centred set contains at most one member of a forcing antichain. The two implications
are instances of the monotonicity of the glossary variant `MAProp`. Nothing in the item is deferred.
-/

universe u

namespace Halbeisen

/-- Halbeisen 14.S.ma_implications. Every countable poset is σ-centred: it is the union of the countably many
singletons of its members, and each singleton is centred. -/
theorem countable_isSigmaCentred (P : Type u) [Preorder P] [Countable P] :
    IsSigmaCentred P := by
  refine ⟨Set.range (fun p : P => ({p} : Set P)), Set.countable_range _, ?_, ?_⟩
  · rintro c ⟨p, rfl⟩ F hF
    refine ⟨p, fun q hq => ?_⟩
    have hqp : q = p := Set.mem_singleton_iff.mp (hF (Finset.mem_coe.mpr hq))
    subst hqp
    exact le_rfl
  · apply Set.eq_univ_of_forall
    intro p
    exact Set.mem_sUnion.mpr ⟨{p}, ⟨p, rfl⟩, Set.mem_singleton p⟩

/-- Halbeisen 14.S.ma_implications. Every σ-centred poset satisfies the countable chain condition: distinct
members of a forcing antichain cannot lie in a common centred set, so each centred set contributes at most one
member. -/
theorem isSigmaCentred_ccc (P : Type u) [Preorder P] (hP : IsSigmaCentred P) : CCC P := by
  classical
  obtain ⟨C, hCc, hCcen, hCcov⟩ := hP
  intro A hA
  -- a centred set holds at most one member of a forcing antichain
  have hsub : ∀ c ∈ C, (A ∩ c).Subsingleton := by
    intro c hc a ha b hb
    by_contra hab
    obtain ⟨p, hp⟩ := hCcen c hc ({a, b} : Finset P) (by
      intro x hx
      simp only [Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton] at hx
      rcases hx with rfl | rfl
      · exact ha.2
      · exact hb.2)
    exact hA a ha.1 b hb.1 hab ⟨p, hp a (by simp), hp b (by simp)⟩
  have hcover : A ⊆ ⋃ c ∈ C, A ∩ c := by
    intro a ha
    have hmem : a ∈ ⋃₀ C := by
      rw [hCcov]
      exact Set.mem_univ a
    obtain ⟨c, hc, hac⟩ := Set.mem_sUnion.mp hmem
    exact Set.mem_biUnion hc ⟨ha, hac⟩
  refine Set.Countable.mono hcover (Set.Countable.biUnion hCc fun c hc => (hsub c hc).countable)

/-- Halbeisen 14.S.ma_implications. Martin's Axiom implies MA(σ-centred), since every σ-centred poset satisfies
the countable chain condition. -/
theorem ma_implies_maProp_sigma_centred :
    MA → MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P) := by
  intro h
  exact MAProp.mono (fun P _ hP => isSigmaCentred_ccc P hP) (ma_iff_maProp_ccc.mp h)

/-- Halbeisen 14.S.ma_implications. MA(σ-centred) implies MA(countable), since every countable poset is
σ-centred. -/
theorem maProp_sigma_centred_implies_maProp_countable :
    MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P) →
      MAProp (fun (P : Type) [Preorder P] => Countable P) := by
  intro h
  exact MAProp.mono (fun P _ hP => countable_isSigmaCentred P) h

end Halbeisen

end S_ma_implications

section I14_5

/-!
## Halbeisen 14.5: the pseudo-intersection number under MA(σ-centred)

The item states that the restriction of Martin's Axiom to σ-centred posets, MA(σ-centred), implies
that the pseudo-intersection number 𝔭 equals the continuum 𝔠. The hypothesis is the glossary
predicate `MAProp` applied to the property `IsSigmaCentred`, which quantifies over nonempty posets in
`Type` and families of fewer than 𝔠 open dense sets. The pseudo-intersection number is the glossary
definition `pseudoIntersectionNumber`, a least cardinal taken over families in `[ω]^ω` with the
strong finite intersection property and no pseudo-intersection. The statement is the single equation
of the item.

The proof works with the poset of pairs `⟨s, E⟩`, where `s` is a finite set of naturals and `E` is a
finite set of members of the family. A pair extends another when its finite set grows, its family
grows, and every new natural lies in the intersection of the smaller family. Pairs with a fixed first
coordinate are centred, so the poset is σ-centred. For each member `x` and each `n`, the pairs whose
family contains `x` and whose finite set has more than `n` elements form an open dense set; there are
fewer than 𝔠 of these. A generic filter then gives an infinite set, the union of the finite sets it
contains, which is almost contained in every member of the family. The case of an empty family is
handled directly.
-/

namespace Halbeisen

section SigmaCentredProof

open scoped Classical

/-- A condition for the pseudo-intersection argument: a finite set `s` of naturals together with a
finite set `E` of members of the family `F`. -/
private structure Cond (F : Set (Set ℕ)) where
  /-- The naturals committed to so far. -/
  s : Finset ℕ
  /-- The members of the family that the condition promises to keep almost containing the set. -/
  E : Finset ↥F

/-- The order on conditions: the finite set grows, the family grows, and each new natural lies in
the intersection of the smaller family. -/
private instance instPreorderCond (F : Set (Set ℕ)) : Preorder (Cond F) where
  le p q := p.s ⊆ q.s ∧ p.E ⊆ q.E ∧ ∀ n ∈ q.s, n ∉ p.s → ∀ x ∈ p.E, n ∈ (x : Set ℕ)
  le_refl p := ⟨subset_rfl, subset_rfl, fun _ hn hn' => absurd hn hn'⟩
  le_trans p q r h1 h2 := by
    refine ⟨h1.1.trans h2.1, h1.2.1.trans h2.2.1, fun n hn hnp x hx => ?_⟩
    by_cases hnq : n ∈ q.s
    · exact h1.2.2 n hnq hnp x hx
    · exact h2.2.2 n hn hnq x (h1.2.1 hx)

private instance instNonemptyCond (F : Set (Set ℕ)) : Nonempty (Cond F) := ⟨⟨∅, ∅⟩⟩

/-- The intersection of finitely many members of a family with the strong finite intersection
property is infinite. -/
private lemma infinite_biInter (F : Set (Set ℕ)) (hs : HasSFIP F) (E : Finset ↥F) :
    (⋂ y ∈ E, (y : Set ℕ)).Infinite := by
  have h := hs (E.image Subtype.val) (by
    intro x hx
    obtain ⟨y, -, rfl⟩ := Finset.mem_image.mp (Finset.mem_coe.mp hx)
    exact y.2)
  simpa [Finset.set_biInter_finset_image] using h

/-- The open dense set of conditions whose family contains `x` and whose finite set has more than
`n` elements. -/
private def Dset_I14_5 (F : Set (Set ℕ)) (x : ↥F) (n : ℕ) : Set (Cond F) :=
  {p | x ∈ p.E ∧ n < p.s.card}

private lemma dset_upper_I14_5 (F : Set (Set ℕ)) (x : ↥F) (n : ℕ) : IsUpperSet (Dset_I14_5 F x n) := by
  intro p q hpq hp
  exact ⟨hpq.2.1 hp.1, lt_of_lt_of_le hp.2 (Finset.card_le_card hpq.1)⟩

private lemma dset_cofinal_I14_5 (F : Set (Set ℕ)) (hs : HasSFIP F) (x : ↥F) (n : ℕ) :
    IsCofinal (Dset_I14_5 F x n) := by
  intro p
  have hA := infinite_biInter F hs p.E
  have hB : ((⋂ y ∈ p.E, (y : Set ℕ)) \ (p.s : Set ℕ)).Infinite :=
    hA.sdiff (Finset.finite_toSet p.s)
  obtain ⟨T, hT, hTcard⟩ := hB.exists_subset_card_eq (n + 1)
  refine ⟨⟨p.s ∪ T, insert x p.E⟩, ⟨Finset.mem_insert_self _ _, ?_⟩, ?_, ?_, ?_⟩
  · have : T.card ≤ (p.s ∪ T).card := Finset.card_le_card Finset.subset_union_right
    show n < (p.s ∪ T).card
    omega
  · exact Finset.subset_union_left
  · exact Finset.subset_insert _ _
  · intro m hm hmp y hy
    have hmT : m ∈ T := by
      rcases Finset.mem_union.mp hm with h | h
      · exact absurd h hmp
      · exact h
    have hmA := hT (Finset.mem_coe.mpr hmT)
    exact Set.mem_iInter₂.mp hmA.1 y hy

/-- The conditions with a fixed finite set form a centred set, and these sets cover the poset. -/
private lemma sigmaCentred (F : Set (Set ℕ)) : IsSigmaCentred (Cond F) := by
  refine ⟨Set.range (fun s : Finset ℕ => {p : Cond F | p.s = s}), Set.countable_range _, ?_, ?_⟩
  · rintro c ⟨s, rfl⟩ G hG
    have hqs : ∀ q ∈ G, q.s = s := fun q hq => hG (Finset.mem_coe.mpr hq)
    refine ⟨⟨s, G.biUnion (fun q => q.E)⟩, fun q hq => ⟨?_, ?_, ?_⟩⟩
    · show q.s ⊆ s
      rw [hqs q hq]
    · exact Finset.subset_biUnion_of_mem (fun q : Cond F => q.E) hq
    · intro m hm hmq y _
      exact (hmq (by rw [hqs q hq]; exact hm)).elim
  · exact Set.eq_univ_of_forall fun p => ⟨{p' : Cond F | p'.s = p.s}, ⟨p.s, rfl⟩, rfl⟩

/-- If `F` has the sfip and fewer than 𝔠 members, then `F` has a pseudo-intersection, using MA for
σ-centred posets. -/
private lemma hasPseudoIntersection_of_lt
    (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P)) (F : Set (Set ℕ))
    (hs : HasSFIP F) (hlt : Cardinal.mk F < Cardinal.continuum.{0}) : HasPseudoIntersection F := by
  rcases Set.eq_empty_or_nonempty F with hF | ⟨x0, hx0⟩
  · exact ⟨Set.univ, Set.infinite_univ, fun x hx => by simp [hF] at hx⟩
  set D : Set (Set (Cond F)) := Set.range (fun xn : ↥F × ℕ => Dset_I14_5 F xn.1 xn.2) with hDdef
  have hD : ∀ d ∈ D, IsUpperSet d ∧ IsCofinal d := by
    rintro d ⟨⟨x, n⟩, rfl⟩
    exact ⟨dset_upper_I14_5 F x n, dset_cofinal_I14_5 F hs x n⟩
  have hcard : Cardinal.mk D < Cardinal.continuum.{0} := by
    calc Cardinal.mk D ≤ Cardinal.mk (↥F × ℕ) := Cardinal.mk_range_le
      _ = Cardinal.mk ↥F * Cardinal.aleph0 := by simp [Cardinal.mk_prod]
      _ < Cardinal.continuum.{0} :=
        Cardinal.mul_lt_of_lt Cardinal.aleph0_le_continuum hlt Cardinal.aleph0_lt_continuum
  obtain ⟨G, hG⟩ := hMA (Cond F) (sigmaCentred F) D hD hcard
  have hGf := hG.1
  have hmeet := hG.2
  have hinf : ({n | ∃ p ∈ G, n ∈ p.s} : Set ℕ).Infinite := by
    apply Set.infinite_of_forall_exists_gt
    intro a
    obtain ⟨p, hpG, hpd⟩ := hmeet (Dset_I14_5 F ⟨x0, hx0⟩ (a + 1)) ⟨(⟨x0, hx0⟩, a + 1), rfl⟩
    have hcardp : a + 1 < p.s.card := hpd.2
    by_contra hcon
    simp only [not_exists, not_and, not_lt] at hcon
    have hsub : p.s ⊆ Finset.range (a + 1) := fun b hb =>
      Finset.mem_range.mpr (Nat.lt_succ_of_le (hcon b ⟨p, hpG, hb⟩))
    have := Finset.card_le_card hsub
    simp only [Finset.card_range] at this
    omega
  refine ⟨{n | ∃ p ∈ G, n ∈ p.s}, hinf, fun x hx => ?_⟩
  unfold AlmostSubset
  obtain ⟨p, hpG, hpd⟩ := hmeet (Dset_I14_5 F ⟨x, hx⟩ 0) ⟨(⟨x, hx⟩, 0), rfl⟩
  apply (Finset.finite_toSet p.s).subset
  intro n hn
  obtain ⟨hnG, hnx⟩ := hn
  obtain ⟨r, hrG, hnr⟩ := hnG
  by_contra hnp
  have hnp' : n ∉ p.s := fun h => hnp (Finset.mem_coe.mpr h)
  obtain ⟨q, hqG, hpq, hrq⟩ := hGf.2.1 p hpG r hrG
  exact hnx (hpq.2.2 n (hrq.1 hnr) hnp' ⟨x, hx⟩ hpd.1)

end SigmaCentredProof

/-- Halbeisen 14.5. If every σ-centred poset has the property that every family of fewer than 𝔠
open dense subsets admits a generic filter, then the pseudo-intersection number 𝔭 is 𝔠. -/
theorem pseudoIntersectionNumber_eq_continuum_of_ma_sigma_centred
    (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P)) :
    pseudoIntersectionNumber = Cardinal.continuum.{0} := by
  apply le_antisymm pseudoIntersectionNumber_le_continuum
  obtain ⟨F, -, hs, hn, hcard⟩ := pseudoIntersectionNumber_exists_witness
  rw [← hcard]
  by_contra hlt
  simp only [not_le] at hlt
  exact hn (hasPseudoIntersection_of_lt hMA F hs hlt)

end Halbeisen

end I14_5

section I14_6

/-!
## Halbeisen 14.6: coding subfamilies of an almost disjoint family by subsets of ω

The item says that, under Martin's Axiom for σ-centred posets, every subfamily `B` of an almost
disjoint family `A ⊆ [ω]^ω` of cardinality `κ < 𝔠` is coded by a single set `c ⊆ ω`: a member `x` of
`A` meets `c` in an infinite set exactly when `x` lies in `B`. The family `A` is a set of infinite
subsets of ω, which is the same thing as the book's indexed family `{x_α : α ∈ κ}`. The Lean statement
takes the book's standing assumption that neither `B` nor `A \ B` is empty as hypotheses; the claim
holds without them, since `c = ∅` and `c = ω` work in those cases. The infinite-cardinality clause
`ℵ₀ ≤ κ` is added as a hypothesis because the book's `κ` is an infinite cardinal. The claim
`|c ∩ x| = ω` is stated with `Cardinal.mk` and `Cardinal.aleph0`.

The proof works in a forcing poset of pairs `(s, E)`, where `s` is a finite subset of ω and `E` is a
finite subfamily of `A \ B`. Each point of `B` is given the dense sets of pairs whose finite set reaches
arbitrarily large points of that member, and each point of `A \ B` the dense set of pairs whose family
contains it. A generic filter for these sets yields the code `c`, the union of the finite sets it
contains. The poset is σ-centred, since the pairs with a fixed finite set form a centred family, so
the hypothesis applies. The argument is self-contained and does not use Theorem 14.5 or Proposition
9.5.
-/

namespace Halbeisen

open Set

/-- The forcing poset of the proof, as a type: a pair `(s, E)` of a finite set `s` of naturals and a
finite set `E` of members of the family `C`. -/
private def CodePt (C : Set (Set ℕ)) : Type :=
  {p : Finset ℕ × Set (Set ℕ) // p.2 ⊆ C ∧ p.2.Finite}

/-- The order of the proof: `(s, E) ≤ (t, F)` when `s ⊆ t`, `E ⊆ F`, and no point added to `s` lies in a
member of `E`. -/
private abbrev CodeLe {C : Set (Set ℕ)} (p q : CodePt C) : Prop :=
  p.1.1 ⊆ q.1.1 ∧ p.1.2 ⊆ q.1.2 ∧ ∀ n ∈ q.1.1, n ∉ p.1.1 → ∀ y ∈ p.1.2, n ∉ y

private theorem codeLe_refl {C : Set (Set ℕ)} (p : CodePt C) : CodeLe p p :=
  ⟨Finset.Subset.refl _, Set.Subset.refl _, fun _ hn hn' => absurd hn hn'⟩

private theorem codeLe_trans {C : Set (Set ℕ)} {p q r : CodePt C} (hpq : CodeLe p q)
    (hqr : CodeLe q r) : CodeLe p r :=
  ⟨Finset.Subset.trans hpq.1 hqr.1, Set.Subset.trans hpq.2.1 hqr.2.1,
    fun n hn hnp y hy hny => by
      by_cases hnq : n ∈ q.1.1
      · exact hpq.2.2 n hnq hnp y hy hny
      · exact hqr.2.2 n hn hnq y (hpq.2.1 hy) hny⟩

private instance codePt_preorder (C : Set (Set ℕ)) : Preorder (CodePt C) where
  le p q := CodeLe p q
  le_refl p := codeLe_refl p
  le_trans _ _ _ hpq hqr := codeLe_trans hpq hqr

private theorem codeLe_iff {C : Set (Set ℕ)} {p q : CodePt C} : p ≤ q ↔ CodeLe p q := Iff.rfl

private instance codePt_nonempty (C : Set (Set ℕ)) : Nonempty (CodePt C) :=
  ⟨⟨(∅, ∅), Set.empty_subset _, Set.finite_empty⟩⟩

/-- If two points have the same finite set and the family of the first is contained in the second's,
the first is below the second. -/
private theorem codeLe_of_fst_eq {C : Set (Set ℕ)} {p q : CodePt C} (hs : p.1.1 = q.1.1)
    (hE : p.1.2 ⊆ q.1.2) : p ≤ q :=
  codeLe_iff.2 ⟨hs.subset, hE,
    fun n hn hnp => absurd hn (by rw [hs] at hnp; exact hnp)⟩

/-- The points whose family contains `x`. -/
private def codeSmall (C : Set (Set ℕ)) (x : Set ℕ) : Set (CodePt C) :=
  {p | x ∈ p.1.2}

/-- The points whose finite set contains some `n ≥ k` lying in `x`. -/
private def codeBig (C : Set (Set ℕ)) (x : Set ℕ) (k : ℕ) : Set (CodePt C) :=
  {p | ∃ n, k ≤ n ∧ n ∈ p.1.1 ∧ n ∈ x}

private theorem codeSmall_isUpperSet (C : Set (Set ℕ)) (x : Set ℕ) :
    IsUpperSet (codeSmall C x) := by
  intro p q hpq hp
  exact (codeLe_iff.1 hpq).2.1 hp

private theorem codeSmall_cofinal {C : Set (Set ℕ)} {x : Set ℕ} (hx : x ∈ C) :
    IsCofinal (codeSmall C x) := by
  intro p
  refine ⟨⟨(p.1.1, insert x p.1.2), Set.insert_subset_iff.2 ⟨hx, p.2.1⟩, p.2.2.insert x⟩,
    Set.mem_insert x _, codeLe_iff.2 ⟨Finset.Subset.refl _, Set.subset_insert _ _,
      fun n hn hnp => absurd hn hnp⟩⟩

private theorem codeBig_isUpperSet (C : Set (Set ℕ)) (x : Set ℕ) (k : ℕ) :
    IsUpperSet (codeBig C x k) := by
  rintro p q hpq ⟨n, hkn, hnp, hnx⟩
  exact ⟨n, hkn, (codeLe_iff.1 hpq).1 hnp, hnx⟩

private theorem codeBig_cofinal {C : Set (Set ℕ)} {x : Set ℕ} (k : ℕ) (hxinf : x.Infinite)
    (hsep : ∀ y ∈ C, (x ∩ y).Finite) : IsCofinal (codeBig C x k) := by
  intro p
  have hU : (⋃ y ∈ p.1.2, x ∩ y).Finite :=
    p.2.2.biUnion (fun y hy => hsep y (p.2.1 hy))
  have hT : (x \ ⋃ y ∈ p.1.2, x ∩ y).Infinite := hxinf.sdiff hU
  obtain ⟨n, hn, hnk⟩ : ∃ n ∈ x \ ⋃ y ∈ p.1.2, x ∩ y, k < n := by
    by_contra hcon
    push Not at hcon
    exact hT ((Set.finite_Iic k).subset fun n hn => Set.mem_Iic.2 (hcon n hn))
  refine ⟨⟨(insert n p.1.1, p.1.2), p.2⟩, ⟨n, hnk.le, Finset.mem_insert_self n _, hn.1⟩,
    codeLe_iff.2 ⟨Finset.subset_insert _ _, Set.Subset.refl _, fun m hm hmp y hy hmy => ?_⟩⟩
  rcases Finset.mem_insert.1 hm with rfl | hm'
  · exact hn.2 (Set.mem_iUnion₂.2 ⟨y, hy, hn.1, hmy⟩)
  · exact hmp hm'

/-- The pairs with a fixed finite set form a centred family, and there are countably many such
families, so the poset is σ-centred. -/
private theorem codePt_sigmaCentred (C : Set (Set ℕ)) : IsSigmaCentred (CodePt C) := by
  classical
  refine ⟨Set.range (fun s : Finset ℕ => {p : CodePt C | p.1.1 = s}), Set.countable_range _,
    ?_, ?_⟩
  · rintro _ ⟨s, rfl⟩
    have key : ∀ F : Finset (CodePt C), (F : Set (CodePt C)) ⊆ {p | p.1.1 = s} →
        ∃ b : CodePt C, b.1.1 = s ∧ ∀ q ∈ F, q ≤ b := by
      intro F
      refine Finset.induction_on F ?_ ?_
      · intro _
        exact ⟨⟨(s, ∅), Set.empty_subset _, Set.finite_empty⟩, rfl, by simp⟩
      · intro a F _ ih hsub
        obtain ⟨b, hbs, hb⟩ :=
          ih (fun q hq => hsub (Finset.mem_coe.2 (Finset.mem_insert_of_mem hq)))
        have ha : a.1.1 = s := hsub (Finset.mem_coe.2 (Finset.mem_insert_self a F))
        have hsubU : b.1.2 ∪ a.1.2 ⊆ C := Set.union_subset b.2.1 a.2.1
        have hfinU : (b.1.2 ∪ a.1.2).Finite := b.2.2.union a.2.2
        refine ⟨⟨(s, b.1.2 ∪ a.1.2), hsubU, hfinU⟩, rfl, ?_⟩
        intro q hq
        rcases Finset.mem_insert.1 hq with rfl | hq'
        · exact codeLe_of_fst_eq ha Set.subset_union_right
        · exact le_trans (hb q hq') (codeLe_of_fst_eq hbs Set.subset_union_left)
    intro F hF
    obtain ⟨b, _, hb⟩ := key F hF
    exact ⟨b, hb⟩
  · refine Set.eq_univ_of_forall fun p => Set.mem_sUnion.2 ⟨{q : CodePt C | q.1.1 = p.1.1},
      ⟨p.1.1, rfl⟩, rfl⟩

/-- Halbeisen 14.6. Assume the σ-centred form of Martin's Axiom. Take an infinite cardinal `κ` below `𝔠`,
and an almost disjoint collection `A` of infinite subsets of ω having `κ` members. Pick a part `B` of `A`
whose complement in `A` is also nonempty. Then some `c ⊆ ω` meets each `x ∈ A` in a countably infinite
set exactly when `x` belongs to `B`. -/
theorem exists_code_subset_of_ma_sigma_centred
    (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P))
    {κ : Cardinal.{0}} (hκ : Cardinal.aleph0 ≤ κ) (hκc : κ < Cardinal.continuum.{0})
    {A B : Set (Set ℕ)} (hA : IsAlmostDisjointFamily A) (hAκ : Cardinal.mk A = κ)
    (hBA : B ⊆ A) (hBne : B.Nonempty) (hCne : (A \ B).Nonempty) :
    ∃ c : Set ℕ, ∀ x ∈ A, (Cardinal.mk ↥(c ∩ x) = Cardinal.aleph0 ↔ x ∈ B) := by
  classical
  -- The book's standing assumptions on `B` are not needed: the argument below works for every `B ⊆ A`.
  have _hBA := hBA
  have _hBne := hBne
  have _hCne := hCne
  have hAinf : ∀ x ∈ A, x.Infinite := fun x hx => ((mem_infSubsets_nat _ _).1 (hA.1 hx)).2
  have hsep : ∀ x : Set ℕ, x ∈ A → x ∈ B → ∀ y ∈ A \ B, (x ∩ y).Finite := by
    intro x hxA hxB y hy
    exact hA.2 x hxA y ((Set.mem_sdiff y).1 hy).1
      (fun h => ((Set.mem_sdiff y).1 hy).2 (by rw [← h]; exact hxB))
  obtain ⟨g, hg⟩ : ∃ g : ↥A × ℕ → Set (CodePt (A \ B)),
      ∀ (x : ↥A) (k : ℕ), g (x, k) =
        if (x : Set ℕ) ∈ B then codeBig (A \ B) (x : Set ℕ) k else codeSmall (A \ B) (x : Set ℕ) :=
    ⟨fun z => if (z.1 : Set ℕ) ∈ B then codeBig (A \ B) (z.1 : Set ℕ) z.2
      else codeSmall (A \ B) (z.1 : Set ℕ), fun _ _ => rfl⟩
  have hgB : ∀ (x : ↥A) (k : ℕ), (x : Set ℕ) ∈ B → g (x, k) = codeBig (A \ B) (x : Set ℕ) k := by
    intro x k h
    simp [hg, h]
  have hgC : ∀ (x : ↥A) (k : ℕ), (x : Set ℕ) ∉ B → g (x, k) = codeSmall (A \ B) (x : Set ℕ) := by
    intro x k h
    simp [hg, h]
  have hdense : ∀ d ∈ Set.range g, IsUpperSet d ∧ IsCofinal d := by
    rintro d ⟨⟨x, k⟩, rfl⟩
    by_cases hxB : (x : Set ℕ) ∈ B
    · rw [hgB x k hxB]
      exact ⟨codeBig_isUpperSet _ _ _,
        codeBig_cofinal k (hAinf _ x.2) (hsep _ x.2 hxB)⟩
    · rw [hgC x k hxB]
      exact ⟨codeSmall_isUpperSet _ _, codeSmall_cofinal (Set.mem_sdiff_of_mem x.2 hxB)⟩
  have hcard : Cardinal.mk (Set.range g) < Cardinal.continuum.{0} := by
    calc Cardinal.mk (Set.range g) ≤ Cardinal.mk (↥A × ℕ) := Cardinal.mk_range_le
      _ = κ := by
        simp only [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_nat, hAκ]
        exact Cardinal.mul_eq_left hκ hκ Cardinal.aleph0_ne_zero
      _ < Cardinal.continuum.{0} := hκc
  obtain ⟨G, hG⟩ := hMA (CodePt (A \ B)) (codePt_sigmaCentred _) (Set.range g) hdense hcard
  obtain ⟨⟨_, hdir, _⟩, hmeet⟩ := hG
  obtain ⟨c, hc⟩ : ∃ c : Set ℕ, ∀ n, n ∈ c ↔ ∃ p ∈ G, n ∈ p.1.1 :=
    ⟨{n | ∃ p ∈ G, n ∈ p.1.1}, fun n => Iff.rfl⟩
  have hcB : ∀ x : Set ℕ, x ∈ A → x ∈ B → (c ∩ x).Infinite := by
    intro x hx hxB hfin
    obtain ⟨M, hM⟩ := hfin.bddAbove
    obtain ⟨p, hpG, hpd⟩ := hmeet (g (⟨x, hx⟩, M + 1)) ⟨(⟨x, hx⟩, M + 1), rfl⟩
    rw [hgB ⟨x, hx⟩ (M + 1) hxB] at hpd
    obtain ⟨n, hkn, hnp, hnx⟩ := hpd
    have hnc : n ∈ c ∩ x := ⟨(hc n).2 ⟨p, hpG, hnp⟩, hnx⟩
    have := hM hnc
    omega
  have hcC : ∀ x : Set ℕ, x ∈ A → x ∉ B → (c ∩ x).Finite := by
    intro x hx hxB
    obtain ⟨p, hpG, hpd⟩ := hmeet (g (⟨x, hx⟩, 0)) ⟨(⟨x, hx⟩, 0), rfl⟩
    rw [hgC ⟨x, hx⟩ 0 hxB] at hpd
    have hpx : x ∈ p.1.2 := hpd
    have hsub : c ∩ x ⊆ ↑p.1.1 := by
      rintro n ⟨hnc, hnx⟩
      obtain ⟨q, hqG, hnq⟩ := (hc n).1 hnc
      obtain ⟨r, hrG, hpr, hqr⟩ := hdir p hpG q hqG
      have hnr : n ∈ r.1.1 := (codeLe_iff.1 hqr).1 hnq
      by_contra hnp
      exact (codeLe_iff.1 hpr).2.2 n hnr (fun h => hnp (Finset.mem_coe.2 h)) x hpx hnx
    exact (Finset.finite_toSet p.1.1).subset hsub
  refine ⟨c, fun x hx => ⟨fun h => ?_, fun hxB => ?_⟩⟩
  · by_contra hxB
    have hfin := hcC x hx hxB
    have := hfin.to_subtype
    have hlt := Cardinal.lt_aleph0_of_finite ↥(c ∩ x)
    rw [h] at hlt
    exact lt_irrefl _ hlt
  · have := (hcB x hx hxB).to_subtype
    exact Cardinal.mk_eq_aleph0 _

end Halbeisen

end I14_6

section I14_7

/-!
## Halbeisen 14.7: consequences of MA(σ-centred) for powers of the continuum

The item assumes MA(σ-centred), the instance of MA(PP) for the property of being σ-centred. Under that
assumption it claims two things: for every infinite cardinal κ below the continuum, the power 2^κ equals
the continuum; and, as a consequence, the continuum is a regular cardinal. The two claims are stated as
separate theorems, each under the same hypothesis. Cardinals are those of universe `0`, and "infinite"
means at least `ℵ₀`.

The proof of the first claim takes a mad family of size `𝔠` and passes to a subfamily `A` of size `κ`.
For each subfamily `B ⊆ A` a single set of naturals is found that meets the members of `B` in infinite
sets and the members of `A \ B` in finite sets. This is done by one forcing poset of finite
approximations, which is σ-centred and is forced to meet fewer than `𝔠` dense sets. Distinct subfamilies
give distinct sets, so `2^κ ≤ 𝔠`, and `𝔠 ≤ 2^κ` holds for every infinite `κ`. The second claim assumes
that the cofinality of `𝔠` is below `𝔠`; König's theorem then gives `𝔠 < 𝔠^κ`, while the first claim
gives `𝔠^κ = 𝔠`.

The helper declarations of the proof are private to this file.
-/

namespace Halbeisen

open Set

/-- A finite approximation to a coding set. It records a finite set `s` of naturals already put into
the code, a finite list `G` of members of the family `A` that the approximation promises to avoid, once
they are outside `B`, and the proof that the promised sets lie in `A`. -/
private structure CodeCond (A B : Set (Set ℕ)) where
  s : Finset ℕ
  G : Finset (Set ℕ)
  hG : ∀ z ∈ G, z ∈ A

/-- The order on approximations: `p ≤ q` says that `q` extends `p`. New naturals added by `q` avoid every
promised set of `p` that lies outside `B`. -/
private instance codeCondPreorder (A B : Set (Set ℕ)) : Preorder (CodeCond A B) where
  le p q := p.s ⊆ q.s ∧ p.G ⊆ q.G ∧ ∀ m ∈ q.s, m ∉ p.s → ∀ z ∈ p.G, z ∉ B → m ∉ z
  le_refl p := ⟨subset_rfl, subset_rfl, fun _ hm hmp => (hmp hm).elim⟩
  le_trans p q r h1 h2 :=
    ⟨h1.1.trans h2.1, h1.2.1.trans h2.2.1, fun m hm hmp z hz hzB hmz => by
      by_cases hmq : m ∈ q.s
      · exact h1.2.2 m hmq hmp z hz hzB hmz
      · exact h2.2.2 m hm hmq z (h1.2.1 hz) hzB hmz⟩

private instance codeCondNonempty (A B : Set (Set ℕ)) : Nonempty (CodeCond A B) :=
  ⟨⟨∅, ∅, fun z hz => by simp at hz⟩⟩

/-- The dense set of approximations that promise to avoid `x` (for `x` outside `B`). -/
private def codeDG (A B : Set (Set ℕ)) (x : Set ℕ) : Set (CodeCond A B) :=
  {p | x ∈ p.G}

/-- The dense set of approximations that put into the code an element of `x` above `n` (for `x` in `B`). -/
private def codeDS (A B : Set (Set ℕ)) (x : Set ℕ) (n : ℕ) : Set (CodeCond A B) :=
  {p | ∃ m ∈ p.s, m ∈ x ∧ n ≤ m}

private lemma codeDG_upper {A B : Set (Set ℕ)} (x : Set ℕ) : IsUpperSet (codeDG A B x) := by
  intro p q hpq hp
  have hp' : x ∈ p.G := hp
  show x ∈ q.G
  exact hpq.2.1 hp'

private lemma codeDG_cofinal {A B : Set (Set ℕ)} {x : Set ℕ} (hxA : x ∈ A) :
    IsCofinal (codeDG A B x) := by
  classical
  intro p
  by_cases hx : x ∈ p.G
  · exact ⟨p, hx, le_refl p⟩
  · let q : CodeCond A B :=
      ⟨p.s, insert x p.G, fun z hz => (Finset.mem_insert.mp hz).elim (fun h => by rw [h]; exact hxA)
        (p.hG z)⟩
    refine ⟨q, ?_, ?_⟩
    · show x ∈ insert x p.G
      exact Finset.mem_insert_self _ _
    · exact ⟨subset_rfl, Finset.subset_insert _ _, fun m hm hmp => (hmp hm).elim⟩

private lemma codeDS_upper {A B : Set (Set ℕ)} (x : Set ℕ) (n : ℕ) : IsUpperSet (codeDS A B x n) := by
  intro p q hpq hp
  obtain ⟨m, hm, hmx, hnm⟩ := hp
  exact ⟨m, hpq.1 hm, hmx, hnm⟩

private lemma codeDS_cofinal {A B : Set (Set ℕ)} {x : Set ℕ} (hxinf : x.Infinite)
    (hAd : ∀ z ∈ A, z ∉ B → (x ∩ z).Finite) (n : ℕ) : IsCofinal (codeDS A B x n) := by
  classical
  intro p
  have hfin : ({k | ∃ z ∈ p.G, z ∉ B ∧ k ∈ x ∧ k ∈ z} : Set ℕ).Finite := by
    have hidx : ({z | z ∈ p.G ∧ z ∉ B} : Set (Set ℕ)).Finite :=
      (p.G.finite_toSet).subset (fun z hz => Finset.mem_coe.mpr hz.1)
    refine ((hidx.biUnion (t := fun z => x ∩ z)
      (fun z hz => hAd z (p.hG z hz.1) hz.2))).subset ?_
    intro k hk
    obtain ⟨z, hz, hzB, hkx, hkz⟩ := hk
    exact Set.mem_iUnion₂.mpr ⟨z, ⟨hz, hzB⟩, ⟨hkx, hkz⟩⟩
  obtain ⟨m, ⟨hmx, hmK⟩, hnm⟩ := (hxinf.sdiff hfin).exists_gt n
  let q : CodeCond A B := ⟨insert m p.s, p.G, p.hG⟩
  refine ⟨q, ?_, ?_⟩
  · show ∃ k ∈ insert m p.s, k ∈ x ∧ n ≤ k
    exact ⟨m, Finset.mem_insert_self m p.s, hmx, hnm.le⟩
  · refine ⟨Finset.subset_insert _ _, subset_rfl, fun k hk hkp z hz hzB hkz => ?_⟩
    rcases Finset.mem_insert.mp hk with h | h
    · subst h
      exact hmK ⟨z, hz, hzB, hmx, hkz⟩
    · exact (hkp h).elim

/-- Almost disjointness of a family is used through this coding lemma. Let `A` be a family of infinite
sets of naturals, pairwise almost disjoint, of cardinality below `𝔠`, and let `B ⊆ A`. Under MA(σ-centred)
some `c ⊆ ω` meets each member of `B` in an infinite set and each member of `A \ B` in a finite set. -/
private theorem code_exists (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P))
    {A B : Set (Set ℕ)} (hAinf : ∀ x ∈ A, x.Infinite)
    (hAd : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → (x ∩ y).Finite)
    (hcard : Cardinal.mk A < Cardinal.continuum.{0}) :
    ∃ c : Set ℕ, ∀ x ∈ A, (c ∩ x).Infinite ↔ x ∈ B := by
  classical
  -- The σ-centred property of the poset of approximations.
  have hσ : IsSigmaCentred (CodeCond A B) := by
    refine ⟨Set.range (fun s : Finset ℕ => {p : CodeCond A B | p.s = s}), Set.countable_range _, ?_, ?_⟩
    · rintro _ ⟨s, rfl⟩
      unfold IsCentred
      intro F hF
      refine ⟨⟨s, F.biUnion (fun p => p.G), fun z hz => ?_⟩, fun q hq => ?_⟩
      · obtain ⟨p, _, hzp⟩ := Finset.mem_biUnion.mp hz
        exact p.hG z hzp
      · have hqs : q.s = s := hF (Finset.mem_coe.mpr hq)
        refine ⟨hqs.subset, ?_, ?_⟩
        · intro z hz
          exact Finset.mem_biUnion.mpr ⟨q, hq, hz⟩
        · intro m hm hmq
          rw [hqs] at hmq
          exact (hmq hm).elim
    · exact Set.eq_univ_of_forall fun p => Set.mem_sUnion.mpr ⟨{q : CodeCond A B | q.s = p.s}, ⟨p.s, rfl⟩, rfl⟩
  -- The family of dense sets. Each set `x ∈ A` contributes one set per `n`, and there are fewer than `𝔠`.
  let f : A × ℕ → Set (CodeCond A B) := fun xn =>
    if (xn.1 : Set ℕ) ∈ B then codeDS A B xn.1 xn.2 else codeDG A B xn.1
  let D : Set (Set (CodeCond A B)) := Set.range f
  have hD : ∀ d ∈ D, IsUpperSet d ∧ IsCofinal d := by
    rintro d ⟨⟨⟨x, hxA⟩, n⟩, rfl⟩
    by_cases hxB : x ∈ B
    · have hfx : f (⟨x, hxA⟩, n) = codeDS A B x n := by simp [f, hxB]
      rw [hfx]
      refine ⟨codeDS_upper x n, codeDS_cofinal (hAinf x hxA) ?_ n⟩
      intro z hz hzB
      exact hAd x hxA z hz (fun h => hzB (h ▸ hxB))
    · have hfx : f (⟨x, hxA⟩, n) = codeDG A B x := by simp [f, hxB]
      rw [hfx]
      exact ⟨codeDG_upper x, codeDG_cofinal hxA⟩
  have hDlt : Cardinal.mk D < Cardinal.continuum.{0} := by
    have h1 : Cardinal.mk D ≤ Cardinal.mk (A × ℕ) := Cardinal.mk_range_le
    have h2 : Cardinal.mk (A × ℕ) < Cardinal.continuum.{0} := by
      rw [Cardinal.mk_prod, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id]
      exact Cardinal.mul_lt_of_lt Cardinal.aleph0_le_continuum hcard Cardinal.aleph0_lt_continuum
    exact lt_of_le_of_lt h1 h2
  obtain ⟨G, hGen⟩ := hMA (CodeCond A B) hσ D hD hDlt
  have hdir : DirectedOn (· ≤ ·) G := hGen.1.2.1
  -- The code.
  refine ⟨{k | ∃ p ∈ G, k ∈ p.s}, fun x hxA => ⟨?_, ?_⟩⟩
  · intro hinf
    by_contra hxB
    have hmem : codeDG A B x ∈ D := ⟨(⟨x, hxA⟩, 0), by simp [f, hxB]⟩
    obtain ⟨p, hpG, hxp⟩ := hGen.2 _ hmem
    have hxp' : x ∈ p.G := hxp
    have hsub : ({k | ∃ r ∈ G, k ∈ r.s} ∩ x) ⊆ (p.s : Set ℕ) := by
      rintro k ⟨⟨r, hrG, hkr⟩, hkx⟩
      obtain ⟨t, htG, hrt, hpt⟩ := hdir r hrG p hpG
      by_contra hkp
      exact hpt.2.2 k (hrt.1 hkr) hkp x hxp' hxB hkx
    exact hinf ((Finset.finite_toSet _).subset hsub)
  · intro hxB
    apply Set.infinite_of_forall_exists_gt
    intro a
    have hmem : codeDS A B x (a + 1) ∈ D := ⟨(⟨x, hxA⟩, a + 1), by simp [f, hxB]⟩
    obtain ⟨p, hpG, hpd⟩ := hGen.2 _ hmem
    obtain ⟨m, hm, hmx, hma⟩ := hpd
    exact ⟨m, ⟨⟨p, hpG, hm⟩, hmx⟩, by omega⟩

/-- Halbeisen 14.7. Assuming MA(σ-centred), every infinite cardinal `κ` below the continuum satisfies
`2^κ = 𝔠`. -/
theorem two_pow_eq_continuum_of_maSigmaCentred
    (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P))
    (κ : Cardinal.{0}) (hκ : Cardinal.aleph0 ≤ κ) (hlt : κ < Cardinal.continuum.{0}) :
    (2 : Cardinal.{0}) ^ κ = Cardinal.continuum.{0} := by
  classical
  obtain ⟨A, hMAD, hAcard⟩ := exists_mad_family_card_continuum
  have hκA : κ ≤ Cardinal.mk A := by
    rw [hAcard]
    exact hlt.le
  obtain ⟨A', hA'sub, hA'card⟩ := Cardinal.le_mk_iff_exists_subset.mp hκA
  have hA'ad : ∀ x ∈ A', ∀ y ∈ A', x ≠ y → (x ∩ y).Finite :=
    fun x hx y hy hxy => hMAD.2.1.2 x (hA'sub hx) y (hA'sub hy) hxy
  have hA'inf : ∀ x ∈ A', x.Infinite :=
    fun x hx => (hMAD.2.1.1 (hA'sub hx)).2.1
  have hA'lt : Cardinal.mk A' < Cardinal.continuum.{0} := by
    rw [hA'card]
    exact hlt
  have hcode : ∀ B' : Set ↥A', ∃ c : Set ℕ, ∀ x ∈ A', (c ∩ x).Infinite ↔ x ∈ Subtype.val '' B' :=
    fun B' => code_exists hMA hA'inf hA'ad hA'lt
  choose g hg using hcode
  have hinj : Function.Injective g := by
    intro B1 B2 hEq
    have mem_iff : ∀ (S : Set ↥A') (y : ↥A'), y ∈ S ↔ y.1 ∈ Subtype.val '' S := by
      intro S y
      refine ⟨fun h => ⟨y, h, rfl⟩, ?_⟩
      rintro ⟨z, hz, hzy⟩
      rw [Subtype.ext hzy] at hz
      exact hz
    have key : ∀ y : ↥A', y ∈ B1 ↔ y ∈ B2 := by
      intro y
      have h1 := hg B1 y.1 y.2
      have h2 := hg B2 y.1 y.2
      rw [hEq] at h1
      rw [mem_iff B1 y, mem_iff B2 y]
      exact h1.symm.trans h2
    exact Set.ext key
  have hup : Cardinal.mk (Set ↥A') ≤ Cardinal.mk (Set ℕ) := Cardinal.mk_le_of_injective hinj
  have hup' : (2 : Cardinal.{0}) ^ κ ≤ Cardinal.continuum.{0} := by
    rw [← Cardinal.mk_set_nat, ← hA'card, ← Cardinal.mk_set]
    exact hup
  have hlow : Cardinal.continuum.{0} ≤ (2 : Cardinal.{0}) ^ κ := by
    rw [← Cardinal.two_power_aleph0]
    exact Cardinal.power_le_power_left two_ne_zero hκ
  exact le_antisymm hup' hlow

/-- Halbeisen 14.7 (consequence). Assuming MA(σ-centred), the continuum is a regular cardinal. -/
theorem continuum_isRegular_of_maSigmaCentred
    (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P)) :
    IsRegularCardinal Cardinal.continuum.{0} := by
  have hω : Cardinal.aleph0 ≤ Cardinal.continuum.{0} := Cardinal.aleph0_le_continuum
  refine ⟨hω, le_antisymm (Ordinal.cof_ord_le _) ?_⟩
  by_contra hcon
  have hlt' : Ordinal.cof Cardinal.continuum.{0}.ord < Cardinal.continuum.{0} := lt_of_not_ge hcon
  have hκω : Cardinal.aleph0 ≤ Ordinal.cof Cardinal.continuum.{0}.ord :=
    Ordinal.aleph0_le_cof_iff.mpr (Ordinal.one_lt_cof_iff.mpr (Cardinal.isSuccLimit_ord hω))
  have h2 := two_pow_eq_continuum_of_maSigmaCentred hMA (Ordinal.cof Cardinal.continuum.{0}.ord) hκω hlt'
  have h3 := Cardinal.lt_power_cof_ord hω
  have h4 : (Cardinal.continuum.{0}) ^ (Ordinal.cof Cardinal.continuum.{0}.ord) = Cardinal.continuum.{0} := by
    calc (Cardinal.continuum.{0}) ^ (Ordinal.cof Cardinal.continuum.{0}.ord)
        = ((2 : Cardinal.{0}) ^ (Ordinal.cof Cardinal.continuum.{0}.ord)) ^
            (Ordinal.cof Cardinal.continuum.{0}.ord) := by rw [h2]
      _ = (2 : Cardinal.{0}) ^ (Ordinal.cof Cardinal.continuum.{0}.ord *
            Ordinal.cof Cardinal.continuum.{0}.ord) := Cardinal.power_mul.symm
      _ = (2 : Cardinal.{0}) ^ (Ordinal.cof Cardinal.continuum.{0}.ord) := by
            rw [Cardinal.mul_eq_self hκω]
      _ = Cardinal.continuum.{0} := h2
  rw [h4] at h3
  exact lt_irrefl _ h3

end Halbeisen

end I14_7

section I14_8

/-!
## Halbeisen 14.8: a P-point that is not a Q-point under MA(σ-centred)

The item assumes MA(σ-centred) and asserts the existence of an ultrafilter on ω, all of whose members
are infinite, that has the P-point property and fails the Q-point property. The ultrafilter is `Ultrafilter ℕ`; the condition
that its members are infinite is the book's inclusion of the ultrafilter in `[ω]^ω`, stated through
`infSubsets`. The P-point and Q-point notions are the glossary definitions of Chapter 11. The
hypothesis MA(σ-centred) is the glossary proposition `MAProp` applied to σ-centredness.

The proof builds, by transfinite recursion along the continuum, a family of sets with the strong finite
intersection property that contains the Fréchet filter and the complements of the sparse sets (the sets
meeting each block of the partition in at most one point). Each step either adds a piece of the partition
handled at that stage or a set obtained from a generic filter for a σ-centred poset of finite block
assignments; Martin's Axiom for σ-centred posets supplies the generic filter. The ultrafilter is any
ultrafilter extending the union of the stages. Its P-point property comes from the steps, and its failure
to be a Q-point comes from the complements of the sparse sets, which lie in it.
-/

universe u

namespace Halbeisen

open Set

open Classical

/-- Blocks: the `n`-th block is the set of naturals whose integer square root is `n`. -/
private def sqBlk (n : ℕ) : Set ℕ := {m | Nat.sqrt m = n}

private lemma mem_sqBlk {n m : ℕ} : m ∈ sqBlk n ↔ Nat.sqrt m = n := Iff.rfl

private lemma sqBlk_finite (n : ℕ) : (sqBlk n).Finite := by
  apply (Set.finite_Iio ((n + 1) * (n + 1))).subset
  intro m hm
  rw [mem_sqBlk] at hm
  show m < (n + 1) * (n + 1)
  have h := Nat.lt_succ_sqrt m
  rw [hm] at h
  exact h

private lemma sqrt_le_of_mem_sqBlk {n z : ℕ} (hz : z ∈ sqBlk n) : n ≤ z := by
  rw [mem_sqBlk] at hz
  rw [← hz]
  exact Nat.sqrt_le_self z

private lemma sqBlk_isIndexedPartition : IsIndexedPartition sqBlk := by
  refine ⟨?_, ?_⟩
  · apply Set.eq_univ_of_forall
    intro m
    exact Set.mem_iUnion.2 ⟨Nat.sqrt m, rfl⟩
  · intro m n hmn
    apply Set.eq_empty_of_forall_notMem
    intro z hz
    rw [Set.mem_inter_iff, mem_sqBlk, mem_sqBlk] at hz
    exact hmn (hz.1.symm.trans hz.2)

/-- A set is sparse when it meets each block in at most one point. -/
private def IsSparse (a : Set ℕ) : Prop :=
  ∀ n, (a ∩ sqBlk n).Subsingleton

/-- The complements of sparse sets. -/
private def coSparse : Set (Set ℕ) :=
  {c | ∃ a, IsSparse a ∧ c = aᶜ}

/-- Some point of a block of size greater than the number of sparse complements avoids them all. -/
private lemma exists_avoid (C : Finset (Set ℕ)) (hC : ∀ c ∈ C, c ∈ coSparse) (n : ℕ)
    (s : Finset ℕ) (hs : ∀ z ∈ s, z ∈ sqBlk n) (hcard : C.card < s.card) :
    ∃ z ∈ s, ∀ c ∈ C, z ∈ c := by
  by_contra hcon
  push Not at hcon
  choose! f hf1 hf2 using hcon
  have hinj : Set.InjOn f s := by
    intro z hz z' hz' hEq
    by_contra hne
    obtain ⟨a, ha, hfa⟩ := hC (f z) (hf1 z hz)
    have h1 : z ∈ a := by
      by_contra h
      apply hf2 z hz
      rw [hfa]
      exact h
    have h2 : z' ∈ a := by
      by_contra h
      apply hf2 z' hz'
      rw [← hEq, hfa]
      exact h
    exact hne (ha n ⟨h1, hs z hz⟩ ⟨h2, hs z' hz'⟩)
  have := Finset.card_le_card_of_injOn f (fun z hz => hf1 z hz) hinj
  omega

/-- Covering lemma: a set with at most `k` points in each block is covered by `k` sparse sets. -/
private lemma sparse_cover (k : ℕ) : ∀ Z : Set ℕ, (∀ n, (Z ∩ sqBlk n).ncard ≤ k) →
    ∃ A : Finset (Set ℕ), (∀ a ∈ A, IsSparse a) ∧ A.card ≤ k ∧ Z ⊆ ⋃₀ (A : Set (Set ℕ)) := by
  induction k with
  | zero =>
    intro Z hZ
    refine ⟨∅, by simp, by simp, ?_⟩
    intro z hz
    have hfin : (Z ∩ sqBlk (Nat.sqrt z)).Finite :=
      (sqBlk_finite (Nat.sqrt z)).subset Set.inter_subset_right
    have h0 := hZ (Nat.sqrt z)
    have hne : (Z ∩ sqBlk (Nat.sqrt z)).Nonempty :=
      ⟨z, hz, (mem_sqBlk).2 rfl⟩
    have := (Set.ncard_pos hfin).2 hne
    omega
  | succ k ih =>
    intro Z hZ
    -- the least point of `Z` in each block
    let a0 : Set ℕ := {z | z ∈ Z ∧ ∀ w ∈ Z, Nat.sqrt w = Nat.sqrt z → z ≤ w}
    have ha0 : IsSparse a0 := by
      intro n z hz z' hz'
      have e : Nat.sqrt z = n := (mem_sqBlk).1 hz.2
      have e' : Nat.sqrt z' = n := (mem_sqBlk).1 hz'.2
      have h1 : z ≤ z' := hz.1.2 z' hz'.1.1 (e'.trans e.symm)
      have h2 : z' ≤ z := hz'.1.2 z hz.1.1 (e.trans e'.symm)
      exact le_antisymm h1 h2
    have hZ' : ∀ n, ((Z \ a0) ∩ sqBlk n).ncard ≤ k := by
      intro n
      by_cases hS : (Z ∩ sqBlk n).Nonempty
      · have hfin : (Z ∩ sqBlk n).Finite := (sqBlk_finite n).subset Set.inter_subset_right
        obtain ⟨m0, hm0, hmin⟩ := Set.exists_min_image (Z ∩ sqBlk n) id hfin hS
        have hm0a : m0 ∈ a0 := by
          refine ⟨hm0.1, fun w hw hsq => hmin w ⟨hw, ?_⟩⟩
          exact (mem_sqBlk).2 (hsq.trans ((mem_sqBlk).1 hm0.2))
        have hsub : (Z \ a0) ∩ sqBlk n ⊆ (Z ∩ sqBlk n) \ {m0} := by
          rintro z ⟨⟨hzZ, hza⟩, hzb⟩
          refine ⟨⟨hzZ, hzb⟩, ?_⟩
          intro hzm
          rw [Set.mem_singleton_iff] at hzm
          subst hzm
          exact hza hm0a
        calc ((Z \ a0) ∩ sqBlk n).ncard ≤ ((Z ∩ sqBlk n) \ {m0}).ncard :=
              Set.ncard_le_ncard hsub (hfin.sdiff)
          _ = (Z ∩ sqBlk n).ncard - 1 := Set.ncard_sdiff_singleton_of_mem hm0
          _ ≤ k := by have := hZ n; omega
      · rw [Set.not_nonempty_iff_eq_empty] at hS
        have hempty : (Z \ a0) ∩ sqBlk n = ∅ := by
          apply Set.eq_empty_of_subset_empty
          intro z hz
          have hzZ : z ∈ Z ∩ sqBlk n := ⟨hz.1.1, hz.2⟩
          rw [hS] at hzZ
          exact hzZ
        rw [hempty, Set.ncard_empty]
        exact Nat.zero_le _
    obtain ⟨A', hA's, hcard', hcov'⟩ := ih (Z \ a0) hZ'
    refine ⟨insert a0 A', ?_, ?_, ?_⟩
    · intro a ha
      rcases Finset.mem_insert.1 ha with rfl | ha
      · exact ha0
      · exact hA's a ha
    · exact (Finset.card_insert_le _ _).trans (by omega)
    · intro z hz
      by_cases hza : z ∈ a0
      · exact Set.mem_sUnion.2 ⟨a0, Finset.mem_coe.2 (Finset.mem_insert_self _ _), hza⟩
      · obtain ⟨b, hb, hzb⟩ := Set.mem_sUnion.1 (hcov' ⟨hz, hza⟩)
        exact Set.mem_sUnion.2 ⟨b, Finset.mem_coe.2 (Finset.mem_insert_of_mem (Finset.mem_coe.1 hb)), hzb⟩

/-- The family of finite intersections of members of `F ∪ coSparse`. -/
private def Ecl (F : Set (Set ℕ)) : Set (Set ℕ) :=
  {E | ∃ X : Finset (Set ℕ), (X : Set (Set ℕ)) ⊆ F ∪ coSparse ∧ E = ⋂₀ (X : Set (Set ℕ))}

/-- The standing invariant of a stage: the strong finite intersection property for `F ∪ coSparse`,
the Fréchet filter is contained in `F`, and `F` is smaller than the continuum. -/
private def Inv (F : Set (Set ℕ)) : Prop :=
  HasSFIP (F ∪ coSparse) ∧ (∀ s : Set ℕ, sᶜ.Finite → s ∈ F) ∧ Cardinal.mk F < Cardinal.continuum.{0}

private lemma ecl_inter {F : Set (Set ℕ)} {E E' : Set ℕ} (hE : E ∈ Ecl F) (hE' : E' ∈ Ecl F) :
    E ∩ E' ∈ Ecl F := by
  obtain ⟨X, hX, rfl⟩ := hE
  obtain ⟨X', hX', rfl⟩ := hE'
  refine ⟨X ∪ X', ?_, ?_⟩
  · rw [Finset.coe_union]
    exact Set.union_subset hX hX'
  · rw [Finset.coe_union, Set.sInter_union]

private lemma ecl_univ (F : Set (Set ℕ)) : (univ : Set ℕ) ∈ Ecl F :=
  ⟨∅, by simp, by simp⟩

private lemma ecl_biInter {F : Set (Set ℕ)} {ι : Type} (S : Finset ι) (E : ι → Set ℕ)
    (h : ∀ j, E j ∈ Ecl F) : (⋂ j ∈ S, E j) ∈ Ecl F := by
  induction S using Finset.induction_on with
  | empty => simpa using ecl_univ F
  | insert a S ha ih =>
    rw [Finset.set_biInter_insert]
    exact ecl_inter (h a) ih

private lemma infinite_of_ecl {F : Set (Set ℕ)} (hI : HasSFIP (F ∪ coSparse)) {E : Set ℕ}
    (hE : E ∈ Ecl F) : E.Infinite := by
  obtain ⟨X, hX, rfl⟩ := hE
  have := hI X hX
  convert this using 1
  ext x
  simp

/-- Claim 1 of the construction: under the two alternatives (1) and (2), every `E ∈ Ecl F` meets
infinitely many pieces of `u` in an infinite set. -/
private lemma claim1_I14_8 {F : Set (Set ℕ)} (u : ℕ → Set ℕ)
    (h1 : ∀ j, ∃ E ∈ Ecl F, (E ∩ u j).Finite)
    (h2 : ∀ E ∈ Ecl F, ∃ j, (E ∩ u j).Infinite) (E0 : Set ℕ) (hE0 : E0 ∈ Ecl F) :
    {j | (E0 ∩ u j).Infinite}.Infinite := by
  intro hfin
  choose Ej hEj hfinj using h1
  let S := hfin.toFinset
  have hEstar : (⋂ j ∈ S, Ej j) ∈ Ecl F := ecl_biInter S Ej hEj
  obtain ⟨j', hj'2⟩ := h2 _ (ecl_inter hEstar hE0)
  have hj'E0 : (E0 ∩ u j').Infinite := by
    apply hj'2.mono
    intro z hz
    exact ⟨hz.1.2, hz.2⟩
  have hj'S : j' ∈ S := by
    simp only [S, Set.Finite.mem_toFinset]
    exact hj'E0
  have hsub : (⋂ j ∈ S, Ej j) ∩ u j' ⊆ Ej j' ∩ u j' := by
    intro z hz
    refine ⟨?_, hz.2⟩
    exact Set.mem_iInter₂.1 hz.1 j' hj'S
  have hfinite : ((⋂ j ∈ S, Ej j) ∩ u j').Finite := (hfinj j').subset hsub
  exact hj'2 (hfinite.subset (fun z hz => ⟨hz.1.1, hz.2⟩))

/-- Claim 2 of the construction: the blocks of `E ∖ ⋃_{j ∈ Ỹ} u j` are large in some block of index
at least `N`. -/
private lemma claim2_I14_8 {F : Set (Set ℕ)} (u : ℕ → Set ℕ) (hu : IsIndexedPartition u)
    (h1 : ∀ j, ∃ E ∈ Ecl F, (E ∩ u j).Finite)
    (h2 : ∀ E ∈ Ecl F, ∃ j, (E ∩ u j).Infinite)
    (Yt : Finset ℕ) (E : Set ℕ) (hE : E ∈ Ecl F) (k N : ℕ) :
    ∃ n, N ≤ n ∧ k < ((E ∩ sqBlk n) \ ⋃ j ∈ Yt, u j).ncard := by
  by_contra hcon
  push Not at hcon
  let Z : Set ℕ := (E \ ⋃ j ∈ Yt, u j) ∩ {z | N ≤ Nat.sqrt z}
  have hZ : ∀ n, (Z ∩ sqBlk n).ncard ≤ k := by
    intro n
    by_cases hn : N ≤ n
    · have heq : Z ∩ sqBlk n = (E ∩ sqBlk n) \ ⋃ j ∈ Yt, u j := by
        ext z
        simp only [Z, Set.mem_inter_iff, Set.mem_sdiff, Set.mem_ofPred_eq, mem_sqBlk]
        constructor
        · rintro ⟨⟨⟨hzE, hzU⟩, hzN⟩, hzs⟩
          exact ⟨⟨hzE, hzs⟩, hzU⟩
        · rintro ⟨⟨hzE, hzs⟩, hzU⟩
          exact ⟨⟨⟨hzE, hzU⟩, hzs ▸ hn⟩, hzs⟩
      rw [heq]
      exact hcon n hn
    · have hempty : Z ∩ sqBlk n = ∅ := by
        apply Set.eq_empty_of_forall_notMem
        rintro z ⟨hzZ, hzs⟩
        have h3 : N ≤ Nat.sqrt z := hzZ.2
        rw [mem_sqBlk] at hzs
        exact hn (hzs ▸ h3)
      rw [hempty, Set.ncard_empty]
      exact Nat.zero_le _
  obtain ⟨A, hAsp, hAcard, hcov⟩ := sparse_cover k Z hZ
  have hE' : E ∩ ⋂₀ ((A.image (fun a : Set ℕ => aᶜ) : Finset (Set ℕ)) : Set (Set ℕ)) ∈ Ecl F := by
    refine ecl_inter hE ⟨A.image (fun a : Set ℕ => aᶜ), ?_, rfl⟩
    intro c hc
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hc)
    exact Or.inr ⟨a, hAsp a (Finset.mem_coe.1 ha), rfl⟩
  obtain ⟨j, hjinf, hjY⟩ := Set.Infinite.exists_notMem_finset (claim1_I14_8 u h1 h2 _ hE') Yt
  simp only [Set.mem_ofPred_eq] at hjinf
  apply hjinf
  apply (Set.finite_Iio (N * N)).subset
  rintro z ⟨⟨hzE, hzC⟩, hzU⟩
  show z < N * N
  by_contra hge
  push Not at hge
  have hNle : N ≤ Nat.sqrt z := by
    by_contra hlt
    push Not at hlt
    have h1' := Nat.lt_succ_sqrt z
    have h3 := Nat.mul_le_mul (show Nat.sqrt z + 1 ≤ N from hlt) (show Nat.sqrt z + 1 ≤ N from hlt)
    exact lt_irrefl z (lt_of_lt_of_le h1' (le_trans h3 hge))
  have hzZ : z ∈ Z := ⟨⟨hzE, ?_⟩, hNle⟩
  · obtain ⟨a, ha, hza⟩ := Set.mem_sUnion.1 (hcov hzZ)
    have hzac : z ∈ aᶜ := Set.mem_sInter.1 hzC aᶜ
      (Finset.mem_coe.2 (Finset.mem_image_of_mem _ (Finset.mem_coe.1 ha)))
    exact hzac hza
  · intro hz'
    obtain ⟨m, hm, hzm⟩ := Set.mem_iUnion₂.1 hz'
    have hmj : m ≠ j := fun h => hjY (h ▸ hm)
    exact Set.disjoint_left.1 (Set.disjoint_iff_inter_eq_empty.2 (hu.2 m j hmj)) hzm hzU

/-- A finite block assignment `blk` with the finite set `X` of already chosen members of `F`. A block
`(i, n, s)` places the finite set `s` in the `n`-th block, with `i + 1` points, avoiding the first `i`
pieces of `u`; distinct blocks have distinct indices and distinct block numbers. -/
private structure HCond (F : Set (Set ℕ)) (u : ℕ → Set ℕ) where
  blk : Finset (ℕ × ℕ × Finset ℕ)
  X : Finset (Set ℕ)
  hX : (X : Set (Set ℕ)) ⊆ F
  hfun : ∀ t ∈ blk, ∀ t' ∈ blk, t.1 = t'.1 → t = t'
  hinj : ∀ t ∈ blk, ∀ t' ∈ blk, t.2.1 = t'.2.1 → t = t'
  hsub : ∀ t ∈ blk, (t.2.2 : Set ℕ) ⊆ sqBlk t.2.1
  hcard : ∀ t ∈ blk, t.2.2.card = t.1 + 1
  hle : ∀ t ∈ blk, t.1 ≤ t.2.1
  havoid : ∀ t ∈ blk, ∀ j < t.1, Disjoint (t.2.2 : Set ℕ) (u j)

private def emptyCond (F : Set (Set ℕ)) (u : ℕ → Set ℕ) : HCond F u where
  blk := ∅
  X := ∅
  hX := by simp
  hfun := by simp
  hinj := by simp
  hsub := by simp
  hcard := by simp
  hle := by simp
  havoid := by simp

private instance hcondNonempty (F : Set (Set ℕ)) (u : ℕ → Set ℕ) : Nonempty (HCond F u) :=
  ⟨emptyCond F u⟩

/-- The order of the forcing: `p ≤ q` when `q` has all the blocks and chosen sets of `p`, and each
new block of `q` lies inside every chosen set of `p`. -/
private instance hcondPreorder (F : Set (Set ℕ)) (u : ℕ → Set ℕ) : Preorder (HCond F u) where
  le p q := p.blk ⊆ q.blk ∧ p.X ⊆ q.X ∧ ∀ t ∈ q.blk, t ∉ p.blk → ∀ x ∈ p.X, (t.2.2 : Set ℕ) ⊆ x
  le_refl p := ⟨subset_rfl, subset_rfl, fun _ ht h => absurd ht h⟩
  le_trans p q r hpq hqr := ⟨hpq.1.trans hqr.1, hpq.2.1.trans hqr.2.1, fun t ht htp x hx => by
    by_cases htq : t ∈ q.blk
    · exact hpq.2.2 t htq htp x hx
    · exact hqr.2.2 t ht htq x (hpq.2.1 hx)⟩

/-- The σ-centred decomposition: conditions with the same block assignment are compatible. -/
private lemma hcond_sigmaCentred (F : Set (Set ℕ)) (u : ℕ → Set ℕ) :
    IsSigmaCentred (HCond F u) := by
  refine ⟨Set.range (fun b : Finset (ℕ × ℕ × Finset ℕ) => {p : HCond F u | p.blk = b}),
    Set.countable_range _, ?_, ?_⟩
  · rintro c ⟨b, rfl⟩ Fs hFs
    by_cases hne : Fs.Nonempty
    · obtain ⟨q0, hq0⟩ := hne
      have e0 : q0.blk = b := hFs (Finset.mem_coe.2 hq0)
      refine ⟨{ q0 with X := Fs.biUnion (fun q => q.X), hX := ?_ }, ?_⟩
      · intro x hx
        obtain ⟨q, hq, hxq⟩ := Finset.mem_biUnion.1 (Finset.mem_coe.1 hx)
        exact q.hX (Finset.mem_coe.2 hxq)
      · intro q hq
        have e1 : q.blk = b := hFs (Finset.mem_coe.2 hq)
        refine ⟨?_, Finset.subset_biUnion_of_mem (fun q : HCond F u => q.X) hq, ?_⟩
        · show q.blk ⊆ q0.blk
          rw [e1, e0]
        · intro t ht htq
          exfalso
          apply htq
          show t ∈ q.blk
          have h2 : t ∈ q0.blk := ht
          rw [e1, ← e0]
          exact h2
    · refine ⟨emptyCond F u, fun q hq => (hne ⟨q, hq⟩).elim⟩
  · apply Set.eq_univ_of_forall
    intro p
    exact Set.mem_sUnion.2 ⟨{q : HCond F u | q.blk = p.blk}, ⟨p.blk, rfl⟩, rfl⟩

/-- The open dense sets: the conditions whose chosen sets contain `X0` and which have a block of index
at least `N` lying inside the intersection of `X0`. -/
private def Dset_I14_8 {F : Set (Set ℕ)} {u : ℕ → Set ℕ} (X0 : Finset (Set ℕ)) (N : ℕ) :
    Set (HCond F u) :=
  {p | (X0 : Set (Set ℕ)) ⊆ (p.X : Set (Set ℕ)) ∧
    ∃ t ∈ p.blk, N ≤ t.1 ∧ (t.2.2 : Set ℕ) ⊆ ⋂₀ (X0 : Set (Set ℕ))}

private lemma dset_upper_I14_8 {F : Set (Set ℕ)} {u : ℕ → Set ℕ} (X0 : Finset (Set ℕ)) (N : ℕ) :
    IsUpperSet (Dset_I14_8 (F := F) (u := u) X0 N) := by
  intro p q hpq hp
  obtain ⟨hX, t, ht, hN, hsub⟩ := hp
  exact ⟨hX.trans (Finset.coe_subset.2 hpq.2.1), t, hpq.1 ht, hN, hsub⟩

/-- Density of the sets `Dset X0 N`, the step where Claim 2 supplies a block. -/
private lemma dset_cofinal_I14_8 {F : Set (Set ℕ)} {u : ℕ → Set ℕ} (hu : IsIndexedPartition u)
    (h1 : ∀ j, ∃ E ∈ Ecl F, (E ∩ u j).Finite)
    (h2 : ∀ E ∈ Ecl F, ∃ j, (E ∩ u j).Infinite)
    (X0 : Finset (Set ℕ)) (hX0 : (X0 : Set (Set ℕ)) ⊆ F) (N : ℕ) (p : HCond F u) :
    ∃ q ∈ Dset_I14_8 (F := F) (u := u) X0 N, p ≤ q := by
  have hE : (⋂₀ ((p.X ∪ X0 : Finset (Set ℕ)) : Set (Set ℕ))) ∈ Ecl F := by
    refine ⟨p.X ∪ X0, ?_, rfl⟩
    rw [Finset.coe_union]
    exact Set.union_subset (p.hX.trans Set.subset_union_left) (hX0.trans Set.subset_union_left)
  obtain ⟨E, hEdef⟩ : ∃ E : Set ℕ, E = ⋂₀ ((p.X ∪ X0 : Finset (Set ℕ)) : Set (Set ℕ)) :=
    ⟨_, rfl⟩
  rw [← hEdef] at hE
  have hsum1 : ∀ t ∈ p.blk, t.1 + 1 ≤ ∑ t ∈ p.blk, (t.1 + 1) := fun t ht =>
    Finset.single_le_sum (f := fun t : ℕ × ℕ × Finset ℕ => t.1 + 1) (fun _ _ => Nat.zero_le _) ht
  have hsum2 : ∀ t ∈ p.blk, t.2.1 + 1 ≤ ∑ t ∈ p.blk, (t.2.1 + 1) := fun t ht =>
    Finset.single_le_sum (f := fun t : ℕ × ℕ × Finset ℕ => t.2.1 + 1) (fun _ _ => Nat.zero_le _) ht
  obtain ⟨i, hi⟩ : ∃ i, i = N + ∑ t ∈ p.blk, (t.1 + 1) := ⟨_, rfl⟩
  obtain ⟨M, hM⟩ : ∃ M, M = i + ∑ t ∈ p.blk, (t.2.1 + 1) := ⟨_, rfl⟩
  have hiblk : ∀ t ∈ p.blk, t.1 < i := fun t ht => by
    have := hsum1 t ht
    omega
  have hMblk : ∀ t ∈ p.blk, t.2.1 < M := fun t ht => by
    have := hsum2 t ht
    omega
  obtain ⟨n, hnM, hcardW⟩ := claim2_I14_8 u hu h1 h2 (Finset.range i) E hE i M
  obtain ⟨W, hWdef⟩ : ∃ W : Set ℕ, W = (E ∩ sqBlk n) \ ⋃ j ∈ Finset.range i, u j := ⟨_, rfl⟩
  rw [← hWdef] at hcardW
  have hWfin : W.Finite := by
    apply (sqBlk_finite n).subset
    intro z hz
    rw [hWdef] at hz
    exact hz.1.2
  have hcardW' : i + 1 ≤ hWfin.toFinset.card := by
    rw [← Set.ncard_eq_toFinset_card W hWfin]
    omega
  obtain ⟨s, hsW, hscard⟩ := Finset.exists_subset_card_eq hcardW'
  have hsW' : ∀ z ∈ s, z ∈ W := fun z hz => (Set.Finite.mem_toFinset hWfin).1 (hsW hz)
  have hsE : ∀ z ∈ s, z ∈ E := fun z hz => by
    have := hsW' z hz
    rw [hWdef] at this
    exact this.1.1
  have hsn : ∀ z ∈ s, z ∈ sqBlk n := fun z hz => by
    have := hsW' z hz
    rw [hWdef] at this
    exact this.1.2
  have hsU : ∀ z ∈ s, ∀ j < i, z ∉ u j := fun z hz j hj hzu => by
    have := hsW' z hz
    rw [hWdef] at this
    exact this.2 (Set.mem_iUnion₂.2 ⟨j, Finset.mem_range.2 hj, hzu⟩)
  have hMi : i ≤ M := by omega
  have hiN : N ≤ i := by omega
  let q : HCond F u :=
    { blk := insert (i, n, s) p.blk
      X := p.X ∪ X0
      hX := by
        rw [Finset.coe_union]
        exact Set.union_subset p.hX hX0
      hfun := by
        intro a ha b hb hab
        rcases Finset.mem_insert.1 ha with rfl | ha <;> rcases Finset.mem_insert.1 hb with rfl | hb
        · rfl
        · exfalso
          have := hiblk b hb
          change i = b.1 at hab
          omega
        · exfalso
          have := hiblk a ha
          change a.1 = i at hab
          omega
        · exact p.hfun a ha b hb hab
      hinj := by
        intro a ha b hb hab
        rcases Finset.mem_insert.1 ha with rfl | ha <;> rcases Finset.mem_insert.1 hb with rfl | hb
        · rfl
        · exfalso
          have := hMblk b hb
          change n = b.2.1 at hab
          omega
        · exfalso
          have := hMblk a ha
          change a.2.1 = n at hab
          omega
        · exact p.hinj a ha b hb hab
      hsub := by
        intro a ha
        rcases Finset.mem_insert.1 ha with rfl | ha
        · intro z hz
          exact hsn z (Finset.mem_coe.1 hz)
        · exact p.hsub a ha
      hcard := by
        intro a ha
        rcases Finset.mem_insert.1 ha with rfl | ha
        · exact hscard
        · exact p.hcard a ha
      hle := by
        intro a ha
        rcases Finset.mem_insert.1 ha with rfl | ha
        · exact le_trans hMi hnM
        · exact p.hle a ha
      havoid := by
        intro a ha
        rcases Finset.mem_insert.1 ha with rfl | ha
        · intro j hj
          have hj' : j < i := hj
          exact Set.disjoint_left.2 fun z hz hzu => hsU z (Finset.mem_coe.1 hz) j hj' hzu
        · exact p.havoid a ha }
  refine ⟨q, ⟨?_, (i, n, s), Finset.mem_insert_self _ _, hiN, ?_⟩, ?_⟩
  · intro x hx
    exact Finset.mem_coe.2 (Finset.mem_union_right _ (Finset.mem_coe.1 hx))
  · intro z hz
    apply Set.mem_sInter.2
    intro x hx
    exact Set.mem_sInter.1 (hEdef ▸ hsE z (Finset.mem_coe.1 hz)) x
      (Finset.mem_coe.2 (Finset.mem_union_right _ (Finset.mem_coe.1 hx)))
  · refine ⟨Finset.subset_insert _ _, Finset.subset_union_left, ?_⟩
    intro t ht htp x hx
    rcases Finset.mem_insert.1 ht with rfl | ht
    · intro z hz
      exact Set.mem_sInter.1 (hEdef ▸ hsE z (Finset.mem_coe.1 hz)) x
        (Finset.mem_coe.2 (Finset.mem_union_left _ (Finset.mem_coe.1 hx)))
    · exact absurd ht htp

/-- The points of the generic filter: the union of all the blocks of its conditions. -/
private def xG {F : Set (Set ℕ)} {u : ℕ → Set ℕ} (G : Set (HCond F u)) : Set ℕ :=
  {z | ∃ p ∈ G, ∃ t ∈ p.blk, z ∈ (t.2.2 : Set ℕ)}

/-- Two conditions of a filter agree on every block index they share. -/
private lemma coherent {F : Set (Set ℕ)} {u : ℕ → Set ℕ} {G : Set (HCond F u)}
    (hG : IsPosetFilter G) {p q : HCond F u} (hp : p ∈ G) (hq : q ∈ G)
    {t t' : ℕ × ℕ × Finset ℕ} (ht : t ∈ p.blk) (ht' : t' ∈ q.blk) (h : t.1 = t'.1) : t = t' := by
  obtain ⟨r, hr, hpr, hqr⟩ := hG.2.1 p hp q hq
  have hpr' : p.blk ⊆ r.blk := hpr.1
  have hqr' : q.blk ⊆ r.blk := hqr.1
  exact r.hfun t (hpr' ht) t' (hqr' ht') h

/-- Every point of the generic set lying in a piece `u m` comes from a block of index at most `m`,
and there are finitely many such blocks. -/
private lemma xG_inter_finite {F : Set (Set ℕ)} {u : ℕ → Set ℕ} {G : Set (HCond F u)}
    (hG : IsPosetFilter G) (m : ℕ) : (xG G ∩ u m).Finite := by
  have hT : ∀ i : ℕ, {t : ℕ × ℕ × Finset ℕ | (∃ p ∈ G, t ∈ p.blk) ∧ t.1 = i}.Subsingleton := by
    rintro i t ⟨⟨p, hp, htp⟩, hti⟩ t' ⟨⟨q, hq, htq⟩, hti'⟩
    exact coherent hG hp hq htp htq (hti.trans hti'.symm)
  have hTfin : {t : ℕ × ℕ × Finset ℕ | (∃ p ∈ G, t ∈ p.blk) ∧ t.1 ≤ m}.Finite := by
    apply Set.Finite.subset (Set.Finite.biUnion (Finset.finite_toSet (Finset.range (m + 1)))
      (fun i _ => (hT i).finite))
    rintro t ⟨h1, h2⟩
    exact Set.mem_iUnion₂.2 ⟨t.1, Finset.mem_range.2 (by omega), h1, rfl⟩
  apply Set.Finite.subset (Set.Finite.biUnion hTfin (fun t _ => Finset.finite_toSet t.2.2))
  rintro z ⟨⟨p, hp, t, ht, hzt⟩, hzu⟩
  have hle : t.1 ≤ m := by
    by_contra hlt
    push Not at hlt
    exact Set.disjoint_left.1 (p.havoid t ht m hlt) (Finset.mem_coe.2 (Finset.mem_coe.1 hzt)) hzu
  exact Set.mem_iUnion₂.2 ⟨t, ⟨⟨p, hp, ht⟩, hle⟩, hzt⟩

/-- The sets `Dset X0 N` meet the generic filter: a finite family of chosen sets with a block inside
their intersection, of large index, can be found, and the block gives points of `xG G` in any
`E ∈ Ecl F`. -/
private lemma xG_sfip {F : Set (Set ℕ)} {u : ℕ → Set ℕ} {G : Set (HCond F u)}
    (hmeet : ∀ (X0 : Finset (Set ℕ)), (X0 : Set (Set ℕ)) ⊆ F → ∀ N, ∃ p ∈ G, p ∈ Dset_I14_8 X0 N)
    (X : Finset (Set ℕ)) (hX : (X : Set (Set ℕ)) ⊆ F ∪ coSparse) (K : ℕ) :
    ∃ z, K < z ∧ z ∈ ⋂₀ (X : Set (Set ℕ)) ∧ z ∈ xG G := by
  let X0 := X.filter (fun x => x ∈ F)
  let C := X.filter (fun x => x ∉ F)
  have hX0 : (X0 : Set (Set ℕ)) ⊆ F := by
    intro x hx
    exact (Finset.mem_filter.1 (Finset.mem_coe.1 hx)).2
  have hC : ∀ c ∈ C, c ∈ coSparse := by
    intro c hc
    have hc' := Finset.mem_filter.1 hc
    exact (hX (Finset.mem_coe.2 hc'.1)).resolve_left hc'.2
  obtain ⟨p, hp, hpD⟩ := hmeet X0 hX0 (K + C.card + 1)
  obtain ⟨_, t, ht, hN, hsub⟩ := hpD
  have hs : ∀ z ∈ t.2.2, z ∈ sqBlk t.2.1 := fun z hz => p.hsub t ht (Finset.mem_coe.2 hz)
  have hcard : C.card < t.2.2.card := by
    rw [p.hcard t ht]
    omega
  obtain ⟨z, hz, hzC⟩ := exists_avoid C hC t.2.1 t.2.2 hs hcard
  refine ⟨z, ?_, ?_, ⟨p, hp, t, ht, Finset.mem_coe.2 hz⟩⟩
  · have h1 := sqrt_le_of_mem_sqBlk (hs z hz)
    have h2 := p.hle t ht
    omega
  · apply Set.mem_sInter.2
    intro x hx
    by_cases hxF : x ∈ F
    · have hxX0 : x ∈ X0 := Finset.mem_filter.2 ⟨Finset.mem_coe.1 hx, hxF⟩
      exact Set.mem_sInter.1 (hsub (Finset.mem_coe.2 hz)) x (Finset.mem_coe.2 hxX0)
    · exact hzC x (Finset.mem_filter.2 ⟨Finset.mem_coe.1 hx, hxF⟩)

/-- For each `E` in `Ecl F` the generic points meet `E` in an infinite set. -/
private lemma ecl_xG_infinite {F : Set (Set ℕ)} {u : ℕ → Set ℕ} {G : Set (HCond F u)}
    (hmeet : ∀ (X0 : Finset (Set ℕ)), (X0 : Set (Set ℕ)) ⊆ F → ∀ N, ∃ p ∈ G, p ∈ Dset_I14_8 X0 N)
    {E : Set ℕ} (hE : E ∈ Ecl F) : (E ∩ xG G).Infinite := by
  obtain ⟨X, hX, rfl⟩ := hE
  apply Set.infinite_of_forall_exists_gt
  intro K
  obtain ⟨z, hzK, hzE, hzG⟩ := xG_sfip hmeet X hX K
  exact ⟨z, ⟨hzE, hzG⟩, hzK⟩

/-- Adding one set with infinite intersections with all the members of `Ecl F` keeps the sfip. -/
private lemma insert_hasSFIP {F : Set (Set ℕ)} (Z : Set ℕ) (hZ : ∀ E ∈ Ecl F, (E ∩ Z).Infinite) :
    HasSFIP (insert Z F ∪ coSparse) := by
  intro G' hG'
  let X := G'.filter (fun x => x ≠ Z)
  have hX : (X : Set (Set ℕ)) ⊆ F ∪ coSparse := by
    intro x hx
    have hx' := Finset.mem_filter.1 (Finset.mem_coe.1 hx)
    have := hG' (Finset.mem_coe.2 hx'.1)
    rw [Set.mem_union, Set.mem_insert_iff] at this
    rcases this with (h | h) | h
    · exact absurd h hx'.2
    · exact Or.inl h
    · exact Or.inr h
  refine Set.Infinite.mono ?_ (hZ _ ⟨X, hX, rfl⟩)
  intro z hz
  apply Set.mem_iInter₂.2
  intro x hx
  by_cases hxZ : x = Z
  · rw [hxZ]
    exact hz.2
  · exact Set.mem_sInter.1 hz.1 x (Finset.mem_coe.2 (Finset.mem_filter.2 ⟨hx, hxZ⟩))

private lemma inv_insert {F : Set (Set ℕ)} (hF : Inv F) (Z : Set ℕ)
    (hZ : ∀ E ∈ Ecl F, (E ∩ Z).Infinite) : Inv (insert Z F) := by
  refine ⟨insert_hasSFIP Z hZ, fun s hs => Set.mem_insert_of_mem _ (hF.2.1 s hs), ?_⟩
  exact (Cardinal.mk_insert_le).trans_lt
    (Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum hF.2.2
      (Cardinal.one_lt_aleph0.trans_le Cardinal.aleph0_le_continuum))

/-- MA(σ-centred) yields a generic filter for the dense sets `Dset X0 N`, for finite `X0 ⊆ F`. -/
private lemma ma_generic {F : Set (Set ℕ)} {u : ℕ → Set ℕ} (hu : IsIndexedPartition u)
    (h1 : ∀ j, ∃ E ∈ Ecl F, (E ∩ u j).Finite) (h2 : ∀ E ∈ Ecl F, ∃ j, (E ∩ u j).Infinite)
    (hF : Inv F) (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P)) :
    ∃ G : Set (HCond F u), IsPosetFilter G ∧
      ∀ (X0 : Finset (Set ℕ)), (X0 : Set (Set ℕ)) ⊆ F → ∀ N, ∃ p ∈ G, p ∈ Dset_I14_8 X0 N := by
  have hFinf : F.Infinite := by
    apply Set.infinite_of_injective_forall_mem (f := fun n : ℕ => ({n}ᶜ : Set ℕ))
    · intro a b h
      simpa using h
    · intro n
      apply hF.2.1
      rw [compl_compl]
      exact Set.finite_singleton n
  have : Infinite F := hFinf.to_subtype
  have hfinite_card : Cardinal.mk (Finset F) = Cardinal.mk F := Cardinal.mk_finset_of_infinite F
  let emb := Function.Embedding.subtype (fun x => x ∈ F)
  let D : Set (Set (HCond F u)) :=
    Set.range (fun a : Finset F × ℕ => Dset_I14_8 (a.1.map emb) a.2)
  have hsub : ∀ S : Finset F, (S.map emb : Set (Set ℕ)) ⊆ F := by
    intro S x hx
    obtain ⟨y, _, rfl⟩ := Finset.mem_map.1 (Finset.mem_coe.1 hx)
    exact y.2
  have hD : ∀ d ∈ D, IsUpperSet d ∧ IsCofinal d := by
    rintro d ⟨a, rfl⟩
    exact ⟨dset_upper_I14_8 _ _, fun p => dset_cofinal_I14_8 hu h1 h2 _ (hsub a.1) a.2 p⟩
  have hcardD : Cardinal.mk D < Cardinal.continuum.{0} := by
    have hle : Cardinal.mk D ≤ Cardinal.mk (Finset F × ℕ) := Cardinal.mk_range_le
    have hprod : Cardinal.mk (Finset F × ℕ) = Cardinal.mk F * Cardinal.aleph0 := by
      rw [Cardinal.mk_prod, Cardinal.mk_nat, hfinite_card, Cardinal.lift_id, Cardinal.lift_id]
    calc Cardinal.mk D ≤ Cardinal.mk (Finset F × ℕ) := hle
      _ = Cardinal.mk F * Cardinal.aleph0 := hprod
      _ < Cardinal.continuum.{0} :=
        Cardinal.mul_lt_of_lt Cardinal.aleph0_le_continuum hF.2.2 Cardinal.aleph0_lt_continuum
  obtain ⟨G, hG⟩ := hMA (HCond F u) (hcond_sigmaCentred F u) D hD hcardD
  refine ⟨G, hG.1, fun X0 hX0 N => ?_⟩
  have hmem : Dset_I14_8 X0 N ∈ D := by
    refine ⟨(X0.subtype (fun x => x ∈ F), N), ?_⟩
    have hmap : (X0.subtype (fun x => x ∈ F)).map emb = X0 := by
      rw [Finset.subtype_map, Finset.filter_true_of_mem (fun x hx => hX0 (Finset.mem_coe.2 hx))]
    show Dset_I14_8 ((X0.subtype (fun x => x ∈ F)).map emb) N = Dset_I14_8 X0 N
    rw [hmap]
  obtain ⟨p, hpG, hpD⟩ := hG.2 (Dset_I14_8 X0 N) hmem
  exact ⟨p, hpG, hpD⟩

/-- The step of the construction: one new set, either a piece of `u` or a generic set, which keeps the
invariant and handles the partition `u`. -/
private lemma step_exists {F : Set (Set ℕ)} {u : ℕ → Set ℕ} (hu : IsIndexedPartition u) (hF : Inv F)
    (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P)) :
    ∃ x : Set ℕ, Inv (insert x F) ∧
      ((∃ n, u n ∈ insert x F) ∨ ∃ y ∈ insert x F, ∀ n, (y ∩ u n).Finite) := by
  by_cases hc1 : ∃ j, ∀ E ∈ Ecl F, (E ∩ u j).Infinite
  · obtain ⟨j, hj⟩ := hc1
    exact ⟨u j, inv_insert hF (u j) (fun E hE => hj E hE), Or.inl ⟨j, Set.mem_insert _ _⟩⟩
  by_cases hc2 : ∃ E0 ∈ Ecl F, ∀ j, (E0 ∩ u j).Finite
  · obtain ⟨E0, hE0, hfin⟩ := hc2
    exact ⟨E0, inv_insert hF E0 (fun E hE => infinite_of_ecl hF.1 (ecl_inter hE hE0)),
      Or.inr ⟨E0, Set.mem_insert _ _, hfin⟩⟩
  have h1 : ∀ j, ∃ E ∈ Ecl F, (E ∩ u j).Finite := by
    intro j
    by_contra hcon
    push Not at hcon
    exact hc1 ⟨j, fun E hE => hcon E hE⟩
  have h2 : ∀ E ∈ Ecl F, ∃ j, (E ∩ u j).Infinite := by
    intro E hE
    by_contra hcon
    push Not at hcon
    exact hc2 ⟨E, hE, fun j => hcon j⟩
  obtain ⟨G, hGP, hmeet⟩ := ma_generic hu h1 h2 hF hMA
  exact ⟨xG G, inv_insert hF (xG G) (fun E hE => ecl_xG_infinite hmeet hE),
    Or.inr ⟨xG G, Set.mem_insert _ _, fun n => xG_inter_finite hGP n⟩⟩

/-- The Fréchet filter: the sets with finite complement. -/
private def F0 : Set (Set ℕ) := {s | sᶜ.Finite}

/-- The Fréchet filter together with the complements of sparse sets has the sfip. -/
private lemma hasSFIP_base : HasSFIP (F0 ∪ coSparse) := by
  intro G hG
  let G0 := G.filter (fun x => x ∈ F0)
  let C := G.filter (fun x => x ∉ F0)
  have hC : ∀ c ∈ C, c ∈ coSparse := fun c hc =>
    (hG (Finset.mem_coe.2 (Finset.mem_filter.1 hc).1)).resolve_left (Finset.mem_filter.1 hc).2
  have hM : (⋃ x ∈ G0, xᶜ).Finite :=
    Set.Finite.biUnion (Finset.finite_toSet G0)
      (fun x hx => (Finset.mem_filter.1 hx).2)
  obtain ⟨B, hB⟩ := hM.bddAbove
  apply Set.infinite_of_forall_exists_gt
  intro K
  let N := B + K + C.card + 2
  let s : Finset ℕ := (Finset.range (C.card + 1)).image (fun j => N * N + j)
  have hs_card : s.card = C.card + 1 := by
    rw [Finset.card_image_of_injective _ (fun a b h => by simpa using h), Finset.card_range]
  have hs_block : ∀ z ∈ s, z ∈ sqBlk N := by
    intro z hz
    obtain ⟨j, hj, hzj⟩ := Finset.mem_image.1 hz
    rw [Finset.mem_range] at hj
    rw [← hzj, mem_sqBlk]
    exact Nat.sqrt_add_eq N (by omega)
  obtain ⟨z, hz, hzC⟩ := exists_avoid C hC N s hs_block (by omega)
  obtain ⟨j, _, hzj⟩ := Finset.mem_image.1 hz
  have hNN : N ≤ N * N := Nat.le_mul_self N
  have hzbig : N ≤ z := by omega
  refine ⟨z, ?_, by omega⟩
  apply Set.mem_iInter₂.2
  intro x hx
  by_cases hxF : x ∈ F0
  · show z ∈ x
    by_contra hzx
    have hmem : z ∈ ⋃ y ∈ G0, yᶜ := Set.mem_biUnion (Finset.mem_filter.2 ⟨hx, hxF⟩) hzx
    have := hB hmem
    omega
  · exact hzC x (Finset.mem_filter.2 ⟨hx, hxF⟩)

private lemma F0_countable : F0.Countable := by
  have hc : F0 ⊆ Set.range (fun S : Finset ℕ => ((S : Set ℕ))ᶜ) := by
    intro s hs
    have hfin : sᶜ.Finite := hs
    refine ⟨hfin.toFinset, ?_⟩
    simp only [Set.Finite.coe_toFinset, compl_compl]
  exact (Set.countable_range _).mono hc

/-- The Fréchet filter has fewer than continuum many members. -/
private lemma inv_F0 : Inv F0 :=
  ⟨hasSFIP_base, fun _ hs => hs,
    lt_of_le_of_lt (Cardinal.mk_le_aleph0_iff.2 F0_countable) Cardinal.aleph0_lt_continuum⟩

/-- The sfip passes to the union of a chain of families. -/
private lemma hasSFIP_chain {S : Ordinal.{0} → Set (Set ℕ)} (hmono : ∀ b c, b ≤ c → S b ⊆ S c)
    {a : Ordinal.{0}} (ha : 0 < a) (hS : ∀ b < a, HasSFIP (S b ∪ coSparse)) :
    HasSFIP ((⋃ b : Set.Iio a, S b.1) ∪ coSparse) := by
  have key : ∀ G' : Finset (Set ℕ), (G' : Set (Set ℕ)) ⊆ (⋃ b : Set.Iio a, S b.1) ∪ coSparse →
      ∃ β < a, (G' : Set (Set ℕ)) ⊆ S β ∪ coSparse := by
    intro G'
    induction G' using Finset.induction_on with
    | empty => intro _; exact ⟨0, ha, by simp⟩
    | @insert g G' hg ih =>
      intro hsub
      have hsub' : (G' : Set (Set ℕ)) ⊆ (⋃ b : Set.Iio a, S b.1) ∪ coSparse := fun x hx =>
        hsub (Finset.mem_coe.2 (Finset.mem_insert_of_mem (Finset.mem_coe.1 hx)))
      obtain ⟨β, hβ, hβs⟩ := ih hsub'
      have hgmem := hsub (Finset.mem_coe.2 (Finset.mem_insert_self g G'))
      rcases hgmem with hg1 | hg2
      · obtain ⟨⟨γ, hγ⟩, hgγ⟩ := Set.mem_iUnion.1 hg1
        refine ⟨max β γ, max_lt hβ hγ, ?_⟩
        intro x hx
        rw [Finset.coe_insert, Set.mem_insert_iff] at hx
        rcases hx with rfl | hx
        · exact Or.inl (hmono γ _ (le_max_right _ _) hgγ)
        · rcases hβs hx with h | h
          · exact Or.inl (hmono β _ (le_max_left _ _) h)
          · exact Or.inr h
      · refine ⟨β, hβ, ?_⟩
        intro x hx
        rw [Finset.coe_insert, Set.mem_insert_iff] at hx
        rcases hx with rfl | hx
        · exact Or.inr hg2
        · exact hβs hx
  intro G hG
  obtain ⟨β, hβ, hβs⟩ := key G hG
  exact hS β hβ G hβs

/-- One step of the construction, as a function of the partition handled at that step. -/
private noncomputable def stepFam (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P))
    (T : {u : ℕ → Set ℕ // IsIndexedPartition u}) (F : Set (Set ℕ)) : Set (Set ℕ) :=
  if h : Inv F then insert (Classical.choose (step_exists T.2 h hMA)) F else F

private lemma stepFam_spec (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P))
    (T : {u : ℕ → Set ℕ // IsIndexedPartition u}) {F : Set (Set ℕ)} (hF : Inv F) :
    Inv (stepFam hMA T F) ∧
      ((∃ n, T.1 n ∈ stepFam hMA T F) ∨ ∃ y ∈ stepFam hMA T F, ∀ n, (y ∩ T.1 n).Finite) ∧
      F ⊆ stepFam hMA T F := by
  have hspec := Classical.choose_spec (step_exists T.2 hF hMA)
  have heq : stepFam hMA T F = insert (Classical.choose (step_exists T.2 hF hMA)) F := by
    unfold stepFam
    simp only [hF, dite_true]
  rw [heq]
  exact ⟨hspec.1, hspec.2, Set.subset_insert _ _⟩

private lemma stepFam_card (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P))
    (T : {u : ℕ → Set ℕ // IsIndexedPartition u}) (F : Set (Set ℕ)) :
    Cardinal.mk (stepFam hMA T F) ≤ Cardinal.mk F + 1 := by
  unfold stepFam
  split_ifs
  · exact Cardinal.mk_insert_le
  · exact le_self_add

/-- Every indexed partition is handled at some stage below the continuum. -/
private lemma exists_enum_I14_8 : ∃ τ : Ordinal.{0} → {u : ℕ → Set ℕ // IsIndexedPartition u},
    ∀ T : {u : ℕ → Set ℕ // IsIndexedPartition u},
      ∃ β < Cardinal.continuum.{0}.ord, τ β = T := by
  let Pi := {u : ℕ → Set ℕ // IsIndexedPartition u}
  have hPi : Cardinal.mk Pi ≤ Cardinal.continuum.{0} := by
    have h1 : Cardinal.mk Pi ≤ Cardinal.mk (ℕ → Set ℕ) :=
      Cardinal.mk_le_of_injective Subtype.val_injective
    have h2 : Cardinal.mk (ℕ → Set ℕ) = Cardinal.continuum.{0} := by
      rw [Cardinal.mk_arrow, Cardinal.mk_set, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id,
        Cardinal.two_power_aleph0, Cardinal.continuum_power_aleph0]
    exact h1.trans h2.le
  have hle : Cardinal.lift.{1} (Cardinal.mk Pi) ≤
      Cardinal.lift.{0} (Cardinal.mk (Set.Iio (Cardinal.continuum.{0}.ord))) := by
    rw [Ordinal.cardinalMk_Iio, Cardinal.card_ord, Cardinal.lift_lift]
    exact Cardinal.lift_le.2 hPi
  obtain ⟨f⟩ := Cardinal.lift_mk_le'.1 hle
  have hne : Nonempty Pi := ⟨⟨sqBlk, sqBlk_isIndexedPartition⟩⟩
  refine ⟨fun β => Function.invFun
    (fun T : Pi => ((f T : Set.Iio (Cardinal.continuum.{0}.ord)) : Ordinal.{0})) β, ?_⟩
  intro T
  have hinj : Function.Injective
      (fun T : Pi => ((f T : Set.Iio (Cardinal.continuum.{0}.ord)) : Ordinal.{0})) := by
    intro a b hab
    exact f.injective (Subtype.ext hab)
  refine ⟨((f T : Set.Iio (Cardinal.continuum.{0}.ord)) : Ordinal.{0}), (f T).2, ?_⟩
  exact Function.leftInverse_invFun hinj T

/-- The stages of the construction, indexed by ordinals: at a successor the next partition is
handled, at a limit the union of the earlier stages is taken. -/
private noncomputable def Fseq (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P))
    (τ : Ordinal.{0} → {u : ℕ → Set ℕ // IsIndexedPartition u}) (o : Ordinal.{0}) : Set (Set ℕ) :=
  Ordinal.limitRecOn (motive := fun _ => Set (Set ℕ)) o F0
    (fun b F => stepFam hMA (τ b) F)
    (fun a _ rec => ⋃ b : Set.Iio a, rec b.1 b.2)

private lemma Fseq_zero (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P))
    (τ : Ordinal.{0} → {u : ℕ → Set ℕ // IsIndexedPartition u}) : Fseq hMA τ 0 = F0 := by
  unfold Fseq
  rw [Ordinal.limitRecOn_zero]

private lemma Fseq_succ (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P))
    (τ : Ordinal.{0} → {u : ℕ → Set ℕ // IsIndexedPartition u}) (o : Ordinal.{0}) :
    Fseq hMA τ (o + 1) = stepFam hMA (τ o) (Fseq hMA τ o) := by
  unfold Fseq
  rw [Ordinal.limitRecOn_add_one]

private lemma Fseq_limit (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P))
    (τ : Ordinal.{0} → {u : ℕ → Set ℕ // IsIndexedPartition u}) {a : Ordinal.{0}}
    (ha : Order.IsSuccLimit a) : Fseq hMA τ a = ⋃ b : Set.Iio a, Fseq hMA τ b.1 := by
  unfold Fseq
  rw [Ordinal.limitRecOn_limit _ _ _ _ ha]

private lemma stepFam_supset (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P))
    (T : {u : ℕ → Set ℕ // IsIndexedPartition u}) (F : Set (Set ℕ)) : F ⊆ stepFam hMA T F := by
  unfold stepFam
  split_ifs
  · exact Set.subset_insert _ _
  · exact subset_rfl

/-- The stages increase. -/
private lemma Fseq_mono (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P))
    (τ : Ordinal.{0} → {u : ℕ → Set ℕ // IsIndexedPartition u}) (β : Ordinal.{0}) :
    ∀ γ : Ordinal.{0}, β ≤ γ → Fseq hMA τ β ⊆ Fseq hMA τ γ := by
  intro γ
  induction γ using Ordinal.limitRecOn with
  | zero =>
    intro h
    have hb : β = 0 := by simpa using h
    rw [hb]
  | add_one c ih =>
    intro h
    rcases lt_or_eq_of_le h with h' | h'
    · have hc : β ≤ c := Order.le_of_lt_succ (by rwa [Order.succ_eq_add_one])
      rw [Fseq_succ]
      exact (ih hc).trans (stepFam_supset hMA (τ c) (Fseq hMA τ c))
    · rw [h']
  | limit a ha ih =>
    intro h
    rcases lt_or_eq_of_le h with h' | h'
    · rw [Fseq_limit hMA τ ha]
      exact Set.subset_iUnion (fun b : Set.Iio a => Fseq hMA τ b.1) ⟨β, h'⟩
    · rw [h']

/-- The cardinality of a union of stages below a limit is bounded by the cardinal of the index. -/
private lemma card_iUnion_Iio (a : Ordinal.{0}) (S : Ordinal.{0} → Set (Set ℕ))
    (h : ∀ b < a, Cardinal.mk (S b) ≤ b.card + Cardinal.aleph0) :
    Cardinal.mk (⋃ b : Set.Iio a, S b.1) ≤ a.card + Cardinal.aleph0 := by
  have hK : Cardinal.aleph0 ≤ a.card + Cardinal.aleph0 := le_add_left le_rfl
  have hIio : Cardinal.lift.{0} (Cardinal.mk (Set.Iio a)) ≤
      Cardinal.lift.{1} (a.card + Cardinal.aleph0) := by
    rw [Ordinal.cardinalMk_Iio, Cardinal.lift_lift]
    exact Cardinal.lift_le.2 le_self_add
  have hS : ∀ b : Set.Iio a, Cardinal.lift.{1} (Cardinal.mk (S b.1)) ≤
      Cardinal.lift.{1} (a.card + Cardinal.aleph0) := fun b => by
    have hba : b.1 < a := Set.mem_Iio.1 b.2
    have hcard : b.1.card ≤ a.card := Ordinal.card_le_card hba.le
    have hsum : b.1.card + Cardinal.aleph0 ≤ a.card + Cardinal.aleph0 := by gcongr
    exact Cardinal.lift_le.2 ((h b.1 hba).trans hsum)
  have hsup : (⨆ i : Set.Iio a, Cardinal.lift.{1} (Cardinal.mk (S i.1))) ≤
      Cardinal.lift.{1} (a.card + Cardinal.aleph0) := ciSup_le' hS
  have hmain := Cardinal.mk_iUnion_le_lift (fun b : Set.Iio a => S b.1)
  have hlift : Cardinal.lift.{1} Cardinal.aleph0 ≤ Cardinal.lift.{1} (a.card + Cardinal.aleph0) :=
    Cardinal.lift_le.2 hK
  rw [Cardinal.lift_aleph0] at hlift
  have hfinal : Cardinal.lift.{1} (Cardinal.mk (⋃ b : Set.Iio a, S b.1)) ≤
      Cardinal.lift.{1} (a.card + Cardinal.aleph0) := by
    calc Cardinal.lift.{1} (Cardinal.mk (⋃ b : Set.Iio a, S b.1))
        ≤ Cardinal.lift.{0} (Cardinal.mk (Set.Iio a)) * ⨆ i : Set.Iio a,
            Cardinal.lift.{1} (Cardinal.mk (S i.1)) := hmain
      _ ≤ Cardinal.lift.{1} (a.card + Cardinal.aleph0) *
            Cardinal.lift.{1} (a.card + Cardinal.aleph0) := mul_le_mul' hIio hsup
      _ = Cardinal.lift.{1} (a.card + Cardinal.aleph0) := Cardinal.mul_eq_self hlift
  exact Cardinal.lift_le.1 hfinal

/-- The stages have cardinality at most the cardinal of the ordinal plus `ℵ₀`. -/
private lemma Fseq_card (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P))
    (τ : Ordinal.{0} → {u : ℕ → Set ℕ // IsIndexedPartition u}) (o : Ordinal.{0}) :
    Cardinal.mk (Fseq hMA τ o) ≤ o.card + Cardinal.aleph0 := by
  induction o using Ordinal.limitRecOn with
  | zero =>
    rw [Fseq_zero, Ordinal.card_zero, zero_add]
    exact Cardinal.mk_le_aleph0_iff.2 F0_countable
  | add_one c ih =>
    rw [Fseq_succ, Ordinal.card_add_one]
    calc Cardinal.mk (stepFam hMA (τ c) (Fseq hMA τ c))
        ≤ Cardinal.mk (Fseq hMA τ c) + 1 := stepFam_card hMA (τ c) (Fseq hMA τ c)
      _ ≤ (c.card + Cardinal.aleph0) + 1 := add_le_add ih le_rfl
      _ = c.card + Cardinal.aleph0 := by rw [add_assoc, Cardinal.add_one_eq le_rfl]
      _ ≤ (c.card + 1) + Cardinal.aleph0 := add_le_add le_self_add le_rfl
  | limit a ha ih =>
    rw [Fseq_limit hMA τ ha]
    exact card_iUnion_Iio a (Fseq hMA τ) (fun b hb => ih b hb)

/-- Every stage below the continuum satisfies the invariant. -/
private lemma Fseq_inv (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P))
    (τ : Ordinal.{0} → {u : ℕ → Set ℕ // IsIndexedPartition u}) (o : Ordinal.{0}) :
    o < Cardinal.continuum.{0}.ord → Inv (Fseq hMA τ o) := by
  induction o using Ordinal.limitRecOn with
  | zero =>
    intro _
    rw [Fseq_zero]
    exact inv_F0
  | add_one c ih =>
    intro hlt
    rw [Fseq_succ]
    exact (stepFam_spec hMA (τ c) (ih (lt_trans (lt_add_one c) hlt))).1
  | limit a ha ih =>
    intro hlt
    rw [Fseq_limit hMA τ ha]
    have hpos : 0 < a := ha.pos
    have hS : ∀ b < a, HasSFIP (Fseq hMA τ b ∪ coSparse) := fun b hb =>
      (ih b hb (lt_trans hb hlt)).1
    refine ⟨hasSFIP_chain (fun b c hbc => Fseq_mono hMA τ b c hbc) hpos hS, ?_, ?_⟩
    · intro s hs
      refine Set.mem_iUnion.2 ⟨⟨0, hpos⟩, ?_⟩
      show s ∈ Fseq hMA τ 0
      rw [Fseq_zero]
      exact hs
    · exact lt_of_le_of_lt (card_iUnion_Iio a (Fseq hMA τ) (fun b _ => Fseq_card hMA τ b))
        (Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum (Cardinal.lt_ord.1 hlt)
          Cardinal.aleph0_lt_continuum)

/-- Halbeisen 14.8. Assuming MA(σ-centred), there is an ultrafilter `U` on ω with every member infinite,
which is a P-point and is not a Q-point. -/
theorem exists_ppoint_not_qpoint_ultrafilter
    (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P)) :
    ∃ U : Ultrafilter ℕ, (∀ x ∈ U, x ∈ infSubsets (Set.univ : Set ℕ)) ∧
      IsPPointUltrafilter U ∧ ¬ IsQPointUltrafilter U := by
  obtain ⟨τ, hτ⟩ := exists_enum_I14_8
  have hord : Order.IsSuccLimit (Cardinal.continuum.{0}.ord) :=
    Cardinal.isSuccLimit_ord Cardinal.aleph0_le_continuum
  have hpos : 0 < Cardinal.continuum.{0}.ord := hord.pos
  let FF : Set (Set ℕ) := ⋃ b : Set.Iio (Cardinal.continuum.{0}.ord), Fseq hMA τ b.1
  have hFFinv : HasSFIP (FF ∪ coSparse) :=
    hasSFIP_chain (fun b c hbc => Fseq_mono hMA τ b c hbc) hpos
      (fun b hb => (Fseq_inv hMA τ b hb).1)
  have hF0FF : ∀ s : Set ℕ, sᶜ.Finite → s ∈ FF := fun s hs =>
    Set.mem_iUnion.2 ⟨⟨0, hpos⟩, by
      show s ∈ Fseq hMA τ 0
      rw [Fseq_zero]
      exact hs⟩
  have hsuccFF : ∀ β, β < Cardinal.continuum.{0}.ord → Fseq hMA τ (β + 1) ⊆ FF := by
    intro β hβ x hx
    have hlt : β + 1 < Cardinal.continuum.{0}.ord := by
      rw [← Order.succ_eq_add_one]
      exact hord.succ_lt hβ
    exact Set.mem_iUnion.2 ⟨⟨β + 1, hlt⟩, hx⟩
  have hcond : ∀ T : Finset (Set ℕ), (T : Set (Set ℕ)) ⊆ FF ∪ coSparse →
      (⋂₀ (T : Set (Set ℕ))).Nonempty := by
    intro T hT
    have e : ⋂₀ (T : Set (Set ℕ)) = ⋂ x ∈ T, x := by
      ext z
      simp
    rw [e]
    exact (hFFinv T hT).nonempty
  obtain ⟨U, hU⟩ := Ultrafilter.exists_ultrafilter_of_finite_inter_nonempty (FF ∪ coSparse) hcond
  have hmem : ∀ s ∈ FF ∪ coSparse, s ∈ U := fun s hs => hU hs
  have hnoempty : ∀ A B : Set ℕ, A ∈ U → B ∈ U → (A ∩ B).Nonempty := by
    intro A B hA hB
    by_contra h
    rw [Set.not_nonempty_iff_eq_empty] at h
    have h0 : (∅ : Set ℕ) ∈ U := by
      rw [← h]
      exact Filter.inter_mem hA hB
    exact (inferInstance : (U : Filter ℕ).NeBot).ne' (Filter.empty_mem_iff_bot.1 h0)
  have hfree : IsFreeUltrafilter U := by
    unfold IsFreeUltrafilter
    rw [isFreeFilter_iff]
    refine ⟨fun x hx => ?_, fun s hs => hmem s (Or.inl (hF0FF s hs))⟩
    by_contra hfin
    have hxc : xᶜ ∈ U := hmem xᶜ (Or.inl (hF0FF xᶜ (by
      rw [compl_compl]
      exact Set.not_infinite.1 hfin)))
    obtain ⟨z, hz⟩ := hnoempty x xᶜ hx hxc
    exact hz.2 hz.1
  have hinf : ∀ x ∈ U, x ∈ infSubsets (Set.univ : Set ℕ) := by
    intro x hx
    rw [mem_infSubsets_nat]
    exact ⟨Set.subset_univ x, ((isFreeFilter_iff (U : Filter ℕ)).1 hfree).1 x hx⟩
  have hPpt : IsPPointUltrafilter U := by
    refine ⟨hfree, fun u hu => ?_⟩
    obtain ⟨β, hβ, hτβ⟩ := hτ ⟨u, hu⟩
    have hu' : (τ β).1 = u := congrArg Subtype.val hτβ
    have hβF := Fseq_inv hMA τ β hβ
    have hwit := (stepFam_spec hMA (τ β) hβF).2.1
    rw [hu'] at hwit
    rw [← Fseq_succ hMA τ β] at hwit
    rcases hwit with ⟨n, hn⟩ | ⟨y, hy, hyfin⟩
    · have hnU : u n ∈ U := hmem _ (Or.inl (hsuccFF β hβ hn))
      refine Or.inl ⟨n, hnU, fun m hm => ?_⟩
      by_contra hne
      obtain ⟨z, hz⟩ := hnoempty (u m) (u n) hm hnU
      have hz' : z ∈ u m ∩ u n := hz
      rw [hu.2 m n hne] at hz'
      simp at hz'
    · exact Or.inr ⟨y, hmem _ (Or.inl (hsuccFF β hβ hy)), hyfin⟩
  have hnotQ : ¬ IsQPointUltrafilter U := by
    rintro ⟨-, hQ⟩
    obtain ⟨x, hxU, hxsub⟩ := hQ sqBlk sqBlk_isIndexedPartition sqBlk_finite
    have hc : xᶜ ∈ U := hmem _ (Or.inr ⟨x, hxsub, rfl⟩)
    obtain ⟨z, hz⟩ := hnoempty x xᶜ hxU hc
    exact hz.2 hz.1
  exact ⟨U, hinf, hPpt, hnotQ⟩

end Halbeisen

end I14_8

section I14_9

/-!
## Halbeisen 14.9: many non-isomorphic Ramsey ultrafilters from MA(countable)

The item says that Martin's Axiom restricted to countable posets, MA(countable), yields a family of
`2 ^ 𝔠` Ramsey ultrafilters on `ω` that are pairwise non-isomorphic. The Lean statement takes
`MA(countable)` as the glossary predicate `MAProp` applied to the property "countable" of posets in
`Type`, and asserts the existence of a set `U` of ultrafilters on `ℕ` with the following properties: each
member is a Ramsey ultrafilter (`IsRamseyUltrafilter`, which includes freeness), the set has cardinality
`2 ^ 𝔠`, and any two distinct members are not isomorphic in the glossary sense (`IsomorphicUltrafilters`,
equality up to a bijection of `ω`). Cardinalities are compared at universe `0`, as the family consists of
ultrafilters on `ℕ`.

The proof follows the book. Families of subsets of `ω` are handled through the filters they generate:
a family has the strong finite intersection property exactly when every member of its generated filter
is infinite. Along a well-order of length `𝔠`, which also enumerates all indexed partitions of `ω`, a
binary tree of sets is built by recursion. At each node the current family has fewer than `𝔠`
members, and two disjoint sets are added as the two successors. Each of them is a piece of the
partition handled at that stage or meets every piece in at most one point, and each keeps the strong
finite intersection property. MA(countable) is used twice in a step: once for the poset of finite
partial selectors of the partition, and once for the poset of pairs of disjoint finite sets, which
splits a set into two disjoint parts that are both large for the family. Every branch of the tree
extends to a free ultrafilter, which is Ramsey by Proposition 11.6, and different branches give
different ultrafilters. An isomorphism class has at most `𝔠` members, since it is the image of a
single ultrafilter under the maps `ω → ω`, so choosing one member of each class gives `2 ^ 𝔠`
pairwise non-isomorphic Ramsey ultrafilters.

No degenerate-case hypothesis is added, and no unproved or cited result is used: the statement needs only
the hypothesis MA(countable). The proof uses Proposition 11.6 (`ramsey_iff_partition_iff_happy`).
-/

namespace Halbeisen

open Set

/-! ### Families whose generated filter has only infinite members -/

/-- Every member of the filter generated by `T` is infinite; this is the strong finite intersection
property of `T`. -/
private def Sf (T : Set (Set ℕ)) : Prop := ∀ s ∈ Filter.generate T, s.Infinite

private lemma generate_insert_le (T : Set (Set ℕ)) (x : Set ℕ) :
    Filter.generate (insert x T) ≤ Filter.generate T :=
  Filter.le_generate_iff.2 fun _ ht => Filter.mem_generate_of_mem (Set.mem_insert_of_mem _ ht)

private lemma sf_of_subset {T T' : Set (Set ℕ)} (h : Sf T) (hT' : T' ⊆ (Filter.generate T).sets) :
    Sf T' :=
  fun s hs => h s (Filter.le_generate_iff.2 hT' hs)

private lemma sf_insert {T : Set (Set ℕ)} {x : Set ℕ}
    (h : ∀ s ∈ Filter.generate T, (x ∩ s).Infinite) : Sf (insert x T) := by
  intro s hs
  rw [Set.insert_eq, Filter.generate_union, Filter.generate_singleton] at hs
  obtain ⟨t₁, ht₁, t₂, ht₂, hsub⟩ := Filter.mem_inf_iff_superset.1 hs
  exact (h t₂ ht₂).mono (fun m (hm : m ∈ x ∩ t₂) => hsub ⟨Filter.mem_principal.1 ht₁ hm.1, hm.2⟩)

private lemma sf_iUnion {κ : Type} [LinearOrder κ] (F : κ → Set (Set ℕ)) (hF : Monotone F)
    (h : ∀ k, Sf (F k)) : Sf (⋃ k, F k) := by
  intro s hs
  rw [Filter.generate_iUnion] at hs
  rcases isEmpty_or_nonempty κ with hκ | hκ
  · rw [iInf_of_empty, Filter.mem_top] at hs
    rw [hs]
    exact Set.infinite_univ
  · have hdir : Directed (· ≥ ·) (fun k => Filter.generate (F k)) := by
      intro a b
      refine ⟨max a b, ?_, ?_⟩
      · exact Filter.le_generate_iff.2
          ((hF (le_max_left a b)).trans fun t ht => Filter.mem_generate_of_mem ht)
      · exact Filter.le_generate_iff.2
          ((hF (le_max_right a b)).trans fun t ht => Filter.mem_generate_of_mem ht)
    obtain ⟨k, hk⟩ := (Filter.mem_iInf_of_directed hdir s).1 hs
    exact h k s hk

/-- A family with the strong finite intersection property extends to a free ultrafilter. -/
private lemma exists_ultra {T : Set (Set ℕ)} (h : Sf T) :
    ∃ U : Ultrafilter ℕ, IsFreeUltrafilter U ∧ T ⊆ (U : Filter ℕ).sets := by
  have hne : (Filter.generate T ⊓ Filter.cofinite).NeBot := by
    rw [Filter.inf_neBot_iff]
    intro s hs t ht
    obtain ⟨m, hm⟩ := ((h s hs).sdiff (Filter.mem_cofinite.1 ht)).nonempty
    exact ⟨m, hm.1, by simpa using hm.2⟩
  let U : Ultrafilter ℕ := Ultrafilter.of (Filter.generate T ⊓ Filter.cofinite)
  have hU : (U : Filter ℕ) ≤ Filter.generate T ⊓ Filter.cofinite := Ultrafilter.of_le _
  refine ⟨U, ?_, fun t ht => (hU.trans inf_le_left) (Filter.mem_generate_of_mem ht)⟩
  rw [IsFreeUltrafilter, isFreeFilter_iff]
  refine ⟨fun x hx hfin => ?_, fun s hs => (hU.trans inf_le_right) (Filter.mem_cofinite.2 hs)⟩
  have hc : xᶜ ∈ (U : Filter ℕ) :=
    (hU.trans inf_le_right) (Filter.mem_cofinite.2 (by rwa [compl_compl]))
  have he := Filter.inter_mem hx hc
  rw [Set.inter_compl_self] at he
  exact Filter.empty_notMem (U : Filter ℕ) he

/-! ### Finite intersections as lists -/

/-- The intersection of the members of a list of members of `T`. -/
private def lint {T : Set (Set ℕ)} : List T → Set ℕ
  | [] => univ
  | y :: l => (y : Set ℕ) ∩ lint l

private lemma lint_mem {T : Set (Set ℕ)} : ∀ l : List T, lint l ∈ Filter.generate T
  | [] => Filter.univ_mem
  | y :: l => Filter.inter_mem (Filter.mem_generate_of_mem y.2) (lint_mem l)

private lemma lint_append {T : Set (Set ℕ)} : ∀ l₁ l₂ : List T, lint (l₁ ++ l₂) = lint l₁ ∩ lint l₂
  | [], l₂ => by simp [lint]
  | y :: l, l₂ => by simp [lint, lint_append l l₂, Set.inter_assoc]

private lemma exists_lint {T : Set (Set ℕ)} {s : Set ℕ} (hs : s ∈ Filter.generate T) :
    ∃ l : List T, lint l ⊆ s := by
  induction hs with
  | basic h => exact ⟨[⟨_, h⟩], fun m hm => hm.1⟩
  | univ => exact ⟨[], subset_univ _⟩
  | superset _ hst ih =>
    obtain ⟨l, hl⟩ := ih
    exact ⟨l, hl.trans hst⟩
  | inter _ _ ih₁ ih₂ =>
    obtain ⟨l₁, h₁⟩ := ih₁
    obtain ⟨l₂, h₂⟩ := ih₂
    exact ⟨l₁ ++ l₂, by rw [lint_append]; exact Set.inter_subset_inter h₁ h₂⟩

private lemma sf_insert_of_lint {T : Set (Set ℕ)} {x : Set ℕ}
    (h : ∀ l : List T, (x ∩ lint l).Infinite) : Sf (insert x T) := by
  refine sf_insert fun s hs => ?_
  obtain ⟨l, hl⟩ := exists_lint hs
  exact (h l).mono (Set.inter_subset_inter_right _ hl)

/-! ### Generic sets from MA(countable) -/

/-- MA(countable) applied to a countable poset whose conditions carry finite sets that grow along
the order and can always be extended inside each finite intersection of a small family `T`: the union
of the finite sets along the generic filter meets each finite intersection of `T` in an infinite
set. -/
private lemma generic_exists (hMA : MAProp (fun (P : Type) [Preorder P] => Countable P))
    {P : Type} [Preorder P] [Nonempty P] [Countable P] {T : Set (Set ℕ)}
    (hT : Cardinal.mk T < Cardinal.continuum.{0}) (val : Bool → P → Finset ℕ)
    (hmono : ∀ δ p q, p ≤ q → val δ p ⊆ val δ q)
    (hext : ∀ δ (l : List T) p, ∃ q, p ≤ q ∧ ∃ m ∈ lint l, m ∉ val δ p ∧ m ∈ val δ q) :
    ∃ G : Set P, IsPosetFilter G ∧
      ∀ δ (l : List T), ((⋃ p ∈ G, ((val δ p : Finset ℕ) : Set ℕ)) ∩ lint l).Infinite := by
  let d : Bool × List T × ℕ → Set P := fun k =>
    {p | k.2.2 ≤ (((val k.1 p : Finset ℕ) : Set ℕ) ∩ lint k.2.1).ncard}
  have hup : ∀ k, IsUpperSet (d k) := by
    intro k p q hpq hp
    exact le_trans hp (Set.ncard_le_ncard
      (Set.inter_subset_inter_left _ (by exact_mod_cast hmono k.1 p q hpq))
      ((val k.1 q).finite_toSet.inter_of_left _))
  have hcof : ∀ k, IsCofinal (d k) := by
    rintro ⟨δ, l, n⟩
    induction n with
    | zero => exact fun p => ⟨p, Nat.zero_le _, le_rfl⟩
    | succ n ih =>
      intro p
      obtain ⟨q, hq, hpq⟩ := ih p
      obtain ⟨r, hqr, m, hml, hmq, hmr⟩ := hext δ l q
      refine ⟨r, ?_, hpq.trans hqr⟩
      have hq' : n ≤ (((val δ q : Finset ℕ) : Set ℕ) ∩ lint l).ncard := hq
      show n + 1 ≤ (((val δ r : Finset ℕ) : Set ℕ) ∩ lint l).ncard
      have hsub : insert m (((val δ q : Finset ℕ) : Set ℕ) ∩ lint l) ⊆
          ((val δ r : Finset ℕ) : Set ℕ) ∩ lint l :=
        Set.insert_subset ⟨hmr, hml⟩
          (Set.inter_subset_inter_left _ (by exact_mod_cast hmono δ q r hqr))
      have hfin : (((val δ q : Finset ℕ) : Set ℕ) ∩ lint l).Finite :=
        (val δ q).finite_toSet.inter_of_left _
      calc n + 1 ≤ (((val δ q : Finset ℕ) : Set ℕ) ∩ lint l).ncard + 1 := Nat.succ_le_succ hq'
        _ = (insert m (((val δ q : Finset ℕ) : Set ℕ) ∩ lint l)).ncard :=
          (Set.ncard_insert_of_notMem (fun h => hmq (Set.mem_of_mem_inter_left h)) hfin).symm
        _ ≤ _ := Set.ncard_le_ncard hsub ((val δ r).finite_toSet.inter_of_left _)
  let D : Set (Set P) := Set.range d
  have hD : ∀ e ∈ D, IsUpperSet e ∧ IsCofinal e := by
    rintro e ⟨k, rfl⟩
    exact ⟨hup k, hcof k⟩
  have hcard : Cardinal.mk D < Cardinal.continuum.{0} := by
    have hc := Cardinal.aleph0_le_continuum
    refine lt_of_le_of_lt Cardinal.mk_range_le ?_
    rw [Cardinal.mk_prod, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.lift_id,
      Cardinal.lift_id]
    refine Cardinal.mul_lt_of_lt hc
      ((Cardinal.lt_aleph0_of_finite Bool).trans Cardinal.aleph0_lt_continuum)
      (Cardinal.mul_lt_of_lt hc ?_ (by rw [Cardinal.mk_nat]; exact Cardinal.aleph0_lt_continuum))
    exact (Cardinal.mk_list_le_max T).trans_lt (max_lt Cardinal.aleph0_lt_continuum hT)
  obtain ⟨G, hG⟩ := hMA P inferInstance D hD hcard
  refine ⟨G, hG.1, fun δ l hfin => ?_⟩
  set N := ((⋃ p ∈ G, ((val δ p : Finset ℕ) : Set ℕ)) ∩ lint l).ncard
  obtain ⟨p, hpG, hp⟩ := hG.2 (d (δ, l, N + 1)) ⟨(δ, l, N + 1), rfl⟩
  have hp' : N + 1 ≤ (((val δ p : Finset ℕ) : Set ℕ) ∩ lint l).ncard := hp
  have hle : (((val δ p : Finset ℕ) : Set ℕ) ∩ lint l).ncard ≤ N :=
    Set.ncard_le_ncard (Set.inter_subset_inter_left _
      (Set.subset_biUnion_of_mem (u := fun p => ((val δ p : Finset ℕ) : Set ℕ)) hpG)) hfin
  omega

/-! ### Splitting a set into two large disjoint parts -/

/-- The two coordinates of a pair of finite sets. -/
private def sel_I14_9 : Bool → Finset ℕ × Finset ℕ → Finset ℕ
  | false, p => p.1
  | true, p => p.2

/-- For a small family `T` with the strong finite intersection property there are two disjoint sets,
each of which can be added to `T` keeping the property. -/
private lemma split_exists (hMA : MAProp (fun (P : Type) [Preorder P] => Countable P))
    {T : Set (Set ℕ)} (hT : Sf T) (hc : Cardinal.mk T < Cardinal.continuum.{0}) :
    ∃ z : Bool → Set ℕ, Disjoint (z false) (z true) ∧ ∀ δ, Sf (insert (z δ) T) := by
  have : Nonempty {p : Finset ℕ × Finset ℕ // Disjoint p.1 p.2} :=
    ⟨⟨(∅, ∅), Finset.disjoint_empty_left _⟩⟩
  have hmono : ∀ (δ : Bool) (p q : {p : Finset ℕ × Finset ℕ // Disjoint p.1 p.2}), p ≤ q →
      sel_I14_9 δ p.1 ⊆ sel_I14_9 δ q.1 := by
    intro δ p q hpq
    have h : p.1.1 ≤ q.1.1 ∧ p.1.2 ≤ q.1.2 := hpq
    cases δ
    · exact h.1
    · exact h.2
  have hext : ∀ (δ : Bool) (l : List T) (p : {p : Finset ℕ × Finset ℕ // Disjoint p.1 p.2}),
      ∃ q, p ≤ q ∧ ∃ m ∈ lint l, m ∉ sel_I14_9 δ p.1 ∧ m ∈ sel_I14_9 δ q.1 := by
    intro δ l p
    obtain ⟨m, hml, hmp⟩ :=
      ((hT _ (lint_mem l)).sdiff (p.1.1 ∪ p.1.2 : Finset ℕ).finite_toSet).nonempty
    have hm1 : m ∉ p.1.1 := fun h => hmp (by simp [h])
    have hm2 : m ∉ p.1.2 := fun h => hmp (by simp [h])
    cases δ
    · refine ⟨⟨(insert m p.1.1, p.1.2), Finset.disjoint_insert_left.2 ⟨hm2, p.2⟩⟩, ?_, m, hml, hm1,
        Finset.mem_insert_self _ _⟩
      exact ⟨Finset.subset_insert _ _, le_rfl⟩
    · refine ⟨⟨(p.1.1, insert m p.1.2), Finset.disjoint_insert_right.2 ⟨hm1, p.2⟩⟩, ?_, m, hml, hm2,
        Finset.mem_insert_self _ _⟩
      exact ⟨le_rfl, Finset.subset_insert _ _⟩
  obtain ⟨G, hGP, hinf⟩ := generic_exists (P := {p : Finset ℕ × Finset ℕ // Disjoint p.1 p.2}) hMA hc
    (fun δ p => sel_I14_9 δ p.1) hmono hext
  refine ⟨fun δ => ⋃ p ∈ G, ((sel_I14_9 δ p.1 : Finset ℕ) : Set ℕ), ?_,
    fun δ => sf_insert_of_lint (hinf δ)⟩
  rw [Set.disjoint_left]
  intro m hm hm'
  simp only [Set.mem_iUnion] at hm hm'
  obtain ⟨p, hpG, hmp⟩ := hm
  obtain ⟨q, hqG, hmq⟩ := hm'
  obtain ⟨r, hrG, hpr, hqr⟩ := hGP.2.1 p hpG q hqG
  have h1 : m ∈ r.1.1 := (hmono false p r hpr) hmp
  have h2 : m ∈ r.1.2 := (hmono true q r hqr) hmq
  exact Finset.disjoint_left.1 r.2 h1 h2

/-! ### Handling one partition -/

/-- `x` lies inside a piece of `u`, or meets every piece in at most one point. -/
private def Good (u : ℕ → Set ℕ) (x : Set ℕ) : Prop :=
  (∃ n, x ⊆ u n) ∨ ∀ i, (x ∩ u i).Subsingleton

private lemma good_mono_I14_9 {u : ℕ → Set ℕ} {x y : Set ℕ} (h : Good u x) (hyx : y ⊆ x) : Good u y := by
  rcases h with ⟨n, hn⟩ | h
  · exact Or.inl ⟨n, hyx.trans hn⟩
  · exact Or.inr fun i => (h i).anti (Set.inter_subset_inter_left _ hyx)

/-- For a small family with the strong finite intersection property and a partition `u`, some set
that is a piece of `u` or meets every piece in at most one point can be added to the family. -/
private lemma ramsey_step_I14_9 (hMA : MAProp (fun (P : Type) [Preorder P] => Countable P))
    {T : Set (Set ℕ)} (hT : Sf T) (hc : Cardinal.mk T < Cardinal.continuum.{0})
    {u : ℕ → Set ℕ} (hu : IsIndexedPartition u) :
    ∃ x, Good u x ∧ Sf (insert x T) := by
  by_cases h1 : ∃ n, Sf (insert (u n) T)
  · obtain ⟨n, hn⟩ := h1
    exact ⟨u n, Or.inl ⟨n, subset_rfl⟩, hn⟩
  have h2 : ∀ n, ∃ t ∈ Filter.generate T, (u n ∩ t).Finite := by
    intro n
    by_contra hcon
    exact h1 ⟨n, sf_insert fun t ht hfin => hcon ⟨t, ht, hfin⟩⟩
  choose t ht htf using h2
  have hcov : ∀ m, ∃ i, m ∈ u i := fun m => by
    have hm : m ∈ ⋃ i, u i := hu.1 ▸ Set.mem_univ m
    exact Set.mem_iUnion.1 hm
  choose pc hpc using hcov
  have hpc_eq : ∀ m i, m ∈ u i → pc m = i := by
    intro m i hm
    by_contra hne
    have h' : m ∈ u (pc m) ∩ u i := ⟨hpc m, hm⟩
    rw [hu.2 (pc m) i hne] at h'
    exact h'
  have h3 : ∀ s ∈ Filter.generate T, {i | (s ∩ u i).Nonempty}.Infinite := by
    intro s hs hfin
    have hw : s ∩ ⋂ i ∈ {i | (s ∩ u i).Nonempty}, t i ∈ Filter.generate T :=
      Filter.inter_mem hs ((Filter.biInter_mem hfin).2 fun i _ => ht i)
    apply hT _ hw
    refine (hfin.biUnion fun i _ => htf i).subset ?_
    rintro m ⟨hms, hmt⟩
    have hmem : pc m ∈ {i | (s ∩ u i).Nonempty} := ⟨m, hms, hpc m⟩
    exact Set.mem_iUnion₂.2 ⟨pc m, hmem, hpc m, Set.mem_iInter₂.1 hmt (pc m) hmem⟩
  have : Nonempty {a : Finset ℕ // Set.InjOn pc (a : Set ℕ)} := ⟨⟨∅, by simp⟩⟩
  have hmono : ∀ (_ : Bool) (p q : {a : Finset ℕ // Set.InjOn pc (a : Set ℕ)}), p ≤ q →
      p.1 ⊆ q.1 := fun _ p q hpq => hpq
  have hext : ∀ (_ : Bool) (l : List T) (p : {a : Finset ℕ // Set.InjOn pc (a : Set ℕ)}),
      ∃ q, p ≤ q ∧ ∃ m ∈ lint l, m ∉ p.1 ∧ m ∈ q.1 := by
    intro _ l p
    obtain ⟨i, hi, hip⟩ :=
      ((h3 _ (lint_mem l)).sdiff ((p.1 : Set ℕ).toFinite.image pc)).nonempty
    obtain ⟨m, hml, hmi⟩ := hi
    have hpm : pc m = i := hpc_eq m i hmi
    have hmp : m ∉ (p.1 : Set ℕ) := fun h => hip ⟨m, h, hpm⟩
    refine ⟨⟨insert m p.1, ?_⟩, Finset.subset_insert _ _, m, hml, hmp, Finset.mem_insert_self _ _⟩
    rw [Finset.coe_insert, Set.injOn_insert hmp]
    exact ⟨p.2, by rw [hpm]; exact hip⟩
  obtain ⟨G, hGP, hinf⟩ := generic_exists (P := {a : Finset ℕ // Set.InjOn pc (a : Set ℕ)}) hMA hc
    (fun _ p => p.1) hmono hext
  refine ⟨⋃ p ∈ G, ((p.1 : Finset ℕ) : Set ℕ), Or.inr fun i => ?_, sf_insert_of_lint (hinf true)⟩
  rintro m ⟨hm, hmi⟩ m' ⟨hm', hmi'⟩
  simp only [Set.mem_iUnion] at hm hm'
  obtain ⟨p, hpG, hmp⟩ := hm
  obtain ⟨q, hqG, hmq⟩ := hm'
  obtain ⟨r, _, hpr, hqr⟩ := hGP.2.1 p hpG q hqG
  exact r.2 (hmono true p r hpr hmp) (hmono true q r hqr hmq)
    ((hpc_eq m i hmi).trans (hpc_eq m' i hmi').symm)

/-- One step of the tree: two disjoint sets, each handling the partition `u` and each addable to the
family. -/
private lemma pair_step (hMA : MAProp (fun (P : Type) [Preorder P] => Countable P))
    {T : Set (Set ℕ)} (hT : Sf T) (hc : Cardinal.mk T < Cardinal.continuum.{0})
    {u : ℕ → Set ℕ} (hu : IsIndexedPartition u) :
    ∃ y : Bool → Set ℕ, Disjoint (y false) (y true) ∧ ∀ δ, Good u (y δ) ∧ Sf (insert (y δ) T) := by
  obtain ⟨x, hxg, hxs⟩ := ramsey_step_I14_9 hMA hT hc hu
  have hc' : Cardinal.mk (insert x T : Set (Set ℕ)) < Cardinal.continuum.{0} :=
    lt_of_le_of_lt Cardinal.mk_insert_le (Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum hc
      (Cardinal.one_lt_aleph0.trans Cardinal.aleph0_lt_continuum))
  obtain ⟨z, hzd, hzs⟩ := split_exists hMA hxs hc'
  refine ⟨fun δ => z δ ∩ x, hzd.mono Set.inter_subset_left Set.inter_subset_left,
    fun δ => ⟨good_mono_I14_9 hxg Set.inter_subset_right, sf_of_subset (hzs δ) ?_⟩⟩
  rintro s (rfl | hs)
  · exact Filter.inter_mem (Filter.mem_generate_of_mem (Set.mem_insert _ _))
      (Filter.mem_generate_of_mem (Set.mem_insert_of_mem _ (Set.mem_insert _ _)))
  · exact Filter.mem_generate_of_mem (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ hs))

/-! ### The tree -/

/-- The sets of the tree along the branch `γ`, built by well-founded recursion: the set at stage
`a` is the `γ a`-th successor chosen for the family of the earlier sets of the branch. -/
private noncomputable def tree_I14_9 {ι : Type} [LinearOrder ι] [WellFoundedLT ι]
    (step : ι → Set (Set ℕ) → Bool → Set ℕ) (γ : ι → Bool) : ι → Set ℕ :=
  wellFounded_lt.fix fun a rec => step a (Set.range fun b : Set.Iio a => rec b.1 b.2) (γ a)

private lemma tree_eq {ι : Type} [LinearOrder ι] [WellFoundedLT ι]
    (step : ι → Set (Set ℕ) → Bool → Set ℕ) (γ : ι → Bool) (a : ι) :
    tree_I14_9 step γ a = step a (tree_I14_9 step γ '' Set.Iio a) (γ a) := by
  rw [tree_I14_9, WellFounded.fix_eq, Set.image_eq_range]

private lemma tree_congr {ι : Type} [LinearOrder ι] [WellFoundedLT ι]
    (step : ι → Set (Set ℕ) → Bool → Set ℕ) (γ γ' : ι → Bool) (a : ι) :
    (∀ b ≤ a, γ b = γ' b) → tree_I14_9 step γ a = tree_I14_9 step γ' a := by
  induction a using WellFoundedLT.induction with
  | _ a ih =>
    intro h
    rw [tree_eq, tree_eq, h a le_rfl]
    congr 1
    refine Set.image_congr fun b hb => ih b hb fun c hc => h c (hc.trans (le_of_lt hb))

private lemma tree_sf {ι : Type} [LinearOrder ι] [WellFoundedLT ι]
    (step : ι → Set (Set ℕ) → Bool → Set ℕ) (γ : ι → Bool)
    (hsmall : ∀ a : ι, Cardinal.mk (Set.Iio a) < Cardinal.continuum.{0})
    (hstep : ∀ a T δ, Sf T → Cardinal.mk T < Cardinal.continuum.{0} → Sf (insert (step a T δ) T))
    (a : ι) : Sf (tree_I14_9 step γ '' Set.Iio a) ∧ Sf (tree_I14_9 step γ '' Set.Iic a) := by
  induction a using WellFoundedLT.induction with
  | _ a ih =>
    have hIio : Sf (tree_I14_9 step γ '' Set.Iio a) := by
      have heq : tree_I14_9 step γ '' Set.Iio a = ⋃ b : Set.Iio a, tree_I14_9 step γ '' Set.Iic b.1 := by
        ext t
        simp only [Set.mem_image, Set.mem_Iio, Set.mem_iUnion, Set.mem_Iic, Subtype.exists]
        constructor
        · rintro ⟨c, hc, rfl⟩
          exact ⟨c, hc, c, le_rfl, rfl⟩
        · rintro ⟨b, hb, c, hc, rfl⟩
          exact ⟨c, lt_of_le_of_lt hc hb, rfl⟩
      rw [heq]
      exact sf_iUnion _ (fun b b' hbb' => Set.image_mono (Set.Iic_subset_Iic.2 hbb'))
        fun b => (ih b.1 b.2).2
    refine ⟨hIio, ?_⟩
    rw [← Set.insert_Iio, Set.image_insert_eq, tree_eq]
    exact hstep a _ _ hIio (lt_of_le_of_lt Cardinal.mk_image_le (hsmall a))

/-! ### Isomorphism of ultrafilters is an equivalence -/

private lemma iso_refl (U : Ultrafilter ℕ) : IsomorphicUltrafilters U U :=
  ⟨id, Function.bijective_id, (Ultrafilter.map_id U).symm⟩

private lemma iso_symm {U V : Ultrafilter ℕ} (h : IsomorphicUltrafilters U V) :
    IsomorphicUltrafilters V U := by
  obtain ⟨f, hf, rfl⟩ := h
  let e := Equiv.ofBijective f hf
  refine ⟨e.symm, e.symm.bijective, ?_⟩
  show V = Ultrafilter.map e.symm (Ultrafilter.map f V)
  rw [Ultrafilter.map_map]
  have hid : (e.symm ∘ f) = id := funext fun n => e.symm_apply_apply n
  rw [hid, Ultrafilter.map_id]

private lemma iso_trans {U V W : Ultrafilter ℕ} (h₁ : IsomorphicUltrafilters U V)
    (h₂ : IsomorphicUltrafilters V W) : IsomorphicUltrafilters U W := by
  obtain ⟨f, hf, rfl⟩ := h₁
  obtain ⟨g, hg, rfl⟩ := h₂
  exact ⟨f ∘ g, hf.comp hg, Ultrafilter.map_map _ _ _⟩

/-- Halbeisen 14.9. Martin's Axiom for countable posets, MA(countable), implies that there is a family
of `2 ^ 𝔠` Ramsey ultrafilters on `ω` such that no two distinct members of the family are isomorphic. -/
theorem exists_continuum_pow_pairwise_nonisomorphic_ramsey_ultrafilters
    (hMA : MAProp (fun (P : Type) [Preorder P] => Countable P)) :
    ∃ U : Set (Ultrafilter ℕ), (∀ u ∈ U, IsRamseyUltrafilter u) ∧
      Cardinal.mk U = (2 : Cardinal.{0}) ^ Cardinal.continuum.{0} ∧
      ∀ u ∈ U, ∀ v ∈ U, u ≠ v → ¬ IsomorphicUltrafilters u v := by
  classical
  let ι : Type := (Cardinal.continuum.{0}).ord.ToType
  have hsmall : ∀ a : ι, Cardinal.mk (Set.Iio a) < Cardinal.continuum.{0} := by
    intro a
    have h := Cardinal.mk_Iio_lt a (by rw [Cardinal.mk_ord_toType, Ordinal.type_toType])
    rwa [Cardinal.mk_ord_toType] at h
  -- an enumeration of all indexed partitions along `ι`
  let Pt := {u : ℕ → Set ℕ // IsIndexedPartition u}
  have hPt : Cardinal.mk Pt ≤ Cardinal.mk ι := by
    rw [Cardinal.mk_ord_toType]
    refine (Cardinal.mk_le_of_injective Subtype.val_injective).trans (le_of_eq ?_)
    rw [Cardinal.mk_arrow, Cardinal.mk_set, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id,
      Cardinal.two_power_aleph0, Cardinal.continuum_power_aleph0]
  obtain ⟨emb⟩ := (Cardinal.le_def _ _).1 hPt
  have : Nonempty Pt := ⟨⟨fun n => if n = 0 then univ else ∅, by
    refine ⟨Set.eq_univ_of_forall fun m => Set.mem_iUnion.2 ⟨0, by simp⟩, fun m n hmn => ?_⟩
    by_cases hm : m = 0 <;> by_cases hn : n = 0 <;> simp_all⟩⟩
  let e : ι → Pt := Function.invFun emb
  have he : Function.Surjective e := Function.invFun_surjective emb.injective
  -- the successors of a node
  let step : ι → Set (Set ℕ) → Bool → Set ℕ := fun a T =>
    if h : Sf T ∧ Cardinal.mk T < Cardinal.continuum.{0} then
      Classical.choose (pair_step hMA h.1 h.2 (e a).2) else fun _ => ∅
  have hstep_spec : ∀ a T, Sf T → Cardinal.mk T < Cardinal.continuum.{0} →
      Disjoint (step a T false) (step a T true) ∧
        ∀ δ, Good (e a).1 (step a T δ) ∧ Sf (insert (step a T δ) T) := by
    intro a T h1 h2
    have hs := Classical.choose_spec (pair_step hMA h1 h2 (e a).2)
    simp only [step, h1, h2, and_self, dite_true]
    exact hs
  have hsf : ∀ γ a, Sf (tree_I14_9 step γ '' Set.Iio a) ∧ Sf (tree_I14_9 step γ '' Set.Iic a) :=
    fun γ a => tree_sf step γ hsmall (fun a T δ h1 h2 => ((hstep_spec a T h1 h2).2 δ).2) a
  have hrange : ∀ γ : ι → Bool, Sf (Set.range (tree_I14_9 step γ)) := by
    intro γ
    have heq : Set.range (tree_I14_9 step γ) = ⋃ a : ι, tree_I14_9 step γ '' Set.Iic a := by
      ext t
      simp only [Set.mem_range, Set.mem_iUnion, Set.mem_image, Set.mem_Iic]
      constructor
      · rintro ⟨a, rfl⟩
        exact ⟨a, a, le_rfl, rfl⟩
      · rintro ⟨a, b, _, rfl⟩
        exact ⟨b, rfl⟩
    rw [heq]
    exact sf_iUnion _ (fun a b hab => Set.image_mono (Set.Iic_subset_Iic.2 hab))
      fun a => (hsf γ a).2
  choose U hUfree hUsub using fun γ => exists_ultra (hrange γ)
  have hmemU : ∀ γ a, tree_I14_9 step γ a ∈ (U γ : Filter ℕ) := fun γ a => hUsub γ ⟨a, rfl⟩
  have hnode : ∀ γ a,
      Disjoint (step a (tree_I14_9 step γ '' Set.Iio a) false) (step a (tree_I14_9 step γ '' Set.Iio a) true) ∧
        ∀ δ, Good (e a).1 (step a (tree_I14_9 step γ '' Set.Iio a) δ) ∧
          Sf (insert (step a (tree_I14_9 step γ '' Set.Iio a) δ) (tree_I14_9 step γ '' Set.Iio a)) :=
    fun γ a => hstep_spec a _ (hsf γ a).1 (lt_of_le_of_lt Cardinal.mk_image_le (hsmall a))
  -- each branch gives a Ramsey ultrafilter
  have hRamsey : ∀ γ, IsRamseyUltrafilter (U γ) := by
    intro γ
    refine ((ramsey_iff_partition_iff_happy (U γ) (hUfree γ)).out 1 2).2 ?_
    intro u hu
    obtain ⟨a, ha⟩ := he ⟨u, hu⟩
    have hg : Good u (tree_I14_9 step γ a) := by
      rw [tree_eq]
      have h := ((hnode γ a).2 (γ a)).1
      rw [ha] at h
      exact h
    rcases hg with ⟨n, hn⟩ | hsel
    · refine Or.inl ⟨n, Filter.mem_of_superset (hmemU γ a) hn, fun m hm => ?_⟩
      by_contra hmn
      have h0 := Filter.inter_mem hm (Filter.mem_of_superset (hmemU γ a) hn)
      rw [hu.2 m n hmn] at h0
      exact Filter.empty_notMem _ h0
    · exact Or.inr ⟨_, hmemU γ a, hsel⟩
  -- different branches give different ultrafilters
  have hinj : Function.Injective U := by
    intro γ γ' hUU
    by_contra hne
    have hex : {a | γ a ≠ γ' a}.Nonempty := by
      by_contra h
      exact hne (funext fun a => by
        by_contra h'
        exact h ⟨a, h'⟩)
    obtain ⟨a, ha, hmin⟩ := wellFounded_lt.has_min _ hex
    have hT : tree_I14_9 step γ '' Set.Iio a = tree_I14_9 step γ' '' Set.Iio a :=
      Set.image_congr fun b hb => tree_congr step γ γ' b fun c hc => by
        by_contra h
        exact hmin c h (lt_of_le_of_lt hc hb)
    have hd := (hnode γ a).1
    have key : ∀ b b' : Bool, b ≠ b' →
        Disjoint (step a (tree_I14_9 step γ '' Set.Iio a) b) (step a (tree_I14_9 step γ '' Set.Iio a) b') := by
      intro b b' hbb'
      cases b <;> cases b'
      · exact absurd rfl hbb'
      · exact hd
      · exact hd.symm
      · exact absurd rfl hbb'
    have h1 := hmemU γ a
    have h2 := hmemU γ' a
    rw [tree_eq] at h1 h2
    rw [← hT, ← hUU] at h2
    have h0 := Filter.inter_mem h1 h2
    rw [(key _ _ ha).inter_eq] at h0
    exact Filter.empty_notMem _ h0
  -- one ultrafilter from each isomorphism class
  set R : Set (Ultrafilter ℕ) := Set.range U with hR
  have hRcard : Cardinal.mk R = 2 ^ Cardinal.continuum.{0} := by
    rw [Cardinal.mk_range_eq U hinj, ← Cardinal.power_def, Cardinal.mk_bool,
      Cardinal.mk_ord_toType]
  let s : Setoid R :=
    ⟨fun x y => IsomorphicUltrafilters x.1 y.1, ⟨fun x => iso_refl _, iso_symm, iso_trans⟩⟩
  have hVinj : Function.Injective fun q : Quotient s => (Quotient.out q : R).1 :=
    fun q q' h => Quotient.out_injective (Subtype.ext h)
  have hQle : Cardinal.mk (Quotient s) ≤ 2 ^ Cardinal.continuum.{0} :=
    hRcard ▸ Cardinal.mk_quotient_le
  have hRle : Cardinal.mk R ≤ Cardinal.mk (Quotient s) * Cardinal.continuum.{0} := by
    refine Cardinal.mk_le_mk_mul_of_mk_preimage_le (Quotient.mk s) fun q => ?_
    have hrel : ∀ x : (Quotient.mk s ⁻¹' {q}),
        IsomorphicUltrafilters x.1.1 (Quotient.out q : R).1 := by
      intro x
      have hx : Quotient.mk s x.1 = Quotient.mk s (Quotient.out q) := by
        rw [Quotient.out_eq]
        exact x.2
      exact Quotient.exact hx
    choose f _ hf using hrel
    have hfinj : Function.Injective f := by
      intro x y hxy
      apply Subtype.ext
      apply Subtype.ext
      rw [hf x, hf y, hxy]
    refine (Cardinal.mk_le_of_injective hfinj).trans (le_of_eq ?_)
    rw [← Cardinal.power_def, Cardinal.mk_nat, Cardinal.aleph0_power_aleph0]
  have hQ : Cardinal.mk (Quotient s) = 2 ^ Cardinal.continuum.{0} := by
    refine le_antisymm hQle (not_lt.1 fun hlt => ?_)
    have h1 : Cardinal.mk (Quotient s) * Cardinal.continuum.{0} < 2 ^ Cardinal.continuum.{0} :=
      lt_of_le_of_lt (Cardinal.mul_le_max_of_aleph0_le_right Cardinal.aleph0_le_continuum)
        (max_lt hlt (Cardinal.cantor _))
    exact absurd (hRcard ▸ hRle) (not_le.2 h1)
  refine ⟨Set.range fun q : Quotient s => (Quotient.out q : R).1, ?_, ?_, ?_⟩
  · rintro _ ⟨q, rfl⟩
    obtain ⟨γ, hγ⟩ := (Quotient.out q : R).2
    show IsRamseyUltrafilter (Quotient.out q : R).1
    rw [← hγ]
    exact hRamsey γ
  · rw [Cardinal.mk_range_eq _ hVinj, hQ]
  · rintro _ ⟨q, rfl⟩ _ ⟨q', rfl⟩ hne hiso
    apply hne
    have hqq : q = q' :=
      (Quotient.out_eq q).symm.trans ((Quotient.sound hiso).trans (Quotient.out_eq q'))
    rw [hqq]

end Halbeisen

end I14_9

section RR107

/-!
## Halbeisen, Related Result 107: MA(σ-centred) and the pseudo-intersection number

This file states the claim of the Related Result that Martin's Axiom restricted to σ-centred posets holds
exactly when the pseudo-intersection number equals the continuum. The variant is the glossary predicate
`MAProp` applied to the property `IsSigmaCentred` of posets in `Type`, and the two cardinals are the
glossary definitions `pseudoIntersectionNumber` and `Cardinal.continuum`. The claim is an equivalence of
two propositions, so it is stated as a single proposition. It is not proved here: the forward direction is
the book's Theorem 14.5, and the converse is attributed in the book to Bell. The attribution is a literature
pointer and is not stated.

No degenerate-case hypothesis is needed and no hypothesis is added.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 107. Martin's Axiom for σ-centred posets holds if and only if the
pseudo-intersection number equals the continuum. -/
def RelatedResult.ma_sigma_centred_iff_pseudoIntersectionNumber_eq_continuum : Prop :=
  MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P) ↔
    pseudoIntersectionNumber = Cardinal.continuum.{0}

end Halbeisen

end RR107

section RR108

/-!
## Halbeisen, Related Result 108: MA(countable) and the covering number of the meagre ideal

This file records the claim of the Related Result that the statement MA(countable), Martin's Axiom
restricted to countable posets, is equivalent to the equality `cov(M) = 𝔠`. The claim is stated, not
proved: the book credits the equivalence to a published result and gives no proof here. The posets in
MA(countable) are the countable forcing posets, rendered by the glossary's `MAProp` with the property
`Countable P`. The covering number `cov(M)` is the glossary's `covMeagre`, the least size of a covering
family of meagre subsets of the Baire space. The Related Result's pointers to further literature on
`cov(M)` are not stated.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen, Related Result 108. The statement MA(countable), that is MA(PP) for the property of being a
countable poset, holds exactly when the covering number of the meagre ideal equals the continuum. -/
def RelatedResult.ma_countable_iff_covMeagre_eq_continuum : Prop :=
  MAProp (fun (P : Type) [Preorder P] => Countable P) ↔ covMeagre = Cardinal.continuum.{0}

end Halbeisen

end RR108

section RR109

/-!
## Halbeisen, Related Result 109: MA(σ-linked)

This file states the chain of implications among Martin's Axiom and its variants for σ-linked,
σ-centred and countable posets, as three separate propositions. Each variant MA(PP) is the glossary
predicate `MAProp` applied to a property of posets in `Type`. The book's claim that the reverse
implications fail is a consistency result that the book refers to the literature for; it is not
stated here (deferred). The statements are unproved propositions, and no proof is given.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 109. Martin's Axiom implies MA(σ-linked): every nonempty σ-linked
poset in `Type` is ccc, so MA for ccc posets yields the variant for σ-linked posets. -/
def RelatedResult.ma_implies_ma_sigma_linked : Prop :=
  MA → MAProp (fun (P : Type) [Preorder P] => IsSigmaLinked P)

/-- Halbeisen, Related Result 109. MA(σ-linked) implies MA(σ-centred): every σ-centred poset is
σ-linked, since members of a centred set are pairwise compatible. -/
def RelatedResult.ma_sigma_linked_implies_ma_sigma_centred : Prop :=
  MAProp (fun (P : Type) [Preorder P] => IsSigmaLinked P) →
    MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P)

/-- Halbeisen, Related Result 109. MA(σ-centred) implies MA(countable): every countable poset is
σ-centred, as it is the union of countably many singletons, each of which is centred. -/
def RelatedResult.ma_sigma_centred_implies_ma_countable : Prop :=
  MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P) →
    MAProp (fun (P : Type) [Preorder P] => Countable P)

end Halbeisen

end RR109

section RR110

/-!
## Halbeisen, Related Result 110: magic sets under MA(σ-centred)

This file records the two positive claims of the Related Result about magic sets of reals, which are the
glossary's `IsMagicSet`: that such a set exists under the Continuum Hypothesis, and that it exists under
MA(σ-centred). Both are cited by the book without proof, so each is stated as a `Prop`-valued definition
in the `RelatedResult` namespace and nothing here is proved. The remaining claim of the Related Result, that
there are models of ZFC without magic sets, is a consistency statement and is not stated (see the deferred
part recorded for this item). The book's displayed definition of a magic set is the glossary's `IsMagicSet`
and is not restated here.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 110. Under the Continuum Hypothesis there is a magic set of reals, that is,
a set `M ⊆ ℝ` with `IsMagicSet M`. The book cites Berarducci and Dikranjan for this. -/
def RelatedResult.magicSet_of_ch : Prop :=
  CH → ∃ M : Set ℝ, IsMagicSet M

/-- Halbeisen, Related Result 110. Martin's Axiom for σ-centred posets, `MAProp` applied to the glossary
property `IsSigmaCentred`, implies that there is a magic set of reals. The book cites Schumacher for this,
as an improvement of the Continuum Hypothesis case. -/
def RelatedResult.magicSet_of_ma_sigmaCentred : Prop :=
  MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P) → ∃ M : Set ℝ, IsMagicSet M

end Halbeisen

end RR110

section RR111

/-!
## Halbeisen, Related Result 111: Whitehead's problem

This file translates the claims of Related Result 111 of Chapter 14, which concern Whitehead's problem
and the glossary notion of a Whitehead group. A Whitehead group is an abelian group, written additively,
so the groups tested against it are abelian as well (see the glossary entry for `IsWhiteheadGroup`); a
free abelian group is one with `Module.Free ℤ G`. The book's surrounding remark that Martin's Axiom was an
early application in algebra is a historical comment and is not stated.

The two stated claims are: every countable Whitehead group is free, and, assuming Martin's Axiom and the
failure of the Continuum Hypothesis, there is a Whitehead group that is not free. Both are cited from the
literature and are not proved here. The book's further remark that freeness of an uncountable Whitehead
group is undecidable in ZFC is a statement about provability and consistency, so it is not stated.
The open-ended question of freeness for all Whitehead groups is not a claim, so it is not stated either.
-/

namespace Halbeisen

universe u

/-- Halbeisen, Related Result 111. Every countable Whitehead group is free: for an abelian group `G`
that is countable (finite or countably infinite) and is a Whitehead group, `G` is a free `ℤ`-module.
The book states this as a known fact without proof here. -/
def RelatedResult.countable_whitehead_is_free : Prop :=
  ∀ (G : Type u) [AddCommGroup G], IsWhiteheadGroup G → Countable G → Module.Free ℤ G

/-- Halbeisen, Related Result 111. Shelah's theorem: if Martin's Axiom holds and the Continuum Hypothesis
fails, then there is a Whitehead group that is not free. The book attributes this to Shelah and refers
to Fremlin for a further account; the statement is cited, not proved here. -/
def RelatedResult.shelah_nonfree_whitehead_group : Prop :=
  MA → ¬ CH → ∃ (G : Type) (_ : AddCommGroup G), IsWhiteheadGroup G ∧ ¬ Module.Free ℤ G

end Halbeisen

end RR111
