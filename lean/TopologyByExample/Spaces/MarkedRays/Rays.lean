/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Order.Filter.AtTopBot.Basic

/-!
# Rays over a partial order

Each point lies at the foot of all rays with strictly greater indices.

This file was written by Codex (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Rays

/-- The disjoint union of positive rays indexed by a partially ordered set. -/
@[ext]
public structure Y (ι : Type) where
  /-- The index of the ray containing this point. -/
  tag : ι
  /-- The positive coordinate of the point on its ray. -/
  ht : Ioi (0 : ℝ)

variable {ι : Type} [PartialOrder ι]

public instance : TopologicalSpace (Y ι) where
  IsOpen U := (∀ i, IsOpen (Y.mk i ⁻¹' U)) ∧
    ∀ y ∈ U, ∀ j, y.tag < j → ∃ ε : ℝ, 0 < ε ∧ ∀ r : Ioi (0 : ℝ), r.val < ε → Y.mk j r ∈ U
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ _ _ ↦ ⟨1, zero_lt_one, fun _ _ ↦ trivial⟩⟩
  isOpen_inter _ _ hu hv := by
    refine ⟨fun i ↦ (hu.1 i).inter (hv.1 i), fun y hy j hj ↦ ?_⟩
    obtain ⟨a, ha, h⟩ := hu.2 y hy.1 j hj
    obtain ⟨b, hb, k⟩ := hv.2 y hy.2 j hj
    exact ⟨min a b, lt_min ha hb, fun r hr ↦ ⟨h r (lt_min_iff.mp hr).1, k r (lt_min_iff.mp hr).2⟩⟩
  isOpen_sUnion S hs := by
    refine ⟨fun i ↦ ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1 i
    rintro y ⟨U, hu, hy⟩ j hj
    obtain ⟨a, ha, h⟩ := (hs U hu).2 _ hy j hj
    exact ⟨a, ha, fun r hr ↦ mem_sUnion_of_mem (h r hr) hu⟩

end TopologyByExample.Rays
