/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchSelection
public import TopologyByExample.Spaces.TwinPatchCover
public import Mathlib.Data.Nat.Pairing

/-!
# From exact selections to countable refinements

Repeat every closed set infinitely often. A selection converging
along these repetitions would yield a common point of every set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches.System

open Set Filter Topology

variable {M : System}

/-- Restrict the selection requirement to subsets of one part of the space. -/
def SelectsOn (M : System) (L : Set M.Space) : Prop :=
  ∀ F : ℕ → Set M.Space, (∀ n, F n ⊆ L) → ¬(⋂ n, closure (M.code '' F n)).Countable →
    ∃ u : ℕ → M.Space, (∀ n, u n ∈ F n) ∧ ∃ z, Tendsto u atTop (𝓝 z) ∧ ∀ n, M.code (u n) ≠ M.code z

theorem SelectsOn.closed {L : Set M.Space} (h : M.SelectsOn L) {F : ℕ → Set M.Space}
    (hl : ∀ n, F n ⊆ L) (hf : ∀ n, IsClosed (F n)) (he : ⋂ n, F n = ∅) :
    (⋂ n, closure (M.code '' F n)).Countable := by
  by_contra hn
  have hu : ¬(⋂ n : ℕ, closure (M.code '' F n.unpair.1)).Countable := by
    exact fun hc ↦ hn (hc.mono (subset_iInter fun n : ℕ ↦ iInter_subset _ n.unpair.1))
  obtain ⟨u, hu, z, hz, -⟩ := h _ (fun _ ↦ hl _) hu
  have hh : z ∈ ⋂ n, F n := by
    refine mem_iInter.mpr fun m ↦ ?_
    have hm : StrictMono (Nat.pair m) := fun _ _ hi ↦ Nat.pair_lt_pair_right m hi
    refine (hf m).mem_of_tendsto (hz.comp hm.tendsto_atTop) (Eventually.of_forall fun n ↦ ?_)
    simpa only [Nat.unpair_pair, Function.comp_apply] using hu (Nat.pair m n)
  exact notMem_empty z (he ▸ hh)

theorem ExactSelection.refinement (h : M.ExactSelection) : M.Refinement := by
  intro F hf he
  have hp : M.SelectsOn univ := fun G _ ↦ h G
  exact clopen_cover hf he (hp.closed (fun _ ↦ subset_univ _) hf he)

end TopologyByExample.TwinPatches.System
