---
value: false
status: lean
lean: TopologyByExample.OpenNatBernsteinIndiscrete.not_injectivelyPathConnectedSpace
---
## Proof

Suppose for a contradiction that $Y$ is injectively path connected. Choose an injective continuous map $\gamma : I \to Y$ with $\gamma(0) = \iota_2(0)$ and $\gamma(1) = \iota_2(1)$.

Consider the open set $W = \gamma^{-1}(\iota_1(B)) \subseteq I$. Because $\gamma$ is injective and $\iota_2(\mathbb{N})$ is countable, the complement $I \setminus W = \gamma^{-1}(\iota_2(\mathbb{N}))$ is countable. Since $I$ has cardinality $\mathfrak{c} > \aleph_0$, the open set $W$ is nonempty, so it contains a nondegenerate closed interval $[a, b] \subseteq W$ with $0 \le a < b \le 1$.

Write $\pi_1 : B = A \times P \to A$ for the first projection, and define $g : [a, b] \to B$ by $\iota_1(g(t)) = \gamma(t)$. Because $\iota_1 : B \to Y$ is an open embedding, $g$ is continuous and injective, so $\pi_1 \circ g : [a, b] \to A$ is continuous. Since Bernstein's connected set $A$ is [totally path disconnected](../bernstein-connected-set/totally-path-disconnected.md), every continuous map from $[a, b]$ into $A$ is constant, so $\pi_1 \circ g$ takes a single value $x_0 \in A$. Thus $g([a, b]) \subseteq \{x_0\} \times P$, which has only two elements, contradicting that $g$ is injective on the uncountable interval $[a, b]$. $\blacksquare$
