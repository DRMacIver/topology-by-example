/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeterminingCoverBasic
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames

/-!
# The A-space condition from the neighbourhood game

In a T₁ space a winning strategy lets the responding player select
a singleton from each prescribed accumulating set so that the union
is not closed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DeterminingCover

theorem game_a {X : Type*} [TopologicalSpace X] [T1Space X] [h : WSpace X] : ASpace X := by
  intro x A _ ha
  obtain ⟨U, hu, hw⟩ := h.out x
  obtain ⟨s, hs⟩ := WSpace.play (fun n t ↦ U n t ∩ (A n \ {x})) fun n t ↦
    mem_closure_iff_nhds.mp (ha n) _ (hu n t)
  have ht := hw s (fun n ↦ (hs n).1)
  refine ⟨fun n ↦ {s n}, fun n ↦ ⟨isClosed_singleton, singleton_subset_iff.mpr (hs n).2.1⟩, ?_⟩
  intro hc
  have hm := hc.mem_of_tendsto ht (Eventually.of_forall fun n ↦ mem_iUnion.mpr ⟨n, rfl⟩)
  obtain ⟨n, hn⟩ := mem_iUnion.mp hm
  exact (hs n).2.2 (Eq.symm hn)

end TopologyByExample.DeterminingCover
