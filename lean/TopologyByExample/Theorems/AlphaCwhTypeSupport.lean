/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCwhTypeCovers
public import TopologyByExample.Theorems.AlphaOneKernelSelection
public import TopologyByExample.Theorems.AlphaTypeOneTests
public import TopologyByExample.Theorems.ArtinianProductClosed
public import TopologyByExample.Theorems.DowkerTransfers
public import TopologyByExample.Theorems.PointwiseTypeCriteria
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Closed separable supports in the one-point compactification

Close up the ordinary points of a countable set. The resulting subspace
is a Lindelöf collectionwise Hausdorff D-space of pointwise countable
type. Paracompactness there gives Fréchet selection at infinity and
turns the fourth α-property into a countable character condition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OnePointTests

open Alpha

variable {X : Type*} [TopologicalSpace X]

/-- The one-point construction preserves closed embeddings. -/
theorem map_closed_embedding {Y : Type*} [TopologicalSpace Y] {f : X → Y}
    (hf : IsClosedEmbedding f) : IsClosedEmbedding (OnePoint.map f) := by
  have hi : Function.Injective (OnePoint.map f) := Option.map_injective hf.injective
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap ?_ hi ?_
  · refine continuous_def.mpr fun U hu ↦ OnePoint.isOpen_def.mpr ⟨fun h ↦ ?_, ?_⟩
    · exact hf.isProperMap.isCompact_preimage ((OnePoint.isOpen_def.mp hu).1 h)
    exact ((OnePoint.isOpen_def.mp hu).2).preimage hf.continuous
  intro S hs
  have hm : ((↑) : Y → OnePoint Y) ⁻¹' (OnePoint.map f '' S) =
      f '' (((↑) : X → OnePoint X) ⁻¹' S) := by
    ext y
    constructor
    · rintro ⟨(_ | x), hx, h⟩
      · exact (coe_ne_infty y h.symm).elim
      exact ⟨x, hx, coe_injective h⟩
    rintro ⟨x, hx, rfl⟩
    exact ⟨↑x, hx, rfl⟩
  by_cases h : ∞ ∈ S
  · have hh : ∞ ∈ OnePoint.map f '' S := ⟨∞, h, rfl⟩
    rw [isClosed_iff_of_mem hh, hm]
    exact hf.isClosedMap _ ((isClosed_iff_of_mem h).mp hs)
  have hn : ∞ ∉ OnePoint.map f '' S := by
    rintro ⟨x, hx, he⟩
    exact h ((show x = ∞ from hi he) ▸ hx)
  rw [isClosed_iff_of_notMem hn, hm]
  obtain ⟨hc, hk⟩ := (isClosed_iff_of_notMem h).mp hs
  exact ⟨hf.isClosedMap _ hc, hk.image hf.continuous⟩

variable [CollectionwiseHausdorffSpace X]

/-- Work on the closure of the ordinary part of the countable set. -/
theorem support_dSpace (hd : VanDouwenDSpace X) (hp : PointwiseCountableType X)
    (S : Set (OnePoint X)) (hs : S.Countable) :
    (∞ ∈ closure S → ∞ ∈ seqClosure S) ∧
    (Space .four (OnePoint X) → (𝓝[S] ∞).IsCountablyGenerated) := by
  let C := ((↑) : X → OnePoint X) ⁻¹' S
  let Y := closure C
  have hv : IsClosedEmbedding (Subtype.val : Y → X) := isClosed_closure.isClosedEmbedding_subtypeVal
  have : CollectionwiseHausdorffSpace Y := CollectionwiseHausdorffSpace.of_closedEmbedding hv
  have : LindelofSpace Y :=
    isLindelof_iff_lindelofSpace.mp (lindelof_closure_dSpace hd C (hs.preimage coe_injective))
  have hdY := hd.of_closedEmbedding hv
  have hpY := hp.preimage hv.isProperMap
  have := CollectionwiseHausdorffSpace.paracompact_type_dSpace hpY hdY
  let j := OnePoint.map (Subtype.val : Y → X)
  have he : IsClosedEmbedding j := map_closed_embedding hv
  have hj : j '' (j ⁻¹' S) = S := by
    apply image_preimage_eq_of_subset
    rintro (_ | x) hx
    · exact ⟨∞, rfl⟩
    exact ⟨↑(⟨x, subset_closure hx⟩ : Y), rfl⟩
  constructor
  · intro h
    have hc : ∞ ∈ closure (j ⁻¹' S) := by
      rw [he.isEmbedding.closure_eq_preimage_closure_image, hj]
      exact h
    obtain ⟨u, hu, ht⟩ := escape_onePoint (.inl inferInstance)
      (fun _ ↦ hdY.compact_of_countablyCompact) hc
    exact ⟨j ∘ u, hu, (he.continuous.tendsto ∞).comp ht⟩
  intro _
  have := (onePoint_d hdY (.inl inferInstance)).2 hpY (Alpha.of_embedding he.isEmbedding)
  have := trace_dSpace hdY _ (hs.preimage he.injective)
  have hm := he.isEmbedding.map_nhdsWithin_eq (j ⁻¹' S) ∞
  rw [hj] at hm
  change (𝓝[S] (j ∞)).IsCountablyGenerated
  rw [← hm]
  infer_instance

end TopologyByExample.OnePointTests
