/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTracePairs
public import TopologyByExample.Spaces.RankedTraceCompact

/-!
# Detecting a missing limit inside a trace

For a noncompact trace choose one closed set with a new limit in its ordinary image.
If a patch misses that set at that limit, the patch must use that particular motion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

theorem defect (hr : Continuous r) (hn : ¬CompactSpace X) :
    ∃ F : Set X, IsClosed F ∧ ∃ t ∈ closure (place r Motion.unit '' F),
      t ∉ place r Motion.unit '' F := by
  by_contra! h
  have hc : IsClosedMap (place r Motion.unit) :=
    fun F hf ↦ isClosed_of_closure_subset (fun t ht ↦ h F hf t ht)
  have he := IsClosedEmbedding.of_continuous_injective_isClosedMap
    (show Continuous (place r Motion.unit) from code_continuous.comp hr)
    (place_injective r Motion.unit) hc
  apply hn
  rw [← isCompact_univ_iff, he.isEmbedding.isCompact_iff, image_univ, place_range]
  exact Motion.unit.compact

omit [TopologicalSpace X] in
theorem detected {F : Set X} {t : ℝ} (ht : t ∈ closure (place r Motion.unit '' F))
    (hn : t ∉ place r Motion.unit '' F) (g : Motion) {U : Set ℝ}
    (hu : IsOpen U) (hx : g.val t ∈ U) {G : Set Motion} (hg : G.Finite)
    (hs : U ∩ (place r g '' F) ⊆ ⋃ k ∈ G, k.copy) : g ∈ G := by
  by_contra h
  let R := U ∩ (place r g '' F)
  have hf : R.Finite := by
    refine (hg.biUnion fun k hk ↦ Motion.intersection
      (show g ≠ k by rintro rfl; contradiction)).subset ?_
    rintro y hy
    obtain ⟨k, hk, hyk⟩ := mem_iUnion₂.mp (hs hy)
    exact mem_iUnion₂.mpr ⟨k, hk, (place_range r g).le (image_subset_range _ _ hy.2), hyk⟩
  have hm : g.val t ∈ closure R := by
    refine mem_closure_iff.mpr fun V hv htv ↦ ?_
    obtain ⟨_, hy, y, hyf, rfl⟩ := mem_closure_iff.mp ht _
      ((hv.inter hu).preimage g.val.continuous) ⟨htv, hx⟩
    exact ⟨_, hy.1, hy.2, y, hyf, rfl⟩
  obtain ⟨y, hy, he⟩ := (hf.isClosed.closure_subset hm).2
  exact hn ⟨y, hy, g.val.injective he⟩

end TopologyByExample.RankedTrace
