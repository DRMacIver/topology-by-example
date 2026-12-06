---
value: true
status: lean
lean: TopologyByExample.DispersionTailNat.scatteredSpace
---
## Proof

Let $S \subseteq X$ be nonempty. If $S$ contains a point $(n, k)$, then $\{(n, k)\}$ is open in $X$, so $(n, k)$ is isolated in $S$. Otherwise, if $S$ contains a point $\ell(n)$, then $\{\ell(n)\} \cup \{(n, k) : k \in \mathbb{N}\}$ is open in $X$ and meets $S$ only at $\ell(n)$, so $\ell(n)$ is isolated in $S$. Otherwise $S = \{p\}$, in which $p$ is isolated. Hence $X$ is scattered. $\blacksquare$
