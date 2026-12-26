---
name: Strong Fréchet–Urysohn selection in the Alexandroff duplicate
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: strongly-frechet-urysohn
status: lean
lean: TopologyByExample.AlexandroffDuplicate.strong_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) of $X$
is [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md) if and only
if $X$ is strongly Fréchet–Urysohn.

## Proof

The property [passes to the inner subspace](strong-frechet-induced.md).
Conversely, suppose $X$ is strongly Fréchet–Urysohn. It is
Fréchet–Urysohn and [has $\alpha_4$](strongly-frechet-urysohn-implies-alpha-4.md).
The duplicate retains both the [Fréchet–Urysohn property](alexandroff-duplicate-frechet-urysohn.md)
and [$\alpha_4$](alexandroff-duplicate-alpha-properties.md). Their
[combination](frechet-urysohn-alpha-4-implies-strongly-frechet-urysohn.md)
gives strong selection. $\blacksquare$
