/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UltranormalClosedSum
public import TopologyByExample.Theorems.EverySubsetGDelta
public import TopologyByExample.Theorems.Subspaces.Closed
import Mathlib.Tactic.TypeStar

/-!
# Countable covers of a normal Q-space by ultranormal subspaces

In a Q-space every countable cover can be refined to a countable
closed cover. This removes closedness from the ultranormal sum theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X] [NormalSpace X]

/-- In a normal Q-space, countable covers by ultranormal subspaces suffice. -/
theorem EverySubsetGDelta.ultranormal_of_iUnion (h : EverySubsetGDelta X)
    (S : ℕ → Set X) (hu : ∀ i, UltranormalSpace (S i)) (he : (⋃ i, S i) = univ) :
    UltranormalSpace X := by
  choose F hc hf using fun i ↦ h.closed_cover (S i)
  refine UltranormalSpace.of_closed_iUnion (fun n ↦ F n.unpair.1 n.unpair.2)
    (fun _ ↦ hc _ _) (fun n ↦ ?_) ?_
  · have : UltranormalSpace (S n.unpair.1) := hu _
    have hs : F n.unpair.1 n.unpair.2 ⊆ S n.unpair.1 := by
      rw [← hf]
      apply subset_iUnion
    exact Subspaces.ultranormal (.inclusion hs ((hc _ _).preimage continuous_subtypeVal))
  rw [Set.iUnion_unpair]
  simpa only [hf] using he

end TopologyByExample
