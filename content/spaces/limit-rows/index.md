---
name: Discrete rows with a final row
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LimitRows.Space
  module: TopologyByExample.Spaces.LimitRows
forms:
  subject: the space of discrete rows with a final row
---
## Definition

Take disjoint rows $D_0,D_1,\ldots,D_\omega$, each a copy of
$\mathcal P(\mathbb R)$, and one extra point $p$. All points of the
rows are isolated. A basic neighbourhood of $p$ consists of $p$
together with
$$
\left(D_\omega\cup\bigcup_{n\ge N}D_n\right)\setminus A,
$$
where $N$ is a natural number and $|A|\le\mathfrak c$.

## Description

This [Hausdorff](t2.md) space is [almost discrete](almost-discrete.md).
The final row meets every $G_\delta$ set containing $p$, so $p$
[is not a $G_\delta$ point](gdelta-points.md). The union of the
other rows is a cozero set whose closure contains $p$, and this
prevents [cozero complementation](cozero-complemented.md) even in
the [Katětov extension](../katetov-limit-rows/index.md).
