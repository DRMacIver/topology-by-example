---
name: 'Star-Lindelöfness of the Kolmogorov quotient'
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: star-lindelof
status: lean
lean: TopologyByExample.StarCover.FamilyStar.quotient_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
is [star-Lindelöf](../properties/star-lindelof.md) if and only if $X$ is.

## Proof

Every open set in $X$ is a union of indistinguishability classes.
It is therefore the preimage of its open image in the quotient.
Apply [invariance under inducing surjections](family-star-inducing-surjections.md). $\blacksquare$
