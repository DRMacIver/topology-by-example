/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.Product
public import TopologyByExample.Theorems.CompactBoundedProducts
public import TopologyByExample.Theorems.Subspaces.Dense
import Mathlib.Tactic.TypeStar

/-!
# An ordinal plank with a successor edge

Attach to the square of the first uncountable ordinal the top
points of the vertical lines over successor ordinals. The resulting
space is open in the full plank, and the square remains dense.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace OnePoint

namespace TopologyByExample.SuccessorEdgePlank


/-- The open part of the plank together with the top points at successors. -/
def carrier : Set (OmegaOne × OnePoint OmegaOne) :=
  {p | p.2 ≠ ∞ ∨ p.1 ∈ range Order.succ}

/-- The plank with the edge restricted to successor ordinals. -/
abbrev Space := ↥carrier

/-- A successor in the first factor is an isolated point. -/
theorem open_succ (a : OmegaOne) : IsOpen ({Order.succ a} : Set OmegaOne) := by
  have : ({Order.succ a} : Set OmegaOne) = Ioi a ∩ Iic (Order.succ a) := by
    ext b
    simp only [mem_singleton_iff, mem_inter_iff, mem_Ioi, mem_Iic, ← Order.succ_le_iff]
    exact ⟨fun h ↦ ⟨h.ge, h.le⟩, fun h ↦ le_antisymm h.2 h.1⟩
  rw [this]
  exact isOpen_Ioi.inter (OmegaOne.isOpen_Iic _)

/-- The plank is an open subspace of the ordinary product. -/
theorem isOpen_carrier : IsOpen carrier := by
  have hs : IsOpen (range (Order.succ : OmegaOne → OmegaOne)) := by
    apply isOpen_iff_forall_mem_open.mpr
    rintro _ ⟨a, rfl⟩
    exact ⟨_, singleton_subset_iff.mpr (mem_range_self a), open_succ a, rfl⟩
  exact (isClosed_singleton.isOpen_compl.preimage continuous_snd).union
    (hs.preimage continuous_fst)

/-- Local compactness comes from the open inclusion. -/
theorem locallyCompact : LocallyCompactSpace Space :=
  isOpen_carrier.isOpenEmbedding_subtypeVal.locallyCompactSpace

/-- A clopen base restricts from the product. -/
theorem zeroDimensional : ZeroDimensionalSpace Space :=
  zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal

/-- The subspace of the product of two scattered spaces is scattered. -/
theorem scattered : ScatteredSpace Space := by
  have : ScatteredSpace OmegaOne := OmegaOne.scatteredSpace
  exact ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal

/-- The top point at a given successor. -/
def tip (a : OmegaOne) : Space := ⟨(Order.succ a, ∞), Or.inr (mem_range_self a)⟩

/-- Different successors give different top points. -/
theorem tip_injective : Function.Injective tip :=
  fun _ _ h ↦ Order.succ_injective (congrArg (fun p ↦ p.val.1) h)

instance : Nontrivial Space := tip_injective.nontrivial

/-- The ordinary ordinal square included in the plank. -/
def square (p : OmegaOne × OmegaOne) : Space := ⟨(p.1, ↑p.2), Or.inl (coe_ne_infty _)⟩

/-- Continuity of the inclusion of the square. -/
theorem continuous_square : Continuous square :=
  (continuous_fst.prodMk (continuous_coe.comp continuous_snd)).subtype_mk _

/-- The ordinal square is dense. -/
theorem dense_square : DenseRange square := by
  rw [DenseRange, Subtype.dense_iff, ← range_comp]
  have hd := (Function.surjective_id.denseRange (α := OmegaOne)).prodMap
    (OnePoint.denseRange_coe (X := OmegaOne))
  intro p _
  exact hd p

/-- Every sequence of nonempty open sets admits a compact transversal. -/
theorem compactBounded : CompactBoundedSpace Space := by
  have h : CompactBoundedSpace OmegaOne := .of_omegaBounded OmegaOne.omegaBounded
  exact (h.prod h).dense_image continuous_square dense_square

/-- Countable pracompactness follows from the dense ordinal square. -/
theorem countablyPracompact : CountablyPracompactSpace Space := by
  have h : CountablyPracompactSpace (OmegaOne × OmegaOne) := .of_countablyCompact
  exact h.dense_image continuous_square dense_square

/-- Selections made in the square have convergent subsequences. -/
theorem selectivelySequentially : SelectivelySequentiallyPseudocompactSpace Space := by
  have h : SelectivelySequentiallyPseudocompactSpace (OmegaOne × OmegaOne) := .of_seqCompact
  exact h.dense_image continuous_square dense_square

end TopologyByExample.SuccessorEdgePlank
