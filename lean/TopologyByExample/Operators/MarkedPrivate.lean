/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedCompactness
public import TopologyByExample.Theorems.PrivateStar
import Mathlib.Tactic.TypeStar

/-!
# Compactness tests on private extensions and private stars

The private leaves disjoint from the least root neighbourhood
detect compactness both before and after adjoining the root.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace PrivateExtension

/-- Projection sends each point to an owner to which it specializes. -/
theorem specializationCover : SpecializationCover (base : X → PrivateExtension X) := by
  refine ⟨embedding.continuous, ∅, subsingleton_empty, fun z ↦ .inr ⟨proj z, ?_⟩⟩
  exact specializes_iff_forall_open.mpr fun _ ho h ↦ expand_subset ho h

/-- The private leaves of one colour supply isolated marks. -/
def marks (X : Type*) [TopologicalSpace X] : OpenMarks X (PrivateExtension X) where
  mark x := leaf x false
  isolated x := open_leaf x false
  carrier := univ
  closed := isClosed_univ
  mem _ := mem_univ _
  proj := proj
  continuousOn := continuous_proj.continuousOn
  left _ := rfl

/-- The sequence tests in private extensions. -/
theorem markedCompactness : MarkedCompactness X (PrivateExtension X) :=
  .of_marks specializationCover (marks X)

end PrivateExtension

namespace PrivateStar

open PrivateExtension

/-- All points other than the root specialize to original points. -/
theorem specializationCover : SpecializationCover (point ∘ base : X → PrivateStar X) := by
  refine ⟨base_embedding.continuous, {root}, subsingleton_singleton, fun z ↦ ?_⟩
  cases z with
  | root => exact .inl rfl
  | point p =>
    exact .inr ⟨proj p, specializes_iff_forall_open.mpr fun _ ho h ↦ expand_subset ho.1 h⟩

/-- The private leaves outside the least root neighbourhood supply isolated marks. -/
def marks (a : X) : OpenMarks X (PrivateStar X) where
  mark x := point (leaf x false)
  isolated x := open_singleton x false
  carrier := raysᶜ
  closed := open_rays.isClosed_compl
  mem x := by simp [rays]
  proj
    | .root => a
    | .point p => proj p
  continuousOn := by
    intro z hz
    cases z with
    | root => exact (hz (Or.inl rfl)).elim
    | point p =>
      exact ContinuousAt.continuousWithinAt
        (embedding.continuousAt_iff.mp continuous_proj.continuousAt)
  left _ := rfl

/-- The sequence tests in private stars. -/
theorem markedCompactness [Nonempty X] : MarkedCompactness X (PrivateStar X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact .of_marks specializationCover (marks x)

end PrivateStar

end TopologyByExample
