---
name: A Fréchet–Urysohn criterion for the one-point compactification of a completely normal space
kind: general
status: lean
lean: TopologyByExample.CompactHausdorff.frechetUrysohn_onePoint_iff
concerns:
  properties: [t2, weakly-locally-compact, completely-normal, frechet-urysohn, countably-compact, compact]
  operators: [one-point-compactification]
---
## Statement

Let $X$ be [Hausdorff](../properties/t2.md),
[weakly locally compact](../properties/weakly-locally-compact.md) and
[completely normal](../properties/completely-normal.md). The
[one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md) if and only
if every [countably compact](../properties/countably-compact.md) subset
of $X$ is [compact](../properties/compact.md).

## Proof

The compactification is [Hausdorff](one-point-compactification-t2.md),
[compact](one-point-compactification-compact.md) and
[completely normal](one-point-compactification-completely-normal-of-t2.md).

*The Fréchet–Urysohn property of $X^*$.* If every countably compact
subset of $X$ is compact, the
[strong KC criterion](one-point-compactification-strongly-kc-criterion.md)
makes $X^*$ strongly KC. It is therefore
[Fréchet–Urysohn](countably-compact-completely-normal-strongly-kc-frechet.md)
because it is countably compact, completely normal and Hausdorff.

*Compactness of countably compact subsets of $X$.* If $X^*$ is
Fréchet–Urysohn, it is [sequential](frechet-urysohn-implies-sequential.md),
hence [strongly KC](t2-sequential-implies-strongly-kc.md). The same
[criterion](one-point-compactification-strongly-kc-criterion.md)
now gives the desired compactness. $\blacksquare$
