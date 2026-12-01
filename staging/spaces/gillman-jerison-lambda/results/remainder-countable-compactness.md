---
name: Countable compactness of the retained remainder
status: lean
lean: TopologyByExample.GillmanJerisonLambda.isCountablyCompact_remainder
---
## Statement

The subspace $\Lambda\setminus\mathbb R$ is countably compact.

## Proof

For a sequence $q_i$ in the remainder, choose open ambient neighbourhoods $T_i$ of $H$ whose closures omit $q_i$. Let $O\subseteq\mathbb R$ be the union, over $n\in\mathbb N$, of $(n-1,n+1)$ intersected with the real traces of $T_0,\ldots,T_n$. For fixed $i$, the image of $O$ is contained in $T_i$ together with a bounded compact interval image, so its closure omits $q_i$. Every $q_i$ lies in the hull of the closed real complement of $O$. That hull avoids $H$, since $O$ contains $\mathbb N$. Thus the compact closure of the sequence avoids $H$; it also avoids the real line, whose complement is closed. Its pullback is a compact subset of the retained remainder containing the sequence, and supplies a cluster point there. $\blacksquare$
