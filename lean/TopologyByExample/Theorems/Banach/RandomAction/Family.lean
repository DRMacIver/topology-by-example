/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.RandomAction.Convergence
public import TopologyByExample.Theorems.Banach.RandomSelection.Section
public import Mathlib.MeasureTheory.Constructions.UnitInterval

/-!
# Continuous families of unitary multiplication operators

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter MeasureTheory TopologicalSpace
open scoped InnerProductSpace

namespace TopologyByExample.Banach.RandomAction

universe u v w z

open scoped Oscillation.Strong

variable {X : Type u} [TopologicalSpace X] [FirstCountableTopology X]
  {E : Type v} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
  [CompleteSpace E] [SeparableSpace E]
  {a : X × unitInterval → E ≃ₗᵢ[ℂ] E}

/-- Square integrable functions on the probability interval. -/
abbrev Paths (E : Type v) [NormedAddCommGroup E] := Lp E 2 (volume : Measure unitInterval)

omit [FirstCountableTopology X] in
theorem measurable_slice (h : ∀ x, {t | ¬ ContinuousAt a (x, t)}.Countable) (x : X) :
    AEStronglyMeasurable (fun t ↦ a (x, t)) volume := by
  let := borel (E ≃ₗᵢ[ℂ] E)
  have : BorelSpace (E ≃ₗᵢ[ℂ] E) := ⟨rfl⟩
  apply Measurable.aestronglyMeasurable
  apply measurable_of_countable_not_continuousAt
  apply (h x).mono
  intro t ht ha
  exact ht (ha.comp (f := fun u ↦ (x, u)) (continuous_const.prodMk continuous_id).continuousAt)

/-- A jointly continuous family outside countably many parameters
over each base point induces a strongly continuous family on L². -/
theorem continuous_family (h : ∀ x, {t | ¬ ContinuousAt a (x, t)}.Countable) :
    Continuous fun x ↦ multiplier (measurable_slice h x) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  apply Acts.tendsto (T := multiplier (measurable_slice h x))
    (A := fun t ↦ a (x, t)) (F := fun y t ↦ a (y, t)) (multiplier_ae _)
    (fun y ↦ multiplier_ae (measurable_slice h y))
  filter_upwards [(h x).ae_notMem volume] with t ht
  have ha : ContinuousAt a (x, t) := not_not.mp ht
  exact ha.comp (f := fun y ↦ (y, t)) (continuous_id.prodMk continuous_const).continuousAt

end TopologyByExample.Banach.RandomAction
