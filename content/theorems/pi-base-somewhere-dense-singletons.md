---
name: 'A T₀ subspace of a space of countable π-weight has only countably many points whose closure has nonempty interior'
kind: general
concerns:
  properties: [countable-pi-weight, t0, has-isolated-point]
status: lean
lean: TopologyByExample.NodecObstruction.few_large
---
## Statement

Let $Y$ be a $T_0$ subspace of a space $X$ of
[countable π-weight](../properties/countable-pi-weight.md).
Only countably many $y\in Y$ have
$\operatorname{int}_X\overline{\{y\}}\ne\varnothing$.

## Proof

For each such $y$ choose a nonempty member $B$ of a fixed countable
π-base with $B\subseteq\overline{\{y\}}$. Since $B$ is open and
meets the closure, $y\in B$. If $y,z$ have the same chosen member,
each lies in the closure of the other singleton. The points are
indistinguishable in $X$ and hence in $Y$, so $y=z$. $\blacksquare$
