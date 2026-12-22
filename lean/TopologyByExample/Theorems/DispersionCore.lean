/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionDensity
public import TopologyByExample.Theorems.BridgeClassicalProfiles
public import TopologyByExample.Theorems.ConvergentFreeSequence
public import TopologyByExample.Theorems.HereditarySeparability
public import TopologyByExample.Theorems.LeafBundle028
public import TopologyByExample.Theorems.TinyBundle068
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.TinyBundle045
public import TopologyByExample.Theorems.TinyBundle047
public import TopologyByExample.Theorems.TinyBundle050

/-!
# The separable part of a locally connected space with a countable dispersion set

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample

/-- Failure of perfect normality passes to the clopen separable part. -/
theorem dispersionCore {X : Type*} [TopologicalSpace X] [T1Space X]
    [LocallyConnectedSpace X] [HasCountableDispersionSet X] [CompletelyNormalSpace X]
    (hn : ¬ PerfectlyNormalSpace X) :
    ∃ S : Set X, IsClopen S ∧ CompletelyNormalSpace S ∧ ¬ PerfectlyNormalSpace S ∧
      RegularSpace S ∧ SeparableSpace S := by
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
  refine ⟨closure D, ⟨isClosed_closure, ho⟩, inferInstance, ?_, inferInstance,
    separableSpace_coe_of_subset_closure hc subset_closure Subset.rfl⟩
  intro hp
  apply hn
  refine ⟨fun {F} hf ↦ ?_⟩
  have hg := ClopenPatterns.isGδ_image_of_isOpenEmbedding ho.isOpenEmbedding_subtypeVal
    (hf.preimage continuous_subtypeVal).isGδ
  rw [Subtype.image_preimage_val] at hg
  have hu : IsOpen (F \ closure D) :=
    isOpen_iff_forall_mem_open.mpr fun x hx ↦
      ⟨{x}, singleton_subset_iff.mpr hx, (hi x hx.2).isOpen, rfl⟩
  convert hg.union hu.isGδ using 1
  ext
  simp only [mem_union, mem_inter_iff, mem_sdiff]
  tauto

end TopologyByExample
