---
name: 'The Kolmogorov quotient and the almost P property'
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: almost-p-space
status: lean
lean: TopologyByExample.KolmogorovQuotient.almostP_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
is [an almost P-space](../properties/almost-p-space.md) if and only if $X$ is an almost P-space.

## Proof

Every open set of $X$ contains the entire indistinguishability class
of each of its points. It is therefore the preimage of an open set of
the quotient under the surjective quotient map.
Apply [invariance under inducing surjections](almost-p-space-inducing-surjections.md). $\blacksquare$
