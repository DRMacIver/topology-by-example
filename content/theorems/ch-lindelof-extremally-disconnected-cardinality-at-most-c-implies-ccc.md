---
name: Under CH, Lindelöf extremally disconnected spaces of cardinality at most $\mathfrak{c}$ satisfy the countable chain condition
kind: implication
hypotheses: [lindelof, extremally-disconnected, cardinality-at-most-c]
conclusion: countable-chain-condition
axioms: [ch]
status: lean
lean: TopologyByExample.ccc_of_ch_lindelof_extremallyDisconnected_cardinality_c
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). Every
[Lindelöf](../properties/lindelof.md),
[extremally disconnected](../properties/extremally-disconnected.md) space of
[cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md)
satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

Suppose $X$ admits a pairwise disjoint family $(U_\alpha)_{\alpha < \omega_1}$ of nonempty open sets. Under the continuum hypothesis, the binary tree $T = \bigcup_{\alpha < \omega_1} \{0,1\}^\alpha$ has cardinality at most $\aleph_1 \cdot \mathfrak{c} = \aleph_1$, so we may index a pairwise disjoint family of nonempty open sets $(V_s)_{s \in T}$ by $T$ itself.

For each branch $b \in \{0,1\}^{\omega_1}$, pick points $x_\alpha \in V_{b\restriction \alpha}$ for $\alpha < \omega_1$. Because $X$ is Lindelöf, the uncountable family $\{x_\alpha : \alpha < \omega_1\}$ has a complete accumulation point $a(b) \in X$, meaning every neighbourhood of $a(b)$ meets $\{x_\alpha : \alpha \ge \gamma\}$ for every $\gamma < \omega_1$.

If $b_1 \ne b_2$, let $\gamma < \omega_1$ be the least ordinal where $b_1(\gamma) \ne b_2(\gamma)$. The open sets
$$
W_1 = \bigcup \{V_s : \operatorname{dom}(s) > \gamma,\; s(\gamma) = b_1(\gamma)\}
\quad\text{and}\quad
W_2 = \bigcup \{V_s : \operatorname{dom}(s) > \gamma,\; s(\gamma) = b_2(\gamma)\}
$$
are disjoint, so extremal disconnectedness forces $\overline{W_1} \cap \overline{W_2} = \emptyset$. Since $a(b_i) \in \overline{W_i}$, the map $b \mapsto a(b)$ is injective, giving $|X| \ge 2^{\aleph_1} = 2^{\mathfrak c} > \mathfrak c$ under the continuum hypothesis, a contradiction. $\blacksquare$
