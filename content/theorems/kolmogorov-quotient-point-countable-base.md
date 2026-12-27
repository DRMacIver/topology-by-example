---
name: 'The Kolmogorov quotient and point-countable bases'
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: point-countable-base
status: lean
lean: TopologyByExample.BasisMultiplicity.quotient_pointCountable
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
of $X$ has a [point-countable base](../properties/point-countable-base.md)
if and only if $X$ does.

## Proof

Every open set is a union of classes of indistinguishable
points. The quotient map therefore induces the original topology.
Apply the [surjective inducing map criterion](inducing-base-equivalence.md). $\blacksquare$
