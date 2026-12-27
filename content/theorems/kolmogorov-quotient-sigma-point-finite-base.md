---
name: 'The Kolmogorov quotient and σ-point-finite bases'
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: sigma-point-finite-base
status: lean
lean: TopologyByExample.BasisMultiplicity.quotient_sigmaPointFinite
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
of $X$ has a [σ-point-finite base](../properties/sigma-point-finite-base.md)
if and only if $X$ does.

## Proof

Every open set is a union of classes of indistinguishable
points. The quotient map therefore induces the original topology.
Apply the [surjective inducing map criterion](inducing-base-equivalence.md). $\blacksquare$
