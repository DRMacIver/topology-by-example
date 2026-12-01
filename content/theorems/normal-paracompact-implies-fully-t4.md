---
name: Normal paracompact spaces are fully T₄
kind: implication
hypotheses: [normal, paracompact]
conclusion: fully-t4
status: lean
lean: TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
---
## Statement

Normal paracompact spaces are fully T₄.

## Proof

Take a locally finite open refinement $(W_i)$ of the given cover. The shrinking lemma supplies closed sets $F_i\subseteq W_i$ covering the space, still locally finite. At each $y$, choose an open neighbourhood $V_y$ contained in every $W_i$ for which $y\in F_i$, and avoiding every $F_i$ not containing $y$. This is possible by local finiteness. Given $x$, choose $i$ with $x\in F_i$. Every $V_y$ containing $x$ then has $y\in F_i$ and hence lies in $W_i$. Thus the cover $(V_y)$ is a point-star refinement of the original cover. $\blacksquare$
