/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDimension.Local
public import TopologyByExample.Theorems.ZeroDimensionalUnions
public import TopologyByExample.Theorems.LocalCountabilityMaps

/-!
# Gluing zero-dimensional pieces across a closed set

In a locally second-countable regular Hausdorff space the closed
sum theorem for zero-dimensional subspaces can be applied locally.
In particular the two sides of a closed Gδ can be covered using
the same finite number of pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDimension

open PolishSpaces TopologicalSpace

variable {X : Type*} [TopologicalSpace X] {n : ℕ}

/-- A finite indexed cover by zero-dimensional subspaces. -/
def Pieces (X : Type*) [TopologicalSpace X] (n : ℕ) : Prop :=
  ∃ S : Fin n → Set X, (∀ i, ZeroDimensionalSpace (S i)) ∧ ∀ x, ∃ i, x ∈ S i

/-- A finite nonempty list of pieces can be repeated countably. -/
theorem Pieces.countable (h : Pieces X (n + 1)) : CountableDimensionalSpace X := by
  obtain ⟨S, hs, hc⟩ := h
  obtain ⟨a, ha⟩ := exists_surjective_nat (Fin (n + 1))
  refine ⟨S ∘ a, eq_univ_of_forall fun x ↦ ?_, fun j ↦ hs _⟩
  obtain ⟨j, hj⟩ := hc x
  obtain ⟨k, rfl⟩ := ha j
  exact mem_iUnion.mpr ⟨k, hj⟩

/-- Pieces pull back under embeddings. -/
theorem Pieces.pull {Y : Type*} [TopologicalSpace Y] {f : Y → X} (h : Pieces X n)
    (hf : IsEmbedding f) : Pieces Y n := by
  obtain ⟨S, hs, hc⟩ := h
  refine ⟨fun i ↦ f ⁻¹' S i, fun i ↦ ?_, fun y ↦ hc (f y)⟩
  let g (y : f ⁻¹' S i) : S i := ⟨f y.val, y.property⟩
  have hg : IsInducing g := IsInducing.subtypeVal.of_comp_iff.mp
    (show IsInducing (f ∘ (Subtype.val : f ⁻¹' S i → Y)) from
      hf.isInducing.comp IsInducing.subtypeVal)
  exact hg.hasSmallInductiveDimensionLT (hs i)

variable [RegularSpace X] [T1Space X]

/-- The countable closed sum theorem for clopen bases in locally
second-countable regular Hausdorff spaces. -/
theorem zero_of_closed_union [h : LocallySecondCountableSpace X]
    (F : ℕ → Set X) (hc : ∀ k, IsClosed (F k))
    (he : (⋃ k, F k) = Set.univ) (hz : ∀ k, ZeroDimensionalSpace (F k)) :
    ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hw ↦ hw.isOpen) fun x U hx ho ↦ ?_
  obtain ⟨V, hv, hV⟩ := h.out x
  obtain ⟨W, hw, hx', hs⟩ := clopen_inside (inter_mem hv (ho.mem_nhds hx))
    (fun S hS _ ↦ by
      have := (IsEmbedding.inclusion (hS.trans inter_subset_left)).secondCountableTopology
      have := zeroDimensionalSpace_of_countable_isClosed_union
        (fun n ↦ (Subtype.val : S → X) ⁻¹' F n) (fun n ↦ (hc n).preimage continuous_subtypeVal)
        (by rw [← preimage_iUnion, he, preimage_univ])
        (fun n ↦ zeroDimensionalSpace_preimage (hz n) inter_subset_right)
      exact zeroDimensional_lindelof_coveringDimLe_zero)
  exact ⟨W, hw, hx', hs.trans inter_subset_right⟩

end TopologyByExample.ChartDimension
