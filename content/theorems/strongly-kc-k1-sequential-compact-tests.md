---
name: 'Sequential compactness tests in strongly KC $k_1$-spaces'
kind: general
concerns:
  properties: [strongly-kc, k1-space, sequentially-compact, sequential]
status: lean
lean: TopologyByExample.StronglyKCSpace.sequential_of_compact_tests
---
## Statement

Let $X$ be a [strongly KC](../properties/strongly-kc.md)
[$k_1$-space](../properties/k1-space.md). If every compact subspace of $X$
is [sequentially compact](../properties/sequentially-compact.md), then $X$
is [sequential](../properties/sequential.md).

## Proof

Each subspace inherits the strongly KC property. A countably compact set
in the subspace is countably compact in $X$, hence closed in $X$ and
therefore relatively closed.

If $A$ is sequentially closed in $X$ and $C$ is compact, then $C$ is
[sequential](sequentially-compact-strongly-kc-implies-sequential.md)
by hypothesis and the preceding observation. The trace $A\cap C$ is
sequentially closed in $C$, so it is closed there. The $k_1$ test gives
closedness of $A$. $\blacksquare$
