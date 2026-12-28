/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Theorems.DenseSetExamples
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.IndiscreteDenseSets
import TopologyByExample.Theorems.NodecCompactSets

/-!
# Kolmogorov quotients of Alexandrov nodec spaces

The Kolmogorov quotient of an Alexandrov nodec space is submaximal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Identifying topologically indistinguishable points preserves and
reflects the Alexandrov property. -/
theorem KolmogorovQuotient.alexandrovDiscrete_iff :
    AlexandrovDiscrete (SeparationQuotient X) ↔ AlexandrovDiscrete X :=
  ⟨fun _ ↦ SeparationQuotient.isInducing_mk.alexandrovDiscrete,
    fun _ ↦ KolmogorovQuotient.isInducing_mkSection.alexandrovDiscrete⟩

namespace NodecSpace

variable [AlexandrovDiscrete X]

/-- The Kolmogorov quotient of an Alexandrov nodec space is submaximal. -/
theorem quotient_submaximal (h : NodecSpace X) :
    SubmaximalSpace (SeparationQuotient X) := by
  have := KolmogorovQuotient.alexandrovDiscrete_iff.mpr (inferInstance : AlexandrovDiscrete X)
  have : TDSpace (SeparationQuotient X) := tdSpace_of_alexandrovDiscrete
  exact h.kolmogorov.tHalf.submaximal_of_alexandrov

end NodecSpace

end TopologyByExample
