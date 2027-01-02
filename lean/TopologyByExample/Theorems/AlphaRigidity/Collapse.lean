/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Boundary
public import TopologyByExample.Theorems.AlphaRigidity.Bound
import TopologyByExample.Theorems.AlphaThreeBounds
import all TopologyByExample.Theorems.CantorBendixsonRank

/-!
# Collapsing the derivative of a compactified Ψ-space

Send each isolated natural to itself and every other point to the
limit of an ordinary convergent sequence. The resulting map is a
continuous surjection. For an infinite family its unique infinite
fibre is the first derivative. All fibres have α₁, irrespective of the
α-properties of the domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace OnePoint
open Cardinal hiding univ

namespace TopologyByExample

open CardinalCharacteristics

/-- In a compact Hausdorff space with small second derivative, the first
derivative always has α₁. -/
theorem Alpha.one_on_first_derived {X : Type*} [TopologicalSpace X] [T2Space X] [CompactSpace X]
    (h : #(cbDerivedSetIter 2 (univ : Set X)) < Cardinal.lift boundingNumber) :
    Alpha.Space .one ↥(cbDerivedSet (univ : Set X)) := by
  let D := cbDerivedSet (univ : Set X)
  have : CompactSpace D := isCompact_iff_compactSpace.mp isClosed_cbDerivedSet_univ.isCompact
  apply (Alpha.space_iff (Homeomorph.Set.univ D)).mp
  apply Alpha.one_of_compact_small_derived isCompact_univ
  rw [univ_inter]
  have he := mk_image_eq (s := cbDerivedSet (univ : Set D))
    (f := (Subtype.val : D → X)) Subtype.val_injective
  rw [cbDerivedSet_subtype_val, image_univ, Subtype.range_coe] at he
  exact he.symm.trans_lt h

namespace PsiPartitions.Data

open PsiSpace Alpha

variable {I : Type} (A : Data I)

/-- Collapse infinity and the tips to the limit point. -/
def collapse (z : A.compactum) : OnePoint ℕ :=
  z.elim ∞ fun
    | nat n => ↑n
    | point _ => ∞

/-- The collapse maps onto the entire convergent sequence. -/
theorem collapse_surjective : Surjective A.collapse := by
  intro y
  cases y using OnePoint.rec with
  | infty => exact ⟨∞, rfl⟩
  | coe n => exact ⟨↑(A.pt n), rfl⟩

/-- Each ordinary fibre consists of the corresponding isolated point. -/
theorem collapse_point (n : ℕ) :
    A.collapse ⁻¹' {↑n} = ({↑(A.pt n)} : Set A.compactum) := by
  apply Subset.antisymm _ (singleton_subset_iff.mpr rfl)
  intro z hz
  rcases A.cases_compactum z with rfl | ⟨i, rfl⟩ | ⟨m, rfl⟩
  · exact (coe_ne_infty _ (show ∞ = (↑n : OnePoint ℕ) from hz).symm).elim
  · exact (coe_ne_infty _ (show ∞ = (↑n : OnePoint ℕ) from hz).symm).elim
  obtain rfl : m = n := coe_injective hz
  rfl

/-- The two kinds of open sets pull back to unions of isolated
singletons, or complements of finitely many of them. -/
theorem collapse_continuous : Continuous A.collapse := by
  have : T2Space A.Space := A.t2Space
  refine continuous_def.mpr fun U hu ↦ ?_
  by_cases h : ∞ ∈ U
  · have hfin := ((OnePoint.isOpen_def.mp hu).1 h).finite_of_discrete
    apply isClosed_compl_iff.mp
    apply Set.Finite.isClosed
    apply (hfin.image fun n ↦ (↑(A.pt n) : A.compactum)).subset
    intro z hz
    rcases A.cases_compactum z with rfl | ⟨i, rfl⟩ | ⟨m, rfl⟩
    · exact (hz h).elim
    · exact (hz h).elim
    exact ⟨m, hz, rfl⟩
  refine isOpen_iff_forall_mem_open.mpr fun z hz ↦ ?_
  rcases A.cases_compactum z with rfl | ⟨i, rfl⟩ | ⟨m, rfl⟩
  · exact (h hz).elim
  · exact (h hz).elim
  have ho := isOpenEmbedding_coe.isOpenMap _ (A.isolated _ (mem_range_self m))
  rw [image_singleton] at ho
  exact ⟨_, singleton_subset_iff.mpr hz, ho, rfl⟩

variable [Infinite I]

/-- The fibre of the limit is precisely the first derivative. -/
theorem collapse_infty :
    A.collapse ⁻¹' {∞} = cbDerivedSet (univ : Set A.compactum) := by
  rw [A.first_derivative]
  ext z
  constructor
  · intro hz
    rcases A.cases_compactum z with rfl | ⟨i, rfl⟩ | ⟨n, rfl⟩
    · exact .inl rfl
    · exact .inr (mem_range_self i)
    exact (coe_ne_infty n hz).elim
  rintro (rfl | ⟨i, rfl⟩) <;> rfl

/-- The sole infinite fibre also satisfies α₁. -/
theorem one_on_collapse (y : OnePoint ℕ) : Alpha.Space .one ↥(A.collapse ⁻¹' {y}) := by
  have : T2Space A.Space := A.t2Space
  cases y using OnePoint.rec with
  | infty =>
    rw [A.collapse_infty]
    apply one_on_first_derived
    rw [A.second_derivative]
    exact small_of_countable (countable_singleton _)
  | coe n =>
    rw [A.collapse_point]
    exact one_of_compact_small_derived isCompact_singleton
      (small_of_countable ((countable_singleton _).mono inter_subset_left))

end PsiPartitions.Data

end TopologyByExample
