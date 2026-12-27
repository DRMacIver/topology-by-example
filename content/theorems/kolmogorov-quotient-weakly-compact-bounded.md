---
name: 'Weak compact-boundedness of the Kolmogorov quotient'
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: weakly-compact-bounded
status: lean
lean: TopologyByExample.WeaklyCompactBoundedSpace.quotient_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$ is
[weakly compact-bounded](../properties/weakly-compact-bounded.md)
if and only if $X$ is.

## Proof

Each open set is the full preimage of its image in the quotient, and
that image is open. Now use
[invariance under inducing surjections](weakly-compact-bounded-inducing-surjections.md). $\blacksquare$
