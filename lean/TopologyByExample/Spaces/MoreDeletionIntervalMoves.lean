/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MoreDeletionMobile
public import TopologyByExample.Spaces.DeletionMetric
import TopologyByExample.Theorems.HomeomorphismGroupExamples

/-!
# Inversion on the interval with countable deletions

The ordinary open interval has homeomorphisms moving any point
slightly and fixing a prescribed finite set of other points. They
restrict from homeomorphisms of the line supported inside the interval.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

open scoped unitInterval

private theorem interval_mobile : Mobile (Subtype.val ⁻¹' Ioo (0 : ℝ) 1 : Set I) := by
  intro p hp F hf hnp
  have hx : p.val ∈ Ioo (0 : ℝ) 1 \ Subtype.val '' F :=
    ⟨hp, fun ⟨x, hx, he⟩ ↦ hnp (Subtype.ext he ▸ hx)⟩
  obtain ⟨U, hu, hm, hs, hh⟩ := HomeoGroups.real_slh.out p.val _
    (isOpen_Ioo.sdiff (hf.image Subtype.val).isClosed) hx
  refine ⟨Subtype.val ⁻¹' U, hu.preimage continuous_subtypeVal, hm, fun q hq ↦ ?_⟩
  obtain ⟨g, hg, h⟩ := hh p.val hm q.val hq
  have hgi (x) (hx : x ∈ U) : g x ∈ U := by
    by_contra he
    exact he ((g.injective (h _ he)).symm ▸ hx)
  have hpre (x) (hx : x ∈ U) : g.symm x ∈ U := by
    by_contra he
    exact he (((h _ he).symm.trans (g.apply_symm_apply _)).symm ▸ hx)
  have he (x : ℝ) : x ∈ I ↔ g x ∈ I := by
    by_cases hx : x ∈ U
    · exact iff_of_true (Ioo_subset_Icc_self (hs hx).1)
        (Ioo_subset_Icc_self (hs (hgi _ hx)).1)
    rw [h x hx]
  refine ⟨g.subtype he, Subtype.ext hg, (hs (hpre _ hm)).1, ?_⟩
  exact fun z hz ↦ Subtype.ext (h _ fun hh ↦ (hs hh).2 (mem_image_of_mem _ hz))

/-- The compact-open homeomorphism group of the refined interval
does not have continuous inversion. -/
theorem interval_not_compact_open : ¬ CompactOpenHomeoGroup (CountableDeletion I) := by
  apply not_compact_open (uncountable_open interval_crowded)
    (isOpen_Ioo.preimage continuous_subtypeVal) _ interval_mobile
  exact ⟨⟨1 / 2, by norm_num, by norm_num⟩, by
    change (1 / 2 : ℝ) ∈ Ioo (0 : ℝ) 1
    exact ⟨by norm_num, by norm_num⟩⟩

end TopologyByExample.CountableDeletion
