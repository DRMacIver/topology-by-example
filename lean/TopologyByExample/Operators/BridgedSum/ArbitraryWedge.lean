/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.WedgeAt
import TopologyByExample.Operators.Sum

/-!
# Wedges at arbitrary points

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.WedgeAt

open Set Topology Function

universe u v
variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
  {x₀ : X} {y₀ : Y}

theorem embedding_inl : IsEmbedding (inl (x₀ := x₀) (y₀ := y₀)) :=
  IsEmbedding.of_leftInverse retractLeft_inl continuous_retractLeft continuous_inl

theorem embedding_inr : IsEmbedding (inr (x₀ := x₀) (y₀ := y₀)) :=
  IsEmbedding.of_leftInverse retractRight_inr continuous_retractRight continuous_inr

theorem quotient_left : IsQuotientMap (retractLeft (x₀ := x₀) (y₀ := y₀)) :=
  IsQuotientMap.of_inverse continuous_inl continuous_retractLeft retractLeft_inl

theorem quotient_right : IsQuotientMap (retractRight (x₀ := x₀) (y₀ := y₀)) :=
  IsQuotientMap.of_inverse continuous_inr continuous_retractRight retractRight_inr

/-- The defining topology is the quotient of the disjoint sum. -/
theorem quotient_sum : IsQuotientMap (Sum.elim (inl (x₀ := x₀) (y₀ := y₀)) inr) := by
  refine ⟨isCoinducing_iff.mpr (fun s ↦ ?_), fun z ↦ ?_⟩
  · rw [isOpen_sum_iff]
    exact Iff.rfl
  · have h := range_inl_union_range_inr (x₀ := x₀) (y₀ := y₀)
    rw [← Set.Sum.elim_range] at h
    exact h.ge (mem_univ z)

theorem locallyConnected_iff :
    LocallyConnectedSpace (WedgeAt X Y x₀ y₀) ↔ LocallyConnectedSpace X ∧ LocallyConnectedSpace Y :=
  ⟨fun _ ↦ ⟨(quotient_left (x₀ := x₀) (y₀ := y₀)).isCoinducing.locallyConnectedSpace,
    (quotient_right (x₀ := x₀) (y₀ := y₀)).isCoinducing.locallyConnectedSpace⟩,
    fun ⟨_,_⟩ ↦ quotient_sum.isCoinducing.locallyConnectedSpace⟩

theorem locallyPathConnected_iff :
    LocallyPathConnectedSpace (WedgeAt X Y x₀ y₀) ↔
      LocallyPathConnectedSpace X ∧ LocallyPathConnectedSpace Y :=
  ⟨fun _ ↦ ⟨(quotient_left (x₀ := x₀) (y₀ := y₀)).locallyPathConnectedSpace,
    (quotient_right (x₀ := x₀) (y₀ := y₀)).locallyPathConnectedSpace⟩,
    fun ⟨_,_⟩ ↦ quotient_sum.locallyPathConnectedSpace⟩

end TopologyByExample.WedgeAt
