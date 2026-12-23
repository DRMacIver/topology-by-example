/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.Forcing.ProperTreeAxiom.Consequences

/-!
# The proper forcing axiom for a Souslin tree: rules

The proper forcing axiom for a Souslin tree implies the open colouring axiom, and it implies that
every separable completely normal compact Hausdorff space is countably tight.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniversePrinciple

open UniverseProperty

/-- Rule: the proper forcing axiom for a Souslin tree implies the open colouring axiom. -/
theorem properTreeAxiom_imp_OC (h : SetTheory.ProperTreeAxiom) : OC :=
  h.oca

/-- Rule: the proper forcing axiom for a Souslin tree implies `J`. -/
theorem properTreeAxiom_imp_J (h : SetTheory.ProperTreeAxiom) : J :=
  J_iff_library.mpr h.separableCompletelyNormalTightness

assert_standard_axioms properTreeAxiom_imp_OC
assert_standard_axioms properTreeAxiom_imp_J

end TopologyByExample.UniversePrinciple
