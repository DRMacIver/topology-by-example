/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.VolterraSpaces

/-!
# Cozero pairs in almost P-spaces

In an almost P-space two disjoint cozero sets with dense union are
complements. Thus cozero complementation makes cozero sets clopen.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.AlmostPSpace

variable {X : Type*} [TopologicalSpace X] [CozeroComplementedSpace X]

/-- Each cozero set is clopen in a cozero-complemented almost P-space. -/
theorem clopen_cozero (h : AlmostPSpace X) {U : Set X} (hU : IsCozero U) : IsClopen U := by
  obtain ⟨V, hV, hd, hUV⟩ := CozeroComplementedSpace.out _ hU
  have g : ∀ W : Set X, IsCozero W → IsGδ Wᶜ := by
    rintro W ⟨f, hf, e⟩
    exact e ▸ isClosed_singleton.isGδ.preimage hf
  have he : U ∪ V = univ :=
    h.eq_univ_of_dense hUV (compl_union U V ▸ (g U hU).inter (g V hV))
  have hv : Uᶜ = V := by
    ext x
    have hx : x ∈ U ∪ V := he.symm ▸ mem_univ x
    exact ⟨fun hxu ↦ hx.resolve_left hxu, fun hxv hxu ↦ disjoint_left.mp hd hxu hxv⟩
  exact ⟨isOpen_compl_iff.mp (hv.symm ▸ hV.isOpen), hU.isOpen⟩

/-- Cozero-complemented almost P-spaces are basically disconnected. -/
theorem basicallyDisconnected (h : AlmostPSpace X) : BasicallyDisconnectedSpace X := by
  constructor
  intro U hU
  rw [(h.clopen_cozero hU).isClosed.closure_eq]
  exact hU.isOpen

end TopologyByExample.AlmostPSpace
