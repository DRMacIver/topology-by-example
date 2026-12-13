/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
public import TopologyByExample.OpenProblems.Solutions.Sweep30HDoubleArrow

/-!
# TBE-OP-5595: the double arrow is strongly 2-homogeneous

We prove
`FrontierMined.PartialMatchDoubleArrowHasStrongly2Homogeneous`: any ordered pair of
distinct points of the double arrow space can be carried to any other ordered pair of distinct
points by a self-homeomorphism.

Cutting the double arrow at a jump `(c, 0) ⋖ (c, 1)` splits it into two clopen intervals, each
order-isomorphic (by an affine change of the first coordinate) and hence homeomorphic to the whole
space. Swapping the two halves moves any point of the upper arrow to the least point, and the
order-reversing homeomorphism `(x, i) ↦ (1 - x, 1 - i)` handles points of the lower arrow. Given
`p < q`, cutting at a jump between them and moving `p` to the least point of the left half and `q`
to the greatest point of the right half carries `(p, q)` to (least point, greatest point); the
reversal handles pairs in the opposite order. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5595

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5595 holds: the double arrow space is strongly 2-homogeneous. -/
theorem proved : FrontierMined.PartialMatchDoubleArrowHasStrongly2Homogeneous :=
  Sweep30HDoubleArrow.stronglyTwoHomogeneousSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5595
