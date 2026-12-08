/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.RegularNotCompletelyRegular

/-!
# A first countable regular space that is not completely regular

Problem TBE-OP-4868 asks for a regular space that is first countable but not completely regular.

The deleted rational Bernstein–Niemytzki corkscrew is such a space. It is built from the subspace
of the Niemytzki plane consisting of the whole `x`-axis and the points of the open upper
half-plane with rational coordinates: copies indexed by the integers are glued alternately along
a Bernstein set of the axis and along its complement, and an ideal end point is added at the top.
It is regular and `T₂` but not completely regular. It is first countable: the Niemytzki plane is
first countable, so is the integer-indexed sum with its two ideal ends (the ends have the
neighbourhood bases of tails), and the gluing map is closed with finite fibres, so it preserves
first countability; removing the lower end leaves an open subspace. The same space is also
separable (problem TBE-OP-4861).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4868

open TopologyByExample.S2MillerRefinements

/-- The deleted rational Bernstein–Niemytzki corkscrew is first countable. -/
theorem firstCountableTopology : FirstCountableTopology DeletedRatNiemytzkiCorkscrew :=
  inferInstance

/-- The deleted rational Bernstein–Niemytzki corkscrew is Hausdorff. -/
theorem t2Space : T2Space DeletedRatNiemytzkiCorkscrew := inferInstance

/-- There is a regular, first countable space that is not completely regular. -/
theorem proved :
    TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier15RegularAndNotT35AndC1 :=
  ⟨DeletedRatNiemytzkiCorkscrew, inferInstance, inferInstance,
    DeletedRatNiemytzkiCorkscrew.not_completelyRegularSpace, firstCountableTopology⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4868
