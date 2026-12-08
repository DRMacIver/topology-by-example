/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.RegularNotCompletelyRegular

/-!
# A sequentially compact regular space that is not completely regular

Problem TBE-OP-4869 asks for a regular space that is sequentially compact but not completely
regular.

Take the deleted ordinal square `[0, ω₁]² \ {(ω₁, ω₁)}`, glue copies of it indexed by the integers
alternately along their top edges `[0, ω₁) × {ω₁}` and their right edges `{ω₁} × [0, ω₁)`, and add
two ideal ends whose neighbourhoods contain all levels beyond some index (a variant of the
Tychonoff corkscrew). The result is regular and `T₁`. It is sequentially compact: the deleted
square is, since a sequence of countable ordinals cannot converge to `ω₁`, and a sequence of the
corkscrew either meets one level infinitely often or has a subsequence running off to an end.
It is not completely regular: a continuous real function on the deleted square is eventually
constant on both edges with the same value, so along the gluing every continuous real function on
the corkscrew takes the same value at the two ends, and the upper end cannot be separated from
the lower one.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4869

open RegularNotCompletelyRegular.SquareCorkscrew

/-- There is a regular, sequentially compact space that is not completely regular. -/
theorem proved :
    OpenProblems.FrontierMined.OtherPropsFrontier16RegularAndNotT35AndSeqCompact :=
  ⟨Corkscrew, inferInstance, regularSpace, not_completelyRegularSpace, seqCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4869
