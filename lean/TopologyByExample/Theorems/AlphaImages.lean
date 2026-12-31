/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Theorems.ClusterSelection

/-!
# The α₃ property in images of completely normal compacta

If a compact Hausdorff completely normal space has no convergent sequences
of distinct points, all its Hausdorff continuous images have α₃.
Lift the converging sets by an arbitrary section and apply the common
selection theorem to closed neighbourhoods of the fibre over the limit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Function Topology

namespace TopologyByExample.Alpha

/-- Hausdorff images of a completely normal compact Hausdorff space without
nontrivial convergent sequences have α₃. -/
theorem three_of_compact_completelyNormal {X Y : Type*} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [CompletelyNormalSpace X] [TopologicalSpace Y] [T2Space Y]
    (hn : ∀ u : ℕ → X, Injective u → ∀ p, ¬ Tendsto u atTop (𝓝 p))
    {f : X → Y} (hf : Continuous f) (honto : Surjective f) : Space .three Y := by
  have : CompactSpace Y := honto.compactSpace hf
  obtain ⟨g, hg⟩ := honto.hasRightInverse
  have hgi : Injective g := hg.injective
  have hgf : ∀ y, f (g y) = y := hg
  constructor
  intro y s hs _
  obtain ⟨t, ht, hi, hc⟩ := ClusterSelection.exists_selection
    (s := fun n ↦ g '' s n) (fun n ↦ (hs n).2.1.image hgi.injOn)
    (fun _ u hu _ ↦ hn u hu)
  have ht' : t ⊆ range g := ht.trans (iUnion_subset fun _ ↦ image_subset_range _ _)
  have hfi : InjOn f t := by
    intro a ha b hb h
    obtain ⟨i, rfl⟩ := ht' ha
    obtain ⟨j, rfl⟩ := ht' hb
    exact congrArg g ((hgf i).symm.trans (h.trans (hgf j)))
  have hsub : f '' t ⊆ ⋃ n, s n := by
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨i, z, hz, rfl⟩ := mem_iUnion.mp (ht hx)
    exact mem_iUnion.mpr ⟨i, (hgf z).symm ▸ hz⟩
  obtain ⟨n, hn'⟩ := hi.nonempty
  refine ⟨_, hsub, (countable_iUnion fun j ↦ (hs j).1).mono hsub,
    ((show (g '' s n ∩ t).Infinite from hn').mono inter_subset_right).image hfi, ?_, ?_⟩
  · intro U hU
    obtain ⟨F, hF, hFc, hFU⟩ := exists_mem_nhds_isClosed_subset (interior_mem_nhds.mpr hU)
    have hrow (i) : (g '' s i \ f ⁻¹' F).Finite := by
      refine (((hs i).2.2 F hF).image g).subset ?_
      rintro _ ⟨⟨z, hz, rfl⟩, h⟩
      exact ⟨z, ⟨hz, fun he ↦ h (show f (g z) ∈ F from (hgf z).symm ▸ he)⟩, rfl⟩
    have hfin := hc _ _ (hFc.preimage hf) (isOpen_interior.preimage hf)
      (preimage_mono hFU) hrow
    refine (hfin.image f).subset ?_
    rintro _ ⟨⟨x, hx, rfl⟩, h⟩
    exact ⟨x, ⟨hx, fun he ↦ h (interior_subset he)⟩, rfl⟩
  · refine hi.mono ?_
    intro i hi'
    have hs' : (g '' s i ∩ t).Infinite := hi'
    refine (hs'.image (hfi.mono inter_subset_right)).mono ?_
    rintro _ ⟨_, ⟨⟨z, hz, rfl⟩, ht⟩, rfl⟩
    exact ⟨(hgf z).symm ▸ hz, mem_image_of_mem _ ht⟩

end TopologyByExample.Alpha
