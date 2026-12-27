---
name: Closed discrete subspaces as images of closed Gδ subsets
kind: general
concerns: {properties: [normal, collectionwise-hausdorff]}
status: lean
lean: TopologyByExample.Projectively.closed_gdelta_onto
---
## Statement

In a [normal](../properties/normal.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
space $X$, every closed discrete subspace $D$ is a continuous image
of a closed $G_\delta$ subspace of $X$.

## Proof

Choose pairwise disjoint open neighbourhoods $U_d$ of the points
$d\in D$. By [Urysohn’s lemma](urysohns-lemma.md) there is a continuous
function $g:X\to[0,1]$ equal to zero on $D$ and one outside
$\bigcup_{d\in D}U_d$. Then $Z=g^{-1}(0)$ is closed and
$G_\delta$. Send $Z\cap U_d$ to $d$. These pieces partition $Z$
into open sets, so the resulting map is continuous, and it fixes $D$. $\blacksquare$
