/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceSamples

/-!
# Hereditary separability from the original trace

Use an ordinary dense set and the countably many supplementary samples.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

theorem hs [HereditarilySeparableSpace X] (hr : Continuous r) :
    HereditarilySeparableSpace (Space r) := by
  classical
  refine hereditarilySeparableSpace_of_forall_subset_closure fun A ↦ ?_
  obtain ⟨D, hc, hd, ht⟩ := exists_countable_dense_subset (out '' A)
  choose T hT htc hs using sample hr A
  refine ⟨out ⁻¹' D ∪ ⋃ B ∈ countableBasis ℝ, T B,
    union_subset ((preimage_mono hd).trans (preimage_image_eq _ out.injective).le)
      (iUnion₂_subset fun B _ ↦ hT B),
    (hc.preimage out.injective).union ((countable_countableBasis ℝ).biUnion fun B _ ↦ htc B),
    fun x hx ↦ ?_⟩
  rw [mem_closure_iff]
  intro W hw hxw
  obtain ⟨U, hu, hx', E, he, -, hw'⟩ := open_iff.mp hw x hxw
  obtain ⟨B, hb, hbx, hbu⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open hx' hu
  by_cases h : (W ∩ out ⁻¹' D).Nonempty
  · exact h.mono (inter_subset_inter_right _ subset_union_left)
  obtain ⟨G, hg, heg⟩ := he.cover
  have hcl : IsClosed (⋃ g ∈ G, g.copy) := hg.isClosed_biUnion fun g _ ↦ g.compact.isClosed
  have hsub : out '' A ∩ B ⊆ ⋃ g ∈ G, g.copy := by
    intro y hy
    by_contra hn
    obtain ⟨z, ⟨hz, hz'⟩, hd⟩ := mem_closure_iff.mp (ht hy.1) _
      (((isBasis_countableBasis ℝ).isOpen hb).sdiff hcl) ⟨hy.2, hn⟩
    exact h ⟨out.symm z, hw' (a := out.symm z) ⟨hbu hz, mt (@heg z) hz'⟩, hd⟩
  apply mem_closure_iff.mp _ W hw hxw
  exact closure_mono ((subset_biUnion_of_mem hb).trans subset_union_right)
    (hs B G hg hsub ⟨hx, hbx⟩)

end TopologyByExample.RankedTrace
