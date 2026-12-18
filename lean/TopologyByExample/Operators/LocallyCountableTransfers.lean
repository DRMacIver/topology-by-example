/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Theorems.LocalProperties
import Mathlib.Tactic.TypeStar

/-!
# Countable neighbourhoods in disjoint sums and closed extensions

In a disjoint sum we use the original neighbourhoods of each summand.
In a closed extension we add the new point to those neighbourhoods.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Topology Set

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A disjoint sum is locally countable exactly when both summands are. -/
theorem LocallyCountableSpace.sum_iff :
    LocallyCountableSpace (X ⊕ Y) ↔ LocallyCountableSpace X ∧ LocallyCountableSpace Y := by
  constructor
  · intro h
    exact ⟨of_embedding (IsEmbedding.inl (Y := Y)), of_embedding (IsEmbedding.inr (X := X))⟩
  rintro ⟨hx, hy⟩
  constructor
  rintro (x | y)
  · obtain ⟨s, hs, hc⟩ := hx.out x
    exact ⟨_, isOpenMap_inl.image_mem_nhds hs, hc.image _⟩
  obtain ⟨s, hs, hc⟩ := hy.out y
  exact ⟨_, isOpenMap_inr.image_mem_nhds hs, hc.image _⟩

namespace ClosedExtension

/-- The closed extension adds just one point to each old neighbourhood. -/
theorem locallyCountableSpace_iff :
    LocallyCountableSpace (ClosedExtension X) ↔ LocallyCountableSpace X := by
  constructor
  · intro h
    exact LocallyCountableSpace.of_embedding isEmbedding_some
  intro h
  constructor
  intro z
  cases z with
  | point => exact ⟨{point}, isOpen_singleton_point.mem_nhds rfl, countable_singleton _⟩
  | coe x =>
    obtain ⟨s, hs, hc⟩ := h.out x
    refine ⟨insert point (some '' s), mem_nhds_some.mpr ⟨?_, mem_insert _ _⟩,
      (hc.image _).insert _⟩
    simpa using hs

end ClosedExtension

end TopologyByExample
