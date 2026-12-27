/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseCubeAnalytic
public import TopologyByExample.Theorems.LindelofSigma

/-!
# The D property for Lindelöf Σ-spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.SparseCube

/-- A countable outer network modulo compact sets supplies the repeated
neighbourhood candidates for the greedy selection. -/
theorem Greedy.of_sigma {X : Type*} [TopologicalSpace X] [T1Space X] (h : LindelofSigma X) :
    VanDouwenDSpace X := by
  obtain ⟨N, hn, h⟩ := h
  obtain ⟨a, he⟩ := (hn.insert ∅).exists_eq_range (insert_nonempty _ _)
  apply of_network a
  intro x
  obtain ⟨K, hx, hk, hK⟩ := h x
  refine ⟨K, hx, hk, fun U ho hu ↦ ?_⟩
  obtain ⟨V, hv, hkv, hvu⟩ := hK U (ho.mem_nhdsSet.mpr hu)
  obtain ⟨j, rfl⟩ := (show V ∈ range a by rw [← he]; exact .inr hv)
  exact ⟨j, hkv hx, hvu⟩

end TopologyByExample.SparseCube
