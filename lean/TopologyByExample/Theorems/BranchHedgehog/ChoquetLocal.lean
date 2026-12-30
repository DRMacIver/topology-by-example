/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BranchHedgehog.ChoquetBaire
public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.CompactTests
import Mathlib.Tactic.TypeStar

/-!
# Complete Baireness and local σ-compactness

In an R₁ space compact sets have compact closures.
In a k₁-Hausdorff space they are closed and Hausdorff.
Each case gives local countable covers by closed strongly
Choquet subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

namespace Choquet

open CompactTests

variable {X : Type*} [TopologicalSpace X] [h : LocallySigmaCompactSpace X]

/-- Completely Baire locally σ-compact R₁ spaces are strongly Choquet. -/
theorem of_r1 [R1Space X] (hb : CompletelyBaire X) : StronglyChoquetSpace X := by
  apply closed_cover hb (ι := ℕ)
  intro x
  obtain ⟨S, hn, K, hk, he⟩ := h.out x
  rw [← he] at hn
  refine ⟨fun n ↦ closure (K n), mem_of_superset hn (iUnion_mono fun _ ↦ subset_closure),
    fun n ↦ ⟨isClosed_closure, ?_⟩⟩
  have := isCompact_iff_compactSpace.mp (hk n).closure
  exact StronglyChoquetSpace.weak

/-- Completely Baire locally σ-compact k₁-Hausdorff spaces are strongly Choquet. -/
theorem of_k1 [hk1 : KOneHausdorff X] (hb : CompletelyBaire X) : StronglyChoquetSpace X := by
  apply closed_cover hb (ι := ℕ)
  intro x
  obtain ⟨S, hn, K, hk, he⟩ := h.out x
  rw [← he] at hn
  refine ⟨K, hn, fun n ↦ ⟨k1h_kc.isClosed_of_isCompact _ (hk n), ?_⟩⟩
  have := isCompact_iff_compactSpace.mp (hk n)
  have := hk1.out _ (hk n)
  exact StronglyChoquetSpace.weak

end Choquet

end TopologyByExample.BranchHedgehog
