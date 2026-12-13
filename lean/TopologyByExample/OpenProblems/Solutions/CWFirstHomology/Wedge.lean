/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
public import TopologyByExample.OpenProblems.Solutions.CWFirstHomology.WedgeCover
public import TopologyByExample.OpenProblems.Solutions.CWFirstHomology.WedgeHomology

/-!
# Two projective planes joined at a point

The fundamental group is infinite even though the space has the fixed-point
property and vanishing reduced rational homology. This gives positive answers
to TBE-OP-4974 and TBE-OP-4984.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.ProjectiveWedge

open CWManifolds FrontierMined WedgeCover

/-- TBE-OP-4974. An infinite fundamental group is compatible with the fixed-point property. -/
theorem proved4974 :
    CompactConnectedCwComplexesRowMUA2x013NotFiniteFundamentalGroupAndFixedPoH8DCB8F := by
  let x : RealProjectivePlane := Classical.arbitrary _
  let := realProjectivePlaneWedge_pathConnectedSpace x x
  exact ⟨WedgeAt RealProjectivePlane RealProjectivePlane x x, inferInstance,
    realProjectivePlaneWedge_compactSpace x x, inferInstance,
    realProjectivePlaneWedge_cwComplexSpace x x, projectivePlane_not_finiteFundamentalGroup x,
    realProjectivePlaneWedge_fixedPointProperty x x⟩

/-- TBE-OP-4984. An infinite fundamental group is compatible with rational acyclicity. -/
theorem proved4984 :
    CompactConnectedCwComplexesRowMUA2x023NotFiniteFundamentalGroupAndRationaH987B9B := by
  let x : RealProjectivePlane := Classical.arbitrary _
  let := realProjectivePlaneWedge_pathConnectedSpace x x
  exact ⟨WedgeAt RealProjectivePlane RealProjectivePlane x x, inferInstance,
    realProjectivePlaneWedge_compactSpace x x, inferInstance,
    realProjectivePlaneWedge_cwComplexSpace x x, projectivePlane_not_finiteFundamentalGroup x,
    realProjectivePlaneWedge_rationallyAcyclic x x⟩

end TopologyByExample.OpenProblems.Solutions.ProjectiveWedge
