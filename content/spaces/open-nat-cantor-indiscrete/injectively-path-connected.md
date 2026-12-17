---
value: false
status: lean
lean: TopologyByExample.OpenNatCantorIndiscrete.not_injectivelyPathConnectedSpace
---
## Proof

Suppose for a contradiction that $Y$ is injectively path connected. Choose an injective continuous map $\gamma : I \to Y$ with $\gamma(0) = \iota_2(0)$ and $\gamma(1) = \iota_2(1)$.

Consider the open set $W = \gamma^{-1}(\iota_1(B)) \subseteq I$. Because $\gamma$ is injective and $\iota_2(\mathbb{N})$ is countable, the complement $I \setminus W = \gamma^{-1}(\iota_2(\mathbb{N}))$ is countable. Since $I$ has cardinality $\mathfrak{c} > \aleph_0$, the open set $W$ is nonempty, so it contains a nondegenerate closed interval $[a, b] \subseteq W$ with $0 \le a < b \le 1$.

Write $\pi_1 : B = C \times P \to C$ for the first projection, and define $g : [a, b] \to B$ by $\iota_1(g(t)) = \gamma(t)$. Because $\iota_1 : B \to Y$ is an open embedding, $g$ is continuous and injective, so $\pi_1 \circ g : [a, b] \to C$ is continuous on the connected interval $[a, b]$. Since $C$ is [totally disconnected](../../theorems/countable-power-totally-disconnected.md), $\pi_1 \circ g$ is constant with some value $x_0 \in C$. Thus $g([a, b]) \subseteq \{x_0\} \times P$, which has only two elements, contradicting that $g$ is injective on the uncountable interval $[a, b]$. $\blacksquare$
