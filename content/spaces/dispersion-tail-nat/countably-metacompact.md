---
value: true
status: lean
lean: TopologyByExample.DispersionTailNat.countablyMetacompactSpace
---
## Proof

Let $\mathcal{U}$ be any open cover of $X$. Choose $U_0 \in \mathcal{U}$ with $p \in U_0$; then $U_0$ contains every $(n, k) \in \mathbb{N} \times \mathbb{N}$. For each $n \in \mathbb{N}$, choose $U_n \in \mathcal{U}$ with $\ell(n) \in U_n$ and an integer $m_n \in \mathbb{N}$ such that $(n, k) \in U_n$ for all $k \ge m_n$, and set $W_n = \{\ell(n)\} \cup \{(n, k) : k \ge m_n\}$. Each $W_n$ is open in $X$ and contained in $U_n$.

The family $\mathcal{V} = \{U_0\} \cup \{W_n : n \in \mathbb{N}\}$ is an open cover of $X$ refining $\mathcal{U}$. Every point of $X$ lies in at most two members of $\mathcal{V}$: $p$ lies only in $U_0$, and each $\ell(n)$ or $(n, k)$ lies only in $U_0$ and possibly $W_n$. Thus $\mathcal{V}$ is point-finite, so $X$ is countably metacompact. $\blacksquare$
