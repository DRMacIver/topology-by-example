---
name: 'Strong star-compactness of the Kolmogorov quotient'
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: strongly-star-compact
status: lean
lean: TopologyByExample.StarCover.PointStar.quotient_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
is [strongly star-compact](../properties/strongly-star-compact.md) if and only if $X$ is.

## Proof

Every open set in $X$ is a union of indistinguishability classes.
It is therefore the preimage of its open image in the quotient.
Apply [invariance under inducing surjections](point-star-inducing-surjections.md). $\blacksquare$
