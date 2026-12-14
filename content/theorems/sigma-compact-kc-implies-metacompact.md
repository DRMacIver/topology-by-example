---
name: Every sigma-compact KC space is metacompact
kind: implication
hypotheses: [sigma-compact, kc-space]
conclusion: metacompact
status: lean
lean: TopologyByExample.SizeThreeGapResolutions.metacompactSpace_of_sigmaCompact_kc
---
## Statement

Every [$\sigma$-compact](../properties/sigma-compact.md) [KC space](../properties/kc-space.md) is [metacompact](../properties/metacompact.md).

## Proof

Write $X = \bigcup_{n=0}^{\infty} K_n$ with each $K_n$ compact. Because $X$ is KC, every $K_n$ is closed, and hence so is $P_n = \bigcup_{i < n} K_i$ for each $n$. Given an open cover $\mathcal{U}$ of $X$, cover each $K_n$ by a finite subfamily $\mathcal{F}_n \subseteq \mathcal{U}$, and set
$$
\mathcal{V} = \bigcup_{n=0}^{\infty} \{ U \setminus P_n : U \in \mathcal{F}_n \}.
$$
Each member of $\mathcal{V}$ is open and refines $\mathcal{U}$. For any $x \in X$, if $m$ is the least index with $x \in K_m$, then $x \notin P_m$ and $x$ lies in some $U \setminus P_m$ with $U \in \mathcal{F}_m$, so $\mathcal{V}$ covers $X$. Moreover, $x \in K_m \subseteq P_n$ for every $n > m$, so $x$ can belong only to sets coming from the finitely many stages $n \le m$, each of which contributes finitely many sets. Hence $\mathcal{V}$ is a point-finite open refinement of $\mathcal{U}$. $\blacksquare$
