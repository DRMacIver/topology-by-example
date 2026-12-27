/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin022
public import Mathlib.Topology.Maps.Basic
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Determining a continuous map from countably many values

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SeedDiagonal

variable {G X : Type*} [TopologicalSpace G] [TopologicalSpace X] [T2Space G]

/-- Decode the values of a map on a sequence. Only values at points
where the limit exists and the filter is proper will be used. -/
def value (d u : ℕ → G) (x : G) : G :=
  have : Nonempty G := ⟨x⟩
  limUnder (comap d (𝓝 x)) u

theorem read_value {i : X → G} (hi : IsInducing i)
    {d : ℕ → X} (hd : DenseRange d) {h : X → G} (hc : Continuous h) (x : X) :
    value (i ∘ d) (h ∘ d) (i x) = h x := by
  have hn : (comap d (𝓝 x)).NeBot := by
    apply comap_neBot_iff.mpr
    intro U hU
    obtain ⟨_, hy, n, rfl⟩ := mem_closure_iff_nhds.mp (hd x) U hU
    exact ⟨n, hy⟩
  have : Nonempty G := ⟨i x⟩
  unfold value
  rw [← comap_comap, ← hi.nhds_eq_comap]
  exact ((hc.tendsto x).comp tendsto_comap).limUnder_eq

end TopologyByExample.SeedDiagonal
