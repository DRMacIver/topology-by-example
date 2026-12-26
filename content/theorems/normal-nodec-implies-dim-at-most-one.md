---
name: 'Normal nodec spaces have dimension at most one'
kind: implication
hypotheses: [normal, nodec]
conclusion: dim-at-most-one
status: lean
lean: TopologyByExample.NodecSpace.dimAtMostOne_of_normal
---
## Statement

Every [normal](../properties/normal.md) [nodec](../properties/nodec.md)
space has [covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

For any finite open cover $(U_i)$, choose
[two families, each pairwise disjoint](normal-nodec-countable-open-covers.md)
$(V_i)$ and $(W_i)$ covering the space between them, with
$V_i\cup W_i\subseteq U_i$. The sets $V_i\cup W_i$ form an open shrinking.
Each point belongs to at most one $V_i$ and at most one $W_i$, hence to
at most two members of the shrinking. $\blacksquare$
