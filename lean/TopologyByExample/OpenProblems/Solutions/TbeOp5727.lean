/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.OpenProblems.Solutions.Sweep29CComb

/-!
# TBE-OP-5727: the rigid compact comb attachment has no countable dispersion set

We disprove `FrontierMined.PartialMatchRigidCompactCombAttachmentHasHasCountableDispersionSet`.
The base of the attachment, the comb space times `[0, 1]`, embeds in it as a closed
subspace, and contains the square formed by the base segment of the comb times `[0, 1]`. The
plane maps continuously and injectively into that square, and the plane has no countable
dispersion set; a continuous injection pulls a countable dispersion set back, so none of these
spaces has one. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5727

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5727 fails: the rigid compact comb attachment has no countable dispersion set. -/
theorem disproved :
    ¬FrontierMined.PartialMatchRigidCompactCombAttachmentHasHasCountableDispersionSet :=
  Sweep29CComb.not_hasCountableDispersionSet

end TopologyByExample.OpenProblems.Solutions.TbeOp5727
