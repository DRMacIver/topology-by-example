/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
public import TopologyByExample.OpenProblems.Solutions.Sweep29GFigureEightRP3

/-!
# TBE-OP-4992: a compact connected CW-complex with nonabelian fundamental group and a
fixed-point-free homeomorphism

The statement asks for a compact connected CW-complex with the listed properties. The answer is yes:
`FigureEight × RealProjectiveThreeSpace` is a compact connected CW-complex that has nonabelian
fundamental group (the figure eight factor), and the product of the identity with a fixed-point-free
homeomorphism of real projective three-space has no fixed point. A short argument from the library's
product lemmas; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4992

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29GFigureEightRP3

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-4992: there is a compact connected CW-complex with nonabelian fundamental group and a
fixed-point-free homeomorphism. -/
theorem proved :
    CompactConnectedCwComplexesRowMUA2x031NotAbelianFundamentalGroupAndNotHomH26ACCB :=
  ⟨W, inferInstance, not_abelianFundamentalGroupSpace, compactSpace, preconnectedSpace,
    cwComplexSpace, not_homeomorphismFixedPointProperty⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4992
