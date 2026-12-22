---
name: "The double-power-continuum single-point blow-up reflects closed points"
kind: transfer
operator: single-point-super-blowup
clauses:
  - [~result.has-closed-point, arg1.has-closed-point]
status: lean
lean: TopologyByExample.IndiscreteProducts.blowBy_closedPoint
---
## Statement

If the [double-power-continuum single-point blow-up](../operators/single-point-super-blowup.md) $\hat X$ has [a closed point](../properties/has-closed-point.md), then so does $X$.

## Proof

If $X$ is empty, so is $\hat X$ and there is nothing to prove, so suppose that $X$ is nonempty. Every open set of $\hat X$ is the preimage of an open set of $X$ under the map $r$ collapsing the added points to the chosen point $b$, and $X$ embeds in $\hat X$. The class of points indistinguishable from $b$ in $\hat X$ has at least two elements. A closed singleton $\{z\}$ of $\hat X$ contains every point indistinguishable from $z$, so $z$ is not in the class of $b$. Hence $z$ is a point $x\ne b$ of $X$, and $\{x\}$ is closed in $X$. $\blacksquare$
