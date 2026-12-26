/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.Spaces.CompactHausdorffOstaszewski
import TopologyByExample.Spaces.PinchedCylinders
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# A connected perfectly normal non-Lindelöf space under diamond

Ostaszewski's countably compact noncompact space cannot be Lindelöf.
The pinched cylinder along a dense sequence preserves this failure,
perfect normality and local compactness, and makes the space connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved

open Ostaszewski OrdinalCombinatorics FrontierMined

/-- Jensen's diamond gives the positive consistency direction of TBE-OP-5219. -/
public theorem op5219_of_diamond (h : Diamond) :
    OtherPropertiesRowMUA4x088PerfectlyNormalAndConnectedAndNotLindelofAndWeaHA3C0E1 := by
  have hn : ¬ LindelofSpace (OstaszewskiSpace h) :=
    fun _ ↦ not_compactSpace_ostaszewskiSpace h LindelofSpace.compactSpace
  have : Nonempty (OstaszewskiSpace h) := by
    rcases isEmpty_or_nonempty (OstaszewskiSpace h) with he | he
    · exact (not_compactSpace_ostaszewskiSpace h inferInstance).elim
    · exact he
  have := CompactHausdorff.hereditarilySeparable_separable (X := OstaszewskiSpace h)
  obtain ⟨d, hd⟩ := exists_dense_seq (OstaszewskiSpace h)
  exact ⟨PinchedCylinder.Space d, inferInstance, PinchedCylinder.preconnectedSpace d hd,
    PinchedCylinder.not_lindelofSpace d hn, PinchedCylinder.perfectlyNormalSpace d,
    PinchedCylinder.weaklyLocallyCompactSpace d⟩

end TopologyByExample.OpenProblems.Resolved
