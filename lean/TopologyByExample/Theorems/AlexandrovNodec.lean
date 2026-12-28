/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubmaximalHomology
import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Theorems.ArtinianQuotient
import TopologyByExample.Theorems.CompactCircleCriteria
import TopologyByExample.Theorems.CurveHomologyTransfer
import TopologyByExample.Theorems.DenseSetExamples
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.IndiscreteDenseSets
import TopologyByExample.Theorems.NodecCompactSets
import TopologyByExample.Theorems.QuotientDimensionOne
import TopologyByExample.Theorems.SubmaximalFree

/-!
# Homotopy of Alexandrov nodec spaces

The Kolmogorov quotient of an Alexandrov nodec space is submaximal.
The asphericity and torsion results for submaximal spaces therefore
apply without a separation assumption.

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

/-- Every Alexandrov nodec space is aspherical. -/
theorem aspherical_of_alexandrov (h : NodecSpace X) : AsphericalSpace X :=
  KolmogorovQuotient.asphericalSpace_iff.mp h.quotient_submaximal.aspherical

/-- The fundamental groups of an Alexandrov nodec space are torsion-free. -/
theorem torsionFree_pi_of_alexandrov (h : NodecSpace X) :
    TorsionFreeFundamentalGroupSpace X :=
  KolmogorovQuotient.torsionFreeFundamentalGroupSpace_iff.mp
    h.quotient_submaximal.torsionFree_fundamentalGroup

/-- The integral homology groups of an Alexandrov nodec space are torsion-free. -/
theorem torsionFree_homology_of_alexandrov (h : NodecSpace X) :
    TorsionFreeHomologySpace X :=
  KolmogorovQuotient.torsionFreeHomologySpace_iff.mp h.quotient_submaximal.torsionFree_homology

/-- Commutativity forces finite generation of the fundamental groups. -/
theorem fg_of_alexandrov_abelian [AbelianFundamentalGroupSpace X] (h : NodecSpace X) :
    FinitelyGeneratedFundamentalGroupSpace X := by
  have := KolmogorovQuotient.abelianFundamentalGroupSpace_iff.mpr
    (inferInstance : AbelianFundamentalGroupSpace X)
  exact KolmogorovQuotient.finitelyGeneratedFundamentalGroupSpace_iff.mp
    h.quotient_submaximal.fg_pi1_of_abelian

/-- Finite generation of total homology gives finitely generated fundamental groups. -/
theorem fg_of_alexandrov_homology [FinitelyGeneratedHomologySpace X] (h : NodecSpace X) :
    FinitelyGeneratedFundamentalGroupSpace X := by
  have := KolmogorovQuotient.finitelyGeneratedHomologySpace_iff.mpr
    (inferInstance : FinitelyGeneratedHomologySpace X)
  exact KolmogorovQuotient.finitelyGeneratedFundamentalGroupSpace_iff.mp
    h.quotient_submaximal.fg_pi1_of_homology

/-- Vanishing first homology gives finite fundamental groups. -/
theorem finite_pi_of_alexandrov [TrivialFirstHomologySpace X] (h : NodecSpace X) :
    FiniteFundamentalGroupSpace X := by
  have := KolmogorovQuotient.trivialFirstHomologySpace_iff.mpr
    (inferInstance : TrivialFirstHomologySpace X)
  exact KolmogorovQuotient.finiteFundamentalGroupSpace_iff.mp h.quotient_submaximal.finite_pi1

end NodecSpace

end TopologyByExample
