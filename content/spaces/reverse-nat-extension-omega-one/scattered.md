---
value: true
status: lean
lean: TopologyByExample.ReverseNatExtensionOmegaOne.scatteredSpace
---
## Proof

Let $S \subseteq Y$ be a nonempty subset. We find a point of $S$ isolated in the subspace topology of $S$.

*If $S \cap \iota_1(X)$ is nonempty.* Because $X = \omega_1$ is [scattered](../omega-one/scattered.md), the nonempty subset $\iota_1^{-1}(S) \subseteq X$ has a point $x \in \iota_1^{-1}(S)$ and an open neighbourhood $U \subseteq X$ of $x$ such that $U \cap \iota_1^{-1}(S) = \{x\}$. Then $\iota_1(U)$ is an open neighbourhood of $\iota_1(x)$ in $Y$ satisfying $\iota_1(U) \cap S = \{\iota_1(x)\}$, so $\iota_1(x)$ is isolated in $S$.

*If $S \cap \iota_1(X)$ is empty.* Then $S \subseteq \iota_2(\mathbb{N})$, so $\{n \in \mathbb{N} : \iota_2(n) \in S\}$ is a nonempty subset of $\mathbb{N}$. Let $m$ be its least element. Then $U_m = \iota_1(X) \cup \iota_2(\{0, \dots, m\})$ is an open neighbourhood of $\iota_2(m)$ in $Y$, and since $S$ contains no point of $\iota_1(X)$ and no $\iota_2(k)$ with $k < m$, we have $U_m \cap S = \{\iota_2(m)\}$. Hence $\iota_2(m)$ is isolated in $S$. $\blacksquare$
