/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.MarkerSpaceDim
public import TopologyByExample.Theorems.FiniteZeroCover

/-!
# Finite dimension of the marked railway tree

If the base `Z` is a finite union of zero-dimensional subspaces, then so is the railway tree: it is
the union of the two zero-dimensional sets of the cut-down tree (`exists_cover_carrierR`) and of the
copies of the pieces of `Z` in the root piece. Adding a point at infinity, or doubling, keeps a
finite cover by zero-dimensional sets, so `H Z` and `H₂ Z` are finite-dimensional.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.MarkerSpace

open MarkerTree MarkerPiece

/-- A space is a finite union of zero-dimensional subspaces. -/
def HasFiniteZeroCover (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ (ι : Type) (_ : Finite ι) (U : ι → Set X), (⋃ i, U i) = univ ∧ ∀ i, ZeroDimensionalSpace (U i)

theorem hasFiniteZeroCover_of_union {X : Type*} [TopologicalSpace X] {ι : Type} [Finite ι]
    (S : Set X) (U : ι → Set X) (hcov : S ∪ ⋃ i, U i = univ) (hS : ZeroDimensionalSpace S)
    (hU : ∀ i, ZeroDimensionalSpace (U i)) : HasFiniteZeroCover X := by
  refine ⟨Option ι, inferInstance, fun o ↦ o.elim S U, eq_univ_of_forall fun x ↦ ?_, ?_⟩
  · have hx : x ∈ S ∪ ⋃ i, U i := by rw [hcov]; trivial
    rcases hx with h | h
    · exact mem_iUnion.2 ⟨none, h⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.1 h
      exact mem_iUnion.2 ⟨some i, hi⟩
  · rintro (_ | i)
    exacts [hS, hU i]

/-- Adding a point at infinity keeps a finite cover by zero-dimensional sets. -/
theorem hasFiniteZeroCover_ext {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {Y : Type*}
    [TopologicalSpace Y] {j : Y → E} (hj : IsEmbedding j) (h : HasFiniteZeroCover Y) :
    HasFiniteZeroCover (MarkerExtension.Ext j) := by
  obtain ⟨ι, _, U, hU, hz⟩ := h
  refine hasFiniteZeroCover_of_union {MarkerExtension.point j}
    (fun i ↦ MarkerExtension.incl j '' U i) ?_
    (zeroDimensionalSpace_of_subsingleton subsingleton_singleton)
    fun i ↦ zeroDimensionalSpace_image (isInducing_incl hj) (hz i)
  refine eq_univ_of_forall fun z ↦ ?_
  obtain rfl | ⟨y, rfl⟩ := MarkerExtension.eq_point_or_incl z
  · exact Or.inl rfl
  · have hy : y ∈ ⋃ i, U i := by rw [hU]; trivial
    obtain ⟨i, hi⟩ := mem_iUnion.1 hy
    exact Or.inr (mem_iUnion.2 ⟨i, y, hi, rfl⟩)

/-- Doubling keeps a finite cover by zero-dimensional sets. -/
theorem hasFiniteZeroCover_prod_bool {X : Type*} [TopologicalSpace X] [SecondCountableTopology X]
    [RegularSpace X] [T1Space X] (h : HasFiniteZeroCover X) : HasFiniteZeroCover (X × Bool) := by
  obtain ⟨ι, hι, U, hU, hz⟩ := h
  exact ⟨ι, hι, fun i ↦ Prod.fst ⁻¹' U i, by rw [← preimage_iUnion, hU, preimage_univ],
    fun i ↦ zeroDimensionalSpace_fst_preimage (hz i)⟩

variable (Z : Type*) [TopologicalSpace Z] [IsCompletelyMetrizableSpace Z] [SeparableSpace Z]
  [Infinite Z]

/-- Over a base that is a finite union of zero-dimensional sets, so is the tree. -/
theorem hasFiniteZeroCover_W (h : HasFiniteZeroCover Z) : HasFiniteZeroCover (W Z) := by
  obtain ⟨ι, _, U, hU, hz⟩ := h
  obtain ⟨A, B, hAB, hA, hB⟩ := exists_cover_carrierR Z
  refine hasFiniteZeroCover_of_union (Subtype.val ⁻¹' A)
    (fun o : Option ι ↦ o.elim (Subtype.val ⁻¹' B) fun i ↦ rootEmb Z '' U i) ?_
    (zeroDimensionalSpace_preimage hA fun _ h ↦ h.2) ?_
  · refine eq_univ_of_forall fun x ↦ ?_
    rcases mem_carrierR_or Z x with h | ⟨z, rfl⟩
    · rw [← hAB] at h
      rcases h with h | h
      · exact Or.inl h
      · exact Or.inr (mem_iUnion.2 ⟨none, h⟩)
    · have hz' : z ∈ ⋃ i, U i := by rw [hU]; trivial
      obtain ⟨i, hi⟩ := mem_iUnion.1 hz'
      exact Or.inr (mem_iUnion.2 ⟨some i, z, hi, rfl⟩)
  · rintro (_ | i)
    · exact zeroDimensionalSpace_preimage hB fun _ h ↦ h.2
    · exact zeroDimensionalSpace_image (isClosedEmbedding_rootEmb Z).isInducing (hz i)

theorem finiteDimensionalSpace_H (h : HasFiniteZeroCover Z) : FiniteDimensionalSpace (H Z) := by
  have : SecondCountableTopology (H Z) := UniformSpace.secondCountable_of_separable _
  obtain ⟨ι, _, U, hU, hz⟩ := hasFiniteZeroCover_ext (isEmbedding_val Z) (hasFiniteZeroCover_W Z h)
  exact PolishSpaces.finiteDimensional_of_finite_zero_cover U hU hz

theorem finiteDimensionalSpace_H2 (h : HasFiniteZeroCover Z) : FiniteDimensionalSpace (H2 Z) := by
  have : SecondCountableTopology (H2 Z) := UniformSpace.secondCountable_of_separable _
  obtain ⟨ι, _, U, hU, hz⟩ := hasFiniteZeroCover_ext (isEmbedding_j2 Z)
    (hasFiniteZeroCover_prod_bool (hasFiniteZeroCover_W Z h))
  exact PolishSpaces.finiteDimensional_of_finite_zero_cover U hU hz

end TopologyByExample.MarkerSpace
