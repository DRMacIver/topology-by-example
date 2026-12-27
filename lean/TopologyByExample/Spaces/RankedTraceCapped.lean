/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceCap
public import TopologyByExample.Spaces.RankedTraceGradedSamples

/-!
# A Lindelöf trace with a non-Lindelöf subspace

Ordinary open patches cover the greatest grade. The closed remainder in Cantor space
is countable by the Bernstein condition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

namespace Graded

theorem capped_cover : LindelofSpace (Graded cap) := by
  classical
  refine ⟨isLindelof_iff_countable_subcover.mpr fun {ι} W hw h ↦ ?_⟩
  choose i hi using fun x : Branch ↦ mem_iUnion.mp (h (mem_univ ((forget cap).symm x)))
  have patch (x : (sparseᶜ : Set Branch)) : ∃ U : Set Branch,
      IsOpen U ∧ x.val ∈ U ∧ ∀ y ∈ U, (forget cap).symm y ∈ W (i x.val) := by
    obtain ⟨U, hu, hx, hs⟩ := open_iff.mp (hw _) _ (hi x.val)
    refine ⟨U, hu, hx, fun y hy ↦ hs _ hy ?_⟩
    change cap y ≤ cap x.val
    rw [cap_top x.property]
    exact le_top
  choose U hu hx hs using patch
  obtain ⟨T, ht, hT⟩ := eq_open_union_countable U hu
  have hc : (⋃ x, U x)ᶜ.Countable := by
    refine sparse_closed (isOpen_iUnion hu).isClosed_compl fun x hn ↦ ?_
    by_contra h
    exact hn (mem_iUnion.mpr ⟨⟨x, h⟩, hx ⟨x, h⟩⟩)
  let j (x : (sparseᶜ : Set Branch)) := i x.val
  refine ⟨j '' T ∪ i '' (⋃ x, U x)ᶜ, (ht.image _).union (hc.image _), fun x _ ↦ ?_⟩
  by_cases h : x.val ∈ ⋃ z, U z
  · rw [← hT] at h
    obtain ⟨z, hz, h⟩ := mem_iUnion₂.mp h
    exact mem_iUnion₂.mpr ⟨j z, .inl (mem_image_of_mem _ hz), hs z x.val h⟩
  exact mem_iUnion₂.mpr ⟨i x.val, .inr (mem_image_of_mem _ h), hi x.val⟩

theorem capped_no_hl : ¬ HereditarilyLindelofSpace (Graded cap) := by
  intro h
  let p (i : OmegaOne) := (forget cap).symm (mark i).val
  let V (i : OmegaOne) := {x : Graded cap | cap x.val ≤ i}
  have hm (i j : OmegaOne) : p i ∈ V j ↔ i ≤ j := by
    change cap (mark i).val ≤ (j : WithTop OmegaOne) ↔ _
    rw [cap_hit, WithTop.coe_le_coe]
  have hs : range p ⊆ ⋃ i, V i := by
    rintro _ ⟨i, rfl⟩
    exact mem_iUnion.mpr ⟨i, (hm i i).mpr le_rfl⟩
  obtain ⟨T, ht, hT⟩ := (HereditarilyLindelofSpace.isLindelof (range p)).elim_countable_subcover
    V (fun _ ↦ initial _) hs
  obtain ⟨u, hu⟩ := OmegaOne.bddAbove_of_countable ht
  obtain ⟨i, hi⟩ := exists_gt u
  obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp (hT (mem_range_self i))
  exact hi.not_ge (((hm i j).mp h).trans (hu hj))

theorem capped_hs : HereditarilySeparableSpace (Graded cap) := hs cap

end Graded

end TopologyByExample.RankedTrace
