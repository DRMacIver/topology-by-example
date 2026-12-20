/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesAtlasBase
import TopologyByExample.Operators.WedgeBlowUpCovering
import TopologyByExample.Theorems.WeakDimensionUnion

/-!
# Two copies of a space joined at prescribed points

The two closed embeddings cover the wedge. Push a countable decomposition into
zero-dimensional sets through both embeddings. For weak infinite dimensionality,
apply the countable union theorem to their ranges. A compact neighbourhood pulls
back along either closed embedding to a compact neighbourhood in the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.WedgeAt

open PolishSpaces

variable {X : Type*} [TopologicalSpace X] {a b : X}

/-- The wedge of two copies of a separable space is separable at any basepoints. -/
public theorem separableSpace_self [SeparableSpace X] : SeparableSpace (WedgeAt X X a b) :=
  separableSpace_iff.mpr ⟨inferInstance, inferInstance⟩

variable [T1Space X]

/-- Joining two copies at closed points preserves every bound on covering dimension. -/
public theorem coveringDimLe_self_iff (n : ℕ) :
    CoveringDimLe (WedgeAt X X a b) n ↔ CoveringDimLe X n :=
  (wedgeAt_coveringDimLe_iff isClosed_singleton isClosed_singleton n).trans and_self_iff

/-- Joining two copies preserves and reflects dimension at most one. -/
public theorem dimAtMostOne_self_iff :
    DimAtMostOneSpace (WedgeAt X X a b) ↔ DimAtMostOneSpace X :=
  ⟨fun ⟨h⟩ ↦ ⟨(coveringDimLe_self_iff 1).mp h⟩,
   fun ⟨h⟩ ↦ ⟨(coveringDimLe_self_iff 1).mpr h⟩⟩

/-- Joining two copies preserves and reflects finite dimensionality. -/
public theorem finiteDimensional_self_iff :
    FiniteDimensionalSpace (WedgeAt X X a b) ↔ FiniteDimensionalSpace X :=
  ⟨fun ⟨n, h⟩ ↦ ⟨n, (coveringDimLe_self_iff n).mp h⟩,
   fun ⟨n, h⟩ ↦ ⟨n, (coveringDimLe_self_iff n).mpr h⟩⟩

private theorem exists_cover_copies :
    ∃ f : ℕ → X → WedgeAt X X a b, (∀ n, IsClosedEmbedding (f n)) ∧
      (⋃ n, range (f n)) = univ := by
  let f (n : ℕ) : X → WedgeAt X X a b := if n = 0 then inl else inr
  refine ⟨f, fun n ↦ ?_, eq_univ_of_forall fun z ↦ ?_⟩
  · unfold f
    split
    · exact isClosedEmbedding_inl isClosed_singleton
    · exact isClosedEmbedding_inr isClosed_singleton
  · have hz : z ∈ range inl ∪ range inr := range_inl_union_range_inr.symm.subset (mem_univ z)
    exact mem_iUnion.mpr (hz.elim (fun h ↦ ⟨0, h⟩) (fun h ↦ ⟨1, h⟩))

/-- Joining two copies preserves and reflects countable dimensionality. -/
public theorem countableDimensional_self_iff :
    CountableDimensionalSpace (WedgeAt X X a b) ↔ CountableDimensionalSpace X := by
  obtain ⟨f, hf, hcov⟩ := exists_cover_copies (a := a) (b := b)
  constructor
  · intro _
    exact countableDimensionalSpace_of_isEmbedding (hf 0).isEmbedding
  intro h
  obtain ⟨U, hu, hz⟩ := h.out
  let V (p : ℕ × ℕ) := f p.1 '' U p.2
  refine ⟨fun k ↦ V (Nat.unpair k), eq_univ_of_forall fun z ↦ ?_, fun k ↦ ?_⟩
  · obtain ⟨i, x, rfl⟩ := mem_iUnion.mp (hcov.symm.subset (mem_univ z))
    obtain ⟨j, hx⟩ := mem_iUnion.mp (hu.symm.subset (mem_univ x))
    refine mem_iUnion.mpr ⟨Nat.pair i j, ?_⟩
    rw [Nat.unpair_pair]
    exact mem_image_of_mem _ hx
  · exact (Homeomorph.zeroDimensionalSpace_iff
      ((hf _).isEmbedding.homeomorphImage (U _))).mp (hz _)

/-- In a completely normal space, joining two copies preserves and reflects weak
infinite dimensionality. -/
public theorem weaklyInfiniteDimensional_self_iff [CompletelyNormalSpace X] :
    WeaklyInfiniteDimensionalSpace (WedgeAt X X a b) ↔ WeaklyInfiniteDimensionalSpace X := by
  obtain ⟨f, hf, hcov⟩ := exists_cover_copies (a := a) (b := b)
  constructor
  · intro _
    exact weaklyInfiniteDimensionalSpace_of_isClosedEmbedding (hf 0)
  intro h
  have : CompletelyNormalSpace (WedgeAt X X a b) :=
    (completelyNormalSpace_iff isClosed_singleton isClosed_singleton).mpr
      ⟨inferInstance, inferInstance⟩
  exact weaklyInfiniteDimensional_of_countable_union hcov fun n ↦
    (Homeomorph.weaklyInfiniteDimensionalSpace_iff (hf n).isEmbedding.toHomeomorph).mp h

/-- Joining two copies of a nowhere locally compact space preserves this property. -/
public theorem nowhereLocallyCompact_self [NowhereLocallyCompactSpace X] :
    NowhereLocallyCompactSpace (WedgeAt X X a b) := by
  obtain ⟨f, hf, hcov⟩ := exists_cover_copies (a := a) (b := b)
  rw [nowhereLocallyCompactSpace_iff_no_compact_nhds]
  rintro z ⟨K, hK, hc⟩
  obtain ⟨i, x, rfl⟩ := mem_iUnion.mp (hcov.symm.subset (mem_univ z))
  exact (nowhereLocallyCompactSpace_iff_no_compact_nhds.mp inferInstance) x
    ⟨f i ⁻¹' K, (hf i).continuous.continuousAt.preimage_mem_nhds hK,
      (hf i).isCompact_preimage hc⟩

end TopologyByExample.WedgeAt
