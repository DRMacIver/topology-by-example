---
name: Fully T₄ spaces are countably paracompact
kind: implication
status: lean
lean: TopologyByExample.FullyT4Space.countablyParacompactSpace
hypotheses:
- fully-t4
conclusion: countably-paracompact
---
## Statement

Every [fully T₄](../properties/fully-t4.md) space is [countably paracompact](../properties/countably-paracompact.md).

## Proof

Let $F_n$ be decreasing closed sets with empty intersection. Their complements form an open cover. Choose an open point-star refinement $\mathcal V$, and let $U_n$ be the union of all $V\in\mathcal V$ meeting $F_n$. These are open neighbourhoods of $F_n$.

For any point $x$, its point-star lies in some $X\setminus F_k$. Hence no refinement member containing $x$ meets $F_k$, so $x\notin U_k$. Thus $\bigcap_n U_n=\varnothing$.

A fully T₄ space is [normal](fully-t4-implies-normal.md). Shrink each $U_n$ to an open neighbourhood $G_n$ of $F_n$ with $\overline{G_n}\subseteq U_n$. The closures have empty intersection, and the [closed-sequence criterion](countably-paracompact-decreasing-closed-sets.md) gives countable paracompactness. $\blacksquare$
