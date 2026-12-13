/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.OpenProblems.Solutions.Sweep29CRigidPolish

/-!
# TBE-OP-5733: the rigid nowhere locally compact Polish space is not totally separated

We disprove `FrontierMined.PartialMatchRigidNowhereLocallyCompactPolishHasTotallySeparated`.
The space is the product of Baire space with the rigid dendrite minus one point above each
member of a countable set of base points. Baire space is uncountable, so some base point carries
no deleted point and its whole fibre, a copy of the rigid dendrite, lies in the space.
That fibre is connected and has more than one point, so the space is not even totally
disconnected. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5733

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5733 fails: the rigid nowhere locally compact Polish space is not totally
separated. -/
theorem disproved :
    ¬FrontierMined.PartialMatchRigidNowhereLocallyCompactPolishHasTotallySeparated :=
  fun h ↦ Sweep29CRigidPolish.not_totallyDisconnectedSpace
    (@TotallySeparatedSpace.totallyDisconnectedSpace _ _ h)

end TopologyByExample.OpenProblems.Solutions.TbeOp5733
