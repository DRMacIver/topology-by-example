/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DecoratedSuspension
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# An asymmetric suspension preserving rigidity

Adding an excluded point makes the original summand connected and, when
the original space is nonempty, distinguishes it from a singleton summand.
The original space stays open through both additions and the suspension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Topology Cardinal

namespace TopologyByExample.CircleExtension

/-- Suspend the sum of the open extension and a point with asymmetric poles. -/
abbrev Space (X : Type*) :=
  DecoratedSuspension.AsymmetricSuspension (OpenExtension X ⊕ Unit)

variable {X : Type*}

/-- The extra singleton supplies a point even for empty input. -/
theorem not_empty : ¬IsEmpty (Space X) :=
  fun h ↦ h.false (.base (.inr ()))

/-- The inclusion of the original summand in the suspended space. -/
def inclusion (x : X) : Space X := .base (.inl (OpenExtension.some x))

variable [TopologicalSpace X]

/-- Each of the three inclusions is an open embedding. -/
theorem openEmbedding : IsOpenEmbedding (inclusion (X := X)) :=
  OrdinalSumLeft.openEmbedding.comp (IsOpenEmbedding.inl.comp OpenExtension.isOpenEmbedding_some)

/-- The nontrivial connected summand cannot be exchanged with the singleton.
The asymmetric suspension preserves the resulting rigidity. -/
theorem rigid [Nonempty X] [RigidSpace X] : RigidSpace (Space X) := by
  apply DecoratedSuspension.asymmetricSuspension_rigid_iff.mpr
  exact PolishSpaces.sum_rigid_iff_of_connected_nontrivial_totallyDisconnected.mpr
    ⟨HomeoGroups.openExtension_rigid_iff.mpr inferInstance, PolishSpaces.rigid_of_subsingleton⟩

/-- The hereditary property α₄ passes to the original subspace. -/
theorem alphaFour (h : Alpha.Space .four (Space X)) : Alpha.Space .four X :=
  Alpha.of_embedding openEmbedding.isEmbedding

/-- A bound on the cardinality of the suspension also bounds the original space. -/
theorem cardinal (h : #(Space X) ≤ 2 ^ continuum) : #X ≤ 2 ^ continuum :=
  (mk_le_of_injective openEmbedding.injective).trans h

end TopologyByExample.CircleExtension
