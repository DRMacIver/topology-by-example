/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Transvections.UpperHull
public import TopologyByExample.Theorems.Banach.Transvections.SmallPowers
import Mathlib.Analysis.Normed.Operator.Completeness

/-!
# Topology of the transvection group

The group of units of a completely metrizable monoid is completely
metrizable, by the closed embedding recording a unit and its inverse.
For a Banach space with separable dual the group generated topologically
by the lower conjugates of the central transvection is Polish. It is
nontrivial and has no small powers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace

namespace TopologyByExample.Banach

/-- The topology recording a unit and its inverse is completely metrizable
for every completely metrizable topological monoid. -/
theorem isCompletelyMetrizableSpace_units (A : Type*) [Monoid A] [TopologicalSpace A]
    [ContinuousMul A] [IsCompletelyMetrizableSpace A] : IsCompletelyMetrizableSpace Aˣ := by
  have : IsCompletelyMetrizableSpace Aᵐᵒᵖ :=
    MulOpposite.opHomeomorph.symm.isClosedEmbedding.IsCompletelyMetrizableSpace
  exact Units.isClosedEmbedding_embedProduct.IsCompletelyMetrizableSpace

namespace Heisenberg

variable (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The transvection group is nontrivial. -/
theorem nontrivial_transvectionGroup : Nontrivial (transvectionGroup E) := by
  let a : transvectionGroup E := ⟨transvection E, mem_conjugateHull lower _⟩
  exact ⟨a, 1, fun h ↦ transvection_ne_one (congrArg Subtype.val h)⟩

/-- Its operator norm topology excludes small powers. -/
theorem hasNoSmallPowers_transvectionGroup : HasNoSmallPowers (transvectionGroup E) :=
  (hasNoSmallPowers_units (Triple E →L[ℝ] Triple E)).of_injective
    (transvectionGroup E).subtype continuous_subtypeVal Subtype.val_injective

/-- A separable Banach space with separable dual has a Polish transvection group. -/
theorem polishSpace_transvectionGroup [CompleteSpace E] [SeparableSpace E]
    [SeparableSpace (StrongDual ℝ E)] : PolishSpace (transvectionGroup E) := by
  have : IsCompletelyMetrizableSpace (Operators E) :=
    isCompletelyMetrizableSpace_units (Triple E →L[ℝ] Triple E)
  exact polishSpace_conjugateHull lower (transvection E) continuous_lower

end Heisenberg

end TopologyByExample.Banach
