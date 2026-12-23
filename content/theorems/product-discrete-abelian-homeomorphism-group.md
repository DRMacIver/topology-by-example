---
name: Two copies of a rigid connected space have an abelian homeomorphism group
kind: transfer
operator: product
clauses:
- - ~arg1.discrete
  - arg1.subsingleton
  - ~arg2.connected
  - arg2.subsingleton
  - arg1.at-least-three-points
  - ~arg2.rigid
  - result.abelian-homeomorphism-group
exchange: true
status: lean
lean: TopologyByExample.HomeoGroups.prodDiscrete_abelian_homeomorphism_group
---
## Statement

Let $D$ be a [discrete](../properties/discrete.md) space and $X$ a [connected](../properties/connected.md) space, both with at least two points. If $D$ has at most two points and $X$ is [rigid](../properties/rigid.md), the homeomorphism group of $D \times X$ is [abelian](../properties/abelian-homeomorphism-group.md).

The same holds with the two factors exchanged.

## Proof

The copies $\{d\}\times X$ are exactly the connected components, since each is connected and clopen. A homeomorphism $h$ therefore permutes them and has the form
$$
h(d,x)=(\sigma(d),h_d(x)),
$$
where $\sigma$ permutes $D$ and each $h_d$ is a homeomorphism of $X$.

If $X$ is rigid, every $h_d$ is the identity, so $h(d, x) = (\sigma(d), x)$ and $h \mapsto \sigma$ is an injective homomorphism into the symmetric group of $D$, which is abelian because $D$ has at most two points.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
