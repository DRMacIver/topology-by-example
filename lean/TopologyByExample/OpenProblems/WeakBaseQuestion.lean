/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-!
# Point-countable bases and weak bases for Hausdorff spaces

Lin and Zhang use Hausdorff spaces throughout their survey. The statements
of TBE-OP-4375, TBE-OP-4378 and TBE-OP-3102 omit this assumption. We include
it here. In Question 4.3 regularity occurs in the discussion preceding the
question, while the question itself only requires feeble compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Function

namespace TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-- Lin and Zhang, Question 2.6, with the separation convention on page 2
[lin-zhang-2015-point-countable-questions]. -/
@[expose] public def LinZhangHausdorffPointCountableWeakBaseFiniteToOneClosedImage : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [T2Space X] [T2Space Y] (f : X → Y),
    Continuous f → IsClosedMap f → Surjective f → (∀ y, (f ⁻¹' {y}).Finite) →
    (∃ ℬ : X → Set (Set X), IsWeakBase ℬ ∧ IsPointCountableSet (⋃ x, ℬ x)) →
    ∃ 𝒞 : Y → Set (Set Y), IsWeakBase 𝒞 ∧ IsPointCountableSet (⋃ y, 𝒞 y)

/-- Lin and Zhang, Question 3.7, with a regular Hausdorff domain and Hausdorff target
[lin-zhang-2015-point-countable-questions]. -/
@[expose] public def LinZhangHausdorffSequenceCoveringClosedWeakBase : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [T3Space X] [T2Space Y] (f : X → Y),
    IsSequenceCoveringMap f → IsClosedMap f →
    (∃ ℬ : X → Set (Set X), IsWeakBase ℬ ∧ IsPointCountableSet (⋃ x, ℬ x)) →
    ∃ 𝒞 : Y → Set (Set Y), IsWeakBase 𝒞 ∧ IsPointCountableSet (⋃ y, 𝒞 y)

/-- Lin and Zhang, Question 4.3, with the Hausdorff assumption on page 2
[lin-zhang-2015-point-countable-questions]. -/
@[expose] public def LinZhangHausdorffFeeblyCompactQuotientSImage : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [T2Space X], IsFeeblyCompact X →
    (∃ (M : Type) (_ : MetricSpace M) (f : M → X), IsQuotientSMap f) →
    HasPointCountableBase X

end TopologyByExample.OpenProblems.SpmAndArxivSurveys
