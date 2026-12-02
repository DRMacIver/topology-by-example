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

Let $X$ consist of the strictly increasing sequences $x=(x_0,x_1,\ldots)$ of
positive integers for which the *asymptotic density*
$$\delta(x)=\lim_{m\to\infty}\frac{N(m,x)}m,$$
exists, where $N(m,x)=\#\{i:x_i<m\}$. For distinct $x,y$, let $k(x,y)$ be
the least index at which they differ. Give $X$ the metric
$$d(x,y)=\frac1{k(x,y)+1}+|\delta(x)-\delta(y)|,\qquad d(x,x)=0.$$

Equivalently, identify $x$ with $(x,\delta(x))$ in
$\mathbb N^{\mathbb N}\times\mathbb R$, with the product of the discrete
natural-number topology and the ordinary real topology. The two descriptions
have [the same neighbourhoods](results/metric-identification.md).

## Description

Duncan's space is [second countable](second-countable.md) and
[totally separated](totally-separated.md) but
[not zero-dimensional](zero-dimensional.md), since
[every nonempty subset that is both open and closed contains a point of density one](results/clopen-density-one.md).
Its [cardinality is the continuum](cardinality-c.md). It has
[no isolated points](has-isolated-point.md), is
[meagre in itself](second-category.md), and is
[neither weakly locally compact](weakly-locally-compact.md)
[nor σ-compact](sigma-compact.md).
