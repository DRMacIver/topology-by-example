/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.RegularNotCompletelyRegular

/-!
# A countably compact regular space that is not completely regular

Problem TBE-OP-4834 asks for a regular space that is countably compact but not completely
regular.

The corkscrew built from deleted ordinal squares `[0, ω₁]² \ {(ω₁, ω₁)}`, glued alternately along
their top and right edges and completed by two ideal ends, is regular and `T₁`, not completely
regular (every continuous real function takes the same value at the two ends), and sequentially
compact (problem TBE-OP-4869), hence countably compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4834

open RegularNotCompletelyRegular.SquareCorkscrew

/-- There is a regular, countably compact space that is not completely regular. -/
theorem proved :
    OpenProblems.FrontierMined.OtherPropsFrontier05RegularAndNotT35AndCountCompact :=
  ⟨Corkscrew, inferInstance, regularSpace, not_completelyRegularSpace,
    let _ := seqCompactSpace; inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4834
