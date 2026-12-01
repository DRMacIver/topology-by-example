---
name: Rudin’s realcompactification
aliases: []
cross_ids:
  pi-base: S000208
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
- condition: nontrivial
  status: lean
  lean: instance
lean:
  type: TopologyByExample.RudinRealcompactification.Space
  module: TopologyByExample.Spaces.RudinRealcompactStatements
forms:
  subject: Rudin’s realcompactification
references:
- source: rudin-1971-dowker
  locator: §IV.4, pp. 184–186
---
## Definition

Let $\omega_n$ be the initial ordinal of cardinality $\aleph_n$. Let $Y$ be the set of functions on the positive integers satisfying
$$
x(n)\leq\omega_n\quad(n\geq1),\qquad
\operatorname{cf}(x(n))>\aleph_0\quad(n\geq1).
$$
For bounded ordinal functions $a,b$, give $Y$ the topology with basic open sets
$$
(a,b]=\{x\in Y:a(n)<x(n)\leq b(n)\text{ for every }n\geq1\}.
$$
Thus $Y$ contains [Rudin’s Dowker space](../rudin-dowker-space/index.md), whose points additionally have their coordinate cofinalities bounded by some fixed $\aleph_i$, with $i<\omega$ allowed to depend on the point.

## Description

The natural inclusion of Rudin’s space $X$ is a [dense embedding](results/dense-inclusion.md). Every continuous real-valued function on $X$ has a [unique continuous extension](results/real-functions-extend.md) to $Y$. The space $Y$ is [realcompact](realcompact.md), and these facts identify it with the [Hewitt realcompactification](results/hewitt-identification.md) of $X$.

Every open cover has a [refinement which is an open partition](results/open-partition-refinement.md), so $Y$ is [paracompact](paracompact.md). It is [Hausdorff](t2.md) and a [P-space](p-space.md). Its least point is [isolated](has-isolated-point.md), but the space is [not scattered](scattered.md). It is [not completely normal](completely-normal.md), [not extremally disconnected](extremally-disconnected.md), and [fails the countable chain condition](countable-chain-condition.md).

The point $x(n)=\omega_n$ [does not belong to $X$](results/proper-extension.md). Nevertheless, both spaces have [cardinality](results/cardinality.md) $\aleph_\omega^{\aleph_0}$.
