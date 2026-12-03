---
name: Duncan's space
cross_ids:
  steen-seebach: [136]
  pi-base: S000132
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.DuncanSpace
  module: TopologyByExample.Spaces.DuncanProperties
forms:
  subject: Duncan's space
references:
  - {source: steen-seebach-2e, locator: "Example 136, pp. 153–154"}
  - {source: pi-base, locator: S000132}
---
## Definition

Let $X$ be the set of strictly increasing sequences $x = (x_0, x_1, \dots)$ of positive
integers for which the *asymptotic density*
$$\delta(x) = \lim_{m \to \infty} \frac{N(m, x)}{m}$$
exists, where $N(m, x) = \#\{i \in \mathbb{N} : x_i < m\}$ is the number of terms of $x$
strictly less than $m$. For distinct $x, y \in X$, let $k(x, y)$ be the least index $i$ with
$x_i \ne y_i$. Equip $X$ with the metric
$$d(x, y) = \frac{1}{k(x, y) + 1} + |\delta(x) - \delta(y)| \quad (x \ne y), \qquad d(x, x) = 0.$$
This is a metric: it is symmetric and vanishes only when $x = y$, the first term satisfies the
strong triangle inequality $\frac{1}{k(x, z) + 1} \le \max\!\left(\frac{1}{k(x, y) + 1},
\frac{1}{k(y, z) + 1}\right)$ because agreement on an initial segment is transitive, and
$|\delta(x) - \delta(y)|$ satisfies the ordinary triangle inequality.

Equivalently, identify each $x \in X$ with $(x, \delta(x))$ in the product
$\mathbb{N}^{\mathbb{N}} \times \mathbb{R}$, where $\mathbb{N}$ has the discrete topology and
$\mathbb{R}$ has the Euclidean topology; the induced subspace topology on this graph
[coincides with the metric topology of $d$](results/metric-identification.md).

## Description

Duncan's space is [metrizable](metrizable.md), [second countable](second-countable.md), and
[totally separated](totally-separated.md), yet [not zero-dimensional](zero-dimensional.md),
since [every nonempty clopen subset contains a point of density one](results/clopen-density-one.md).
It has [cardinality $\mathfrak{c}$](cardinality-c.md), has
[no isolated points](has-isolated-point.md), is [meagre in itself](second-category.md)
(so not of second category), and is [neither weakly locally compact](weakly-locally-compact.md)
[nor σ-compact](sigma-compact.md).
