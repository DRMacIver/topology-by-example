/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OnePointCompactlyGenerated
public import TopologyByExample.Theorems.WeakOnePoint
public import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Relative compactness and tightness at infinity

For a space of countable tightness, the new point is countably tight precisely when
relative compactness can be tested on countable subsets. Sequential compactness of the
original noncompact space prevents sequentiality of the compactification.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter OnePoint
namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X]

theorem infty_notMem_closure_image_iff {S : Set X} :
    ∞ ∉ closure (((↑) : X → OnePoint X) '' S) ↔ IsCompact (closure S) := by
  constructor
  · intro h
    have hc := ((isClosed_iff_of_notMem h).mp isClosed_closure).2
    rw [← isOpenEmbedding_coe.isEmbedding.closure_eq_preimage_closure_image] at hc
    exact hc
  · intro h
    have hc := isClosed_image_coe.mpr ⟨isClosed_closure, h⟩
    exact fun hx ↦ infty_notMem_image_coe (closure_minimal (image_mono subset_closure) hc hx)

/-- A compactness test at infinity for the one-point compactification. -/
theorem countablyTightSpace_onePoint_iff [CountablyTightSpace X] :
    CountablyTightSpace (OnePoint X) ↔
    ∀ S : Set X, (∀ C ⊆ S, C.Countable → IsCompact (closure C)) → IsCompact (closure S) := by
  let j : X → OnePoint X := (↑)
  constructor
  · intro h S hS
    apply infty_notMem_closure_image_iff.mp
    intro hx
    obtain ⟨C, hC, hc, hm⟩ := h.out _ _ hx
    have hi : j ⁻¹' C ⊆ S := (preimage_mono hC).trans (preimage_image_eq _ coe_injective).le
    have ht := infty_notMem_closure_image_iff.mpr (hS _ hi (hc.preimage coe_injective))
    apply ht
    rwa [image_preimage_eq_of_subset (hC.trans (image_subset_range _ _))]
  · intro h
    constructor
    intro A x hx
    by_cases ha : x ∈ A
    · exact ⟨{x}, singleton_subset_iff.mpr ha, countable_singleton x, subset_closure rfl⟩
    induction x using OnePoint.rec with
    | coe x =>
      have ht : x ∈ closure (j ⁻¹' A) := by
        rw [← isOpenEmbedding_coe.isOpenMap.preimage_closure_eq_closure_preimage
          continuous_coe]
        exact hx
      obtain ⟨C, hC, hc, hm⟩ := CountablyTightSpace.out _ _ ht
      exact ⟨j '' C, image_subset_iff.mpr hC, hc.image _,
        image_closure_subset_closure_image continuous_coe (mem_image_of_mem _ hm)⟩
    | infty =>
      by_contra! hn
      have ht : IsCompact (closure (j ⁻¹' A)) := by
        apply h
        intro C hC hc
        exact infty_notMem_closure_image_iff.mp (hn _ (image_subset_iff.mpr hC) (hc.image _))
      apply infty_notMem_closure_image_iff.mpr ht
      have hsub : A ⊆ range j := by
        intro z hz
        induction z using OnePoint.rec with
        | coe y => exact mem_range_self y
        | infty => exact (ha hz).elim
      rwa [image_preimage_eq_of_subset hsub]

/-- The old space is sequentially closed but not closed. -/
theorem not_sequentialSpace_onePoint_of_seqCompactSpace [KCSpace X] [SeqCompactSpace X]
    (hn : ¬CompactSpace X) : ¬SequentialSpace (OnePoint X) := by
  intro hs
  have : NoncompactSpace X := not_compactSpace_iff.mp hn
  let j : X → OnePoint X := (↑)
  have hc : IsSeqClosed (range j) := by
    intro u y hu hy
    choose v hv using hu
    obtain ⟨x, -, f, hf, ht⟩ := isSeqCompact_univ (x := v) (fun _ ↦ mem_univ _)
    have h : Tendsto (j ∘ v ∘ f) atTop (𝓝 (j x)) := (continuous_coe.tendsto x).comp ht
    rw [← Function.comp_assoc, show j ∘ v = u from funext hv] at h
    exact ⟨x, (uniqueSequentialLimitsSpace_onePoint_of_kcSpace (X := X)).eq_of_tendsto h
      (hy.comp hf.tendsto_atTop)⟩
  have hx : (∞ : OnePoint X) ∈ closure (range j) := denseRange_coe _
  rw [hc.isClosed.closure_eq] at hx
  exact infty_notMem_range_coe hx

end TopologyByExample
