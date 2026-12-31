---
name: 'Compactness from finite covers by closures and the W-game'
kind: general
concerns:
  properties: [w-space, collectionwise-hausdorff, quasi-h-closed, has-closed-point, compact]
status: lean
lean: TopologyByExample.WSpace.compact_of_quasi
---
## Statement

Suppose a [quasi-H-closed](../properties/quasi-h-closed.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md) has a
[closed specialisation](../properties/has-closed-point.md)
of each point. Then it is [compact](../properties/compact.md).

## Proof

Given an open cover, choose a closed specialisation $p$ of each $x$
and a member $U_x$ containing $p$. By the
[separation criterion](w-space-collectionwise-hausdorff-separation.md),
$p$ has an open neighbourhood $V_x$ with $\overline{V_x}\subseteq U_x$.
Then $x\in V_x$. Choose finitely many $V_x$ whose closures cover the
space. The corresponding $U_x$ form a finite subcover. $\blacksquare$
