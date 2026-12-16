/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.GridProperties

/-!
# Connected ultranormal spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample

/-- A clopen separator for disjoint point closures would disconnect the space. -/
theorem ultraconnected_of_connected_ultranormal {X : Type*} [TopologicalSpace X]
    [PreconnectedSpace X] [UltranormalSpace X] : UltraconnectedSpace X := by
  constructor
  intro x y
  by_contra h
  obtain ⟨U, hu, hx, hy⟩ := UltranormalSpace.out _ _ isClosed_closure isClosed_closure
    (Set.disjoint_iff_inter_eq_empty.mpr (Set.not_nonempty_iff_eq_empty.mp h))
  have hall := hu.eq_univ ⟨x, hx (subset_closure rfl)⟩
  exact hy (subset_closure (mem_singleton y)) (hall.symm ▸ mem_univ y)

end TopologyByExample
