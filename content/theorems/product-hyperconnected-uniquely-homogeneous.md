---
name: Unique homogeneity of a product with a hyperconnected Noetherian factor
kind: transfer
operator: product
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~arg1.hyperconnected, ~arg1.t1, ~arg1.noetherian, ~arg1.uniquely-homogeneous, ~arg2.t2, ~arg2.connected, ~arg2.uniquely-homogeneous, result.uniquely-homogeneous]
exchange: true
status: lean
lean: TopologyByExample.HomeoGroups.HyperconnectedProduct.uniquelyHomogeneous
lean_proof: "fun _ _ _ _ _ _ _ ↦ TopologyByExample.HomeoGroups.HyperconnectedProduct.uniquelyHomogeneous"
---
## Statement

Let $X$ be a nonempty [hyperconnected](../properties/hyperconnected.md)
[Noetherian](../properties/noetherian.md) [T₁](../properties/t1.md) space
and $Y$ a nonempty [connected](../properties/connected.md)
[Hausdorff](../properties/t2.md) space.
If both are [uniquely homogeneous](../properties/uniquely-homogeneous.md),
then so is their [product](../operators/product.md).

The same holds with the two factors exchanged.

## Proof

Let $h$ be a homeomorphism of $X \times Y$. For each $y$, the second
coordinate of $h(x,y)$ is independent of $x$, since every continuous
map from a hyperconnected space into a Hausdorff space is constant.
The same holds for the inverse. Thus $h$ permutes the fibres $X \times
\{y\}$, inducing a homeomorphism $g$ of $Y$. In fact, both $g$ and its
inverse are obtained by restricting to a fixed first coordinate and
projecting onto the second.

Consequently $h(x,y)=(f_y(x),g(y))$ for some homeomorphisms $f_y$ of
$X$. The function $y\mapsto f_y$ is continuous in the compact-open topology.
Indeed, if $f_y[K]\subseteq U$ for a compact set $K$ and an open set $U$,
the tube lemma applied to $h^{-1}[U\times Y]$ gives a neighbourhood of
$y$ on which the inclusion persists. The
[homeomorphism group of $X$ is discrete](noetherian-t1-uniquely-homogeneous-compact-open-homeo-group.md)
in this topology. Connectedness of $Y$ now forces $f_y$ to be constant
in $y$. This argument uses unique homogeneity only for $X$.

Thus every homeomorphism acts separately on the two coordinates.
Given the image of one point, unique homogeneity of the factors determines
both coordinate maps, and these realise the prescribed image.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
