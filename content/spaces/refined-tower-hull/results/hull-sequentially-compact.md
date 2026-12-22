---
name: The hull is sequentially compact
status: lean
lean: TopologyByExample.TowerHull.isSeqCompact_towerHull
order: 20
---
## Statement

Every sequence in $K$ has a subsequence that converges in $\mathbb R^X$ to a point of $K$.

## Proof

Let $f^0,f^1,\dots$ be a sequence in $K$. We use the [inequalities 1, 2 and 3 satisfied by the points of $K$](inequalities.md). The space $[0,1]^{\mathbb N}$ is compact and metrizable. So after passing to a subsequence we may assume that $a_n=\lim_kf^k_n$ exists for every $n\in\mathbb N$. Then $a_n\ge0$, and $\sum_{n\in G}a_n\le1$ for every finite $G\subseteq\mathbb N$ by 2. For $S\subseteq\mathbb N$ let $a(S)=\sum_{n\in S}a_n\in[0,1]$.

For $k\in\mathbb N$ and $\alpha<\tau$ let $h_k(\alpha)=f^k_\alpha-a(C_\alpha)$. Then $|h_k(\alpha)|\le1$. We show that these functions increase in the limit. Let $\alpha\le\beta<\tau$ and $\varepsilon>0$. The set $F=C_\alpha\setminus C_\beta$ is finite. Choose a finite $G\subseteq C_\beta\setminus C_\alpha$ with $a(G)>a(C_\beta\setminus C_\alpha)-\varepsilon$. Then
$$a(G)-a(F)>a(C_\beta\setminus C_\alpha)-a(C_\alpha\setminus C_\beta)-\varepsilon=a(C_\beta)-a(C_\alpha)-\varepsilon.$$
As $k\to\infty$, the numbers $\sum_{n\in G}f^k_n-\sum_{n\in F}f^k_n$ converge to $a(G)-a(F)$. By 3 we have $f^k_\beta-f^k_\alpha\ge\sum_{n\in G}f^k_n-\sum_{n\in F}f^k_n$. So for all but finitely many $k$ we get $f^k_\beta-f^k_\alpha\ge a(C_\beta)-a(C_\alpha)-\varepsilon$, that is, $h_k(\beta)\ge h_k(\alpha)-\varepsilon$.

By the theorem that [bounded sequences of functions on a well-ordered set that increase in the limit have convergent subsequences](../../../theorems/asymptotically-increasing-selection.md), after passing to a subsequence $h_k(\alpha)$ converges for every $\alpha<\tau$. Then $f^k_\alpha=h_k(\alpha)+a(C_\alpha)$ converges as well. So all coordinates of $f^k$ converge, and the limit belongs to $K$, because $K$ is closed. $\blacksquare$
