/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.OpenProblems.Solutions.Sweep29CRigidPolish

/-!
# TBE-OP-5730: the rigid nowhere locally compact Polish space is not locally connected

We disprove `FrontierMined.PartialMatchRigidNowhereLocallyCompactPolishHasLocallyConnected`.
The space is the product of Baire space with the rigid dendrite minus one point above each
member of a countable set of base points. Baire space is uncountable, so some base point carries
no deleted point and its whole fibre, a copy of the rigid dendrite, lies in the space.
If the space were locally connected, the component of a point `(b, d)` of such a fibre would be
open. Its projection to Baire space is connected, hence a single point, so the component lies in
the fibre over `b`. But every neighbourhood of `(b, d)` contains a point `(c, d)` with `c ≠ b` a
base point carrying no deleted point. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5730

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5730 fails: the rigid nowhere locally compact Polish space is not locally
connected. -/
theorem disproved :
    ¬FrontierMined.PartialMatchRigidNowhereLocallyCompactPolishHasLocallyConnected :=
  Sweep29CRigidPolish.not_locallyConnectedSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5730
