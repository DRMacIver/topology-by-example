---
name: "Torsion-free fundamental groups of preregular spaces in dimension at most one"
kind: implication
hypotheses: [r1, dim-at-most-one]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.KolmogorovQuotient.torsionFree_of_r1
---
## Statement

Every [preregular](../properties/r1.md) space of
[covering dimension at most one](../properties/dim-at-most-one.md)
has a [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

The [Kolmogorov quotient is Hausdorff](kolmogorov-quotient-r1.md)
by preregularity, hence weak Hausdorff. Apply the
[dimension-one theorem for weak Hausdorff quotients](kolmogorov-quotient-homotopy-dimension-one.md). $\blacksquare$
