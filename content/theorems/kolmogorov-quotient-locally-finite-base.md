---
name: 'The Kolmogorov quotient and locally finite bases'
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: locally-finite-base
status: lean
lean: TopologyByExample.BasisMultiplicity.quotient_locallyFinite
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
of $X$ has a [locally finite base](../properties/locally-finite-base.md)
if and only if $X$ does.

## Proof

Every open set is a union of classes of indistinguishable
points. The quotient map therefore induces the original topology.
Apply the [surjective inducing map criterion](inducing-base-equivalence.md). $\blacksquare$
