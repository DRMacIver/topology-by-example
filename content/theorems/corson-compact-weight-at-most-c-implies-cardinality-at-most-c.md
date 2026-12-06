---
name: Corson compacta of weight at most continuum have cardinality at most continuum
kind: implication
hypotheses: [corson-compact, weight-at-most-c]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.CompactHausdorff.corsonCompact_weightAtMostContinuum_cardAtMostContinuum
---
## Statement

Every [Corson compact](../properties/corson-compact.md) space of [weight at most continuum](../properties/weight-at-most-c.md) has [cardinality at most continuum](../properties/cardinality-at-most-c.md).

## Proof

Embed $X$ into $\Sigma(\mathbb{R}^\Gamma)$ and fix a topological basis $\mathcal{B}$ of size at most $\mathfrak{c}$. Each active coordinate $\gamma \in \Gamma_0$ defines a nonempty open set $\{x \in X : x(\gamma) \neq 0\}$ containing a nonempty $B_\gamma \in \mathcal{B}$. Choosing one witness point $x_B \in B$ for each nonempty $B \in \mathcal{B}$ shows that every $\gamma$ with $B_\gamma = B$ belongs to the countable support of $x_B$, so $|\Gamma_0| \le |\mathcal{B}| \cdot \aleph_0 \le \mathfrak{c}$. Since every point of $X$ is uniquely determined by a countable support inside $\Gamma_0$ and its real coordinates on that support, $|X| \le \mathfrak{c}^{\aleph_0} \cdot \mathfrak{c}^{\aleph_0} = \mathfrak{c}$. $\blacksquare$
