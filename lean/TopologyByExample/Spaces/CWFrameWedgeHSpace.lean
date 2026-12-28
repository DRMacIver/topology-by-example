/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFrameWedgeBase
import TopologyByExample.Theorems.WedgeHSpaceSummand

/-!
# Pointed domination of a wedge summand

If the unit lies off the summand, modify the inclusion near the vertex to
send that vertex to the unit. A pointed contraction of an open neighbourhood
suffices for this step. The path extension argument is adapted from
`HSpaceTransfer`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CWFrame.Wedge.Based

open Set Topology CWComplexes WedgeAt
open scoped unitInterval

variable (b c : Based)

/-- A path-connected second summand allows the inclusion of the first
to be deformed into a pointed homotopy section. -/
theorem wedge_noH {Y : Type} [TopologicalSpace Y] [PathConnectedSpace Y] (y₀ : Y)
    (hb : ¬AdmitsHSpaceStructure b.X) :
    ¬AdmitsHSpaceStructure (WedgeAt b.X Y b.pt y₀) :=
  fun h ↦ hb (WedgeAt.admitsHSpaceStructure_left b.opened b.mem b.contraction h)

/-- Apply pointed domination to a pair of based complexes. -/
theorem join_noH (hc : PathConnectedSpace c.X) (hb : ¬AdmitsHSpaceStructure b.X) :
    ¬AdmitsHSpaceStructure (b.join c).X :=
  b.wedge_noH c.pt hb

end TopologyByExample.CWFrame.Wedge.Based
