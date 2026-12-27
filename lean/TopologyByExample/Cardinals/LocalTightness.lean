/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SparseTwin002
public import TopologyByExample.Cardinals.TinyBundle004
public import TopologyByExample.Theorems.LocalCountability
import Mathlib.Tactic.TypeStar

/-!
# Tightness is local

Test closure in a single neighbourhood and push the resulting small set
forward along the inclusion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Cardinal

namespace TopologyByExample.Cardinals

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A bound on tightness can be tested on an arbitrary neighbourhood of each point. -/
theorem tightness_le_iff_local {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ) :
    tightness X ≤ κ ↔ HasNeighbourhoods fun S : Set X ↦ tightness S ≤ κ := by
  constructor
  · intro h
    exact ⟨fun _ ↦ ⟨Set.univ, Filter.univ_mem,
      (tightness_le_of_isEmbedding IsEmbedding.subtypeVal).trans h⟩⟩
  intro h
  rw [tightness_le_iff hk]
  intro A x hx
  obtain ⟨S, hs, ht⟩ := h.out x
  let y : S := ⟨x, mem_of_mem_nhds hs⟩
  have hcl : y ∈ closure (Subtype.val ⁻¹' A : Set S) := by
    rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
    change x ∈ closure _
    apply mem_closure_iff_nhds.mpr
    intro U hu
    obtain ⟨z, ⟨hz, hzs⟩, hza⟩ := mem_closure_iff_nhds.mp hx _ (Filter.inter_mem hu hs)
    exact ⟨z, hz, ⟨⟨z, hzs⟩, hza, rfl⟩⟩
  obtain ⟨B, hb, hc, hy⟩ := (tightness_le_iff hk).mp ht _ _ hcl
  rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image] at hy
  exact ⟨Subtype.val '' B, image_subset_iff.mpr hb, mk_image_le.trans hc, hy⟩

/-- A local countable network suffices to make tightness countable. -/
theorem tightness_of_locallyCountableNetwork [h : LocallyCountableNetwork X] :
    CountablyTightSpace X := by
  apply tightness_eq_aleph0_iff.mp
  refine le_antisymm ((tightness_le_iff_local le_rfl).mpr ?_) (aleph0_le_tightness X)
  exact h.mono fun S hn ↦
    (tightness_le_networkWeight S).trans_eq (networkWeight_eq_aleph0_iff.mpr hn)

end TopologyByExample.Cardinals
