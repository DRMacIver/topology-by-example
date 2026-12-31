---
name: 'Core-compact collectionwise Hausdorff W-spaces with closed specialisations are locally relatively compact'
kind: general
concerns:
  properties: [w-space, core-compact, collectionwise-hausdorff, has-closed-point, locally-relatively-compact]
status: lean
lean: TopologyByExample.WSpace.relative_of_core
---
## Statement

Suppose every point of a [core-compact](../properties/core-compact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md) specialises to a
[closed point](../properties/has-closed-point.md). Then the space is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

For each $x$ choose a closed specialisation $p$ and an open
neighbourhood $U$ of $p$ such that every open cover of the whole space
has a finite subfamily covering $U$. By
[separating $p$ from the complement of $U$](w-space-collectionwise-hausdorff-separation.md)
there is an open neighbourhood $V$ of $p$ with $\overline V\subseteq U$.
Then $x\in V$. Extend any open cover of $\overline V$ by its complement.
Finitely many members cover $U$, so discarding the complement gives
a finite subcover of $\overline V$. $\blacksquare$
