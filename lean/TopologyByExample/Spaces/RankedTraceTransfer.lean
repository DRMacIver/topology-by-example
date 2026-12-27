/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceDefect
public import TopologyByExample.Spaces.RankedTraceInterpolation

/-!
# Placing a missing limit inside a given dense subspace

Analytic interpolation lets us hit a dense set with countable samples on many translates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

theorem move_sample {S U T : Set ℝ} {t : ℝ} (hs : U ⊆ closure S)
    (hu : IsOpen U) (hn : U.Nonempty) (hc : T.Countable) :
    ∃ g : Motion, g.val t ∈ U ∧ ∀ z ∈ insert t T, g.val z ∈ U → g.val z ∈ S := by
  classical
  let Q := denseSeq ℝ
  let L (n : ℕ) := Motion.shift (Q n - t)
  have hl (n : ℕ) : (L n).val t = Q n := sub_add_cancel _ _
  let D := ⋃ n, (L n).val '' insert t T
  have hd : Dense D := (denseRange_denseSeq ℝ).mono (range_subset_iff.mpr fun n ↦
    mem_iUnion.mpr ⟨n, t, mem_insert _ _, hl n⟩)
  have hp : Dense (S ∪ Uᶜ) := by
    intro y
    by_cases h : y ∈ U
    · exact closure_mono subset_union_left (hs h)
    exact subset_closure (.inr h)
  obtain ⟨E, he, ht, hde⟩ := hp.exists_countable_dense_subset
  obtain ⟨g, hg⟩ := interpolation
    (countable_iUnion fun n ↦ (hc.insert t).image (L n).val) hd ht hde
  obtain ⟨_, hu', n, rfl⟩ := (denseRange_denseSeq ℝ).inter_open_nonempty _
    (hu.preimage g.val.continuous) (hn.preimage g.val.surjective)
  refine ⟨(L n).thenMove g, ?_, fun z hz h ↦ ?_⟩
  · change g.val ((L n).val t) ∈ U
    rw [hl]
    exact hu'
  have hmem : g.val ((L n).val z) ∈ E :=
    hg ▸ mem_image_of_mem _ (show (L n).val z ∈ D from
      mem_iUnion.mpr ⟨n, mem_image_of_mem _ hz⟩)
  exact (he hmem).resolve_right (fun h' ↦ h' h)

end TopologyByExample.RankedTrace
