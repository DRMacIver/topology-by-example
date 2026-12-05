---
value: true
status: lean
lean: TopologyByExample.CompactUncountableStar.completelyNormalSpace
---
## Proof

The space $Y = D \times [0, 1)$ is a product of a discrete space and a metrizable space, so $Y$ is completely normal by [the preservation of complete normality in products with a discrete factor](../../theorems/product-with-discrete-first-factor-completely-normal.md). Since $X = Y \cup \{\infty\}$ is compact and Hausdorff, it is regular, and $Y = X \setminus \{\infty\}$ is a completely normal open subspace. Given separated sets $A, B \subseteq X$, their traces on $Y$ have disjoint open neighbourhoods in $Y$; if $\infty \in A$, then $\infty \notin \overline{B}$, so regularity separates $\infty$ from $\overline{B}$, and intersecting the resulting open set around $B$ with the open neighbourhood from $Y$ separates $A$ and $B$. Exchanging the roles of $A$ and $B$ handles $\infty \in B$. $\blacksquare$
