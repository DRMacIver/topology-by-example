/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-!
# Bases, networks and quotient maps for Hausdorff spaces

Lin and Zhang use Hausdorff spaces throughout their survey. We restore
this assumption in the questions corresponding to TBE-OP-4375, 4378,
3102, 4374 and 3863. For Question 4.3 we also assume regularity, as in the theorem of
Arhangel'skii that precedes the question.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Function Topology TopologicalSpace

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

/-- Lin and Zhang, Question 4.3, for regular Hausdorff spaces, as in the theorem of
Arhangel'skii quoted before it [lin-zhang-2015-point-countable-questions]. -/
@[expose] public def LinZhangRegularFeeblyCompactQuotientSImage : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [T3Space X], IsFeeblyCompact X →
    (∃ (M : Type) (_ : MetricSpace M) (f : M → X), IsQuotientSMap f) →
    HasPointCountableBase X

/-- Lin and Zhang, Question 2.3, with Hausdorff domain and range
[lin-zhang-2015-point-countable-questions]. -/
@[expose] public def LinZhangHausdorffClosedImageCompactCountableKNetwork : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [T2Space X] [T2Space Y] (f : X → Y),
    IsKSpace X → Continuous f → IsClosedMap f → Surjective f →
    (∃ ℋ : Set (Set X), IsCompactCountable ℋ ∧ IsKNetworkFamily ℋ) →
    ∃ 𝒬 : Set (Set Y), IsCompactCountable 𝒬 ∧ IsKNetworkFamily 𝒬

/-- Lin and Zhang, Question 4.12, for a Hausdorff quotient
[lin-zhang-2015-point-countable-questions]. -/
@[expose] public def LinZhangHausdorffQuotientCompactImageCompactCovering : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [T2Space X],
    (∃ (M : Type) (_ : MetricSpace M) (_ : SeparableSpace M) (f : M → X),
      IsQuotientMap f ∧ IsCompactFiberMap f) →
    ∃ (N : Type) (_ : MetricSpace N) (_ : SeparableSpace N) (g : N → X),
      IsQuotientMap g ∧ IsCompactFiberMap g ∧ IsCompactCoveringMap g

end TopologyByExample.OpenProblems.SpmAndArxivSurveys
