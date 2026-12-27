/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.PropertyDCohenConsistency
public import TopologyByExample.Theorems.PropertyDCohenSeparation
public import TopologyByExample.Spaces.ColumnSequenceDevelopment
public import TopologyByExample.Spaces.ColumnSequenceDominating
public import TopologyByExample.Spaces.ColumnSequenceObstructions
public import TopologyByExample.Spaces.ColumnSequencePropertyD

/-!
# Property D and pseudonormality under two consistent hypotheses

The column sequence construction at the first uncountable dominating
number and the countable test principle give opposite answers to the
existence of a first countable regular T₁ example.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.PropertyDCohen

open Cardinal CardinalCharacteristics ColumnSequences TopologicalSpace

/-- Existence of a first countable regular T₁ counterexample. -/
def Counterexample : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), RegularSpace X ∧ T1Space X ∧
    FirstCountableTopology X ∧ SeparatesDiscrete X ∧ ¬PseudonormalSpace X

/-- A dominating list gives a column sequence counterexample. -/
theorem counterexample_of_small_d (h : dominatingNumber = ℵ₁) : Counterexample := by
  obtain ⟨A, hf, hu⟩ := exists_matrix h
  exact ⟨A.Space, inferInstance, inferInstance, inferInstance, A.firstCountable,
    A.propertyD_iff.mpr hf, Data.not_pseudonormal hu⟩

/-- The countable test principle excludes all such examples. -/
theorem Principle.no_counterexample (h : Principle) : ¬Counterexample := by
  rintro ⟨X, t, hr, h₁, hf, hd, hn⟩
  exact hn (h.pseudonormal_iff.mpr hd)

/-- Opposite conclusions under two certified consistent hypotheses. -/
def split : SplitByConsistentHypotheses Counterexample where
  pos := dominatingNumber = ℵ₁
  neg := Principle
  posConsistent := dominatingNumberEqAleph1IndependentOfZFC.toConsistentWithZFC
  negConsistent := consistent
  of_pos := counterexample_of_small_d
  not_of_neg := Principle.no_counterexample

/-- Property D without pseudonormality is possible at 𝔡 = ℵ₁ and
impossible under the countable test principle. -/
theorem cases :
    (dominatingNumber = ℵ₁ → Counterexample) ∧
    (Principle → ¬Counterexample) ∧
    Nonempty (ConsistentWithZFC (dominatingNumber = ℵ₁)) ∧
    Nonempty (ConsistentWithZFC Principle) :=
  ⟨split.of_pos, split.not_of_neg, ⟨split.posConsistent⟩, ⟨split.negConsistent⟩⟩

end TopologyByExample.Forcing.PropertyDCohen
