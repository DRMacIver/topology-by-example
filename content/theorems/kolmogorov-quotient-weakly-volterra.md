---
name: 'The Kolmogorov quotient and the weak Volterra property'
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: weakly-volterra
status: lean
lean: TopologyByExample.KolmogorovQuotient.weaklyVolterra_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
is [weakly Volterra](../properties/weakly-volterra.md) if and only if $X$ is weakly Volterra.

## Proof

Every open set of $X$ contains the entire indistinguishability class
of each of its points. It is therefore the preimage of an open set of
the quotient under the surjective quotient map.
Apply [invariance under inducing surjections](weakly-volterra-inducing-surjections.md). $\blacksquare$
