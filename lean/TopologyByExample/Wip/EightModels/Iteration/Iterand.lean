/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer015

/-!
# Iterands with guides, and coherent families of patterns

An iterand over a forcing poset `Q` is described by its *entries* and by the relation
"`p` forces that the entry `e'` is stronger than the entry `e`". An entry is a pair consisting of a
*guide*, which is an element of the ground model, and a second component, which in applications is
a name for a condition with this guide. Two entries with the same guide have a common refinement
with that guide, entries with one guide can be mixed over antichains, and for every guide and every
set of pairs of conditions and entries some entry with this guide is decided densely.

A *pattern* is a function on a countable set of stages which selects guides. We fix a family of
patterns such that any two of them differ at only finitely many common stages.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EightModels

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The entries `Ent` of an iterand over `Q`, with their order: `Rel p e' e` says that `p` forces
that `e'` is stronger than `e`. -/
structure EntryOrder (Q : ForcingPoset M) (Ent : ZFSet.{u} → Prop)
    (Rel : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  refl : ∀ p ∈ Q.P, ∀ e, Ent e → Rel p e e
  trans : ∀ p ∈ Q.P, ∀ e₁ e₂ e₃, Rel p e₁ e₂ → Rel p e₂ e₃ → Rel p e₁ e₃
  mono : ∀ p q e' e, Q.Le q p → Rel p e' e → Rel q e' e

/-- An iterand over `Q` whose entries carry guides. -/
structure IsIterand (Q : ForcingPoset M) (Ent : ZFSet.{u} → Prop)
    (Rel : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop extends EntryOrder Q Ent Rel where
  /-- An entry consists of a guide and a second component. -/
  entry : ∀ e, Ent e → ∃ g x, e = ZFSet.pair g x
  /-- Entries with the same guide have a common refinement with this guide. -/
  inter : ∀ g x y, Ent (ZFSet.pair g x) → Ent (ZFSet.pair g y) → ∃ z, Ent (ZFSet.pair g z) ∧
    ∀ p ∈ Q.P, Rel p (ZFSet.pair g z) (ZFSet.pair g x) ∧ Rel p (ZFSet.pair g z) (ZFSet.pair g y)
  /-- Entries with one guide can be mixed over a nonempty antichain. -/
  mix : ∀ g, ∀ A ∈ M, A.Nonempty → Q.IsAntichain A → ∀ f ∈ M, IsFunction f → dom f = A →
    (∀ a x, ZFSet.pair a x ∈ f → ∃ y, x = ZFSet.pair g y ∧ Ent x) → ∃ x, Ent (ZFSet.pair g x) ∧
      ∀ a y, ZFSet.pair a y ∈ f → Rel a (ZFSet.pair g x) y ∧ Rel a y (ZFSet.pair g x)
  /-- **Pure decision.** For every guide `g` and every set `U` of pairs of conditions and entries,
  there is an entry with the guide `g` such that densely many conditions either make `U` predense
  below it or make it incompatible with all elements of `U`. -/
  pure : ∀ g, (∃ x, Ent (ZFSet.pair g x)) → ∀ U ∈ M, ∃ x, Ent (ZFSet.pair g x) ∧
    ∀ p ∈ Q.P, ∃ q, Q.Le q p ∧
      ((∀ q' e', Q.Le q' q → Ent e' → Rel q' e' (ZFSet.pair g x) → ∃ q'' e'' r e, Q.Le q'' q' ∧
          Ent e'' ∧ Rel q'' e'' e' ∧ ZFSet.pair r e ∈ U ∧ Q.Le q'' r ∧ Rel q'' e'' e) ∨
        ∀ q' e' r e, Q.Le q' q → Ent e' → Rel q' e' (ZFSet.pair g x) → ZFSet.pair r e ∈ U →
          Q.Le q' r → ¬ Rel q' e' e)

/-- A coherent family `T` of functions on countable subsets of `S`. -/
structure IsPatternsIn (M : Set ZFSet.{u}) [TransitiveModel M] (S T : ZFSet.{u}) : Prop where
  mem : T ∈ M
  isFunction : ∀ t ∈ T, IsFunction t
  dom_subset : ∀ t ∈ T, dom t ⊆ S
  countable : ∀ t ∈ T, IsCountableIn M (dom t)
  nonempty : T.Nonempty
  /-- Restrictions of patterns are patterns. -/
  subset : ∀ t ∈ T, ∀ s ∈ M, s ⊆ t → s ∈ T
  /-- Patterns which agree at their common stages have a common extension. -/
  union : ∀ s ∈ T, ∀ t ∈ T, IsFunction (s ∪ t) → s ∪ t ∈ T
  /-- Every pattern extends over every countable set. -/
  cover : ∀ t ∈ T, ∀ C ∈ M, C ⊆ S → IsCountableIn M C → ∃ s ∈ T, t ⊆ s ∧ C ⊆ dom s
  /-- Two patterns differ at only finitely many common stages. -/
  coherent : ∀ s ∈ T, ∀ t ∈ T,
    {ξ | ∃ x y, ZFSet.pair ξ x ∈ s ∧ ZFSet.pair ξ y ∈ t ∧ x ≠ y}.Finite

end TopologyByExample.Forcing.EightModels

end
