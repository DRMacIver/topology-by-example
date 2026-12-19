---
name: Convergent bouquet of cubes
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses.BouquetOfCubes
  module: TopologyByExample.Spaces.CubeBouquet
forms:
  subject: the convergent bouquet of cubes
---
## Definition

Give $[0,1]^{\mathbb{N}}$ the product topology. Partition $\mathbb{N}$ into the consecutive blocks
$B_0 = \{0\}$, $B_1 = \{1, 2\}$, $B_2 = \{3, 4, 5\}$, and so on: the block $B_n$ consists of the
$n + 1$ integers $k$ with $n(n+1)/2 \le k < (n+1)(n+2)/2$. For each $n$, the **$n$-th cube** $C_n$
is the set of points whose coordinates vanish outside $B_n$; it is a copy of $[0,1]^{n+1}$. The
convergent bouquet of cubes is the union
$$
X = \bigcup_{n \in \mathbb{N}} C_n
$$
with the subspace topology. Any two of the cubes meet only at the origin $0$, and every neighbourhood
of $0$ contains all but finitely many of the cubes, since a basic neighbourhood restricts only
finitely many coordinates.

## Description

This space is [compact](compact.md) and [metrizable](metrizable.md). It is
[contractible](contractible.md) and [locally connected](locally-connected.md), has the
[fixed-point property](fixed-point-property.md), and the origin is a [cut point](has-cut-point.md).
It contains a cube of every finite dimension, so it is [not finite-dimensional](finite-dimensional.md), but
it is a countable union of cubes and therefore [countable-dimensional](countable-dimensional.md).
It is [not rigid](rigid.md).
