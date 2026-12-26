/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Operators.Sum
import TopologyByExample.Spaces.CocountableCircleSphere
import TopologyByExample.Theorems.BinaryHomology

/-!
# Three witnesses from cocountable coarsening

Two coarsened circles give the disconnected example. A single coarsened
product works for both questions on strong local homogeneity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

open FrontierMined CWComplexes CocountableOpens CWManifolds

/-- TBE-OP-11423. The topological sum retains extremal disconnectedness. -/
theorem twoCocountableCircles : RankedTriple0682 := by
  have := circle_hyperconnected
  exact ⟨CocountableOpens Circle ⊕ CocountableOpens Circle, inferInstance,
    not_preconnectedSpace_sum, sum_eulerZero circle_euler circle_euler,
    extremallyDisconnected_sum_iff.mpr ⟨inferInstance, inferInstance⟩⟩

/-- TBE-OP-11436. Homotopy in degree three survives strong zero-dimensionality. -/
theorem cocountableSpheresHigher : RankedTriple0730 :=
  ⟨CocountableOpens (Circle × ThreeSphere), inferInstance, circleThreeSphere_not_aspherical,
    circleThreeSphere_stronglyLocallyHomogeneous, circleThreeSphere_stronglyZeroDimensional⟩

/-- TBE-OP-11457. The same space has the ω-Rothberger property and infinite π₁. -/
theorem cocountableSpheresFundamental : RankedTriple0810 :=
  ⟨CocountableOpens (Circle × ThreeSphere), inferInstance, circleThreeSphere_not_finiteFundamental,
    omegaRothberger, circleThreeSphere_stronglyLocallyHomogeneous⟩

end TopologyByExample.OpenProblems.Resolved
