---
name: Countable type and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: countable-type
status: lean
lean: TopologyByExample.KolmogorovQuotient.countableType_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
is [of countable type](../properties/countable-type.md) if and only if $X$ is.

## Proof

Every open set is a union of classes of topologically indistinguishable
points, so it is the preimage of an open set in the quotient. The quotient
map is continuous and onto. Apply the
[theorem on inducing surjections](countable-type-inducing-surjections.md). $\blacksquare$
