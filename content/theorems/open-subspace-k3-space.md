---
name: 'Open subspaces of $k_3$-spaces'
kind: general
status: lean
lean: TopologyByExample.CompactTests.KThree.of_isOpen
concerns:
  properties: [k3-space]
---
## Statement

Every open subspace of a [$k_3$-space](../properties/k3-space.md) is a
$k_3$-space.

## Proof

Let $U$ be open in a $k_3$-space $X$ and suppose $A\subseteq U$ has open
trace on each compact Hausdorff subspace of $U$. For any compact Hausdorff
subspace $K$ of $X$, the set $K\cap U$ is open in $K$. Each of its points
has a compact neighbourhood inside $K\cap U$, since
[compact Hausdorff spaces are normal](compact-t2-implies-normal.md).
Thus $K\cap U$ is a [$k_1$-space](weakly-locally-compact-implies-k1-space.md).
All its compact subspaces are Hausdorff and lie in $U$. It follows that
$K\cap A$ is open in $K\cap U$ and hence in $K$. The $k_3$ property of
$X$ now gives openness of $A$ in $X$, and therefore in $U$. $\blacksquare$
