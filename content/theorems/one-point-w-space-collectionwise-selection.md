---
name: 'Local relative compactness of W-spaces with closed specialisations from $\alpha_4$ at infinity'
kind: general
concerns:
  properties: [w-space, collectionwise-hausdorff, has-closed-point, sequential, alpha-4, locally-relatively-compact]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.WSpace.relative_four_cwh
---
## Statement

Suppose $X$ is a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md) in which every point specialises
to a [closed point](../properties/has-closed-point.md).
If its [one-point compactification](../operators/one-point-compactification.md)
is [sequential](../properties/sequential.md) and has
[$\alpha_4$](../properties/alpha-4.md), then $X$ is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Each countable compact set has
[compact closure](collectionwise-hausdorff-countable-exceptions-compact-closures.md).
Given $x$, choose a closed specialisation $p$. Each neighbourhood
of $p$ contains a closed neighbourhood by the
[separation criterion](w-space-collectionwise-hausdorff-separation.md)
applied to $p$ and the complement of an open neighbourhood.
The [diagonal selection test](one-point-w-space-alpha-4-test.md)
therefore gives an open neighbourhood of $p$ with compact closure.
It also contains $x$. $\blacksquare$
