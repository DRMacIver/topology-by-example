---
name: 'CGWH spaces are $k_3$-spaces'
kind: implication
hypotheses: [cgwh]
conclusion: k3-space
status: lean
lean: TopologyByExample.CompactTests.cgwh_three
cross_ids:
  pi-base: [T000069]
---
## Statement

Every [CGWH](../properties/cgwh.md) space is a [$k_3$-space](../properties/k3-space.md).

## Proof

Let $f:K\to X$ be continuous with $K$ compact Hausdorff. Weak Hausdorffness
makes $f$ a closed map, since each closed subset of $K$ is compact Hausdorff.
In particular singletons in the image are closed. Two distinct points of
$f(K)$ have disjoint closed fibres, which have disjoint open neighbourhoods
$U,V$ in $K$ by normality. The complements in $f(K)$ of $f(K\setminus U)$
and $f(K\setminus V)$ are disjoint open neighbourhoods of the two points.
Thus $f(K)$ is compact Hausdorff.

If $A$ has closed trace on each compact Hausdorff subspace, then
$A\cap f(K)$ is closed in $f(K)$, so $f^{-1}(A)$ is closed in $K$.
Compact generation now gives closedness of $A$. $\blacksquare$
