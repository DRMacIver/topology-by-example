/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpFan

/-!
# Fan tightness on closures of countable sets

Countable tightness reduces simultaneous selection to a single countable
union of witnesses. Both fan tightness properties can then be tested
on closed separable subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Alpha.CompactProducts

variable {X : Type*} [TopologicalSpace X] [CountablyTightSpace X]

/-- Countable tightness lets us test either form of fan tightness on
closures of countable subsets. -/
theorem fan_of_countable_closures {r : CoverGames.Size}
    (h : ∀ D : Set X, D.Countable → FanTightness r (closure D)) :
    FanTightness r X := by
  constructor
  intro x A ha
  choose B hb hc hB using fun n ↦ CountablyTightSpace.out (A n) x (ha n)
  let K := closure (⋃ n, B n)
  have hx : x ∈ K := closure_mono (subset_iUnion B 0) (hB 0)
  let C (n : ℕ) := (Subtype.val : K → X) ⁻¹' B n
  have hC (n : ℕ) : (⟨x, hx⟩ : K) ∈ closure (C n) := by
    rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image, mem_preimage]
    refine closure_mono ?_ (hB n)
    exact fun b h ↦ ⟨⟨b, subset_closure (mem_iUnion.mpr ⟨n, h⟩)⟩, h, rfl⟩
  obtain ⟨E, he, hr, hy⟩ := (h _ (countable_iUnion hc)).out _ _ hC
  refine ⟨fun n ↦ Subtype.val '' E n, fun n ↦ image_subset_iff.mpr
    ((he n).trans (preimage_mono (hb n))),
    fun n ↦ CoverGames.Size.allows_image (hr n) _, ?_⟩
  rw [← image_iUnion]
  exact mem_closure_image continuous_subtypeVal.continuousAt hy

end TopologyByExample.Alpha.CompactProducts
