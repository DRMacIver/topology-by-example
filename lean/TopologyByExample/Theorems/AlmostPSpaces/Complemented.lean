/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.VolterraSpaces

/-!
# Cozero complements in almost P-spaces

In an almost P-space the dense union in the definition of a
cozero complement is automatically the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.AlmostPSpace

variable {X : Type*} [TopologicalSpace X]

/-- Cozero complementation implies basic disconnectedness on an almost P-space. -/
theorem basicallyDisconnected [CozeroComplementedSpace X] (h : AlmostPSpace X) :
    BasicallyDisconnectedSpace X := by
  refine ⟨fun U hu ↦ ?_⟩
  obtain ⟨V,hv,hd,he⟩ := CozeroComplementedSpace.out U hu
  have hg {A : Set X} (ha : IsCozero A) : IsGδ Aᶜ := by
    obtain ⟨f,hf,hf'⟩ := ha
    exact hf' ▸ isClosed_singleton.isGδ.preimage hf
  have hall := h.eq_univ_of_dense he (by rw [compl_union]; exact (hg hu).inter (hg hv))
  have hclosed : IsClosed U := by
    have heq : Uᶜ = V := subset_antisymm
      (fun x hx ↦ (show x ∈ U ∪ V from hall.symm ▸ mem_univ x).resolve_left hx)
      (fun _ hx hy ↦ disjoint_left.mp hd hy hx)
    exact isOpen_compl_iff.mp (heq.symm ▸ hv.isOpen)
  rw [hclosed.closure_eq]
  exact hu.isOpen

end TopologyByExample.AlmostPSpace
