/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.Cover

/-!
# Arm charts off the root

A nonzero coordinate gives an open subspace of a single arm.
A subset consisting only of the root lies in every arm.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped unitInterval

theorem arm_embedding (w : Word) : IsEmbedding (arm w) :=
  ((continuous_arm w).isClosedEmbedding (arm_injective w)).isEmbedding

/-- The points of one arm other than the root. -/
def sector (w : Word) := {x | coord w x ≠ 0}

theorem open_sector (w) : IsOpen (sector w) :=
  isOpen_ne_fun (continuous_coord _) continuous_const

theorem sector_in_arm (w) : sector w ⊆ range (arm w) :=
  fun _ hx ↦ ⟨_, on_arm hx⟩

theorem meets_arm {A : Set Space} (ha : A.Nonempty) :
    ∃ U : Set Space, IsOpen U ∧ (U ∩ A).Nonempty ∧ ∃ w, U ∩ A ⊆ range (arm w) := by
  by_cases h : ∃ x ∈ A, x ≠ root
  · obtain ⟨x, hx, hn⟩ := h
    obtain ⟨w, hw⟩ := away hn
    exact ⟨_, open_sector w, ⟨x, hw, hx⟩, w, inter_subset_left.trans (sector_in_arm w)⟩
  exact ⟨univ, isOpen_univ, ha.mono (fun _ hx ↦ ⟨trivial, hx⟩), [],
    fun x hx ↦ ⟨0, (arm_zero []).trans (not_ne_iff.mp fun hn ↦ h ⟨x, hx.2, hn⟩).symm⟩⟩

end TopologyByExample.BranchHedgehog
