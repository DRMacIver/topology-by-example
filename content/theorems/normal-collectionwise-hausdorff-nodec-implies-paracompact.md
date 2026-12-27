---
name: 'Normal collectionwise Hausdorff nodec spaces are paracompact'
kind: implication
hypotheses: [normal, collectionwise-hausdorff, nodec]
conclusion: paracompact
status: lean
lean: TopologyByExample.NodecSpace.paracompact
---
## Statement

Every [normal](../properties/normal.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[nodec](../properties/nodec.md) space is
[paracompact](../properties/paracompact.md).

## Proof

Given an open cover, take an open refinement consisting of
[two families](collectionwise-hausdorff-nodec-open-covers.md)
$(V_i)$ and $(W_i)$, each pairwise disjoint. Write $V=\bigcup_i V_i$
and $W=\bigcup_i W_i$. By normality choose open sets $G$ and $H$ in
turn with
$$
X\setminus W\subseteq G\subseteq\overline G\subseteq V,\qquad
X\setminus G\subseteq H\subseteq\overline H\subseteq W.
$$
The sets $V_i\cap G$ and $W_i\cap H$ still cover the space.

Each point of $\overline G$ belongs to some $V_i$, which misses all
the other $V_j$. Every point outside $\overline G$ has a neighbourhood
missing $G$. Thus the family $(V_i\cap G)$ is locally finite, and the
same argument applies to $(W_i\cap H)$. Together they give a locally
finite open refinement. $\blacksquare$
