---
name: Products of arc connected spaces
kind: transfer
operator: product
clauses:
  - [~arg1.arc-connected, ~arg2.arc-connected, result.arc-connected]
  - [~arg1.locally-arc-connected, ~arg2.locally-arc-connected, result.locally-arc-connected]
exchange: true
status: lean
lean: TopologyByExample.Pilot.arcs_prod
lean_proof: "⟨fun h k ↦ TopologyByExample.Pilot.arcs_prod h k, fun h k ↦ TopologyByExample.Pilot.local_arcs_prod h k⟩"
---
## Statement

The [product](../operators/product.md) of two [arc connected](../properties/arc-connected.md) spaces
is arc connected. The product of two [locally arc connected](../properties/locally-arc-connected.md)
spaces is locally arc connected.

The same holds with the two factors exchanged.

## Proof

Let $X$ and $Y$ be arc connected, and let $(x,y)$ and $(x',y')$ be distinct points of $X\times Y$.
If $x\ne x'$ choose an arc $\alpha\colon[0,1]\to X$ from $x$ to $x'$, and otherwise let $\alpha$ be
constant. Choose $\beta\colon[0,1]\to Y$ from $y$ to $y'$ in the same way. At least one of the two
maps is an arc, say $\alpha$. The map $\gamma=(\alpha,\beta)$ is continuous and injective, and
$t=\alpha^{-1}(\pi(\gamma(t)))$, where $\pi$ is the projection to $X$. So $\gamma$ has a continuous
inverse on its image and is an arc. The other case is the same.

If $X$ and $Y$ are locally arc connected, they have bases of open arc connected sets. The products
of a member of one base with a member of the other form a base of $X\times Y$ and are arc connected
by the first part.

Exchanging the two factors changes the product only by a homeomorphism, which gives the same for the
other order. $\blacksquare$
