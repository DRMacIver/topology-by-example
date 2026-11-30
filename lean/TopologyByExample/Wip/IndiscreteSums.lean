/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Inseparable
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.IndiscretePair

/-!
# Sums of a point and of two-point indiscrete spaces

Two small finite spaces built as disjoint sums: the sum `Unit ⊕ WithTopology Bool ⊤` of a point and
the two-point indiscrete space, and the sum `WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤` of two
copies of the two-point indiscrete space. Neither is T₀, but both are R₀ (a sum of R₀ spaces is
R₀), so their Kolmogorov quotients are T₁; being finite, these quotients are discrete.

## Main statements

* `TopologyByExample.IndiscreteSums.discreteTopology_separationQuotient_pointSum`: the Kolmogorov
  quotient of the sum of a point and the two-point indiscrete space is discrete.
* `TopologyByExample.IndiscreteSums.discreteTopology_separationQuotient_pairSum`: the Kolmogorov
  quotient of the sum of two two-point indiscrete spaces is discrete.

## Tags

indiscrete space, disjoint sum, Kolmogorov quotient

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample

namespace IndiscreteSums

/-- The Kolmogorov quotient of a finite R₀ space is discrete: it is finite and T₁. -/
theorem discreteTopology_separationQuotient_of_finite (X : Type*) [TopologicalSpace X] [Finite X]
    [R0Space X] : DiscreteTopology (SeparationQuotient X) := by
  have : Finite (SeparationQuotient X) :=
    Finite.of_surjective _ SeparationQuotient.surjective_mk
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.2 inferInstance
  infer_instance

/-- The Kolmogorov quotient of the sum of a point and the two-point indiscrete space is
discrete. -/
theorem discreteTopology_separationQuotient_pointSum :
    DiscreteTopology (SeparationQuotient (Unit ⊕ WithTopology Bool ⊤)) :=
  discreteTopology_separationQuotient_of_finite _

/-- The Kolmogorov quotient of the sum of two two-point indiscrete spaces is discrete. -/
theorem discreteTopology_separationQuotient_pairSum :
    DiscreteTopology (SeparationQuotient (WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤)) :=
  discreteTopology_separationQuotient_of_finite _

end IndiscreteSums

end TopologyByExample
