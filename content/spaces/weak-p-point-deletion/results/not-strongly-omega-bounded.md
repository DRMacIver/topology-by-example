---
name: Failure of strong ω-boundedness
status: lean
lean: TopologyByExample.WeakPPointDeletion.exists_sigmaCompact_noncompact_closure
---
## Statement

There is a σ-compact subset of $X$ whose closure in $X$ is not compact. In particular, $X$ is not *strongly ω-bounded* (meaning that not every σ-compact subset has compact closure).

## Proof

Suppose to the contrary that every σ-compact subset of $X$ has compact closure in $X$. Given countably many neighbourhoods $U_n$ ($n \in \mathbb{N}$) of $p$ in $\mathbb{N}^*$, choose open neighbourhoods $V_n \subseteq U_n$ of $p$ in $\mathbb{N}^*$. Each complement $K_n = \mathbb{N}^* \setminus V_n$ is closed in the [compact](../../stone-cech-remainder/compact.md) space $\mathbb{N}^*$, hence compact, and lies in $X$.

Thus $\bigcup_{n \in \mathbb{N}} K_n$ is a σ-compact subset of $X$, so by hypothesis its closure $K$ in $X$ is compact. Because $\mathbb{N}^*$ is [Hausdorff](../../stone-cech-remainder/t2.md), $K$ is closed in $\mathbb{N}^*$ and avoids $p$. Its complement $\mathbb{N}^* \setminus K$ is therefore an open neighbourhood of $p$ in $\mathbb{N}^*$ contained in $\bigcap_{n \in \mathbb{N}} V_n \subseteq \bigcap_{n \in \mathbb{N}} U_n$. This would make $p$ a P-point, a contradiction. $\blacksquare$
