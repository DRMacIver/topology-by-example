---
name: 'Countable extent and countable separation at closed points of the quotient give collectionwise Hausdorffness'
kind: implication
hypotheses: [countable-closed-point-separation, countable-extent]
conclusion: collectionwise-hausdorff
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.collectionwiseHausdorff
---
## Statement

If a space of [countable extent](../properties/countable-extent.md) has
[countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md),
then it is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

Let $D$ be closed and discrete in $X$. By countable extent we can
index $D$ by a subset of $\mathbb N$. Every subset of $D$ is closed
in $X$. The quotient map $q:X\to Q$ is closed and every open set of
$X$ is the preimage of an open set of $Q$. Hence $q(D)$ is closed
and discrete, and $q$ is injective on $D$.

For each $x\in D$, separate $q(x)$ from $q(D\setminus\{x\})$ in $Q$.
Pulling back gives disjoint open sets $U_x,V_x$ containing $x$ and
$D\setminus\{x\}$ respectively. Intersect each $U_x$ with the finitely
many $V_y$ for $y$ preceding $x$. The resulting open neighbourhood
of $x$ misses $U_y$ for all such $y$, giving pairwise disjoint open
neighbourhoods. $\blacksquare$
