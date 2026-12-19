/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWSquareBase

/-!
# The order complex of the space obtained by identifying the axes

McCord's comparison transfers the homotopy groups and singular homology
of the finite order to its order complex. The finite complex also gives
a compact CW structure and a finite set of representatives under isotopy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Topology

namespace TopologyByExample.CWSquare

open FinitePoset CWComplexes

/-- Compare the realisation with the upper-set topology of its order. -/
def comparison : WeakComparison Space (WithUpperSet D) :=
  McCord.Realization.weakComparison

/-- Identify the upper-set topology with the given topology. -/
def upper : WeakComparison (WithUpperSet D) D :=
  WeakComparison.ofHomeomorph Topology.IsUpperSet.WithUpperSetHomeomorph

/-- The simplices of chains give a CW structure. -/
theorem cw : CWComplexSpace Space := McCord.Realization.cwComplexSpace

/-- There are only finitely many simplices. -/
theorem compact : CompactSpace Space := McCord.compactSpace_realization

/-- Both double cylinders are path connected. -/
theorem pathConnected : PathConnectedSpace Space :=
  (comparison.pathConnectedSpace_iff.trans upper.pathConnectedSpace_iff).mpr inferInstance

/-- Take one representative in each open simplex. -/
theorem reps : SphereGadgets.HasFiniteIsotopyReps Space :=
  SphereGadgets.realization_hasFiniteIsotopyReps

/-- The isotopy representatives meet every homeomorphism orbit. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace Space := reps.finitelyManyOrbits

end TopologyByExample.CWSquare
