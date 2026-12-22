---
name: Locating cut points when a predecessor is added at each closed point
kind: general
concerns: {properties: [artinian, t0, finite, connected, has-cut-point, has-closed-point,
    collectionwise-hausdorff]}
status: lean
lean: TopologyByExample.ChainAttachment.existing_tests
---
## Statement

Let $F$ be finite T₀ with at least two points and $Y$ infinite
[Artinian](../properties/artinian.md) and [T₀](../properties/t0.md),
with a closed point. Suppose $Y$ starts with a strictly increasing
chain of $|F|+2$ points below all the remaining points, writing
$x\leq y$ for $y\in\overline{\{x\}}$.

Add [one predecessor](chain-attachment-closed-predecessors.md)
to each closed point of $F\times Y$. If the product is connected,
the [cut points](../properties/has-cut-point.md) of the resulting
space are exactly its closed points. If $Y$ is
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md),
every point of the resulting space is
[controlled](commuting-marked-indiscrete-fibres.md).

## Proof

The [product has no cut point](product-has-cut-point-subsingleton-factor.md).
Deleting any old closed point separates its new predecessor from
the remaining points. Deleting a different kind of old point
leaves a connected subspace of the product, with every new point
still specialising to its mark. Deleting a new point leaves the
whole product and the same links for the remaining predecessors.
The closed points are just the old closed points.

For the stabilizer assertion, the [isolated](commuting-isolated-product.md)
and [closed](commuting-closed-product-initial.md) points of the
product are controlled. The other points control themselves.
A controlling point in the product stays neither isolated nor closed
after the attachment, by restriction to the product. Every
homeomorphism preserves the original product, as in the
[product extension](artinian-product-closed-cut-points.md).
The [action on predecessors](artinian-chain-attachment-invariants.md)
is the action on their marks, so a controlling point for a mark
controls its predecessor as well. $\blacksquare$
