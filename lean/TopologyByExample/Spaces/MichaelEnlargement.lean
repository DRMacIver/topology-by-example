/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelConcentration
import Mathlib.Logic.Function.Basic

/-!
# Adding countably many points to a generic set

The tail condition permits arbitrary changes at countably many indices.
Re-enumerating the values at such indices suffices to include any given
countable set of points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MichaelModification

open LuzinPair

variable {X : Type} [TopologicalSpace X] {L E : Set X}

/-- Replacing the values on a bounded set of indices preserves genericity. -/
theorem tail_of_agree {x y : OmegaOne → X} (hx : TailGeneric x) (b : OmegaOne)
    (he : ∀ i ≥ b, y i = x i) : TailGeneric y := by
  intro n U hu
  obtain ⟨a, ha⟩ := hx n U hu
  refine ⟨max a b, fun t ht h ↦ ?_⟩
  have hy : y ∘ t = x ∘ t := funext fun i ↦ he _ ((le_max_right a b).trans (h i))
  rw [hy]
  exact ha t ht fun i ↦ (le_max_left a b).trans (h i)

/-- Countably many additional points leave the genericity condition intact. -/
theorem Generic.union_countable (hl : Generic L) (hc : E.Countable) :
    Generic (L ∪ E) := by
  classical
  obtain ⟨x, hx, rfl⟩ := hl
  let e := Infinite.natEmbedding OmegaOne
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (countable_range e)
  obtain ⟨b, hb⟩ := exists_gt a
  let S := range (x ∘ e) ∪ E
  have hs : S.Countable := (countable_range _).union hc
  have : Nonempty S := ⟨⟨x (e 0), .inl (mem_range_self 0)⟩⟩
  have : Countable S := hs.to_subtype
  obtain ⟨g, hg⟩ := exists_surjective_nat S
  let f := fun n ↦ (g n).val
  let y := Function.extend e f x
  have he (n) : y (e n) = f n := e.injective.extend_apply f x n
  have ho (i) (hi : i ∉ range e) : y i = x i := extend_apply' _ _ _ hi
  have hsub : S ⊆ range y := by
    intro p hp
    obtain ⟨n, hn⟩ := hg ⟨p, hp⟩
    exact ⟨e n, (he n).trans (congrArg Subtype.val hn)⟩
  refine ⟨y, tail_of_agree hx b (fun i hi ↦ ho _ fun h ↦ hb.not_ge (hi.trans (ha h))), ?_⟩
  apply Subset.antisymm
  · rintro _ ⟨i, rfl⟩
    by_cases h : i ∈ range e
    · obtain ⟨n, rfl⟩ := h
      rw [he]
      exact union_subset_union_left _ (range_comp_subset_range e x) (g n).property
    exact .inl ⟨i, (ho i h).symm⟩
  rintro p (⟨i, rfl⟩ | h)
  · by_cases hi : i ∈ range e
    · obtain ⟨n, rfl⟩ := hi
      exact hsub (.inl (mem_range_self n))
    exact ⟨i, ho _ hi⟩
  exact hsub (.inr h)

/-- Adjoining a countable set to a Luzin set preserves the Luzin property. -/
theorem luzin_union (hl : IsLuzinSet L) (he : E.Countable) : IsLuzinSet (L ∪ E) := by
  refine ⟨fun h ↦ hl.not_countable (h.mono subset_union_left), fun M hm ↦ ?_⟩
  rw [union_inter_distrib_right]
  exact (hl.countable_inter _ hm).union (he.mono inter_subset_left)

end TopologyByExample.MichaelModification
