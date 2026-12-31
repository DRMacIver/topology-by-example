---
name: Sigma-connected locally pseudometrizable GO-spaces have density at most the continuum
kind: implication
hypotheses:
  - go-space
  - sigma-connected
  - locally-pseudometrizable
conclusion: density-at-most-c
status: lean
lean: TopologyByExample.density_le_continuum_of_goSpace_of_sigmaConnected_of_locallyPseudoMetrizable
---
## Statement

Every [generalised ordered space](../properties/go-space.md) that is [$\sigma$-connected](../properties/sigma-connected.md) and [locally pseudometrizable](../properties/locally-pseudometrizable.md) has [density at most $\mathfrak{c}$](../properties/density-at-most-c.md).

## Proof

If $X$ is empty, the empty set is dense and has cardinality $0 \le \mathfrak{c}$. Assume $X$ is nonempty.

Since $X$ is $\sigma$-connected, it is [connected](sigma-connected-implies-connected.md). Every [connected generalised ordered space is linearly orderable](go-space-connected-implies-linearly-orderable.md) with its order topology, and every [connected linearly ordered space is locally compact](connected-linearly-orderable-implies-locally-compact.md) and conditionally order-complete, so every closed interval $[a, b]$ in $X$ is compact. Because $X$ is locally pseudometrizable, it is also [first countable](locally-pseudometrizable-implies-first-countable.md).

We first show that every compact subset $C \subseteq X$ is contained in the closure of a countable set. Each $x \in X$ has a pseudometrizable neighbourhood $S_x$, and by local compactness a compact neighbourhood $K_x \subseteq S_x$. Being compact and pseudometrizable, $K_x$ is second countable and hence separable; pick a countable dense subset $E_x \subseteq K_x$. Covering $C$ by finitely many interiors $\operatorname{int}(K_{x_1}), \dots, \operatorname{int}(K_{x_m})$, the countable set $E = \bigcup_{i=1}^m E_{x_i}$ satisfies $C \subseteq \overline{E}$.

Next, we show that $X$ has a cofinal subset $R$ of cardinality at most $\aleph_1$. Let $W \subseteq X$ be a well-ordered cofinal subset. If $|W| > \aleph_1$, the order type of $W$ strictly exceeds $\omega_1$, so the initial segment of length $\omega_1$ gives a strictly increasing sequence $(f(\alpha))_{\alpha < \omega_1}$ in $X$ bounded above by the $\omega_1$-st element of $W$. By conditional completeness, the sequence has a least upper bound $s \in X$, and because $\omega_1$ is a limit ordinal, $f(\alpha) < s$ for every $\alpha < \omega_1$. Choose a countable neighbourhood base $(U_n)_{n \in \mathbb{N}}$ at $s$. For each $n$, pick $l_n < s$ with $(l_n, s] \subseteq U_n$ and an ordinal $\alpha_n < \omega_1$ with $l_n < f(\alpha_n)$. Setting $\beta = \sup_n \alpha_n < \omega_1$, we have $f(\beta) \in U_n$ for every $n$, contradicting the fact that $(f(\beta), \infty)$ is an open neighbourhood of $s$. Thus $|W| \le \aleph_1$. Applying the same argument to the reverse order yields a coinitial subset $L \subseteq X$ with $|L| \le \aleph_1$.

For each pair $(l, r) \in L \times R$, choose a countable set $D_{l, r} \subseteq X$ whose closure contains the compact interval $[l, r]$. Their union $D = \bigcup_{(l, r) \in L \times R} D_{l, r}$ is dense in $X$ (since every $x \in X$ satisfies $l \le x \le r$ for some $l \in L$ and $r \in R$) and has cardinality at most $\aleph_1 \cdot \aleph_1 \cdot \aleph_0 = \aleph_1 \le \mathfrak{c}$. $\blacksquare$
