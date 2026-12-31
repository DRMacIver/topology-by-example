---
name: 'Compact sets meet finitely many indistinguishability classes in R₁ nodec spaces with open orbits'
kind: general
concerns:
  properties: [nodec, open-orbits, r1, anticompact]
status: lean
lean: TopologyByExample.NodecDensity.compact_classes
---
## Statement

In an [R₁](../properties/r1.md) [nodec](../properties/nodec.md)
space with [open homeomorphism orbits](../properties/open-orbits.md),
the [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is [anticompact](../properties/anticompact.md), and each
[compact](../properties/compact.md) set of the original space
meets only finitely many classes of indistinguishable points.

## Proof

The quotient is [Hausdorff](kolmogorov-quotient-r1.md), so
sequences have unique limits. It is [nodec](kolmogorov-quotient-nodec.md)
and has [open orbits](kolmogorov-quotient-open-orbits.md).
Thus it is [anticompact](nodec-open-orbits-unique-limits-imply-anticompact.md).
For the final assertion apply this to the image of a compact
set under the quotient map. $\blacksquare$
