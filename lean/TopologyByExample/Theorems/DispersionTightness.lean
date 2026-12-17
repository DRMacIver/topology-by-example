/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionCore

/-!
# Countable tightness reduction for locally connected spaces with a countable dispersion set

In a locally connected `T₁` space with a countable dispersion set `D`, every point outside
`closure D` is isolated and `closure D` is clopen and separable. Consequently, if the whole space
is perfectly normal and fails countable tightness, then `closure D` is a perfectly normal,
separable space failing countable tightness (reducing to `TBE-OP-8958`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample

/-- Failure of countable tightness in a locally connected `T₁` perfectly normal space with a
countable dispersion set passes to the clopen separable subspace `closure D`. -/
theorem dispersionTightness {X : Type*} [TopologicalSpace X] [T1Space X]
    [LocallyConnectedSpace X] [HasCountableDispersionSet X] [PerfectlyNormalSpace X]
    (hn : ¬ CountablyTightSpace X) :
    ∃ S : Set X, IsClopen S ∧ PerfectlyNormalSpace S ∧ SeparableSpace S ∧
      ¬ CountablyTightSpace S := by
  obtain ⟨D, hc, hd⟩ := ‹HasCountableDispersionSet X›
  have hi (x : X) (hx : x ∉ closure D) : IsClopen ({x} : Set X) := by
    obtain ⟨V, hVU, hv, hxv, hvconn⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp ‹LocallyConnectedSpace X›
        x (closure D)ᶜ (isClosed_closure.isOpen_compl.mem_nhds hx)
    have hs := hd V (fun _ hy hyD ↦ hVU hy (subset_closure hyD)) hvconn.isPreconnected
    have he : V = {x} :=
      Subset.antisymm (fun _ hy ↦ hs hy hxv) (singleton_subset_iff.mpr hxv)
    exact ⟨isClosed_singleton, he ▸ hv⟩
  have ho : IsOpen (closure D) := by
    refine isOpen_iff_forall_mem_open.mpr fun x hx ↦
      ⟨connectedComponent x, ?_, isOpen_connectedComponent, mem_connectedComponent⟩
    intro y hy
    by_contra h
    have he : x = y := (hi y h).connectedComponent_subset rfl
      (connectedComponent_eq hy ▸ mem_connectedComponent)
    exact h (he ▸ hx)
  refine ⟨closure D, ⟨isClosed_closure, ho⟩, inferInstance,
    separableSpace_coe_of_subset_closure hc subset_closure Subset.rfl, ?_⟩
  intro hct
  apply hn
  refine ⟨fun A x hx ↦ ?_⟩
  by_cases hxD : x ∈ closure D
  · let A' : Set (closure D) := Subtype.val ⁻¹' A
    have hx' : (⟨x, hxD⟩ : closure D) ∈ closure A' := by
      rw [mem_closure_iff]
      intro U hUo hxm
      obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.mp hUo
      obtain ⟨y, ⟨hyV, hyD⟩, hyA⟩ := mem_closure_iff.mp hx (V ∩ closure D) (hVo.inter ho) ⟨hxm, hxD⟩
      exact ⟨⟨y, hyD⟩, hyV, hyA⟩
    obtain ⟨C', hC'A, hC'cnt, hxC'⟩ := hct.out A' ⟨x, hxD⟩ hx'
    refine ⟨Subtype.val '' C', image_subset_iff.mpr hC'A, hC'cnt.image _, ?_⟩
    exact continuous_subtypeVal.closure_preimage_subset _
      (closure_mono (subset_preimage_image _ _) hxC')
  · obtain ⟨y, hy, hyA⟩ := mem_closure_iff.mp hx {x} (hi x hxD).isOpen rfl
    have hyx : y = x := mem_singleton_iff.mp hy
    exact ⟨{x}, singleton_subset_iff.mpr (hyx ▸ hyA), countable_singleton x, subset_closure rfl⟩

end TopologyByExample
