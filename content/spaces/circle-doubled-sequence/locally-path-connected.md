---
value: true
status: lean
lean: TopologyByExample.CircleDoubledSequence.locallyPathConnectedSpace
---
## Proof

Let $x \in X$ and let $U$ be an open neighbourhood of $x$. Choose $0 < \varepsilon < 1$ so that the basic open neighbourhood $V$ of $x$ of radius $\varepsilon$ lies inside $U$, where $V$ consists of all $y \in X$ with $|\pi(y) - \pi(x)| < \varepsilon$, excluding the twin of $x$ if $x \in \{q_n, t_n\}$. Then $V$ is open in $X$ and contains $x$.

Every point $y \in V$ is joined to $x$ by a continuous path inside $V$: if $\pi(y) \ne \pi(x)$, follow the short circular arc in $S^1$ from $\pi(x)$ to $\pi(y)$ (which stays within distance $\varepsilon$ of $\pi(x)$) with endpoints replaced by $x$ and $y$; if $\pi(y) = \pi(x)$, then either $y = x$ (constant path) or $\{x, y\} = \{q_m, t_m\}$ for some $m$, which cannot happen because $V$ excludes the twin of $x$. When $x = 1$, two twin points $q_m, t_m \in V$ each join to $1$ in $V$, hence to each other. Thus $V$ is path connected, and $X$ is locally path connected. $\blacksquare$
