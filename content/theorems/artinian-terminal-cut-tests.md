---
name: Locating cut points when the attached chains have closed ends
kind: general
concerns: {properties: [artinian, t0, finite, connected, has-cut-point, has-closed-point,
    has-isolated-point, collectionwise-hausdorff]}
status: lean
lean: TopologyByExample.ChainAttachment.terminal_tests
---
## Statement

Let $F$ be finite T₀ with at least two points and $Y$ infinite
[Artinian](../properties/artinian.md) and [T₀](../properties/t0.md),
without closed points. Suppose $Y$ starts with a strictly increasing
chain of $|F|+2$ points below all remaining points, writing
$x\leq y$ for $y\in\overline{\{x\}}$. Let $b$ be its first point.

Mark $(x,b)$ for every closed point $x$ of $F$ and
[attach chains with closed ends](chain-attachment-closed-ends.md).
If the product is connected, every
[cut point](../properties/has-cut-point.md) of the resulting space
is isolated and nonclosed. If $Y$ is
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md),
every point of the resulting space is
[controlled](commuting-marked-indiscrete-fibres.md).

## Proof

The [product has no cut point](product-has-cut-point-subsingleton-factor.md)
and no closed point. After deleting one old point each mark still
has some specialisation in the remaining product. Thus the first
point of each chain links all its points to a connected subspace.
Deleting a later point in a chain also leaves these links intact.
Only a first point can therefore be a cut point. Every first point
is isolated and specialises to its mark.

For point stabilizers use the same argument as for
[predecessors](artinian-predecessor-cut-tests.md). The original
product is invariant under homeomorphisms, since its points are
precisely those without a closed specialisation. The action on
each position of the chains is the action on their marks, so each
point is controlled by a point of the original product.
$\blacksquare$
