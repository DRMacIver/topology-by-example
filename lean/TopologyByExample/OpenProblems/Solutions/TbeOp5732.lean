/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.OpenProblems.Solutions.Sweep29CRigidPolish

/-!
# TBE-OP-5732: the rigid nowhere locally compact Polish space is not totally disconnected

We disprove `FrontierMined.PartialMatchRigidNowhereLocallyCompactPolishHasTotallyDisconnected`.
The space is the product of Baire space with the rigid dendrite minus one point above each
member of a countable set of base points. Baire space is uncountable, so some base point carries
no deleted point and its whole fibre, a copy of the rigid dendrite, lies in the space.
That fibre is connected and has more than one point. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5732

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5732 fails: the rigid nowhere locally compact Polish space is not totally
disconnected. -/
theorem disproved :
    ¬FrontierMined.PartialMatchRigidNowhereLocallyCompactPolishHasTotallyDisconnected :=
  Sweep29CRigidPolish.not_totallyDisconnectedSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5732
