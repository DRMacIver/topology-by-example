/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.WeakBaseQuestion

/-!
# Compact-covering maps in the Hausdorff setting

Lin and Zhang, *Recent Progress on Point-Countable Covers and Sequence-Covering Mappings*
(2024), §§5–6, Questions 32(2), 35 and 40. The corresponding questions in arXiv:1512.08686
are 4.9(2), 4.12 and 5.5.

Question 35 is already `SpmAndArxivSurveys.LinZhangHausdorffQuotientCompactImageCompactCovering`.
It permits a change of both the domain and the quotient map. The other two statements below
use the separation conventions of the survey. They leave the existing variants intact.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Function TopologicalSpace
open TopologyByExample.OpenProblems.SpmAndArxivSurveys

namespace TopologyByExample.OpenProblems.CondensedTopology

/-- The network condition in Lin and Zhang's definition of an ℵ₀-space.
It imposes no regularity assumption on the subspace. -/
def HasCountableKNetwork (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ 𝒩 : Set (Set X), 𝒩.Countable ∧ IsKNetworkFamily 𝒩

/-- Lin–Zhang 32(2). Does every Hausdorff compact-covering image of a locally separable
metric space under a map with separable fibres have a point-countable k-cover by
ℵ₀-subspaces? As in the survey, each subspace need only have a countable k-network. -/
def CompactCoveringImageHasPointCountableKCover : Prop :=
  ∀ (M X : Type) [MetricSpace M] [TopologicalSpace X] [T2Space X] (f : M → X),
    IsLocallySeparable M → IsCompactCoveringMap f →
    (∀ x, SeparableSpace (f ⁻¹' {x} : Set M)) →
    ∃ ℋ : Set (Set X), IsPointCountableSet ℋ ∧ IsKCover ℋ ∧ ∀ P ∈ ℋ, HasCountableKNetwork P

/-- Lin–Zhang 40. Is a closed continuous surjection from a regular Hausdorff space
with a σ-point-discrete sn-network onto a Hausdorff space compact-covering?
The survey assumes Hausdorff spaces throughout. The variant without the Hausdorff
assumptions is proved under CH in `Resolved.ClosedCompactCovering.op4371_of_ch`. -/
def HausdorffClosedMapSnNetworkCompactCovering : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [T3Space X] [T2Space Y] (f : X → Y),
    Continuous f → IsClosedMap f → Surjective f →
    (∃ ℬ : X → Set (Set X), IsSnNetwork ℬ ∧ IsSigmaPointDiscrete (⋃ x, ℬ x)) →
    IsCompactCoveringMap f

end TopologyByExample.OpenProblems.CondensedTopology
