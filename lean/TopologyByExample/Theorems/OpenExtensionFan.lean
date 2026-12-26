/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Theorems.CpFan
import Mathlib.Tactic.TypeStar

/-!
# Countable fan tightness in open extensions

The old points have an open neighbourhood in the original space. At the
new point a singleton from each set suffices for either selection rule.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.OpenExtension

/-- An open extension preserves and reflects both forms of countable fan tightness. -/
theorem fanTightness_iff {X : Type*} [TopologicalSpace X] {r : CoverGames.Size} :
    FanTightness r (OpenExtension X) ↔ FanTightness r X := by
  refine ⟨FanTightness.of_isEmbedding isEmbedding_some, fun h ↦ ⟨?_⟩⟩
  intro z S hs
  cases z with
  | coe x =>
    have hp (n) : x ∈ closure (some ⁻¹' S n) :=
      isOpenMap_some.preimage_closure_subset_closure_preimage (hs n)
    obtain ⟨B, hb, hr, hx⟩ := h.out x _ hp
    refine ⟨fun n ↦ some '' B n, fun n ↦ image_subset_iff.mpr (hb n),
      fun n ↦ CoverGames.Size.allows_image (hr n) some, ?_⟩
    rw [← image_iUnion]
    exact image_closure_subset_closure_image continuous_some (mem_image_of_mem some hx)
  | point =>
    choose a ha using fun n ↦ (nonempty_of_mem (hs n)).of_closure
    exact ⟨fun n ↦ {a n}, fun n ↦ singleton_subset_iff.mpr (ha n),
      fun n ↦ CoverGames.Size.allows_singleton _ _, point_mem_closure
        ⟨a 0, mem_iUnion.mpr ⟨0, rfl⟩⟩⟩

end TopologyByExample.OpenExtension
