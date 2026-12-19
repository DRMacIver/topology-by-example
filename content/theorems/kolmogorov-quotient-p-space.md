---
name: P-spaces and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: p-space
status: lean
lean: TopologyByExample.QuotientCoverTests.pSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
is a [P-space](../properties/p-space.md) if and only if $X$ is.

## Proof

Every open set in $X$ is a union of fibres of the quotient map.
Thus it is the inverse image of an open set in the quotient.
Inverse images commute with countable intersections, and a subset
of the quotient is open exactly when its inverse image is open.
Hence countable intersections of open sets are open in one space
if and only if they are open in the other. $\blacksquare$
