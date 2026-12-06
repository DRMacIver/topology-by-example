---
value: false
status: lean
lean: TopologyByExample.BetaNatIdentifiedPair.not_hasNontrivialConvergentSequence
---
Suppose $(g_n)$ is an injective sequence in $X$ converging to some limit $y \in X$. Since the quotient map $\pi : \beta\mathbb{N} \to X$ identifies only $p$ and $q$, after discarding at most one term each $g_n$ has a unique preimage $u_n \in \beta\mathbb{N} \setminus \{p, q\}$, forming an injective sequence in $\beta\mathbb{N}$. If $y \ne \pi(p)$, then $(u_n)$ converges in $\beta\mathbb{N}$ to the unique preimage of $y$, contradicting that $\beta\mathbb{N}$ has no nontrivial convergent sequences. If $y = \pi(p) = \pi(q)$, choose a clopen set $A \subseteq \beta\mathbb{N}$ separating $p \in A$ from $q \notin A$. Then at least one of $A$ or $\beta\mathbb{N} \setminus A$ contains infinitely many terms of $(u_n)$; passing to that subsequence yields an injective sequence in $\beta\mathbb{N}$ converging to $p$ (if in $A$) or to $q$ (if in $\beta\mathbb{N} \setminus A$), again contradicting that $\beta\mathbb{N}$ has no nontrivial convergent sequences. $\blacksquare$
