/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 14.1: a non-ccc poset with no generic filter for an open dense family

The item gives a poset that is not ccc together with a family of ℵ₁ open dense subsets such that no filter
on the poset is generic for the family. The witness is the glossary poset `Fn(ω, ω₁)` of finite partial
functions from `ℕ` into `ω₁`, ordered by extension, and the family consists of the sets of functions whose
range contains a given ordinal below `ω₁` together with the sets of functions whose domain contains a given
natural number. The claims are stated about this named poset and family, and the existential claim is
derived from them. The carrier of `ω₁` is taken as a type through `Ordinal.ToType`, so the poset lies in
`Type` as the chapter requires.

Convention: the no-generic-filter claim carries the open-and-dense condition on the family as an explicit
hypothesis, as the glossary's dropped-conditions record requires. The book's proof is not formalized here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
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

/-- Halbeisen 14.1. The set `fnZeroAntichain` is a forcing antichain of `Fn(ω, ω₁)`: any two of its
distinct members are incompatible. -/
theorem fnZeroAntichain_isForcingAntichain :
    Halbeisen.IsForcingAntichain (· ≤ ·) fnZeroAntichain := by
  sorry

/-- Halbeisen 14.1. The forcing antichain `fnZeroAntichain` of `Fn(ω, ω₁)` is uncountable. -/
theorem fnZeroAntichain_not_countable : ¬ fnZeroAntichain.Countable := by
  sorry

/-- Halbeisen 14.1. The poset `Fn(ω, ω₁)` is not ccc, witnessed by the uncountable forcing antichain
`fnZeroAntichain`. -/
theorem fn_not_ccc : ¬ CCC (FnPoset ℕ omegaOne.ToType) :=
  fun h => fnZeroAntichain_not_countable (h _ fnZeroAntichain_isForcingAntichain)

/-- Halbeisen 14.1. Every member of the family `𝒟` is open and dense in `Fn(ω, ω₁)`. -/
theorem fnDenseFamily_open_dense : ∀ d ∈ fnDenseFamily, IsUpperSet d ∧ IsCofinal d := by
  sorry

/-- Halbeisen 14.1. The family `𝒟` has cardinality `ℵ₁`. -/
theorem fnDenseFamily_card : Cardinal.mk fnDenseFamily = Cardinal.aleph 1 := by
  sorry

/-- Halbeisen 14.1. Under the restored hypothesis that the members of the family are open and dense,
no filter on `Fn(ω, ω₁)` is generic for the family. -/
theorem fnDenseFamily_no_generic_filter
    (hD : ∀ d ∈ fnDenseFamily, IsUpperSet d ∧ IsCofinal d) :
    ∀ G : Set (FnPoset ℕ omegaOne.ToType), ¬ IsGenericFilter fnDenseFamily G := by
  sorry

/-- Halbeisen 14.1. There is a poset that is not ccc, together with a family of `ℵ₁` open dense subsets
of it, such that no filter on the poset is generic for the family. -/
theorem exists_nonccc_poset_open_dense_family_no_generic_filter :
    ∃ (P : Type) (_ : Preorder P) (D : Set (Set P)), ¬ CCC P ∧
      (∀ d ∈ D, IsUpperSet d ∧ IsCofinal d) ∧ Cardinal.mk D = Cardinal.aleph 1 ∧
      ∀ G : Set P, ¬ IsGenericFilter D G := by
  sorry

end Halbeisen
