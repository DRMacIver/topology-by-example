/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.ForbiddenTriples.Games
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
public import TopologyByExample.Spaces.SierpinskiSelections
public import TopologyByExample.Theorems.Paracompactness

/-!
# A countably paracompact k-Menger space under CH

In the density refinement of a Sierpiński set, the compact tests are exactly
the finite tests. Lindelöfness follows from the ω-cover selection principle.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.SierpinskiSelections

open FrontierMined ForbiddenTriples SierpinskiDensity

/-- TBE-OP-11471. Under CH, k-Menger need not imply k-Rothberger even with paracompactness. -/
theorem triple873 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) : RankedTriple0873 := by
  have : LindelofSpace (CHSpace h) :=
    Classical.byContradiction (k2_2 _ omega_menger.countable)
  have : ParacompactSpace (CHSpace h) :=
    paracompactSpace_of_regularSpace_of_lindelofSpace
  refine ⟨CHSpace h, inferInstance, inferInstance, ?_, ?_⟩
  · exact Classical.byContradiction (k13_1 _ anticompact omega_menger)
  · exact fun hk ↦ k13_3 _ anticompact hk fun ho ↦ k13_4 _ ho not_rothberger

end TopologyByExample.OpenProblems.Resolved.SierpinskiSelections
