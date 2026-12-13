/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep29E1Witnesses

/-!
# TBE-OP-5154: a regular countably compact space, not completely regular or totally separated

We prove that some space is regular and countably compact but neither completely regular nor totally
separated. The witness is the sequentially compact Tychonoff corkscrew
(`SeqCompactTychonoffCorkscrew`), which the library shows is regular, sequentially compact (hence
countably compact) and not completely regular. Every continuous real function on it takes the same
value at its two ends; a clopen set containing one end but not the other would give a continuous
function separating them, so the space is not totally separated. A short argument; not claimed as
new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5154

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5154 holds: the sequentially compact Tychonoff corkscrew is regular and countably compact
but neither completely regular nor totally separated. -/
theorem proved :
    OtherPropertiesRowMUA4x005RegularAndNotCompletelyRegularAndNotTotallySepaHFBE8AF := by
  have := seqCompactTychonoffCorkscrew_seqCompact
  exact ⟨SeqCompactTychonoffCorkscrew, inferInstance,
    seqCompactTychonoffCorkscrew_not_completelyRegular, inferInstance,
    seqCompactTychonoffCorkscrew_regular, seqCompactTychonoffCorkscrew_not_totallySeparatedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5154
