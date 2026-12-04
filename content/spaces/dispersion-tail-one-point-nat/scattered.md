---
value: true
status: lean
lean: TopologyByExample.DispersionTailOnePointNat.scatteredSpace
---
Let $S \subseteq X$ be nonempty; we exhibit a point isolated in $S$.

- If $S$ contains some $(r, n)$, then $\{(r, n)\}$ is open in $X$, so $(r, n)$ is isolated in $S$.
- Otherwise $S \cap (R \times \mathbb{N}) = \emptyset$. If $p \in S$, then the open set $(R \times \mathbb{N}) \cup \{p\}$ meets $S$ only at $\{p\}$, so $p$ is isolated in $S$.
- Otherwise $S \subseteq \ell(R)$. Put $T = \ell^{-1}(S) \subseteq R$, which is nonempty. If $T$ contains some $n \in \mathbb{N}$, then $\{n\}$ is open in $R$; otherwise $T = \{\infty\}$, and $R$ is an open neighbourhood of $\infty$ meeting $T$ only at $\infty$. In either case $T$ has an isolated point $r \in T$, witnessed by an open set $V \subseteq R$ with $V \cap T = \{r\}$. Then the open lift $L(V) = \{\ell(r') : r' \in V\} \cup \{(r', n) : r' \in V,\ n \in \mathbb{N}\}$ satisfies $L(V) \cap S = \{\ell(r)\}$, so $\ell(r)$ is isolated in $S$.

Hence $X$ is scattered. $\blacksquare$
