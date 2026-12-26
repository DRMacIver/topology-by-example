/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DenseSetExtensions
public import TopologyByExample.Theorems.DenseSetStructure
public import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Tactic.TypeStar

/-!
# One-point compactification and density

No separation assumptions are used. To test the nodec condition on the
compactification it suffices to test whether all nowhere dense sets of the
original space are closed and finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology OnePoint

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem isolated_infty [CompactSpace X] : IsOpen ({∞} : Set (OnePoint X)) := by
  rw [isOpen_iff_of_mem (mem_singleton _), coe_preimage_infty, compl_empty]
  exact ⟨isClosed_univ, isCompact_univ⟩

/-- Isolated points are dense in a one-point compactification iff they were dense originally. -/
theorem DenseIsolatedPoints.onePoint_iff :
    DenseIsolatedPoints (OnePoint X) ↔ DenseIsolatedPoints X := by
  refine ⟨of_isOpenEmbedding isOpenEmbedding_coe, fun h ↦ ?_⟩
  by_cases hc : CompactSpace X
  · intro z
    cases z with
    | infty => exact subset_closure isolated_infty
    | coe x =>
      apply closure_mono _ (image_closure_subset_closure_image continuous_coe ⟨x, h x, rfl⟩)
      rintro _ ⟨y, hy, rfl⟩
      change IsOpen ({(y : OnePoint X)} : Set (OnePoint X))
      rw [← image_singleton]
      exact isOpen_image_coe.mpr hy
  have := not_compactSpace_iff.mp hc
  exact h.map continuous_coe isOpenMap_coe denseRange_coe

/-- A one-point compactification is resolvable precisely for a noncompact resolvable base. -/
theorem ResolvableSpace.onePoint_iff :
    ResolvableSpace (OnePoint X) ↔ ResolvableSpace X ∧ ¬ CompactSpace X := by
  refine ⟨fun h ↦ ⟨h.of_isOpenMap isOpenMap_coe, fun _ ↦
    h.no_isolated ⟨∞, isolated_infty⟩⟩, ?_⟩
  rintro ⟨h, hn⟩
  have := not_compactSpace_iff.mp hn
  exact h.map coe_injective continuous_coe denseRange_coe

/-- Every closed singleton stays closed in the one-point compactification. -/
theorem THalfSpace.onePoint_iff : THalfSpace (OnePoint X) ↔ THalfSpace X := by
  refine ⟨of_injective coe_injective continuous_coe, fun h z ↦ ?_⟩
  cases z with
  | infty => exact Or.inr isClosed_infty
  | coe x =>
    rw [← image_singleton, isOpen_image_coe, isClosed_image_coe]
    exact (h x).imp_right fun hx ↦ ⟨hx, isCompact_singleton⟩

private theorem closed_of_finite_trace {A : Set (OnePoint X)}
    (hc : IsClosed (((↑) : X → OnePoint X) ⁻¹' A))
    (hf : (((↑) : X → OnePoint X) ⁻¹' A).Finite) : IsClosed A := by
  by_cases hi : ∞ ∈ A
  · exact (isClosed_iff_of_mem hi).mpr hc
  exact (isClosed_iff_of_notMem hi).mpr ⟨hc, hf.isCompact⟩

/-- The exact criterion on nowhere dense subsets for a one-point compactification to be nodec. -/
theorem NodecSpace.onePoint_iff : NodecSpace (OnePoint X) ↔
    ∀ A : Set X, IsNowhereDense A → IsClosed A ∧ A.Finite := by
  constructor
  · intro h A ha
    have hx := h.of_isEmbedding isOpenEmbedding_coe.isEmbedding
    have hi := isOpenEmbedding_coe.isEmbedding.isInducing.isNowhereDense_image ha
    obtain ⟨hc, hk⟩ := isClosed_image_coe.mp (h _ hi)
    exact ⟨hc, hk.finite (iff_discrete.mp hx _ ha)⟩
  intro h A ha
  have hn : IsNowhereDense (((↑) : X → OnePoint X) ⁻¹' A) := by
    rw [IsNowhereDense, ← isOpenMap_coe.preimage_closure_eq_closure_preimage continuous_coe,
      ← isOpenMap_coe.preimage_interior_eq_interior_preimage continuous_coe,
      show interior (closure A) = ∅ from ha, preimage_empty]
  exact closed_of_finite_trace (h _ hn).1 (h _ hn).2

/-- The nodec property of the compactification descends to the original space. -/
theorem NodecSpace.of_onePoint : NodecSpace (OnePoint X) → NodecSpace X :=
  of_isEmbedding isOpenEmbedding_coe.isEmbedding

/-- Compact nodec spaces have nodec one-point compactifications. -/
theorem NodecSpace.onePoint_compact : NodecSpace X → CompactSpace X → NodecSpace (OnePoint X) :=
  fun h _ ↦ onePoint_iff.mpr fun A ha ↦ ⟨h A ha, (h A ha).isCompact.finite
    (iff_discrete.mp h _ ha)⟩

/-- Submaximality of the base and the nodec property of the compactification are sufficient. -/
theorem SubmaximalSpace.onePoint_iff : SubmaximalSpace (OnePoint X) ↔
    SubmaximalSpace X ∧ NodecSpace (OnePoint X) := by
  refine ⟨fun h ↦ ⟨h.of_isEmbedding isOpenEmbedding_coe.isEmbedding, h.nodec⟩, ?_⟩
  rintro ⟨hs, hn⟩
  refine iff_empty_interior.mpr fun A ha ↦ ?_
  have he : interior (((↑) : X → OnePoint X) ⁻¹' A) = ∅ := by
    rw [← isOpenMap_coe.preimage_interior_eq_interior_preimage continuous_coe, ha, preimage_empty]
  have hc := iff_empty_interior.mp hs _ he
  exact closed_of_finite_trace hc ((NodecSpace.onePoint_iff.mp hn _ (by
    rw [IsNowhereDense, hc.closure_eq, he])).2)

/-- A partition topology has no nonempty nowhere dense sets. -/
theorem NodecSpace.onePoint_partition :
    PartitionTopologySpace X → NodecSpace (OnePoint X) := by
  intro h
  refine onePoint_iff.mpr fun A ha ↦ ?_
  rw [PartitionTopologySpace.empty_of_nowhereDense ha]
  exact ⟨isClosed_empty, finite_empty⟩

end TopologyByExample
