---
name: 'Weakly locally compact collectionwise Hausdorff W-spaces with closed specialisations are locally relatively compact'
kind: general
concerns:
  properties: [w-space, weakly-locally-compact, collectionwise-hausdorff, has-closed-point, locally-relatively-compact]
status: lean
lean: TopologyByExample.WSpace.relative_of_weak
---
## Statement

Suppose every point of a [weakly locally compact](../properties/weakly-locally-compact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md) specialises to a
[closed point](../properties/has-closed-point.md). Then the space is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

For each $x$ choose a closed specialisation $p$ and a compact
neighbourhood $K$ of $p$. By [separating $p$ from the complement
of the interior of $K$](w-space-collectionwise-hausdorff-separation.md)
there is an open neighbourhood $V$ of $p$ whose closure is contained
in $K$. Then $x\in V$ and $\overline V$ is compact. $\blacksquare$
