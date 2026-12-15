---
name: 'Regular spaces of countable extent are collectionwise Hausdorff'
kind: implication
hypotheses: [regular, countable-extent]
conclusion: collectionwise-hausdorff
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.of_regular
---
## Statement

Regular spaces of countable extent are collectionwise Hausdorff.

## Proof

Let $D$ be a closed discrete subset. By [countable extent](../properties/countable-extent.md)
we can index its members by a subset of $\mathbb N$. For each $x\in D$,
$D\setminus\{x\}$ is closed in the space. By regularity choose disjoint
open sets $U_x,V_x$ containing $x$ and $D\setminus\{x\}$ respectively.

Intersect each $U_x$ with all $V_y$ for $y$ earlier than $x$ in the
indexing. This finite intersection is an open neighbourhood of $x$.
For $y$ earlier than $x$ the new neighbourhood of $x$ lies in $V_y$
and that of $y$ lies in $U_y$, so they are disjoint. $\blacksquare$
