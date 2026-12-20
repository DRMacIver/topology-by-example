/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpFan
public import TopologyByExample.Theorems.LeafBundle031
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Fan tightness under maps and constructions

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

open CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace FanTightness

variable {r : Size}

private theorem at_image {f : X → Y} (ho : IsOpenMap f) (hc : Continuous f)
    (h : FanTightness r X) (x : X) (S : ℕ → Set Y) (hs : ∀ n, f x ∈ closure (S n)) :
    ∃ B : ℕ → Set Y, (∀ n, B n ⊆ S n) ∧ (∀ n, r.allows (B n)) ∧
      f x ∈ closure (⋃ n, B n) := by
  have hp (n : ℕ) : x ∈ closure (f ⁻¹' S n) :=
    ho.preimage_closure_subset_closure_preimage (hs n)
  obtain ⟨B, hb, hr, hx⟩ := h.out x _ hp
  refine ⟨fun n ↦ f '' B n, fun n ↦ image_subset_iff.mpr (hb n),
    fun n ↦ Size.allows_image (hr n) f, ?_⟩
  rw [← image_iUnion]
  exact image_closure_subset_closure_image hc (mem_image_of_mem f hx)

/-- Countable fan tightness passes to continuous open images. -/
theorem of_openMap {f : X → Y} (ho : IsOpenMap f) (hc : Continuous f)
    (hs : Function.Surjective f) (h : FanTightness r X) : FanTightness r Y := by
  constructor
  intro y
  obtain ⟨x, rfl⟩ := hs y
  exact at_image ho hc h x

/-- A point of a sum can be treated entirely in its own open summand. -/
theorem sum_iff : FanTightness r (X ⊕ Y) ↔ FanTightness r X ∧ FanTightness r Y := by
  refine ⟨fun h ↦ ⟨of_isEmbedding .inl h, of_isEmbedding .inr h⟩, fun h ↦ ?_⟩
  constructor
  rintro (x | y)
  · exact at_image isOpenMap_inl continuous_inl h.1 x
  exact at_image isOpenMap_inr continuous_inr h.2 y

/-- A nonempty product contains copies of both factors. -/
theorem factors [Nonempty X] [Nonempty Y] :
    (FanTightness r (X × Y) → FanTightness r X) ∧
      (FanTightness r (X × Y) → FanTightness r Y) :=
  ⟨of_isEmbedding (isEmbedding_prodMkLeft (Classical.arbitrary Y)),
    of_isEmbedding (isEmbedding_prodMkRight (Classical.arbitrary X))⟩

/-- The original space embeds in its one-point compactification. -/
theorem onePoint (h : FanTightness r (OnePoint X)) : FanTightness r X :=
  of_isEmbedding OnePoint.isOpenEmbedding_coe.isEmbedding h

/-- On a nonempty domain, the constant functions recover the target. -/
theorem target [Nonempty X] (h : FanTightness r (PointwiseFunctionSpace X Y)) :
    FanTightness r Y :=
  of_isEmbedding PointwiseFunctionSpace.isEmbedding_constants h

end FanTightness

end TopologyByExample
