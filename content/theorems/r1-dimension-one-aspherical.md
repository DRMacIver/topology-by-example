---
name: "Preregular spaces of dimension at most one are aspherical"
kind: implication
hypotheses: [r1, dim-at-most-one]
conclusion: aspherical
status: lean
lean: TopologyByExample.KolmogorovQuotient.aspherical_of_r1
---
## Statement

Every [preregular](../properties/r1.md) space of
[covering dimension at most one](../properties/dim-at-most-one.md)
is [aspherical](../properties/aspherical.md).

## Proof

The [Kolmogorov quotient is Hausdorff](kolmogorov-quotient-r1.md)
by preregularity, hence weak Hausdorff. Apply the
[dimension-one theorem for weak Hausdorff quotients](kolmogorov-quotient-homotopy-dimension-one.md). $\blacksquare$
