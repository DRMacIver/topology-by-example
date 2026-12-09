/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0833.LocallyConvexShrinking

/-!
# TBE-OP-0833: non-metrizable locally convex spaces have the discrete shrinking property

We prove `QagtPartQ3.TkachukNonmetrizableLocallyConvexDiscreteShrinking`: every non-metrizable
Hausdorff locally convex real topological vector space has the discrete shrinking property, that
is, every sequence of nonempty open sets has nonempty open subsets forming a discrete family.

This is Problem 38 of V. V. Tkachuk's survey in Questions Answers Gen. Topology 41 (2023), and
the result is due to him (Acta Math. Hungar. 170 (2023), 709–720). The full text of that paper
was not read; its publisher abstract (read) states the result. The proof formalized here is our
own reconstruction, not taken from the paper (see
`TopologyByExample.OpenProblems.Solutions.LocallyConvexShrinking`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0833

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.LocallyConvexShrinking

/-- **TBE-OP-0833** holds: every non-metrizable Hausdorff locally convex real topological vector
space has the discrete shrinking property. -/
theorem proved : QagtPartQ3.TkachukNonmetrizableLocallyConvexDiscreteShrinking := by
  intro V _ _ _ h hnm U hU
  obtain ⟨V', z, hV', hdisc⟩ := exists_discreteFamily_shrinking h hnm U hU
  exact ⟨V', fun n => ⟨(hV' n).1, ⟨z n, (hV' n).2.1⟩, (hV' n).2.2⟩, hdisc⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0833
