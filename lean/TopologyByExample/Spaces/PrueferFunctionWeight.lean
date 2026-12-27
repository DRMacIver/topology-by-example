/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferFunctionCounterexample
public import TopologyByExample.Cardinals.TinyBundle004
import TopologyByExample.Cardinals.Inequalities

/-!
# Weight and π-character of real pointwise function spaces

The finite supports in a local π-base at the constant one function
must cover the entire domain.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrueferFunction

open Cardinal Cardinals Sapirovskii PointwiseFunctionSpace

variable (X : Type) [TopologicalSpace X] [CompletelyRegularSpace X] [T1Space X]

theorem pi_lower : #X ≤ piCharacter (Cp X) := by
  let f : Cp X := ⟨ContinuousMap.const _ 1⟩
  obtain ⟨B, hb, he⟩ := (piCharacter_le_iff (aleph0_le_piCharacter _)).mp le_rfl f
  choose D hd using fun U : B ↦
    support_exists (hb.1 _ U.property).1 (hb.1 _ U.property).2
  refine countable_cover_bound (aleph0_le_piCharacter _) he D
    (fun U ↦ (hd U).1.countable) fun x ↦ ?_
  obtain ⟨U, hu, ht⟩ := hb.2 _
    (isOpen_ne_fun (continuous_eval x) (continuous_const (y := (0 : ℝ)))) one_ne_zero
  exact ⟨⟨U, hu⟩, (hd ⟨U, hu⟩).contains ht⟩

variable [Infinite X]

theorem weight_eq : weight (Cp X) = #X :=
  le_antisymm (weight_upper X) ((pi_lower X).trans
    ((piCharacter_le_character _).trans (character_le_weight _)))

theorem character_eq : character (Cp X) = #X :=
  le_antisymm ((character_le_weight _).trans (weight_upper X))
    ((pi_lower X).trans (piCharacter_le_character _))

theorem piWeight_eq : piWeight (Cp X) = #X :=
  le_antisymm ((piWeight_le_weight _).trans (weight_upper X))
    ((pi_lower X).trans (piCharacter_le_piWeight _))

theorem piCharacter_eq : piCharacter (Cp X) = #X :=
  le_antisymm ((piCharacter_le_character _).trans_eq (character_eq X)) (pi_lower X)

theorem four_invariants : weight (Cp X) = #X ∧ character (Cp X) = #X ∧
    piWeight (Cp X) = #X ∧ piCharacter (Cp X) = #X :=
  ⟨weight_eq X, character_eq X, piWeight_eq X, piCharacter_eq X⟩

variable (A : Set ℝ)

theorem weight_continuum : WeightAtMostContinuum (Space A) :=
  weight_le_continuum_iff.mp ((weight_eq (Domain A)).trans (Pruefer.cardinality A)).le

theorem not_countable_pi_character : ¬ CountablePiCharacter (Space A) := by
  rw [← piCharacter_eq_aleph0_iff, piCharacter_eq, Pruefer.cardinality]
  exact aleph0_lt_continuum.ne'

theorem family_weights : weight (Space A) = 𝔠 ∧ character (Space A) = 𝔠 ∧
    piWeight (Space A) = 𝔠 ∧ piCharacter (Space A) = 𝔠 := by
  rw [← Pruefer.cardinality A]
  exact four_invariants (Domain A)

end TopologyByExample.PrueferFunction
