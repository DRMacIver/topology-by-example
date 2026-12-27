---
name: Strict Fréchet–Urysohn selection in the Alexandroff duplicate
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: strictly-frechet-urysohn
status: lean
lean: TopologyByExample.AlexandroffDuplicate.strict_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) of $X$
is [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md) if and only
if $X$ is strictly Fréchet–Urysohn.

## Proof

The property [passes to the inner subspace](strict-frechet-induced.md).
Conversely, suppose $X$ is strictly Fréchet–Urysohn. It is
Fréchet–Urysohn and [has $\alpha_2$](strictly-frechet-urysohn-implies-alpha-2.md).
The duplicate retains both the [Fréchet–Urysohn property](alexandroff-duplicate-frechet-urysohn.md)
and [$\alpha_2$](alexandroff-duplicate-alpha-properties.md). Their
[combination](frechet-urysohn-alpha-2-implies-strictly-frechet-urysohn.md)
gives strict selection. $\blacksquare$
