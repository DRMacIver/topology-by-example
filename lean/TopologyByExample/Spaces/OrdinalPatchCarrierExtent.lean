/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPatchCarrierTopology

/-!
# The isolated summand controls extent and compactness

Countable extent requires the isolated summand to be countable.
Pseudocompactness requires it to be finite.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OrdinalPatches.System.Carrier

open Set Filter Topology

variable {P : System} {A : Set OmegaOne} (h : P.Carrier A)

include h

theorem catches_iff : P.Catches ↔ Aᶜ.Countable := by
  constructor
  · intro hp
    by_contra hc
    obtain ⟨x, hx⟩ := hp _ hc
    by_cases ha : x ∈ A
    · rw [h.inside x ha, inter_assoc, inter_compl_self, inter_empty] at hx
      exact hx finite_empty
    rw [h.outside x ha] at hx
    exact hx ((finite_singleton _).inter_of_left _)
  intro hc B hb
  have hi : (A ∩ B).Infinite := by
    intro hf
    refine hb ((hf.countable.union hc).mono fun x hx ↦ ?_)
    exact or_iff_not_imp_right.mpr fun h ↦ ⟨not_not.mp h, hx⟩
  obtain ⟨x, hx, hl⟩ :=
    h.closed.isCountablyCompact.exists_accPt_of_infinite inter_subset_left hi
  refine ⟨x, ?_⟩
  rw [h.inside x hx, inter_assoc]
  exact Set.Infinite.of_accPt
    (hl.nhds_inter ((OmegaOne.isOpen_Iic x).mem_nhds (mem_Iic.mpr le_rfl)))

theorem ordinary_iff : P.Ordinary ↔ Aᶜ.Finite := by
  refine ⟨fun ho ↦ ?_, fun hf ↦ P.ordinary_iff.mpr fun x ↦ ?_⟩
  · by_contra hi
    have he : P.point '' Aᶜ = (P.point '' A)ᶜ := P.point.image_compl A
    have hn := not_pseudocompactSpace_of_isClosed_of_isOpen_singleton
      ((show Aᶜ.Infinite from hi).image P.point.injective.injOn)
      (he.symm ▸ h.clopen.compl.isClosed) (by
        rintro _ ⟨a, ha, rfl⟩
        exact h.isolated ha)
    exact hn (P.pseudocompact_iff.mpr ho)
  by_cases hx : x ∈ A
  · rw [h.inside x hx]
    have ha : IsOpen A := isClosed_compl_iff.mp hf.isClosed
    exact ((OmegaOne.isOpen_Iic x).inter ha).mem_nhds ⟨mem_Iic.mpr le_rfl, hx⟩
  rw [h.outside x hx]
  exact (isOpen_singleton_of_finite_mem_nhds x (h.closed.isOpen_compl.mem_nhds hx) hf).mem_nhds
    (mem_singleton _)

theorem not_countable_of_countable_compl (hc : P.Catches) : ¬A.Countable := by
  intro ha
  have he := ha.union (h.catches_iff.mp hc)
  rw [union_compl_self] at he
  exact not_countable_univ he

end TopologyByExample.OrdinalPatches.System.Carrier
