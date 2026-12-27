/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakMoreWeakProjection
public import TopologyByExample.Theorems.WeakDimensionUnion
public import TopologyByExample.Theorems.WeakProductLindelof
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Finite-coordinate reflection of weak infinite-dimensionality

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Dimension

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)]

theorem restricted_face (h : ∀ Q : Set I, Q.Finite → WeaklyInfiniteDimensionalSpace (Face X Q))
    {D : Type} [Finite D] {u : D → I} (hu : Function.Injective u) :
    WeaklyInfiniteDimensionalSpace (∀ d, X (u d)) := by
  let e := Equiv.ofInjective u hu
  have := h (range u) (finite_range u)
  exact PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding
    (Homeomorph.piCongrLeft (Y := fun j : range u ↦ X j.val) e).isClosedEmbedding

omit [∀ i, TopologicalSpace (X i)] in
theorem covered {b : ∀ i, X i} (x : Space b) :
    ∃ F : Finset I, x ∈ range (fill b F.finite_toSet) := by
  let F := (supp_finite x).toFinset
  have he : (F : Set I) = supp x := (supp_finite x).coe_toFinset
  refine ⟨F, project _ x, Subtype.ext ?_⟩
  funext i
  by_cases hi : i ∈ (F : Set I)
  · exact fill_in _ _ hi
  rw [fill_out _ _ hi]
  rw [he] at hi
  exact (not_not.mp hi).symm

variable [∀ i, MetrizableSpace (X i)] [∀ i, SecondCountableTopology (X i)]

theorem weak_part (b : ∀ i, X i)
    (h : ∀ Q : Set I, Q.Finite → WeaklyInfiniteDimensionalSpace (Face X Q))
    {J : Set I} (hj : J.Countable) :
    WeaklyInfiniteDimensionalSpace (Part b J) := by
  have := hj.to_subtype
  let c : ∀ j : J, X j.val := fun j ↦ b j.val
  have : MetrizableSpace (Space c) := by
    let : ∀ j : J, UniformSpace (X j.val) :=
      fun j ↦ pseudoMetrizableSpaceUniformity (X j.val)
    have : ∀ j : J, (uniformity (X j.val)).IsCountablyGenerated :=
      fun j ↦ pseudoMetrizableSpaceUniformity_countably_generated (X j.val)
    exact IsEmbedding.subtypeVal.metrizableSpace
  obtain ⟨g, hg⟩ := exists_surjective_nat (Finset J)
  refine PolishSpaces.weaklyInfiniteDimensional_of_countable_union
    (F := fun n ↦ range (fill c (g n).finite_toSet)) (eq_univ_of_forall fun x ↦ ?_) fun n ↦ ?_
  · obtain ⟨F, hF⟩ := covered x
    obtain ⟨n, rfl⟩ := hg F
    exact mem_iUnion.mpr ⟨n, hF⟩
  have : WeaklyInfiniteDimensionalSpace (Face (fun j : J ↦ X j.val) (g n : Set J)) :=
    restricted_face h (u := fun i : g n ↦ i.val.val)
      (fun _ _ he ↦ Subtype.ext (Subtype.ext he))
  exact PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding
    (Covers.closed_fill c (g n).finite_toSet).isEmbedding.toHomeomorph.symm.isClosedEmbedding

end Dimension

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)]
  [∀ i, MetrizableSpace (X i)] [∀ i, SecondCountableTopology (X i)] {b : ∀ i, X i}

theorem weak_dimension_iff :
    WeaklyInfiniteDimensionalSpace (Space b) ↔
      ∀ Q : Set I, Q.Finite → WeaklyInfiniteDimensionalSpace (Face X Q) := by
  refine ⟨fun _ _ hq ↦ PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding
    (Covers.closed_fill b hq), fun h ↦ ?_⟩
  have : LindelofSpace (Space b) := Covers.lindelof_iff.mpr fun Q hq ↦ by
    have := hq.to_subtype
    infer_instance
  exact Dimension.weak_of_countable_parts fun _ hj ↦ Dimension.weak_part b h hj

end TopologyByExample.WeakProduct
