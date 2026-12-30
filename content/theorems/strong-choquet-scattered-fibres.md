---
name: 'A space with strongly Choquet fibres over a scattered space is strongly Choquet'
kind: general
concerns:
  properties: [strongly-choquet, scattered]
status: lean
lean: TopologyByExample.BranchHedgehog.Choquet.fibres
---
## Statement

Let $f:X\to Y$ be a continuous map to a
[scattered](../properties/scattered.md) space $Y$. If each nonempty
fibre of $f$ is [strongly Choquet](../properties/strongly-choquet.md)
as a subspace of $X$, then $X$ is strongly Choquet.

## Proof

For a nonempty closed set $A$ in $X$, take a point $y$
isolated in $f[A]$. There is an open set $V$ in $Y$
with $V\cap f[A]=\{y\}$. The nonempty relatively open
set $A\cap f^{-1}(V)$ lies in the strongly Choquet fibre
over $y$. Apply the [gluing theorem](strong-choquet-gluing.md).
$\blacksquare$
