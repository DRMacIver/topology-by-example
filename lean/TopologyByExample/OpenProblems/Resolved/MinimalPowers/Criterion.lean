/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MinimalPowers.Embedding
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer017

/-!
# The essentiality criterion for embedded abelian groups and powers

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.MinimalPowers

open Topology TopologyByExample.MinimalPowers TbeOp0898 TbeOp1153

variable {D K : Type} [CommGroup D] [TopologicalSpace D] [CommGroup K] [TopologicalSpace K]
  [IsTopologicalGroup K] [T2Space K] [CompactSpace K] {f : D →* K}

theorem minimal_iff (hf : IsEmbedding f) (hd : DenseRange f) :
    IsMinimalGroup D ↔ Essential f.range := by
  constructor
  · intro h N hN hc hn
    by_contra he
    apply not_isMinimalGroup_of_closedSubgroup f hf.continuous hd N hc hn _ h
    intro x hx
    exact hf.injective (by
      rw [map_one]
      exact not_not.mp (fun hne ↦ he ⟨f x, hx, ⟨x, rfl⟩, hne⟩))
  intro h
  apply isMinimalGroup_of_forall_closedSubgroup f hf.isInducing hf.injective
  intro N hc hn
  obtain ⟨_, hx, ⟨x, rfl⟩, he⟩ := h N inferInstance hc hn
  exact ⟨x, fun hh ↦ he (by rw [hh, map_one]), hx⟩

theorem power_iff (hf : IsEmbedding f) (hd : DenseRange f) (I : Type) :
    IsMinimalGroup (I → D) ↔ Essential (power f.range I) := by
  rw [minimal_iff (power_embedding hf I) (power_dense hd I), range_power]

end TopologyByExample.OpenProblems.Solutions.MinimalPowers
