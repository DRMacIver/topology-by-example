/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0833.LocallyConvexShrinking

/-!
# TBE-OP-1089: non-metrizable locally convex spaces are discretely selective

We prove `QagtPartQ3.TkachukNonmetrizableLocallyConvexDiscretelySelective`: every
non-metrizable Hausdorff locally convex real topological vector space is discretely selective,
that is, from every sequence of nonempty open sets one can select one point from each so that
the selected points form a closed discrete set. Selecting a point from each member of a discrete
family of open shrinkings gives such a set, since the space is `T₁`.

This is Problem 40 of V. V. Tkachuk's survey in Questions Answers Gen. Topology 41 (2023). It
follows from his theorem that a non-metrizable locally convex space has the discrete shrinking
property (Acta Math. Hungar. 170 (2023), 709–720; publisher abstract read, full text not read)
together with Proposition 5.17(a) of the survey (read), by which the discrete shrinking
property implies discrete selectivity. The proof formalized here is our own reconstruction,
not taken from the paper (see
`TopologyByExample.OpenProblems.Solutions.LocallyConvexShrinking`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1089

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.LocallyConvexShrinking

/-- **TBE-OP-1089** holds: every non-metrizable Hausdorff locally convex real topological vector
space is discretely selective. -/
theorem proved : QagtPartQ3.TkachukNonmetrizableLocallyConvexDiscretelySelective := by
  intro V _ _ _ h hnm U hU
  have : T2Space V := h.1
  obtain ⟨V', z, hV', hdisc⟩ := exists_discreteFamily_shrinking h hnm U hU
  exact ⟨z, fun n => (hV' n).2.2 (hV' n).2.1,
    IsDiscreteFamily.isClosed_isDiscrete_range hdisc fun n => (hV' n).2.1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1089
