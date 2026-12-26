---
name: Strong Fréchet–Urysohn selection and the cofinite-point extension
kind: transfer
operator: cofinite-point
rule: iff-all
property: strongly-frechet-urysohn
status: lean
lean: TopologyByExample.CofinitePoint.strong_iff
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) of $X$
is [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md) if and only
if $X$ is strongly Fréchet–Urysohn.

## Proof

The property [passes to the original subspace](strong-frechet-induced.md).
Conversely, suppose $X$ is strongly Fréchet–Urysohn. It is
Fréchet–Urysohn and [has $\alpha_4$](strongly-frechet-urysohn-implies-alpha-4.md).
The extension retains both the [Fréchet–Urysohn property](cofinite-point-frechet-urysohn.md)
and [$\alpha_4$](cofinite-point-alpha-properties.md). Their
[combination](frechet-urysohn-alpha-4-implies-strongly-frechet-urysohn.md)
gives strong selection. $\blacksquare$
