---
name: Neighbourhoods in chains along thick families
kind: general
status: lean
lean: TopologyByExample.JonesChain.mem_nhds_iff
---
## Statement

Let $x$ be a point of a [chain](../glossary/chain-along-thick-family.md) $C_A(Z)$ with the chain filter $\mathcal F$, and let $W\subseteq C_A(Z)$. The set $W$ is a neighbourhood of $x$ if and only if

- $x\in W$,
- if $x=\kappa_n(z)$, then $\kappa_n^{-1}(W)$ is a neighbourhood of $z$,
- if $x=+\infty$, then $\kappa_n^{-1}(W)\in\mathcal F$ for all sufficiently large $n$, and
- if $x=-\infty$, then $\kappa_n^{-1}(W)\in\mathcal F$ for all sufficiently small $n$.

## Proof

*The conditions are necessary.* If $U\subseteq W$ is open and $x\in U$, then $U$ satisfies the conditions by the definition of the topology, and so does the larger set $W$.

*The conditions are sufficient.* Let $W$ and $x$ satisfy the conditions. Let $U$ be the set of all points $y\in W$ such that $W$ and $y$ satisfy the conditions. Then $x\in U\subseteq W$. We show that $U$ is open.

Let $O_n$ be the interior of $\kappa_n^{-1}(W)$. A point $\kappa_n(z)$ lies in $U$ if and only if $w\in O_m$ whenever $\kappa_m(w)=\kappa_n(z)$. So $\kappa_n^{-1}(U)$ arises from $O_n$ by removing all points $z_{i,1}$ with $z_{i,0}\notin O_{n+1}$ and all points $z_{i,0}$ with $z_{i,1}\notin O_{n-1}$. As every set of points of the thick family is closed, $\kappa_n^{-1}(U)$ is open.

Let $+\infty\in U$. Then $\kappa_n^{-1}(W)\in\mathcal F$ for all sufficiently large $n$, and so $O_n\in\mathcal F$ for these $n$, by the first property of a chain filter. If $n-1$, $n$ and $n+1$ are large enough, then $O=O_{n-1}\cap O_{n+1}$ belongs to $\mathcal F$. By the fourth property the complement of $\{z_{i,l}:z_{i,1-l}\notin O\}$ belongs to $\mathcal F$. Its intersection with $O_n$ is contained in $\kappa_n^{-1}(U)$. So $\kappa_n^{-1}(U)\in\mathcal F$. The argument for $-\infty$ is the same. $\blacksquare$
