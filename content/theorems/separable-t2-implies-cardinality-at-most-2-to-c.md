---
name: Every separable Hausdorff space has cardinality at most $2^{\mathfrak{c}}$
kind: implication
hypotheses:
- separable
- t2
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.cardinalityAtMostTwoToContinuum_of_separable_t2
---
## Statement

Every [separable](../properties/separable.md) Hausdorff space has [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

Let $X$ be a separable Hausdorff space, and choose a countable dense subset $D \subseteq X$. Associate to each point $x \in X$ the collection $\Phi(x) = \{A \subseteq D : x \in \overline{A}\}$ of subsets of $D$ whose closure contains $x$.

This map $\Phi : X \to \mathcal{P}(\mathcal{P}(D))$ is injective. Indeed, if $x, y \in X$ are distinct, choose disjoint open neighbourhoods $U$ of $x$ and $V$ of $y$. Every open neighbourhood $W$ of $x$ meets $U$ in a nonempty open set, which meets $D$ by density, so $W$ meets $U \cap D$; thus $x \in \overline{U \cap D}$. On the other hand, $V$ is an open neighbourhood of $y$ disjoint from $U \cap D$, so $y \notin \overline{U \cap D}$. Hence $U \cap D \in \Phi(x) \setminus \Phi(y)$.

Because $D$ is countable, $|D| \le \aleph_0$, and therefore
$$|X| \le |\mathcal{P}(\mathcal{P}(D))| = 2^{2^{|D|}} \le 2^{2^{\aleph_0}} = 2^{\mathfrak{c}}. \quad \blacksquare$$
