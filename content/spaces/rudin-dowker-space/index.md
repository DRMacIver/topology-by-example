---
name: Rudin’s Dowker space
aliases: []
cross_ids:
  pi-base: S000138
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
- condition: nontrivial
  status: lean
  lean: instance
lean:
  type: TopologyByExample.RudinDowker.Space
  module: TopologyByExample.Spaces.RudinStatements
forms:
  subject: Rudin’s Dowker space
references:
- source: rudin-1971-dowker
  locator: §I, p. 179
---
## Definition

Let $\omega_n$ be the initial ordinal of cardinality $\aleph_n$, with $\omega_0=\omega$.
The *cofinality* $\operatorname{cf}(\alpha)$ of a limit ordinal $\alpha$ is the least cardinality of an unbounded subset of $\alpha$.
Rudin’s space consists of functions $x$ on the positive integers such that
$$
x(n)\leq\omega_n\quad(n\geq1),\qquad
\exists i<\omega\ \forall n\geq1:\quad
\aleph_0<\operatorname{cf}(x(n))<\aleph_i.
$$
The finite bound $i$ may depend on $x$.

For bounded ordinal functions $a,b$, put
$$
(a,b]=\{x:a(n)<x(n)\leq b(n)\text{ for every }n\geq1\}.
$$
These sets form a base: they cover the space, and the intersection of two such boxes has coordinatewise maximum as its lower bound and coordinatewise minimum as its upper bound. A neighbourhood of $x$ contains a box $(a,x]$.

## Description

The space is [normal](normal.md) and [Hausdorff](t2.md), but [not countably paracompact](countably-paracompact.md). Its [product with the unit interval is not normal](results/interval-product.md). Every discrete family of subsets admits [pairwise disjoint open neighbourhoods](results/collectionwise-normality.md).

It is a [P-space](p-space.md), has an [isolated point](has-isolated-point.md), and is [not scattered](scattered.md). It is [not completely normal](completely-normal.md) and [not extremally disconnected](extremally-disconnected.md). Its [cardinality](results/cardinality.md) is $\aleph_\omega^{\aleph_0}$.
