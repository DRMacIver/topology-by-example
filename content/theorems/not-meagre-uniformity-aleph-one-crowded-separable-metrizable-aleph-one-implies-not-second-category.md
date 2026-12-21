---
name: 'Under $\mathrm{non}(\mathcal{M}) > \aleph_1$, no crowded separable metrizable space of cardinality $\aleph_1$ is of second category'
kind: implication
axioms: ['~meagre-uniformity-aleph-one']
hypotheses: [separable, metrizable, ~has-isolated-point, cardinality-aleph-one]
conclusion: ~second-category
status: lean
lean: TopologyByExample.CohenAndRandomTopology.not_meagreUniformity_aleph_one_crowded_metrizable_not_secondCategory
references:
- source: blass-2003-combinatorial-cardinal
  locator: §5
---
## Statement

Assume [$\mathrm{non}(\mathcal{M}) > \aleph_1$](../axioms/meagre-uniformity-aleph-one.md). Every [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with [no isolated points](../properties/has-isolated-point.md) and [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md) is [not of second category](../properties/second-category.md) (that is, it is meagre in itself).

## Proof

Let $X$ be a separable metrizable space with no isolated points and $|X| = \aleph_1$. Choose a compatible metric on $X$ and let $Y$ be its metric completion. Then $Y$ is a nonempty complete separable metric space (hence Polish), and $X$ embeds densely into $Y$. Moreover, $Y$ has no isolated points: if $\{y\}$ were open in $Y$, density of $X$ would force $y \in X$, making $\{y\}$ open in $X$.

By the [dense $G_\delta$ Baire-space embedding theorem](crowded-polish-baire-embedding.md), there is an embedding $e : \mathbb{N}^{\mathbb{N}} \to Y$ whose range is a dense $G_\delta$ subset of $Y$. Its complement $Y \setminus e[\mathbb{N}^{\mathbb{N}}]$ is meagre in $Y$. Meanwhile $B = e^{-1}(X) \subseteq \mathbb{N}^{\mathbb{N}}$ satisfies $|B| \le |X| = \aleph_1 < \mathrm{non}(\mathcal{M})$, so $B$ is meagre in $\mathbb{N}^{\mathbb{N}}$. Because $e$ is a topological embedding, $e[B]$ is meagre in $Y$. Hence $X \subseteq e[B] \cup (Y \setminus e[\mathbb{N}^{\mathbb{N}}])$ is meagre in $Y$.

Write $X \subseteq \bigcup_{n \in \mathbb{N}} F_n$ with each $F_n$ nowhere dense in $Y$. For each $n$, the closed subset $K_n = X \cap \overline{F_n}^Y$ of $X$ is nowhere dense in $X$: if $U \subseteq X$ is nonempty and open with $U \subseteq K_n$, write $U = V \cap X$ with $V \subseteq Y$ open (hence nonempty); since $X$ is dense in $Y$, $V \subseteq \overline{V \cap X}^Y \subseteq \overline{F_n}^Y$, contradicting that $F_n$ is nowhere dense in $Y$. Therefore $X = \bigcup_{n \in \mathbb{N}} K_n$ is meagre in itself, so $X$ is not of second category. $\blacksquare$
