/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchSelection
public import Mathlib.Topology.Separation.Regular

/-!
# Countable witnesses of discontinuity

For maps from a first countable space to a second countable
regular space a point and two basic opens witness discontinuity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches

open Set Topology TopologicalSpace Filter

variable {Z : Type*} [TopologicalSpace Z]

theorem discontinuity {Y : Type} [TopologicalSpace Y] [FirstCountableTopology Y]
    [RegularSpace Z] {B : ℕ → Set Z} (hb : IsTopologicalBasis (range B))
    {g : Y → Z} (hg : ¬Continuous g) :
    ∃ y i j, g y ∈ B i ∧ closure (B i) ⊆ B j ∧
      ∀ n, ∃ z ∈ base y n, g z ∉ B j := by
  rw [continuous_def] at hg
  push Not at hg
  obtain ⟨W, hw, hg⟩ := hg
  rw [isOpen_iff_mem_nhds] at hg
  push Not at hg
  obtain ⟨y, hy, hn⟩ := hg
  obtain ⟨_, ⟨j, rfl⟩, hj, hs⟩ := hb.mem_nhds_iff.mp (hw.mem_nhds (show g y ∈ W from hy))
  obtain ⟨F, hf, hc, ht⟩ :=
    exists_mem_nhds_isClosed_subset ((hb.isOpen (mem_range_self j)).mem_nhds hj)
  obtain ⟨_, ⟨i, rfl⟩, hi, he⟩ := hb.mem_nhds_iff.mp hf
  refine ⟨y, i, j, hi, (closure_minimal he hc).trans ht, fun n ↦ ?_⟩
  by_contra! hh
  exact hn (mem_of_superset ((base_open y n).mem_nhds (base_mem y n))
    (fun z hz ↦ hs (hh z hz)))

theorem alternate {F G : Set Z} (hf : IsClosed F) (hg : IsClosed G) (hd : Disjoint F G)
    {z : Z} {u : ℕ → Z} (ht : Tendsto u atTop (𝓝 z))
    (hu : ∀ n, u n ∈ if n % 2 = 0 then F else G) : False := by
  have he : StrictMono fun n : ℕ ↦ 2 * n := by intro n m h; dsimp; omega
  have ho : StrictMono fun n : ℕ ↦ 2 * n + 1 := by intro n m h; dsimp; omega
  have hz : z ∈ F := by
    apply hf.mem_of_tendsto (ht.comp he.tendsto_atTop)
    exact Eventually.of_forall fun n ↦ by simpa using hu (2 * n)
  apply disjoint_left.mp hd hz
  apply hg.mem_of_tendsto (ht.comp ho.tendsto_atTop)
  exact Eventually.of_forall fun n ↦ by simpa using hu (2 * n + 1)

end TopologyByExample.FibrePatches
