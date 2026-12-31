---
name: 'Quasi-H-closed collectionwise Hausdorff W-spaces with closed specialisations are compact'
kind: general
concerns:
  properties: [w-space, collectionwise-hausdorff, quasi-h-closed, has-closed-point, compact]
status: lean
lean: TopologyByExample.WSpace.compact_of_quasi
---
## Statement

Let $X$ be a [quasi-H-closed](../properties/quasi-h-closed.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md). If every point specialises to a
[closed point](../properties/has-closed-point.md), then $X$ is
[compact](../properties/compact.md).

## Proof

Given an open cover, choose a closed specialisation $p$ of each $x$
and a member $U_x$ containing $p$. By the
[separation criterion](w-space-collectionwise-hausdorff-separation.md),
$p$ has an open neighbourhood $V_x$ with $\overline{V_x}\subseteq U_x$.
Then $x\in V_x$. Choose finitely many $V_x$ whose closures cover the
space. The corresponding $U_x$ form a finite subcover. $\blacksquare$
