---
name: 'Rational numbers with a dense set of isolated points'
aliases: []
construction: base
lean:
  type: "TopologyByExample.RationalsWithIsolatedPoints"
  module: TopologyByExample.Spaces.CountableMetrizableWitnesses
forms:
  subject: 'the space of rational numbers with a dense set of isolated points'
---
## Definition

Let $X = \mathbb Q \times \mathbb N$. The *height* of a point is $h(q, 0) = 0$ and $h(q, n) = 1/n$ for $n \ge 1$. The space is $X$ with the metric

$$d(x, y) = |q - r| + h(x) + h(y) \quad \text{for } x = (q, m) \neq y = (r, n),$$

and $d(x, x) = 0$. This is a metric. If $x \neq y$ and $d(x, y) = 0$, then $h(x) = h(y) = 0$ and $q = r$, so $x = y$, a
contradiction. The function $d$ is symmetric, and the triangle inequality follows from that of $\mathbb Q$, because heights
are not negative. A point $(q, n)$ with $n \ge 1$ is isolated, because every other point has distance at least $1/n$ from it. On
$\mathbb Q \times \{0\}$ the metric is the usual metric of $\mathbb Q$.

## Description

The space is [countable](countable.md) and [metrizable](metrizable.md). The points of $\mathbb Q \times \{0\}$ are not isolated, and
$(q, n) \to (q, 0)$ as $n \to \infty$. So the isolated points are dense, and the space is a [Baire space](baire.md). It is
[not scattered](scattered.md), since it contains a copy of the rational numbers.

The homeomorphism group has [two orbits](finitely-many-orbits.md), the isolated points and the rational numbers. There is a
[homeomorphism without fixed points](homeomorphism-fixed-point-property.md).
