/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductKernelLarge
public import TopologyByExample.Theorems.WeakProductCollins

/-!
# Hereditary neighbourhood-assignment kernels from monotone monolithicity

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

variable {X : Type} [TopologicalSpace X]

theorem MonotonicallyMonolithic.subspace (h : MonotonicallyMonolithic X) (S : Set X) :
    MonotonicallyMonolithic S := by
  obtain ⟨N, hn, ht⟩ := h
  let val : S → X := Subtype.val
  refine ⟨fun F ↦ (val ⁻¹' ·) '' N (val '' F),
    fun F hf ↦ (hn _ (hf.image _)).image _, ?_⟩
  rintro A _ x hx _ ⟨U, hu, rfl⟩ hm
  have hc := image_closure_subset_closure_image (show Continuous val from continuous_subtypeVal)
    (mem_image_of_mem _ hx)
  obtain ⟨F, hf, hff, P, hp, hx, hs⟩ := ht _ trivial _ hc U hu hm
  obtain ⟨D, hd, hdf, rfl⟩ := hff.exists_subset_finite_image_eq hf
  exact ⟨D, hd, hdf, _, mem_image_of_mem _ hp, hx, preimage_mono hs⟩

theorem MonotonicallyMonolithic.vanDouwen [T1Space X] (h : MonotonicallyMonolithic X) :
    VanDouwenDSpace X := by
  obtain ⟨N, hn, ht⟩ := h
  intro U hu
  have hnet (A : Set X) (x : X) (hx : x ∈ closure A) :
      ∃ P ∈ collect N A, x ∈ P ∧ P ⊆ U x := by
    obtain ⟨F, hf, hff, P, hp, hm⟩ := ht A trivial x hx (U x) (hu x).2 (hu x).1
    exact ⟨P, ⟨closure_nonempty_iff.mp ⟨x, hx⟩, F, hf, hff, hp⟩, hm⟩
  exact Kernel.vanDouwen_of_solve
    (Kernel.all_sizes ⟨N, hn, hnet⟩ (fun x ↦ (hu x).2)) (fun x ↦ (hu x).1)

theorem hereditary_vanDouwen [T1Space X] (h : MonotonicallyMonolithic X) (S : Set X) :
    VanDouwenDSpace S := (h.subspace S).vanDouwen

theorem CollinsRoscoe.monolithic (h : CollinsRoscoe X) : MonotonicallyMonolithic X := by
  obtain ⟨G, hg, ht⟩ := h
  refine ⟨fun F ↦ ⋃ y ∈ F, G y, fun F hf ↦ hf.countable.biUnion fun y _ ↦ hg y, ?_⟩
  intro A _ x hx U ho hm
  obtain ⟨V, hv, hxv, -, he⟩ := ht x U ho hm
  obtain ⟨y, hy, ha⟩ := mem_closure_iff.mp hx V hv hxv
  obtain ⟨P, hp, hn⟩ := he y hy
  exact ⟨{y}, singleton_subset_iff.mpr ha, finite_singleton _, P,
    mem_iUnion₂.mpr ⟨y, mem_singleton _, hp⟩, hn⟩

end TopologyByExample.WeakProduct
