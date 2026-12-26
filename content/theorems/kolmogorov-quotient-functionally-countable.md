---
name: Functional countability and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: functionally-countable
status: lean
lean: TopologyByExample.FunctionallyCountable.quotient_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
of $X$ is [functionally countable](../properties/functionally-countable.md) if and only if $X$ is.

## Proof

Every open set is a union of classes of indistinguishable points.
The quotient map is therefore an
[inducing surjection](functionally-countable-inducing-surjections.md). $\blacksquare$
