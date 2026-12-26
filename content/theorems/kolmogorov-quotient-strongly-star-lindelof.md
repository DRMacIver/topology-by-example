---
name: 'Strong star-Lindelöfness of the Kolmogorov quotient'
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: strongly-star-lindelof
status: lean
lean: TopologyByExample.StarCover.PointStar.quotient_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
is [strongly star-Lindelöf](../properties/strongly-star-lindelof.md) if and only if $X$ is.

## Proof

Every open set in $X$ is a union of indistinguishability classes.
It is therefore the preimage of its open image in the quotient.
Apply [invariance under inducing surjections](point-star-inducing-surjections.md). $\blacksquare$
