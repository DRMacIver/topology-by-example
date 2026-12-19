/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkerSpaceDim
import TopologyByExample.Theorems.CoveringDimCountableSum
import TopologyByExample.Theorems.WeakDimensionUnion

/-!
# Dimension bounds for the marked railway tree

The copy of the base in the root is closed. Its complement is a countable union
of closed sets, each covered by the traces of two zero-dimensional sets from
the tree with the root reduced to its attachment points. Hence each of these
closed sets has dimension at most one. The countable closed sum theorem gives
every positive covering dimension bound of the base on the whole tree. The
same decomposition also preserves weak infinite dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.MarkerSpace

open PolishSpaces

variable (Z : Type*) [TopologicalSpace Z] [IsCompletelyMetrizableSpace Z] [SeparableSpace Z]
  [Infinite Z]

private theorem dimAtMostOne_of_avoids_root {F : Set (W Z)} (hf : F ⊆ (range (rootEmb Z))ᶜ) :
    DimAtMostOneSpace F := by
  obtain ⟨A, B, hab, ha, hb⟩ := exists_cover_carrierR Z
  let U := (Subtype.val : W Z → _) ⁻¹' A
  let V := (Subtype.val : W Z → _) ⁻¹' B
  have hu : ZeroDimensionalSpace U := zeroDimensionalSpace_preimage ha fun _ h ↦ h.2
  have hv : ZeroDimensionalSpace V := zeroDimensionalSpace_preimage hb fun _ h ↦ h.2
  have : ZeroDimensionalSpace ((Subtype.val : F → W Z) ⁻¹' U) :=
    zeroDimensionalSpace_preimage hu fun _ h ↦ h.2
  have : ZeroDimensionalSpace ((Subtype.val : F → W Z) ⁻¹' V) :=
    zeroDimensionalSpace_preimage hv fun _ h ↦ h.2
  refine dimAtMostOne_of_union_two_zeroDimensional (Subtype.val ⁻¹' U) (Subtype.val ⁻¹' V) ?_
  apply eq_univ_of_forall
  intro x
  have hx := (mem_carrierR_or Z x.val).resolve_right (hf x.property)
  rw [← hab] at hx
  exact hx

private theorem exists_closed_cover :
    ∃ F : ℕ → Set (W Z), (∀ i, IsClosed (F i)) ∧ (⋃ i, F i) = univ ∧
      F 0 = range (rootEmb Z) ∧ ∀ i, DimAtMostOneSpace (F (i + 1)) := by
  have hr := (isClosedEmbedding_rootEmb Z).isClosed_range
  obtain ⟨G, hg, he⟩ := hr.isGδ.eq_iInter_nat
  refine ⟨consSet (range (rootEmb Z)) (fun n ↦ (G n)ᶜ), ?_, ?_, rfl, ?_⟩
  · rintro (_ | i)
    · exact hr
    · exact (hg i).isClosed_compl
  · rw [iUnion_consSet, ← compl_iInter, ← he, union_compl_self]
  · intro i
    exact dimAtMostOne_of_avoids_root Z
      (compl_subset_compl.mpr (he.subset.trans (iInter_subset G i)))

/-- The marked railway tree and its base satisfy the same positive upper bounds
on covering dimension. -/
public theorem coveringDimLe_W_iff (n : ℕ) (hn : 1 ≤ n) :
    CoveringDimLe (W Z) n ↔ CoveringDimLe Z n := by
  refine ⟨coveringDimLe_of_isClosedEmbedding (isClosedEmbedding_rootEmb Z), fun h ↦ ?_⟩
  obtain ⟨F, hc, hcov, hr, hd⟩ := exists_closed_cover Z
  refine coveringDimLe_of_iUnion_isClosed F hc hcov ?_
  rintro (_ | i)
  · rw [hr]
    exact coveringDimLe_range (isClosedEmbedding_rootEmb Z).isEmbedding h
  · exact (hd i).out.mono hn

/-- The tree has dimension at most one exactly when its base does. -/
public theorem dimAtMostOneSpace_W_iff : DimAtMostOneSpace (W Z) ↔ DimAtMostOneSpace Z :=
  ⟨fun ⟨h⟩ ↦ ⟨(coveringDimLe_W_iff Z 1 le_rfl).mp h⟩,
   fun ⟨h⟩ ↦ ⟨(coveringDimLe_W_iff Z 1 le_rfl).mpr h⟩⟩

/-- Finite dimension passes in both directions between the tree and its base. -/
public theorem finiteDimensionalSpace_W_iff :
    FiniteDimensionalSpace (W Z) ↔ FiniteDimensionalSpace Z :=
  ⟨fun _ ↦ finiteDimensionalSpace_of_isClosedEmbedding (isClosedEmbedding_rootEmb Z),
   fun ⟨n, h⟩ ↦ ⟨n + 1, (coveringDimLe_W_iff Z (n + 1) (Nat.succ_pos n)).mpr
     (h.mono (Nat.le_succ n))⟩⟩

/-- Weak infinite dimension passes in both directions between the tree and its base. -/
public theorem weaklyInfiniteDimensionalSpace_W_iff :
    WeaklyInfiniteDimensionalSpace (W Z) ↔ WeaklyInfiniteDimensionalSpace Z := by
  constructor
  · intro _
    exact weaklyInfiniteDimensionalSpace_of_isClosedEmbedding (isClosedEmbedding_rootEmb Z)
  intro h
  obtain ⟨F, -, hcov, hr, hd⟩ := exists_closed_cover Z
  refine weaklyInfiniteDimensional_of_countable_union hcov ?_
  rintro (_ | i)
  · rw [hr]
    exact (Homeomorph.weaklyInfiniteDimensionalSpace_iff
      (isClosedEmbedding_rootEmb Z).isEmbedding.toHomeomorph).mp h
  · have := hd i
    have : CountableDimensionalSpace (F (i + 1)) :=
      dimAtMostOne_secondCountable_regular_countableDimensional
    exact countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

end TopologyByExample.MarkerSpace
