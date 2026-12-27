---
name: 'Strong zero-dimensionality passes to retracts'
kind: general
concerns:
  properties: [strongly-zero-dimensional]
status: lean
lean: TopologyByExample.StronglyZeroDimensionalSpace.of_retraction
---
## Statement

Let $p:Y\to X$ and $s:X\to Y$ be continuous with $p\circ s=\mathrm{id}_X$.
If $Y$ is [strongly zero-dimensional](../properties/strongly-zero-dimensional.md),
then so is $X$.

## Proof

For disjoint zero sets $A,B$ in $X$, the inverse images $p^{-1}(A)$ and
$p^{-1}(B)$ are disjoint zero sets in $Y$. Given a clopen separator $V$ there,
$s^{-1}(V)$ is clopen in $X$ and separates $A$ from $B$. $\blacksquare$
