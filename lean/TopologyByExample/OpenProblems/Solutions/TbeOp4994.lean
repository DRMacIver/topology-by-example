/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
public import TopologyByExample.OpenProblems.Solutions.Sweep29GFigureEightRP3

/-!
# TBE-OP-4994: a compact connected CW-complex with torsion in its fundamental group, no topological
group structure and a fixed-point-free homeomorphism

The statement asks for a compact connected CW-complex with the listed properties. The answer is yes:
`FigureEight × RealProjectiveThreeSpace` is a compact connected CW-complex that has torsion in its
fundamental group (the factor of order two from real projective three-space), has a fixed-point-free
homeomorphism (the identity times one of real projective three-space), and is not an H-space (the
figure eight factor is not one), so it admits no topological group structure. A short argument from
the library's product lemmas; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4994

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29GFigureEightRP3

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-4994: there is a compact connected CW-complex with torsion in its fundamental group, no
topological group structure and a fixed-point-free homeomorphism. -/
theorem proved :
    CompactConnectedCwComplexesRowMUA3x033NotTorsionFreeFundamentalGroupAndNoHFD997C :=
  ⟨W, inferInstance, not_admitsTopologicalGroupStructure, compactSpace, preconnectedSpace,
    cwComplexSpace, not_homeomorphismFixedPointProperty, not_torsionFreeFundamentalGroupSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4994
