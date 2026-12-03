---
value: false
status: lean
lean: TopologyByExample.ClosureComplementSubsets.not_locallyConnected_closure
---
## Proof

Suppose $X$ were locally connected. Because $S = X \cap (-\infty, 3/2)$ is an open neighbourhood of $0$ in $X$, there would be a connected open neighbourhood $U$ of $0$ with $U \subseteq S$. Since $1/n \to 0$, $U$ contains $1/n$ for some $n \ge 1$.

Every point $1/n$ is isolated in $X$: the open interval $(1/(n + 1), 3/2)$ for $n = 1$, or $(1/(n + 1), 1/(n - 1))$ for $n \ge 2$, meets $X$ only in $\{1/n\}$. Since $X$ is Hausdorff, $\{1/n\}$ is both open and closed in $U$, and it is nonempty and proper (as $0 \in U$). Thus $U$ is disconnected, a contradiction. $\blacksquare$
