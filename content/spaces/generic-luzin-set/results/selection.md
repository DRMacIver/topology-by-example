---
name: Diagonal selection for open finite-subset covers
status: lean
lean: TopologyByExample.GenericLuzinSpace.selection
---
## Statement

Under the [continuum hypothesis](../../../axioms/ch.md), let $(U_{n, k})_{n, k \in \mathbb{N}}$ be open subsets of $\mathbb{R}$ such that, for every $n \in \mathbb{N}$, the family $(U_{n, k})_{k \in \mathbb{N}}$ is an $\omega$-cover of $H$ (every finite subset of $H$ lies in some $U_{n, k}$). Then there is a function $k : \mathbb{N} \to \mathbb{N}$ such that $(U_{n, k(n)})_{n \in \mathbb{N}}$ is an $\omega$-cover of $H$.

## Proof

The double sequence $(U_{n, k})_{n, k \in \mathbb{N}}$ appears as $\mathcal{V}_\alpha$ at some stage $\alpha < \omega_1$ of the enumeration. Because each family $(U_{n, k})_{k \in \mathbb{N}}$ is an $\omega$-cover of $H$ and $H_\alpha \subseteq H$, each family is also an $\omega$-cover of $H_\alpha$. Therefore stage $\alpha$ selects a function $k : \mathbb{N} \to \mathbb{N}$ such that $\mathcal{U}_\alpha = (U_{n, k(n)})_{n \in \mathbb{N}}$ is an $\omega$-cover of $H_\alpha$. By the [construction](construction.md), $\mathcal{U}_\alpha$ remains an $\omega$-cover of $H_\gamma \cup \{x_\gamma\}$ for every $\gamma$ with $\alpha \le \gamma < \omega_1$. Given any finite subset $A \subseteq H$, there is an ordinal $\gamma$ with $\alpha \le \gamma < \omega_1$ such that $A \subseteq H_\gamma \cup \{x_\gamma\}$, so $A$ is contained in some $U_{n, k(n)}$. Hence $(U_{n, k(n)})_{n \in \mathbb{N}}$ is an $\omega$-cover of $H$. $\blacksquare$
