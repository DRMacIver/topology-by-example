---
name: 'The Kolmogorov quotient of a zero-dimensional space is totally path disconnected'
kind: general
concerns:
  properties: [zero-dimensional, totally-path-disconnected]
status: lean
lean: TopologyByExample.LocalHomotopy.pathlessQuotient
---
## Statement

The Kolmogorov quotient of any [zero-dimensional](../properties/zero-dimensional.md)
space is [totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

Any path in the quotient lifts along a [continuous section](kolmogorov-quotient-homotopy-equivalence.md).
A clopen set containing one point of this lifted path contains the
whole path by connectedness. Since clopen sets form a basis, all points
of the lifted path are indistinguishable and have the same image
in the quotient. $\blacksquare$
