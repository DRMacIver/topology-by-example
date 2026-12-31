/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaWRegularCovers
public import TopologyByExample.Theorems.AlphaCwhTypeSupport
import TopologyByExample.Theorems.ClosedRefinements
import TopologyByExample.Theorems.LeafBundle026

/-!
# Selection on separable closed subspaces of W-spaces

Assume that every point has a closed specialisation. In a collectionwise
Hausdorff W-space every Lindelöf closed subspace is paracompact.
Apply this to the closure of a countable witness at infinity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.WSpace

open OnePointTests Alpha CollectionwiseHausdorffSpace

variable {X : Type*} [TopologicalSpace X]

/-- Closed specialisations remain available in a closed subspace. -/
private theorem closed_points_in
    (pts : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X))
    {Y : Set X} (hy : IsClosed Y) (x : Y) :
    ∃ p ∈ closure ({x} : Set Y), IsClosed ({p} : Set Y) := by
  obtain ⟨p, hp, hc⟩ := pts x.val
  let y : Y := ⟨p, closure_minimal (singleton_subset_iff.mpr x.property) hy hp⟩
  refine ⟨y, ?_, ?_⟩
  · rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image, image_singleton]
    exact hp
  rw [← preimage_image_eq ({y} : Set Y) Subtype.val_injective, image_singleton]
  exact hc.preimage continuous_subtypeVal

variable [WSpace X] [CollectionwiseHausdorffSpace X]

/-- Countably tight closure at infinity reduces the Fréchet property to
the case of a Lindelöf support. -/
theorem frechet_support
    (pts : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X))
    (hl : ∀ C : Set X, C.Countable → IsLindelof (closure C))
    (ht : CountablyTightSpace (OnePoint X)) : FrechetUrysohnSpace (OnePoint X) := by
  have := frechet (X := X)
  apply frechet_onePoint_of_escape
  intro A ha
  obtain ⟨S, hs, hc, hh⟩ := ht.out A ∞ ha
  let C := ((↑) : X → OnePoint X) ⁻¹' S
  let Y := closure C
  have hv : IsClosedEmbedding (Subtype.val : Y → X) := isClosed_closure.isClosedEmbedding_subtypeVal
  have : CollectionwiseHausdorffSpace Y := CollectionwiseHausdorffSpace.of_closedEmbedding hv
  have : WSpace Y := of_inducing hv.isInducing
  have : LindelofSpace Y := isLindelof_iff_lindelofSpace.mp (hl C (hc.preimage coe_injective))
  have : ParacompactSpace Y := para_of_almost (closed_points_in pts isClosed_closure)
    AlmostLindelofSpace.of_lindelof
  let j := OnePoint.map (Subtype.val : Y → X)
  have he : IsClosedEmbedding j := map_closed_embedding hv
  have hj : j '' (j ⁻¹' S) = S := by
    apply image_preimage_eq_of_subset
    rintro (_ | x) hx
    · exact ⟨∞, rfl⟩
    exact ⟨↑(⟨x, subset_closure hx⟩ : Y), rfl⟩
  have hacc : ∞ ∈ closure (j ⁻¹' S) := by
    rw [he.isEmbedding.closure_eq_preimage_closure_image, hj]
    exact hh
  obtain ⟨u, hu, hu'⟩ := escape_onePoint (.inl inferInstance)
    (fun _ hf ↦ hf.isLindelof.isCompact) hacc
  exact ⟨j ∘ u, fun n ↦ hs (hu n), (he.continuous.tendsto ∞).comp hu'⟩

/-- Closed discrete kernels in separable closed subspaces are countable. -/
theorem frechet_dSpace (hd : VanDouwenDSpace X) : FrechetUrysohnSpace (OnePoint X) := by
  have := frechet (X := X)
  exact frechet_support (ClosureCriteria.dSpace hd).pts (lindelof_closure_dSpace hd)
    ((transfers_d hd).tight CompactHausdorff.sequential_countablyTight)

/-- A point-countable open refinement on a separable space has only
countably many nonempty members. -/
theorem frechet_meta [MetaLindelofSpace X]
    (pts : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X)) :
    FrechetUrysohnSpace (OnePoint X) := by
  have := frechet (X := X)
  refine frechet_support pts (fun C hc ↦ ?_)
    (transfers_meta.tight CompactHausdorff.sequential_countablyTight)
  have := hc.to_subtype
  have : SeparableSpace (closure C) := SeparableSpace.of_denseRange
    (inclusion (subset_closure : C ⊆ closure C)) ((denseRange_inclusion_iff _).mpr Subset.rfl)
  have : MetaLindelofSpace (closure C) :=
    isClosed_closure.isClosedEmbedding_subtypeVal.metaLindelofSpace
  exact isLindelof_iff_lindelofSpace.mpr Refinements.lindelof_of_meta_separable

/-- Countable extent suffices for the Lindelöf conclusion on the
submetacompact supports. -/
theorem frechet_submeta [SubmetacompactSpace X]
    (pts : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X)) :
    FrechetUrysohnSpace (OnePoint X) := by
  have := frechet (X := X)
  refine frechet_support pts (fun C hc ↦ ?_)
    (transfers_submeta.tight CompactHausdorff.sequential_countablyTight)
  have hv : IsClosedEmbedding (Subtype.val : closure C → X) :=
    isClosed_closure.isClosedEmbedding_subtypeVal
  have : CollectionwiseHausdorffSpace (closure C) :=
    CollectionwiseHausdorffSpace.of_closedEmbedding hv
  have := hc.to_subtype
  have : SeparableSpace (closure C) := SeparableSpace.of_denseRange
    (inclusion (subset_closure : C ⊆ closure C)) ((denseRange_inclusion_iff _).mpr Subset.rfl)
  have : SubmetacompactSpace (closure C) := hv.submetacompactSpace
  apply isLindelof_iff_lindelofSpace.mpr
  apply lindelof_of_submetacompact_countableExtent_closedPoints countable_empty
  · intro x
    obtain ⟨p, hp, hc⟩ := closed_points_in pts isClosed_closure x
    exact ⟨p, hp, Or.inl hc⟩
  exact countableExtent_of_collectionwiseHausdorff fun _ ho hd ↦
    hd.countable_of_isOpen (fun _ h ↦ (ho _ h).1) (fun _ h ↦ (ho _ h).2)

end TopologyByExample.WSpace
