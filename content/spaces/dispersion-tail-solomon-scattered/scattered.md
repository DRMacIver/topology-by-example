---
value: true
status: lean
lean: TopologyByExample.DispersionTailSolomonScattered.scatteredSpace
---
Let $S \subseteq X$ be nonempty; we exhibit a point isolated in $S$.

- If $S$ contains some $(r, n)$, then $\{(r, n)\}$ is open in $X$, so $(r, n)$ is isolated in $S$.
- Otherwise $S \cap (R \times \mathbb{N}) = \emptyset$. If $p \in S$, then the open set $(R \times \mathbb{N}) \cup \{p\}$ meets $S$ only at $\{p\}$, so $p$ is isolated in $S$.
- Otherwise $S \subseteq \ell(R)$, so $T = \ell^{-1}(S) \subseteq R$ is nonempty. Because $R$ is [scattered](../solomon-scattered/scattered.md), there exist $r \in T$ and an open set $V \subseteq R$ with $V \cap T = \{r\}$. Then the open lift $L(V) = \{\ell(r') : r' \in V\} \cup \{(r', n) : r' \in V,\ n \in \mathbb{N}\}$ satisfies $L(V) \cap S = \{\ell(r)\}$, so $\ell(r)$ is isolated in $S$.

Hence $X$ is scattered. $\blacksquare$
