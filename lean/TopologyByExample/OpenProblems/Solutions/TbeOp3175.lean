/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0833.LocallyConvexShrinking

/-!
# TBE-OP-3175: non-metrizable locally convex spaces have the disjoint shrinking property

We prove `QagtPartQ3.TkachukNonmetrizableLocallyConvexDisjointShrinking`: every non-metrizable
Hausdorff locally convex real topological vector space has the disjoint shrinking property, that
is, every sequence of nonempty open sets has pairwise disjoint nonempty open subsets. This follows
from the discrete shrinking property, since the members of a discrete family are pairwise
disjoint.

This is Problem 39 of V. V. Tkachuk's survey in Questions Answers Gen. Topology 41 (2023), and
the result is due to him (Acta Math. Hungar. 170 (2023), 709–720): its publisher abstract (read;
the full text was not) states that a locally convex space has the disjoint shrinking property
if and only if its weight is uncountable, and that it has the discrete shrinking property if
and only if it is not metrizable. The survey (Proposition 5.17(a), read) notes that the
discrete shrinking property implies the disjoint one. The proof formalized here is our own
reconstruction, not taken from the paper (see
`TopologyByExample.OpenProblems.Solutions.LocallyConvexShrinking`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3175

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.LocallyConvexShrinking

/-- **TBE-OP-3175** holds: every non-metrizable Hausdorff locally convex real topological vector
space has the disjoint shrinking property. -/
theorem proved : QagtPartQ3.TkachukNonmetrizableLocallyConvexDisjointShrinking := by
  intro V _ _ _ h hnm U hU
  obtain ⟨V', z, hV', hdisc⟩ := exists_discreteFamily_shrinking h hnm U hU
  exact ⟨V', fun n => ⟨(hV' n).1, ⟨z n, (hV' n).2.1⟩, (hV' n).2.2⟩,
    IsDiscreteFamily.pairwise_disjoint hdisc⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3175
