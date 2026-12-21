/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Slices.FiniteT0.BundlePart01
import TopologyByExample.Theorems.HomologyPairs
import TopologyByExample.Theorems.LeafBundle016
import TopologyByExample.Theorems.TinyBundle001

/-!
# Connected finite H-spaces

A section through the homotopy unit transfers an H-space structure to the
Kolmogorov quotient. For a connected finite space this reduces contractibility
to the finite T₀ case.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The Kolmogorov quotient of an H-space admits an H-space structure. -/
theorem AdmitsHSpaceStructure.separationQuotient (h : AdmitsHSpaceStructure X) :
    AdmitsHSpaceStructure (SeparationQuotient X) := by
  obtain ⟨H⟩ := h.out
  exact admitsHSpace_of_pointed_retract H (separationQuotientSectionMap H.e)
    ⟨SeparationQuotient.mk, SeparationQuotient.continuous_mk⟩
    (mk_separationQuotientSection H.e) (separationQuotientSection_mk H.e)

/-- Every connected finite H-space is contractible. -/
theorem contractibleSpace_of_finite_admitsHSpaceStructure [Finite X] [PreconnectedSpace X]
    (h : AdmitsHSpaceStructure X) : ContractibleSpace X := by
  have : Finite (SeparationQuotient X) :=
    Finite.of_surjective _ SeparationQuotient.surjective_mk
  have : PreconnectedSpace (SeparationQuotient X) :=
    SeparationQuotient.surjective_mk.denseRange.preconnectedSpace SeparationQuotient.continuous_mk
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  exact e.contractibleSpace_iff.mpr
    (FiniteT0.contractibleSpace_of_admitsHSpaceStructure h.separationQuotient)

end TopologyByExample
