---
name: Collectionwise normality from an open subspace and a countably compact image
kind: general
concerns:
  properties: [normal, countably-compact, collectionwise-normal]
status: lean
lean: TopologyByExample.collectionwiseNormal_of_countablyCompact_and_openEmbedding
---
## Statement

Let $X$ be [normal](../properties/normal.md). Suppose an open
[collectionwise normal](../properties/collectionwise-normal.md)
subspace $Y$ and the image of a continuous map $f:C\to X$ from a
[countably compact](../properties/countably-compact.md) space together
cover $X$. Then $X$ is collectionwise normal.

## Proof

Let $(F_i)$ be a discrete family of closed sets in $X$. Only finitely
many $F_i$ meet $f[C]$. Indeed, the inverse images form a discrete
family in $C$. Choosing one point from each of countably many distinct
nonempty members would give a sequence without a cluster
point, since every point has a neighbourhood meeting at most one term.
Write $I$ for the finite set of indices with $F_i\cap f[C]\ne\varnothing$.

In $Y$, expand the traces $F_i\cap Y$ to pairwise disjoint open sets
$V_i$. These are open in $X$ and $F_i\subseteq V_i$ for $i\notin I$.
For each $i\in I$, choose an open $U_i$ containing $F_i$ whose closure
misses every other $F_j$. This is possible by normality since the
union of the other sets is closed by local finiteness.

Use $U_i$ for $i\in I$ and $V_i$ otherwise. From the set of index $i$
remove all $\overline{U_j}$ for $j\in I\setminus\{i\}$. The resulting
sets are open and still contain the respective $F_i$. They are
disjoint by the removal whenever one index belongs to $I$, and by
the choice of the $V_i$ otherwise. $\blacksquare$
