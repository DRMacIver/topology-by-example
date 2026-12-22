---
name: Strong local homogeneity passes from copies of a connected space to the space
kind: transfer
operator: product
clauses:
- - ~arg1.discrete
  - arg1.subsingleton
  - ~arg2.connected
  - arg2.subsingleton
  - ~result.strongly-locally-homogeneous
  - arg2.strongly-locally-homogeneous
exchange: true
status: lean
lean: TopologyByExample.HomeoGroups.prodDiscrete_strongly_locally_homogeneous_reflects
---
## Statement

Let $D$ be a [discrete](../properties/discrete.md) space and $X$ a [connected](../properties/connected.md) space, both with at least two points. If $D \times X$ is [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md), so is $X$.

The same holds with the two factors exchanged.

## Proof

The copies $\{d\}\times X$ are exactly the connected components, since each is connected and clopen. A homeomorphism $h$ therefore permutes them and has the form
$$
h(d,x)=(\sigma(d),h_d(x)),
$$
where $\sigma$ permutes $D$ and each $h_d$ is a homeomorphism of $X$.

Fix $d\in D$. Inside each neighbourhood $\{d\}\times W$ of $(d,x)$ choose a basic open set $\{d\}\times V$ containing $(d,x)$ on which homeomorphisms fixing the exterior act transitively. Each such map preserves this copy of $X$ and restricts to a homeomorphism fixing $X\setminus V$ pointwise. Thus the sets $V$ form the required base.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
