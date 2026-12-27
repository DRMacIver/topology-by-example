---
name: 'Compact-boundedness of the Kolmogorov quotient'
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: compact-bounded
status: lean
lean: TopologyByExample.CompactBoundedSpace.quotient_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$ is
[compact-bounded](../properties/compact-bounded.md)
if and only if $X$ is.

## Proof

Each open set is the full preimage of its image in the quotient, and
that image is open. Now use
[invariance under inducing surjections](compact-bounded-inducing-surjections.md). $\blacksquare$
