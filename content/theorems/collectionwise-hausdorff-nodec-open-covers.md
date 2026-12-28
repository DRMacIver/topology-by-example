---
name: 'Two disjoint families for open covers of collectionwise Hausdorff nodec spaces'
kind: general
concerns:
  properties: [collectionwise-hausdorff, nodec]
status: lean
lean: TopologyByExample.NodecSpace.disjoint_refinement
---
## Statement

Let $(U_i)_{i\in I}$ be an open cover of a
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[nodec](../properties/nodec.md) space. There are two families $(V_i)$
and $(W_i)$ of open sets, each pairwise disjoint, with
$V_i\cup W_i\subseteq U_i$ for all $i$, such that the two families
together cover the space.

## Proof

Choose [pairwise disjoint open sets](open-cover-disjoint-dense-refinement.md)
$V_i\subseteq U_i$ with dense union. Its complement $B$ is closed
and nowhere dense, hence [discrete](nodec-iff-nowhere-dense-discrete.md).
Take pairwise disjoint open neighbourhoods $G_x$ of the points $x\in B$.
For each $x\in B$ choose $i(x)$ with $x\in U_{i(x)}$. The sets
$$
W_i=U_i\cap\bigcup_{i(x)=i}G_x
$$
are pairwise disjoint and open, and $x\in W_{i(x)}$ for each $x\in B$. $\blacksquare$
