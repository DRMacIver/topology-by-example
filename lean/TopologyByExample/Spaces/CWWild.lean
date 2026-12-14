/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWWildCells
public import TopologyByExample.Spaces.CWWildDistance
public import TopologyByExample.Spaces.CWWildPuncture

/-!
# A contractible finite CW-complex with infinitely many homeomorphism orbits

Take the mapping cylinder of twice the distance to a closed dyadic sequence.
The first Betti numbers of punctured complements are unbounded.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped unitInterval

namespace TopologyByExample

/-- The mapping cylinder of a self-map with arbitrarily large finite fibres. -/
abbrev OscillatingCylinder := Wild.Cylinder Wild.teeth

namespace OscillatingCylinder

instance : Nonempty OscillatingCylinder := ⟨Wild.base Wild.teeth 0⟩

/-- The base and square are compact. -/
theorem compact : CompactSpace OscillatingCylinder := inferInstance

/-- Shrinking vertically retracts the cylinder to its base interval. -/
theorem contractible : ContractibleSpace OscillatingCylinder := Wild.contractible _

/-- The attaching map fixes both endpoints. -/
theorem cw : CWComplexSpace OscillatingCylinder := Wild.cw Wild.teeth_zero Wild.teeth_one

/-- Punctures along the base exhibit unbounded first Betti numbers. -/
theorem infinite_orbits : ¬FinitelyManyOrbitsSpace OscillatingCylinder :=
  Wild.infinite_orbits Wild.large_fibres

end OscillatingCylinder

end TopologyByExample
