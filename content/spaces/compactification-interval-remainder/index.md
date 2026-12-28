---
name: Compactification of a countable discrete space with an interval as remainder
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SequenceRemainder.Interval
  module: TopologyByExample.Spaces.SequenceRemainder
forms:
  subject: the compactification with an interval as remainder
---
## Definition

Let $I$ be the [unit interval](../unit-interval/index.md) and
choose a dense sequence $(x_n)$ in $I$. Put $E=\mathbb N\times\mathbb N$
with the discrete topology and let $K=E\cup\{\infty\}$ be its
[one-point compactification](../../operators/one-point-compactification.md).
Take the subspace of $I\times K$ given by
$$
(I\times\{\infty\})\cup\{(x_n,(n,k)):n,k\in\mathbb N\}.
$$

## Description

The points over $E$ form a [dense set of isolated points](dense-isolated-points.md)
in this [compact](compact.md) [Hausdorff](t2.md) space. The remainder is
a copy of the interval. Its connectedness leaves
[only countably many clopen sets](countably-many-clopen-sets.md) even
though the space [contains a Cantor set](contains-cantor-set.md).
