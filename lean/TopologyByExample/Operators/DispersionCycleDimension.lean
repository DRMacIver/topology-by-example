/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DispersionCycleBase
public import TopologyByExample.Theorems.PolishSpacesAtlasBase
import TopologyByExample.Operators.WedgeBlowUpCovering
import TopologyByExample.Theorems.WeakDimensionUnion

/-!
# A third copy attached to a cycle

Attach another copy at one junction of the cycle. The wedge formula for covering dimension
reduces each bound to the corresponding bounds on the cycle and the extra copy. The three
closed copies cover the space, so compact neighbourhoods pull back to compact neighbourhoods
in the original space. The same cover lets us transport zero-dimensional pieces and apply
the union theorem for weak infinite dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.DispersionCycle.Pair

open PolishSpaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {a b : X} {f g : X → Y}

/-- A cycle with a third copy attached is separable when the original space is. -/
public theorem wedge_separable (h : Pair a b f g) (c : X) [SeparableSpace X] :
    SeparableSpace (WedgeAt Y X (f a) c) :=
  WedgeAt.separableSpace_iff.mpr ⟨h.separable, inferInstance⟩

variable [IsCompletelyMetrizableSpace X] [IsCompletelyMetrizableSpace Y]

private theorem wedge_closed_cover (h : Pair a b f g) (c : X) :
    ∃ p : ℕ → X → WedgeAt Y X (f a) c, (∀ i, IsClosedEmbedding (p i)) ∧
      (⋃ i, range (p i)) = univ := by
  let p (i : ℕ) : X → WedgeAt Y X (f a) c :=
    if i = 0 then WedgeAt.inr else if i = 1 then WedgeAt.inl ∘ f else WedgeAt.inl ∘ g
  refine ⟨p, fun i ↦ ?_, eq_univ_of_forall fun z ↦ ?_⟩
  · unfold p
    split
    · exact WedgeAt.isClosedEmbedding_inr isClosed_singleton
    split
    · exact (WedgeAt.isClosedEmbedding_inl isClosed_singleton).comp h.left
    · exact (WedgeAt.isClosedEmbedding_inl isClosed_singleton).comp h.right
  · have hz : z ∈ range WedgeAt.inl ∪ range WedgeAt.inr :=
      WedgeAt.range_inl_union_range_inr.symm.subset (mem_univ z)
    apply mem_iUnion.mpr
    rcases hz with ⟨y, rfl⟩ | hx
    · rcases h.cover.symm.subset (mem_univ y) with ⟨x, rfl⟩ | ⟨x, rfl⟩
      · exact ⟨1, x, rfl⟩
      · exact ⟨2, x, rfl⟩
    · exact ⟨0, hx⟩

/-- Attaching the third copy preserves nowhere local compactness. -/
public theorem wedge_nowhere (h : Pair a b f g) (c : X) [NowhereLocallyCompactSpace X] :
    NowhereLocallyCompactSpace (WedgeAt Y X (f a) c) := by
  obtain ⟨p, hp, hcov⟩ := h.wedge_closed_cover c
  rw [nowhereLocallyCompactSpace_iff_no_compact_nhds]
  rintro z ⟨K, hk, hc⟩
  obtain ⟨i, x, rfl⟩ := mem_iUnion.mp (hcov.symm.subset (mem_univ z))
  exact (nowhereLocallyCompactSpace_iff_no_compact_nhds.mp inferInstance) x
    ⟨p i ⁻¹' K, (hp i).continuous.continuousAt.preimage_mem_nhds hk,
      (hp i).isCompact_preimage hc⟩

private theorem wedge_coveringDimLe (h : Pair a b f g) (c : X) (n : ℕ) :
    CoveringDimLe (WedgeAt Y X (f a) c) n ↔ CoveringDimLe X n := by
  rw [wedgeAt_coveringDimLe_iff isClosed_singleton isClosed_singleton, h.coveringDimLe,
    and_self_iff]

/-- The cycle with a third copy attached preserves and reflects dimension at most one. -/
public theorem wedge_dimAtMostOne (h : Pair a b f g) (c : X) :
    DimAtMostOneSpace (WedgeAt Y X (f a) c) ↔ DimAtMostOneSpace X :=
  ⟨fun ⟨hd⟩ ↦ ⟨(h.wedge_coveringDimLe c 1).mp hd⟩,
   fun ⟨hd⟩ ↦ ⟨(h.wedge_coveringDimLe c 1).mpr hd⟩⟩

/-- The cycle with a third copy attached preserves and reflects finite dimensionality. -/
public theorem wedge_finiteDimensional (h : Pair a b f g) (c : X) :
    FiniteDimensionalSpace (WedgeAt Y X (f a) c) ↔ FiniteDimensionalSpace X :=
  ⟨fun ⟨n, hd⟩ ↦ ⟨n, (h.wedge_coveringDimLe c n).mp hd⟩,
   fun ⟨n, hd⟩ ↦ ⟨n, (h.wedge_coveringDimLe c n).mpr hd⟩⟩

/-- The cycle with a third copy attached preserves and reflects countable dimensionality. -/
public theorem wedge_countableDimensional (h : Pair a b f g) (c : X) :
    CountableDimensionalSpace (WedgeAt Y X (f a) c) ↔ CountableDimensionalSpace X := by
  obtain ⟨p, hp, hcov⟩ := h.wedge_closed_cover c
  constructor
  · intro _
    exact countableDimensionalSpace_of_isEmbedding (hp 0).isEmbedding
  intro hd
  obtain ⟨U, hu, hz⟩ := hd.out
  let V (q : ℕ × ℕ) := p q.1 '' U q.2
  refine ⟨fun k ↦ V (Nat.unpair k), eq_univ_of_forall fun z ↦ ?_, fun k ↦ ?_⟩
  · obtain ⟨i, x, rfl⟩ := mem_iUnion.mp (hcov.symm.subset (mem_univ z))
    obtain ⟨j, hx⟩ := mem_iUnion.mp (hu.symm.subset (mem_univ x))
    refine mem_iUnion.mpr ⟨Nat.pair i j, ?_⟩
    rw [Nat.unpair_pair]
    exact mem_image_of_mem _ hx
  · exact (Homeomorph.zeroDimensionalSpace_iff
      ((hp _).isEmbedding.homeomorphImage (U _))).mp (hz _)

/-- The cycle with a third copy attached preserves and reflects weak infinite dimension. -/
public theorem wedge_weaklyInfiniteDimensional (h : Pair a b f g) (c : X) :
    WeaklyInfiniteDimensionalSpace (WedgeAt Y X (f a) c) ↔ WeaklyInfiniteDimensionalSpace X := by
  obtain ⟨p, hp, hcov⟩ := h.wedge_closed_cover c
  constructor
  · intro _
    exact weaklyInfiniteDimensionalSpace_of_isClosedEmbedding (hp 0)
  intro hd
  have : CompletelyNormalSpace (WedgeAt Y X (f a) c) :=
    (WedgeAt.completelyNormalSpace_iff isClosed_singleton isClosed_singleton).mpr
      ⟨inferInstance, inferInstance⟩
  exact weaklyInfiniteDimensional_of_countable_union hcov fun n ↦
    (Homeomorph.weaklyInfiniteDimensionalSpace_iff (hp n).isEmbedding.toHomeomorph).mp hd

end TopologyByExample.DispersionCycle.Pair
