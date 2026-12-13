/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
public import TopologyByExample.Spaces.HighDimDispersionPartition
public import TopologyByExample.Theorems.PolishSpacesDimDecomp

/-!
# Dimension of the high-dimensional dispersion Polish space

The obstruction to weak infinite dimensionality also answers TBE-OP-5627 and TBE-OP-5628.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.DispersionDimension

open Spaces.HighDimDispersionPolishSpace PolishSpaces

attribute [local instance] polishSpace_space

/-- The closed Rubin–Schori–Walsh fibre prevents countable dimensionality. -/
theorem op5627 :
    ¬FrontierMined.PartialMatchHighDimDispersionPolishSpaceHasCountableDimensional := by
  intro h
  let : CountableDimensionalSpace Space := h
  exact not_weaklyInfiniteDimensional
    (countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional (X := Space))

/-- Finite dimensionality would imply countable dimensionality in this Polish space. -/
theorem op5628 :
    ¬FrontierMined.PartialMatchHighDimDispersionPolishSpaceHasFiniteDimensional := by
  intro h
  let : FiniteDimensionalSpace Space := h
  exact op5627 (finiteDimensional_secondCountable_regular_countableDimensional (X := Space))

end TopologyByExample.OpenProblems.Solutions.DispersionDimension
