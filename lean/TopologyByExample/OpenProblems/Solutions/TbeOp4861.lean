/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.Spaces.MillerCorkscrewAttachments

/-!
# A separable regular space that is not completely regular

Problem TBE-OP-4861 asks for a regular space that is separable but not completely regular.

The deleted rational Bernstein–Niemytzki corkscrew is such a space. Its building block is the
subspace of the Niemytzki plane consisting of the whole `x`-axis and the points of the open upper
half-plane with rational coordinates. Copies of it indexed by the integers are glued alternately
along a Bernstein set of the axis and along its complement, and an ideal end point is added at
the top. The gluing preserves regularity, the rational points of all levels form a countable dense
set, and every continuous real function takes the same value at the two ideal ends of the
undeleted corkscrew, which rules out complete regularity once the lower end is removed. The space
is moreover Hausdorff (indeed functionally Hausdorff), so the example is not a degenerate one.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4861

open TopologyByExample.S2MillerRefinements

/-- The deleted rational Bernstein–Niemytzki corkscrew is Hausdorff. -/
theorem t2Space : T2Space DeletedRatNiemytzkiCorkscrew := inferInstance

/-- There is a regular, separable space that is not completely regular. -/
theorem proved :
    TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier07RegularAndNotT35AndSeparable :=
  ⟨DeletedRatNiemytzkiCorkscrew, inferInstance, inferInstance,
    DeletedRatNiemytzkiCorkscrew.not_completelyRegularSpace, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4861
