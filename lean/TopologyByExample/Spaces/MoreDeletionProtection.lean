/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionBasics
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Protecting finite sets in refined ω-covers

Suppose an original space is ω-Lindelöf. For every fixed finite A
there is a countable family of refined cover members containing A
that swallows every finite set outside a countable set of exceptions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

open CoverGames

variable {X : Type} [TopologicalSpace X] {U : Set (Set (CountableDeletion X))}

/-- Protect a finite set A and cover a second finite set by an original
open set, losing at most countably many points in the refinement. -/
theorem protect_finite (hu : Legal .omega U) {A : Set (CountableDeletion X)}
    (ha : A.Finite) {B : Set X} (hb : B.Finite) :
    ∃ V : Set X, IsOpen V ∧ B ⊆ V ∧
      ∃ u ∈ U, A ⊆ u ∧ (out ⁻¹' V \ u).Countable := by
  obtain ⟨u, hm, hs⟩ := hu.2.2.2 (A ∪ mk '' B) (ha.union (hb.image _))
  choose V hv hx hc using fun x : B ↦ near_open (hu.2.1 u hm)
    (hs (Or.inr (mem_image_of_mem mk x.property)))
  have : Finite B := hb.to_subtype
  refine ⟨⋃ x, V x, isOpen_iUnion hv, fun x hx' ↦
    mem_iUnion.mpr ⟨⟨x, hx'⟩, hx _⟩, u, hm, subset_union_left.trans hs, ?_⟩
  apply (countable_iUnion hc).mono
  intro y hy
  obtain ⟨x, h⟩ := mem_iUnion.mp hy.1
  exact mem_iUnion.mpr ⟨x, h, hy.2⟩

/-- In the ω-Lindelöf property the exclusion of the whole space from
the cover is optional. -/
private theorem thin [h : CountableSubcover .omega X] {V : Set (Set X)}
    (ho : ∀ v ∈ V, IsOpen v) (hv : Covers .omega V) :
    ∃ T ⊆ V, T.Countable ∧ Covers .omega T := by
  by_cases he : univ ∈ V
  · exact ⟨{univ}, singleton_subset_iff.mpr he, countable_singleton _,
      fun _ _ ↦ ⟨univ, rfl, subset_univ _⟩⟩
  obtain ⟨v, hm, _⟩ := hv ∅ finite_empty
  exact h.out _ ⟨⟨v, hm⟩, ho, fun _ ↦ he, hv⟩

/-- Countably many choices cover all finite sets avoiding a common
countable exceptional set, while also covering A. -/
theorem protect_countable [CountableSubcover .omega X] (hu : Legal .omega U)
    {A : Set (CountableDeletion X)} (ha : A.Finite) :
    ∃ (W : Set (Set (CountableDeletion X))) (C : Set (CountableDeletion X)),
      W ⊆ U ∧ W.Countable ∧ C.Countable ∧
      ∀ B : Set (CountableDeletion X), B.Finite → ∃ u ∈ W, A ∪ (B \ C) ⊆ u := by
  let V := {v : Set X | IsOpen v ∧ ∃ u ∈ U, A ⊆ u ∧ (out ⁻¹' v \ u).Countable}
  have h : Covers .omega V := by
    intro B hb
    obtain ⟨v, ho, hs, hm⟩ := protect_finite hu ha (show B.Finite from hb)
    exact ⟨v, ⟨ho, hm⟩, hs⟩
  obtain ⟨T, ht, hc, he⟩ := thin (fun v (hv : v ∈ V) ↦ hv.1) h
  choose u hm hs hd using fun t : T ↦ (ht t.property).2
  have : Countable T := hc.to_subtype
  let C := ⋃ t : T, out ⁻¹' t.val \ u t
  refine ⟨range u, C, range_subset_iff.mpr hm, countable_range _, countable_iUnion hd, ?_⟩
  intro B hb
  obtain ⟨t, hT, hb'⟩ := he _ (hb.image out)
  refine ⟨_, mem_range_self (f := u) ⟨t, hT⟩, union_subset (hs _) ?_⟩
  intro x hx
  by_contra hn
  exact hx.2 (mem_iUnion.mpr ⟨⟨t, hT⟩, hb' (mem_image_of_mem out hx.1), hn⟩)

end TopologyByExample.CountableDeletion
