/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.RealAndMetric.Bundle08
public import TopologyByExample.Spaces.General.Bundle14
public import TopologyByExample.Spaces.RealAndMetric.Bundle09
public import TopologyByExample.Spaces.General.Bundle07

/-!
# Countability of existing spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

/-- The indiscrete pair is countable. -/
theorem countable_indiscretePair :
    Countable (WithTopology Bool ⊤) := inferInstance

/-- The nested interval model is countable. -/
theorem countable_nestedInterval :
    Countable (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) := by
  let : Countable (Topology.WithUpper ℕᵒᵈ) :=
    Function.Injective.countable Topology.WithUpper.ofUpper.injective
  infer_instance

/-- The odd-even model is countable. -/
theorem countable_oddEven :
    Countable (ℕ × WithTopology Bool ⊤) := inferInstance

/-- The square of the one-point extension of the rationals is countable. -/
theorem countable_opcRationalsSquare :
    Countable (OnePoint ℚ × OnePoint ℚ) := inferInstance

/-- A point together with an indiscrete pair is countable. -/
theorem countable_pointPlusIndiscretePair :
    Countable (Unit ⊕ WithTopology Bool ⊤) := inferInstance

/-- The sum of two indiscrete pairs is countable. -/
theorem countable_twoIndiscretePairs :
    Countable (WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤) := inferInstance

end TopologyByExample
