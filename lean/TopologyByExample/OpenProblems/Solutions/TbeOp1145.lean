/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.Solutions.CompactAbelian.DeterminedIffMetrizable

/-!
# Determined compact abelian groups are exactly the metrizable ones

Problem TBE-OP-1145 (Comfort, Raczkowski, Trigos-Arrieta; Comfort's chapter of Open Problems in
Topology II, Question 5.5) asks whether a compact Hausdorff abelian group is determined exactly
when its weight is below `ℵ₁`, that is, when it is metrizable. It is: the direction "determined
implies metrizable" is due to S. Hernández, S. Macario and F. J. Trigos-Arrieta (2008), with a
short proof by D. Dikranjan and D. Shakhmatov (arXiv:0807.3846, Corollary 2.6); the converse is
due to M. J. Chasco and L. Außenhofer. See
`CompactAbelian.isDeterminedAbelianGroup_iff_topWeight_lt_aleph_one` for the proof and its
departures from the sources. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1145

/-- **TBE-OP-1145 is proved**: determined compact abelian groups are exactly those of weight
below `ℵ₁`. -/
theorem proved : Opit2Ch38To55.ComfortDeterminedCompactAbelianIffMetrizable :=
  fun _ _ _ _ _ _ =>
    CompactAbelian.isDeterminedAbelianGroup_iff_topWeight_lt_aleph_one

end TopologyByExample.OpenProblems.Solutions.TbeOp1145
