/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
public import TopologyByExample.Spaces.ConcentricCircles
public import Mathlib.Topology.Compactification.OnePoint.Basic
import TopologyByExample.Operators.Sum
import TopologyByExample.Theorems.DuplicateCovering

/-!
# Dense countable unions of compact sets in duplicates and sums

Every dense set of the Alexandroff duplicate contains all the isolated outer points.
Its projection therefore covers the base. Adjoining an isolated point does not affect
this argument, while adjoining a compact summand preserves k-separability.

This file was written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.DuplicateK

open TkachukCpVol4

/-- The base with a compact summand is Tychonoff. -/
theorem left_t35 (X : Type) [TopologicalSpace X] [T35Space X] :
    T35Space (X ⊕ OnePoint (WithDiscreteTopology X)) := ⟨⟩

/-- The duplicate with an isolated point is Tychonoff. -/
theorem right_t35 (X : Type) [TopologicalSpace X] [T35Space X] :
    T35Space (AlexandroffDuplicate X ⊕ Unit) := by
  have : CompletelyRegularSpace (AlexandroffDuplicate X) :=
    AlexandroffDuplicate.completelyRegularSpace_iff.mpr inferInstance
  exact ⟨⟩

variable {X : Type} [TopologicalSpace X]

/-- Adjoin the whole compact summand to each member of the dense compact family. -/
theorem left_kSeparable (hk : IsKSeparable X) :
    IsKSeparable (X ⊕ OnePoint (WithDiscreteTopology X)) := by
  obtain ⟨K, hK, hd⟩ := hk
  let L (n : ℕ) : Set (X ⊕ OnePoint (WithDiscreteTopology X)) :=
    Sum.inl '' K n ∪ Sum.inr '' univ
  refine ⟨L, fun n ↦ ((hK n).image continuous_inl).union
    (isCompact_univ.image continuous_inr), ?_⟩
  rintro (x | y)
  · have hs : Sum.inl '' (⋃ n, K n) ⊆ ⋃ n, L n := by
      rintro _ ⟨a, ha, rfl⟩
      obtain ⟨n, hn⟩ := mem_iUnion.mp ha
      exact mem_iUnion.mpr ⟨n, Or.inl ⟨a, hn, rfl⟩⟩
    exact closure_mono hs (mem_closure_image continuous_inl.continuousAt (hd x))
  · exact subset_closure (mem_iUnion.mpr ⟨0, Or.inr ⟨y, mem_univ y, rfl⟩⟩)

/-- The isolated outer points force the base to be σ-compact. -/
theorem sigmaCompact_of_right_kSeparable (hk : IsKSeparable (AlexandroffDuplicate X ⊕ Unit)) :
    SigmaCompactSpace X := by
  obtain ⟨K, hK, hd⟩ := hk
  let L (n : ℕ) := AlexandroffDuplicate.fst '' (Sum.inl ⁻¹' K n)
  have hc (n : ℕ) : IsCompact (L n) :=
    (IsClosedEmbedding.inl.isCompact_preimage (hK n)).image AlexandroffDuplicate.continuous_fst
  apply SigmaCompactSpace_iff_exists_compact_covering.mpr
  refine ⟨L, hc, eq_univ_of_forall fun x ↦ ?_⟩
  have ho : IsOpen ({Sum.inl (AlexandroffDuplicate.outer x)} :
      Set (AlexandroffDuplicate X ⊕ Unit)) := by
    rw [← image_singleton]
    exact isOpenMap_inl _ (AlexandroffDuplicate.isOpen_singleton_outer x)
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hd.mem_of_isOpen_singleton ho)
  exact mem_iUnion.mpr ⟨n, AlexandroffDuplicate.outer x, hn, rfl⟩

/-- For countably compact noncompact bases this rules out k-separability on the right. -/
theorem right_not_kSeparable [CountablyCompactSpace X] (hn : ¬ CompactSpace X) :
    ¬ IsKSeparable (AlexandroffDuplicate X ⊕ Unit) := by
  intro hk
  have := sigmaCompact_of_right_kSeparable hk
  exact hn LindelofSpace.compactSpace

end TopologyByExample.OpenProblems.Solutions.DuplicateK
