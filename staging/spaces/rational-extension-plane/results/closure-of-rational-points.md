---
name: 'The closure of the rational points of a set'
status: lean
lean: TopologyByExample.RationalExtensionPlane.preimage_interior_subset_closure
order: 1
---
## Statement

For every set $U \subseteq \mathbb{R}^2$, every point of the Euclidean interior of $U$ lies in the
closure of $D \cap U$ in $X$.

## Proof

Let $z$ be in the Euclidean interior $\operatorname{int}_E U$ of $U$, and let $N$ be a neighbourhood
of $z$ in $X$. If $z \in D$, then $z \in D \cap U$ and $z \in N$. Otherwise $N$ contains $D \cap V$
for some Euclidean open set $V$ containing $z$. The set $V \cap \operatorname{int}_E U$ is a
Euclidean open set containing $z$, and $D$ is dense in the Euclidean plane, so it contains a point
$d \in D$. Then $d \in D \cap V \subseteq N$ and $d \in D \cap U$. In either case $N$ meets
$D \cap U$, so $z$ lies in its closure. $\blacksquare$
