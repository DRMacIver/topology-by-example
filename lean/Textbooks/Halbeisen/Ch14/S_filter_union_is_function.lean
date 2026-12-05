/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen 14.S.filter_union_is_function: the union of a poset filter of finite partial functions

An example in the chapter's discussion of forcing posets, for the poset `Fn(I, J)` of finite partial
functions ordered by extension. Take a poset filter `F` on `Fn(I, J)`, in the sense of the glossary
(a nonempty set that is directed upwards and downwards closed). The union of the members of `F`, read
as a set of pairs `(i, j)` where some member takes the value `j` at `i`, is then the graph of a function
from some subset `X` of `I` into `J`. The subset `X` is not specified and may be infinite.

The union is written as the local definition `fnUnionGraph`. The statement is an existence claim about
`X` and the function, and it states exactly that the union is the graph of a function on `X`. Every
claim of the item is in scope. Nothing is deferred. The poset filter is the glossary's `IsPosetFilter`,
which follows the chapter's reversed order.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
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
