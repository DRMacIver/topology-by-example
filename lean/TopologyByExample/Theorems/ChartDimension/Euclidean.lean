/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDimension.Partitions
public import TopologyByExample.Theorems.PolishSpacesCore
import all TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.SparseTwin042
import TopologyByExample.Theorems.DenseSplitting
import TopologyByExample.Theorems.DomainTheoryCore
import Mathlib.Topology.InductiveDimension.Functions

/-!
# An explicit cover of Euclidean subspaces by zero-dimensional sets

Fix pairwise disjoint dense subsets of the line. For each one,
take vectors avoiding it in every coordinate. These sets are
zero-dimensional and any `n + 1` of them cover the entire n-space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDimension

open TopologicalSpace PolishSpaces OpenProblems.Solutions.ClopenTranslationSwap

variable {X : Type*} [TopologicalSpace X] {n : ℕ}

/-- In a second-countable completely normal space, a covering by
`n + 1` zero-dimensional sets bounds covering dimension by `n`. -/
theorem dimension_of_pieces [SecondCountableTopology X] [CompletelyNormalSpace X]
    (S : Fin (n + 1) → Set X) (hs : ∀ i, ZeroDimensionalSpace (S i)) (hc : ∀ x, ∃ i, x ∈ S i) :
    CoveringDimLe X n := by
  refine Partitions.coveringDimLe ?_
  intro A B h
  choose P hp hd using fun i ↦ exists_partitionBetween_disjoint_of_zeroDimensional (hs i)
    (h i).1 (h i).2.1 (h i).2.2
  refine ⟨P, hp, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := hc x
  exact disjoint_left.mp (hd i) (mem_iInter.mp hx i) hi

private theorem zero_avoiding {f : X → Fin n → ℝ} (hf : IsEmbedding f)
    {D : Set ℝ} (hd : Dense D) :
    ZeroDimensionalSpace {x | ∀ i, f x i ∉ D} := by
  let S := {x | ∀ i, f x i ∉ D}
  let g (x : S) (i : Fin n) : (Dᶜ : Set ℝ) := ⟨f x.val i, x.property i⟩
  let k (y : Fin n → (Dᶜ : Set ℝ)) (i : Fin n) : ℝ := (y i).val
  have hg : Continuous g := continuous_pi fun i ↦
    ((continuous_apply i).comp (hf.continuous.comp continuous_subtypeVal)).subtype_mk _
  have hk : Continuous k := continuous_pi fun i ↦ continuous_subtypeVal.comp (continuous_apply i)
  have hi : IsInducing (k ∘ g) := by
    change IsInducing (f ∘ (Subtype.val : S → X))
    exact hf.isInducing.comp IsInducing.subtypeVal
  have : ZeroDimensionalSpace (Dᶜ : Set ℝ) :=
    zeroDimensional_of_embedding_real_dense_compl IsEmbedding.subtypeVal
      (hd.mono (by rintro _ hx ⟨y, rfl⟩; exact y.property hx))
  exact (IsInducing.of_comp hg hk hi).hasSmallInductiveDimensionLT
    (zeroDimensionalSpace_pi (Y := fun _ : Fin n ↦ (Dᶜ : Set ℝ)))

/-- An explicit cover by `n + 1` zero-dimensional subspaces of every
subspace of Euclidean n-space. -/
theorem euclidean_pieces {f : X → Fin n → ℝ} (hf : IsEmbedding f) :
    ∃ S : Fin (n + 1) → Set X, (∀ i, ZeroDimensionalSpace (S i)) ∧ ∀ x, ∃ i, x ∈ S i := by
  have : TDSpace ℝ := tdSpace_of_t1Space
  have : CountablePiCharacter ℝ := CountablePiCharacter.of_first
  obtain ⟨D, hd, hp⟩ := exists_disjoint_dense_sequence (X := ℝ) fun h ↦
    (hasIsolatedPoint_iff_not_perfectSpace.mp h) inferInstance
  refine ⟨fun i ↦ {x | ∀ j, f x j ∉ D i.val}, fun i ↦ zero_avoiding hf (hd i.val), ?_⟩
  intro x
  by_contra hn
  have bad (i : Fin (n + 1)) : ∃ j, f x j ∈ D i.val := by
    by_contra hb
    exact hn ⟨i, fun j hj ↦ hb ⟨j, hj⟩⟩
  choose a ha using bad
  have hinj : Injective a := by
    intro i j he
    by_contra hn'
    exact disjoint_left.mp (hp (Fin.val_injective.ne hn')) (ha i) (he.symm ▸ ha j)
  have := Fintype.card_le_of_injective a hinj
  simp at this

/-- Each Euclidean subspace has covering dimension bounded above by
the ambient dimension and a finite cover by zero-dimensional pieces. -/
theorem euclidean {f : X → Fin n → ℝ} (hf : IsEmbedding f) :
    CoveringDimLe X n ∧ CountableDimensionalSpace X := by
  have := hf.secondCountableTopology
  have := hf.metrizableSpace
  obtain ⟨S, hs, hc⟩ := euclidean_pieces hf
  obtain ⟨a, ha⟩ := exists_surjective_nat (Fin (n + 1))
  refine ⟨dimension_of_pieces S hs hc, ⟨S ∘ a, eq_univ_of_forall fun x ↦ ?_, fun j ↦ hs _⟩⟩
  obtain ⟨j, hj⟩ := hc x
  obtain ⟨k, rfl⟩ := ha j
  exact mem_iUnion.mpr ⟨k, hj⟩

end TopologyByExample.ChartDimension
