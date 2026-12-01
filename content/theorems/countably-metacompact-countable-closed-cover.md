---
name: Countable closed covers by countably metacompact subspaces
kind: general
status: lean
lean: TopologyByExample.countablyMetacompactSpace_of_countable_closed_cover
concerns:
  properties: [countably-metacompact]
---
## Statement

If $X$ is covered by countably many closed countably metacompact subspaces
$C_k$, then $X$ is countably metacompact.

## Proof

Let $(U_i)_{i\in\mathbb N}$ be an open cover of $X$, and put
$V_n=\bigcup_{i\le n}U_i$. In each $C_k$ the closed sets $C_k\setminus V_n$
decrease to the empty set. By [countable metacompactness](countably-metacompact-decreasing-closed-sets.md)
they have relatively open supersets $G_{kn}$ with empty intersection over
$n$. Their complements $K_{kn}=C_k\setminus G_{kn}$ cover $C_k$ as $n$
varies, and $K_{kn}\subseteq V_n$. Each $K_{kn}$ is closed in $X$ since
$C_k$ is closed.

Set $L_n=\bigcup_{k,j\le n}K_{kj}$. These closed sets cover $X$ and satisfy
$L_n\subseteq V_n$. The open sets
$W_i=U_i\setminus\bigcup_{j<i}L_j$ refine the original cover. For each
$x$, the least $i$ with $x\in U_i$ satisfies $x\notin V_j$ for $j<i$,
so $x\in W_i$. Once $x\in L_n$, no $W_i$ with $i>n$ contains $x$. Thus
the refinement is point finite. $\blacksquare$
