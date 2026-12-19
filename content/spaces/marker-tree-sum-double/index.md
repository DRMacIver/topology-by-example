---
name: "Doubled marked dispersion tree over the sum of the finite-coordinate sections of the Rubin–Schori–Walsh–Pol space"
aliases: []
construction: base
lean:
  type: "TopologyByExample.MarkerSum.MarkerDoubleSum"
  module: TopologyByExample.Spaces.MarkerSum
---
## Definition

Let $Z$ be the [topological sum of the finite-coordinate sections](../rsw-section-sum/index.md) $R_N$, $N \ge 1$, of the Rubin–Schori–Walsh–Pol space, where $R_N$ consists of the points at level zero whose coordinates $x_i$ vanish for all $i \ge N$. It is [completely metrizable](../rsw-section-sum/completely-metrizable.md), [separable](../rsw-section-sum/separable.md), [totally separated](../rsw-section-sum/totally-separated.md) and infinite. Let $W$ be the railway tree over $Z$ defined on the page of the [rigid marked dispersion tree](../marker-tree-sum-rigid/index.md), with its $\ell^1$ norm. Regard $W \times \{0, 1\}$ as a subset of the product of the $\ell^1$ space with $\mathbb{R}$, under the maximum norm, so that $\lVert (x, i) \rVert = \max(\lVert x \rVert, i)$. For a point $y$ of that product put
$$h(y) = \frac{1}{1 + \lVert y \rVert}, \qquad F(y) = \bigl(h(y)^2 y,\ h(y)\bigr).$$
The space is
$$X = F\bigl(W \times \{0, 1\}\bigr) \cup \{p\}, \qquad p = (0, 0),$$
with the metric inherited from the maximum norm. The two *sheets* $F(W \times \{0\})$ and $F(W \times \{1\})$ are copies of $W$ with a common *point at infinity* $p$. The map $F$ is a homeomorphism of $W \times \{0, 1\}$ onto $X \setminus \{p\}$, and $F(y_n) \to p$ exactly when $\lVert y_n \rVert \to \infty$.

With $\iota$ the embedding of $Z$ in $\ell^\infty$ and $v_\varnothing$ the copy of the root piece used in the construction of $W$, the map $z \mapsto F\bigl(v_\varnothing(\iota(z), 0), 0\bigr)$ embeds $Z$ as a closed subspace of $X$, since the points $v_\varnothing(q)$, $q \in Q_\varnothing$, form a closed subset of $W$ whose points have norm less than $1$.

## Description

The space is [completely metrizable](completely-metrizable.md) and [separable](separable.md). The point $p$ is a [dispersion point](has-dispersion-point.md), so the space is [biconnected](biconnected.md). It has the [fixed-point property](fixed-point-property.md). Its homeomorphism group is [abelian](abelian-homeomorphism-group.md) but [uncountable](countable-homeomorphism-group.md), so the space is [not rigid](rigid.md). It is [countable-dimensional](countable-dimensional.md) but [not finite-dimensional](finite-dimensional.md).
