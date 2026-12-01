---
name: Failure of strong ω-boundedness
status: lean
lean: TopologyByExample.WeakPPointDeletion.exists_sigmaCompact_noncompact_closure
---
## Statement

There is a sigma-compact subset of $X$ whose closure in $X$ is not compact. Thus $X$ is not **strongly ω-bounded**, meaning that not every sigma-compact subset has compact closure.

## Proof

Suppose every sigma-compact subset of $X$ had compact closure. Given countably many neighbourhoods $U_n$ of $p$ in $\mathbb N^*$, choose open neighbourhoods $V_n\subseteq U_n$ of $p$. Each complement $K_n=\mathbb N^*\setminus V_n$ is a compact subset of $X$.

By the supposition, $\bigcup_n K_n$ has compact closure $K$ in $X$. As a compact subset of the Hausdorff space $\mathbb N^*$, $K$ is closed there and misses $p$. Its complement is a neighbourhood of $p$ contained in every $V_n$, and hence in every $U_n$. This would make $p$ a P-point, a contradiction. $\blacksquare$
