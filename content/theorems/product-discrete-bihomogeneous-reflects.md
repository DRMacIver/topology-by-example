---
name: Bihomogeneity of copies of a connected space passes to the space
kind: transfer
operator: product
clauses:
- - ~arg1.discrete
  - arg1.subsingleton
  - ~arg2.connected
  - arg2.subsingleton
  - ~result.bihomogeneous
  - arg2.bihomogeneous
status: lean
lean: TopologyByExample.HomeoGroups.prodDiscrete_bihomogeneous_reflects
---
## Statement

Let $D$ be a [discrete](../properties/discrete.md) space and $X$ a [connected](../properties/connected.md) space, both with at least two points. If $D \times X$ is [bihomogeneous](../properties/bihomogeneous.md), so is $X$.

## Proof

The copies $\{d\}\times X$ are exactly the connected components, since each is connected and clopen. A homeomorphism $h$ therefore permutes them and has the form
$$
h(d,x)=(\sigma(d),h_d(x)),
$$
where $\sigma$ permutes $D$ and each $h_d$ is a homeomorphism of $X$.

Fix $d \in D$. A homeomorphism $h$ interchanging $(d, x)$ and $(d, y)$ has $h_d(x) = y$ and $h_d(y) = x$. $\blacksquare$
