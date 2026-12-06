---
name: Scattered spaces of weight at most continuum have cardinality at most continuum
kind: implication
hypotheses: [scattered, weight-at-most-c]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.CompactHausdorff.scattered_weightAtMostContinuum_cardAtMostContinuum
---
## Statement

Every [scattered](../properties/scattered.md) space of [weight at most continuum](../properties/weight-at-most-c.md) has [cardinality at most continuum](../properties/cardinality-at-most-c.md).

## Proof

Fix a topological basis $\mathcal{B}$ of cardinality at most $\mathfrak{c}$. Because $X$ is scattered, its transfinite Cantor–Bendixson derivatives $X^{(\alpha)}$ strictly decrease until they reach the empty set, so each point $x \in X$ has a unique ordinal rank $\operatorname{rk}(x)$ such that $x$ is isolated in $X^{(\operatorname{rk}(x))}$. For each $x \in X$, choose an open set $U_x$ with $U_x \cap X^{(\operatorname{rk}(x))} = \{x\}$ and a basis element $B_x \in \mathcal{B}$ with $x \in B_x \subseteq U_x$. If $B_x = B_y$ with $\operatorname{rk}(x) \le \operatorname{rk}(y)$, then $y \in X^{(\operatorname{rk}(y))} \subseteq X^{(\operatorname{rk}(x))}$ and $y \in B_y = B_x \subseteq U_x$, forcing $y = x$. Thus $x \mapsto B_x$ injects $X$ into $\mathcal{B}$, so $|X| \le |\mathcal{B}| \le \mathfrak{c}$. $\blacksquare$
