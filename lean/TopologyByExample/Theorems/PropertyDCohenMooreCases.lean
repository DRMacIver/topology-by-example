/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PropertyDCohenCases
public import TopologyByExample.Theorems.PropertyDCohenMoore
public import TopologyByExample.Spaces.ColumnSequenceSigma

/-!
# Two cases for pseudonormality of σ-discrete Moore spaces

The same hypotheses decide whether a σ-discrete collectionwise
Hausdorff Moore space can fail pseudonormality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.PropertyDCohen

open Set Cardinal CardinalCharacteristics ColumnSequences

/-- Existence of a σ-discrete collectionwise Hausdorff Moore space
that fails pseudonormality. -/
def MooreCounterexample : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), Develop.Moore X ∧ CollectionwiseHausdorffSpace X ∧
    (∃ D : ℕ → Set X, (∀ n, IsDiscrete (D n)) ∧ ⋃ n, D n = Set.univ) ∧ ¬PseudonormalSpace X

/-- The column sequence example meets the additional requirements. -/
theorem moore_counterexample (h : dominatingNumber = ℵ₁) : MooreCounterexample := by
  obtain ⟨A, hf, hu⟩ := exists_matrix h
  exact ⟨A.Space, inferInstance, A.moore, hf.collectionwiseHausdorff,
    A.sigma_discrete, Data.not_pseudonormal hu⟩

/-- The same two consistent hypotheses decide the stronger question. -/
theorem moore_cases :
    (dominatingNumber = ℵ₁ → MooreCounterexample) ∧
    (Principle → ¬MooreCounterexample) ∧
    Nonempty (ConsistentWithZFC (dominatingNumber = ℵ₁)) ∧
    Nonempty (ConsistentWithZFC Principle) := by
  refine ⟨moore_counterexample, ?_, ⟨split.posConsistent⟩, ⟨split.negConsistent⟩⟩
  rintro h ⟨X, t, hm, hc, hs, hn⟩
  exact hn (h.pseudonormal_moore hs)

end TopologyByExample.Forcing.PropertyDCohen
