---
name: Strict Fréchet–Urysohn selection and the cofinite-point extension
kind: transfer
operator: cofinite-point
rule: iff-all
property: strictly-frechet-urysohn
status: lean
lean: TopologyByExample.CofinitePoint.strict_iff
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) of $X$
is [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md) if and only
if $X$ is strictly Fréchet–Urysohn.

## Proof

The property [passes to the original subspace](strict-frechet-induced.md).
Conversely, suppose $X$ is strictly Fréchet–Urysohn. It is
Fréchet–Urysohn and [has $\alpha_2$](strictly-frechet-urysohn-implies-alpha-2.md).
The extension retains both the [Fréchet–Urysohn property](cofinite-point-frechet-urysohn.md)
and [$\alpha_2$](cofinite-point-alpha-properties.md). Their
[combination](frechet-urysohn-alpha-2-implies-strictly-frechet-urysohn.md)
gives strict selection. $\blacksquare$
