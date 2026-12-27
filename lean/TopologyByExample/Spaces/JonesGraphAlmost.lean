/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RadialMore

/-!
# Closed disjoint families with countable complement

Completing a countable disjoint family of closed sets by singleton
classes shows that one member already covers the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open RadialMore

variable {X I : Type} [TopologicalSpace X] [SigmaConnected X] [Countable I]

theorem closed_cover [Nonempty X] (F : I → Set X) (hc : ∀ i, IsClosed (F i))
    (hd : ∀ i j, ∀ x ∈ F i, x ∈ F j → i = j) (hu : ∀ x, ∃ i, x ∈ F i) :
    ∃ i, F i = univ := by
  let J := {i // (F i).Nonempty}
  have hs : Subsingleton J := by
    by_contra hn
    have : Nontrivial J := not_subsingleton_iff_nontrivial.mp hn
    refine partition (fun j : J ↦ F j.val) (fun _ ↦ hc _) ?_ ?_ (fun j ↦ j.property)
      (inferInstance : SigmaConnected X)
    · intro i j hij
      exact disjoint_left.mpr fun x hx hy ↦ hij (Subtype.ext (hd _ _ x hx hy))
    intro x
    obtain ⟨i, hi⟩ := hu x
    exact ⟨⟨i, x, hi⟩, hi⟩
  obtain ⟨a⟩ := ‹Nonempty X›
  obtain ⟨i, hi⟩ := hu a
  refine ⟨i, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨j, hj⟩ := hu x
  have he : i = j := congrArg Subtype.val
    (hs.elim (⟨i, a, hi⟩ : J) (⟨j, x, hj⟩ : J))
  exact he.symm ▸ hj

theorem almost_cover [Uncountable X] [T1Space X] (F : I → Set X)
    (hc : ∀ i, IsClosed (F i)) (hd : ∀ i j, ∀ x ∈ F i, x ∈ F j → i = j)
    (hu : (⋃ i, F i)ᶜ.Countable) : ∃ i, F i = univ := by
  let T := (⋃ i, F i)ᶜ
  have : Countable T := hu.to_subtype
  let H : I ⊕ T → Set X := Sum.elim F (fun t ↦ {t.val})
  have ht (i) (x : T) : x.val ∉ F i := fun h ↦ x.property (mem_iUnion.mpr ⟨i, h⟩)
  have hs : ∀ i j, ∀ x ∈ H i, x ∈ H j → i = j := by
    rintro (i | s) (j | t) x hx hy
    · exact congrArg Sum.inl (hd i j x hx hy)
    · exact (ht i t ((show x = t.val from hy) ▸ hx)).elim
    · exact (ht j s ((show x = s.val from hx) ▸ hy)).elim
    exact congrArg Sum.inr (Subtype.ext ((show x = s.val from hx).symm.trans hy))
  have he (x) : ∃ i, x ∈ H i := by
    by_cases hx : x ∈ ⋃ i, F i
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      exact ⟨Sum.inl i, hi⟩
    exact ⟨Sum.inr ⟨x, hx⟩, rfl⟩
  obtain ⟨i, hi⟩ := closed_cover H
    (by
      rintro (i | t)
      · exact hc i
      · exact isClosed_singleton) hs he
  cases i with
  | inl i => exact ⟨i, hi⟩
  | inr t =>
    obtain ⟨x, hx⟩ := exists_ne t.val
    exact (hx (show x ∈ H (.inr t) from hi.symm ▸ mem_univ x)).elim

end TopologyByExample.JonesGraph
