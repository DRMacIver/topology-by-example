/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Uniform
public import TopologyByExample.Forcing.FanGuides.Internal
public import TopologyByExample.Forcing.Certificates.Sentence
import TopologyByExample.Forcing.Capture.Iteration.Basic.GuideFormula
import TopologyByExample.Forcing.Principles.Sentences

/-!
# A sentence for prediction along paths

Uniform definitions of words, tests and rates allow the quantification over potential
systems of predictions and over the tasks that each system must solve.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel CaptureFormula TreePoset FormulaMeta CaptureIteration

private theorem majorants_uniform : Uniform.{u} fun V _ ρ ↦ Majorants V (ρ 0) (ρ 1) := by
  unfold Majorants
  uform_auto

private theorem tests_uniform : Uniform.{u} fun _ _ ρ ↦ Tests (ρ 0) (ρ 1) := by
  unfold Tests
  uform_auto [words_term]

private theorem reading_uniform : Uniform.{u} fun V _ ρ ↦ Reading V (ρ 0) (ρ 1) := by
  unfold Reading
  uform_auto [words_term]

private theorem through_uniform : Uniform.{u} fun _ _ ρ ↦ Through (ρ 0) (ρ 1) (ρ 2) := by
  unfold Through
  uform_auto

private theorem delay_uniform : Uniform.{u} fun _ _ ρ ↦ Delay (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  unfold Delay
  uform_auto

private theorem few_uniform : Uniform.{u} fun V _ ρ ↦ Few V (ρ 0) (ρ 1) := by
  unfold Few
  uform_auto

private theorem rates_uniform : Uniform.{u} fun V _ ρ ↦
    Rates V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  unfold Rates
  uform_auto [delay_uniform, few_uniform]

private theorem success_uniform : Uniform.{u} fun V _ ρ ↦
    Success V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) := by
  unfold Success
  uform_auto [through_uniform, rates_uniform]

private theorem predicts_uniform : Uniform.{u} fun V _ ρ ↦
    Predicts V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  unfold Predicts
  uform_auto [tests_uniform, reading_uniform, success_uniform]

/-- A closed sentence for prediction along paths. -/
theorem GuidedIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (V : Set ZFSet.{0}) [TransitiveModel V], Satisfies V φ ↔ GuidedIn V :=
  HasSentence.of_uniform (by
    unfold GuidedIn
    uform_auto [majorants_uniform, words_term, predicts_uniform])

/-- A particular triple of tasks for which no height works. -/
@[expose] def Misses (V : Set ZFSet.{u}) [TransitiveModel V] (A H R γ T g D Φ : ZFSet.{u}) :
    Prop :=
  ZFSet.IsFunc A A g ∧ Tests A D ∧ Reading V A Φ ∧
    ∀ δ ∈ A, ¬ Success V A H R γ T g D Φ δ

/-- The same formula expresses failure for the named triple in all generic extensions. -/
theorem misses_uniform : Uniform.{u} fun V _ ρ ↦
    Misses V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) := by
  unfold Misses
  uform_auto [tests_uniform, reading_uniform, success_uniform]

end TopologyByExample.Forcing.FanIteration
