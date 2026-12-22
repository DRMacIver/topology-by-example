---
value: true
status: lean
lean: TopologyByExample.TaggedRationalCurve.alpha
---
## Proof

We say that an infinite countable set $S$ *converges* to $z$ if every neighbourhood of $z$ contains all but finitely many points of $S$. Let $S_0,S_1,\dots$ be infinite countable sets which converge to $z\in X$. We find an infinite countable set $A\subseteq\bigcup_nS_n$ which converges to $z$ and meets infinitely many of the sets $S_n$.

*Case $z\in N$.* As $N$ is a neighbourhood of $z$, we may remove finitely many points from each $S_n$ and assume that $S_n\subseteq N$. Let $J$ be the set of all indices $j$ for which $z_j\ne\sqrt2$ or $y_j\neq\sqrt2$ for some $y\in\bigcup_nS_n$. This set is countable, and $\{z\}\cup\bigcup_nS_n$ embeds in the metrizable space $\mathbb R^J$. So $z$ has a countable decreasing neighbourhood base $V_0\supseteq V_1\supseteq\cdots$ in this subspace. Choose distinct points $y_n\in S_n\cap V_n$ for all $n$. The set $A=\{y_n:n\ge0\}$ has the required properties.

*Case $z=\ell_x$.* As $\{\ell_x,c(x),d_x\}\cup N$ is a neighbourhood of $z$, we may again assume that $S_n\subseteq N$. Then the sets $S_n$ converge to $x$, by the form of the neighbourhoods of $\ell_x$. By the first case there is a set $A$ converging to $x$, and it also converges to $\ell_x$.

*Case $z=\omega$.* Take $A=\bigcup_nS_n$.

No infinite set converges to an isolated point. $\blacksquare$
