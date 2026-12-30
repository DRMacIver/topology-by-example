---
name: 'Strong Choquet fibres over a scattered space'
kind: general
concerns:
  properties: [strongly-choquet, scattered]
status: lean
lean: TopologyByExample.BranchHedgehog.Choquet.fibres
---
## Statement

Let $f:X\to Y$ be continuous with $Y$
[scattered](../properties/scattered.md). If each nonempty
fibre of $f$ is [strongly Choquet](../properties/strongly-choquet.md),
then $X$ is strongly Choquet.

## Proof

For a nonempty closed set $A$ in $X$, take a point $y$
isolated in $f[A]$. There is an open set $V$ in $Y$
with $V\cap f[A]=\{y\}$. The nonempty relatively open
set $A\cap f^{-1}(V)$ lies in the strongly Choquet fibre
over $y$. Apply the [gluing theorem](strong-choquet-gluing.md).
$\blacksquare$
