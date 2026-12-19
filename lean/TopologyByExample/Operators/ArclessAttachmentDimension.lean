/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ArclessAttachmentBase
import TopologyByExample.Theorems.CoveringDimCountableSum
import TopologyByExample.Theorems.WeakDimensionUnion

/-!
# Dimension of a space with countably many attached copies

The core and the attached copies are closed and cover the space. Thus every bound
on covering dimension holds exactly when it holds on both kinds of pieces. To obtain
countable dimension, enumerate the images of zero-dimensional pieces of the core and
of the copies. For weak infinite dimension, use the countable union theorem in the
metrizable attachment. All four properties pass back to the closed core.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.ArclessAttachment

open PolishSpaces

variable {X T : Type*} (d : ℕ → X) (r : ℕ → T)

private def piece : ℕ → Set (Space d r)
  | 0 => range (core d r)
  | n + 1 => range (leaf d r n)

private theorem iUnion_piece : (⋃ n, piece d r n) = univ := by
  apply eq_univ_of_forall
  intro z
  rcases core_or_leaf z with h | ⟨n, h⟩
  · exact mem_iUnion.mpr ⟨0, h⟩
  · exact mem_iUnion.mpr ⟨n + 1, h⟩

variable [TopologicalSpace X] [TopologicalSpace T] [MetrizableSpace X] [MetrizableSpace T]

/-- A covering dimension bound holds exactly when it holds on the core and the attached space. -/
public theorem coveringDimLe_iff (n : ℕ) :
    CoveringDimLe (Space d r) n ↔ CoveringDimLe X n ∧ CoveringDimLe T n := by
  constructor
  · exact fun h ↦ ⟨coveringDimLe_of_isClosedEmbedding (isClosedEmbedding_core d r) h,
      coveringDimLe_of_isClosedEmbedding (isClosedEmbedding_leaf d r 0) h⟩
  rintro ⟨hx, ht⟩
  refine coveringDimLe_of_iUnion_isClosed (piece d r) ?_ (iUnion_piece d r) ?_
  · rintro (_ | k)
    · exact (isClosedEmbedding_core d r).isClosed_range
    · exact (isClosedEmbedding_leaf d r k).isClosed_range
  · rintro (_ | k)
    · exact coveringDimLe_range (isClosedEmbedding_core d r).isEmbedding hx
    · exact coveringDimLe_range (isClosedEmbedding_leaf d r k).isEmbedding ht

variable [DimAtMostOneSpace T]

/-- Attaching copies of a space of dimension at most one preserves and reflects this bound. -/
public theorem dimAtMostOne_iff : DimAtMostOneSpace (Space d r) ↔ DimAtMostOneSpace X :=
  ⟨fun ⟨h⟩ ↦ ⟨((coveringDimLe_iff d r 1).mp h).1⟩,
   fun ⟨h⟩ ↦ ⟨(coveringDimLe_iff d r 1).mpr ⟨h, DimAtMostOneSpace.out⟩⟩⟩

/-- Attaching copies of a space of dimension at most one preserves and reflects finite dimension. -/
public theorem finiteDimensional_iff :
    FiniteDimensionalSpace (Space d r) ↔ FiniteDimensionalSpace X :=
  ⟨fun ⟨n, h⟩ ↦ ⟨n, ((coveringDimLe_iff d r n).mp h).1⟩,
   fun ⟨n, h⟩ ↦ ⟨max n 1, (coveringDimLe_iff d r (max n 1)).mpr
     ⟨h.mono (le_max_left ..), (DimAtMostOneSpace.out (X := T)).mono (le_max_right ..)⟩⟩⟩

variable [SecondCountableTopology T]

/-- Countable dimension is equivalent to countable dimension of the core. -/
public theorem countableDimensional_iff :
    CountableDimensionalSpace (Space d r) ↔ CountableDimensionalSpace X := by
  constructor
  · intro _
    exact countableDimensionalSpace_of_isEmbedding (isClosedEmbedding_core d r).isEmbedding
  intro h
  have ht : CountableDimensionalSpace T := dimAtMostOne_secondCountable_regular_countableDimensional
  obtain ⟨U, hu, huz⟩ := h.out
  obtain ⟨W, hw, hwz⟩ := ht.out
  let V : ℕ → ℕ → Set (Space d r)
    | 0, m => core d r '' U m
    | n + 1, m => leaf d r n '' W m
  have hz : ∀ n m, ZeroDimensionalSpace (V n m) := by
    rintro (_ | n) m
    · exact (Homeomorph.zeroDimensionalSpace_iff
        ((isClosedEmbedding_core d r).isEmbedding.homeomorphImage (U m))).mp (huz m)
    · exact (Homeomorph.zeroDimensionalSpace_iff
        ((isClosedEmbedding_leaf d r n).isEmbedding.homeomorphImage (W m))).mp (hwz m)
  refine ⟨fun k ↦ V (Nat.unpair k).1 (Nat.unpair k).2, eq_univ_of_forall fun z ↦ ?_,
    fun _ ↦ hz _ _⟩
  rcases core_or_leaf z with ⟨x, rfl⟩ | ⟨n, t, rfl⟩
  · obtain ⟨m, hm⟩ := mem_iUnion.mp (hu.symm.subset (mem_univ x))
    refine mem_iUnion.mpr ⟨Nat.pair 0 m, ?_⟩
    rw [Nat.unpair_pair]
    exact mem_image_of_mem _ hm
  · obtain ⟨m, hm⟩ := mem_iUnion.mp (hw.symm.subset (mem_univ t))
    refine mem_iUnion.mpr ⟨Nat.pair (n + 1) m, ?_⟩
    rw [Nat.unpair_pair]
    exact mem_image_of_mem _ hm

/-- Weak infinite dimension is equivalent to weak infinite dimension of the core. -/
public theorem weaklyInfiniteDimensional_iff :
    WeaklyInfiniteDimensionalSpace (Space d r) ↔ WeaklyInfiniteDimensionalSpace X := by
  constructor
  · intro _
    exact weaklyInfiniteDimensionalSpace_of_isClosedEmbedding (isClosedEmbedding_core d r)
  intro h
  have : CountableDimensionalSpace T := dimAtMostOne_secondCountable_regular_countableDimensional
  have ht : WeaklyInfiniteDimensionalSpace T :=
    countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional
  refine weaklyInfiniteDimensional_of_countable_union (iUnion_piece d r) ?_
  rintro (_ | n)
  · exact (Homeomorph.weaklyInfiniteDimensionalSpace_iff
      (isClosedEmbedding_core d r).isEmbedding.toHomeomorph).mp h
  · exact (Homeomorph.weaklyInfiniteDimensionalSpace_iff
      (isClosedEmbedding_leaf d r n).isEmbedding.toHomeomorph).mp ht

end TopologyByExample.ArclessAttachment
